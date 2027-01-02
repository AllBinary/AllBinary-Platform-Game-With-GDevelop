// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Rectangular GDevelop platforms and per-instance motion in scene coordinates. 
class GDPlatformMotion : JObjectBase
{
    WeakHashMap@ bodies_GDPlatformMotion;
    IdentityHashMap@ bounds_GDPlatformMotion;
    ArrayList@ surfaces_GDPlatformMotion;
    ArrayList@ ladders_GDPlatformMotion;

    // Java field initializers run after the super constructor
    void jfields_GDPlatformMotion()
    {
    @this.bodies_GDPlatformMotion = WeakHashMap().jinit_WeakHashMap();
    @this.bounds_GDPlatformMotion = IdentityHashMap().jinit_IdentityHashMap();
    @this.surfaces_GDPlatformMotion = ArrayList().jinit_ArrayList();
    @this.ladders_GDPlatformMotion = ArrayList().jinit_ArrayList();
    }

    GDPlatformMotion@ jinit_GDPlatformMotion()
    {
        this.jfields_GDPlatformMotion();
        return this;
    }
    

    GDPlatformMotion_Body@ body(GDGameLayer@ layer)
    {
        if (!this.bodies_GDPlatformMotion.containsKey(layer)) {
            this.bodies_GDPlatformMotion.put(layer, GDPlatformMotion_Body().jinit_GDPlatformMotion_Body());
        }
        return (cast<GDPlatformMotion_Body>(this.bodies_GDPlatformMotion.get(layer)));
    }
    

    void reset()
    {
        this.surfaces_GDPlatformMotion.clear();
        this.ladders_GDPlatformMotion.clear();
        this.bodies_GDPlatformMotion.clear();
        this.bounds_GDPlatformMotion.clear();
    }
    

    void beginFrame()
    {
        this.surfaces_GDPlatformMotion.clear();
        this.ladders_GDPlatformMotion.clear();
    }
    

    void addLadders(BasicArrayList@ platforms)
    {
        this.ladders_GDPlatformMotion.add(platforms);
    }
    

    void addLadders(BasicArrayList@ platforms, int[]@ rectangles)
    {
        this.addLadders(platforms);
        this.bounds_GDPlatformMotion.put(platforms, jbox(rectangles));
    }
    

    void addJumpThroughTiles(BasicArrayList@ platforms, int[]@ rectangles)
    {
        this.addSurfaces(platforms, rectangles);
        for (int i = 0; i < platforms.size(); i++) {
            this.jumpThrough(cast<GDGameLayer>(platforms.get(i)), true);
        }
    }
    

    bool onLadder(GDGameLayer@ layer)
    {
        return this.body(layer).climbing;
    }
    

