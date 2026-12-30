package org.allbinary.game.scene3d;

import java.util.LinkedList;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.PriorityQueue;



/** Grid navigation for PathfindingBehavior using the scene's explicitly marked barriers. */
final class GDSceneGridPath {
    static boolean isFinite(final double value) {
        return !Double.isNaN(value) && !Double.isInfinite(value);
    }
    /** Scene-local optional mesh solver. Existing grid callers retain the built-in search. */
    public static class Navigation {
        private int requests;
        private int paths;
        private int moves;
        private int arrivals;

        final String statistics() {
            return this.library()+" requests="+this.requests+" paths="+this.paths
                    +" moves="+this.moves+" arrivals="+this.arrivals;
        }

        public String library() { return "PartialFromRecast"; }
        void terrain(final ArrayList<? extends GDSceneTerrainData> terrains) { }
        float[] findPath(final ArrayList<? extends GDSceneBody> pieces, final GDSceneBody actor,
                final double x, final double y, final double z, final double step, final double cellHeight,
                final double height, final double radius, final double climb, final double slope) {
            return new float[0];
        }
    }

    static final Navigation GRID = new Navigation();
    private Navigation provider = GDSceneGridPath.GRID;
    private double cellHeight = 1;
    private double radius;
    private double slopeDegrees;

    void provider(final Navigation provider) { this.provider = provider; }

    void meshSettings(final double cellHeight, final double radius) {
        this.cellHeight = cellHeight;
        this.radius = radius;
    }

    private static final class Step implements Comparable<Step> {
        final int x;
        final int y;
        final double cost;
        final double priority;
        final Step previous;

        Step(final int x,final int y,final double estimate) {
            this.x=x;
            this.y=y;
            this.cost=0;
            this.priority=estimate;
            this.previous=this;
        }
        Step(final int x,final int y,final double cost,final double estimate,final Step previous) {
            this.x=x;
            this.y=y;
            this.cost=cost;
            this.priority=cost+estimate;
            this.previous=previous;
        }
        public int compareTo(final Step step) {
            final int order=Double.compare(this.priority,step.priority);
            return order==0 ? Double.compare(step.cost,this.cost) : order;
        }
    }

    private final ArrayList<? extends GDSceneBody> pieces;
    private final GDSceneHeightQuery terrain;
    private final GDSceneTerrainAvailable hasTerrain;
    private final Runnable foundPath;
    private final GDSceneBody actor;
    private final LinkedList<double[]> route=new LinkedList<double[]>();
    private double dx;
    private double dy;
    private double acceleration;
    private double maxSpeed;
    private double angularSpeed;
    private double speed;
    private boolean diagonals;
    private boolean rotate;
    boolean found;
    double targetX;
    double targetY;
    private boolean followsSurface;
    private double maxSlope;
    private double stair;
    private double depth;

    void speedLimit(final double value) { this.maxSpeed=Math.max(0,value); }

    void surface(final double slope,final double stair,final double depth) {
        this.followsSurface=true;
        this.slopeDegrees=slope;
        this.maxSlope=Math.tan(Math.toRadians(slope));
        this.stair=stair;
        this.depth=depth;
    }

    // Sample the upper walkable surface of tilted boxes and the heightfield.
    private double floor(final double x,final double y) {
        double z=this.terrain.applyAsDouble(x,y);
        if (!GDSceneGridPath.isFinite(z)) { return Double.NaN; }
        for (final GDSceneBody box : this.pieces) {
            if (!box.navSurface || box==this.actor) { continue; }
            final double dx=x-box.centerX();
            final double dy=y-box.centerY();
            // The sum of the half extents bounds either projected axis at any rotation.
            final double reach=(Math.abs(box.width)+Math.abs(box.height)+Math.abs(box.depth))/2;
            if (Math.abs(dx)>reach || Math.abs(dy)>reach) { continue; }
            final double heading=Math.toRadians(box.angle);
            final double along=dx*Math.cos(heading)+dy*Math.sin(heading);
            if (Math.abs(dy*Math.cos(heading)-dx*Math.sin(heading))>box.height/2) { continue; }
            final double tilt=Math.toRadians(box.rotationY);
            final double c=Math.cos(tilt);
            final double s=Math.sin(tilt);
            if (Math.abs(along)>(Math.abs(c)*box.width+Math.abs(s)*box.depth)/2) { continue; }
            final double top=box.z+box.depth/2+Math.min(s==0 ? Double.POSITIVE_INFINITY : (box.width/2+Math.signum(s)*along*c)/Math.abs(s),
                    (box.depth/2-Math.signum(c)*along*s)/Math.abs(c));
            if (top<=z || box.z-z>=this.depth) { continue; }
            if (Math.abs(Math.tan(tilt))>this.maxSlope) { return Double.NaN; }
            z=top;
        }
        return z;
    }

