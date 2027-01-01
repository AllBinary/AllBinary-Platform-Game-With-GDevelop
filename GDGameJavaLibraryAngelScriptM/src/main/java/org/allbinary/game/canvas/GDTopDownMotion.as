// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Top-down controls integrated in seconds, retaining subpixel motion between frames. 
class GDTopDownMotion : JObjectBase
{
    WeakHashMap@ motions_GDTopDownMotion;
    HashMap@ bounds_GDTopDownMotion;

    // Java field initializers run after the super constructor
    void jfields_GDTopDownMotion()
    {
    @this.motions_GDTopDownMotion = WeakHashMap().jinit_WeakHashMap();
    @this.bounds_GDTopDownMotion = HashMap().jinit_HashMap();
    }

    GDTopDownMotion@ jinit_GDTopDownMotion()
    {
        this.jfields_GDTopDownMotion();
        return this;
    }
    

    void reset()
    {
        this.motions_GDTopDownMotion.clear();
        this.bounds_GDTopDownMotion.clear();
    }
    

    void grid(GDGameLayer@ layer, int cellSize, int offsetX, int offsetY)
    {
        GDTopDownMotion_Motion@ motion = this.motion(layer);
        motion.cellSize = cellSize;
        motion.offsetX = offsetX;
        motion.offsetY = offsetY;
    }
    

    bool usesGrid(GDGameLayer@ layer)
    {
        return this.motions_GDTopDownMotion.containsKey(layer) && (cast<GDTopDownMotion_Motion>(this.motions_GDTopDownMotion.get(layer))).cellSize > 0;
    }
    

    double velocity(GDGameLayer@ layer, bool horizontal)
    {
        GDTopDownMotion_Motion@ motion = this.motion(layer);
        return (horizontal ? motion.vx : motion.vy);
    }
    

    double angle(GDGameLayer@ layer)
    {
        return this.motion(layer).movementAngle;
    }
    

    void animateDirection(GDGameLayer@ layer, string prefix, int directions, double offset)
    {
        GDTopDownMotion_Motion@ body = this.motion(layer);
        if (directions < 1 || !this.moving(layer)) {
            return;
        }
        double degrees = Math::toDegrees(Math::atan2(body.vy, body.vx)) - offset;
        int heading = Math::floorMod(int(Math::round(degrees * double(directions) / 360.0)), directions);
        string animation = layer.gdObject.getAnimation(prefix + jstr(heading));
        if (layer.gdObject.setAnimation(animation)) {
            layer.resetAnimation();
        }
    }
    

