/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;

/** Top-down controls integrated in seconds, retaining subpixel motion between frames. */
@groovy.transform.CompileStatic
public final class GDTopDownMotion {
    private static final class Motion {
        @groovy.transform.PackageScope double vx;

        @groovy.transform.PackageScope double vy;

        @groovy.transform.PackageScope double remainderX;

        @groovy.transform.PackageScope double remainderY;

        @groovy.transform.PackageScope double remainderAngle;

        @groovy.transform.PackageScope double movementAngle;

        @groovy.transform.PackageScope double speedSetting = -1;

        @groovy.transform.PackageScope double decelerationSetting = -1;

        @groovy.transform.PackageScope int defaultControls = -1;

        @groovy.transform.PackageScope int controls;

        @groovy.transform.PackageScope int cellSize;

        @groovy.transform.PackageScope int offsetX;

        @groovy.transform.PackageScope int offsetY;

        @groovy.transform.PackageScope boolean brakingX;

        @groovy.transform.PackageScope boolean brakingY;

        @groovy.transform.PackageScope boolean pixelIsometric;

        @groovy.transform.PackageScope boolean navigationCollision;

        @groovy.transform.PackageScope int targetX;

        @groovy.transform.PackageScope int targetY;

        @groovy.transform.PackageScope final ArrayList<GDGameLayer> barriers = new ArrayList<>();

    }

    private final WeakHashMap<GDGameLayer, Motion> motions = new WeakHashMap<>();

    private final HashMap<String, int[][]> bounds = new HashMap<>();

    public void reset() {
        this.motions.clear();
        this.bounds.clear();
    }

    public void grid(final GDGameLayer layer, final int cellSize, final int offsetX, final int offsetY) {
        final Motion motion = this.motion(layer);
        motion.@cellSize = cellSize;
        motion.@offsetX = offsetX;
        motion.@offsetY = offsetY;
    }

    @groovy.transform.PackageScope boolean usesGrid(final GDGameLayer layer) {
        return this.motions.containsKey(layer) && this.motions.get(layer).@cellSize > 0;
    }

    @groovy.transform.PackageScope double velocity(final GDGameLayer layer, final boolean horizontal) {
        final Motion motion = this.motion(layer);
        return horizontal ? motion.@vx : motion.@vy;
    }

    @groovy.transform.PackageScope double angle(final GDGameLayer layer) {
        return this.motion(layer).@movementAngle;
    }

    private static int stoppingCell(final int position, final double speed, final double deceleration, final int cellSize, final int offset) {
        final double distance = deceleration > 0 ? speed * Math.abs(speed) / (2 * deceleration) : 0;
        final double index = (position - offset + distance) / cellSize;
        return offset + cellSize * ((int) (speed < 0 ? Math.floor(index) : Math.ceil(index)));
    }

    private static double arrivalVelocity(final int distance, final double limit, final double deceleration, final double dt) {
        if (dt <= 0) {
            return 0;
        }
        final double speed = deceleration > 0 ? Math.min(limit, Math.sqrt(2 * deceleration * Math.abs(distance))) : limit;
        return Math.copySign(Math.min(speed, Math.abs(distance) / dt), distance);
    }

    public void animateDirection(final GDGameLayer layer, final String prefix, final int directions, final double offset) throws Exception {
        final Motion body = this.motion(layer);
        if (directions < 1 || !this.moving(layer)) {
            return;
        }
        final double degrees = Math.toDegrees(Math.atan2(body.@vy, body.@vx)) - offset;
        final int heading = Math.floorMod(((int) Math.round(degrees * directions / 360.0d)), directions);
        final String animation = layer.@gdObject.getAnimation(prefix + heading);
        if (layer.@gdObject.setAnimation(animation)) {
            layer.resetAnimation();
        }
    }

    public boolean active(final GDGameLayer layer, final GDInstructionState state, final String behavior) {
        if (state.enabled(layer, behavior)) {
            return true;
        }
        final Motion body = this.motion(layer);
        body.@controls = 0;
        body.@vx = 0;
        body.@vy = 0;
        body.@remainderX = 0;
        body.@remainderY = 0;
        body.@brakingX = false;
        body.@brakingY = false;
        body.@barriers.clear();
        return false;
    }

