package org.allbinary.game.canvas;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;

/** Top-down controls integrated in seconds, retaining subpixel motion between frames. */
public final class GDTopDownMotion {
    private static final class Motion {
        double vx;
        double vy;
        double remainderX;
        double remainderY;
        double remainderAngle;
        int controls;
        final ArrayList<GDGameLayer> barriers = new ArrayList<>();
    }

    private final WeakHashMap<GDGameLayer,Motion> motions = new WeakHashMap<>();

    private final HashMap<String, int[][]> bounds = new HashMap<>();

    public void reset() {
        this.motions.clear();
        this.bounds.clear();
    }

    public boolean needsBounds() { return this.bounds.isEmpty(); }

    public void registerBounds(final String name, final int animation, final double originX,
            final double originY, final double[][] polygons) {
        final ArrayList<int[]> rectangles = new ArrayList<>();
        for (final double[] points : polygons) {
            if (points.length < 6) { continue; }
            double left = points[0];
            double right = left;
            double top = points[1];
            double bottom = top;
            for (int i = 2; i < points.length; i+=2) {
                left = Math.min(left, points[i]);
                right = Math.max(right, points[i]);
                top = Math.min(top, points[i+1]);
                bottom = Math.max(bottom, points[i+1]);
            }
            if (right > left && bottom > top) {
                rectangles.add(new int[]{(int)Math.floor(left-originX),(int)Math.floor(top-originY),
                        (int)Math.ceil(right-originX),(int)Math.ceil(bottom-originY)});
            }
        }
        this.bounds.put(name + "/" + animation,rectangles.toArray(new int[0][]));
    }

    private Motion motion(final GDGameLayer layer) {
        if (!this.motions.containsKey(layer)) { this.motions.put(layer,new Motion()); }
        return this.motions.get(layer);
    }

    boolean moving(final GDGameLayer layer) {
        final Motion body = this.motions.get(layer);
        return body != null && (body.vx != 0 || body.vy != 0);
    }

    void control(final GDGameLayer layer, final String name) {
        final Motion body = this.motion(layer);
        if ("Left".equalsIgnoreCase(name)) { body.controls |= 1; }
        if ("Right".equalsIgnoreCase(name)) { body.controls |= 2; }
        if ("Up".equalsIgnoreCase(name)) { body.controls |= 4; }
        if ("Down".equalsIgnoreCase(name)) { body.controls |= 8; }
    }

    void separate(final GDGameLayer layer, final GDGameLayer obstacle) {
        final Motion body = this.motion(layer);
        if (!body.barriers.contains(obstacle)) { body.barriers.add(obstacle); }
        this.pushOut(layer,obstacle,body);
    }

    private void pushOut(final GDGameLayer layer, final GDGameLayer obstacle, final Motion body) {
        final int[] surfaces=obstacle.tileSurfaces;
        if (surfaces!=GDGameLayer.NO_TILE_SURFACES) {
            for (int i=0;i<surfaces.length;i+=4) {
                this.separateRectangle(layer,body,obstacle.getXP()+surfaces[i],obstacle.getYP()+surfaces[i+1],
                        obstacle.getXP()+surfaces[i+2],obstacle.getYP()+surfaces[i+3]);
            }
            return;
        }
        final String key = obstacle.gdObject.name + "/" + obstacle.gdObject.animation;
        if (this.bounds.containsKey(key)) {
            for (final int[] rectangle : this.bounds.get(key)) {
                this.separateRectangle(layer,body,obstacle.getXP()+rectangle[0],obstacle.getYP()+rectangle[1],
                        obstacle.getXP()+rectangle[2],obstacle.getYP()+rectangle[3]);
            }
        } else {
            this.separateRectangle(layer,body,obstacle.getXP(),obstacle.getYP(),
                    obstacle.getXP()+obstacle.gdObject.width,obstacle.getYP()+obstacle.gdObject.height);
        }
    }

