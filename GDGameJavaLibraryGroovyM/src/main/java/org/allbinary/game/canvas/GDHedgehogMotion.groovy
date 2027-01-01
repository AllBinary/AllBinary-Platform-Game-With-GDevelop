/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.ArrayList;
import java.util.IdentityHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;

/** Fixed-step ground and air motion on a Tiled polygon profile. */
@groovy.transform.CompileStatic
public final class GDHedgehogMotion {
    private static final class Body {
        @groovy.transform.PackageScope double x;

        @groovy.transform.PackageScope double y;

        @groovy.transform.PackageScope double vx;

        @groovy.transform.PackageScope double vy;

        @groovy.transform.PackageScope boolean grounded;

        @groovy.transform.PackageScope boolean placed;

        @groovy.transform.PackageScope boolean left;

        @groovy.transform.PackageScope boolean right;

        @groovy.transform.PackageScope boolean jump;

        @groovy.transform.PackageScope boolean previousJump;

        Body(final GDGameLayer layer) {
            this.@x = layer.getXP();
            this.@y = layer.getYP();
        }

    }

    public static final class Profile {
        private final ArrayList<int[]> edges = new ArrayList<>();

        public Profile(final String encoded) {
            int index = 0;
            while (index < encoded.length()) {
                final int[] edge = new int[4];
                for (int i = 0; i < edge.length; i++) {
                    final int end = encoded.indexOf(((int) (',' as char)), index);
                    edge[i] = Integer.parseInt(encoded.substring(index, end));
                    index = end + 1;
                }
                this.edges.add(edge);
            }
        }

        private double support(final double x, final double bottom, final double above, final double below) {
            double nearest = Double.POSITIVE_INFINITY;
            for (int i = 0; i < this.edges.size(); i++) {
                final int[] edge = this.edges.get(i);
                if (x < edge[0] || x >= edge[2]) {
                    continue;
                }
                final double y = edge[1] + (x - edge[0]) * (edge[3] - edge[1]) / (edge[2] - edge[0]);
                if (bottom - above <= y && y <= bottom + below) {
                    nearest = Math.min(nearest, y);
                }
            }
            return nearest;
        }

    }

    private final IdentityHashMap<GDGameLayer, Body> bodies = new IdentityHashMap<>();

    private Body body(final GDGameLayer layer) {
        if (!this.bodies.containsKey(layer)) {
            this.bodies.put(layer, new Body(layer));
        }
        return this.bodies.get(layer);
    }

    @groovy.transform.PackageScope void reset() {
        this.bodies.clear();
    }

    @groovy.transform.PackageScope void control(final GDGameLayer layer, final String control) {
        final Body body = this.body(layer);
        if ('Left'.equals(control)) {
            body.@left = true;
        } else if ('Right'.equals(control)) {
            body.@right = true;
        } else if ('Jump'.equals(control)) {
            body.@jump = true;
        }
    }

    private static double approach(final double value, final double target, final double change) {
        return value < target ? Math.min(target, value + change) : Math.max(target, value - change);
    }

    public void step(final GDGameLayer layer, final GDInstructionState state, final Profile profile, final long milliseconds, final String name, final boolean controls, final double gravity, final double jump, final double maxSpeed, final double fallLimit, final double acceleration, final double airAcceleration, final double friction, final double braking, final double jumpReducer, final double originToFoot, final double sensor) throws Exception {
        final Body body = this.body(layer);
        final GDObject anyType = layer.@gdObject;
        final double foot = anyType.@height;
        if (controls) {
            body.@left |= state.held('Left');
            body.@right |= state.held('Right');
            body.@jump |= state.held('Space');
        }
        if (Math.round(body.@x) != layer.getXP() || Math.round(body.@y) != layer.getYP()) {
            body.@x = layer.getXP();
            body.@y = layer.getYP();
            body.@grounded = false;
        }
        if (!body.@placed) {
            // GDevelop places the sprite by its origin. The layer draws from the upper left.
            body.@y -= foot - originToFoot;
            body.@placed = true;
        }
        final int direction = (body.@right ? 1 : 0) - (body.@left ? 1 : 0);
        if (!body.@jump && body.@previousJump && body.@vy < -jump * jumpReducer) {
            body.@vy = -jump * jumpReducer;
        }
        final int steps = Math.max(1, ((int) Math.ceil(Math.min(100, milliseconds) / 8.0d)));
        final double dt = Math.min(100, milliseconds) * 0.001d / steps;
        for (int i = 0; i < steps; i++) {
            final double bottom = body.@y + foot;
            final double rate = body.@grounded ? (direction == 0 ? friction : (body.@vx * direction < 0 ? braking : acceleration)) : airAcceleration;
            if (direction != 0 || body.@grounded) {
                body.@vx = GDHedgehogMotion.approach(body.@vx, direction * maxSpeed, rate * dt);
            }
            if (body.@grounded && body.@jump && !body.@previousJump) {
                body.@vy = -jump;
                body.@grounded = false;
            }
            final double dx = body.@vx * dt;
            body.@x += dx;
            body.@vy = Math.min(fallLimit, body.@vy + gravity * dt);
            final double dy = body.@vy * dt;
            final double snap = body.@grounded ? Math.max(3, Math.abs(dx) + 1) : 1;
            final double surface = profile.support(body.@x + sensor, bottom, snap, Math.max(snap, dy));
            if (body.@vy >= 0 && Double.isFinite(surface)) {
                body.@y = surface - foot;
                body.@vy = 0;
                body.@grounded = true;
            } else {
                body.@grounded = false;
                body.@y += dy;
            }
        }
        anyType.setX(((int) Math.round(body.@x)));
        anyType.setY(((int) Math.round(body.@y)));
        layer.updatePosition();
        final String prefix = '__behavior.' + name + '.';
        state.@variables.set(anyType, prefix + 'GroundSpeed', body.@vx);
        state.@variables.set(anyType, prefix + 'SpeedX', body.@vx);
        state.@variables.set(anyType, prefix + 'SpeedY', body.@vy);
        state.@variables.set(anyType, prefix + 'IsOnFloor', body.@grounded);
        state.@variables.set(anyType, prefix + 'IsJumping', !body.@grounded && body.@vy < 0);
        state.@variables.set(anyType, prefix + 'IsLeftKeyPressed', body.@left);
        state.@variables.set(anyType, prefix + 'IsRightKeyPressed', body.@right);
        body.@previousJump = body.@jump;
        body.@left = false;
        body.@right = false;
        body.@jump = false;
    }

}