    public void usePixelIsometry(final GDGameLayer layer) {
        this.motion(layer).@pixelIsometric = true;
    }

    public boolean needsBounds() {
        return this.bounds.isEmpty();
    }

    public void registerBounds(final String name, final int animation, final double originX, final double originY, final double[][] polygons) {
        final ArrayList<int[]> rectangles = new ArrayList<>();
        for (final double[] points : polygons) {
            if (points.length < 6) {
                continue;
            }
            double left = points[0];
            double right = left;
            double top = points[1];
            double bottom = top;
            for (int i = 2; i < points.length; i += 2) {
                left = Math.min(left, points[i]);
                right = Math.max(right, points[i]);
                top = Math.min(top, points[i + 1]);
                bottom = Math.max(bottom, points[i + 1]);
            }
            if (right > left && bottom > top) {
                rectangles.add(new int[] {((int) Math.floor(left - originX)), ((int) Math.floor(top - originY)), ((int) Math.ceil(right - originX)), ((int) Math.ceil(bottom - originY))});
            }
        }
        this.bounds.put(name + '/' + animation, rectangles.toArray(new int[0][]));
    }

    private Motion motion(final GDGameLayer layer) {
        if (!this.motions.containsKey(layer)) {
            this.motions.put(layer, new Motion());
        }
        return this.motions.get(layer);
    }

    @groovy.transform.PackageScope boolean movingAround(final GDGameLayer layer, final double center, final double tolerance) {
        if (!this.moving(layer)) {
            return false;
        }
        final Motion body = this.motion(layer);
        final double delta = Math.toDegrees(Math.atan2(body.@vy, body.@vx)) - center;
        return Math.abs(Math.IEEEremainder(delta, 360.0d)) <= tolerance;
    }

    @groovy.transform.PackageScope boolean moving(final GDGameLayer layer) {
        final Motion body = this.motions.get(layer);
        return body != null && (body.@vx != 0 || body.@vy != 0);
    }

    public void remappedControls(final GDGameLayer layer, final GDInstructionState state, final String behavior, final String up, final String left, final String down, final String right) {
        if (!state.enabled(layer, behavior)) {
            return;
        }
        if (!up.isEmpty() && state.held(up)) {
            this.control(layer, 'Up');
        }
        if (!left.isEmpty() && state.held(left)) {
            this.control(layer, 'Left');
        }
        if (!down.isEmpty() && state.held(down)) {
            this.control(layer, 'Down');
        }
        if (!right.isEmpty() && state.held(right)) {
            this.control(layer, 'Right');
        }
    }

    @groovy.transform.PackageScope void control(final GDGameLayer layer, final String name) {
        final Motion body = this.motion(layer);
        if ('Left'.equalsIgnoreCase(name)) {
            body.@controls |= 1;
        }
        if ('Right'.equalsIgnoreCase(name)) {
            body.@controls |= 2;
        }
        if ('Up'.equalsIgnoreCase(name)) {
            body.@controls |= 4;
        }
        if ('Down'.equalsIgnoreCase(name)) {
            body.@controls |= 8;
        }
    }

    @groovy.transform.PackageScope void useNavigationCollision(final GDGameLayer layer) {
        this.motion(layer).@navigationCollision = true;
    }

    @groovy.transform.PackageScope void separate(final GDGameLayer layer, final GDGameLayer obstacle) {
        final Motion body = this.motion(layer);
        if (!body.@barriers.contains(obstacle)) {
            body.@barriers.add(obstacle);
        }
        this.pushOut(layer, obstacle, body);
    }

    private void pushOut(final GDGameLayer layer, final GDGameLayer obstacle, final Motion body) {
        final int[] surfaces = obstacle.@tileSurfaces;
        if (surfaces !== GDGameLayer.NO_TILE_SURFACES) {
            for (int i = 0; i < surfaces.length; i += 4) {
                this.separateRectangle(layer, body, obstacle.getXP() + surfaces[i], obstacle.getYP() + surfaces[i + 1], obstacle.getXP() + surfaces[i + 2], obstacle.getYP() + surfaces[i + 3]);
            }
            return;
        }
        final String key = obstacle.@gdObject.@name + '/' + obstacle.@gdObject.@animation;
        if (this.bounds.containsKey(key)) {
            for (final int[] rectangle : this.bounds.get(key)) {
                this.separateRectangle(layer, body, obstacle.getXP() + rectangle[0], obstacle.getYP() + rectangle[1], obstacle.getXP() + rectangle[2], obstacle.getYP() + rectangle[3]);
            }
        } else {
            this.separateRectangle(layer, body, obstacle.getXP(), obstacle.getYP(), obstacle.getXP() + obstacle.@gdObject.@width, obstacle.getYP() + obstacle.@gdObject.@height);
        }
    }

