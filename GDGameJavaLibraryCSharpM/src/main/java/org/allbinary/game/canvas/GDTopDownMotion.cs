// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;

namespace org.allbinary.game.canvas;

// Top-down controls integrated in seconds, retaining subpixel motion between frames. 
public class GDTopDownMotion
{
    public class Motion
    {
        public double vx = 0.0;
        public double vy = 0.0;
        public double remainderX = 0.0;
        public double remainderY = 0.0;
        public double remainderAngle = 0.0;
        public double movementAngle = 0.0;
        public double speedSetting = ((double) (-1));
        public double decelerationSetting = ((double) (-1));
        public int defaultControls = -1;
        public int controls = 0;
        public int cellSize = 0;
        public int offsetX = 0;
        public int offsetY = 0;
        public bool brakingX = false;
        public bool brakingY = false;
        public bool pixelIsometric = false;
        public bool navigationCollision = false;
        public int targetX = 0;
        public int targetY = 0;
        public readonly ArrayList<GDGameLayer> barriers = new ArrayList<GDGameLayer>();
    }
    private readonly WeakHashMap<GDGameLayer, Motion> motions = new WeakHashMap<GDGameLayer, Motion>();
    private readonly HashMap<string, int[][]> bounds = new HashMap<string, int[][]>();
    public virtual void reset()
    {
        this.motions.clear();
        this.bounds.clear();
    }

    public virtual void grid(GDGameLayer layer, int cellSize, int offsetX, int offsetY)
    {
        Motion motion = this.motion(layer);
        motion.cellSize = cellSize;
        motion.offsetX = offsetX;
        motion.offsetY = offsetY;
    }

    public virtual bool usesGrid(GDGameLayer layer)
    {
        return this.motions.containsKey(layer) && this.motions.get(layer).cellSize > 0;
    }

    public virtual double velocity(GDGameLayer layer, bool horizontal)
    {
        Motion motion = this.motion(layer);
        return (horizontal ? motion.vx : motion.vy);
    }

    public virtual double angle(GDGameLayer layer)
    {
        return this.motion(layer).movementAngle;
    }

    private static int stoppingCell(int position, double speed, double deceleration, int cellSize, int offset)
    {
        double distance = (deceleration > 0.0 ? speed * JavaOps.abs(speed) / (2.0 * deceleration) : 0);
        double index = (((double) (position - offset)) + distance) / ((double) cellSize);
        return offset + cellSize * ((int) ((speed < 0.0 ? Math.Floor(index) : Math.Ceiling(index))));
    }

    private static double arrivalVelocity(int distance, double limit, double deceleration, double dt)
    {
        if (dt <= 0.0) {
            return 0.0;
        }
        double speed = (deceleration > 0.0 ? Math.Min(limit, Math.Sqrt(2.0 * deceleration * JavaOps.abs(distance))) : limit);
        return Math.CopySign(Math.Min(speed, JavaOps.abs(distance) / dt), distance);
    }

    // throws Exception
    public virtual void animateDirection(GDGameLayer layer, string prefix, int directions, double offset)
    {
        Motion body = this.motion(layer);
        if (directions < 1 || !this.moving(layer)) {
            return;
        }
        double degrees = ((Math.Atan2(body.vy, body.vx)) * 57.29577951308232) - offset;
        int heading = global::java.lang.JavaMath.floorMod(((int) global::java.lang.JavaMath.round(degrees * ((double) directions) / 360.0)), directions);
        string animation = layer.gdObject.getAnimation(JavaText.of(prefix) + heading);
        if (layer.gdObject.setAnimation(animation)) {
            layer.resetAnimation();
        }
    }

    public virtual bool active(GDGameLayer layer, GDInstructionState state, string behavior)
    {
        if (state.enabled(layer, behavior)) {
            return true;
        }
        Motion body = this.motion(layer);
        body.controls = 0;
        body.vx = 0;
        body.vy = 0;
        body.remainderX = 0;
        body.remainderY = 0;
        body.brakingX = false;
        body.brakingY = false;
        body.barriers.clear();
        return false;
    }

