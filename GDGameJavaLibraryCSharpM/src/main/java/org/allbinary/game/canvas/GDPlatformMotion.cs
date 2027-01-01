// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using GDMutableGrid = org.allbinary.game.layer.GDMutableGrid;
using GDPrimitiveDrawing = org.allbinary.game.layer.GDPrimitiveDrawing;
using GDMarchingField = org.allbinary.game.layer.GDMarchingField;
using BasicArrayList = org.allbinary.util.BasicArrayList;

namespace org.allbinary.game.canvas;

// Rectangular GDevelop platforms and per-instance motion in scene coordinates. 
public class GDPlatformMotion
{
    public class Body
    {
        internal string[] controls = new string[0];
        public double vx = 0.0;
        public double vy = 0.0;
        public double remainderX = 0.0;
        public double remainderY = 0.0;
        public bool grounded = false;
        public bool footOrigin = false;
        public long graceMillis = unchecked(((long) (-1)));
        public long remainingMillis = 0L;
        public bool initialStep = true;
        public bool paused = false;
        public bool canJump = true;
        public bool jump = false;
        public bool jumpHeld = false;
        public bool touchJumpHeld = false;
        public double jumpSpeed = 0.0;
        public bool customJumpSpeed = false;
        public bool evaluator = false;
        public bool customSustain = false;
        public double gravity = 1000.0;
        public double maxFall = 700.0;
        public bool customGravity = false;
        public bool customMaxFall = false;
        public double flightTime = 0.0;
        public double flightSpeed = 0.0;
        public double flightSustain = 0.0;
        public double sustainLeft = 0.0;
        public double sustainDuration = 0.0;
        public bool diving = false;
        public bool requestDive = false;
        public bool dashHeld = false;
        public bool dashing = false;
        public bool dashReady = true;
        public int facing = 1;
        public double dashTime = 0.0;
        public double dashInitial = 0.0;
        public double dashAcceleration = 0.0;
        public double dashMax = 0.0;
        public double dashGravity = 0.0;
        public double minDuration = 0.0;
        public double maxDuration = 0.0;
        public double diveSpeed = 0.0;
        public double diveGravity = 0.0;
        public double diveLimit = 0.0;
        public int move = 0;
        public double speedLimit = ((double) (-1));
        public double maxSpeed = 0.0;
        public bool ignoreControls = false;
        public bool jumpThrough = false;
        public bool climbing = false;
        public bool grabLadder = false;
        public int climb = 0;
    }
    private readonly WeakHashMap<GDGameLayer, Body> bodies = new WeakHashMap<GDGameLayer, Body>();
    private static readonly int[] WHOLE_OBJECT = new int[0];
    private readonly IdentityHashMap<BasicArrayList, int[]> bounds = new IdentityHashMap<BasicArrayList, int[]>();
    private readonly ArrayList<BasicArrayList> surfaces = new ArrayList<BasicArrayList>();
    private readonly ArrayList<BasicArrayList> ladders = new ArrayList<BasicArrayList>();
    private Body body(GDGameLayer layer)
    {
        if (!this.bodies.containsKey(layer)) {
            this.bodies.put(layer, new Body());
        }
        return this.bodies.get(layer);
    }

    public virtual void reset()
    {
        this.surfaces.clear();
        this.ladders.clear();
        this.bodies.clear();
        this.bounds.clear();
    }

    public virtual void beginFrame()
    {
        this.surfaces.clear();
        this.ladders.clear();
    }

    public virtual void addLadders(BasicArrayList platforms)
    {
        this.ladders.add(platforms);
    }

    public virtual void addLadders(BasicArrayList platforms, int[] rectangles)
    {
        this.addLadders(platforms);
        this.bounds.put(platforms, rectangles);
    }

    // throws Exception
    public virtual void addJumpThroughTiles(BasicArrayList platforms, int[] rectangles)
    {
        this.addSurfaces(platforms, rectangles);
        for (int i = 0; i < platforms.size(); i++) {
            this.jumpThrough(((GDGameLayer) platforms.get(i)), true);
        }
    }