    private void separateRectangle(final GDGameLayer layer, final Motion body, final int minX, final int minY, final int maxX, final int maxY) {
        final int x = layer.getXP();
        final int y = layer.getYP();
        final String key = layer.@gdObject.@name + '/' + layer.@gdObject.@animation;
        final int[][] shapes = this.bounds.get(key);
        // The moving sprite may have a small, offset collider such as a character's feet.
        if (shapes != null) {
            for (final int[] shape : shapes) {
                this.resolveOverlap(layer, body, layer.getXP() + shape[2] - minX, maxX - layer.getXP() - shape[0], layer.getYP() + shape[3] - minY, maxY - layer.getYP() - shape[1]);
            }
        } else {
            this.resolveOverlap(layer, body, x + layer.@gdObject.@width - minX, maxX - x, y + layer.@gdObject.@height - minY, maxY - y);
        }
    }

    private void resolveOverlap(final GDGameLayer layer, final Motion body, final int left, final int right, final int top, final int bottom) {
        final int x = layer.getXP();
        final int y = layer.getYP();
        if (left <= 0 || right <= 0 || top <= 0 || bottom <= 0) {
            return;
        }
        if (Math.min(left, right) < Math.min(top, bottom)) {
            layer.setPosition(x + (left < right ? -left : right), y, layer.getZP());
            body.@vx = 0;
            body.@remainderX = 0;
        } else {
            layer.setPosition(x, y + (top < bottom ? -top : bottom), layer.getZP());
            body.@vy = 0;
            body.@remainderY = 0;
        }
        layer.updateGDObject(0);
    }

    @groovy.transform.PackageScope void ignoreDefaultControls(final GDGameLayer layer, final boolean ignore) {
        this.motion(layer).@defaultControls = ignore ? 0 : 1;
    }

    @groovy.transform.PackageScope double setting(final GDGameLayer layer, final boolean speed, final double initial) {
        final Motion motion = this.motion(layer);
        final double setting = speed ? motion.@speedSetting : motion.@decelerationSetting;
        return setting < 0 ? initial : setting;
    }

    @groovy.transform.PackageScope void configure(final GDGameLayer layer, final boolean speed, final double value) {
        if (speed) {
            this.motion(layer).@speedSetting = Math.max(0, value);
        } else {
            this.motion(layer).@decelerationSetting = Math.max(0, value);
        }
    }

