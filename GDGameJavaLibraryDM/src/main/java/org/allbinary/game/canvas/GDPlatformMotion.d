// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDPlatformMotion;

import jall;
static import java_util_ArrayList;
static import java_util_IdentityHashMap;
static import java_util_WeakHashMap;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layer_GDMutableGrid;
static import org_allbinary_game_layer_GDPrimitiveDrawing;
static import org_allbinary_game_layer_GDMarchingField;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_canvas_GDPlatformerTrajectory;
static import org_allbinary_game_canvas_GDInstructionState;

//Rectangular GDevelop platforms and per-instance motion in scene coordinates.
final class GDPlatformMotion : JObjectBase
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias IdentityHashMap = java_util_IdentityHashMap.IdentityHashMap;
    alias WeakHashMap = java_util_WeakHashMap.WeakHashMap;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDMutableGrid = org_allbinary_game_layer_GDMutableGrid.GDMutableGrid;
    alias GDPrimitiveDrawing = org_allbinary_game_layer_GDPrimitiveDrawing.GDPrimitiveDrawing;
    alias GDMarchingField = org_allbinary_game_layer_GDMarchingField.GDMarchingField;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias GDPlatformerTrajectory = org_allbinary_game_canvas_GDPlatformerTrajectory.GDPlatformerTrajectory;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    private WeakHashMap bodies; alias bodies_jfield = bodies;
    private IdentityHashMap bounds; alias bounds_jfield = bounds;
    private ArrayList surfaces; alias surfaces_jfield = surfaces;
    private ArrayList ladders; alias ladders_jfield = ladders;
    private static __gshared int[] jcell_WHOLE_OBJECT;
    private static ref int[] WHOLE_OBJECT() { jclinit(); return jcell_WHOLE_OBJECT; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_WHOLE_OBJECT = jnewArray!(int[])(0);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDPlatformMotion()
{
    this.bodies = new WeakHashMap();
    this.bounds = new IdentityHashMap();
    this.surfaces = new ArrayList();
    this.ladders = new ArrayList();
}

this()
{
    this.jfields_GDPlatformMotion();
}
    

    private GDPlatformMotion.Body body_(GDGameLayer layer)
    {
        if (!this.bodies.containsKey(layer)) {
            this.bodies.put(layer, new GDPlatformMotion.Body());
        }
        return (jcast!(GDPlatformMotion.Body)(this.bodies.get(layer)));
    }
    

    void reset()
    {
        this.surfaces.clear();
        this.ladders.clear();
        this.bodies.clear();
        this.bounds.clear();
    }
    

    void beginFrame()
    {
        this.surfaces.clear();
        this.ladders.clear();
    }
    

    void addLadders(BasicArrayList platforms)
    {
        this.ladders.add(platforms);
    }
    

    void addLadders(BasicArrayList platforms, int[] rectangles)
    {
        this.addLadders(platforms);
        this.bounds.put(platforms, jboxAny(rectangles));
    }
    

    void addJumpThroughTiles(BasicArrayList platforms, int[] rectangles)
    {
        this.addSurfaces(platforms, rectangles);
        for (int i = 0; i < platforms.size(); i++) {
            this.jumpThrough(jcast!(GDGameLayer)(platforms.get(i)), true);
        }
    }
    

    bool onLadder(GDGameLayer layer)
    {
        return this.body_(layer).climbing;
    }
    

    private bool nearLadder(GDGameLayer layer)
    {
        int mid = layer.getXP() + layer.gdObject.width_jfield / 2;
        foreach (BasicArrayList list; jiterableOf!(BasicArrayList)(this.ladders)) {
            for (int i = 0; i < list.size(); i++) {
                GDGameLayer ladder = jcast!(GDGameLayer)(list.get(i));
                if (ladder.isDestroyed()) {
                    continue;
                }
                if (this.bounds.containsKey(list)) {
                    int[] rectangles = jarrayOf!(int[])(this.bounds.get(list));
                    for (int r = 0; r < cast(int) rectangles.length; r += 4) {
                        int left = ladder.getXP() + rectangles[r];
                        int top = ladder.getYP() + rectangles[r + 1];
                        if (mid >= left && mid < left + rectangles[r + 2] && layer.getY2() > top && layer.getYP() < top + rectangles[r + 3]) {
                            return true;
                        }
                    }
                    continue;
                }
                if (mid >= ladder.getXP() && mid < ladder.getX2() && layer.getY2() > ladder.getYP() && layer.getYP() < ladder.getY2()) {
                    return true;
                }
            }
        }
        return false;
    }
    

    void addSurfaces(BasicArrayList platforms)
    {
        this.surfaces.add(platforms);
    }
    

    bool contains(GDGameLayer target, int x, int y)
    {
        foreach (BasicArrayList list; jiterableOf!(BasicArrayList)(this.bounds.keySet())) {
            if (!list.contains(target)) {
                continue;
            }
            int[] rectangles = jarrayOf!(int[])(this.bounds.get(list));
            for (int r = 0; r < cast(int) rectangles.length; r += 4) {
                int left = target.getXP() + rectangles[r];
                int top = target.getYP() + rectangles[r + 1];
                if (x >= left && x < left + rectangles[r + 2] && y >= top && y < top + rectangles[r + 3]) {
                    return true;
                }
            }
            return false;
        }
        return x >= target.getXP() && x < target.getX2() && y >= target.getYP() && y < target.getY2();
    }
    

    void addSurfaces(BasicArrayList platforms, int[] rectangles)
    {
        this.addSurfaces(platforms);
        this.bounds.put(platforms, jboxAny(rectangles));
    }
    

    bool falling(GDGameLayer layer)
    {
        return this.body_(layer).vy > 0;
    }
    

    bool grounded(GDGameLayer layer)
    {
        return this.body_(layer).grounded;
    }
    

    void markFootOrigin(GDGameLayer layer)
    {
        this.body_(layer).footOrigin = true;
    }
    

    bool canJump(GDGameLayer layer)
    {
        GDPlatformMotion.Body body_ = this.body_(layer);
        return !body_.paused && (body_.canJump || body_.remainingMillis > 0);
    }
    

    void allowJump(GDGameLayer layer)
    {
        this.body_(layer).canJump = true;
    }
    

    double jumpSpeed(GDGameLayer layer)
    {
        return this.body_(layer).jumpSpeed;
    }
    

    void configureEvaluator(BasicArrayList characters, double gravity, double maxFall, double maxSpeed, double sustain, double height)
    {
        for (int index = 0; index < characters.size(); index++) {
            GDGameLayer layer = jcast!(GDGameLayer)(characters.get(index));
            GDPlatformMotion.Body body_ = this.body_(layer);
            if (body_.evaluator) {
                continue;
            }
            body_.evaluator = true;
            body_.gravity = gravity;
            body_.maxFall = maxFall;
            body_.maxSpeed = maxSpeed;
            this.setJumpSustain(layer, sustain);
            this.jumpHeight(layer, height);
        }
    }
    

    double gravity(GDGameLayer layer)
    {
        return this.body_(layer).gravity;
    }
    

    double maxFall(GDGameLayer layer)
    {
        return this.body_(layer).maxFall;
    }
    

    double sustain(GDGameLayer layer)
    {
        return this.body_(layer).sustainDuration;
    }
    

    void gravity(GDGameLayer layer, double value)
    {
        GDPlatformMotion.Body body_ = this.body_(layer);
        body_.gravity = Math.max(0, value);
        body_.customGravity = true;
    }
    

    void maxFall(GDGameLayer layer, double value)
    {
        GDPlatformMotion.Body body_ = this.body_(layer);
        body_.maxFall = Math.max(0, value);
        body_.customMaxFall = true;
    }
    

    void sustain(GDGameLayer layer, double value)
    {
        GDPlatformMotion.Body body_ = this.body_(layer);
        body_.sustainDuration = Math.max(0, value);
        body_.customSustain = true;
    }
    

    void jumpHeight(GDGameLayer layer, double height)
    {
        GDPlatformMotion.Body body_ = this.body_(layer);
        this.jumpSpeed(layer, GDPlatformerTrajectory.speedForHeight(height, body_.sustainDuration, body_.gravity, body_.maxFall));
    }
    

    void drawJump(GDGameLayer layer, GDPrimitiveDrawing painter)
    {
        GDPlatformMotion.Body body_ = this.body_(layer);
        int frequency = 30;
        int samples = 3 * frequency;
        int[] x = jnewArray!(int[])(samples);
        int[] held = jnewArray!(int[])(samples);
        int[] released = jnewArray!(int[])(samples);
        double speed = this.maximumSpeed(layer);
        for (int index = 0; index < samples; index++) {
            double time = cast(double) (index) / cast(double) (frequency);
            x[index] = jprim!(int)(Math.round(speed * time));
            held[index] = jprim!(int)(Math.round(GDPlatformerTrajectory.jumpY(time, body_.sustainDuration, body_.jumpSpeed, body_.gravity, body_.maxFall)));
            released[index] = jprim!(int)(Math.round(GDPlatformerTrajectory.jumpY(time, 0, body_.jumpSpeed, body_.gravity, body_.maxFall)));
        }
        painter.drawBand(x, held, released);
    }
    

    double evaluateJump(GDGameLayer layer, string property, double value, double sustain)
    {
        GDPlatformMotion.Body body_ = this.body_(layer);
        double speed = body_.jumpSpeed;
        if (jstring_equals(property, "JumpY")) {
            return GDPlatformerTrajectory.jumpY(value, sustain, speed, body_.gravity, body_.maxFall);
        }
        if (jstring_equals(property, "JumpPeakTime") || jstring_equals(property, "JumpPeakY")) {
            double peak = GDPlatformerTrajectory.peakTime(sustain, speed, body_.gravity, body_.maxFall);
            return (jstring_equals(property, "JumpPeakTime") ? peak : GDPlatformerTrajectory.jumpY(peak, sustain, speed, body_.gravity, body_.maxFall));
        }
        return GDPlatformerTrajectory.crossingTime(value, jstring_equals(property, "JumpDownTime"), sustain, speed, body_.gravity, body_.maxFall);
    }
    

    void jumpSpeed(GDGameLayer layer, double value)
    {
        GDPlatformMotion.Body body_ = this.body_(layer);
        body_.jumpSpeed = Math.max(0, value);
        body_.customJumpSpeed = true;
    }
    

    void coyoteTime(GDGameLayer layer, double seconds)
    {
        GDPlatformMotion.Body body_ = this.body_(layer);
        if (body_.initialStep) {
            body_.canJump = false;
        }
        body_.graceMillis = Math.max(0L, Math.round(seconds * 1000.0));
    }
    

    bool canCoyoteJump(GDGameLayer layer)
    {
        return this.body_(layer).remainingMillis > 0;
    }
    

    bool jumping(GDGameLayer layer)
    {
        return !this.onLadder(layer) && this.body_(layer).vy < 0;
    }
    

    bool hasBodies()
    {
        return !this.bodies.isEmpty();
    }
    

    bool usesLayerBounds(GDGameLayer layer)
    {
        return this.bodies.containsKey(layer) && this.body_(layer).maxSpeed > 0;
    }
    

    double horizontalSpeed(GDGameLayer layer)
    {
        return this.body_(layer).vx;
    }
    

    bool moving(GDGameLayer layer)
    {
        GDPlatformMotion.Body body_ = this.body_(layer);
        return body_.vx != 0 || body_.vy != 0 || body_.move != 0;
    }
    

    bool movingEvenALittle(GDGameLayer layer)
    {
        GDPlatformMotion.Body body_ = this.body_(layer);
        return body_.vx != 0 || body_.vy != 0;
    }
    

    void setMaximumSpeed(GDGameLayer layer, double value)
    {
        this.body_(layer).speedLimit = Math.max(0, value);
    }
    

    double maximumSpeed(GDGameLayer layer)
    {
        GDPlatformMotion.Body body_ = this.body_(layer);
        return (body_.speedLimit >= 0 ? body_.speedLimit : body_.maxSpeed);
    }
    

    void ignoreControls(GDGameLayer layer, bool ignore)
    {
        this.body_(layer).ignoreControls = ignore;
    }
    

    void jumpThrough(GDGameLayer layer, bool jumpThrough)
    {
        this.body_(layer).jumpThrough = jumpThrough;
    }
    

    void active(GDGameLayer layer, bool active)
    {
        this.body_(layer).paused = !active;
    }
    

    void configureDive(GDGameLayer layer, double speed, double gravity, double limit)
    {
        GDPlatformMotion.Body body_ = this.body_(layer);
        body_.diveSpeed = speed;
        body_.diveGravity = gravity;
        body_.diveLimit = limit;
    }
    

    void configureDash(GDGameLayer layer, double initial, double acceleration, double maximum, double gravity, double minimumTime, double maximumTime)
    {
        GDPlatformMotion.Body body_ = this.body_(layer);
        body_.dashInitial = initial;
        body_.dashAcceleration = acceleration;
        body_.dashMax = maximum;
        body_.dashGravity = gravity;
        body_.minDuration = minimumTime;
        body_.maxDuration = maximumTime;
    }
    

    void dash(GDGameLayer layer)
    {
        this.body_(layer).dashHeld = true;
    }
    

    void dive(GDGameLayer layer)
    {
        GDPlatformMotion.Body body_ = this.body_(layer);
        if (!body_.paused && !body_.grounded && !body_.diving && body_.vy != 0) {
            body_.requestDive = true;
        }
    }
    

    void setJumpSustain(GDGameLayer layer, double seconds)
    {
        GDPlatformMotion.Body body_ = this.body_(layer);
        if (!body_.customSustain) {
            body_.sustainDuration = Math.max(0, seconds);
        }
    }
    

    void mapControls(GDGameLayer layer, string up, string left, string down, string right, string jump)
    {
        this.body_(layer).controls = jtyped(cast(string[])[up, left, down, right, jump]);
    }
    

    void remappedControls(GDGameLayer layer, GDInstructionState state, bool defaults)
    {
        GDPlatformMotion.Body body_ = this.body_(layer);
        if (cast(int) body_.controls.length == 0) {
            if (defaults) {
                this.defaultControls(layer, state);
            }
            return;
        }
        if (body_.ignoreControls || body_.paused) {
            return;
        }
        if (state.held(body_.controls[0])) {
            this.control(layer, "Up");
        }
        if (state.held(body_.controls[1])) {
            this.control(layer, "Left");
        }
        if (state.held(body_.controls[2])) {
            this.control(layer, "Down");
        }
        if (state.held(body_.controls[3])) {
            this.control(layer, "Right");
        }
        body_.jumpHeld = state.held(body_.controls[4]);
        if (state.justPressed(body_.controls[4])) {
            this.control(layer, "Jump");
        }
    }
    

    void defaultControls(GDGameLayer layer, GDInstructionState state)
    {
        GDPlatformMotion.Body body_ = this.body_(layer);
        if (body_.ignoreControls || body_.paused) {
            return;
        }
        if (!this.ladders.isEmpty()) {
            if (state.held("Up")) {
                this.control(layer, "Up");
            }
            if (state.held("Down")) {
                this.control(layer, "Down");
            }
        }
        if (state.held("Left")) {
            this.control(layer, "Left");
        }
        if (state.held("Right")) {
            this.control(layer, "Right");
        }
        body_.jumpHeld = state.held("Space") || state.held("Up") || state.held("LShift");
        if (state.justPressed("Space") || state.justPressed("Up") || state.justPressed("LShift")) {
            this.control(layer, "Jump");
        }
    }
    

    void touchControls(GDGameLayer layer, GDInstructionState state, string mapper, BasicArrayList sticks, BasicArrayList buttons)
    {
        GDPlatformMotion.Body body_ = this.body_(layer);
        if (body_.paused || !state.enabled(layer, mapper)) {
            body_.touchJumpHeld = false;
            return;
        }
        for (int i = 0; i < sticks.size(); i++) {
            GDGameLayer stick = jcast!(GDGameLayer)(sticks.get(i));
            if (state.joystick(stick, false) <= 0.2) {
                continue;
            }
            double direction = state.joystick(stick, true);
            double angle = Math.abs(direction);
            if (angle < 67.5) {
                this.control(layer, "Right");
            }
            if (angle > 112.5) {
                this.control(layer, "Left");
            }
            if (!this.ladders.isEmpty() && angle > 22.5 && angle < 157.5) {
                this.control(layer, (direction < 0.0 ? "Up" : "Down"));
            }
            break;
        }
        bool pressed = state.pressingAny(buttons);
        if (pressed && !body_.touchJumpHeld) {
            this.control(layer, "Jump");
        }
        body_.touchJumpHeld = pressed;
        jop!"|"(body_.jumpHeld, pressed);
    }
    

    void control(GDGameLayer layer, string command)
    {
        GDPlatformMotion.Body body_ = this.body_(layer);
        if (jstring_equalsIgnoreCase("Jump", command)) {
            body_.jump = true;
            body_.jumpHeld = true;
        }
        if (jstring_equalsIgnoreCase("Ladder", command)) {
            body_.grabLadder = true;
        }
        if (jstring_equalsIgnoreCase("Up", command)) {
            body_.climb = -1;
        }
        if (jstring_equalsIgnoreCase("Down", command)) {
            body_.climb = 1;
        }
        if (jstring_equalsIgnoreCase("Right", command)) {
            body_.move++;
        }
        if (jstring_equalsIgnoreCase("Left", command)) {
            body_.move--;
        }
    }
    

    void step(GDGameLayer layer, long elapsed, double gravity, double maxFall, double jump, double maxSpeed, double acceleration, double deceleration)
    {
        if (elapsed <= 0L || layer.isDestroyed()) {
            return;
        }
        GDPlatformMotion.Body body_ = this.body_(layer);
        if (!body_.customJumpSpeed) {
            body_.jumpSpeed = jump;
        }
        if (!body_.customGravity) {
            body_.gravity = gravity;
        }
        if (!body_.customMaxFall) {
            body_.maxFall = maxFall;
        }
        if (body_.paused) {
            return;
        }
        body_.maxSpeed = maxSpeed;
        double limit = this.maximumSpeed(layer);
        double seconds = Math.min(elapsed, 100L) / 1000.0;
        if (body_.remainingMillis > 0) {
            body_.remainingMillis = Math.max(0L, body_.remainingMillis - elapsed);
        }
        bool ladder = (!this.ladders.isEmpty() && (body_.climbing || body_.grabLadder || body_.climb != 0)) && this.nearLadder(layer);
        body_.climbing = ladder && (!body_.jump || body_.climb != 0);
        body_.grabLadder = false;
        if (body_.climbing) {
            body_.jump = false;
            body_.canJump = true;
            body_.sustainLeft = 0;
        }
        bool takingOff = (body_.canJump || body_.remainingMillis > 0) && body_.jump;
        if (takingOff) {
            body_.remainingMillis = 0;
            body_.vy = -body_.jumpSpeed;
            if (body_.evaluator) {
                body_.flightTime = 0;
                body_.flightSpeed = body_.jumpSpeed;
                body_.flightSustain = body_.sustainDuration;
            }
            body_.sustainLeft = body_.sustainDuration;
            body_.canJump = false;
        }
        body_.jump = false;
        if (!body_.dashing && body_.move != 0) {
            body_.facing = (body_.move < 0 ? -1 : 1);
        }
        if (body_.dashHeld && body_.dashReady && body_.maxDuration > 0) {
            body_.dashReady = false;
            body_.dashing = true;
            body_.dashTime = 0;
            body_.vx = body_.facing * body_.dashInitial;
            body_.vy = 0;
            body_.remainderY = 0;
        }
        if (body_.dashing && (body_.requestDive || body_.dashTime >= body_.maxDuration || (!body_.dashHeld && body_.dashTime >= body_.minDuration))) {
            body_.dashing = false;
        }
        if (!body_.dashHeld && body_.grounded && !body_.dashing) {
            body_.dashReady = true;
        }
        body_.dashHeld = false;
        if (body_.dashing) {
            jop!"+"(body_.dashTime, seconds);
            body_.vx = body_.facing * Math.min(body_.dashMax, Math.abs(body_.vx) + body_.dashAcceleration * seconds);
        } else if (body_.move != 0) {
            body_.vx = Math.max(-limit, Math.min(limit, body_.vx + Math.signum(body_.move) * acceleration * seconds));
        } else {
            body_.vx = Math.signum(body_.vx) * Math.max(0, Math.abs(body_.vx) - deceleration * seconds);
        }
        body_.move = 0;
        if (body_.requestDive && body_.diveLimit > 0) {
            body_.diving = true;
            body_.remainingMillis = 0;
            body_.canJump = false;
            body_.vy = body_.diveSpeed;
            body_.remainderY = 0;
        }
        body_.requestDive = false;
        if (!body_.jumpHeld && body_.evaluator) {
            body_.flightSustain = Math.min(body_.flightTime, body_.flightSustain);
        }
        if (!body_.jumpHeld || body_.vy >= 0 || body_.dashing || body_.diving) {
            body_.sustainLeft = 0;
        }
        body_.jumpHeld = false;
        double sustained = Math.min(seconds, body_.sustainLeft);
        jop!"-"(body_.sustainLeft, sustained);
        jop!"+"(body_.remainderX, body_.vx * seconds);
        if (body_.evaluator && body_.flightSpeed > 0 && !body_.diving && !body_.dashing && !body_.climbing) {
            double before = GDPlatformerTrajectory.jumpY(body_.flightTime, body_.flightSustain, body_.flightSpeed, body_.gravity, body_.maxFall);
            jop!"+"(body_.flightTime, seconds);
            double after = GDPlatformerTrajectory.jumpY(body_.flightTime, body_.flightSustain, body_.flightSpeed, body_.gravity, body_.maxFall);
            body_.vy = (after - before) / seconds;
            jop!"+"(body_.remainderY, after - before);
        } else {
            body_.flightSpeed = 0;
            body_.vy = (body_.diving ? Math.min(body_.diveLimit, body_.vy + body_.diveGravity * seconds) : Math.min(body_.maxFall, body_.vy + ((body_.dashing ? body_.dashGravity : body_.gravity)) * (seconds - sustained)));
            if (body_.climbing) {
                body_.vy = body_.climb * limit;
            }
            jop!"+"(body_.remainderY, body_.vy * seconds);
        }
        body_.climb = 0;
        int dx = jprim!(int)(body_.remainderX);
        int dy = jprim!(int)(body_.remainderY);
        jop!"-"(body_.remainderX, dx);
        jop!"-"(body_.remainderY, dy);
        int x = layer.getXP() + dx;
        int y = layer.getYP() + dy;
        int height = layer.getY2() - layer.getYP();
        bool wasGrounded = body_.grounded;
        body_.grounded = false;
        foreach (BasicArrayList platforms; jiterableOf!(BasicArrayList)(this.surfaces)) {
            int[] fixed = jarrayOf!(int[])(this.bounds.getOrDefault(platforms, jboxAny(GDPlatformMotion.WHOLE_OBJECT)));
            for (int i = 0; i < platforms.size(); i++) {
                GDGameLayer platform = jcast!(GDGameLayer)(platforms.get(i));
                if (platform is layer || platform.isDestroyed()) {
                    continue;
                }
                bool field = platform.field !is GDMarchingField.EMPTY;
                bool grid = platform.grid !is GDMutableGrid.EMPTY;
                int[] rectangles = (field ? platform.field.hitboxes() : (grid ? platform.grid.bounds : fixed));
                bool whole = cast(int) rectangles.length == 0;
                if ((field || grid) && whole) {
                    continue;
                }
                for (int r = 0; r < Math.max(4, cast(int) rectangles.length); r += 4) {
                    int left = ((field ? 0 : platform.getXP())) + ((whole ? 0 : rectangles[r]));
                    int right = (whole ? platform.getX2() : left + rectangles[r + 2]);
                    if (x >= right || layer.getX2() + dx <= left) {
                        continue;
                    }
                    int top = ((field ? 0 : platform.getYP())) + ((whole ? 0 : rectangles[r + 1]));
                    int bottom = (whole ? platform.getY2() : top + rectangles[r + 3]);
                    bool footAtTop = body_.initialStep && body_.footOrigin && layer.getYP() == top;
                    bool startsOnFloor = (body_.initialStep || grid) && !this.body_(platform).jumpThrough && (footAtTop || layer.getYP() + height / 2 <= top) && layer.getY2() > top;
                    if (body_.vy >= 0 && (layer.getY2() <= top || startsOnFloor) && y + height >= top) {
                        y = top - height;
                        body_.flightSpeed = 0;
                        body_.grounded = true;
                        body_.diving = false;
                        body_.canJump = true;
                        body_.vy = 0;
                        body_.remainderY = 0;
                    } else if (!this.body_(platform).jumpThrough && body_.vy < 0 && layer.getYP() >= bottom && y <= bottom) {
                        y = bottom;
                        body_.flightSpeed = 0;
                        body_.vy = 0;
                        body_.remainderY = 0;
                    }
                }
            }
        }
        if (body_.grounded) {
            body_.remainingMillis = 0;
        } else if (wasGrounded && !takingOff && body_.graceMillis >= 0) {
            body_.canJump = false;
            body_.remainingMillis = body_.graceMillis;
        }
        body_.initialStep = false;
        layer.setPosition(x, y, layer.getZP());
        layer.updateGDObject(elapsed);
    }

    static final class Body : JObjectBase
    {
        private string[] controls; alias controls_jfield = controls;
        double vx = 0; alias vx_jfield = vx;
        double vy = 0; alias vy_jfield = vy;
        double remainderX = 0; alias remainderX_jfield = remainderX;
        double remainderY = 0; alias remainderY_jfield = remainderY;
        bool grounded; alias grounded_jfield = grounded;
        bool footOrigin; alias footOrigin_jfield = footOrigin;
        long graceMillis = cast(long) (-1); alias graceMillis_jfield = graceMillis;
        long remainingMillis; alias remainingMillis_jfield = remainingMillis;
        bool initialStep = true; alias initialStep_jfield = initialStep;
        bool paused; alias paused_jfield = paused;
        bool canJump = true; alias canJump_jfield = canJump;
        bool jump; alias jump_jfield = jump;
        bool jumpHeld; alias jumpHeld_jfield = jumpHeld;
        bool touchJumpHeld; alias touchJumpHeld_jfield = touchJumpHeld;
        double jumpSpeed = 0; alias jumpSpeed_jfield = jumpSpeed;
        bool customJumpSpeed; alias customJumpSpeed_jfield = customJumpSpeed;
        bool evaluator; alias evaluator_jfield = evaluator;
        bool customSustain; alias customSustain_jfield = customSustain;
        double gravity = 1000.0; alias gravity_jfield = gravity;
        double maxFall = 700.0; alias maxFall_jfield = maxFall;
        bool customGravity; alias customGravity_jfield = customGravity;
        bool customMaxFall; alias customMaxFall_jfield = customMaxFall;
        double flightTime = 0; alias flightTime_jfield = flightTime;
        double flightSpeed = 0; alias flightSpeed_jfield = flightSpeed;
        double flightSustain = 0; alias flightSustain_jfield = flightSustain;
        double sustainLeft = 0; alias sustainLeft_jfield = sustainLeft;
        double sustainDuration = 0; alias sustainDuration_jfield = sustainDuration;
        bool diving; alias diving_jfield = diving;
        bool requestDive; alias requestDive_jfield = requestDive;
        bool dashHeld; alias dashHeld_jfield = dashHeld;
        bool dashing; alias dashing_jfield = dashing;
        bool dashReady = true; alias dashReady_jfield = dashReady;
        int facing = 1; alias facing_jfield = facing;
        double dashTime = 0; alias dashTime_jfield = dashTime;
        double dashInitial = 0; alias dashInitial_jfield = dashInitial;
        double dashAcceleration = 0; alias dashAcceleration_jfield = dashAcceleration;
        double dashMax = 0; alias dashMax_jfield = dashMax;
        double dashGravity = 0; alias dashGravity_jfield = dashGravity;
        double minDuration = 0; alias minDuration_jfield = minDuration;
        double maxDuration = 0; alias maxDuration_jfield = maxDuration;
        double diveSpeed = 0; alias diveSpeed_jfield = diveSpeed;
        double diveGravity = 0; alias diveGravity_jfield = diveGravity;
        double diveLimit = 0; alias diveLimit_jfield = diveLimit;
        int move; alias move_jfield = move;
        double speedLimit = cast(double) (-1); alias speedLimit_jfield = speedLimit;
        double maxSpeed = 0; alias maxSpeed_jfield = maxSpeed;
        bool ignoreControls; alias ignoreControls_jfield = ignoreControls;
        bool jumpThrough; alias jumpThrough_jfield = jumpThrough;
        bool climbing; alias climbing_jfield = climbing;
        bool grabLadder; alias grabLadder_jfield = grabLadder;
        int climb; alias climb_jfield = climb;

    // Java field initializers and instance initializer blocks run after the super constructor
    private void jfields_Body()
    {
        this.controls = jnewArray!(string[])(0);
    }

    this()
    {
        this.jfields_Body();
    }
    }
}