    public virtual void usePixelIsometry(GDGameLayer layer)
    {
        this.motion(layer).pixelIsometric = true;
    }

    public virtual bool needsBounds()
    {
        return this.bounds.isEmpty();
    }

    public virtual void registerBounds(string name, int animation, double originX, double originY, double[][] polygons)
    {
        ArrayList<int[]> rectangles = new ArrayList<int[]>();
        foreach (double[] points in polygons) {
            if (points.Length < 6) {
                continue;
            }
            double left = points[0];
            double right = left;
            double top = points[1];
            double bottom = top;
            for (int i = 2; i < points.Length; i += 2) {
                left = Math.Min(left, points[i]);
                right = Math.Max(right, points[i]);
                top = Math.Min(top, points[i + 1]);
                bottom = Math.Max(bottom, points[i + 1]);
            }
            if (right > left && bottom > top) {
                rectangles.add(new int[] { ((int) Math.Floor(left - originX)), ((int) Math.Floor(top - originY)), ((int) Math.Ceiling(right - originX)), ((int) Math.Ceiling(bottom - originY)) });
            }
        }
        this.bounds.put(JavaText.of(name) + "/" + animation, rectangles.toArray(new int[0][]));
    }

    private Motion motion(GDGameLayer layer)
    {
        if (!this.motions.containsKey(layer)) {
            this.motions.put(layer, new Motion());
        }
        return this.motions.get(layer);
    }

    public virtual bool movingAround(GDGameLayer layer, double center, double tolerance)
    {
        if (!this.moving(layer)) {
            return false;
        }
        Motion body = this.motion(layer);
        double delta = ((Math.Atan2(body.vy, body.vx)) * 57.29577951308232) - center;
        return JavaOps.abs(global::java.lang.JavaMath.IEEEremainder(delta, 360.0)) <= tolerance;
    }

    public virtual bool moving(GDGameLayer layer)
    {
        Motion body = this.motions.get(layer);
        return body != null && (body.vx != 0 || body.vy != 0);
    }

    public virtual void remappedControls(GDGameLayer layer, GDInstructionState state, string behavior, string up, string left, string down, string right)
    {
        if (!state.enabled(layer, behavior)) {
            return;
        }
        if (!(up.Length == 0) && state.held(up)) {
            this.control(layer, "Up");
        }
        if (!(left.Length == 0) && state.held(left)) {
            this.control(layer, "Left");
        }
        if (!(down.Length == 0) && state.held(down)) {
            this.control(layer, "Down");
        }
        if (!(right.Length == 0) && state.held(right)) {
            this.control(layer, "Right");
        }
    }

    public virtual void control(GDGameLayer layer, string name)
    {
        Motion body = this.motion(layer);
        if (string.Equals("Left", name, StringComparison.OrdinalIgnoreCase)) {
            body.controls |= 1;
        }
        if (string.Equals("Right", name, StringComparison.OrdinalIgnoreCase)) {
            body.controls |= 2;
        }
        if (string.Equals("Up", name, StringComparison.OrdinalIgnoreCase)) {
            body.controls |= 4;
        }
        if (string.Equals("Down", name, StringComparison.OrdinalIgnoreCase)) {
            body.controls |= 8;
        }
    }

    public virtual void useNavigationCollision(GDGameLayer layer)
    {
        this.motion(layer).navigationCollision = true;
    }

    public virtual void separate(GDGameLayer layer, GDGameLayer obstacle)
    {
        Motion body = this.motion(layer);
        if (!body.barriers.contains(obstacle)) {
            body.barriers.add(obstacle);
        }
        this.pushOut(layer, obstacle, body);
    }

