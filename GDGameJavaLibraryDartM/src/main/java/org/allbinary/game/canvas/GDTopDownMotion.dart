// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/java/util/HashMap.dart';
import 'package:allbinary/java/util/WeakHashMap.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';

// Top-down controls integrated in seconds, retaining subpixel motion between frames. 
class GDTopDownMotion {
    late WeakHashMap motions;
    dynamic bounds;

    // Java field initializers run after the base constructor
    void initFieldsGDTopDownMotion() {
    this.motions = WeakHashMap();
    this.bounds = HashMap();
    }

    GDTopDownMotion() {
        this.initFieldsGDTopDownMotion();
    }
    

    void reset() {
        this.motions.clear();
        this.bounds.clear();
    }
    

    void grid(GDGameLayer layer, int cellSize, int offsetX, int offsetY) {
        final Motion motion = this.motion(layer);
        motion.cellSize = cellSize;
        motion.offsetX = offsetX;
        motion.offsetY = offsetY;
    }
    

    bool usesGrid(dynamic layer) {
        return this.motions.containsKey(layer) && this.motions.get(layer).cellSize > 0;
    }
    

    double velocity(dynamic layer, bool horizontal) {
        final Motion motion = this.motion(layer);
        return (horizontal ? motion.vx : motion.vy);
    }
    

    double angle(dynamic layer) {
        return this.motion(layer).movementAngle;
    }
    

    static int stoppingCell(int position, double speed, double deceleration, int cellSize, int offset) {
        final double distance = (deceleration > 0.0 ? speed * (speed).abs() / (2.0 * deceleration) : 0.0);
        final double index = ((jint(position - offset)).toDouble() + distance) / (cellSize).toDouble();
        return jint(offset + cellSize * JMath.toInt32(((speed < 0.0 ? JMath.floor(index) : JMath.ceil(index)))));
    }
    

    static double arrivalVelocity(int distance, double limit, double deceleration, double dt) {
        if (dt <= 0.0) {
            return 0.0;
        }
        final double speed = (deceleration > 0.0 ? JMath.minDouble(limit, JMath.sqrt(2.0 * deceleration * (jint((distance).abs())).toDouble())) : limit);
        return JMath.copySign(JMath.minDouble(speed, (jint((distance).abs())).toDouble() / dt), (distance).toDouble());
    }
    

    void animateDirection(GDGameLayer layer, String prefix, int directions, double offset) {
        final Motion body = this.motion(layer);
        if (directions < 1 || !this.moving(layer)) {
            return;
        }
        final double degrees = JMath.toDegrees(JMath.atan2(body.vy, body.vx)) - offset;
        final int heading = JMath.floorMod(jint(JMath.round(degrees * (directions).toDouble() / 360.0)), directions);
        final String animation = layer.gdObject.getAnimation(jstr(prefix) + jstr(heading));
        if (layer.gdObject.setAnimation(animation)) {
            layer.resetAnimation();
        }
    }
    

    bool active(GDGameLayer layer, GDInstructionState state, String behavior) {
        if (state.enabled(layer, behavior)) {
            return true;
        }
        final Motion body = this.motion(layer);
        body.controls = 0;
        body.vx = 0.0;
        body.vy = 0.0;
        body.remainderX = 0.0;
        body.remainderY = 0.0;
        body.brakingX = false;
        body.brakingY = false;
        body.barriers.clear();
        return false;
    }
    

    void usePixelIsometry(GDGameLayer layer) {
        this.motion(layer).pixelIsometric = true;
    }
    

    bool needsBounds() {
        return this.bounds.isEmpty();
    }
    

    void registerBounds(String name, int animation, double originX, double originY, List<List<double>?> polygons) {
        final ArrayList rectangles = ArrayList();
        for (List<double> points in jiterate<List<double>>(polygons)) {
            if (points.length < 6) {
                continue;
            }
            double left = points[0];
            double right = left;
            double top = points[1];
            double bottom = top;
            for (int i = 2; i < points.length; i = jint(i + 2)) {
                left = JMath.minDouble(left, points[i]);
                right = JMath.maxDouble(right, points[i]);
                top = JMath.minDouble(top, points[i + 1]);
                bottom = JMath.maxDouble(bottom, points[i + 1]);
            }
            if (right > left && bottom > top) {
                rectangles.add(jTagJavaArray('INT', <int>[JMath.toInt32(JMath.floor(left - originX)), JMath.toInt32(JMath.floor(top - originY)), JMath.toInt32(JMath.ceil(right - originX)), JMath.toInt32(JMath.ceil(bottom - originY))]));
            }
        }
        this.bounds.put(jstr(name) + "/" + jstr(animation), rectangles.toArray(List<List<int>?>.filled(0, null)));
    }
    