    public virtual bool onLadder(GDGameLayer layer)
    {
        return this.body(layer).climbing;
    }

    // throws Exception
    private bool nearLadder(GDGameLayer layer)
    {
        int mid = layer.getXP() + layer.gdObject.width / 2;
        foreach (BasicArrayList list in this.ladders) {
            for (int i = 0; i < list.size(); i++) {
                GDGameLayer ladder = ((GDGameLayer) list.get(i));
                if (ladder.isDestroyed()) {
                    continue;
                }
                if (this.bounds.containsKey(list)) {
                    int[] rectangles = this.bounds.get(list);
                    for (int r = 0; r < rectangles.Length; r += 4) {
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

    public virtual void addSurfaces(BasicArrayList platforms)
    {
        this.surfaces.add(platforms);
    }

    public virtual bool contains(GDGameLayer target, int x, int y)
    {
        foreach (BasicArrayList list in this.bounds.keySet()) {
            if (!list.contains(target)) {
                continue;
            }
            int[] rectangles = this.bounds.get(list);
            for (int r = 0; r < rectangles.Length; r += 4) {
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

    public virtual void addSurfaces(BasicArrayList platforms, int[] rectangles)
    {
        this.addSurfaces(platforms);
        this.bounds.put(platforms, rectangles);
    }

    public virtual bool falling(GDGameLayer layer)
    {
        return this.body(layer).vy > 0;
    }

    public virtual bool grounded(GDGameLayer layer)
    {
        return this.body(layer).grounded;
    }

    public virtual void markFootOrigin(GDGameLayer layer)
    {
        this.body(layer).footOrigin = true;
    }

    public virtual bool canJump(GDGameLayer layer)
    {
        Body body = this.body(layer);
        return !body.paused && (body.canJump || body.remainingMillis > 0);
    }

    public virtual void allowJump(GDGameLayer layer)
    {
        this.body(layer).canJump = true;
    }

    public virtual double jumpSpeed(GDGameLayer layer)
    {
        return this.body(layer).jumpSpeed;
    }

    // throws Exception
    public virtual void configureEvaluator(BasicArrayList characters, double gravity, double maxFall, double maxSpeed, double sustain, double height)
    {
        for (int index = 0; index < characters.size(); index++) {
            GDGameLayer layer = ((GDGameLayer) characters.get(index));
            Body body = this.body(layer);
            if (body.evaluator) {
                continue;
            }
            body.evaluator = true;
            body.gravity = gravity;
            body.maxFall = maxFall;
            body.maxSpeed = maxSpeed;
            this.setJumpSustain(layer, sustain);
            this.jumpHeight(layer, height);
        }
    }

    public virtual double gravity(GDGameLayer layer)
    {
        return this.body(layer).gravity;
    }

    public virtual double maxFall(GDGameLayer layer)
    {
        return this.body(layer).maxFall;
    }

    public virtual double sustain(GDGameLayer layer)
    {
        return this.body(layer).sustainDuration;
    }

    public virtual void gravity(GDGameLayer layer, double value)
    {
        Body body = this.body(layer);
        body.gravity = Math.Max(0, value);
        body.customGravity = true;
    }

    public virtual void maxFall(GDGameLayer layer, double value)
    {
        Body body = this.body(layer);
        body.maxFall = Math.Max(0, value);
        body.customMaxFall = true;
    }

    public virtual void sustain(GDGameLayer layer, double value)
    {
        Body body = this.body(layer);
        body.sustainDuration = Math.Max(0, value);
        body.customSustain = true;
    }

    public virtual void jumpHeight(GDGameLayer layer, double height)
    {
        Body body = this.body(layer);
        this.jumpSpeed(layer, GDPlatformerTrajectory.speedForHeight(height, body.sustainDuration, body.gravity, body.maxFall));
    }

    public virtual void drawJump(GDGameLayer layer, GDPrimitiveDrawing painter)
    {
        Body body = this.body(layer);
        int frequency = 30;
        int samples = 3 * frequency;
        int[] x = new int[samples];
        int[] held = new int[samples];
        int[] released = new int[samples];
        double speed = this.maximumSpeed(layer);
        for (int index = 0; index < samples; index++) {
            double time = ((double) index) / ((double) frequency);
            x[index] = ((int) global::java.lang.JavaMath.round(speed * time));
            held[index] = ((int) global::java.lang.JavaMath.round(GDPlatformerTrajectory.jumpY(time, body.sustainDuration, body.jumpSpeed, body.gravity, body.maxFall)));
            released[index] = ((int) global::java.lang.JavaMath.round(GDPlatformerTrajectory.jumpY(time, 0, body.jumpSpeed, body.gravity, body.maxFall)));
        }
        painter.drawBand(x, held, released);
    }

    public virtual double evaluateJump(GDGameLayer layer, string property, double value, double sustain)
    {
        Body body = this.body(layer);
        double speed = body.jumpSpeed;
        if (property.Equals("JumpY")) {
            return GDPlatformerTrajectory.jumpY(value, sustain, speed, body.gravity, body.maxFall);
        }
        if (property.Equals("JumpPeakTime") || property.Equals("JumpPeakY")) {
            double peak = GDPlatformerTrajectory.peakTime(sustain, speed, body.gravity, body.maxFall);
            return (property.Equals("JumpPeakTime") ? peak : GDPlatformerTrajectory.jumpY(peak, sustain, speed, body.gravity, body.maxFall));
        }
        return GDPlatformerTrajectory.crossingTime(value, property.Equals("JumpDownTime"), sustain, speed, body.gravity, body.maxFall);
    }

    public virtual void jumpSpeed(GDGameLayer layer, double value)
    {
        Body body = this.body(layer);
        body.jumpSpeed = Math.Max(0, value);
        body.customJumpSpeed = true;
    }

    public virtual void coyoteTime(GDGameLayer layer, double seconds)
    {
        Body body = this.body(layer);
        if (body.initialStep) {
            body.canJump = false;
        }
        body.graceMillis = Math.Max(0L, global::java.lang.JavaMath.round(seconds * 1000.0));
    }

    public virtual bool canCoyoteJump(GDGameLayer layer)
    {
        return this.body(layer).remainingMillis > 0;
    }

    public virtual bool jumping(GDGameLayer layer)
    {
        return !this.onLadder(layer) && this.body(layer).vy < 0;
    }

    public virtual bool hasBodies()
    {
        return !this.bodies.isEmpty();
    }

    public virtual bool usesLayerBounds(GDGameLayer layer)
    {
        return this.bodies.containsKey(layer) && this.body(layer).maxSpeed > 0;
    }

    public virtual double horizontalSpeed(GDGameLayer layer)
    {
        return this.body(layer).vx;
    }

    public virtual bool moving(GDGameLayer layer)
    {
        Body body = this.body(layer);
        return body.vx != 0 || body.vy != 0 || body.move != 0;
    }

    public virtual bool movingEvenALittle(GDGameLayer layer)
    {
        Body body = this.body(layer);
        return body.vx != 0 || body.vy != 0;
    }

    public virtual void setMaximumSpeed(GDGameLayer layer, double value)
    {
        this.body(layer).speedLimit = Math.Max(0, value);
    }

    public virtual double maximumSpeed(GDGameLayer layer)
    {
        Body body = this.body(layer);
        return (body.speedLimit >= 0 ? body.speedLimit : body.maxSpeed);
    }

    public virtual void ignoreControls(GDGameLayer layer, bool ignore)
    {
        this.body(layer).ignoreControls = ignore;
    }

    public virtual void jumpThrough(GDGameLayer layer, bool jumpThrough)
    {
        this.body(layer).jumpThrough = jumpThrough;
    }

    public virtual void active(GDGameLayer layer, bool active)
    {
        this.body(layer).paused = !active;
    }

    public virtual void configureDive(GDGameLayer layer, double speed, double gravity, double limit)
    {
        Body body = this.body(layer);
        body.diveSpeed = speed;
        body.diveGravity = gravity;
        body.diveLimit = limit;
    }

    public virtual void configureDash(GDGameLayer layer, double initial, double acceleration, double maximum, double gravity, double minimumTime, double maximumTime)
    {
        Body body = this.body(layer);
        body.dashInitial = initial;
        body.dashAcceleration = acceleration;
        body.dashMax = maximum;
        body.dashGravity = gravity;
        body.minDuration = minimumTime;
        body.maxDuration = maximumTime;
    }

    public virtual void dash(GDGameLayer layer)
    {
        this.body(layer).dashHeld = true;
    }

    public virtual void dive(GDGameLayer layer)
    {
        Body body = this.body(layer);
        if (!body.paused && !body.grounded && !body.diving && body.vy != 0) {
            body.requestDive = true;
        }
    }

    public virtual void setJumpSustain(GDGameLayer layer, double seconds)
    {
        Body body = this.body(layer);
        if (!body.customSustain) {
            body.sustainDuration = Math.Max(0, seconds);
        }
    }

    public virtual void mapControls(GDGameLayer layer, string up, string left, string down, string right, string jump)
    {
        this.body(layer).controls = new string[] { up, left, down, right, jump };
    }

    public virtual void remappedControls(GDGameLayer layer, GDInstructionState state, bool defaults)
    {
        Body body = this.body(layer);
        if (body.controls.Length == 0) {
            if (defaults) {
                this.defaultControls(layer, state);
            }
            return;
        }
        if (body.ignoreControls || body.paused) {
            return;
        }
        if (state.held(body.controls[0])) {
            this.control(layer, "Up");
        }
        if (state.held(body.controls[1])) {
            this.control(layer, "Left");
        }
        if (state.held(body.controls[2])) {
            this.control(layer, "Down");
        }
        if (state.held(body.controls[3])) {
            this.control(layer, "Right");
        }
        body.jumpHeld = state.held(body.controls[4]);
        if (state.justPressed(body.controls[4])) {
            this.control(layer, "Jump");
        }
    }

    public virtual void defaultControls(GDGameLayer layer, GDInstructionState state)
    {
        Body body = this.body(layer);
        if (body.ignoreControls || body.paused) {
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
        body.jumpHeld = state.held("Space") || state.held("Up") || state.held("LShift");
        if (state.justPressed("Space") || state.justPressed("Up") || state.justPressed("LShift")) {
            this.control(layer, "Jump");
        }
    }

    public virtual void touchControls(GDGameLayer layer, GDInstructionState state, string mapper, BasicArrayList sticks, BasicArrayList buttons)
    {
        Body body = this.body(layer);
        if (body.paused || !state.enabled(layer, mapper)) {
            body.touchJumpHeld = false;
            return;
        }
        for (int i = 0; i < sticks.size(); i++) {
            GDGameLayer stick = ((GDGameLayer) sticks.get(i));
            if (state.joystick(stick, false) <= 0.2) {
                continue;
            }
            double direction = state.joystick(stick, true);
            double angle = JavaOps.abs(direction);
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
        if (pressed && !body.touchJumpHeld) {
            this.control(layer, "Jump");
        }
        body.touchJumpHeld = pressed;
        body.jumpHeld |= pressed;
    }

    public virtual void control(GDGameLayer layer, string command)
    {
        Body body = this.body(layer);
        if (string.Equals("Jump", command, StringComparison.OrdinalIgnoreCase)) {
            body.jump = true;
            body.jumpHeld = true;
        }
        if (string.Equals("Ladder", command, StringComparison.OrdinalIgnoreCase)) {
            body.grabLadder = true;
        }
        if (string.Equals("Up", command, StringComparison.OrdinalIgnoreCase)) {
            body.climb = -1;
        }
        if (string.Equals("Down", command, StringComparison.OrdinalIgnoreCase)) {
            body.climb = 1;
        }
        if (string.Equals("Right", command, StringComparison.OrdinalIgnoreCase)) {
            body.move++;
        }
        if (string.Equals("Left", command, StringComparison.OrdinalIgnoreCase)) {
            body.move--;
        }
    }

    // throws Exception
    public virtual void step(GDGameLayer layer, long elapsed, double gravity, double maxFall, double jump, double maxSpeed, double acceleration, double deceleration)
    {
        if (elapsed <= 0L || layer.isDestroyed()) {
            return;
        }
        Body body = this.body(layer);
        if (!body.customJumpSpeed) {
            body.jumpSpeed = jump;
        }
        if (!body.customGravity) {
            body.gravity = gravity;
        }
        if (!body.customMaxFall) {
            body.maxFall = maxFall;
        }
        if (body.paused) {
            return;
        }
        body.maxSpeed = maxSpeed;
        double limit = this.maximumSpeed(layer);
        double seconds = Math.Min(elapsed, 100L) / 1000.0;
        if (body.remainingMillis > 0) {
            body.remainingMillis = Math.Max(0L, body.remainingMillis - elapsed);
        }
        bool ladder = (!this.ladders.isEmpty() && (body.climbing || body.grabLadder || body.climb != 0)) && this.nearLadder(layer);
        body.climbing = ladder && (!body.jump || body.climb != 0);
        body.grabLadder = false;
        if (body.climbing) {
            body.jump = false;
            body.canJump = true;
            body.sustainLeft = 0;
        }
        bool takingOff = (body.canJump || body.remainingMillis > 0) && body.jump;
        if (takingOff) {
            body.remainingMillis = 0;
            body.vy = -body.jumpSpeed;
            if (body.evaluator) {
                body.flightTime = 0;
                body.flightSpeed = body.jumpSpeed;
                body.flightSustain = body.sustainDuration;
            }
            body.sustainLeft = body.sustainDuration;
            body.canJump = false;
        }
        body.jump = false;
        if (!body.dashing && body.move != 0) {
            body.facing = (body.move < 0 ? -1 : 1);
        }
        if (body.dashHeld && body.dashReady && body.maxDuration > 0) {
            body.dashReady = false;
            body.dashing = true;
            body.dashTime = 0;
            body.vx = body.facing * body.dashInitial;
            body.vy = 0;
            body.remainderY = 0;
        }
        if (body.dashing && (body.requestDive || body.dashTime >= body.maxDuration || (!body.dashHeld && body.dashTime >= body.minDuration))) {
            body.dashing = false;
        }
        if (!body.dashHeld && body.grounded && !body.dashing) {
            body.dashReady = true;
        }
        body.dashHeld = false;
        if (body.dashing) {
            JavaOps.addSet(ref body.dashTime, seconds);
            body.vx = body.facing * Math.Min(body.dashMax, JavaOps.plus(JavaOps.abs(body.vx), body.dashAcceleration * seconds));
        } else if (body.move != 0) {
            body.vx = Math.Max(-limit, Math.Min(limit, JavaOps.plus(body.vx, global::java.lang.JavaMath.signum(body.move) * acceleration * seconds)));
        } else {
            body.vx = global::java.lang.JavaMath.signum(body.vx) * Math.Max(0, JavaOps.abs(body.vx) - deceleration * seconds);
        }
        body.move = 0;
        if (body.requestDive && body.diveLimit > 0) {
            body.diving = true;
            body.remainingMillis = 0;
            body.canJump = false;
            body.vy = body.diveSpeed;
            body.remainderY = 0;
        }
        body.requestDive = false;
        if (!body.jumpHeld && body.evaluator) {
            body.flightSustain = Math.Min(body.flightTime, body.flightSustain);
        }
        if (!body.jumpHeld || body.vy >= 0 || body.dashing || body.diving) {
            body.sustainLeft = 0;
        }
        body.jumpHeld = false;
        double sustained = Math.Min(seconds, body.sustainLeft);
        JavaOps.subSet(ref body.sustainLeft, sustained);
        body.remainderX += body.vx * seconds;
        if (body.evaluator && body.flightSpeed > 0 && !body.diving && !body.dashing && !body.climbing) {
            double before = GDPlatformerTrajectory.jumpY(body.flightTime, body.flightSustain, body.flightSpeed, body.gravity, body.maxFall);
            JavaOps.addSet(ref body.flightTime, seconds);
            double after = GDPlatformerTrajectory.jumpY(body.flightTime, body.flightSustain, body.flightSpeed, body.gravity, body.maxFall);
            body.vy = (after - before) / seconds;
            JavaOps.addSet(ref body.remainderY, after - before);
        } else {
            body.flightSpeed = 0;
            body.vy = (body.diving ? Math.Min(body.diveLimit, JavaOps.plus(body.vy, body.diveGravity * seconds)) : Math.Min(body.maxFall, JavaOps.plus(body.vy, ((body.dashing ? body.dashGravity : body.gravity)) * (seconds - sustained))));
            if (body.climbing) {
                body.vy = body.climb * limit;
            }
            body.remainderY += body.vy * seconds;
        }
        body.climb = 0;
        int dx = ((int) body.remainderX);
        int dy = ((int) body.remainderY);
        body.remainderX -= dx;
        body.remainderY -= dy;
        int x = layer.getXP() + dx;
        int y = layer.getYP() + dy;
        int height = layer.getY2() - layer.getYP();
        bool wasGrounded = body.grounded;
        body.grounded = false;
        foreach (BasicArrayList platforms in this.surfaces) {
            int[] @fixed = this.bounds.getOrDefault(platforms, GDPlatformMotion.WHOLE_OBJECT);
            for (int i = 0; i < platforms.size(); i++) {
                GDGameLayer platform = ((GDGameLayer) platforms.get(i));
                if (platform == layer || platform.isDestroyed()) {
                    continue;
                }
                bool field = platform.field != GDMarchingField.EMPTY;
                bool grid = platform.grid != GDMutableGrid.EMPTY;
                int[] rectangles = (field ? platform.field.hitboxes() : (grid ? platform.grid.bounds : @fixed));
                bool whole = rectangles.Length == 0;
                if ((field || grid) && whole) {
                    continue;
                }
                for (int r = 0; r < Math.Max(4, rectangles.Length); r += 4) {
                    int left = ((field ? 0 : platform.getXP())) + ((whole ? 0 : rectangles[r]));
                    int right = (whole ? platform.getX2() : left + rectangles[r + 2]);
                    if (x >= right || layer.getX2() + dx <= left) {
                        continue;
                    }
                    int top = ((field ? 0 : platform.getYP())) + ((whole ? 0 : rectangles[r + 1]));
                    int bottom = (whole ? platform.getY2() : top + rectangles[r + 3]);
                    bool footAtTop = body.initialStep && body.footOrigin && layer.getYP() == top;
                    bool startsOnFloor = (body.initialStep || grid) && !this.body(platform).jumpThrough && (footAtTop || layer.getYP() + height / 2 <= top) && layer.getY2() > top;
                    if (body.vy >= 0 && (layer.getY2() <= top || startsOnFloor) && y + height >= top) {
                        y = top - height;
                        body.flightSpeed = 0;
                        body.grounded = true;
                        body.diving = false;
                        body.canJump = true;
                        body.vy = 0;
                        body.remainderY = 0;
                    } else if (!this.body(platform).jumpThrough && body.vy < 0 && layer.getYP() >= bottom && y <= bottom) {
                        y = bottom;
                        body.flightSpeed = 0;
                        body.vy = 0;
                        body.remainderY = 0;
                    }
                }
            }
        }
        if (body.grounded) {
            body.remainingMillis = 0;
        } else if (wasGrounded && !takingOff && body.graceMillis >= 0) {
            body.canJump = false;
            body.remainingMillis = body.graceMillis;
        }
        body.initialStep = false;
        layer.setPosition(x, y, layer.getZP());
        layer.updateGDObject(elapsed);
    }

}

