// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDPathMotion;

import jall;
static import javax_microedition_lcdui_Graphics;
static import java_util_ArrayList;
static import java_util_Collections;
static import java_util_PriorityQueue;
static import java_util_WeakHashMap;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_canvas_GDInstructionState;

//Cell paths with rectangular obstacle costs, in layer coordinates.
final class GDPathMotion : JObjectBase
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias Collections = java_util_Collections.Collections;
    alias PriorityQueue = java_util_PriorityQueue.PriorityQueue;
    alias WeakHashMap = java_util_WeakHashMap.WeakHashMap;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    private GDPathMotion.Navigation provider; alias provider_jfield = provider;
    private ArrayList obstacles_jfield;
    private WeakHashMap speedLimits; alias speedLimits_jfield = speedLimits;
    private WeakHashMap grids; alias grids_jfield = grids;
    private WeakHashMap routes; alias routes_jfield = routes;
    private string navigationCells = ""; alias navigationCells_jfield = navigationCells;
    private int originX; alias originX_jfield = originX;
    private int originY; alias originY_jfield = originY;
    private int columns; alias columns_jfield = columns;
    private int rows; alias rows_jfield = rows;
    private int cellWidth; alias cellWidth_jfield = cellWidth;
    private int cellHeight; alias cellHeight_jfield = cellHeight;
    private string navigationObstacles = ""; alias navigationObstacles_jfield = navigationObstacles;
    private static __gshared GDPathMotion.Navigation jcell_GRID;
    private static ref GDPathMotion.Navigation GRID() { jclinit(); return jcell_GRID; }
    private static __gshared GDPathMotion.NavigationFactory jcell_factory;
    private static ref GDPathMotion.NavigationFactory factory() { jclinit(); return jcell_factory; }
    private static __gshared GDPathMotion jcell_EMPTY;
    static ref GDPathMotion EMPTY() { jclinit(); return jcell_EMPTY; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_GRID = new GDPathMotion.GridNavigation();
    jcell_factory = new GDPathMotion.GridNavigationFactory();
    jcell_EMPTY = new GDPathMotion();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDPathMotion()
{
    this.provider = GDPathMotion.GRID;
    this.obstacles_jfield = new ArrayList();
    this.speedLimits = new WeakHashMap();
    this.grids = new WeakHashMap();
    this.routes = new WeakHashMap();
}

this()
{
    this.jfields_GDPathMotion();
}
    

    static void registerNavigation(GDPathMotion.NavigationFactory factory)
    {
        GDPathMotion.factory = factory;
    }
    

    bool movingAround(GDGameLayer layer, double angle, double tolerance)
    {
        GDPathMotion.Route route = jcast!(GDPathMotion.Route)(this.routes.get(layer));
        return route !is null && route.speed > 0 && Math.abs(Math.IEEEremainder(route.heading - angle, 360)) <= tolerance;
    }
    

    double speed(GDGameLayer layer)
    {
        GDPathMotion.Route route = jcast!(GDPathMotion.Route)(this.routes.get(layer));
        return (route is null ? 0.0 : route.speed);
    }
    

    bool found(GDGameLayer layer)
    {
        GDPathMotion.Route route = jcast!(GDPathMotion.Route)(this.routes.get(layer));
        return route !is null && !route.pending && !route.failedRefresh && !route.points.isEmpty();
    }
    

    void paint(GDGameLayer layer, Graphics graphics, int x, int y)
    {
        GDPathMotion.Route route = jcast!(GDPathMotion.Route)(this.routes.get(layer));
        if (route is null || route.pending) {
            return;
        }
        int previous = graphics.getColor();
        graphics.setColor(0x4a4a4a);
        int startX = x + layer.gdObject.width_jfield / 2;
        int startY = y + layer.gdObject.height_jfield / 2;
        for (int index = route.next; index < route.points.size(); index++) {
            int[] node = jarrayOf!(int[])(route.points.get(index));
            int nextX = x + node[0] - layer.gdObject.X() + layer.gdObject.width_jfield / 2;
            int nextY = y + node[1] - layer.gdObject.Y() + layer.gdObject.height_jfield / 2;
            graphics.drawLine(startX, startY, nextX, nextY);
            graphics.drawLine(startX, startY + 1, nextX, nextY + 1);
            startX = nextX;
            startY = nextY;
        }
        graphics.setColor(previous);
    }
    

    double limit(GDGameLayer layer)
    {
        return (jcast!(Double)(this.speedLimits.getOrDefault(layer, Double.valueOf(0.0)))).doubleValue();
    }
    

    void setSpeedLimit(GDGameLayer layer, double limit)
    {
        this.speedLimits.put(layer, Double.valueOf(Math.max(0, limit)));
    }
    

    bool containsObstacle(GDGameLayer obstacle)
    {
        return !jstring_isEmpty(this.navigationCells) && jstring_contains(this.navigationObstacles, "|" ~ jstr(obstacle.gdObject.name) ~ "|");
    }
    

    bool traversable(int x, int y)
    {
        return this.cost(x, y, 0, 0) > 0.0;
    }
    

    void setNavigation(string cells, int x, int y, int width, int height, int cellWidth, int cellHeight, string obstacles)
    {
        if (this.columns == width && this.rows == height && this.originX == x && this.originY == y && this.cellWidth_jfield == cellWidth && this.cellHeight_jfield == cellHeight && jstring_equals(this.navigationCells, cells) && jstring_equals(this.navigationObstacles, obstacles)) {
            return;
        }
        if (jlength(cells) != width * height || cellWidth < 1 || cellHeight < 1) {
            throw jthrowable(new JIllegalArgumentException("Invalid scene navigation dimensions"));
        }
        this.provider = GDPathMotion.factory.bake(cells, width, height);
        this.navigationCells = cells;
        this.navigationObstacles = obstacles;
        this.originX = x;
        this.originY = y;
        this.columns = width;
        this.rows = height;
        this.cellWidth_jfield = cellWidth;
        this.cellHeight_jfield = cellHeight;
    }
    

    int distanceSquared(GDGameLayer layer)
    {
        GDPathMotion.Route route = jcast!(GDPathMotion.Route)(this.routes.get(layer));
        if (route is null) {
            return 0;
        }
        double dx = layer.gdObject.X() - route.targetX;
        double dy = layer.gdObject.Y() - route.targetY;
        return jdoubleToInt((dx * dx + dy * dy));
    }
    

    bool moving(GDGameLayer layer)
    {
        return this.found(layer) && this.speed(layer) > 0.0;
    }
    

    bool reached(GDGameLayer layer)
    {
        return !this.routes.containsKey(layer);
    }
    

    void stepNavigation(GDGameLayer layer, GDInstructionState state, string behavior, long elapsed, double speed, double acceleration, bool rotate, double rotation, double offset, string prefix, int directions, double directionOffset)
    {
        if (!state.enabled(layer, behavior)) {
            this.routes.remove(layer);
            return;
        }
        int width = Math.max(1, this.cellWidth_jfield);
        int height = Math.max(1, this.cellHeight_jfield);
        this.step(layer, elapsed, width, height, true, speed, acceleration, rotate, rotation, offset, 0, this.originX, this.originY);
        if (!this.moving(layer) || directions <= 0 || jstring_isEmpty(prefix)) {
            return;
        }
        GDPathMotion.Route route = jcast!(GDPathMotion.Route)(this.routes.get(layer));
        double angle = route.heading - directionOffset;
        int direction = Math.floorMod(jprim!(int)(Math.round(angle * cast(double) (directions) / 360.0)), directions);
        string animation = layer.gdObject.getAnimation(jstr(prefix) ~ jstr(direction));
        if (layer.gdObject.setAnimation(animation)) {
            layer.resetAnimation();
        }
    }
    

    void clear()
    {
        this.provider = GDPathMotion.GRID;
        this.navigationCells = "";
        this.obstacles_jfield.clear();
        this.speedLimits.clear();
        this.grids.clear();
        this.routes.clear();
    }
    

    void beginFrame()
    {
        this.obstacles_jfield.clear();
    }
    

    void obstacles(BasicArrayList objects, bool blocked, double cost)
    {
        this.obstacles_jfield.add(new GDPathMotion.Obstacle(objects, (blocked ? -1 : Math.max(1, cost))));
    }
    

    void destination(GDGameLayer layer, int x, int y)
    {
        GDPathMotion.Route previous = jcast!(GDPathMotion.Route)(this.routes.get(layer));
        if (previous !is null && previous.targetX == x && previous.targetY == y) {
            previous.failedRefresh = false;
            return;
        }
        GDPathMotion.Route route = new GDPathMotion.Route(layer.gdObject, x, y);
        if (previous !is null && Math.round(previous.x) == layer.gdObject.X() && Math.round(previous.y) == layer.gdObject.Y()) {
            route.x = previous.x;
            route.y = previous.y;
            route.speed = previous.speed;
            route.angle_jfield = previous.angle_jfield;
            route.heading = previous.heading;
        }
        this.routes.put(layer, route);
        int[] grid = jarrayOf!(int[])(this.grids.get(layer));
        if (grid !is null) {
            this.plan(route, layer, grid[0], grid[1], grid[2] != 0, grid[3], grid[4], grid[5]);
            if (route.points.isEmpty() && previous !is null && previous.next < previous.points.size() && Math.round(previous.x) == layer.gdObject.X() && Math.round(previous.y) == layer.gdObject.Y()) {
                previous.failedRefresh = true;
                this.routes.put(layer, previous);
            }
        }
    }
    

    private double cellCost(double[] costs, int index, int x, int y, int borderX, int borderY)
    {
        if (costs[index] == 0.0) {
            costs[index] = this.cost(x, y, borderX, borderY);
        }
        return costs[index];
    }
    

    private double cost(int x, int y, int borderX, int borderY)
    {
        if (!jstring_isEmpty(this.navigationCells)) {
            int col = Math.floorDiv(x - this.originX, this.cellWidth_jfield);
            int row = Math.floorDiv(y - this.originY, this.cellHeight_jfield);
            if (col < 0 || row < 0 || col >= this.columns || row >= this.rows) {
                return cast(double) (-1);
            }
            return cast(double) ((jstring_charAt(this.navigationCells, row * this.columns + col) == cast(wchar) '1' ? -1 : 1));
        }
        double rate = 1.0;
        foreach (GDPathMotion.Obstacle set; jiterableOf!(GDPathMotion.Obstacle)(this.obstacles_jfield)) {
            for (int i = 0; i < set.objects.size(); i++) {
                GDGameLayer obstacle = jcast!(GDGameLayer)(set.objects.get(i));
                if (obstacle.isDestroyed()) {
                    continue;
                }
                GDObject obj = obstacle.gdObject;
                if (x >= obj.X() - borderX && x < obj.X() + obj.width_jfield + borderX && y >= obj.Y() - borderY && y < obj.Y() + obj.height_jfield + borderY) {
                    if (set.cost < 0) {
                        return cast(double) (-1);
                    }
                    rate = Math.max(rate, set.cost);
                }
            }
        }
        return rate;
    }
    

    private void plan(GDPathMotion.Route route, GDGameLayer layer, int width, int height, bool diagonal, int border, int offsetX, int offsetY)
    {
        route.pending = false;
        GDObject obj = layer.gdObject;
        if (this.provider !is GDPathMotion.GRID) {
            this.findRoute(obj.X(), obj.Y(), route.targetX, route.targetY, route.points);
            return;
        }
        int halfWidth = (layer.hasPathOrigin() || !jstring_isEmpty(this.navigationCells) ? 0 : obj.width_jfield / 2);
        int halfHeight = (layer.hasPathOrigin() || !jstring_isEmpty(this.navigationCells) ? 0 : obj.height_jfield / 2);
        int borderX = halfWidth + border;
        int borderY = halfHeight + border;
        int sx = Math.floorDiv(obj.X() + halfWidth - offsetX, width);
        int sy = Math.floorDiv(obj.Y() + halfHeight - offsetY, height);
        int tx = Math.floorDiv(route.targetX + halfWidth - offsetX, width);
        int ty = Math.floorDiv(route.targetY + halfHeight - offsetY, height);
        if ((sx != tx || sy != ty) && this.cost(offsetX + tx * width + width / 2, offsetY + ty * height + height / 2, borderX, borderY) < 0.0) {
            return;
        }
        int left = Math.min(sx, tx) - 32;
        int top = Math.min(sy, ty) - 32;
        int cols = Math.abs(tx - sx) + 65;
        int rows = Math.abs(ty - sy) + 65;
        if (cols < 1 || rows < 1 || cast(long) (cols) * cast(long) (rows) > 1000000L) {
            return;
        }
        int size = cols * rows;
        int start = (sy - top) * cols + sx - left;
        int end = (ty - top) * cols + tx - left;
        double[] distances = jnewArray!(double[])(size);
        double[] costs = jnewArray!(double[])(size);
        int[] parent = jnewArray!(int[])(size);
        bool[] visited = jnewArray!(bool[])(size);
        PriorityQueue queue = new PriorityQueue();
        queue.add(new GDPathMotion.Node(start, 0));
        while (!queue.isEmpty()) {
            int id = (jcast!(GDPathMotion.Node)(queue.remove())).id;
            if (visited[id]) {
                continue;
            }
            visited[id] = true;
            if (id == end) {
                break;
            }
            int x = jrem(id, cols);
            int y = jdiv(id, cols);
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
                    double d = distances[id] + Math.hypot(dx * width, dy * height) * cost;
                    if (distances[next] != 0.0 && distances[next] <= d) {
                        continue;
                    }
                    distances[next] = d;
                    parent[next] = id;
                    queue.add(new GDPathMotion.Node(next, d + Math.hypot((tx - x - dx - left) * width, (ty - y - dy - top) * height)));
                }
            }
        }
        if (!visited[end]) {
            return;
        }
        route.points.add(jboxAny(jtyped(cast(int[])[route.targetX, route.targetY])));
        if (end != start) {
            for (int v = parent[end]; v != start; v = parent[v]) {
                route.points.add(jboxAny(jtyped(cast(int[])[offsetX + (jrem(v, cols) + left) * width + width / 2 - halfWidth, offsetY + (jdiv(v, cols) + top) * height + height / 2 - halfHeight])));
            }
        }
        Collections.reverse(route.points);
    }
    

    void findRoute(int x, int y, int tx, int ty, ArrayList points)
    {
        if (!this.traversable(x, y) || !this.traversable(tx, ty)) {
            return;
        }
        float[] path = this.provider.findPath(Math.floorDiv(x - this.originX, this.cellWidth_jfield) + 0.5f, Math.floorDiv(y - this.originY, this.cellHeight_jfield) + 0.5f, Math.floorDiv(tx - this.originX, this.cellWidth_jfield) + 0.5f, Math.floorDiv(ty - this.originY, this.cellHeight_jfield) + 0.5f);
        if (cast(int) path.length == 0) {
            return;
        }
        for (int i = 3; i < cast(int) path.length - 3; i += 3) {
            points.add(jboxAny(jtyped(cast(int[])[this.originX + Math.round(path[i] * cast(float) (this.cellWidth_jfield)), this.originY + Math.round(path[i + 1] * cast(float) (this.cellHeight_jfield))])));
        }
        points.add(jboxAny(jtyped(cast(int[])[tx, ty])));
    }
    

    void step(GDGameLayer layer, long milliseconds, int cellWidth, int cellHeight, bool diagonal, double speed, double acceleration, bool rotate, double rotationSpeed, double offset, int border, int offsetX, int offsetY)
    {
        GDPathMotion.Route route = jcast!(GDPathMotion.Route)(this.routes.get(layer));
        if (!this.grids.containsKey(layer)) {
            this.grids.put(layer, jboxAny(jtyped(cast(int[])[Math.max(1, cellWidth), Math.max(1, cellHeight), (diagonal ? 1 : 0), border, offsetX, offsetY])));
        }
        if (route is null || milliseconds <= 0L) {
            return;
        }
        GDObject obj = layer.gdObject;
        if (route.pending) {
            this.plan(route, layer, Math.max(1, cellWidth), Math.max(1, cellHeight), diagonal, border, offsetX, offsetY);
        }
        double seconds = cast(double) (milliseconds) * 0.001;
        double limitSpeed = (jcast!(Double)(this.speedLimits.getOrDefault(layer, Double.valueOf(speed)))).doubleValue();
        route.speed = (acceleration > 0.0 ? Math.min(limitSpeed, route.speed + acceleration * seconds) : limitSpeed);
        double remaining = route.speed * seconds;
        while (route.next < route.points.size() && remaining > 0.0) {
            int[] point = jarrayOf!(int[])(route.points.get(route.next));
            double dx = point[0] - route.x;
            double dy = point[1] - route.y;
            double distance = Math.hypot(dx, dy);
            if (distance > 0.0) {
                route.heading = Math.toDegrees(Math.atan2(dy, dx));
            }
            if (rotate && distance > 0.0) {
                double turn = Math.IEEEremainder(route.heading + offset - route.angle_jfield, 360);
                double limit = rotationSpeed * seconds;
                jop!"+"(route.angle_jfield, Math.max(-limit, Math.min(turn, limit)));
                obj.setAngle(jprim!(short)(Math.round(route.angle_jfield)), layer);
            }
            if (distance <= remaining) {
                route.x = point[0];
                route.y = point[1];
                remaining -= distance;
                route.next++;
            } else {
                jop!"+"(route.x, dx * remaining / distance);
                jop!"+"(route.y, dy * remaining / distance);
                break;
            }
        }
        if (!route.points.isEmpty()) {
            obj.setX(jprim!(int)(Math.round(route.x)));
            obj.setY(jprim!(int)(Math.round(route.y)));
            layer.updatePosition();
        }
        if (route.next >= route.points.size()) {
            this.routes.remove(layer);
        }
    }

    //Optional mesh providers work in grid units and return XYZ triples with both endpoints.
    interface Navigation : JObject
    {
        float[] findPath(float startX, float startY, float endX, float endY);
    }

    interface NavigationFactory : JObject
    {
        GDPathMotion.Navigation bake(string cells, int columns, int rows);
    }

    //No mesh provider: the cells are searched here.
    static final class GridNavigation : JObjectBase, GDPathMotion.Navigation
    {
        

        float[] findPath(float startX, float startY, float endX, float endY)
        {
            return jnewArray!(float[])(0);
        }
    }

    static final class GridNavigationFactory : JObjectBase, GDPathMotion.NavigationFactory
    {
        

        GDPathMotion.Navigation bake(string cells, int columns, int rows)
        {
            return GDPathMotion.GRID;
        }
    }

    static final class Obstacle : JObjectBase
    {
        BasicArrayList objects; alias objects_jfield = objects;
        double cost = 0; alias cost_jfield = cost;
        

        this(BasicArrayList objects, double cost)
        {
            this.objects = objects;
            this.cost = cost;
        }
    }

    static final class Node : JObjectBase, Comparable
    {
        int id; alias id_jfield = id;
        double score = 0; alias score_jfield = score;
        

        this(int id, double score)
        {
            this.id = id;
            this.score_jfield = score;
        }
        

        int compareTo(GDPathMotion.Node other)
        {
            return Double.compare(this.score_jfield, other.score_jfield);
        }

        int compareTo(JObject other) { return this.compareTo(jcast!(GDPathMotion.Node)(other)); }
    }

    static final class Route : JObjectBase
    {
        ArrayList points; alias points_jfield = points;
        double x = 0; alias x_jfield = x;
        double y = 0; alias y_jfield = y;
        double speed = 0; alias speed_jfield = speed;
        double angle = 0; alias angle_jfield = angle;
        double heading = 0; alias heading_jfield = heading;
        int targetX; alias targetX_jfield = targetX;
        int targetY; alias targetY_jfield = targetY;
        int next; alias next_jfield = next;
        bool pending = true; alias pending_jfield = pending;
        bool failedRefresh; alias failedRefresh_jfield = failedRefresh;

    // Java field initializers and instance initializer blocks run after the super constructor
    private void jfields_Route()
    {
        this.points = new ArrayList();
    }
        

        this(GDObject anyType, int x, int y)
        {
            this.jfields_Route();
            this.x = cast(double) (anyType.X());
            this.y = cast(double) (anyType.Y());
            this.angle_jfield = cast(double) (anyType.Angle());
            this.targetX = x;
            this.targetY = y;
        }
    }
}

