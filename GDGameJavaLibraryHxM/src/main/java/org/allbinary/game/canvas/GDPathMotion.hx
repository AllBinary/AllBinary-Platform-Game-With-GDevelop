// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import jre.util.ArrayList;
import jre.util.Collections;
import jre.util.PriorityQueue;
import jre.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.util.BasicArrayList;
using StringTools;
using jre.lang.JavaStringMethods;

// Cell paths with rectangular obstacle costs, in layer coordinates. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.game.canvas) class GDPathMotion {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_GRID = new GDPathMotion_GridNavigation();
            jvalue_factory = new GDPathMotion_GridNavigationFactory();
            jvalue_EMPTY = new GDPathMotion();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_GRID : GDPathMotion_Navigation;
    private static function get_GRID() : GDPathMotion_Navigation { ensureJavaStaticFields(); return jvalue_GRID; }
    private static var GRID(get, never) : GDPathMotion_Navigation
    #else
    private static final GRID : GDPathMotion_Navigation = new GDPathMotion_GridNavigation()
    #end
    ;
    #if cpp
    private static var jvalue_factory : GDPathMotion_NavigationFactory;
    private static function get_factory() : GDPathMotion_NavigationFactory { ensureJavaStaticFields(); return jvalue_factory; }
    private static function set_factory(v : GDPathMotion_NavigationFactory) : GDPathMotion_NavigationFactory { ensureJavaStaticFields(); return jvalue_factory = v; }
    private static var factory(get, set) : GDPathMotion_NavigationFactory
    #else
    private static var factory : GDPathMotion_NavigationFactory = new GDPathMotion_GridNavigationFactory()
    #end
    ;
    private var provider : GDPathMotion_Navigation = GDPathMotion.GRID;
    public static function registerNavigation(factory : GDPathMotion_NavigationFactory) : Void {
        GDPathMotion.factory = factory;
    }

    public function movingAround(layer : GDGameLayer, angle : Float, tolerance : Float) : Bool {
        final route : GDPathMotion_Route = this.routes.get(layer);
        return route != null && route.speed > 0 && jre.lang.JavaNumber.promoted(jre.lang.JavaMath.abs(jre.lang.JavaMath.IEEEremainder(jre.lang.JavaNumber.toFloat(route.heading) -angle, 360)
            ) <= tolerance);
    }

    public function speed(layer : GDGameLayer) : Float {
        final route : GDPathMotion_Route = this.routes.get(layer);
        return (route == null ? 0.0 : route.speed);
    }

    public function found(layer : GDGameLayer) : Bool {
        final route : GDPathMotion_Route = this.routes.get(layer);
        return route != null && !route.pending && !route.failedRefresh && !route.points.isEmpty();
    }

    public function paint(layer : GDGameLayer, graphics : Graphics, x : Int, y : Int) : Void {
        final route : GDPathMotion_Route = this.routes.get(layer);
        if (route == null || route.pending) {
            return;
        }
        final previous : Int = graphics.getColor();
        graphics.setColor(0x4a4a4a);
        var startX : Int = jre.lang.JavaNumber.toInt(x + jre.lang.JavaNumber.divide(layer.gdObject.width, 2));
        var startY : Int = jre.lang.JavaNumber.toInt(y + jre.lang.JavaNumber.divide(layer.gdObject.height, 2));
        for (index in route.next...Std.int(route.points.size())) {
            final node : haxe.ds.Vector<Int> = route.points.get(index);
            final nextX : Int = jre.lang.JavaNumber.toInt(x + node[0] - layer.gdObject.X() + jre.lang.JavaNumber.divide(layer.gdObject.width, 2));
            final nextY : Int = jre.lang.JavaNumber.toInt(y + node[1] - layer.gdObject.Y() + jre.lang.JavaNumber.divide(layer.gdObject.height, 2));
            graphics.drawLine(startX, startY, nextX, nextY);
            graphics.drawLine(startX, startY + 1, nextX, nextY + 1);
            startX = nextX;
            startY = nextY;
        }
        graphics.setColor(previous);
    }

    #if cpp
    private static var jvalue_EMPTY : GDPathMotion;
    private static function get_EMPTY() : GDPathMotion { ensureJavaStaticFields(); return jvalue_EMPTY; }
    public static var EMPTY(get, never) : GDPathMotion
    #else
    public static final EMPTY : GDPathMotion = new GDPathMotion()
    #end
    ;
    private final obstaclesField : ArrayList<GDPathMotion_Obstacle> = new ArrayList();
    private final speedLimits : WeakHashMap<GDGameLayer, Null<Float>> = new WeakHashMap();
    public function limit(layer : GDGameLayer) : Float {
        return jre.lang.JavaNumber.toFloat(this.speedLimits.getOrDefault(layer, 0.0));
    }

    public function setSpeedLimit(layer : GDGameLayer, limit : Float) : Void {
        this.speedLimits.put(layer, jre.lang.JavaMath.dmax(0, limit));
    }

    private final grids : WeakHashMap<GDGameLayer, haxe.ds.Vector<Int>> = new WeakHashMap();
    private final routes : WeakHashMap<GDGameLayer, GDPathMotion_Route> = new WeakHashMap();
    private var navigationCells : String = "";
    private var originX : Int = 0;
    private var originY : Int = 0;
    private var columns : Int = 0;
    private var rows : Int = 0;
    private var cellWidth : Int = 0;
    private var cellHeight : Int = 0;
    private var navigationObstacles : String = "";
    public function containsObstacle(obstacle : GDGameLayer) : Bool {
        return !(this.navigationCells.length == 0) && StringTools.contains(this.navigationObstacles, "|" + jre.lang.JavaField.text(obstacle.gdObject.name) + "|");
    }

    // throws Exception
    public function traversable(x : Int, y : Int) : Bool {
        return this.cost(x, y, 0, 0) > 0.0;
    }

    public function setNavigation(cells : String, x : Int, y : Int, width : Int, height : Int, cellWidth : Int, cellHeight : Int, obstacles : String) : Void {
        if (this.columns == width && this.rows == height && this.originX == x && this.originY == y && this.cellWidth == cellWidth && this.cellHeight == cellHeight && (this.navigationCells == cells) && (this.navigationObstacles == obstacles)) {
            return;
        }
        if (cells.length != width * height || cellWidth < 1 || cellHeight < 1) {
            throw new IllegalArgumentException("Invalid scene navigation dimensions");
        }
        this.provider = GDPathMotion.factory.bake(cells, width, height);
        this.navigationCells = cells;
        this.navigationObstacles = obstacles;
        this.originX = x;
        this.originY = y;
        this.columns = width;
        this.rows = height;
        this.cellWidth = cellWidth;
        this.cellHeight = cellHeight;
    }

    public function distanceSquared(layer : GDGameLayer) : Int {
        final route : GDPathMotion_Route = this.routes.get(layer);
        if (route == null) {
            return 0;
        }
        final dx : Float = layer.gdObject.X() - route.targetX;
        final dy : Float = layer.gdObject.Y() - route.targetY;
        return jre.lang.JavaMath.d2i((dx * dx + dy * dy));
    }

    public function moving(layer : GDGameLayer) : Bool {
        return this.found(layer) && this.speed(layer) > 0.0;
    }

    public function reached(layer : GDGameLayer) : Bool {
        return !this.routes.containsKey(layer);
    }

    // throws Exception
    public function stepNavigation(layer : GDGameLayer, state : GDInstructionState, behavior : String, elapsed : haxe.Int64, speed : Float, acceleration : Float, rotate : Bool, rotation : Float, offset : Float, prefix : String, directions : Int, directionOffset : Float) : Void {
        if (!state.enabled(layer, behavior)) {
            this.routes.remove(layer);
            return;
        }
        final width : Int = jre.lang.JavaMath.imax(1, this.cellWidth);
        final height : Int = jre.lang.JavaMath.imax(1, this.cellHeight);
        this.step(layer, elapsed, width, height, true, speed, acceleration, rotate, rotation, offset, 0, this.originX, this.originY);
        if (!this.moving(layer) || directions <= 0 || (prefix.length == 0)) {
            return;
        }
        final route : GDPathMotion_Route = this.routes.get(layer);
        final angle : Float = jre.lang.JavaNumber.toFloat(route.heading) -directionOffset;
        final direction : Int = jre.lang.JavaMath.floorMod((jre.lang.JavaMath.roundD(angle * directions / 360.0)).low, directions)
            ;
        final animation : String = layer.gdObject.getAnimation(prefix + direction);
        if (layer.gdObject.setAnimation(animation)) {
            layer.resetAnimation();
        }
    }

    public function clear() : Void {
        this.provider = GDPathMotion.GRID;
        this.navigationCells = "";
        this.obstaclesField.clear();
        this.speedLimits.clear();
        this.grids.clear();
        this.routes.clear();
    }

    public function beginFrame() : Void {
        this.obstaclesField.clear();
    }

    public function obstacles(objects : BasicArrayList, blocked : Bool, cost : Float) : Void {
        this.obstaclesField.add(new GDPathMotion_Obstacle(objects, (blocked ? -1 : jre.lang.JavaMath.dmax(1, cost))));
    }

    // throws Exception
    public function destination(layer : GDGameLayer, x : Int, y : Int) : Void {
        final previous : GDPathMotion_Route = this.routes.get(layer);
        if (previous != null && jre.lang.JavaNumber.promoted(previous.targetX == x) && jre.lang.JavaNumber.promoted(previous.targetY == y)) {
            previous.failedRefresh = false;
            return;
        }
        final route : GDPathMotion_Route = new GDPathMotion_Route(layer.gdObject, x, y);
        if (previous != null && jre.lang.JavaNumber.promoted(jre.lang.JavaMath.roundF(previous.x) == layer.gdObject.X()) && jre.lang.JavaNumber.promoted(jre.lang.JavaMath.roundF(previous.y) == layer.gdObject.Y())) {
            route.x = previous.x;
            route.y = previous.y;
            route.speed = previous.speed;
            route.angle = previous.angle;
            route.heading = previous.heading;
        }
        this.routes.put(layer, route);
        final grid : haxe.ds.Vector<Int> = this.grids.get(layer);
        if (grid != null) {
            this.plan(route, layer, grid[0], grid[1], grid[2] != 0, grid[3], grid[4], grid[5]);
            if (route.points.isEmpty() && previous != null && previous.next < previous.points.size() && jre.lang.JavaNumber.promoted(jre.lang.JavaMath.roundF(previous.x) == layer.gdObject.X()) && jre.lang.JavaNumber.promoted(jre.lang.JavaMath.roundF(previous.y) == layer.gdObject.Y())) {
                previous.failedRefresh = true;
                this.routes.put(layer, previous);
            }
        }
    }

    // throws Exception
    private function cellCost(costs : haxe.ds.Vector<Float>, index : Int, x : Int, y : Int, borderX : Int, borderY : Int) : Float {
        if (costs[index] == 0.0) {
            costs[index] = this.cost(x, y, borderX, borderY);
        }
        return costs[index];
    }

    // throws Exception
    private function cost(x : Int, y : Int, borderX : Int, borderY : Int) : Float {
        if (!(this.navigationCells.length == 0)) {
            final col : Int = jre.lang.JavaMath.floorDiv(x - this.originX, this.cellWidth)
            ;
            final row : Int = jre.lang.JavaMath.floorDiv(y - this.originY, this.cellHeight)
            ;
            if (col < 0 || row < 0 || col >= this.columns || row >= this.rows) {
                return -1;
            }
            return (this.navigationCells.charCodeAt(row * this.columns + col) == "1".code ? -1 : 1);
        }
        var rate : Float = 1.0;
        for (jforeachN75474 in jre.lang.JavaIterable.of(this.obstaclesField)) {
            var set : GDPathMotion_Obstacle = jforeachN75474;
            for (i in 0...Std.int(set.objects.size())) {
                final obstacle : GDGameLayer = (cast set.objects.get(i) : GDGameLayer);
                if (obstacle.isDestroyed()) {
                    continue;
                }
                final obj : GDObject = obstacle.gdObject;
                if (x >= obj.X() - borderX && x < obj.X() + obj.width + borderX && y >= obj.Y() - borderY && y < obj.Y() + obj.height + borderY) {
                    if (set.cost < 0) {
                        return -1;
                    }
                    rate = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.max(rate, set.cost));
                }
            }
        }
        return rate;
    }

    // throws Exception
    private function plan(route : GDPathMotion_Route, layer : GDGameLayer, width : Int, height : Int, diagonal : Bool, border : Int, offsetX : Int, offsetY : Int) : Void {
        route.pending = false;
        final obj : GDObject = layer.gdObject;
        if (this.provider != GDPathMotion.GRID) {
            this.findRoute(obj.X(), obj.Y(), route.targetX, route.targetY, route.points);
            return;
        }
        final halfWidth : Int = jre.lang.JavaNumber.toInt((layer.hasPathOrigin() || !(this.navigationCells.length == 0) ? 0 : jre.lang.JavaNumber.divide(obj.width, 2)));
        final halfHeight : Int = jre.lang.JavaNumber.toInt((layer.hasPathOrigin() || !(this.navigationCells.length == 0) ? 0 : jre.lang.JavaNumber.divide(obj.height, 2)));
        final borderX : Int = halfWidth + border;
        final borderY : Int = halfHeight + border;
        final sx : Int = jre.lang.JavaMath.floorDiv(obj.X() + halfWidth - offsetX, width)
            ;
        final sy : Int = jre.lang.JavaMath.floorDiv(obj.Y() + halfHeight - offsetY, height)
            ;
        final tx : Int = jre.lang.JavaMath.floorDiv(route.targetX + halfWidth - offsetX, width)
            ;
        final ty : Int = jre.lang.JavaMath.floorDiv(route.targetY + halfHeight - offsetY, height)
            ;
        if ((sx != tx || sy != ty) && this.cost(offsetX + tx * width + Std.int(width / 2), offsetY + ty * height + Std.int(height / 2), borderX, borderY) < 0.0) {
            return;
        }
        final left : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaMath.imin(sx, tx) - 32);
        final top : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaMath.imin(sy, ty) - 32);
        final cols : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaMath.iabs(tx - sx) + 65);
        final rows : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaMath.iabs(ty - sy) + 65);
        if (cols < 1 || rows < 1 || haxe.Int64.ofInt(cols) * haxe.Int64.ofInt(rows) > 1000000) {
            return;
        }
        final size : Int = cols * rows;
        final start : Int = (sy - top) * cols + sx - left;
        final end : Int = (ty - top) * cols + tx - left;
        final distances : haxe.ds.Vector<Float> = haxe.ds.Vector.fromArrayCopy([for (index in 0...size) 0.0]);
        final costs : haxe.ds.Vector<Float> = haxe.ds.Vector.fromArrayCopy([for (index in 0...size) 0.0]);
        final parent : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...size) 0]);
        final visited : haxe.ds.Vector<Bool> = haxe.ds.Vector.fromArrayCopy([for (index in 0...size) false]);
        final queue : PriorityQueue<GDPathMotion_Node> = new PriorityQueue();
        queue.add(new GDPathMotion_Node(start, 0));
        while (!queue.isEmpty()) {
            final id : Int = queue.removeHead().id;
            if (visited[id]) {
                continue;
            }
            visited[id] = true;
            if (id == end) {
                break;
            }
            final x : Int = jre.lang.JavaMath.irem(id, cols);
            final y : Int = jre.lang.JavaMath.idiv(id, cols);
            for (dy in -1...1 + 1) {
                for (dx in -1...1 + 1) {
                    if ((!diagonal && dx * dy != 0) || x + dx < 0 || x + dx >= cols || y + dy < 0 || y + dy >= rows) {
                        continue;
                    }
                    final next : Int = id + dx + dy * cols;
                    if (visited[next]) {
                        continue;
                    }
                    final px : Int = offsetX + (x + dx + left) * width + Std.int(width / 2);
                    final py : Int = offsetY + (y + dy + top) * height + Std.int(height / 2);
                    final cost : Float = this.cellCost(costs, next, px, py, borderX, borderY);
                    if (cost < 0.0 || (dx * dy != 0 && (this.cellCost(costs, next - dx, px - dx * width, py, borderX, borderY) < 0.0 || this.cellCost(costs, next - dy * cols, px, py - dy * height, borderX, borderY) < 0.0))) {
                        continue;
                    }
                    final d : Float = distances[id] + jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.hypot(dx * width, dy * height)
            ) *cost);
                    if (distances[next] != 0.0 && distances[next] <= d) {
                        continue;
                    }
                    distances[next] = d;
                    parent[next] = id;
                    queue.add(new GDPathMotion_Node(next, d + jre.lang.JavaMath.hypot((tx - x - dx - left) * width, (ty - y - dy - top) * height)
            ));
                }
            }
        }
        if (!visited[end]) {
            return;
        }
        route.points.add(haxe.ds.Vector.fromArrayCopy(([route.targetX, route.targetY] : Array<Int>)));
        if (end != start) {
            {
                var v : Int = parent[end];
                while (v != start) {
                route.points.add(haxe.ds.Vector.fromArrayCopy(([offsetX + (jre.lang.JavaMath.irem(v, cols) + left) * width + Std.int(width / 2) - halfWidth, offsetY + (jre.lang.JavaMath.idiv(v, cols) + top) * height + Std.int(height / 2) - halfHeight] : Array<Int>)));
                    v = parent[v];
                }
            }
        }
        Collections.reverse(route.points);
    }

    // throws Exception
    public function findRoute(x : Int, y : Int, tx : Int, ty : Int, points : ArrayList<haxe.ds.Vector<Int>>) : Void {
        if (!this.traversable(x, y) || !this.traversable(tx, ty)) {
            return;
        }
        final path : haxe.ds.Vector<Float> = this.provider.findPath(jre.lang.JavaMath.floorDiv(x - this.originX, this.cellWidth)
             + 0.5, jre.lang.JavaMath.floorDiv(y - this.originY, this.cellHeight)
             + 0.5, jre.lang.JavaMath.floorDiv(tx - this.originX, this.cellWidth)
             + 0.5, jre.lang.JavaMath.floorDiv(ty - this.originY, this.cellHeight)
             + 0.5);
        if (path.length == 0) {
            return;
        }
        {
            var i : Int = 3;
            while (i < path.length - 3) {
            points.add(haxe.ds.Vector.fromArrayCopy(([this.originX + jre.lang.JavaMath.roundF(path[i] * this.cellWidth), this.originY + jre.lang.JavaMath.roundF(path[i + 1] * this.cellHeight)] : Array<Int>)));
                i += 3;
            }
        }
        points.add(haxe.ds.Vector.fromArrayCopy(([tx, ty] : Array<Int>)));
    }

    // throws Exception
    public function step(layer : GDGameLayer, milliseconds : haxe.Int64, cellWidth : Int, cellHeight : Int, diagonal : Bool, speed : Float, acceleration : Float, rotate : Bool, rotationSpeed : Float, offset : Float, border : Int, offsetX : Int, offsetY : Int) : Void {
        final route : GDPathMotion_Route = this.routes.get(layer);
        if (!this.grids.containsKey(layer)) {
            this.grids.put(layer, haxe.ds.Vector.fromArrayCopy(([jre.lang.JavaMath.imax(1, cellWidth), jre.lang.JavaMath.imax(1, cellHeight), (diagonal ? 1 : 0), border, offsetX, offsetY] : Array<Int>)));
        }
        if (route == null || milliseconds <= 0) {
            return;
        }
        final obj : GDObject = layer.gdObject;
        if (route.pending) {
            this.plan(route, layer, jre.lang.JavaMath.imax(1, cellWidth), jre.lang.JavaMath.imax(1, cellHeight), diagonal, border, offsetX, offsetY);
        }
        final seconds : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(milliseconds)) *0.001;
        final limitSpeed : Float = jre.lang.JavaNumber.toFloat(this.speedLimits.getOrDefault(layer, speed));
        route.speed = (acceleration > 0.0 ? jre.lang.JavaMath.min(limitSpeed, route.speed + acceleration * seconds) : limitSpeed);
        var remaining : Float = jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(route.speed) *seconds);
        while (route.next < route.points.size() && remaining > 0.0) {
            final point : haxe.ds.Vector<Int> = route.points.get(route.next);
            final dx : Float = point[0] - route.x;
            final dy : Float = point[1] - route.y;
            final distance : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.hypot(dx, dy)
            );
            if (distance > 0.0) {
                route.heading = ((Math.atan2(jre.lang.JavaNumber.toFloat(dy), jre.lang.JavaNumber.toFloat(dx))) * 180 / Math.PI);
            }
            if (rotate && distance > 0.0) {
                final turn : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.IEEEremainder(route.heading + offset - route.angle, 360)
            );
                final limit : Float = rotationSpeed * seconds;
                jre.lang.JavaField.op(route.angle += jre.lang.JavaMath.dmax(-limit, jre.lang.JavaMath.dmin(turn, limit)));
                obj.setAngle_short_GDGameLayer((((jre.lang.JavaNumber.toInt(jre.lang.JavaMath.roundF(route.angle))) << 16) >> 16), layer);
            }
            if (distance <= remaining) {
                route.x = point[0];
                route.y = point[1];
                remaining -= distance;
                jre.lang.JavaField.op(route.next++);
            } else {
                jre.lang.JavaField.op(route.x += dx * remaining / distance);
                jre.lang.JavaField.op(route.y += dy * remaining / distance);
                break;
            }
        }
        if (!route.points.isEmpty()) {
            obj.setX_int(jre.lang.JavaNumber.toInt(jre.lang.JavaMath.roundF(route.x)));
            obj.setY_int(jre.lang.JavaNumber.toInt(jre.lang.JavaMath.roundF(route.y)));
            layer.updatePosition();
        }
        if (jre.lang.JavaNumber.promoted(route.next >= route.points.size())) {
            this.routes.remove(layer);
        }
    }

    public function new() {
    }
}