    private void pushOut(GDGameLayer layer, GDGameLayer obstacle, Motion body)
    {
        int[] surfaces = obstacle.tileSurfaces;
        if (surfaces != GDGameLayer.NO_TILE_SURFACES) {
            for (int i = 0; i < surfaces.Length; i += 4) {
                this.separateRectangle(layer, body, obstacle.getXP() + surfaces[i], obstacle.getYP() + surfaces[i + 1], obstacle.getXP() + surfaces[i + 2], obstacle.getYP() + surfaces[i + 3]);
            }
            return;
        }
        string key = JavaText.of(obstacle.gdObject.name) + "/" + JavaText.of(obstacle.gdObject.animation);
        if (this.bounds.containsKey(key)) {
            foreach (int[] rectangle in this.bounds.get(key)) {
                this.separateRectangle(layer, body, obstacle.getXP() + rectangle[0], obstacle.getYP() + rectangle[1], obstacle.getXP() + rectangle[2], obstacle.getYP() + rectangle[3]);
            }
        } else {
            this.separateRectangle(layer, body, obstacle.getXP(), obstacle.getYP(), JavaOps.plus(obstacle.getXP(), obstacle.gdObject.width), JavaOps.plus(obstacle.getYP(), obstacle.gdObject.height));
        }
    }

    private void separateRectangle(GDGameLayer layer, Motion body, int minX, int minY, int maxX, int maxY)
    {
        int x = layer.getXP();
        int y = layer.getYP();
        string key = JavaText.of(layer.gdObject.name) + "/" + JavaText.of(layer.gdObject.animation);
        int[][] shapes = this.bounds.get(key);
        if (shapes != null) {
            foreach (int[] shape in shapes) {
                this.resolveOverlap(layer, body, layer.getXP() + shape[2] - minX, maxX - layer.getXP() - shape[0], layer.getYP() + shape[3] - minY, maxY - layer.getYP() - shape[1]);
            }
        } else {
            this.resolveOverlap(layer, body, x + layer.gdObject.width - minX, maxX - x, y + layer.gdObject.height - minY, maxY - y);
        }
    }

    private void resolveOverlap(GDGameLayer layer, Motion body, int left, int right, int top, int bottom)
    {
        int x = layer.getXP();
        int y = layer.getYP();
        if (left <= 0 || right <= 0 || top <= 0 || bottom <= 0) {
            return;
        }
        if (Math.Min(left, right) < Math.Min(top, bottom)) {
            layer.setPosition(x + ((left < right ? -left : right)), y, layer.getZP());
            body.vx = 0;
            body.remainderX = 0;
        } else {
            layer.setPosition(x, y + ((top < bottom ? -top : bottom)), layer.getZP());
            body.vy = 0;
            body.remainderY = 0;
        }
        layer.updateGDObject(0);
    }

    public virtual void ignoreDefaultControls(GDGameLayer layer, bool ignore)
    {
        this.motion(layer).defaultControls = (ignore ? 0 : 1);
    }

    public virtual double setting(GDGameLayer layer, bool speed, double initial)
    {
        Motion motion = this.motion(layer);
        double setting = (speed ? motion.speedSetting : motion.decelerationSetting);
        return (setting < 0.0 ? initial : setting);
    }

    public virtual void configure(GDGameLayer layer, bool speed, double value)
    {
        if (speed) {
            this.motion(layer).speedSetting = Math.Max(0, value);
        } else {
            this.motion(layer).decelerationSetting = Math.Max(0, value);
        }
    }

