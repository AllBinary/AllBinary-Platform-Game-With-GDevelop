// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/java/util/Collections.dart';
import 'package:allbinary/java/util/PriorityQueue.dart';
import 'package:allbinary/java/util/WeakHashMap.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';

// Cell paths with rectangular obstacle costs, in layer coordinates. 
class GDPathMotion {
    static final Navigation GRID = GridNavigation();
    static dynamic factory = GridNavigationFactory();
    static final GDPathMotion EMPTY = GDPathMotion();
    late Navigation provider;
    late ArrayList obstacles_jfield;
    late WeakHashMap speedLimits;
    late WeakHashMap grids;
    late WeakHashMap routes;
    late String navigationCells;
    int originX = 0;
    int originY = 0;
    int columns = 0;
    int rows = 0;
    int cellWidth = 0;
    int cellHeight = 0;
    late String navigationObstacles;

    // Java field initializers run after the base constructor
    void initFieldsGDPathMotion() {
    this.provider = GDPathMotion.GRID;
    this.obstacles_jfield = ArrayList();
    this.speedLimits = WeakHashMap();
    this.grids = WeakHashMap();
    this.routes = WeakHashMap();
    this.navigationCells = "";
    this.originX = 0;
    this.originY = 0;
    this.columns = 0;
    this.rows = 0;
    this.cellWidth = 0;
    this.cellHeight = 0;
    this.navigationObstacles = "";
    }

    GDPathMotion() {
        this.initFieldsGDPathMotion();
    }
    

    static void registerNavigation(NavigationFactory factory) {
        GDPathMotion.factory = factory;
    }
    

    bool movingAround(GDGameLayer layer, double angle, double tolerance) {
        final dynamic route = this.routes.get(layer);
        return route != null && route.speed > 0.0 && (JMath.IEEEremainder(route.heading - angle, 360.0)).abs() <= tolerance;
    }
    

    double speed(dynamic layer) {
        final dynamic route = this.routes.get(layer);
        return (route == null ? 0.0 : route.speed);
    }
    

    bool found(dynamic layer) {
        final dynamic route = this.routes.get(layer);
        return route != null && !route.pending && !route.failedRefresh && !route.points.isEmpty();
    }
    

    void paint(dynamic layer, dynamic graphics, int x, int y) {
        final dynamic route = this.routes.get(layer);
        if (route == null || route.pending) {
            return;
        }
        final int previous = graphics.getColor();
        graphics.setColor(0x4a4a4a);
        int startX = jint(x + (layer.gdObject.width ~/ 2 as int));
        int startY = jint(y + (layer.gdObject.height ~/ 2 as int));
        for (int index = route.next; index < route.points.size(); index++) {
            final List<int> node = route.points.get(index);
            final int nextX = jint(x + (node[0] as int) - (layer.gdObject.X() as int) + (layer.gdObject.width ~/ 2 as int));
            final int nextY = jint(y + (node[1] as int) - (layer.gdObject.Y() as int) + (layer.gdObject.height ~/ 2 as int));
            graphics.drawLine(startX, startY, nextX, nextY);
            graphics.drawLine(startX, jint(startY + 1), nextX, jint(nextY + 1));
            startX = nextX;
            startY = nextY;
        }
        graphics.setColor(previous);
    }
    

    double limit(dynamic layer) {
        return this.speedLimits.getOrDefault(layer, 0.0);
    }
    

    void setSpeedLimit(dynamic layer, double limit) {
        this.speedLimits.put(layer, JMath.maxDouble(0.0, limit));
    }
    

    bool containsObstacle(GDGameLayer obstacle) {
        return !this.navigationCells.isEmpty && this.navigationObstacles.contains("|" + jfieldstr(() => obstacle.gdObject.name) + "|");
    }
    

    bool traversable(int x, int y) {
        return this.cost(x, y, 0, 0) > 0.0;
    }
    