    bool nearLadder(GDGameLayer@ layer)
    {
        int mid = layer.getXP() + layer.gdObject.width / 2;
        { Iterator@ jeach0 = this.ladders_GDPlatformMotion.iterator(); while (jeach0.hasNext()) {
            BasicArrayList@ list = cast<BasicArrayList>(jeach0.next());
            for (int i = 0; i < list.size(); i++) {
                GDGameLayer@ ladder = cast<GDGameLayer>(list.get(i));
                if (ladder.isDestroyed()) {
                    continue;
                }
                if (this.bounds_GDPlatformMotion.containsKey(list)) {
                    int[]@ rectangles = jarrayOf_Int(this.bounds_GDPlatformMotion.get(list));
                    for (int r = 0; r < int(rectangles.length()); r += 4) {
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
        } }
        return false;
    }
    

    void addSurfaces(BasicArrayList@ platforms)
    {
        this.surfaces_GDPlatformMotion.add(platforms);
    }
    

    bool contains(GDGameLayer@ target, int x, int y)
    {
        { Iterator@ jeach1 = this.bounds_GDPlatformMotion.keySet().iterator(); while (jeach1.hasNext()) {
            BasicArrayList@ list = cast<BasicArrayList>(jeach1.next());
            if (!list.contains(target)) {
                continue;
            }
            int[]@ rectangles = jarrayOf_Int(this.bounds_GDPlatformMotion.get(list));
            for (int r = 0; r < int(rectangles.length()); r += 4) {
                int left = target.getXP() + rectangles[r];
                int top = target.getYP() + rectangles[r + 1];
                if (x >= left && x < left + rectangles[r + 2] && y >= top && y < top + rectangles[r + 3]) {
                    return true;
                }
            }
            return false;
        } }
        return x >= target.getXP() && x < target.getX2() && y >= target.getYP() && y < target.getY2();
    }
    

    void addSurfaces(BasicArrayList@ platforms, int[]@ rectangles)
    {
        this.addSurfaces(platforms);
        this.bounds_GDPlatformMotion.put(platforms, jbox(rectangles));
    }
    

    bool falling(GDGameLayer@ layer)
    {
        return 0 < this.body(layer).vy;
    }
    

    bool grounded(GDGameLayer@ layer)
    {
        return this.body(layer).grounded;
    }
    

    void markFootOrigin(GDGameLayer@ layer)
    {
        this.body(layer).footOrigin = true;
    }
    

    bool canJump(GDGameLayer@ layer)
    {
        GDPlatformMotion_Body@ body = this.body(layer);
        return !body.paused && (body.canJump || body.remainingMillis > 0);
    }
    

    void allowJump(GDGameLayer@ layer)
    {
        this.body(layer).canJump = true;
    }
    

    double jumpSpeed(GDGameLayer@ layer)
    {
        return this.body(layer).jumpSpeed;
    }
    

    void configureEvaluator(BasicArrayList@ characters, double gravity, double maxFall, double maxSpeed, double sustain, double height)
    {
        for (int index = 0; index < characters.size(); index++) {
            GDGameLayer@ layer = cast<GDGameLayer>(characters.get(index));
            GDPlatformMotion_Body@ body = this.body(layer);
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
    

    double gravity(GDGameLayer@ layer)
    {
        return this.body(layer).gravity;
    }
    

    double maxFall(GDGameLayer@ layer)
    {
        return this.body(layer).maxFall;
    }
    

    double sustain(GDGameLayer@ layer)
    {
        return this.body(layer).sustainDuration;
    }
    

    void gravity(GDGameLayer@ layer, double value)
    {
        GDPlatformMotion_Body@ body = this.body(layer);
        body.gravity = Math::max(0, value);
        body.customGravity = true;
    }
    

    void maxFall(GDGameLayer@ layer, double value)
    {
        GDPlatformMotion_Body@ body = this.body(layer);
        body.maxFall = Math::max(0, value);
        body.customMaxFall = true;
    }
    

    void sustain(GDGameLayer@ layer, double value)
    {
        GDPlatformMotion_Body@ body = this.body(layer);
        body.sustainDuration = Math::max(0, value);
        body.customSustain = true;
    }
    

    void jumpHeight(GDGameLayer@ layer, double height)
    {
        GDPlatformMotion_Body@ body = this.body(layer);
        this.jumpSpeed(layer, GDPlatformerTrajectory::speedForHeight(height, body.sustainDuration, body.gravity, body.maxFall));
    }
    

    void drawJump(GDGameLayer@ layer, GDPrimitiveDrawing@ painter)
    {
        GDPlatformMotion_Body@ body = this.body(layer);
        int frequency = 30;
        int samples = 3 * frequency;
        int[]@ x = array<int>(samples);
        int[]@ held = array<int>(samples);
        int[]@ released = array<int>(samples);
        double speed = this.maximumSpeed(layer);
        for (int index = 0; index < samples; index++) {
            double time = (double(frequency) == 0 ? jdiv(double(frequency), double(index)) : double(index) / double(frequency));
            x[index] = int(Math::round(speed * time));
            held[index] = int(Math::round(GDPlatformerTrajectory::jumpY(time, body.sustainDuration, body.jumpSpeed, body.gravity, body.maxFall)));
            released[index] = int(Math::round(GDPlatformerTrajectory::jumpY(time, 0, body.jumpSpeed, body.gravity, body.maxFall)));
        }
        painter.drawBand(x, held, released);
    }
    

    double evaluateJump(GDGameLayer@ layer, string property, double value, double sustain)
    {
        GDPlatformMotion_Body@ body = this.body(layer);
        double speed = body.jumpSpeed;
        if ((property == "JumpY")) {
            return GDPlatformerTrajectory::jumpY(value, sustain, speed, body.gravity, body.maxFall);
        }
        if ((property == "JumpPeakTime") || (property == "JumpPeakY")) {
            double peak = GDPlatformerTrajectory::peakTime(sustain, speed, body.gravity, body.maxFall);
            return ((property == "JumpPeakTime") ? peak : GDPlatformerTrajectory::jumpY(peak, sustain, speed, body.gravity, body.maxFall));
        }
        return GDPlatformerTrajectory::crossingTime(value, (property == "JumpDownTime"), sustain, speed, body.gravity, body.maxFall);
    }
    

    void jumpSpeed(GDGameLayer@ layer, double value)
    {
        GDPlatformMotion_Body@ body = this.body(layer);
        body.jumpSpeed = Math::max(0, value);
        body.customJumpSpeed = true;
    }
    

    void coyoteTime(GDGameLayer@ layer, double seconds)
    {
        GDPlatformMotion_Body@ body = this.body(layer);
        if (body.initialStep) {
            body.canJump = false;
        }
        body.graceMillis = Math::max(int64(0), Math::round(seconds * 1000.0));
    }
    

    bool canCoyoteJump(GDGameLayer@ layer)
    {
        return this.body(layer).remainingMillis > 0;
    }
    

    bool jumping(GDGameLayer@ layer)
    {
        return !this.onLadder(layer) && this.body(layer).vy < 0;
    }
    

    bool hasBodies()
    {
        return !this.bodies_GDPlatformMotion.isEmpty();
    }
    

    bool usesLayerBounds(GDGameLayer@ layer)
    {
        return this.bodies_GDPlatformMotion.containsKey(layer) && 0 < this.body(layer).maxSpeed;
    }
    

    double horizontalSpeed(GDGameLayer@ layer)
    {
        return this.body(layer).vx;
    }
    

    bool moving(GDGameLayer@ layer)
    {
        GDPlatformMotion_Body@ body = this.body(layer);
        return body.vx != 0 || body.vy != 0 || body.move != 0;
    }
    

    bool movingEvenALittle(GDGameLayer@ layer)
    {
        GDPlatformMotion_Body@ body = this.body(layer);
        return body.vx != 0 || body.vy != 0;
    }
    

    void setMaximumSpeed(GDGameLayer@ layer, double value)
    {
        auto jo1 = this.body(layer); jo1.speedLimit = Math::max(0, value);
    }
    

    double maximumSpeed(GDGameLayer@ layer)
    {
        GDPlatformMotion_Body@ body = this.body(layer);
        return (0 <= body.speedLimit ? body.speedLimit : body.maxSpeed);
    }
    

    void ignoreControls(GDGameLayer@ layer, bool ignore)
    {
        this.body(layer).ignoreControls = ignore;
    }
    

    void jumpThrough(GDGameLayer@ layer, bool jumpThrough)
    {
        this.body(layer).jumpThrough = jumpThrough;
    }
    

    void active(GDGameLayer@ layer, bool active)
    {
        this.body(layer).paused = !active;
    }
    

    void configureDive(GDGameLayer@ layer, double speed, double gravity, double limit)
    {
        GDPlatformMotion_Body@ body = this.body(layer);
        body.diveSpeed = speed;
        body.diveGravity = gravity;
        body.diveLimit = limit;
    }
    

    void configureDash(GDGameLayer@ layer, double initial, double acceleration, double maximum, double gravity, double minimumTime, double maximumTime)
    {
        GDPlatformMotion_Body@ body = this.body(layer);
        body.dashInitial = initial;
        body.dashAcceleration = acceleration;
        body.dashMax = maximum;
        body.dashGravity = gravity;
        body.minDuration = minimumTime;
        body.maxDuration = maximumTime;
    }
    

    void dash(GDGameLayer@ layer)
    {
        this.body(layer).dashHeld = true;
    }
    

    void dive(GDGameLayer@ layer)
    {
        GDPlatformMotion_Body@ body = this.body(layer);
        if (!body.paused && !body.grounded && !body.diving && body.vy != 0) {
            body.requestDive = true;
        }
    }
    

    void setJumpSustain(GDGameLayer@ layer, double seconds)
    {
        GDPlatformMotion_Body@ body = this.body(layer);
        if (!body.customSustain) {
            body.sustainDuration = Math::max(0, seconds);
        }
    }
    

    void mapControls(GDGameLayer@ layer, string up, string left, string down, string right, string jump)
    {
        @this.body(layer).controls_Body = array<string> = {up, left, down, right, jump};
    }
    

    void remappedControls(GDGameLayer@ layer, GDInstructionState@ state, bool defaults)
    {
        GDPlatformMotion_Body@ body = this.body(layer);
        if (int(body.controls_Body.length()) == 0) {
            if (defaults) {
                this.defaultControls(layer, state);
            }
            return;
        }
        if (body.ignoreControls || body.paused) {
            return;
        }
        if (state.held(body.controls_Body[0])) {
            this.control(layer, "Up");
        }
        if (state.held(body.controls_Body[1])) {
            this.control(layer, "Left");
        }
        if (state.held(body.controls_Body[2])) {
            this.control(layer, "Down");
        }
        if (state.held(body.controls_Body[3])) {
            this.control(layer, "Right");
        }
        body.jumpHeld = state.held(body.controls_Body[4]);
        if (state.justPressed(body.controls_Body[4])) {
            this.control(layer, "Jump");
        }
    }
    

    void defaultControls(GDGameLayer@ layer, GDInstructionState@ state)
    {
        GDPlatformMotion_Body@ body = this.body(layer);
        if (body.ignoreControls || body.paused) {
            return;
        }
        if (!this.ladders_GDPlatformMotion.isEmpty()) {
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
    

    void touchControls(GDGameLayer@ layer, GDInstructionState@ state, string mapper, BasicArrayList@ sticks, BasicArrayList@ buttons)
    {
        GDPlatformMotion_Body@ body = this.body(layer);
        if (body.paused || !state.enabled(layer, mapper)) {
            body.touchJumpHeld = false;
            return;
        }
        for (int i = 0; i < sticks.size(); i++) {
            GDGameLayer@ stick = cast<GDGameLayer>(sticks.get(i));
            if (state.joystick(stick, false) <= 0.2) {
                continue;
            }
            double direction = state.joystick(stick, true);
            double angle = Math::abs(direction);
            if (angle < 67.5) {
                this.control(layer, "Right");
            }
            if (112.5 < angle) {
                this.control(layer, "Left");
            }
            if (!this.ladders_GDPlatformMotion.isEmpty() && 22.5 < angle && angle < 157.5) {
                this.control(layer, (direction < 0.0 ? "Up" : "Down"));
            }
            break;
        }
        bool pressed = state.pressingAny(buttons);
        if (pressed && !body.touchJumpHeld) {
            this.control(layer, "Jump");
        }
        body.touchJumpHeld = pressed;
        body.jumpHeld = (pressed) || body.jumpHeld;
    }
    

    void control(GDGameLayer@ layer, string command)
    {
        GDPlatformMotion_Body@ body = this.body(layer);
        if (String::equalsIgnoreCase("Jump", command)) {
            body.jump = true;
            body.jumpHeld = true;
        }
        if (String::equalsIgnoreCase("Ladder", command)) {
            body.grabLadder = true;
        }
        if (String::equalsIgnoreCase("Up", command)) {
            body.climb = -1;
        }
        if (String::equalsIgnoreCase("Down", command)) {
            body.climb = 1;
        }
        if (String::equalsIgnoreCase("Right", command)) {
            body.move++;
        }
        if (String::equalsIgnoreCase("Left", command)) {
            body.move--;
        }
    }
    

    void step(GDGameLayer@ layer, int64 elapsed, double gravity, double maxFall, double jump, double maxSpeed, double acceleration, double deceleration)
    {
        if (elapsed <= 0 || layer.isDestroyed()) {
            return;
        }
        GDPlatformMotion_Body@ body = this.body(layer);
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
        double seconds = Math::min(elapsed, int64(100)) / 1000.0;
        if (body.remainingMillis > 0) {
            body.remainingMillis = Math::max(int64(0), body.remainingMillis - elapsed);
        }
        bool ladder = (!this.ladders_GDPlatformMotion.isEmpty() && (body.climbing || body.grabLadder || body.climb != 0)) && this.nearLadder(layer);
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
        if (body.dashHeld && body.dashReady && 0 < body.maxDuration) {
            body.dashReady = false;
            body.dashing = true;
            body.dashTime = 0;
            body.vx = body.facing * body.dashInitial;
            body.vy = 0;
            body.remainderY = 0;
        }
        if (body.dashing && (body.requestDive || body.maxDuration <= body.dashTime || (!body.dashHeld && body.minDuration <= body.dashTime))) {
            body.dashing = false;
        }
        if (!body.dashHeld && body.grounded && !body.dashing) {
            body.dashReady = true;
        }
        body.dashHeld = false;
        if (body.dashing) {
            body.dashTime += seconds;
            body.vx = body.facing * Math::min(body.dashMax, Math::abs(body.vx) + body.dashAcceleration * seconds);
        } else if (body.move != 0) {
            body.vx = Math::max(-limit, Math::min(limit, body.vx + Math::signum(body.move) * acceleration * seconds));
        } else {
            body.vx = Math::signum(body.vx) * Math::max(0, Math::abs(body.vx) - deceleration * seconds);
        }
        body.move = 0;
        if (body.requestDive && 0 < body.diveLimit) {
            body.diving = true;
            body.remainingMillis = 0;
            body.canJump = false;
            body.vy = body.diveSpeed;
            body.remainderY = 0;
        }
        body.requestDive = false;
        if (!body.jumpHeld && body.evaluator) {
            body.flightSustain = Math::min(body.flightTime, body.flightSustain);
        }
        if (!body.jumpHeld || 0 <= body.vy || body.dashing || body.diving) {
            body.sustainLeft = 0;
        }
        body.jumpHeld = false;
        double sustained = Math::min(seconds, body.sustainLeft);
        body.sustainLeft -= sustained;
        body.remainderX += body.vx * seconds;
        if (body.evaluator && 0 < body.flightSpeed && !body.diving && !body.dashing && !body.climbing) {
            double before = GDPlatformerTrajectory::jumpY(body.flightTime, body.flightSustain, body.flightSpeed, body.gravity, body.maxFall);
            body.flightTime += seconds;
            double after = GDPlatformerTrajectory::jumpY(body.flightTime, body.flightSustain, body.flightSpeed, body.gravity, body.maxFall);
            body.vy = (seconds == 0 ? jdiv(seconds, (after - before)) : (after - before) / seconds);
            body.remainderY += after - before;
        } else {
            body.flightSpeed = 0;
            body.vy = (body.diving ? Math::min(body.diveLimit, body.vy + body.diveGravity * seconds) : Math::min(body.maxFall, body.vy + ((body.dashing ? body.dashGravity : body.gravity)) * (seconds - sustained)));
            if (body.climbing) {
                body.vy = body.climb * limit;
            }
            body.remainderY += body.vy * seconds;
        }
        body.climb = 0;
        int dx = int(jdoubleToInt(body.remainderX));
        int dy = int(jdoubleToInt(body.remainderY));
        body.remainderX -= dx;
        body.remainderY -= dy;
        int x = layer.getXP() + dx;
        int y = layer.getYP() + dy;
        int height = layer.getY2() - layer.getYP();
        bool wasGrounded = body.grounded;
        body.grounded = false;
        { Iterator@ jeach2 = this.surfaces_GDPlatformMotion.iterator(); while (jeach2.hasNext()) {
            BasicArrayList@ platforms = cast<BasicArrayList>(jeach2.next());
            int[]@ fixed = jarrayOf_Int(this.bounds_GDPlatformMotion.getOrDefault(platforms, jbox(GDPlatformMotion::WHOLE_OBJECT)));
            for (int i = 0; i < platforms.size(); i++) {
                GDGameLayer@ platform = cast<GDGameLayer>(platforms.get(i));
                if (platform is layer || platform.isDestroyed()) {
                    continue;
                }
                bool field = platform.field !is GDMarchingField::EMPTY;
                bool grid = platform.grid !is GDMutableGrid::EMPTY;
                int[]@ rectangles = (field ? platform.field.hitboxes() : (grid ? platform.grid.bounds : fixed));
                bool whole = int(rectangles.length()) == 0;
                if ((field || grid) && whole) {
                    continue;
                }
                for (int r = 0; r < Math::max(4, int(rectangles.length())); r += 4) {
                    int left = ((field ? 0 : platform.getXP())) + ((whole ? 0 : rectangles[r]));
                    int right = (whole ? platform.getX2() : left + rectangles[r + 2]);
                    if (x >= right || layer.getX2() + dx <= left) {
                        continue;
                    }
                    int top = ((field ? 0 : platform.getYP())) + ((whole ? 0 : rectangles[r + 1]));
                    int bottom = (whole ? platform.getY2() : top + rectangles[r + 3]);
                    bool footAtTop = body.initialStep && body.footOrigin && layer.getYP() == top;
                    bool startsOnFloor = (body.initialStep || grid) && !this.body(platform).jumpThrough && (footAtTop || layer.getYP() + height / 2 <= top) && layer.getY2() > top;
                    if (0 <= body.vy && (layer.getY2() <= top || startsOnFloor) && y + height >= top) {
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
        } }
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

namespace GDPlatformMotion
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_WHOLE_OBJECT = array<int>(0);
    }

    int[]@ jcell_WHOLE_OBJECT;
    int[]@ get_WHOLE_OBJECT() property { jclinit(); return jcell_WHOLE_OBJECT; }
    void set_WHOLE_OBJECT(int[]@ value) property { jclinit(); @jcell_WHOLE_OBJECT = value; }
}

class GDPlatformMotion_Body : JObjectBase
{
    string[]@ controls_Body;
    double vx;
    double vy;
    double remainderX;
    double remainderY;
    bool grounded;
    bool footOrigin;
    int64 graceMillis;
    int64 remainingMillis;
    bool initialStep;
    bool paused;
    bool canJump;
    bool jump;
    bool jumpHeld;
    bool touchJumpHeld;
    double jumpSpeed;
    bool customJumpSpeed;
    bool evaluator;
    bool customSustain;
    double gravity;
    double maxFall;
    bool customGravity;
    bool customMaxFall;
    double flightTime;
    double flightSpeed;
    double flightSustain;
    double sustainLeft;
    double sustainDuration;
    bool diving;
    bool requestDive;
    bool dashHeld;
    bool dashing;
    bool dashReady;
    int facing;
    double dashTime;
    double dashInitial;
    double dashAcceleration;
    double dashMax;
    double dashGravity;
    double minDuration;
    double maxDuration;
    double diveSpeed;
    double diveGravity;
    double diveLimit;
    int move;
    double speedLimit;
    double maxSpeed;
    bool ignoreControls;
    bool jumpThrough;
    bool climbing;
    bool grabLadder;
    int climb;

    // Java field initializers run after the super constructor
    void jfields_GDPlatformMotion_Body()
    {
        @this.controls_Body = array<string>(0);
        
        
        
        
        
        
        this.graceMillis = int64(-1);
        
        this.initialStep = true;
        
        this.canJump = true;
        
        
        
        
        
        
        
        this.gravity = 1000.0;
        this.maxFall = 700.0;
        
        
        
        
        
        
        
        
        
        
        
        this.dashReady = true;
        this.facing = 1;
        
        
        
        
        
        
        
        
        
        
        
        this.speedLimit = double(-1);
        
        
        
        
        
        
    }

    GDPlatformMotion_Body@ jinit_GDPlatformMotion_Body()
    {
        this.jfields_GDPlatformMotion_Body();
        return this;
    }
}

