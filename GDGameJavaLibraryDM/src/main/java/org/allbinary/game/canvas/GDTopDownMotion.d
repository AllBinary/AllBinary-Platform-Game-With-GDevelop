// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDTopDownMotion;

import jall;
static import java_util_ArrayList;
static import java_util_HashMap;
static import java_util_WeakHashMap;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_canvas_GDInstructionState;

//Top-down controls integrated in seconds, retaining subpixel motion between frames.
final class GDTopDownMotion : JObjectBase
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias HashMap = java_util_HashMap.HashMap;
    alias WeakHashMap = java_util_WeakHashMap.WeakHashMap;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    private WeakHashMap motions; alias motions_jfield = motions;
    private HashMap bounds; alias bounds_jfield = bounds;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDTopDownMotion()
{
    this.motions = new WeakHashMap();
    this.bounds = new HashMap();
}

this()
{
    this.jfields_GDTopDownMotion();
}
    

    void reset()
    {
        this.motions.clear();
        this.bounds.clear();
    }
    

    void grid(GDGameLayer layer, int cellSize, int offsetX, int offsetY)
    {
        GDTopDownMotion.Motion motion = this.motion(layer);
        motion.cellSize = cellSize;
        motion.offsetX = offsetX;
        motion.offsetY = offsetY;
    }
    

    bool usesGrid(GDGameLayer layer)
    {
        return this.motions.containsKey(layer) && (jcast!(GDTopDownMotion.Motion)(this.motions.get(layer))).cellSize > 0;
    }
    

    double velocity(GDGameLayer layer, bool horizontal)
    {
        GDTopDownMotion.Motion motion = this.motion(layer);
        return (horizontal ? motion.vx : motion.vy);
    }
    

    double angle(GDGameLayer layer)
    {
        return this.motion(layer).movementAngle;
    }
    

    static int stoppingCell(int position, double speed, double deceleration, int cellSize, int offset)
    {
        double distance = (deceleration > 0.0 ? speed * Math.abs(speed) / (2.0 * deceleration) : 0);
        double index = (cast(double) (position - offset) + distance) / cast(double) (cellSize);
        return offset + cellSize * jdoubleToInt(((speed < 0.0 ? Math.floor(index) : Math.ceil(index))));
    }
    

    static double arrivalVelocity(int distance, double limit, double deceleration, double dt)
    {
        if (dt <= 0.0) {
            return 0.0;
        }
        double speed = (deceleration > 0.0 ? Math.min(limit, Math.sqrt(2.0 * deceleration * Math.abs(distance))) : limit);
        return Math.copySign(Math.min(speed, Math.abs(distance) / dt), distance);
    }
    

    void animateDirection(GDGameLayer layer, string prefix, int directions, double offset)
    {
        GDTopDownMotion.Motion body_ = this.motion(layer);
        if (directions < 1 || !this.moving(layer)) {
            return;
        }
        double degrees = Math.toDegrees(Math.atan2(body_.vy, body_.vx)) - offset;
        int heading = Math.floorMod(jprim!(int)(Math.round(degrees * cast(double) (directions) / 360.0)), directions);
        string animation = layer.gdObject.getAnimation(jstr(prefix) ~ jstr(heading));
        if (layer.gdObject.setAnimation(animation)) {
            layer.resetAnimation();
        }
    }
    

    bool active(GDGameLayer layer, GDInstructionState state, string behavior)
    {
        if (state.enabled(layer, behavior)) {
            return true;
        }
        GDTopDownMotion.Motion body_ = this.motion(layer);
        body_.controls = 0;
        body_.vx = 0;
        body_.vy = 0;
        body_.remainderX = 0;
        body_.remainderY = 0;
        body_.brakingX = false;
        body_.brakingY = false;
        body_.barriers.clear();
        return false;
    }
    

    void usePixelIsometry(GDGameLayer layer)
    {
        this.motion(layer).pixelIsometric = true;
    }
    

    bool needsBounds()
    {
        return this.bounds.isEmpty();
    }
    

    void registerBounds(string name, int animation, double originX, double originY, double[][] polygons)
    {
        ArrayList rectangles = new ArrayList();
        foreach (double[] points; polygons) {
            if (cast(int) points.length < 6) {
                continue;
            }
            double left = points[0];
            double right = left;
            double top = points[1];
            double bottom = top;
            for (int i = 2; i < cast(int) points.length; i += 2) {
                left = Math.min(left, points[i]);
                right = Math.max(right, points[i]);
                top = Math.min(top, points[i + 1]);
                bottom = Math.max(bottom, points[i + 1]);
            }
            if (right > left && bottom > top) {
                rectangles.add(jboxAny(jtyped(cast(int[])[jdoubleToInt(Math.floor(left - originX)), jdoubleToInt(Math.floor(top - originY)), jdoubleToInt(Math.ceil(right - originX)), jdoubleToInt(Math.ceil(bottom - originY))])));
            }
        }
        this.bounds.put(jbox(jstr(name) ~ "/" ~ jstr(animation)), jboxAny(rectangles.toArray(jnewArray!(int[][])(0))));
    }
    

    private GDTopDownMotion.Motion motion(GDGameLayer layer)
    {
        if (!this.motions.containsKey(layer)) {
            this.motions.put(layer, new GDTopDownMotion.Motion());
        }
        return (jcast!(GDTopDownMotion.Motion)(this.motions.get(layer)));
    }
    

    bool movingAround(GDGameLayer layer, double center, double tolerance)
    {
        if (!this.moving(layer)) {
            return false;
        }
        GDTopDownMotion.Motion body_ = this.motion(layer);
        double delta = Math.toDegrees(Math.atan2(body_.vy, body_.vx)) - center;
        return Math.abs(Math.IEEEremainder(delta, 360.0)) <= tolerance;
    }
    

    bool moving(GDGameLayer layer)
    {
        GDTopDownMotion.Motion body_ = jcast!(GDTopDownMotion.Motion)(this.motions.get(layer));
        return body_ !is null && (body_.vx != 0 || body_.vy != 0);
    }
    

    void remappedControls(GDGameLayer layer, GDInstructionState state, string behavior, string up, string left, string down, string right)
    {
        if (!state.enabled(layer, behavior)) {
            return;
        }
        if (!jstring_isEmpty(up) && state.held(up)) {
            this.control(layer, "Up");
        }
        if (!jstring_isEmpty(left) && state.held(left)) {
            this.control(layer, "Left");
        }
        if (!jstring_isEmpty(down) && state.held(down)) {
            this.control(layer, "Down");
        }
        if (!jstring_isEmpty(right) && state.held(right)) {
            this.control(layer, "Right");
        }
    }
    

    void control(GDGameLayer layer, string name)
    {
        GDTopDownMotion.Motion body_ = this.motion(layer);
        if (jstring_equalsIgnoreCase("Left", name)) {
            jop!"|"(body_.controls, 1);
        }
        if (jstring_equalsIgnoreCase("Right", name)) {
            jop!"|"(body_.controls, 2);
        }
        if (jstring_equalsIgnoreCase("Up", name)) {
            jop!"|"(body_.controls, 4);
        }
        if (jstring_equalsIgnoreCase("Down", name)) {
            jop!"|"(body_.controls, 8);
        }
    }
    

    void useNavigationCollision(GDGameLayer layer)
    {
        this.motion(layer).navigationCollision = true;
    }
    

    void separate(GDGameLayer layer, GDGameLayer obstacle)
    {
        GDTopDownMotion.Motion body_ = this.motion(layer);
        if (!body_.barriers.contains(obstacle)) {
            body_.barriers.add(obstacle);
        }
        this.pushOut(layer, obstacle, body_);
    }
    

    private void pushOut(GDGameLayer layer, GDGameLayer obstacle, GDTopDownMotion.Motion body_)
    {
        int[] surfaces = obstacle.tileSurfaces;
        if (surfaces !is GDGameLayer.NO_TILE_SURFACES) {
            for (int i = 0; i < cast(int) surfaces.length; i += 4) {
                this.separateRectangle(layer, body_, obstacle.getXP() + surfaces[i], obstacle.getYP() + surfaces[i + 1], obstacle.getXP() + surfaces[i + 2], obstacle.getYP() + surfaces[i + 3]);
            }
            return;
        }
        string key = jstr(obstacle.gdObject.name) ~ "/" ~ jstr(obstacle.gdObject.animation);
        if (this.bounds.containsKey(jbox(key))) {
            foreach (int[] rectangle; (jarrayOf!(int[][])(this.bounds.get(jbox(key))))) {
                this.separateRectangle(layer, body_, obstacle.getXP() + rectangle[0], obstacle.getYP() + rectangle[1], obstacle.getXP() + rectangle[2], obstacle.getYP() + rectangle[3]);
            }
        } else {
            this.separateRectangle(layer, body_, obstacle.getXP(), obstacle.getYP(), obstacle.getXP() + obstacle.gdObject.width_jfield, obstacle.getYP() + obstacle.gdObject.height_jfield);
        }
    }
    

    private void separateRectangle(GDGameLayer layer, GDTopDownMotion.Motion body_, int minX, int minY, int maxX, int maxY)
    {
        int x = layer.getXP();
        int y = layer.getYP();
        string key = jstr(layer.gdObject.name) ~ "/" ~ jstr(layer.gdObject.animation);
        int[][] shapes = jarrayOf!(int[][])(this.bounds.get(jbox(key)));
        if (shapes !is null) {
            foreach (int[] shape; shapes) {
                this.resolveOverlap(layer, body_, layer.getXP() + shape[2] - minX, maxX - layer.getXP() - shape[0], layer.getYP() + shape[3] - minY, maxY - layer.getYP() - shape[1]);
            }
        } else {
            this.resolveOverlap(layer, body_, x + layer.gdObject.width_jfield - minX, maxX - x, y + layer.gdObject.height_jfield - minY, maxY - y);
        }
    }
    

    private void resolveOverlap(GDGameLayer layer, GDTopDownMotion.Motion body_, int left, int right, int top, int bottom)
    {
        int x = layer.getXP();
        int y = layer.getYP();
        if (left <= 0 || right <= 0 || top <= 0 || bottom <= 0) {
            return;
        }
        if (Math.min(left, right) < Math.min(top, bottom)) {
            layer.setPosition(x + ((left < right ? -left : right)), y, layer.getZP());
            body_.vx = 0;
            body_.remainderX = 0;
        } else {
            layer.setPosition(x, y + ((top < bottom ? -top : bottom)), layer.getZP());
            body_.vy = 0;
            body_.remainderY = 0;
        }
        layer.updateGDObject(0);
    }
    

    void ignoreDefaultControls(GDGameLayer layer, bool ignore)
    {
        this.motion(layer).defaultControls = (ignore ? 0 : 1);
    }
    

    double setting(GDGameLayer layer, bool speed, double initial)
    {
        GDTopDownMotion.Motion motion = this.motion(layer);
        double setting = (speed ? motion.speedSetting : motion.decelerationSetting);
        return (setting < 0.0 ? initial : setting);
    }
    

    void configure(GDGameLayer layer, bool speed, double value)
    {
        if (speed) {
            this.motion(layer).speedSetting = Math.max(0, value);
        } else {
            this.motion(layer).decelerationSetting = Math.max(0, value);
        }
    }
    

    void step(GDGameLayer layer, GDInstructionState state, long elapsed, bool initialControls, bool diagonals, double defaultSpeed, double acceleration, double defaultDeceleration, bool rotate, double turnRate, double offset, double movementOffset)
    {
        GDTopDownMotion.Motion body_ = this.motion(layer);
        double speed = (body_.speedSetting < 0 ? defaultSpeed : body_.speedSetting);
        bool defaults = (body_.defaultControls < 0 ? initialControls : body_.defaultControls == 1);
        double deceleration = (body_.decelerationSetting < 0 ? defaultDeceleration : body_.decelerationSetting);
        double dt = Math.max(0, elapsed) * 0.001;
        int keys = body_.controls;
        body_.controls = 0;
        int x = (((keys & 2) != 0 || defaults && state.held("Right") ? 1 : 0)) - (((keys & 1) != 0 || defaults && state.held("Left") ? 1 : 0));
        int y = (!diagonals && x != 0 ? 0 : (((keys & 8) != 0 || defaults && state.held("Down") ? 1 : 0)) - (((keys & 4) != 0 || defaults && state.held("Up") ? 1 : 0)));
        bool grid = body_.cellSize > 0 && movementOffset == 0.0;
        bool brakeX = grid && x == 0 && Math.abs(body_.vx) > 0.00001;
        bool brakeY = grid && y == 0 && Math.abs(body_.vy) > 0.00001;
        if (brakeX && !body_.brakingX) {
            body_.targetX = GDTopDownMotion.stoppingCell(layer.getXP(), body_.vx, deceleration, body_.cellSize, body_.offsetX);
        }
        if (brakeY && !body_.brakingY) {
            body_.targetY = GDTopDownMotion.stoppingCell(layer.getYP(), body_.vy, deceleration, body_.cellSize, body_.offsetY);
        }
        body_.brakingX = brakeX;
        body_.brakingY = brakeY;
        bool active = x != 0 || y != 0;
        double heading = Math.atan2(y, x) + Math.toRadians(movementOffset);
        double goalX = (active ? speed * Math.cos(heading) : 0);
        double goalY = (active ? speed * Math.sin(heading) : 0);
        double difference = Math.hypot(goalX - body_.vx, goalY - body_.vy);
        double limit = dt * ((active ? acceleration : deceleration));
        if (difference <= limit) {
            body_.vx = goalX;
            body_.vy = goalY;
        } else {
            jop!"+"(body_.vx, (goalX - body_.vx) * limit / difference);
            jop!"+"(body_.vy, (goalY - body_.vy) * limit / difference);
        }
        if (brakeX) {
            body_.vx = GDTopDownMotion.arrivalVelocity(body_.targetX - layer.getXP(), speed, deceleration, dt);
            if (!diagonals) {
                body_.vy = 0;
            }
        }
        if (brakeY) {
            body_.vy = GDTopDownMotion.arrivalVelocity(body_.targetY - layer.getYP(), speed, deceleration, dt);
            if (!diagonals) {
                body_.vx = 0;
            }
        }
        if (!this.moving(layer)) {
            body_.barriers.clear();
            return;
        }
        body_.movementAngle = Math.toDegrees(Math.atan2(body_.vy, body_.vx));
        if (body_.pixelIsometric) {
            double projected = Math.sqrt(0.5) * dt;
            jop!"+"(body_.remainderX, (body_.vx - body_.vy) * projected);
            jop!"+"(body_.remainderY, (body_.vx + body_.vy) * projected * 0.5);
        } else {
            jop!"+"(body_.remainderX, body_.vx * dt);
            jop!"+"(body_.remainderY, body_.vy * dt);
        }
        int dx = jprim!(int)(body_.remainderX);
        int dy = jprim!(int)(body_.remainderY);
        jop!"-"(body_.remainderX, dx);
        jop!"-"(body_.remainderY, dy);
        if (rotate) {
            double diff = Math.IEEEremainder(Math.toDegrees(Math.atan2(body_.vy, body_.vx)) + offset - cast(double) (layer.gdObject.Angle()), 360);
            jop!"+"(body_.remainderAngle, Math.max(-turnRate * dt, Math.min(diff, turnRate * dt)));
            int change = jprim!(int)(body_.remainderAngle);
            jop!"-"(body_.remainderAngle, change);
            if (change != 0) {
                layer.gdObject.setAngle(cast(short) ((cast(int) (layer.gdObject.Angle()) + change)), layer);
            }
        }
        if (brakeX && layer.getXP() + dx == body_.targetX) {
            body_.vx = 0;
            body_.remainderX = 0;
        }
        if (brakeY && layer.getYP() + dy == body_.targetY) {
            body_.vy = 0;
            body_.remainderY = 0;
        }
        int nextX = layer.getXP() + dx;
        int nextY = layer.getYP() + dy;
        if (body_.navigationCollision && !state.navigation.traversable(nextX, nextY)) {
            if (state.navigation.traversable(nextX, layer.getYP())) {
                nextY = layer.getYP();
            } else if (state.navigation.traversable(layer.getXP(), nextY)) {
                nextX = layer.getXP();
            } else {
                nextX = layer.getXP();
                nextY = layer.getYP();
            }
        }
        body_.navigationCollision = false;
        layer.setPosition(nextX, nextY, layer.getZP());
        layer.updateGDObject(elapsed);
        foreach (GDGameLayer barrier; jiterableOf!(GDGameLayer)(body_.barriers)) {
            if (!barrier.isDestroyed()) {
                this.pushOut(layer, barrier, body_);
            }
        }
        body_.barriers.clear();
    }

    static final class Motion : JObjectBase
    {
        double vx = 0; alias vx_jfield = vx;
        double vy = 0; alias vy_jfield = vy;
        double remainderX = 0; alias remainderX_jfield = remainderX;
        double remainderY = 0; alias remainderY_jfield = remainderY;
        double remainderAngle = 0; alias remainderAngle_jfield = remainderAngle;
        double movementAngle = 0; alias movementAngle_jfield = movementAngle;
        double speedSetting = cast(double) (-1); alias speedSetting_jfield = speedSetting;
        double decelerationSetting = cast(double) (-1); alias decelerationSetting_jfield = decelerationSetting;
        int defaultControls = -1; alias defaultControls_jfield = defaultControls;
        int controls; alias controls_jfield = controls;
        int cellSize; alias cellSize_jfield = cellSize;
        int offsetX; alias offsetX_jfield = offsetX;
        int offsetY; alias offsetY_jfield = offsetY;
        bool brakingX; alias brakingX_jfield = brakingX;
        bool brakingY; alias brakingY_jfield = brakingY;
        bool pixelIsometric; alias pixelIsometric_jfield = pixelIsometric;
        bool navigationCollision; alias navigationCollision_jfield = navigationCollision;
        int targetX; alias targetX_jfield = targetX;
        int targetY; alias targetY_jfield = targetY;
        ArrayList barriers; alias barriers_jfield = barriers;

    // Java field initializers and instance initializer blocks run after the super constructor
    private void jfields_Motion()
    {
        this.barriers = new ArrayList();
    }

    this()
    {
        this.jfields_Motion();
    }
    }
}