    // throws Exception
    public virtual void step(GDGameLayer layer, GDInstructionState state, long elapsed, bool initialControls, bool diagonals, double defaultSpeed, double acceleration, double defaultDeceleration, bool rotate, double turnRate, double offset, double movementOffset)
    {
        Motion body = this.motion(layer);
        double speed = (body.speedSetting < 0 ? defaultSpeed : body.speedSetting);
        bool defaults = (body.defaultControls < 0 ? initialControls : body.defaultControls == 1);
        double deceleration = (body.decelerationSetting < 0 ? defaultDeceleration : body.decelerationSetting);
        double dt = Math.Max(0, elapsed) * 0.001;
        int keys = body.controls;
        body.controls = 0;
        int x = (((keys & 2) != 0 || defaults && state.held("Right") ? 1 : 0)) - (((keys & 1) != 0 || defaults && state.held("Left") ? 1 : 0));
        int y = (!diagonals && x != 0 ? 0 : (((keys & 8) != 0 || defaults && state.held("Down") ? 1 : 0)) - (((keys & 4) != 0 || defaults && state.held("Up") ? 1 : 0)));
        bool grid = body.cellSize > 0 && movementOffset == 0.0;
        bool brakeX = grid && x == 0 && JavaOps.abs(body.vx) > 0.00001;
        bool brakeY = grid && y == 0 && JavaOps.abs(body.vy) > 0.00001;
        if (brakeX && !body.brakingX) {
            body.targetX = GDTopDownMotion.stoppingCell(layer.getXP(), body.vx, deceleration, body.cellSize, body.offsetX);
        }
        if (brakeY && !body.brakingY) {
            body.targetY = GDTopDownMotion.stoppingCell(layer.getYP(), body.vy, deceleration, body.cellSize, body.offsetY);
        }
        body.brakingX = brakeX;
        body.brakingY = brakeY;
        bool active = x != 0 || y != 0;
        double heading = Math.Atan2(y, x) + ((movementOffset) * 0.017453292519943295);
        double goalX = (active ? speed * Math.Cos(heading) : 0);
        double goalY = (active ? speed * Math.Sin(heading) : 0);
        double difference = global::java.lang.JavaMath.hypot(goalX - body.vx, goalY - body.vy);
        double limit = dt * ((active ? acceleration : deceleration));
        if (difference <= limit) {
            body.vx = goalX;
            body.vy = goalY;
        } else {
            body.vx += (goalX - body.vx) * limit / difference;
            body.vy += (goalY - body.vy) * limit / difference;
        }
        if (brakeX) {
            body.vx = GDTopDownMotion.arrivalVelocity(body.targetX - layer.getXP(), speed, deceleration, dt);
            if (!diagonals) {
                body.vy = 0;
            }
        }
        if (brakeY) {
            body.vy = GDTopDownMotion.arrivalVelocity(body.targetY - layer.getYP(), speed, deceleration, dt);
            if (!diagonals) {
                body.vx = 0;
            }
        }
        if (!this.moving(layer)) {
            body.barriers.clear();
            return;
        }
        body.movementAngle = ((Math.Atan2(body.vy, body.vx)) * 57.29577951308232);
        if (body.pixelIsometric) {
            double projected = Math.Sqrt(0.5) * dt;
            body.remainderX += (body.vx - body.vy) * projected;
            body.remainderY += (body.vx + body.vy) * projected * 0.5;
        } else {
            body.remainderX += body.vx * dt;
            body.remainderY += body.vy * dt;
        }
        int dx = ((int) body.remainderX);
        int dy = ((int) body.remainderY);
        body.remainderX -= dx;
        body.remainderY -= dy;
        if (rotate) {
            double diff = global::java.lang.JavaMath.IEEEremainder(((Math.Atan2(body.vy, body.vx)) * 57.29577951308232) + offset - layer.gdObject.Angle(), 360);
            body.remainderAngle += Math.Max(-turnRate * dt, Math.Min(diff, turnRate * dt));
            int change = ((int) body.remainderAngle);
            body.remainderAngle -= change;
            if (change != 0) {
                layer.gdObject.setAngle(((short) (layer.gdObject.Angle() + change)), layer);
            }
        }
        if (brakeX && layer.getXP() + dx == body.targetX) {
            body.vx = 0;
            body.remainderX = 0;
        }
        if (brakeY && layer.getYP() + dy == body.targetY) {
            body.vy = 0;
            body.remainderY = 0;
        }
        int nextX = layer.getXP() + dx;
        int nextY = layer.getYP() + dy;
        if (body.navigationCollision && !state.navigation.traversable(nextX, nextY)) {
            if (state.navigation.traversable(nextX, layer.getYP())) {
                nextY = layer.getYP();
            } else if (state.navigation.traversable(layer.getXP(), nextY)) {
                nextX = layer.getXP();
            } else {
                nextX = layer.getXP();
                nextY = layer.getYP();
            }
        }
        body.navigationCollision = false;
        layer.setPosition(nextX, nextY, layer.getZP());
        layer.updateGDObject(elapsed);
        foreach (GDGameLayer barrier in body.barriers) {
            if (!barrier.isDestroyed()) {
                this.pushOut(layer, barrier, body);
            }
        }
        body.barriers.clear();
    }

}