    void destination(final double x,final double y,final double z) {
        if (this.followsSurface && this.provider != GDSceneGridPath.GRID) {
            final double previousSpeed = this.speed;
            this.clear();
            this.targetX = x;
            this.targetY = y;
            this.provider.requests++;
            final float[] points = this.provider.findPath(this.pieces, this.actor, x, y, z,
                    this.dx, this.cellHeight, this.depth, this.radius, this.stair, this.slopeDegrees);
            if (points.length == 0) { return; }
            this.provider.paths++;
            this.targetX = points[points.length - 3];
            this.targetY = points[points.length - 2];
            for (int i = 3; i < points.length; i += 3) {
                this.route.addLast(new double[]{points[i], points[i + 1], points[i + 2]});
            }
            this.speed = previousSpeed;
            this.found = true;
            this.foundPath.run();
            return;
        }
        if (this.followsSurface && !this.hasTerrain.getAsBoolean()) {
            this.indoorRoute(x,y,z);
            return;
        }
        if (Math.abs(z-this.floor(x,y))>this.depth) { this.clear(); return; }
        this.destination(x,y);
    }

    // Each walkable floor in a cell is a separate node. A ceiling above the actor
    // must not hide a lower floor or create a shortcut between stories.
    private static final class Landing implements Comparable<Landing> {
        final int x;
        final int y;
        final double z;
        Landing previous=this;
        double cost=Double.POSITIVE_INFINITY;
        double priority;
        Landing(final int x,final int y,final double z) {
            this.x=x;
            this.y=y;
            this.z=z;
        }
        public int compareTo(final Landing other) { return Double.compare(this.priority,other.priority); }
    }

    private final HashMap<Long,ArrayList<Landing>> levels=new HashMap<Long,ArrayList<Landing>>();
    private ArrayList<Landing> landings(final int x,final int y) {
        final long id=GDSceneGridPath.key(x,y);
        if (this.levels.containsKey(id)) { return this.levels.get(id); }
        final ArrayList<Landing> result=new ArrayList<Landing>();
        this.levels.put(id,result);
        final double cx=(x+0.5)*this.dx;
        final double cy=(y+0.5)*this.dy;
        final ArrayList<GDSceneBody> column=new ArrayList<GDSceneBody>();
        for (final GDSceneBody piece : this.pieces) {
            if (!piece.navSurface || piece==this.actor) { continue; }
            final double u=cx-piece.centerX();
            final double v=cy-piece.centerY();
            final double angle=Math.toRadians(piece.angle);
            if (Math.abs(u*Math.cos(angle)+v*Math.sin(angle))<piece.width/2
                    && Math.abs(v*Math.cos(angle)-u*Math.sin(angle))<piece.height/2) { column.add(piece); }
        }
        for (final GDSceneBody surface : column) {
            if (surface.navObstacleOnly) { continue; }
            final double top=surface.z+surface.depth;
            boolean open=true;
            for (final GDSceneBody box : column) {
                if (box.z<top+this.depth && box.z+box.depth>top) { open=false; break; }
            }
            if (open) { result.add(new Landing(x,y,top)); }
        }
        return result;
    }

    private boolean accessible(final Landing start,final int x,final int y) {
        for (final Landing next : this.landings(x,y)) {
            if (Math.abs(next.z-start.z)<=this.stair) { return true; }
        }
        return false;
    }

