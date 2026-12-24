package org.allbinary.game.scene3d;

import java.util.ArrayDeque;
import java.util.HashMap;
import java.util.PriorityQueue;
import org.allbinary.game.scene3d.GDJoglScene.Piece;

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

    private final GDJoglScene scene;
    private final Piece actor;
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
    private boolean enabled=true;
    void activate(final boolean enabled) {
        this.enabled=enabled;
        if (!enabled) { this.clear(); }
    }
    void copySettings(final GDSceneGridPath original) {
        this.configure(original.dx,original.dy,original.acceleration,original.maxSpeed,original.angularSpeed,original.diagonals,original.rotate);
    }

    GDSceneGridPath(final GDJoglScene scene,final Piece actor) {
        this.scene=scene;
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
        final double cx=(x+0.5)*this.dx;
        final double cy=(y+0.5)*this.dy;
        for (final Piece wall : this.scene.pieces) {
            if (wall.barrier && Math.abs(GDJoglScene.centerX(wall)-cx)<(wall.width+this.dx)/2
                    && Math.abs(GDJoglScene.centerY(wall)-cy)<(wall.height+this.dy)/2) { return false; }
        }
        return true;
    }

    private double cost(final int x,final int y) {
        final double cx=(x+0.5)*this.dx;
        final double cy=(y+0.5)*this.dy;
        double cost=1;
        for (final Piece area : this.scene.pieces) {
            if (!area.barrier && area.traversalCost>1 && Math.abs(GDJoglScene.centerX(area)-cx)<(area.width+this.dx)/2
                    && Math.abs(GDJoglScene.centerY(area)-cy)<(area.height+this.dy)/2) { cost=Math.max(cost,area.traversalCost); }
        }
        return cost;
    }

    void destination(final double x,final double y) {
        this.clear();
        final double cx=GDJoglScene.centerX(this.actor);
        final double cy=GDJoglScene.centerY(this.actor);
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
                this.scene.paths++;
                return;
            }
            for (int i=-1;i<=1;i++) {
                for (int j=-1;j<=1;j++) {
                    if (i==0 && j==0) { continue; }
                    if (i*j!=0 && (!this.diagonals || !this.free(node.x+i,node.y) || !this.free(node.x,node.y+j))) { continue; }
                    final int nx=node.x+i;
                    final int ny=node.y+j;
                    final long id=GDSceneGridPath.key(nx,ny);
                    final double cost=node.cost+this.cost(nx,ny)*Math.hypot(this.dx*i,this.dy*j);
                    if (cost>=costs.getOrDefault(id,Double.POSITIVE_INFINITY) || !this.free(nx,ny)) { continue; }
                    costs.put(id,cost);
                    candidates.add(new Step(nx,ny,cost,Math.hypot(this.dx*(gx-nx),this.dy*(gy-ny)),node));
                }
            }
        }
    }

    void move(final double seconds) {
        if (!this.enabled || this.route.isEmpty()) { return; }
        final double[] next=this.route.getFirst();
        final double x=next[0]-GDJoglScene.centerX(this.actor);
        final double y=next[1]-GDJoglScene.centerY(this.actor);
        final double distance=Math.hypot(x,y);
        this.speed=Math.min(this.maxSpeed,this.speed+this.acceleration*seconds);
        final double ratio=distance<1e-6 ? 1 : Math.min(1,this.speed*seconds/distance);
        this.actor.x+=x*ratio;
        this.actor.y+=y*ratio;
        if (this.rotate) {
            final double turn=Math.IEEEremainder(Math.toDegrees(Math.atan2(y,x))-this.actor.angle,360);
            this.actor.angle+=Math.copySign(Math.min(this.angularSpeed*seconds,Math.abs(turn)),turn);
        }
        if (ratio==1) { this.route.removeFirst(); }
    }
}