    void setNavigation(String cells, int x, int y, int width, int height, int cellWidth, int cellHeight, String obstacles) {
        if (this.columns == width && this.rows == height && this.originX == x && this.originY == y && this.cellWidth == cellWidth && this.cellHeight == cellHeight && (this.navigationCells == cells) && (this.navigationObstacles == obstacles)) {
            return;
        }
        if (cells.length != jint(width * height) || cellWidth < 1 || cellHeight < 1) {
            throw JException('IllegalArgumentException', "Invalid scene navigation dimensions");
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
    

    int distanceSquared(dynamic layer) {
        final dynamic route = this.routes.get(layer);
        if (route == null) {
            return 0;
        }
        final double dx = (jint(layer.gdObject.X() - (route.targetX as int))).toDouble();
        final double dy = (jint(layer.gdObject.Y() - (route.targetY as int))).toDouble();
        return JMath.toInt32((dx * dx + dy * dy));
    }
    

    bool moving(dynamic layer) {
        return this.found(layer) && this.speed(layer) > 0.0;
    }
    

    bool reached(GDGameLayer layer) {
        return !this.routes.containsKey(layer);
    }
    

    void stepNavigation(GDGameLayer layer, GDInstructionState state, String behavior, int elapsed, double speed, double acceleration, bool rotate, double rotation, double offset, String prefix, int directions, double directionOffset) {
        if (!state.enabled(layer, behavior)) {
            this.routes.remove(layer);
            return;
        }
        final int width = (1 > this.cellWidth ? 1 : this.cellWidth);
        final int height = (1 > this.cellHeight ? 1 : this.cellHeight);
        this.step(layer, elapsed, width, height, true, speed, acceleration, rotate, rotation, offset, 0, this.originX, this.originY);
        if (!this.moving(layer) || directions <= 0 || prefix.isEmpty) {
            return;
        }
        final Route route = this.routes.get(layer);
        final double angle = route.heading - directionOffset;
        final int direction = JMath.floorMod(jint(JMath.round(angle * (directions).toDouble() / 360.0)), directions);
        final String animation = layer.gdObject.getAnimation(jstr(prefix) + jstr(direction));
        if (layer.gdObject.setAnimation(animation)) {
            layer.resetAnimation();
        }
    }
    

    void clear() {
        this.provider = GDPathMotion.GRID;
        this.navigationCells = "";
        this.obstacles_jfield.clear();
        this.speedLimits.clear();
        this.grids.clear();
        this.routes.clear();
    }
    

    void beginFrame() {
        this.obstacles_jfield.clear();
    }
    

    void obstacles(BasicArrayList objects, bool blocked, double cost) {
        this.obstacles_jfield.add(Obstacle(objects, (blocked ? (-1).toDouble() : JMath.maxDouble(1.0, cost))));
    }
    

    void destination(dynamic layer, int x, int y) {
        final dynamic previous = this.routes.get(layer);
        if (previous != null && previous.targetX == x && previous.targetY == y) {
            previous.failedRefresh = false;
            return;
        }
        final Route route = Route(layer.gdObject, x, y);
        if (previous != null && JMath.round(previous.x) == layer.gdObject.X() && JMath.round(previous.y) == layer.gdObject.Y()) {
            route.x = previous.x;
            route.y = previous.y;
            route.speed = previous.speed;
            route.angle = previous.angle;
            route.heading = previous.heading;
        }
        this.routes.put(layer, route);
        final dynamic grid = this.grids.get(layer);
        if (grid != null) {
            this.plan(route, layer, grid[0], grid[1], grid[2] != 0, grid[3], grid[4], grid[5]);
            if (route.points.isEmpty() && previous != null && previous.next < previous.points.size() && JMath.round(previous.x) == layer.gdObject.X() && JMath.round(previous.y) == layer.gdObject.Y()) {
                previous.failedRefresh = true;
                this.routes.put(layer, previous);
            }
        }
    }
    

    double cellCost(List<double> costs, int index, int x, int y, int borderX, int borderY) {
        if (costs[index] == 0.0) {
            costs[index] = this.cost(x, y, borderX, borderY);
        }
        return costs[index];
    }
    

    double cost(int x, int y, int borderX, int borderY) {
        if (!this.navigationCells.isEmpty) {
            final int col = JMath.floorDiv(jint(x - this.originX), this.cellWidth);
            final int row = JMath.floorDiv(jint(y - this.originY), this.cellHeight);
            if (col < 0 || row < 0 || col >= this.columns || row >= this.rows) {
                return (-1).toDouble();
            }
            return ((this.navigationCells.codeUnitAt(jint(row * this.columns + col)) == 49 ? -1 : 1)).toDouble();
        }
        double rate = 1.0;
        for (Obstacle set in jiterate<Obstacle>(this.obstacles_jfield)) {
            for (int i = 0; i < set.objects.size(); i++) {
                final GDGameLayer obstacle = jJavaCast<GDGameLayer>(set.objects.get(i));
                if (obstacle.isDestroyed()) {
                    continue;
                }
                final GDObject obj = obstacle.gdObject;
                if (x >= jint(obj.X() - borderX) && x < jint(obj.X() + (obj.width as int) + borderX) && y >= jint(obj.Y() - borderY) && y < jint(obj.Y() + (obj.height as int) + borderY)) {
                    if (set.cost < 0.0) {
                        return (-1).toDouble();
                    }
                    rate = JMath.maxDouble(rate, set.cost);
                }
            }
        }
        return rate;
    }
    

    void plan(Route route, dynamic layer, int width, int height, bool diagonal, int border, int offsetX, int offsetY) {
        route.pending = false;
        final GDObject obj = layer.gdObject;
        if (!identical(this.provider, GDPathMotion.GRID)) {
            this.findRoute(obj.X(), obj.Y(), route.targetX, route.targetY, route.points);
            return;
        }
        final int halfWidth = (layer.hasPathOrigin() || !this.navigationCells.isEmpty ? 0 : obj.width ~/ 2);
        final int halfHeight = (layer.hasPathOrigin() || !this.navigationCells.isEmpty ? 0 : obj.height ~/ 2);
        final int borderX = jint(halfWidth + border);
        final int borderY = jint(halfHeight + border);
        final int sx = JMath.floorDiv(jint(obj.X() + halfWidth - offsetX), width);
        final int sy = JMath.floorDiv(jint(obj.Y() + halfHeight - offsetY), height);
        final int tx = JMath.floorDiv(jint(route.targetX + halfWidth - offsetX), width);
        final int ty = JMath.floorDiv(jint(route.targetY + halfHeight - offsetY), height);
        if ((sx != tx || sy != ty) && this.cost(jint(offsetX + tx * width + width ~/ 2), jint(offsetY + ty * height + height ~/ 2), borderX, borderY) < 0.0) {
            return;
        }
        final int left = jint((sx < tx ? sx : tx) - 32);
        final int top = jint((sy < ty ? sy : ty) - 32);
        final int cols = jint((jint(tx - sx)).abs() + 65);
        final int rows = jint((jint(ty - sy)).abs() + 65);
        if (cols < 1 || rows < 1 || cols * rows > 1000000) {
            return;
        }
        final int size = jint(cols * rows);
        final int start = jint((sy - top) * cols + sx - left);
        final int end = jint((ty - top) * cols + tx - left);
        final List<double> distances = jTagJavaArray('DOUBLE', List<double>.filled(size, 0.0));
        final List<double> costs = jTagJavaArray('DOUBLE', List<double>.filled(size, 0.0));
        final List<int> parent = jTagJavaArray('INT', List<int>.filled(size, 0));
        final List<bool> visited = jTagJavaArray('BOOLEAN', List<bool>.filled(size, false));
        final PriorityQueue queue = PriorityQueue();
        queue.add(Node(start, 0.0));
        while (!queue.isEmpty()) {
            final int id = queue.remove().id;
            if (visited[id]) {
                continue;
            }
            visited[id] = true;
            if (id == end) {
                break;
            }
            final int x = (id).remainder(cols);
            final int y = jint(id ~/ cols);
            for (int dy = -1; dy <= 1; dy++) {
                for (int dx = -1; dx <= 1; dx++) {
                    if ((!diagonal && dx * dy != 0) || jint(x + dx) < 0 || jint(x + dx) >= cols || jint(y + dy) < 0 || jint(y + dy) >= rows) {
                        continue;
                    }
                    final int next = jint(id + dx + dy * cols);
                    if (visited[next]) {
                        continue;
                    }
                    final int px = jint(offsetX + (x + dx + left) * width + width ~/ 2);
                    final int py = jint(offsetY + (y + dy + top) * height + height ~/ 2);
                    final double cost = this.cellCost(costs, next, px, py, borderX, borderY);
                    if (cost < 0.0 || (dx * dy != 0 && (this.cellCost(costs, jint(next - dx), jint(px - dx * width), py, borderX, borderY) < 0.0 || this.cellCost(costs, jint(next - dy * cols), px, jint(py - dy * height), borderX, borderY) < 0.0))) {
                        continue;
                    }
                    final double d = distances[id] + JMath.hypot((jint(dx * width)).toDouble(), (jint(dy * height)).toDouble()) * cost;
                    if (distances[next] != 0.0 && distances[next] <= d) {
                        continue;
                    }
                    distances[next] = d;
                    parent[next] = id;
                    queue.add(Node(next, d + JMath.hypot((jint((tx - x - dx - left) * width)).toDouble(), (jint((ty - y - dy - top) * height)).toDouble())));
                }
            }
        }
        if (!visited[end]) {
            return;
        }
        route.points.add(jTagJavaArray('INT', <int>[route.targetX, route.targetY]));
        if (end != start) {
            for (int v = parent[end]; v != start; v = parent[v]) {
                route.points.add(jTagJavaArray('INT', <int>[jint(offsetX + ((v).remainder(cols) + left) * width + width ~/ 2 - halfWidth), jint(offsetY + (v ~/ cols + top) * height + height ~/ 2 - halfHeight)]));
            }
        }
        Collections.reverse(route.points);
    }
    

    void findRoute(int x, int y, int tx, int ty, ArrayList points) {
        if (!this.traversable(x, y) || !this.traversable(tx, ty)) {
            return;
        }
        final List<double> path = this.provider.findPath(jfloat(jfloat((JMath.floorDiv(jint(x - this.originX), this.cellWidth)).toDouble()) + 0.5), jfloat(jfloat((JMath.floorDiv(jint(y - this.originY), this.cellHeight)).toDouble()) + 0.5), jfloat(jfloat((JMath.floorDiv(jint(tx - this.originX), this.cellWidth)).toDouble()) + 0.5), jfloat(jfloat((JMath.floorDiv(jint(ty - this.originY), this.cellHeight)).toDouble()) + 0.5));
        if (path.length == 0) {
            return;
        }
        for (int i = 3; i < path.length - 3; i = jint(i + 3)) {
            points.add(jTagJavaArray('INT', <int>[jint(this.originX + jsaturate(JMath.round(jfloat(path[i] * jfloat((this.cellWidth).toDouble()))))), jint(this.originY + jsaturate(JMath.round(jfloat(path[i + 1] * jfloat((this.cellHeight).toDouble())))))]));
        }
        points.add(jTagJavaArray('INT', <int>[tx, ty]));
    }
    

    void step(GDGameLayer layer, int milliseconds, int cellWidth, int cellHeight, bool diagonal, double speed, double acceleration, bool rotate, double rotationSpeed, double offset, int border, int offsetX, int offsetY) {
        final dynamic route = this.routes.get(layer);
        if (!this.grids.containsKey(layer)) {
            this.grids.put(layer, jTagJavaArray('INT', <int>[(1 > cellWidth ? 1 : cellWidth), (1 > cellHeight ? 1 : cellHeight), (diagonal ? 1 : 0), border, offsetX, offsetY]));
        }
        if (route == null || milliseconds <= 0) {
            return;
        }
        final GDObject obj = layer.gdObject;
        if (route.pending) {
            this.plan(route, layer, (1 > cellWidth ? 1 : cellWidth), (1 > cellHeight ? 1 : cellHeight), diagonal, border, offsetX, offsetY);
        }
        final double seconds = (milliseconds).toDouble() * 0.001;
        final double limitSpeed = this.speedLimits.getOrDefault(layer, speed);
        route.speed = (acceleration > 0.0 ? JMath.minDouble(limitSpeed, route.speed + acceleration * seconds) : limitSpeed);
        double remaining = route.speed * seconds;
        while (route.next < route.points.size() && remaining > 0.0) {
            final List<int> point = route.points.get(route.next);
            final double dx = (point[0]).toDouble() - route.x;
            final double dy = (point[1]).toDouble() - route.y;
            final double distance = JMath.hypot(dx, dy);
            if (distance > 0.0) {
                route.heading = JMath.toDegrees(JMath.atan2(dy, dx));
            }
            if (rotate && distance > 0.0) {
                final double turn = JMath.IEEEremainder(route.heading + offset - route.angle, 360.0);
                final double limit = rotationSpeed * seconds;
                route.angle += JMath.maxDouble(-limit, JMath.minDouble(turn, limit));
                obj.setAngle(jshort(JMath.round(route.angle)), layer);
            }
            if (distance <= remaining) {
                route.x = (point[0]).toDouble();
                route.y = (point[1]).toDouble();
                remaining -= distance;
                route.next = jint(route.next + 1);
            } else {
                route.x += dx * remaining / distance;
                route.y += dy * remaining / distance;
                break;
            }
        }
        if (!route.points.isEmpty()) {
            obj.setX(jint(JMath.round(route.x)));
            obj.setY(jint(JMath.round(route.y)));
            layer.updatePosition();
        }
        if (route.next >= route.points.size()) {
            this.routes.remove(layer);
        }
    }
}

// Optional mesh providers work in grid units and return XYZ triples with both endpoints. 
abstract interface class Navigation {
        

        List<double> findPath(double startX, double startY, double endX, double endY);
}

abstract interface class NavigationFactory {
        

        Navigation bake(String cells, int columns, int rows);
}

// No mesh provider: the cells are searched here. 
class GridNavigation implements Navigation {
        

        @override
        List<double> findPath(double startX, double startY, double endX, double endY) {
            return jTagJavaArray('FLOAT', List<double>.filled(0, 0.0));
        }
}

class GridNavigationFactory implements NavigationFactory {
        

        @override
        Navigation bake(covariant String cells, int columns, int rows) {
            return GDPathMotion.GRID;
        }
}

class Obstacle {
    dynamic objects;
    double cost = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsObstacle() {
        
        
    }
        

        Obstacle(BasicArrayList objects, double cost) {
            this.initFieldsObstacle();
            this.objects = objects;
            this.cost = cost;
        }
}

class Node implements Comparable {
    int id = 0;
    double score = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsNode() {
        
        
    }
        

        Node(int id, double score) {
            this.initFieldsNode();
            this.id = id;
            this.score = score;
        }
        

        @override
        int compareTo(dynamic other) {
            return Double.compare(this.score, other.score);
        }
}

class Route {
    late ArrayList points;
    double x = 0.0;
    double y = 0.0;
    double speed = 0.0;
    double angle = 0.0;
    double heading = 0.0;
    int targetX = 0;
    int targetY = 0;
    int next = 0;
    bool pending = false;
    bool failedRefresh = false;

    // Java field initializers run after the base constructor
    void initFieldsRoute() {
        this.points = ArrayList();
        
        
        this.speed = 0.0;
        
        this.heading = 0.0;
        
        
        this.next = 0;
        this.pending = true;
        this.failedRefresh = false;
    }
        

        Route(GDObject anyType, int x, int y) {
            this.initFieldsRoute();
            this.x = (anyType.X()).toDouble();
            this.y = (anyType.Y()).toDouble();
            this.angle = (anyType.Angle_Method()).toDouble();
            this.targetX = x;
            this.targetY = y;
        }
}

