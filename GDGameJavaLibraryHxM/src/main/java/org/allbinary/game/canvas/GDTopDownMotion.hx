// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.HashMap;
import jre.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;
using StringTools;
using jre.lang.JavaStringMethods;

// Top-down controls integrated in seconds, retaining subpixel motion between frames. 
@:allow(org.allbinary.game.canvas) class GDTopDownMotion {
    private final motions : WeakHashMap<GDGameLayer, GDTopDownMotion_Motion> = new WeakHashMap();
    private final bounds : HashMap<String, haxe.ds.Vector<haxe.ds.Vector<Int>>> = new HashMap();
    public function reset() : Void {
        this.motions.clear();
        this.bounds.clear();
    }

    public function grid(layer : GDGameLayer, cellSize : Int, offsetX : Int, offsetY : Int) : Void {
        final motion : GDTopDownMotion_Motion = this.motion(layer);
        motion.cellSize = cellSize;
        motion.offsetX = offsetX;
        motion.offsetY = offsetY;
    }

    public function usesGrid(layer : GDGameLayer) : Bool {
        return this.motions.containsKey(layer) && this.motions.get(layer).cellSize > 0;
    }

    public function velocity(layer : GDGameLayer, horizontal : Bool) : Float {
        final motion : GDTopDownMotion_Motion = this.motion(layer);
        return (horizontal ? motion.vx : motion.vy);
    }

    public function angle(layer : GDGameLayer) : Float {
        return jre.lang.JavaNumber.toFloat(this.motion(layer).movementAngle);
    }

    private static function stoppingCell(position : Int, speed : Float, deceleration : Float, cellSize : Int, offset : Int) : Int {
        final distance : Float = (deceleration > 0.0 ? speed * jre.lang.JavaMath.dabs(speed) / (2.0 * deceleration) : 0);
        final index : Float = (position - offset + distance) / cellSize;
        return offset + cellSize * jre.lang.JavaMath.d2i(((speed < 0.0 ? Math.ffloor(index) : Math.fceil(index))));
    }

    private static function arrivalVelocity(distance : Int, limit : Float, deceleration : Float, dt : Float) : Float {
        if (dt <= 0.0) {
            return 0.0;
        }
        final speed : Float = (deceleration > 0.0 ? jre.lang.JavaMath.dmin(limit, Math.sqrt(cast (2.0 * deceleration* jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.iabs(distance))))) : limit);
        return jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.copySign(jre.lang.JavaMath.dmin(speed, jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.iabs(distance)) /dt), distance)
            );
    }

    // throws Exception
    public function animateDirection(layer : GDGameLayer, prefix : String, directions : Int, offset : Float) : Void {
        final body : GDTopDownMotion_Motion = this.motion(layer);
        if (directions < 1 || !this.moving(layer)) {
            return;
        }
        final degrees : Float = ((Math.atan2(body.vy, body.vx)) * 180 / Math.PI) - offset;
        final heading : Int = jre.lang.JavaMath.floorMod((jre.lang.JavaMath.roundD(degrees * directions / 360.0)).low, directions)
            ;
        final animation : String = layer.gdObject.getAnimation(prefix + heading);
        if (layer.gdObject.setAnimation(animation)) {
            layer.resetAnimation();
        }
    }

    public function active(layer : GDGameLayer, state : GDInstructionState, behavior : String) : Bool {
        if (state.enabled(layer, behavior)) {
            return true;
        }
        final body : GDTopDownMotion_Motion = this.motion(layer);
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

    public function usePixelIsometry(layer : GDGameLayer) : Void {
        this.motion(layer).pixelIsometric = true;
    }

    public function needsBounds() : Bool {
        return this.bounds.isEmpty();
    }

    public function registerBounds(name : String, animation : Int, originX : Float, originY : Float, polygons : haxe.ds.Vector<haxe.ds.Vector<Float>>) : Void {
        final rectangles : ArrayList<haxe.ds.Vector<Int>> = new ArrayList();
        for (jforeachN69139 in jre.lang.JavaIterable.of(polygons)) {
            var points : haxe.ds.Vector<Float> = jforeachN69139;
            if (points.length < 6) {
                continue;
            }
            var left : Float = points[0];
            var right : Float = left;
            var top : Float = points[1];
            var bottom : Float = top;
            {
                var i : Int = 2;
                while (i < points.length) {
                left = jre.lang.JavaMath.dmin(left, points[i]);
                right = jre.lang.JavaMath.dmax(right, points[i]);
                top = jre.lang.JavaMath.dmin(top, points[i + 1]);
                bottom = jre.lang.JavaMath.dmax(bottom, points[i + 1]);
                    i += 2;
                }
            }
            if (right > left && bottom > top) {
                rectangles.add(haxe.ds.Vector.fromArrayCopy(([jre.lang.JavaMath.d2i(Math.ffloor(left - originX)), jre.lang.JavaMath.d2i(Math.ffloor(top - originY)), jre.lang.JavaMath.d2i(Math.fceil(right - originX)), jre.lang.JavaMath.d2i(Math.fceil(bottom - originY))] : Array<Int>)));
            }
        }
        this.bounds.put(name + "/" + animation, rectangles.toArray(new haxe.ds.Vector<haxe.ds.Vector<Int>>(0)));
    }

    private function motion(layer : GDGameLayer) : GDTopDownMotion_Motion {
        if (!this.motions.containsKey(layer)) {
            this.motions.put(layer, new GDTopDownMotion_Motion());
        }
        return this.motions.get(layer);
    }

    public function movingAround(layer : GDGameLayer, center : Float, tolerance : Float) : Bool {
        if (!this.moving(layer)) {
            return false;
        }
        final body : GDTopDownMotion_Motion = this.motion(layer);
        final delta : Float = ((Math.atan2(body.vy, body.vx)) * 180 / Math.PI) - center;
        return jre.lang.JavaMath.abs(jre.lang.JavaMath.IEEEremainder(delta, 360.0)
            ) <= tolerance;
    }

    public function moving(layer : GDGameLayer) : Bool {
        final body : GDTopDownMotion_Motion = this.motions.get(layer);
        return body != null && (body.vx != 0 || body.vy != 0);
    }

    public function remappedControls(layer : GDGameLayer, state : GDInstructionState, behavior : String, up : String, left : String, down : String, right : String) : Void {
        if (!state.enabled(layer, behavior)) {
            return;
        }
        if (!(up.length == 0) && state.held(up)) {
            this.control(layer, "Up");
        }
        if (!(left.length == 0) && state.held(left)) {
            this.control(layer, "Left");
        }
        if (!(down.length == 0) && state.held(down)) {
            this.control(layer, "Down");
        }
        if (!(right.length == 0) && state.held(right)) {
            this.control(layer, "Right");
        }
    }

    public function control(layer : GDGameLayer, name : String) : Void {
        final body : GDTopDownMotion_Motion = this.motion(layer);
        if (("Left".toLowerCase() == name.toLowerCase())) {
            jre.lang.JavaField.op(body.controls |= 1);
        }
        if (("Right".toLowerCase() == name.toLowerCase())) {
            jre.lang.JavaField.op(body.controls |= 2);
        }
        if (("Up".toLowerCase() == name.toLowerCase())) {
            jre.lang.JavaField.op(body.controls |= 4);
        }
        if (("Down".toLowerCase() == name.toLowerCase())) {
            jre.lang.JavaField.op(body.controls |= 8);
        }
    }

    public function useNavigationCollision(layer : GDGameLayer) : Void {
        this.motion(layer).navigationCollision = true;
    }

    public function separate(layer : GDGameLayer, obstacle : GDGameLayer) : Void {
        final body : GDTopDownMotion_Motion = this.motion(layer);
        if (!body.barriers.contains(obstacle)) {
            body.barriers.add(obstacle);
        }
        this.pushOut(layer, obstacle, body);
    }

    private function pushOut(layer : GDGameLayer, obstacle : GDGameLayer, body : GDTopDownMotion_Motion) : Void {
        final surfaces : haxe.ds.Vector<Int> = obstacle.tileSurfaces;
        if (surfaces != GDGameLayer.NO_TILE_SURFACES) {
            {
                var i : Int = 0;
                while (i < surfaces.length) {
                this.separateRectangle(layer, body, obstacle.getXP() + surfaces[i], obstacle.getYP() + surfaces[i + 1], obstacle.getXP() + surfaces[i + 2], obstacle.getYP() + surfaces[i + 3]);
                    i += 4;
                }
            }
            return;
        }
        final key : String = jre.lang.JavaField.text(obstacle.gdObject.name) + "/" + jre.lang.JavaField.text(obstacle.gdObject.animation);
        if (this.bounds.containsKey(key)) {
            for (jforeachN73056 in jre.lang.JavaIterable.of(this.bounds.get(key))) {
                var rectangle : haxe.ds.Vector<Int> = jforeachN73056;
                this.separateRectangle(layer, body, obstacle.getXP() + rectangle[0], obstacle.getYP() + rectangle[1], obstacle.getXP() + rectangle[2], obstacle.getYP() + rectangle[3]);
            }
        } else {
            this.separateRectangle(layer, body, obstacle.getXP(), obstacle.getYP(), obstacle.getXP() + obstacle.gdObject.width, obstacle.getYP() + obstacle.gdObject.height);
        }
    }

    private function separateRectangle(layer : GDGameLayer, body : GDTopDownMotion_Motion, minX : Int, minY : Int, maxX : Int, maxY : Int) : Void {
        final x : Int = layer.getXP();
        final y : Int = layer.getYP();
        final key : String = jre.lang.JavaField.text(layer.gdObject.name) + "/" + jre.lang.JavaField.text(layer.gdObject.animation);
        final shapes : haxe.ds.Vector<haxe.ds.Vector<Int>> = this.bounds.get(key);
        if (shapes != null) {
            for (jforeachN73878 in jre.lang.JavaIterable.of(shapes)) {
                var shape : haxe.ds.Vector<Int> = jforeachN73878;
                this.resolveOverlap(layer, body, layer.getXP() + shape[2] - minX, maxX - layer.getXP() - shape[0], layer.getYP() + shape[3] - minY, maxY - layer.getYP() - shape[1]);
            }
        } else {
            this.resolveOverlap(layer, body, x + layer.gdObject.width - minX, maxX - x, y + layer.gdObject.height - minY, maxY - y);
        }
    }

    private function resolveOverlap(layer : GDGameLayer, body : GDTopDownMotion_Motion, left : Int, right : Int, top : Int, bottom : Int) : Void {
        final x : Int = layer.getXP();
        final y : Int = layer.getYP();
        if (left <= 0 || right <= 0 || top <= 0 || bottom <= 0) {
            return;
        }
        if (jre.lang.JavaMath.imin(left, right) < jre.lang.JavaMath.imin(top, bottom)) {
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

    public function ignoreDefaultControls(layer : GDGameLayer, ignore : Bool) : Void {
        this.motion(layer).defaultControls = (ignore ? 0 : 1);
    }

    public function setting(layer : GDGameLayer, speed : Bool, initial : Float) : Float {
        final motion : GDTopDownMotion_Motion = this.motion(layer);
        final setting : Float = (speed ? motion.speedSetting : motion.decelerationSetting);
        return (setting < 0.0 ? initial : setting);
    }

    public function configure(layer : GDGameLayer, speed : Bool, value : Float) : Void {
        if (speed) {
            this.motion(layer).speedSetting = jre.lang.JavaMath.dmax(0, value);
        } else {
            this.motion(layer).decelerationSetting = jre.lang.JavaMath.dmax(0, value);
        }
    }

    // throws Exception
    public function step(layer : GDGameLayer, state : GDInstructionState, elapsed : haxe.Int64, initialControls : Bool, diagonals : Bool, defaultSpeed : Float, acceleration : Float, defaultDeceleration : Float, rotate : Bool, turnRate : Float, offset : Float, movementOffset : Float) : Void {
        final body : GDTopDownMotion_Motion = this.motion(layer);
        final speed : Float = (body.speedSetting < 0 ? defaultSpeed : body.speedSetting);
        final defaults : Bool = (body.defaultControls < 0 ? initialControls : body.defaultControls == 1);
        final deceleration : Float = (body.decelerationSetting < 0 ? defaultDeceleration : body.decelerationSetting);
        final dt : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.max(0, elapsed)) *0.001;
        final keys : Int = body.controls;
        body.controls = 0;
        final x : Int = (((keys & 2) != 0 || defaults && state.held("Right") ? 1 : 0)) - (((keys & 1) != 0 || defaults && state.held("Left") ? 1 : 0));
        final y : Int = (!diagonals && x != 0 ? 0 : (((keys & 8) != 0 || defaults && state.held("Down") ? 1 : 0)) - (((keys & 4) != 0 || defaults && state.held("Up") ? 1 : 0)));
        final grid : Bool = body.cellSize > 0 && movementOffset == 0.0;
        final brakeX : Bool = grid && x == 0 && jre.lang.JavaMath.abs(body.vx) > 0.00001;
        final brakeY : Bool = grid && y == 0 && jre.lang.JavaMath.abs(body.vy) > 0.00001;
        if (brakeX && !body.brakingX) {
            body.targetX = GDTopDownMotion.stoppingCell(layer.getXP(), body.vx, deceleration, body.cellSize, body.offsetX);
        }
        if (brakeY && !body.brakingY) {
            body.targetY = GDTopDownMotion.stoppingCell(layer.getYP(), body.vy, deceleration, body.cellSize, body.offsetY);
        }
        body.brakingX = brakeX;
        body.brakingY = brakeY;
        final active : Bool = x != 0 || y != 0;
        final heading : Float = Math.atan2(y, x) + ((movementOffset) * Math.PI / 180);
        final goalX : Float = (active ? speed * Math.cos(heading) : 0);
        final goalY : Float = (active ? speed * Math.sin(heading) : 0);
        final difference : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.hypot(goalX- jre.lang.JavaNumber.toFloat(body.vx), goalY- jre.lang.JavaNumber.toFloat(body.vy))
            );
        final limit : Float = dt * ((active ? acceleration : deceleration));
        if (difference <= limit) {
            body.vx = goalX;
            body.vy = goalY;
        } else {
            jre.lang.JavaField.op(body.vx += (goalX- jre.lang.JavaNumber.toFloat(body.vx)) * limit / difference);
            jre.lang.JavaField.op(body.vy += (goalY- jre.lang.JavaNumber.toFloat(body.vy)) * limit / difference);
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
        body.movementAngle = ((Math.atan2(body.vy, body.vx)) * 180 / Math.PI);
        if (body.pixelIsometric) {
            final projected : Float = Math.sqrt(0.5) * dt;
            jre.lang.JavaField.op(body.remainderX += (body.vx - body.vy) * projected);
            jre.lang.JavaField.op(body.remainderY += (body.vx + body.vy) * projected * 0.5);
        } else {
            jre.lang.JavaField.op(body.remainderX += jre.lang.JavaNumber.toFloat(body.vx) *dt);
            jre.lang.JavaField.op(body.remainderY += jre.lang.JavaNumber.toFloat(body.vy) *dt);
        }
        final dx : Int = jre.lang.JavaNumber.toInt(body.remainderX);
        final dy : Int = jre.lang.JavaNumber.toInt(body.remainderY);
        jre.lang.JavaField.op(body.remainderX -= dx);
        jre.lang.JavaField.op(body.remainderY -= dy);
        if (rotate) {
            final diff : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.IEEEremainder(cast (((Math.atan2(body.vy, body.vx)) * 180 / Math.PI) + offset- jre.lang.JavaNumber.toFloat(layer.gdObject.Angle())), 360)
            );
            jre.lang.JavaField.op(body.remainderAngle += jre.lang.JavaMath.dmax(-turnRate * dt, jre.lang.JavaMath.dmin(diff, turnRate * dt)));
            final change : Int = jre.lang.JavaNumber.toInt(body.remainderAngle);
            jre.lang.JavaField.op(body.remainderAngle -= change);
            if (change != 0) {
                layer.gdObject.setAngle((((jre.lang.JavaNumber.toInt((layer.gdObject.Angle() + change))) << 16) >> 16), layer);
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
        var nextX : Int = layer.getXP() + dx;
        var nextY : Int = layer.getYP() + dy;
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
        for (jforeachN80552 in jre.lang.JavaIterable.of(body.barriers)) {
            var barrier : GDGameLayer = jforeachN80552;
            if (!barrier.isDestroyed()) {
                this.pushOut(layer, barrier, body);
            }
        }
        body.barriers.clear();
    }

    public function new() {
    }
}