    bool active(GDGameLayer@ layer, GDInstructionState@ state, string behavior)
    {
        if (state.enabled(layer, behavior)) {
            return true;
        }
        GDTopDownMotion_Motion@ body = this.motion(layer);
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
    

    void usePixelIsometry(GDGameLayer@ layer)
    {
        this.motion(layer).pixelIsometric = true;
    }
    

    bool needsBounds()
    {
        return this.bounds_GDTopDownMotion.isEmpty();
    }
    

    void registerBounds(string name, int animation, double originX, double originY, double[]@[]@ polygons)
    {
        ArrayList@ rectangles = ArrayList().jinit_ArrayList();
        { auto@ jeach0 = polygons; for (uint jindex0 = 0; jindex0 < jeach0.length(); jindex0++) {
            double[]@ points = jeach0[jindex0];
            if (int(points.length()) < 6) {
                continue;
            }
            double left = points[0];
            double right = left;
            double top = points[1];
            double bottom = top;
            for (int i = 2; i < int(points.length()); i += 2) {
                left = Math::min(left, points[i]);
                right = Math::max(right, points[i]);
                top = Math::min(top, points[i + 1]);
                bottom = Math::max(bottom, points[i + 1]);
            }
            if (left < right && top < bottom) {
                rectangles.add(jbox(array<int> = {int(jdoubleToInt(Math::floor(left - originX))), int(jdoubleToInt(Math::floor(top - originY))), int(jdoubleToInt(Math::ceil(right - originX))), int(jdoubleToInt(Math::ceil(bottom - originY)))}));
            }
        } }
        this.bounds_GDTopDownMotion.put(jbox(name + "/" + jstr(animation)), jbox(rectangles.toArray(array<int[]@>(0))));
    }
    

    GDTopDownMotion_Motion@ motion(GDGameLayer@ layer)
    {
        if (!this.motions_GDTopDownMotion.containsKey(layer)) {
            this.motions_GDTopDownMotion.put(layer, GDTopDownMotion_Motion().jinit_GDTopDownMotion_Motion());
        }
        return (cast<GDTopDownMotion_Motion>(this.motions_GDTopDownMotion.get(layer)));
    }
    

    bool movingAround(GDGameLayer@ layer, double center, double tolerance)
    {
        if (!this.moving(layer)) {
            return false;
        }
        GDTopDownMotion_Motion@ body = this.motion(layer);
        double delta = Math::toDegrees(Math::atan2(body.vy, body.vx)) - center;
        return Math::abs(Math::IEEEremainder(delta, 360.0)) <= tolerance;
    }
    

    bool moving(GDGameLayer@ layer)
    {
        GDTopDownMotion_Motion@ body = cast<GDTopDownMotion_Motion>(this.motions_GDTopDownMotion.get(layer));
        return body !is null && (body.vx != 0 || body.vy != 0);
    }
    

    void remappedControls(GDGameLayer@ layer, GDInstructionState@ state, string behavior, string up, string left, string down, string right)
    {
        if (!state.enabled(layer, behavior)) {
            return;
        }
        if (!up.isEmpty() && state.held(up)) {
            this.control(layer, "Up");
        }
        if (!left.isEmpty() && state.held(left)) {
            this.control(layer, "Left");
        }
        if (!down.isEmpty() && state.held(down)) {
            this.control(layer, "Down");
        }
        if (!right.isEmpty() && state.held(right)) {
            this.control(layer, "Right");
        }
    }
    

    void control(GDGameLayer@ layer, string name)
    {
        GDTopDownMotion_Motion@ body = this.motion(layer);
        if (String::equalsIgnoreCase("Left", name)) {
            body.controls |= 1;
        }
        if (String::equalsIgnoreCase("Right", name)) {
            body.controls |= 2;
        }
        if (String::equalsIgnoreCase("Up", name)) {
            body.controls |= 4;
        }
        if (String::equalsIgnoreCase("Down", name)) {
            body.controls |= 8;
        }
    }
    

    void useNavigationCollision(GDGameLayer@ layer)
    {
        this.motion(layer).navigationCollision = true;
    }
    

    void separate(GDGameLayer@ layer, GDGameLayer@ obstacle)
    {
        GDTopDownMotion_Motion@ body = this.motion(layer);
        if (!body.barriers.contains(obstacle)) {
            body.barriers.add(obstacle);
        }
        this.pushOut(layer, obstacle, body);
    }
    

    void pushOut(GDGameLayer@ layer, GDGameLayer@ obstacle, GDTopDownMotion_Motion@ body)
    {
        int[]@ surfaces = obstacle.tileSurfaces;
        if (surfaces !is GDGameLayer::NO_TILE_SURFACES) {
            for (int i = 0; i < int(surfaces.length()); i += 4) {
                auto jo1 = obstacle.getXP() + surfaces[i]; auto jo2 = obstacle.getYP() + surfaces[i + 1]; auto jo3 = obstacle.getXP() + surfaces[i + 2]; this.separateRectangle(layer, body, jo1, jo2, jo3, obstacle.getYP() + surfaces[i + 3]);
            }
            return;
        }
        string key = obstacle.gdObject.name + "/" + jstr(obstacle.gdObject.animation);
        if (this.bounds_GDTopDownMotion.containsKey(jbox(key))) {
            { auto@ jeach1 = (cast<array<int[]@>>(jrefOf(this.bounds_GDTopDownMotion.get(jbox(key))))); for (uint jindex1 = 0; jindex1 < jeach1.length(); jindex1++) {
                int[]@ rectangle = jeach1[jindex1];
                auto jo4 = obstacle.getXP() + rectangle[0]; auto jo5 = obstacle.getYP() + rectangle[1]; auto jo6 = obstacle.getXP() + rectangle[2]; this.separateRectangle(layer, body, jo4, jo5, jo6, obstacle.getYP() + rectangle[3]);
            } }
        } else {
            auto jo7 = obstacle.getXP(); auto jo8 = obstacle.getYP(); auto jo9 = obstacle.getXP() + obstacle.gdObject.width; this.separateRectangle(layer, body, jo7, jo8, jo9, obstacle.getYP() + obstacle.gdObject.height);
        }
    }
    

    void separateRectangle(GDGameLayer@ layer, GDTopDownMotion_Motion@ body, int minX, int minY, int maxX, int maxY)
    {
        int x = layer.getXP();
        int y = layer.getYP();
        string key = layer.gdObject.name + "/" + jstr(layer.gdObject.animation);
        int[]@[]@ shapes = cast<array<int[]@>>(jrefOf(this.bounds_GDTopDownMotion.get(jbox(key))));
        if (shapes !is null) {
            { auto@ jeach2 = shapes; for (uint jindex2 = 0; jindex2 < jeach2.length(); jindex2++) {
                int[]@ shape = jeach2[jindex2];
                auto jo10 = layer.getXP() + shape[2] - minX; auto jo11 = maxX - layer.getXP() - shape[0]; auto jo12 = layer.getYP() + shape[3] - minY; this.resolveOverlap(layer, body, jo10, jo11, jo12, maxY - layer.getYP() - shape[1]);
            } }
        } else {
            this.resolveOverlap(layer, body, x + layer.gdObject.width - minX, maxX - x, y + layer.gdObject.height - minY, maxY - y);
        }
    }
    

    void resolveOverlap(GDGameLayer@ layer, GDTopDownMotion_Motion@ body, int left, int right, int top, int bottom)
    {
        int x = layer.getXP();
        int y = layer.getYP();
        if (left <= 0 || right <= 0 || top <= 0 || bottom <= 0) {
            return;
        }
        if (Math::min(left, right) < Math::min(top, bottom)) {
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
    

    void ignoreDefaultControls(GDGameLayer@ layer, bool ignore)
    {
        this.motion(layer).defaultControls = (ignore ? 0 : 1);
    }
    

    double setting(GDGameLayer@ layer, bool speed, double initial)
    {
        GDTopDownMotion_Motion@ motion = this.motion(layer);
        double setting = (speed ? motion.speedSetting : motion.decelerationSetting);
        return (setting < 0.0 ? initial : setting);
    }
    

    void configure(GDGameLayer@ layer, bool speed, double value)
    {
        if (speed) {
            auto jo13 = this.motion(layer); jo13.speedSetting = Math::max(0, value);
        } else {
            auto jo14 = this.motion(layer); jo14.decelerationSetting = Math::max(0, value);
        }
    }
    

    void step(GDGameLayer@ layer, GDInstructionState@ state, int64 elapsed, bool initialControls, bool diagonals, double defaultSpeed, double acceleration, double defaultDeceleration, bool rotate, double turnRate, double offset, double movementOffset)
    {
        GDTopDownMotion_Motion@ body = this.motion(layer);
        double speed = (body.speedSetting < 0 ? defaultSpeed : body.speedSetting);
        bool defaults = (body.defaultControls < 0 ? initialControls : body.defaultControls == 1);
        double deceleration = (body.decelerationSetting < 0 ? defaultDeceleration : body.decelerationSetting);
        double dt = Math::max(0, elapsed) * (4611686018427388.0 / 1125899906842624.0 / 4096.0);
        int keys = body.controls;
        body.controls = 0;
        int x = (((keys & 2) != 0 || defaults && state.held("Right") ? 1 : 0)) - (((keys & 1) != 0 || defaults && state.held("Left") ? 1 : 0));
        int y = (!diagonals && x != 0 ? 0 : (((keys & 8) != 0 || defaults && state.held("Down") ? 1 : 0)) - (((keys & 4) != 0 || defaults && state.held("Up") ? 1 : 0)));
        bool grid = body.cellSize > 0 && movementOffset == 0.0;
        bool brakeX = grid && x == 0 && (5902958103587057.0 / 1125899906842624.0 / 524288.0) < Math::abs(body.vx);
        bool brakeY = grid && y == 0 && (5902958103587057.0 / 1125899906842624.0 / 524288.0) < Math::abs(body.vy);
        if (brakeX && !body.brakingX) {
            body.targetX = GDTopDownMotion::stoppingCell(layer.getXP(), body.vx, deceleration, body.cellSize, body.offsetX);
        }
        if (brakeY && !body.brakingY) {
            body.targetY = GDTopDownMotion::stoppingCell(layer.getYP(), body.vy, deceleration, body.cellSize, body.offsetY);
        }
        body.brakingX = brakeX;
        body.brakingY = brakeY;
        bool active = x != 0 || y != 0;
        double heading = Math::atan2(y, x) + Math::toRadians(movementOffset);
        double goalX = (active ? speed * Math::cos(heading) : 0);
        double goalY = (active ? speed * Math::sin(heading) : 0);
        double difference = Math::hypot(goalX - body.vx, goalY - body.vy);
        double limit = dt * ((active ? acceleration : deceleration));
        if (difference <= limit) {
            body.vx = goalX;
            body.vy = goalY;
        } else {
            body.vx += (difference == 0 ? jdiv(difference, (goalX - body.vx) * limit) : (goalX - body.vx) * limit / difference);
            body.vy += (difference == 0 ? jdiv(difference, (goalY - body.vy) * limit) : (goalY - body.vy) * limit / difference);
        }
        if (brakeX) {
            body.vx = GDTopDownMotion::arrivalVelocity(body.targetX - layer.getXP(), speed, deceleration, dt);
            if (!diagonals) {
                body.vy = 0;
            }
        }
        if (brakeY) {
            body.vy = GDTopDownMotion::arrivalVelocity(body.targetY - layer.getYP(), speed, deceleration, dt);
            if (!diagonals) {
                body.vx = 0;
            }
        }
        if (!this.moving(layer)) {
            body.barriers.clear();
            return;
        }
        body.movementAngle = Math::toDegrees(Math::atan2(body.vy, body.vx));
        if (body.pixelIsometric) {
            double projected = Math::sqrt(0.5) * dt;
            body.remainderX += (body.vx - body.vy) * projected;
            body.remainderY += (body.vx + body.vy) * projected * 0.5;
        } else {
            body.remainderX += body.vx * dt;
            body.remainderY += body.vy * dt;
        }
        int dx = int(jdoubleToInt(body.remainderX));
        int dy = int(jdoubleToInt(body.remainderY));
        body.remainderX -= dx;
        body.remainderY -= dy;
        if (rotate) {
            double diff = Math::IEEEremainder(Math::toDegrees(Math::atan2(body.vy, body.vx)) + offset - double(layer.gdObject.Angle()), 360);
            body.remainderAngle += Math::max(-turnRate * dt, Math::min(diff, turnRate * dt));
            int change = int(jdoubleToInt(body.remainderAngle));
            body.remainderAngle -= change;
            if (change != 0) {
                layer.gdObject.setAngle(int16((int(layer.gdObject.Angle()) + change)), layer);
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
        { Iterator@ jeach3 = body.barriers.iterator(); while (jeach3.hasNext()) {
            GDGameLayer@ barrier = cast<GDGameLayer>(jeach3.next());
            if (!barrier.isDestroyed()) {
                this.pushOut(layer, barrier, body);
            }
        } }
        body.barriers.clear();
    }
}

namespace GDTopDownMotion
{
    

    int stoppingCell(int position, double speed, double deceleration, int cellSize, int offset)
    {
        double distance = (0.0 < deceleration ? jdiv((2.0 * deceleration), speed * Math::abs(speed)) : 0);
        double index = (double(cellSize) == 0 ? jdiv(double(cellSize), (double(position - offset) + distance)) : (double(position - offset) + distance) / double(cellSize));
        return offset + cellSize * int(jdoubleToInt(((speed < 0.0 ? Math::floor(index) : Math::ceil(index)))));
    }
    

    double arrivalVelocity(int distance, double limit, double deceleration, double dt)
    {
        if (dt <= 0.0) {
            return 0.0;
        }
        double speed = (0.0 < deceleration ? Math::min(limit, Math::sqrt(2.0 * deceleration * Math::abs(distance))) : limit);
        return Math::copySign(Math::min(speed, (dt == 0 ? jdiv(dt, Math::abs(distance)) : Math::abs(distance) / dt)), distance);
    }
}

class GDTopDownMotion_Motion : JObjectBase
{
    double vx;
    double vy;
    double remainderX;
    double remainderY;
    double remainderAngle;
    double movementAngle;
    double speedSetting;
    double decelerationSetting;
    int defaultControls;
    int controls;
    int cellSize;
    int offsetX;
    int offsetY;
    bool brakingX;
    bool brakingY;
    bool pixelIsometric;
    bool navigationCollision;
    int targetX;
    int targetY;
    ArrayList@ barriers;

    // Java field initializers run after the super constructor
    void jfields_GDTopDownMotion_Motion()
    {
        
        
        
        
        
        
        this.speedSetting = double(-1);
        this.decelerationSetting = double(-1);
        this.defaultControls = -1;
        
        
        
        
        
        
        
        
        
        
        @this.barriers = ArrayList().jinit_ArrayList();
    }

    GDTopDownMotion_Motion@ jinit_GDTopDownMotion_Motion()
    {
        this.jfields_GDTopDownMotion_Motion();
        return this;
    }
}