    private void separateRectangle(final GDGameLayer layer, final Motion body, final int minX,
            final int minY, final int maxX, final int maxY) {
        final int x = layer.getXP();
        final int y = layer.getYP();
        final String key = layer.gdObject.name + "/" + layer.gdObject.animation;
        final int[][] shapes = this.bounds.get(key);
        // The moving sprite may have a small, offset collider such as a character's feet.
        if (shapes != null) {
            for (final int[] shape : shapes) {
                this.resolveOverlap(layer, body, layer.getXP()+shape[2]-minX, maxX-layer.getXP()-shape[0],
                        layer.getYP()+shape[3]-minY, maxY-layer.getYP()-shape[1]);
            }
        } else {
            this.resolveOverlap(layer, body, x+layer.gdObject.width-minX, maxX-x, y+layer.gdObject.height-minY, maxY-y);
        }
    }

    private void resolveOverlap(final GDGameLayer layer, final Motion body, final int left, final int right,
            final int top, final int bottom) {
        final int x = layer.getXP();
        final int y = layer.getYP();
        if (left<=0 || right<=0 || top<=0 || bottom<=0) { return; }
        if (Math.min(left,right)<Math.min(top,bottom)) {
            layer.setPosition(x+(left<right ? -left : right),y,layer.getZP());
            body.vx = 0;
            body.remainderX = 0;
        } else {
            layer.setPosition(x,y+(top<bottom ? -top : bottom),layer.getZP());
            body.vy = 0;
            body.remainderY = 0;
        }
        layer.updateGDObject(0);
    }

    public void step(final GDGameLayer layer, final GDInstructionState state, final long elapsed,
            final boolean defaults, final boolean diagonals, final double speed, final double acceleration,
            final double deceleration, final boolean rotate, final double turnRate, final double offset,
            final double movementOffset) throws Exception {
        final Motion body = this.motion(layer);
        final double dt = Math.max(0,elapsed)*0.001;
        final int keys = body.controls;
        body.controls = 0;
        final int x = ((keys&2)!=0 || defaults && state.held("Right") ? 1 : 0)
                - ((keys&1)!=0 || defaults && state.held("Left") ? 1 : 0);
        final int y = !diagonals && x!=0 ? 0 : ((keys&8)!=0 || defaults && state.held("Down") ? 1 : 0)
                - ((keys&4)!=0 || defaults && state.held("Up") ? 1 : 0);
        final boolean active = x!=0 || y!=0;
        final double heading = Math.atan2(y,x)+Math.toRadians(movementOffset);
        final double goalX = active ? speed*Math.cos(heading) : 0;
        final double goalY = active ? speed*Math.sin(heading) : 0;
        final double difference = Math.hypot(goalX-body.vx,goalY-body.vy);
        final double limit = dt*(active ? acceleration : deceleration);
        if (difference <= limit) {
            body.vx = goalX;
            body.vy = goalY;
        } else {
            body.vx += (goalX-body.vx)*limit/difference;
            body.vy += (goalY-body.vy)*limit/difference;
        }
        if (!this.moving(layer)) { body.barriers.clear(); return; }
        body.remainderX += body.vx*dt;
        body.remainderY += body.vy*dt;
        final int dx = (int)body.remainderX;
        final int dy = (int)body.remainderY;
        body.remainderX -= dx;
        body.remainderY -= dy;
        if (rotate) {
            final double diff = Math.IEEEremainder(Math.toDegrees(Math.atan2(body.vy,body.vx))+offset-layer.gdObject.Angle(),360);
            body.remainderAngle += Math.max(-turnRate*dt,Math.min(diff,turnRate*dt));
            final int change = (int)body.remainderAngle;
            body.remainderAngle -= change;
            if (change != 0) { layer.gdObject.setAngle((short)(layer.gdObject.Angle()+change),layer); }
        }
        layer.setPosition(layer.getXP()+dx,layer.getYP()+dy,layer.getZP());
        layer.updateGDObject(elapsed);
        for (final GDGameLayer barrier : body.barriers) {
            if (!barrier.isDestroyed()) { this.pushOut(layer,barrier,body); }
        }
        body.barriers.clear();
    }
}
