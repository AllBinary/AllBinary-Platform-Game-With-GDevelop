package org.allbinary.game.canvas;

import java.util.ArrayList;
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

    public void reset() { this.motions.clear(); }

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
        final int x = layer.getXP();
        final int y = layer.getYP();
        final int left = x + layer.gdObject.width - obstacle.getXP();
        final int right = obstacle.getXP() + obstacle.gdObject.width - x;
        final int top = y + layer.gdObject.height - obstacle.getYP();
        final int bottom = obstacle.getYP() + obstacle.gdObject.height - y;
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