    Motion motion(dynamic layer) {
        if (!this.motions.containsKey(layer)) {
            this.motions.put(layer, Motion());
        }
        return this.motions.get(layer);
    }
    

    bool movingAround(GDGameLayer layer, double center, double tolerance) {
        if (!this.moving(layer)) {
            return false;
        }
        final Motion body = this.motion(layer);
        final double delta = JMath.toDegrees(JMath.atan2(body.vy, body.vx)) - center;
        return (JMath.IEEEremainder(delta, 360.0)).abs() <= tolerance;
    }
    

    bool moving(dynamic layer) {
        final dynamic body = this.motions.get(layer);
        return body != null && (body.vx != 0.0 || body.vy != 0.0);
    }
    

    void remappedControls(GDGameLayer layer, GDInstructionState state, String behavior, String up, String left, String down, String right) {
        if (!state.enabled(layer, behavior)) {
            return;
        }
        if (!up.isEmpty && state.held(up)) {
            this.control(layer, "Up");
        }
        if (!left.isEmpty && state.held(left)) {
            this.control(layer, "Left");
        }
        if (!down.isEmpty && state.held(down)) {
            this.control(layer, "Down");
        }
        if (!right.isEmpty && state.held(right)) {
            this.control(layer, "Right");
        }
    }
    

    void control(dynamic layer, dynamic name) {
        final Motion body = this.motion(layer);
        if (("Left".toLowerCase() == name.toLowerCase())) {
            body.controls |= 1;
        }
        if (("Right".toLowerCase() == name.toLowerCase())) {
            body.controls |= 2;
        }
        if (("Up".toLowerCase() == name.toLowerCase())) {
            body.controls |= 4;
        }
        if (("Down".toLowerCase() == name.toLowerCase())) {
            body.controls |= 8;
        }
    }
    

    void useNavigationCollision(dynamic layer) {
        this.motion(layer).navigationCollision = true;
    }
    

    void separate(dynamic layer, GDGameLayer obstacle) {
        final Motion body = this.motion(layer);
        if (!body.barriers.contains(obstacle)) {
            body.barriers.add(obstacle);
        }
        this.pushOut(layer, obstacle, body);
    }
    

    void pushOut(dynamic layer, GDGameLayer obstacle, Motion body) {
        final List<int> surfaces = obstacle.tileSurfaces;
        if (!identical(surfaces, GDGameLayer.NO_TILE_SURFACES)) {
            for (int i = 0; i < surfaces.length; i = jint(i + 4)) {
                this.separateRectangle(layer, body, jint(obstacle.getXP() + (surfaces[i] as int)), jint(obstacle.getYP() + (surfaces[i + 1] as int)), jint(obstacle.getXP() + (surfaces[i + 2] as int)), jint(obstacle.getYP() + (surfaces[i + 3] as int)));
            }
            return;
        }
        final String key = jfieldstr(() => obstacle.gdObject.name) + "/" + jstr(obstacle.gdObject.animation);
        if (this.bounds.containsKey(key)) {
            for (List<int> rectangle in jiterate<List<int>>(this.bounds.get(key))) {
                this.separateRectangle(layer, body, jint(obstacle.getXP() + (rectangle[0] as int)), jint(obstacle.getYP() + (rectangle[1] as int)), jint(obstacle.getXP() + (rectangle[2] as int)), jint(obstacle.getYP() + (rectangle[3] as int)));
            }
        } else {
            this.separateRectangle(layer, body, obstacle.getXP(), obstacle.getYP(), jint(obstacle.getXP() + (obstacle.gdObject.width as int)), jint(obstacle.getYP() + (obstacle.gdObject.height as int)));
        }
    }
    