    // GDevelop looks up the nearest point on the navigation mesh within 100
    // scene units. Include one raster cell for boundaries rounded to the grid.
    private static final int SEARCH_HALF_EXTENT = 100;

    private Landing closestFloor(final double x, final double y, final double z) {
        final int gx=(int)Math.floor(x/this.dx);
        final int gy=(int)Math.floor(y/this.dy);
        final int reachX=(int)Math.ceil(GDSceneGridPath.SEARCH_HALF_EXTENT/this.dx);
        final int reachY=(int)Math.ceil(GDSceneGridPath.SEARCH_HALF_EXTENT/this.dy);
        Landing closest=new Landing(gx,gy,Double.NaN);
        double best=Double.POSITIVE_INFINITY;
        for (int i=-reachX;i<=reachX;i++) {
            for (int j=-reachY;j<=reachY;j++) {
                final double deltaX=(gx+i+0.5)*this.dx-x;
                final double deltaY=(gy+j+0.5)*this.dy-y;
                if (Math.abs(deltaX)>GDSceneGridPath.SEARCH_HALF_EXTENT+this.dx
                        || Math.abs(deltaY)>GDSceneGridPath.SEARCH_HALF_EXTENT+this.dy) { continue; }
                for (final Landing floor : this.landings(gx+i,gy+j)) {
                    final double dz=floor.z-z;
                    if (Math.abs(dz)>GDSceneGridPath.SEARCH_HALF_EXTENT) { continue; }
                    final double distance=deltaX*deltaX+deltaY*deltaY+dz*dz;
                    if (distance<best) {
                        closest=floor;
                        best=distance;
                    }
                }
            }
        }
        return closest;
    }

    private void indoorRoute(final double x,final double y,final double z) {
        final double previousSpeed=this.speed;
        this.clear();
        this.targetX=x;
        this.targetY=y;
        this.levels.clear();
        final Landing goal=this.closestFloor(x,y,z);
        if (!GDSceneGridPath.isFinite(goal.z)) { return; }
        final int gx=goal.x;
        final int gy=goal.y;
        final boolean exact=gx==(int)Math.floor(x/this.dx) && gy==(int)Math.floor(y/this.dy);
        if (!exact) {
            this.targetX=(gx+0.5)*this.dx;
            this.targetY=(gy+0.5)*this.dy;
        }
        final int sx=(int)Math.floor(this.actor.centerX()/this.dx);
        final int sy=(int)Math.floor(this.actor.centerY()/this.dy);
        final PriorityQueue<Landing> open=new PriorityQueue<Landing>();
        for (final Landing start : this.landings(sx,sy)) {
            if (Math.abs(start.z-this.actor.z)<=this.stair) { start.cost=0; open.add(start); }
        }
        while (!open.isEmpty() && this.levels.size()<65536) {
            final Landing node=open.remove();
            if (node==goal) {
                this.route.addFirst(new double[]{this.targetX,this.targetY,node.z});
                for (Landing step=node.previous;step.previous!=step;step=step.previous) {
                    this.route.addFirst(new double[]{(step.x+0.5)*this.dx,(step.y+0.5)*this.dy,step.z});
                }
                this.found=true;
                this.speed=previousSpeed;
                this.foundPath.run();
                return;
            }
            for (int i=-1;i<=1;i++) {
                for (int j=-1;j<=1;j++) {
                    if (i==0 && j==0) { continue; }
                    if (i*j!=0 && (!this.diagonals || !this.accessible(node,node.x+i,node.y) || !this.accessible(node,node.x,node.y+j))) { continue; }
                    for (final Landing next : this.landings(node.x+i,node.y+j)) {
                        if (Math.abs(next.z-node.z)>this.stair) { continue; }
                        final double cost=node.cost+Math.hypot(i*this.dx,j*this.dy);
                        if (cost>=next.cost) { continue; }
                        open.remove(next);
                        next.cost=cost;
                        next.priority=cost+Math.hypot((gx-next.x)*this.dx,(gy-next.y)*this.dy);
                        next.previous=node;
                        open.add(next);
                    }
                }
            }
        }
    }
    private boolean enabled=true;
    void activate(final boolean enabled) {
        this.enabled=enabled;
        if (!enabled) { this.clear(); }
    }
    void copySettings(final GDSceneGridPath original) {
        if (original.followsSurface) {
            this.surface(original.slopeDegrees,original.stair,original.depth);
            this.meshSettings(original.cellHeight,original.radius);
        }
        this.configure(original.dx,original.dy,original.acceleration,original.maxSpeed,original.angularSpeed,original.diagonals,original.rotate);
    }

