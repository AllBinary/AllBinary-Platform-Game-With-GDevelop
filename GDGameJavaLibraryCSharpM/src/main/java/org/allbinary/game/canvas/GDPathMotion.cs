// Generated Code Do Not Modify

using System;
using System.Linq;
using Graphics = javax.microedition.lcdui.Graphics;
using java.util;
using Collections = java.util.Collections;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using GDObject = org.allbinary.game.layout.GDObject;
using BasicArrayList = org.allbinary.util.BasicArrayList;

namespace org.allbinary.game.canvas;

// Cell paths with rectangular obstacle costs, in layer coordinates. 
public class GDPathMotion
{
    // Optional mesh providers work in grid units and return XYZ triples with both endpoints. 
    public interface Navigation
    {
        float[] findPath(float startX, float startY, float endX, float endY);

    }
    public interface NavigationFactory
    {
        Navigation bake(string cells, int columns, int rows);

    }
    // No mesh provider: the cells are searched here. 
    public class GridNavigation : Navigation
    {
        public virtual float[] findPath(float startX, float startY, float endX, float endY)
        {
            return new float[0];
        }

    }
    public class GridNavigationFactory : NavigationFactory
    {
        public virtual Navigation bake(string cells, int columns, int rows)
        {
            return GDPathMotion.GRID;
        }

    }
    private static readonly Navigation GRID = new GridNavigation();
    private static NavigationFactory factory = new GridNavigationFactory();
    private Navigation provider = GDPathMotion.GRID;
    public static void registerNavigation(NavigationFactory factory)
    {
        GDPathMotion.factory = factory;
    }

    public class Obstacle
    {
        public readonly BasicArrayList objects;
        public readonly double cost;
        public Obstacle(BasicArrayList objects, double cost)
        {
            this.objects = objects;
            this.cost = cost;
        }

    }
    public class Node : global::java.lang.Comparable<Node>
    {
        public readonly int id;
        public readonly double score;
        public Node(int id, double score)
        {
            this.id = id;
            this.score = score;
        }

        public virtual int compareTo(Node other)
        {
            return global::java.lang.JavaNumber.compare(this.score, other.score);
        }

    }
    public class Route
    {
        public readonly ArrayList<int[]> points = new ArrayList<int[]>();
        public double x;
        public double y;
        public double speed = 0.0;
        public double angle;
        public double heading = 0.0;
        public int targetX;
        public int targetY;
        public int next = 0;
        public bool pending = true;
        public bool failedRefresh = false;
        public Route(GDObject anyType, int x, int y)
        {
            this.x = anyType.X();
            this.y = anyType.Y();
            this.angle = anyType.Angle();
            this.targetX = x;
            this.targetY = y;
        }

    }
    public virtual bool movingAround(GDGameLayer layer, double angle, double tolerance)
    {
        Route route = this.routes.get(layer);
        return route != null && route.speed > 0 && JavaOps.abs(global::java.lang.JavaMath.IEEEremainder(route.heading - angle, 360)) <= tolerance;
    }

    public virtual double speed(GDGameLayer layer)
    {
        Route route = this.routes.get(layer);
        return (route == null ? 0.0 : route.speed);
    }

    public virtual bool found(GDGameLayer layer)
    {
        Route route = this.routes.get(layer);
        return route != null && !route.pending && !route.failedRefresh && !route.points.isEmpty();
    }

    public virtual void paint(GDGameLayer layer, Graphics graphics, int x, int y)
    {
        Route route = this.routes.get(layer);
        if (route == null || route.pending) {
            return;
        }
        int previous = graphics.getColor();
        graphics.setColor(0x4a4a4a);
        int startX = x + layer.gdObject.width / 2;
        int startY = y + layer.gdObject.height / 2;
        for (int index = route.next; index < route.points.size(); index++) {
            int[] node = route.points.get(index);
            int nextX = x + node[0] - layer.gdObject.X() + layer.gdObject.width / 2;
            int nextY = y + node[1] - layer.gdObject.Y() + layer.gdObject.height / 2;
            graphics.drawLine(startX, startY, nextX, nextY);
            graphics.drawLine(startX, startY + 1, nextX, nextY + 1);
            startX = nextX;
            startY = nextY;
        }
        graphics.setColor(previous);
    }

    public static readonly GDPathMotion EMPTY = new GDPathMotion();
    private readonly ArrayList<Obstacle> obstaclesField = new ArrayList<Obstacle>();
    private readonly WeakHashMap<GDGameLayer, double?> speedLimits = new WeakHashMap<GDGameLayer, double?>();
    public virtual double limit(GDGameLayer layer)
    {
        return ((double) this.speedLimits.getOrDefault(layer, 0.0));
    }