    void separateRectangle(dynamic layer, Motion body, int minX, int minY, int maxX, int maxY) {
        final int x = layer.getXP();
        final int y = layer.getYP();
        final String key = jfieldstr(() => layer.gdObject.name) + "/" + jstr(layer.gdObject.animation);
        final dynamic shapes = this.bounds.get(key);
        if (shapes != null) {
            for (List<int> shape in jiterate<List<int>>(shapes)) {
                this.resolveOverlap(layer, body, jint(layer.getXP() + (shape[2] as int) - minX), jint(maxX - (layer.getXP() as int) - (shape[0] as int)), jint(layer.getYP() + (shape[3] as int) - minY), jint(maxY - (layer.getYP() as int) - (shape[1] as int)));
            }
        } else {
            this.resolveOverlap(layer, body, jint(x + (layer.gdObject.width as int) - minX), jint(maxX - x), jint(y + (layer.gdObject.height as int) - minY), jint(maxY - y));
        }
    }
    

    void resolveOverlap(dynamic layer, Motion body, int left, int right, int top, int bottom) {
        final int x = layer.getXP();
        final int y = layer.getYP();
        if (left <= 0 || right <= 0 || top <= 0 || bottom <= 0) {
            return;
        }
        if ((left < right ? left : right) < (top < bottom ? top : bottom)) {
            layer.setPosition(jint(x + ((left < right ? jint(-left) : right))), y, layer.getZP());
            body.vx = 0.0;
            body.remainderX = 0.0;
        } else {
            layer.setPosition(x, jint(y + ((top < bottom ? jint(-top) : bottom))), layer.getZP());
            body.vy = 0.0;
            body.remainderY = 0.0;
        }
        layer.updateGDObject(0);
    }
    

    void ignoreDefaultControls(dynamic layer, bool ignore) {
        this.motion(layer).defaultControls = (ignore ? 0 : 1);
    }
    

    double setting(dynamic layer, bool speed, double initial) {
        final Motion motion = this.motion(layer);
        final double setting = (speed ? motion.speedSetting : motion.decelerationSetting);
        return (setting < 0.0 ? initial : setting);
    }
    

    void configure(dynamic layer, bool speed, double value) {
        if (speed) {
            this.motion(layer).speedSetting = JMath.maxDouble(0.0, value);
        } else {
            this.motion(layer).decelerationSetting = JMath.maxDouble(0.0, value);
        }
    }
    