    GDSceneGridPath(final ArrayList<? extends GDSceneBody> pieces,final GDSceneBody actor,
            final GDSceneHeightQuery terrain,final GDSceneTerrainAvailable hasTerrain,final Runnable foundPath) {
        this.pieces=pieces;
        this.terrain=terrain;
        this.hasTerrain=hasTerrain;
        this.foundPath=foundPath;
        this.actor=actor;
    }

    void configure(final double width,final double height,final double acceleration,
            final double speed,final double angularSpeed,final boolean diagonals,final boolean rotate) {
        if (width<=0 || height<=0) { throw new IllegalArgumentException("Grid cell size"); }
        this.dx=width;
        this.dy=height;
        this.acceleration=acceleration;
        this.maxSpeed=speed;
        this.angularSpeed=angularSpeed;
        this.diagonals=diagonals;
        this.rotate=rotate;
    }

    void clear() {
        this.route.clear();
        this.found=false;
        this.speed=0;
    }
    private static long key(final int x,final int y) {
        // Long.hashCode folds both halves. Mix x into the low half to spread nearby cells.
        return ((long)x<<32) | ((y^(x*73856093))&0xffffffffL);
    }

    private static final class Cell {
        final double elevation;
        final double weight;
        double best=Double.POSITIVE_INFINITY;

        Cell(final double elevation, final double weight) {
            this.elevation=elevation;
            this.weight=weight;
        }

        boolean free() { return GDSceneGridPath.isFinite(this.elevation) && this.weight>0; }
    }

    private Cell cell(final HashMap<Long,Cell> cells,final int x,final int y) {
        final long key=GDSceneGridPath.key(x,y);
        final Cell known=cells.get(key);
        if (known!=null) { return known; }
        final double cx=(x+0.5)*this.dx;
        final double cy=(y+0.5)*this.dy;
        double cost=1;
        for (final GDSceneBody area : this.pieces) {
            if ((area.barrier || area.traversalCost>1) && Math.abs(area.centerX()-cx)<(area.width+this.dx)/2
                    && Math.abs(area.centerY()-cy)<(area.height+this.dy)/2) {
                if (area.barrier) { cost=0; break; }
                cost=Math.max(cost,area.traversalCost);
            }
        }
        final Cell result=new Cell(this.followsSurface ? this.floor(cx,cy) : 0,cost);
        cells.put(key,result);
        return result;
    }

    // Exact cost on the unobstructed grid with minimum traversal weight.
    private double estimate(final int x, final int y, final double diagonal) {
        final int horizontal=Math.abs(x);
        final int vertical=Math.abs(y);
        final int shared=this.diagonals ? Math.min(horizontal,vertical) : 0;
        return shared*diagonal+(horizontal-shared)*this.dx+(vertical-shared)*this.dy;
    }