    public virtual void setSpeedLimit(GDGameLayer layer, double limit)
    {
        this.speedLimits.put(layer, Math.Max(0, limit));
    }

    private readonly WeakHashMap<GDGameLayer, int[]> grids = new WeakHashMap<GDGameLayer, int[]>();
    private readonly WeakHashMap<GDGameLayer, Route> routes = new WeakHashMap<GDGameLayer, Route>();
    private string navigationCells = "";
    private int originX = 0;
    private int originY = 0;
    private int columns = 0;
    private int rows = 0;
    private int cellWidth = 0;
    private int cellHeight = 0;
    private string navigationObstacles = "";
    public virtual bool containsObstacle(GDGameLayer obstacle)
    {
        return !(this.navigationCells.Length == 0) && this.navigationObstacles.Contains("|" + JavaText.of(obstacle.gdObject.name) + "|");
    }

    // throws Exception
    public virtual bool traversable(int x, int y)
    {
        return this.cost(x, y, 0, 0) > 0.0;
    }

    public virtual void setNavigation(string cells, int x, int y, int width, int height, int cellWidth, int cellHeight, string obstacles)
    {
        if (this.columns == width && this.rows == height && this.originX == x && this.originY == y && this.cellWidth == cellWidth && this.cellHeight == cellHeight && this.navigationCells.Equals(cells) && this.navigationObstacles.Equals(obstacles)) {
            return;
        }
        if (cells.Length != width * height || cellWidth < 1 || cellHeight < 1) {
            throw new ArgumentException("Invalid scene navigation dimensions");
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

    public virtual int distanceSquared(GDGameLayer layer)
    {
        Route route = this.routes.get(layer);
        if (route == null) {
            return 0;
        }
        double dx = layer.gdObject.X() - route.targetX;
        double dy = layer.gdObject.Y() - route.targetY;
        return ((int) (dx * dx + dy * dy));
    }

    public virtual bool moving(GDGameLayer layer)
    {
        return this.found(layer) && this.speed(layer) > 0.0;
    }

    public virtual bool reached(GDGameLayer layer)
    {
        return !this.routes.containsKey(layer);
    }

    // throws Exception
    public virtual void stepNavigation(GDGameLayer layer, GDInstructionState state, string behavior, long elapsed, double speed, double acceleration, bool rotate, double rotation, double offset, string prefix, int directions, double directionOffset)
    {
        if (!state.enabled(layer, behavior)) {
            this.routes.remove(layer);
            return;
        }
        int width = Math.Max(1, this.cellWidth);
        int height = Math.Max(1, this.cellHeight);
        this.step(layer, elapsed, width, height, true, speed, acceleration, rotate, rotation, offset, 0, this.originX, this.originY);
        if (!this.moving(layer) || directions <= 0 || (prefix.Length == 0)) {
            return;
        }
        Route route = this.routes.get(layer);
        double angle = route.heading - directionOffset;
        int direction = global::java.lang.JavaMath.floorMod(((int) global::java.lang.JavaMath.round(angle * ((double) directions) / 360.0)), directions);
        string animation = layer.gdObject.getAnimation(JavaText.of(prefix) + direction);
        if (layer.gdObject.setAnimation(animation)) {
            layer.resetAnimation();
        }
    }

    public virtual void clear()
    {
        this.provider = GDPathMotion.GRID;
        this.navigationCells = "";
        this.obstaclesField.clear();
        this.speedLimits.clear();
        this.grids.clear();
        this.routes.clear();
    }

    public virtual void beginFrame()
    {
        this.obstaclesField.clear();
    }

    public virtual void obstacles(BasicArrayList objects, bool blocked, double cost)
    {
        this.obstaclesField.add(new Obstacle(objects, (blocked ? -1 : Math.Max(1, cost))));
    }

    // throws Exception
    public virtual void destination(GDGameLayer layer, int x, int y)
    {
        Route previous = this.routes.get(layer);
        if (previous != null && previous.targetX == x && previous.targetY == y) {
            previous.failedRefresh = false;
            return;
        }
        Route route = new Route(layer.gdObject, x, y);
        if (previous != null && global::java.lang.JavaMath.round(previous.x) == layer.gdObject.X() && global::java.lang.JavaMath.round(previous.y) == layer.gdObject.Y()) {
            route.x = previous.x;
            route.y = previous.y;
            route.speed = previous.speed;
            route.angle = previous.angle;
            route.heading = previous.heading;
        }
        this.routes.put(layer, route);
        int[] grid = this.grids.get(layer);
        if (grid != null) {
            this.plan(route, layer, grid[0], grid[1], grid[2] != 0, grid[3], grid[4], grid[5]);
            if (route.points.isEmpty() && previous != null && previous.next < previous.points.size() && global::java.lang.JavaMath.round(previous.x) == layer.gdObject.X() && global::java.lang.JavaMath.round(previous.y) == layer.gdObject.Y()) {
                previous.failedRefresh = true;
                this.routes.put(layer, previous);
            }
        }
    }

    // throws Exception
    private double cellCost(double[] costs, int index, int x, int y, int borderX, int borderY)
    {
        if (costs[index] == 0.0) {
            costs[index] = this.cost(x, y, borderX, borderY);
        }
        return costs[index];
    }

    // throws Exception
    private double cost(int x, int y, int borderX, int borderY)
    {
        if (!(this.navigationCells.Length == 0)) {
            int col = global::java.lang.JavaMath.floorDiv(x - this.originX, this.cellWidth);
            int row = global::java.lang.JavaMath.floorDiv(y - this.originY, this.cellHeight);
            if (col < 0 || row < 0 || col >= this.columns || row >= this.rows) {
                return ((double) (-1));
            }
            return ((double) ((this.navigationCells[row * this.columns + col] == '1' ? -1 : 1)));
        }
        double rate = 1.0;
        foreach (Obstacle set in this.obstaclesField) {
            for (int i = 0; i < set.objects.size(); i++) {
                GDGameLayer obstacle = ((GDGameLayer) set.objects.get(i));
                if (obstacle.isDestroyed()) {
                    continue;
                }
                GDObject obj = obstacle.gdObject;
                if (x >= obj.X() - borderX && x < obj.X() + obj.width + borderX && y >= obj.Y() - borderY && y < obj.Y() + obj.height + borderY) {
                    if (set.cost < 0) {
                        return ((double) (-1));
                    }
                    rate = Math.Max(rate, set.cost);
                }
            }
        }
        return rate;
    }

    // throws Exception
    private void plan(Route route, GDGameLayer layer, int width, int height, bool diagonal, int border, int offsetX, int offsetY)
    {
        route.pending = false;
        GDObject obj = layer.gdObject;
        if (this.provider != GDPathMotion.GRID) {
            this.findRoute(obj.X(), obj.Y(), route.targetX, route.targetY, route.points);
            return;
        }
        int halfWidth = (layer.hasPathOrigin() || !(this.navigationCells.Length == 0) ? 0 : obj.width / 2);
        int halfHeight = (layer.hasPathOrigin() || !(this.navigationCells.Length == 0) ? 0 : obj.height / 2);
        int borderX = halfWidth + border;
        int borderY = halfHeight + border;
        int sx = global::java.lang.JavaMath.floorDiv(obj.X() + halfWidth - offsetX, width);
        int sy = global::java.lang.JavaMath.floorDiv(obj.Y() + halfHeight - offsetY, height);
        int tx = global::java.lang.JavaMath.floorDiv(route.targetX + halfWidth - offsetX, width);
        int ty = global::java.lang.JavaMath.floorDiv(route.targetY + halfHeight - offsetY, height);
        if ((sx != tx || sy != ty) && this.cost(offsetX + tx * width + width / 2, offsetY + ty * height + height / 2, borderX, borderY) < 0.0) {
            return;
        }
        int left = Math.Min(sx, tx) - 32;
        int top = Math.Min(sy, ty) - 32;
        int cols = JavaOps.abs(tx - sx) + 65;
        int rows = JavaOps.abs(ty - sy) + 65;
        if (cols < 1 || rows < 1 || unchecked(((long) cols)) * unchecked(((long) rows)) > 1000000L) {
            return;
        }
        int size = cols * rows;
        int start = (sy - top) * cols + sx - left;
        int end = (ty - top) * cols + tx - left;
        double[] distances = new double[size];
        double[] costs = new double[size];
        int[] parent = new int[size];
        bool[] visited = new bool[size];
        PriorityQueue<Node> queue = new PriorityQueue<Node>();
        queue.add(new Node(start, 0));
        while (!queue.isEmpty()) {
            int id = queue.remove().id;
            if (visited[id]) {
                continue;
            }
            visited[id] = true;
            if (id == end) {
                break;
            }
            int x = JavaOps.rem(id, cols);
            int y = JavaOps.div(id, cols);
            for (int dy = -1; dy <= 1; dy++) {
                for (int dx = -1; dx <= 1; dx++) {
                    if ((!diagonal && dx * dy != 0) || x + dx < 0 || x + dx >= cols || y + dy < 0 || y + dy >= rows) {
                        continue;
                    }
                    int next = id + dx + dy * cols;
                    if (visited[next]) {
                        continue;
                    }
                    int px = offsetX + (x + dx + left) * width + width / 2;
                    int py = offsetY + (y + dy + top) * height + height / 2;
                    double cost = this.cellCost(costs, next, px, py, borderX, borderY);
                    if (cost < 0.0 || (dx * dy != 0 && (this.cellCost(costs, next - dx, px - dx * width, py, borderX, borderY) < 0.0 || this.cellCost(costs, next - dy * cols, px, py - dy * height, borderX, borderY) < 0.0))) {
                        continue;
                    }
                    double d = distances[id] + global::java.lang.JavaMath.hypot(dx * width, dy * height) * cost;
                    if (distances[next] != 0.0 && distances[next] <= d) {
                        continue;
                    }
                    distances[next] = d;
                    parent[next] = id;
                    queue.add(new Node(next, d + global::java.lang.JavaMath.hypot((tx - x - dx - left) * width, (ty - y - dy - top) * height)));
                }
            }
        }
        if (!visited[end]) {
            return;
        }
        route.points.add(new int[] { route.targetX, route.targetY });
        if (end != start) {
            for (int v = parent[end]; v != start; v = parent[v]) {
                route.points.add(new int[] { offsetX + (JavaOps.rem(v, cols) + left) * width + width / 2 - halfWidth, offsetY + (JavaOps.div(v, cols) + top) * height + height / 2 - halfHeight });
            }
        }
        Collections.reverse(route.points);
    }

    // throws Exception
    public virtual void findRoute(int x, int y, int tx, int ty, ArrayList<int[]> points)
    {
        if (!this.traversable(x, y) || !this.traversable(tx, ty)) {
            return;
        }
        float[] path = this.provider.findPath(global::java.lang.JavaMath.floorDiv(x - this.originX, this.cellWidth) + 0.5f, global::java.lang.JavaMath.floorDiv(y - this.originY, this.cellHeight) + 0.5f, global::java.lang.JavaMath.floorDiv(tx - this.originX, this.cellWidth) + 0.5f, global::java.lang.JavaMath.floorDiv(ty - this.originY, this.cellHeight) + 0.5f);
        if (path.Length == 0) {
            return;
        }
        for (int i = 3; i < path.Length - 3; i += 3) {
            points.add(new int[] { this.originX + global::java.lang.JavaMath.round(path[i] * ((float) this.cellWidth)), this.originY + global::java.lang.JavaMath.round(path[i + 1] * ((float) this.cellHeight)) });
        }
        points.add(new int[] { tx, ty });
    }

    // throws Exception
    public virtual void step(GDGameLayer layer, long milliseconds, int cellWidth, int cellHeight, bool diagonal, double speed, double acceleration, bool rotate, double rotationSpeed, double offset, int border, int offsetX, int offsetY)
    {
        Route route = this.routes.get(layer);
        if (!this.grids.containsKey(layer)) {
            this.grids.put(layer, new int[] { Math.Max(1, cellWidth), Math.Max(1, cellHeight), (diagonal ? 1 : 0), border, offsetX, offsetY });
        }
        if (route == null || milliseconds <= 0L) {
            return;
        }
        GDObject obj = layer.gdObject;
        if (route.pending) {
            this.plan(route, layer, Math.Max(1, cellWidth), Math.Max(1, cellHeight), diagonal, border, offsetX, offsetY);
        }
        double seconds = ((double) milliseconds) * 0.001;
        double limitSpeed = ((double) this.speedLimits.getOrDefault(layer, speed));
        route.speed = (acceleration > 0.0 ? Math.Min(limitSpeed, route.speed + acceleration * seconds) : limitSpeed);
        double remaining = route.speed * seconds;
        while (route.next < route.points.size() && remaining > 0.0) {
            int[] point = route.points.get(route.next);
            double dx = point[0] - route.x;
            double dy = point[1] - route.y;
            double distance = global::java.lang.JavaMath.hypot(dx, dy);
            if (distance > 0.0) {
                route.heading = ((Math.Atan2(dy, dx)) * 57.29577951308232);
            }
            if (rotate && distance > 0.0) {
                double turn = global::java.lang.JavaMath.IEEEremainder(route.heading + offset - route.angle, 360);
                double limit = rotationSpeed * seconds;
                route.angle += Math.Max(-limit, Math.Min(turn, limit));
                obj.setAngle(((short) global::java.lang.JavaMath.round(route.angle)), layer);
            }
            if (distance <= remaining) {
                route.x = point[0];
                route.y = point[1];
                remaining -= distance;
                route.next++;
            } else {
                JavaOps.addSet(ref route.x, dx * remaining / distance);
                JavaOps.addSet(ref route.y, dy * remaining / distance);
                break;
            }
        }
        if (!route.points.isEmpty()) {
            obj.setX(((int) global::java.lang.JavaMath.round(route.x)));
            obj.setY(((int) global::java.lang.JavaMath.round(route.y)));
            layer.updatePosition();
        }
        if (route.next >= route.points.size()) {
            this.routes.remove(layer);
        }
    }

}