    void step(GDGameLayer layer, GDInstructionState state, int elapsed, bool initialControls, bool diagonals, double defaultSpeed, double acceleration, double defaultDeceleration, bool rotate, double turnRate, double offset, double movementOffset) {
        final Motion body = this.motion(layer);
        final double speed = (body.speedSetting < 0.0 ? defaultSpeed : body.speedSetting);
        final bool defaults = (body.defaultControls < 0 ? initialControls : body.defaultControls == 1);
        final double deceleration = (body.decelerationSetting < 0.0 ? defaultDeceleration : body.decelerationSetting);
        final double dt = ((0 > elapsed ? 0 : elapsed)).toDouble() * 0.001;
        final int keys = body.controls;
        body.controls = 0;
        final int x = (((keys & 2) != 0 || defaults && state.held("Right") ? 1 : 0)) - (((keys & 1) != 0 || defaults && state.held("Left") ? 1 : 0));
        final int y = (!diagonals && x != 0 ? 0 : (((keys & 8) != 0 || defaults && state.held("Down") ? 1 : 0)) - (((keys & 4) != 0 || defaults && state.held("Up") ? 1 : 0)));
        final bool grid = body.cellSize > 0 && movementOffset == 0.0;
        final bool brakeX = grid && x == 0 && (body.vx).abs() > 0.00001;
        final bool brakeY = grid && y == 0 && (body.vy).abs() > 0.00001;
        if (brakeX && !body.brakingX) {
            body.targetX = GDTopDownMotion.stoppingCell(layer.getXP(), body.vx, deceleration, body.cellSize, body.offsetX);
        }
        if (brakeY && !body.brakingY) {
            body.targetY = GDTopDownMotion.stoppingCell(layer.getYP(), body.vy, deceleration, body.cellSize, body.offsetY);
        }
        body.brakingX = brakeX;
        body.brakingY = brakeY;
        final bool active = x != 0 || y != 0;
        final double heading = JMath.atan2((y).toDouble(), (x).toDouble()) + JMath.toRadians(movementOffset);
        final double goalX = (active ? speed * JMath.cos(heading) : 0.0);
        final double goalY = (active ? speed * JMath.sin(heading) : 0.0);
        final double difference = JMath.hypot(goalX - body.vx, goalY - body.vy);
        final double limit = dt * ((active ? acceleration : deceleration));
        if (difference <= limit) {
            body.vx = goalX;
            body.vy = goalY;
        } else {
            body.vx += (goalX - body.vx) * limit / difference;
            body.vy += (goalY - body.vy) * limit / difference;
        }
        if (brakeX) {
            body.vx = GDTopDownMotion.arrivalVelocity(jint(body.targetX - (layer.getXP() as int)), speed, deceleration, dt);
            if (!diagonals) {
                body.vy = 0.0;
            }
        }
        if (brakeY) {
            body.vy = GDTopDownMotion.arrivalVelocity(jint(body.targetY - (layer.getYP() as int)), speed, deceleration, dt);
            if (!diagonals) {
                body.vx = 0.0;
            }
        }
        if (!this.moving(layer)) {
            body.barriers.clear();
            return;
        }
        body.movementAngle = JMath.toDegrees(JMath.atan2(body.vy, body.vx));
        if (body.pixelIsometric) {
            final double projected = JMath.sqrt(0.5) * dt;
            body.remainderX += (body.vx - body.vy) * projected;
            body.remainderY += (body.vx + body.vy) * projected * 0.5;
        } else {
            body.remainderX += body.vx * dt;
            body.remainderY += body.vy * dt;
        }
        final int dx = JMath.toInt32(body.remainderX);
        final int dy = JMath.toInt32(body.remainderY);
        body.remainderX -= (dx).toDouble();
        body.remainderY -= (dy).toDouble();
        if (rotate) {
            final double diff = JMath.IEEEremainder(JMath.toDegrees(JMath.atan2(body.vy, body.vx)) + offset - (layer.gdObject.Angle_Method()).toDouble(), 360.0);
            body.remainderAngle += JMath.maxDouble(-turnRate * dt, JMath.minDouble(diff, turnRate * dt));
            final int change = JMath.toInt32(body.remainderAngle);
            body.remainderAngle -= (change).toDouble();
            if (change != 0) {
                layer.gdObject.setAngle(jshort((layer.gdObject.Angle_Method() + change)), layer);
            }
        }
        if (brakeX && jint(layer.getXP() + dx) == body.targetX) {
            body.vx = 0.0;
            body.remainderX = 0.0;
        }
        if (brakeY && jint(layer.getYP() + dy) == body.targetY) {
            body.vy = 0.0;
            body.remainderY = 0.0;
        }
        int nextX = jint(layer.getXP() + dx);
        int nextY = jint(layer.getYP() + dy);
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
        for (GDGameLayer barrier in jiterate<GDGameLayer>(body.barriers)) {
            if (!barrier.isDestroyed()) {
                this.pushOut(layer, barrier, body);
            }
        }
        body.barriers.clear();
    }
}

class Motion {
    double vx = 0.0;
    double vy = 0.0;
    double remainderX = 0.0;
    double remainderY = 0.0;
    double remainderAngle = 0.0;
    double movementAngle = 0.0;
    double speedSetting = 0.0;
    double decelerationSetting = 0.0;
    int defaultControls = 0;
    int controls = 0;
    int cellSize = 0;
    int offsetX = 0;
    int offsetY = 0;
    bool brakingX = false;
    bool brakingY = false;
    bool pixelIsometric = false;
    bool navigationCollision = false;
    int targetX = 0;
    int targetY = 0;
    late ArrayList barriers;

    // Java field initializers run after the base constructor
    void initFieldsMotion() {
        this.vx = 0.0;
        this.vy = 0.0;
        this.remainderX = 0.0;
        this.remainderY = 0.0;
        this.remainderAngle = 0.0;
        this.movementAngle = 0.0;
        this.speedSetting = (-1).toDouble();
        this.decelerationSetting = (-1).toDouble();
        this.defaultControls = -1;
        this.controls = 0;
        this.cellSize = 0;
        this.offsetX = 0;
        this.offsetY = 0;
        this.brakingX = false;
        this.brakingY = false;
        this.pixelIsometric = false;
        this.navigationCollision = false;
        this.targetX = 0;
        this.targetY = 0;
        this.barriers = ArrayList();
    }

    Motion() {
        this.initFieldsMotion();
    }
}