    public void step(final GDGameLayer layer, final GDInstructionState state, final long elapsed, final boolean initialControls, final boolean diagonals, final double defaultSpeed, final double acceleration, final double defaultDeceleration, final boolean rotate, final double turnRate, final double offset, final double movementOffset) throws Exception {
        final Motion body = this.motion(layer);
        final double speed = body.@speedSetting < 0 ? defaultSpeed : body.@speedSetting;
        final boolean defaults = body.@defaultControls < 0 ? initialControls : body.@defaultControls == 1;
        final double deceleration = body.@decelerationSetting < 0 ? defaultDeceleration : body.@decelerationSetting;
        final double dt = Math.max(0, elapsed) * 0.001d;
        final int keys = body.@controls;
        body.@controls = 0;
        final int x = ((keys & 2) != 0 || defaults && state.held('Right') ? 1 : 0) - ((keys & 1) != 0 || defaults && state.held('Left') ? 1 : 0);
        final int y = !diagonals && x != 0 ? 0 : ((keys & 8) != 0 || defaults && state.held('Down') ? 1 : 0) - ((keys & 4) != 0 || defaults && state.held('Up') ? 1 : 0);
        final boolean grid = body.@cellSize > 0 && movementOffset == 0;
        final boolean brakeX = grid && x == 0 && Math.abs(body.@vx) > 0.00001d;
        final boolean brakeY = grid && y == 0 && Math.abs(body.@vy) > 0.00001d;
        if (brakeX && !body.@brakingX) {
            body.@targetX = GDTopDownMotion.stoppingCell(layer.getXP(), body.@vx, deceleration, body.@cellSize, body.@offsetX);
        }
        if (brakeY && !body.@brakingY) {
            body.@targetY = GDTopDownMotion.stoppingCell(layer.getYP(), body.@vy, deceleration, body.@cellSize, body.@offsetY);
        }
        body.@brakingX = brakeX;
        body.@brakingY = brakeY;
        final boolean active = x != 0 || y != 0;
        final double heading = Math.atan2(y, x) + Math.toRadians(movementOffset);
        final double goalX = active ? speed * Math.cos(heading) : 0;
        final double goalY = active ? speed * Math.sin(heading) : 0;
        final double difference = Math.hypot(goalX - body.@vx, goalY - body.@vy);
        final double limit = dt * (active ? acceleration : deceleration);
        if (difference <= limit) {
            body.@vx = goalX;
            body.@vy = goalY;
        } else {
            body.@vx += (goalX - body.@vx) * limit / difference;
            body.@vy += (goalY - body.@vy) * limit / difference;
        }
        if (brakeX) {
            body.@vx = GDTopDownMotion.arrivalVelocity(body.@targetX - layer.getXP(), speed, deceleration, dt);
            if (!diagonals) {
                body.@vy = 0;
            }
        }
        if (brakeY) {
            body.@vy = GDTopDownMotion.arrivalVelocity(body.@targetY - layer.getYP(), speed, deceleration, dt);
            if (!diagonals) {
                body.@vx = 0;
            }
        }
        if (!this.moving(layer)) {
            body.@barriers.clear();
            return;
        }
        body.@movementAngle = Math.toDegrees(Math.atan2(body.@vy, body.@vx));
        if (body.@pixelIsometric) {
            final double projected = Math.sqrt(0.5d) * dt;
            body.@remainderX += (body.@vx - body.@vy) * projected;
            body.@remainderY += (body.@vx + body.@vy) * projected * 0.5d;
        } else {
            body.@remainderX += body.@vx * dt;
            body.@remainderY += body.@vy * dt;
        }
        final int dx = ((int) body.@remainderX);
        final int dy = ((int) body.@remainderY);
        body.@remainderX -= dx;
        body.@remainderY -= dy;
        if (rotate) {
            final double diff = Math.IEEEremainder(Math.toDegrees(Math.atan2(body.@vy, body.@vx)) + offset - layer.@gdObject.Angle(), 360);
            body.@remainderAngle += Math.max(-turnRate * dt, Math.min(diff, turnRate * dt));
            final int change = ((int) body.@remainderAngle);
            body.@remainderAngle -= change;
            if (change != 0) {
                layer.@gdObject.setAngle(((short) (layer.@gdObject.Angle() + change)), layer);
            }
        }
        if (brakeX && layer.getXP() + dx == body.@targetX) {
            body.@vx = 0;
            body.@remainderX = 0;
        }
        if (brakeY && layer.getYP() + dy == body.@targetY) {
            body.@vy = 0;
            body.@remainderY = 0;
        }
        int nextX = layer.getXP() + dx;
        int nextY = layer.getYP() + dy;
        if (body.@navigationCollision && !state.@navigation.traversable(nextX, nextY)) {
            if (state.@navigation.traversable(nextX, layer.getYP())) {
                nextY = layer.getYP();
            } else if (state.@navigation.traversable(layer.getXP(), nextY)) {
                nextX = layer.getXP();
            } else {
                nextX = layer.getXP();
                nextY = layer.getYP();
            }
        }
        body.@navigationCollision = false;
        layer.setPosition(nextX, nextY, layer.getZP());
        layer.updateGDObject(elapsed);
        for (final GDGameLayer barrier : body.@barriers) {
            if (!barrier.isDestroyed()) {
                this.pushOut(layer, barrier, body);
            }
        }
        body.@barriers.clear();
    }

}