    void destination(final double x,final double y) {
        this.clear();
        this.targetX=x;
        this.targetY=y;
        final double cx=this.actor.centerX();
        final double cy=this.actor.centerY();
        final int gx=(int)Math.floor(x/this.dx);
        final int gy=(int)Math.floor(y/this.dy);
        // Obstacles can move between requests. Keep all samples local to this search.
        final HashMap<Long,Cell> cells=new HashMap<Long,Cell>();
        if (!this.cell(cells,gx,gy).free()) { return; }
        final Step start=new Step((int)Math.floor(cx/this.dx),(int)Math.floor(cy/this.dy),Math.hypot(x-cx,y-cy));
        final PriorityQueue<Step> candidates=new PriorityQueue<Step>();
        final double diagonal=Math.hypot(this.dx,this.dy);
        candidates.add(start);
        this.cell(cells,start.x,start.y).best=0;
        int discovered=1;
        while (!candidates.isEmpty() && discovered<65536) {
            final Step node=candidates.remove();
            final Cell current=this.cell(cells,node.x,node.y);
            if (node.cost>current.best) { continue; }
            if (node.x==gx && node.y==gy) {
                if (Math.hypot(cx-x,cy-y)>0.001) { this.route.addFirst(new double[]{x,y}); }
                for (Step step=node.previous;step!=start;step=step.previous) {
                    this.route.addFirst(new double[]{(step.x+0.5)*this.dx,(step.y+0.5)*this.dy});
                }
                this.found=true;
                this.foundPath.run();
                return;
            }
            for (int i=-1;i<=1;i++) {
                for (int j=-1;j<=1;j++) {
                    if (i==0 && j==0) { continue; }
                    if (i*j!=0 && (!this.diagonals || !this.cell(cells,node.x+i,node.y).free() || !this.cell(cells,node.x,node.y+j).free())) { continue; }
                    final int nx=node.x+i;
                    final int ny=node.y+j;
                    final Cell next=this.cell(cells,nx,ny);
                    if (!next.free()) { continue; }
                    final double distance=i==0 ? this.dy : j==0 ? this.dx : diagonal;
                    if (this.followsSurface) {
                        final double dz=Math.abs(current.elevation-next.elevation);
                        if (!GDSceneGridPath.isFinite(dz) || dz>Math.max(this.stair,this.maxSlope*distance)) { continue; }
                    }
                    final double cost=node.cost+next.weight*distance;
                    if (cost>=next.best) { continue; }
                    if (next.best==Double.POSITIVE_INFINITY) { discovered++; }
                    next.best=cost;
                    candidates.add(new Step(nx,ny,cost,this.estimate(gx-nx,gy-ny,diagonal),node));
                }
            }
        }
    }

    boolean arrived() { return this.found && this.route.isEmpty(); }

    void move(final double seconds) {
        // A kinematic navigation character can initiate contact while its path drives its position.
        if (this.followsSurface && this.enabled) { this.actor.collider=true; }
        if (!this.enabled || this.route.isEmpty()) { return; }
        final double[] next=this.route.getFirst();
        final double x=next[0]-this.actor.centerX();
        final double y=next[1]-this.actor.centerY();
        final double distance=Math.hypot(x,y);
        this.speed=Math.min(this.maxSpeed,this.speed+this.acceleration*seconds);
        final double ratio=distance<1e-6 ? 1 : Math.min(1,this.speed*seconds/distance);
        this.actor.x+=x*ratio;
        this.actor.y+=y*ratio;
        if (next.length==3 && this.provider!=GDSceneGridPath.GRID && distance*ratio>1e-6) {
            this.provider.moves++;
        }
        if (next.length==3) {
            this.actor.z+=(next[2]-this.actor.z)*ratio;
            // Recast waypoints lie on voxelized faces. Follow the actual terrain between
            // waypoints without snapping an actor on a bridge down to a lower floor.
            if (this.provider != GDSceneGridPath.GRID && this.hasTerrain.getAsBoolean()) {
                final double ground=this.terrain.applyAsDouble(this.actor.centerX(),this.actor.centerY());
                if (GDSceneGridPath.isFinite(ground) && Math.abs(ground-this.actor.z)<=Math.max(this.stair,2*this.cellHeight)) {
                    this.actor.z=ground;
                }
            }
        } else if (this.followsSurface) {
            final double ground=this.floor(this.actor.centerX(),this.actor.centerY());
            if (GDSceneGridPath.isFinite(ground)) { this.actor.z=ground; }
        }
        if (this.rotate) {
            final double turn=Math.IEEEremainder(Math.toDegrees(Math.atan2(y,x))-this.actor.angle,360);
            final double magnitude = Math.abs(Math.min(this.angularSpeed * seconds, Math.abs(turn)));
            this.actor.angle += Double.doubleToRawLongBits(turn) < 0 ? -magnitude : magnitude;
        }
        if (ratio==1) {
            this.route.removeFirst();
            if (next.length==3 && this.provider!=GDSceneGridPath.GRID && this.route.isEmpty()) {
                this.provider.arrivals++;
            }
        }
    }
}
