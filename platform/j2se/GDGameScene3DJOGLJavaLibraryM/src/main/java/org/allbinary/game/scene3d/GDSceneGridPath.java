package org.allbinary.game.scene3d;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.PriorityQueue;
import java.util.function.BooleanSupplier;
import java.util.function.DoubleBinaryOperator;

/** Grid navigation for PathfindingBehavior using the scene's explicitly marked barriers. */
final class GDSceneGridPath {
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
        @Override public int compareTo(final Step step) { return Double.compare(this.priority,step.priority); }
    }

    private final ArrayList<? extends GDSceneBody> pieces;
    private final DoubleBinaryOperator terrain;
    private final BooleanSupplier hasTerrain;
    private final Runnable foundPath;
    private final GDSceneBody actor;
    private final ArrayDeque<double[]> route=new ArrayDeque<>();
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
    private final HashMap<Long,Double> floors=new HashMap<>();

    void speedLimit(final double value) { this.maxSpeed=Math.max(0,value); }

    void surface(final double slope,final double stair,final double depth) {
        this.followsSurface=true;
        this.maxSlope=Math.tan(Math.toRadians(slope));
        this.stair=stair;
        this.depth=depth;
    }

    // Sample the upper walkable surface of tilted boxes and the heightfield.
    private double floor(final double x,final double y) {
        double z=this.terrain.applyAsDouble(x,y);
        if (!Double.isFinite(z)) { return Double.NaN; }
        for (final GDSceneBody box : this.pieces) {
            if (!box.navSurface || box==this.actor) { continue; }
            final double heading=Math.toRadians(box.angle);
            final double dx=x-box.centerX();
            final double dy=y-box.centerY();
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

    private double elevation(final int x,final int y) {
        final long key=GDSceneGridPath.key(x,y);
        if (!this.floors.containsKey(key)) {
            this.floors.put(key,this.floor((x+0.5)*this.dx,(y+0.5)*this.dy));
        }
        return this.floors.get(key);
    }

    void destination(final double x,final double y,final double z) {
        if (this.followsSurface && !this.hasTerrain.getAsBoolean()) {
            this.indoorRoute(x,y,z);
            return;
        }
        this.floors.clear();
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
        @Override public int compareTo(final Landing other) { return Double.compare(this.priority,other.priority); }
    }

    private final HashMap<Long,ArrayList<Landing>> levels=new HashMap<>();
    private ArrayList<Landing> landings(final int x,final int y) {
        final long id=GDSceneGridPath.key(x,y);
        if (this.levels.containsKey(id)) { return this.levels.get(id); }
        final ArrayList<Landing> result=new ArrayList<>();
        this.levels.put(id,result);
        final double cx=(x+0.5)*this.dx;
        final double cy=(y+0.5)*this.dy;
        final ArrayList<GDSceneBody> column=new ArrayList<>();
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
        if (!Double.isFinite(goal.z)) { return; }
        final int gx=goal.x;
        final int gy=goal.y;
        final boolean exact=gx==(int)Math.floor(x/this.dx) && gy==(int)Math.floor(y/this.dy);
        if (!exact) {
            this.targetX=(gx+0.5)*this.dx;
            this.targetY=(gy+0.5)*this.dy;
        }
        final int sx=(int)Math.floor(this.actor.centerX()/this.dx);
        final int sy=(int)Math.floor(this.actor.centerY()/this.dy);
        final PriorityQueue<Landing> open=new PriorityQueue<>();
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
        if (original.followsSurface) { this.surface(Math.toDegrees(Math.atan(original.maxSlope)),original.stair,original.depth); }
        this.configure(original.dx,original.dy,original.acceleration,original.maxSpeed,original.angularSpeed,original.diagonals,original.rotate);
    }

    GDSceneGridPath(final ArrayList<? extends GDSceneBody> pieces,final GDSceneBody actor,
            final DoubleBinaryOperator terrain,final BooleanSupplier hasTerrain,final Runnable foundPath) {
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
    private static long key(final int x,final int y) { return ((long)x<<32) | (y&0xffffffffL); }
    private boolean free(final int x,final int y) {
        if (this.followsSurface && !Double.isFinite(this.elevation(x,y))) { return false; }
        final double cx=(x+0.5)*this.dx;
        final double cy=(y+0.5)*this.dy;
        for (final GDSceneBody wall : this.pieces) {
            if (wall.barrier && Math.abs(wall.centerX()-cx)<(wall.width+this.dx)/2
                    && Math.abs(wall.centerY()-cy)<(wall.height+this.dy)/2) { return false; }
        }
        return true;
    }

    private double cost(final int x,final int y) {
        final double cx=(x+0.5)*this.dx;
        final double cy=(y+0.5)*this.dy;
        double cost=1;
        for (final GDSceneBody area : this.pieces) {
            if (!area.barrier && area.traversalCost>1 && Math.abs(area.centerX()-cx)<(area.width+this.dx)/2
                    && Math.abs(area.centerY()-cy)<(area.height+this.dy)/2) { cost=Math.max(cost,area.traversalCost); }
        }
        return cost;
    }

    void destination(final double x,final double y) {
        this.clear();
        this.targetX=x;
        this.targetY=y;
        final double cx=this.actor.centerX();
        final double cy=this.actor.centerY();
        final int gx=(int)Math.floor(x/this.dx);
        final int gy=(int)Math.floor(y/this.dy);
        if (!this.free(gx,gy)) { return; }
        final Step start=new Step((int)Math.floor(cx/this.dx),(int)Math.floor(cy/this.dy),Math.hypot(x-cx,y-cy));
        final PriorityQueue<Step> candidates=new PriorityQueue<>();
        final HashMap<Long,Double> costs=new HashMap<>();
        candidates.add(start);
        costs.put(GDSceneGridPath.key(start.x,start.y),0.0);
        while (!candidates.isEmpty() && costs.size()<65536) {
            final Step node=candidates.remove();
            if (node.cost>costs.get(GDSceneGridPath.key(node.x,node.y))) { continue; }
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
                    if (i*j!=0 && (!this.diagonals || !this.free(node.x+i,node.y) || !this.free(node.x,node.y+j))) { continue; }
                    final int nx=node.x+i;
                    final int ny=node.y+j;
                    if (this.followsSurface) {
                        final double dz=Math.abs(this.elevation(node.x,node.y)-this.elevation(nx,ny));
                        if (!Double.isFinite(dz) || dz>Math.max(this.stair,this.maxSlope*Math.hypot(this.dx*i,this.dy*j))) { continue; }
                    }
                    final long id=GDSceneGridPath.key(nx,ny);
                    final double cost=node.cost+this.cost(nx,ny)*Math.hypot(this.dx*i,this.dy*j);
                    if (cost>=costs.getOrDefault(id,Double.POSITIVE_INFINITY) || !this.free(nx,ny)) { continue; }
                    costs.put(id,cost);
                    candidates.add(new Step(nx,ny,cost,Math.hypot(this.dx*(gx-nx),this.dy*(gy-ny)),node));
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
        if (next.length==3) {
            this.actor.z+=(next[2]-this.actor.z)*ratio;
        } else if (this.followsSurface) {
            final double ground=this.floor(this.actor.centerX(),this.actor.centerY());
            if (Double.isFinite(ground)) { this.actor.z=ground; }
        }
        if (this.rotate) {
            final double turn=Math.IEEEremainder(Math.toDegrees(Math.atan2(y,x))-this.actor.angle,360);
            this.actor.angle+=Math.copySign(Math.min(this.angularSpeed*seconds,Math.abs(turn)),turn);
        }
        if (ratio==1) { this.route.removeFirst(); }
    }
}
