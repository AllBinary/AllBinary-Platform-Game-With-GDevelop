// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Cell paths with rectangular obstacle costs, in layer coordinates. 
class GDPathMotion : JObjectBase
{
    GDPathMotion_Navigation@ provider_GDPathMotion;
    ArrayList@ obstacles_GDPathMotion;
    WeakHashMap@ speedLimits_GDPathMotion;
    WeakHashMap@ grids_GDPathMotion;
    WeakHashMap@ routes_GDPathMotion;
    string navigationCells_GDPathMotion;
    int originX_GDPathMotion;
    int originY_GDPathMotion;
    int columns_GDPathMotion;
    int rows_GDPathMotion;
    int cellWidth_GDPathMotion;
    int cellHeight_GDPathMotion;
    string navigationObstacles_GDPathMotion;

    // Java field initializers run after the super constructor
    void jfields_GDPathMotion()
    {
    @this.provider_GDPathMotion = GDPathMotion::GRID;
    @this.obstacles_GDPathMotion = ArrayList().jinit_ArrayList();
    @this.speedLimits_GDPathMotion = WeakHashMap().jinit_WeakHashMap();
    @this.grids_GDPathMotion = WeakHashMap().jinit_WeakHashMap();
    @this.routes_GDPathMotion = WeakHashMap().jinit_WeakHashMap();
    this.navigationCells_GDPathMotion = "";
    
    
    
    
    
    
    this.navigationObstacles_GDPathMotion = "";
    }

    GDPathMotion@ jinit_GDPathMotion()
    {
        this.jfields_GDPathMotion();
        return this;
    }
    

    bool movingAround(GDGameLayer@ layer, double angle, double tolerance)
    {
        GDPathMotion_Route@ route = cast<GDPathMotion_Route>(this.routes_GDPathMotion.get(layer));
        return route !is null && 0 < route.speed && Math::abs(Math::IEEEremainder(route.heading - angle, 360)) <= tolerance;
    }
    

    double speed(GDGameLayer@ layer)
    {
        GDPathMotion_Route@ route = cast<GDPathMotion_Route>(this.routes_GDPathMotion.get(layer));
        return (route is null ? 0.0 : route.speed);
    }
    

    bool found(GDGameLayer@ layer)
    {
        GDPathMotion_Route@ route = cast<GDPathMotion_Route>(this.routes_GDPathMotion.get(layer));
        return route !is null && !route.pending && !route.failedRefresh && !route.points.isEmpty();
    }
    

    void paint(GDGameLayer@ layer, Graphics@ graphics, int x, int y)
    {
        GDPathMotion_Route@ route = cast<GDPathMotion_Route>(this.routes_GDPathMotion.get(layer));
        if (route is null || route.pending) {
            return;
        }
        int previous = graphics.getColor();
        graphics.setColor(int(0x4a4a4a));
        int startX = x + layer.gdObject.width / 2;
        int startY = y + layer.gdObject.height / 2;
        for (int index = route.next; index < route.points.size(); index++) {
            int[]@ node = jarrayOf_Int(route.points.get(index));
            int nextX = x + node[0] - layer.gdObject.X() + layer.gdObject.width / 2;
            int nextY = y + node[1] - layer.gdObject.Y() + layer.gdObject.height / 2;
            graphics.drawLine(startX, startY, nextX, nextY);
            graphics.drawLine(startX, startY + 1, nextX, nextY + 1);
            startX = nextX;
            startY = nextY;
        }
        graphics.setColor(previous);
    }
    

    double limit(GDGameLayer@ layer)
    {
        return (cast<JDouble>(this.speedLimits_GDPathMotion.getOrDefault(layer, Double::valueOf(0.0)))).doubleValue();
    }
    

    void setSpeedLimit(GDGameLayer@ layer, double limit)
    {
        this.speedLimits_GDPathMotion.put(layer, Double::valueOf(Math::max(0, limit)));
    }
    

    bool containsObstacle(GDGameLayer@ obstacle)
    {
        return !this.navigationCells_GDPathMotion.isEmpty() && String::contains(this.navigationObstacles_GDPathMotion, "|" + obstacle.gdObject.name + "|");
    }
    

    bool traversable(int x, int y)
    {
        return 0.0 < this.cost(x, y, 0, 0);
    }
    

    void setNavigation(string cells, int x, int y, int width, int height, int cellWidth, int cellHeight, string obstacles)
    {
        if (this.columns_GDPathMotion == width && this.rows_GDPathMotion == height && this.originX_GDPathMotion == x && this.originY_GDPathMotion == y && this.cellWidth_GDPathMotion == cellWidth && this.cellHeight_GDPathMotion == cellHeight && (this.navigationCells_GDPathMotion == cells) && (this.navigationObstacles_GDPathMotion == obstacles)) {
            return;
        }
        if (int(cells.length()) != width * height || cellWidth < 1 || cellHeight < 1) {
            jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Invalid scene navigation dimensions"));
        }
        @this.provider_GDPathMotion = GDPathMotion::factory.bake(cells, width, height);
        this.navigationCells_GDPathMotion = cells;
        this.navigationObstacles_GDPathMotion = obstacles;
        this.originX_GDPathMotion = x;
        this.originY_GDPathMotion = y;
        this.columns_GDPathMotion = width;
        this.rows_GDPathMotion = height;
        this.cellWidth_GDPathMotion = cellWidth;
        this.cellHeight_GDPathMotion = cellHeight;
    }
    

    int distanceSquared(GDGameLayer@ layer)
    {
        GDPathMotion_Route@ route = cast<GDPathMotion_Route>(this.routes_GDPathMotion.get(layer));
        if (route is null) {
            return 0;
        }
        double dx = layer.gdObject.X() - route.targetX;
        double dy = layer.gdObject.Y() - route.targetY;
        return int(jdoubleToInt((dx * dx + dy * dy)));
    }
    

    bool moving(GDGameLayer@ layer)
    {
        return this.found(layer) && 0.0 < this.speed(layer);
    }
    

    bool reached(GDGameLayer@ layer)
    {
        return !this.routes_GDPathMotion.containsKey(layer);
    }
    

    void stepNavigation(GDGameLayer@ layer, GDInstructionState@ state, string behavior, int64 elapsed, double speed, double acceleration, bool rotate, double rotation, double offset, string prefix, int directions, double directionOffset)
    {
        if (!state.enabled(layer, behavior)) {
            this.routes_GDPathMotion.remove(layer);
            return;
        }
        int width = Math::max(1, this.cellWidth_GDPathMotion);
        int height = Math::max(1, this.cellHeight_GDPathMotion);
        this.step(layer, elapsed, width, height, true, speed, acceleration, rotate, rotation, offset, 0, this.originX_GDPathMotion, this.originY_GDPathMotion);
        if (!this.moving(layer) || directions <= 0 || prefix.isEmpty()) {
            return;
        }
        GDPathMotion_Route@ route = cast<GDPathMotion_Route>(this.routes_GDPathMotion.get(layer));
        double angle = route.heading - directionOffset;
        int direction = Math::floorMod(int(Math::round(angle * double(directions) / 360.0)), directions);
        string animation = layer.gdObject.getAnimation(prefix + jstr(direction));
        if (layer.gdObject.setAnimation(animation)) {
            layer.resetAnimation();
        }
    }
    

    void clear()
    {
        @this.provider_GDPathMotion = GDPathMotion::GRID;
        this.navigationCells_GDPathMotion = "";
        this.obstacles_GDPathMotion.clear();
        this.speedLimits_GDPathMotion.clear();
        this.grids_GDPathMotion.clear();
        this.routes_GDPathMotion.clear();
    }
    

    void beginFrame()
    {
        this.obstacles_GDPathMotion.clear();
    }
    

    void obstacles(BasicArrayList@ objects, bool blocked, double cost)
    {
        this.obstacles_GDPathMotion.add(GDPathMotion_Obstacle().jinit_GDPathMotion_Obstacle(objects, (blocked ? -1 : Math::max(1, cost))));
    }
    

    void destination(GDGameLayer@ layer, int x, int y)
    {
        GDPathMotion_Route@ previous = cast<GDPathMotion_Route>(this.routes_GDPathMotion.get(layer));
        if (previous !is null && previous.targetX == x && previous.targetY == y) {
            previous.failedRefresh = false;
            return;
        }
        GDPathMotion_Route@ route = GDPathMotion_Route().jinit_GDPathMotion_Route(layer.gdObject, x, y);
        if (previous !is null && Math::round(previous.x) == layer.gdObject.X() && Math::round(previous.y) == layer.gdObject.Y()) {
            route.x = previous.x;
            route.y = previous.y;
            route.speed = previous.speed;
            route.angle = previous.angle;
            route.heading = previous.heading;
        }
        this.routes_GDPathMotion.put(layer, route);
        int[]@ grid = jarrayOf_Int(this.grids_GDPathMotion.get(layer));
        if (grid !is null) {
            this.plan(route, layer, grid[0], grid[1], grid[2] != 0, grid[3], grid[4], grid[5]);
            if (route.points.isEmpty() && previous !is null && previous.next < previous.points.size() && Math::round(previous.x) == layer.gdObject.X() && Math::round(previous.y) == layer.gdObject.Y()) {
                previous.failedRefresh = true;
                this.routes_GDPathMotion.put(layer, previous);
            }
        }
    }
    

    double cellCost(double[]@ costs, int index, int x, int y, int borderX, int borderY)
    {
        if (costs[index] == 0.0) {
            costs[index] = this.cost(x, y, borderX, borderY);
        }
        return costs[index];
    }
    

    double cost(int x, int y, int borderX, int borderY)
    {
        if (!this.navigationCells_GDPathMotion.isEmpty()) {
            int col = Math::floorDiv(x - this.originX_GDPathMotion, this.cellWidth_GDPathMotion);
            int row = Math::floorDiv(y - this.originY_GDPathMotion, this.cellHeight_GDPathMotion);
            if (col < 0 || row < 0 || col >= this.columns_GDPathMotion || row >= this.rows_GDPathMotion) {
                return double(-1);
            }
            return double((String::charAt(this.navigationCells_GDPathMotion, row * this.columns_GDPathMotion + col) == uint16('1') ? -1 : 1));
        }
        double rate = 1.0;
        { Iterator@ jeach0 = this.obstacles_GDPathMotion.iterator(); while (jeach0.hasNext()) {
            GDPathMotion_Obstacle@ set = cast<GDPathMotion_Obstacle>(jeach0.next());
            for (int i = 0; i < set.objects.size(); i++) {
                GDGameLayer@ obstacle = cast<GDGameLayer>(set.objects.get(i));
                if (obstacle.isDestroyed()) {
                    continue;
                }
                GDObject@ obj = obstacle.gdObject;
                if (x >= obj.X() - borderX && x < obj.X() + obj.width + borderX && y >= obj.Y() - borderY && y < obj.Y() + obj.height + borderY) {
                    if (set.cost < 0) {
                        return double(-1);
                    }
                    rate = Math::max(rate, set.cost);
                }
            }
        } }
        return rate;
    }
    

    void plan(GDPathMotion_Route@ route, GDGameLayer@ layer, int width, int height, bool diagonal, int border, int offsetX, int offsetY)
    {
        route.pending = false;
        GDObject@ obj = layer.gdObject;
        if (this.provider_GDPathMotion !is GDPathMotion::GRID) {
            this.findRoute(obj.X(), obj.Y(), route.targetX, route.targetY, route.points);
            return;
        }
        int halfWidth = (layer.hasPathOrigin() || !this.navigationCells_GDPathMotion.isEmpty() ? 0 : obj.width / 2);
        int halfHeight = (layer.hasPathOrigin() || !this.navigationCells_GDPathMotion.isEmpty() ? 0 : obj.height / 2);
        int borderX = halfWidth + border;
        int borderY = halfHeight + border;
        int sx = Math::floorDiv(obj.X() + halfWidth - offsetX, width);
        int sy = Math::floorDiv(obj.Y() + halfHeight - offsetY, height);
        int tx = Math::floorDiv(route.targetX + halfWidth - offsetX, width);
        int ty = Math::floorDiv(route.targetY + halfHeight - offsetY, height);
        if ((sx != tx || sy != ty) && this.cost(offsetX + tx * width + width / 2, offsetY + ty * height + height / 2, borderX, borderY) < 0.0) {
            return;
        }
        int left = Math::min(sx, tx) - 32;
        int top = Math::min(sy, ty) - 32;
        int cols = Math::abs(tx - sx) + 65;
        int rows = Math::abs(ty - sy) + 65;
        if (cols < 1 || rows < 1 || int64(cols) * int64(rows) > 1000000) {
            return;
        }
        int size = cols * rows;
        int start = (sy - top) * cols + sx - left;
        int end = (ty - top) * cols + tx - left;
        double[]@ distances = array<double>(size);
        double[]@ costs = array<double>(size);
        int[]@ parent = array<int>(size);
        bool[]@ visited = array<bool>(size);
        PriorityQueue@ queue = PriorityQueue().jinit_PriorityQueue();
        queue.add(GDPathMotion_Node().jinit_GDPathMotion_Node(start, 0));
        while (!queue.isEmpty()) {
            int id = (cast<GDPathMotion_Node>(queue.remove())).id;
            if (visited[id]) {
                continue;
            }
            visited[id] = true;
            if (id == end) {
                break;
            }
            int x = (cols == -1 ? jrem(cols, id) : id % cols);
            int y = (cols == -1 ? jdiv(cols, id) : id / cols);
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
                    double d = distances[id] + Math::hypot(dx * width, dy * height) * cost;
                    if (distances[next] != 0.0 && distances[next] <= d) {
                        continue;
                    }
                    distances[next] = d;
                    parent[next] = id;
                    queue.add(GDPathMotion_Node().jinit_GDPathMotion_Node(next, d + Math::hypot((tx - x - dx - left) * width, (ty - y - dy - top) * height)));
                }
            }
        }
        if (!visited[end]) {
            return;
        }
        route.points.add(jbox(array<int> = {route.targetX, route.targetY}));
        if (end != start) {
            for (int v = parent[end]; v != start; v = parent[v]) {
                route.points.add(jbox(array<int> = {offsetX + ((cols == -1 ? jrem(cols, v) : v % cols) + left) * width + width / 2 - halfWidth, offsetY + ((cols == -1 ? jdiv(cols, v) : v / cols) + top) * height + height / 2 - halfHeight}));
            }
        }
        Collections::reverse(route.points);
    }
    

    void findRoute(int x, int y, int tx, int ty, ArrayList@ points)
    {
        if (!this.traversable(x, y) || !this.traversable(tx, ty)) {
            return;
        }
        auto jo1 = Math::floorDiv(x - this.originX_GDPathMotion, this.cellWidth_GDPathMotion) + 0.5f; auto jo2 = Math::floorDiv(y - this.originY_GDPathMotion, this.cellHeight_GDPathMotion) + 0.5f; auto jo3 = Math::floorDiv(tx - this.originX_GDPathMotion, this.cellWidth_GDPathMotion) + 0.5f; float[]@ path = this.provider_GDPathMotion.findPath(jo1, jo2, jo3, Math::floorDiv(ty - this.originY_GDPathMotion, this.cellHeight_GDPathMotion) + 0.5f);
        if (int(path.length()) == 0) {
            return;
        }
        for (int i = 3; i < int(path.length()) - 3; i += 3) {
            points.add(jbox(array<int> = {this.originX_GDPathMotion + Math::round(path[i] * float(this.cellWidth_GDPathMotion)), this.originY_GDPathMotion + Math::round(path[i + 1] * float(this.cellHeight_GDPathMotion))}));
        }
        points.add(jbox(array<int> = {tx, ty}));
    }
    

    void step(GDGameLayer@ layer, int64 milliseconds, int cellWidth, int cellHeight, bool diagonal, double speed, double acceleration, bool rotate, double rotationSpeed, double offset, int border, int offsetX, int offsetY)
    {
        GDPathMotion_Route@ route = cast<GDPathMotion_Route>(this.routes_GDPathMotion.get(layer));
        if (!this.grids_GDPathMotion.containsKey(layer)) {
            this.grids_GDPathMotion.put(layer, jbox(array<int> = {Math::max(1, cellWidth), Math::max(1, cellHeight), (diagonal ? 1 : 0), border, offsetX, offsetY}));
        }
        if (route is null || milliseconds <= 0) {
            return;
        }
        GDObject@ obj = layer.gdObject;
        if (route.pending) {
            auto jo4 = Math::max(1, cellWidth); this.plan(route, layer, jo4, Math::max(1, cellHeight), diagonal, border, offsetX, offsetY);
        }
        double seconds = double(milliseconds) * (4611686018427388.0 / 1125899906842624.0 / 4096.0);
        double limitSpeed = (cast<JDouble>(this.speedLimits_GDPathMotion.getOrDefault(layer, Double::valueOf(speed)))).doubleValue();
        route.speed = (0.0 < acceleration ? Math::min(limitSpeed, route.speed + acceleration * seconds) : limitSpeed);
        double remaining = route.speed * seconds;
        while (route.next < route.points.size() && 0.0 < remaining) {
            int[]@ point = jarrayOf_Int(route.points.get(route.next));
            double dx = point[0] - route.x;
            double dy = point[1] - route.y;
            double distance = Math::hypot(dx, dy);
            if (0.0 < distance) {
                route.heading = Math::toDegrees(Math::atan2(dy, dx));
            }
            if (rotate && 0.0 < distance) {
                double turn = Math::IEEEremainder(route.heading + offset - route.angle, 360);
                double limit = rotationSpeed * seconds;
                route.angle += Math::max(-limit, Math::min(turn, limit));
                obj.setAngle(int16(Math::round(route.angle)), layer);
            }
            if (distance <= remaining) {
                route.x = point[0];
                route.y = point[1];
                remaining -= distance;
                route.next++;
            } else {
                route.x += (distance == 0 ? jdiv(distance, dx * remaining) : dx * remaining / distance);
                route.y += (distance == 0 ? jdiv(distance, dy * remaining) : dy * remaining / distance);
                break;
            }
        }
        if (!route.points.isEmpty()) {
            obj.setX(int(Math::round(route.x)));
            obj.setY(int(Math::round(route.y)));
            layer.updatePosition();
        }
        if (route.next >= route.points.size()) {
            this.routes_GDPathMotion.remove(layer);
        }
    }
}

namespace GDPathMotion
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_GRID = GDPathMotion_GridNavigation().jinit_GDPathMotion_GridNavigation();
        @jcell_factory = GDPathMotion_GridNavigationFactory().jinit_GDPathMotion_GridNavigationFactory();
        @jcell_EMPTY = GDPathMotion().jinit_GDPathMotion();
    }

    GDPathMotion_Navigation@ jcell_GRID;
    GDPathMotion_Navigation@ get_GRID() property { jclinit(); return jcell_GRID; }
    void set_GRID(GDPathMotion_Navigation@ value) property { jclinit(); @jcell_GRID = value; }

    GDPathMotion_NavigationFactory@ jcell_factory;
    GDPathMotion_NavigationFactory@ get_factory() property { jclinit(); return jcell_factory; }
    void set_factory(GDPathMotion_NavigationFactory@ value) property { jclinit(); @jcell_factory = value; }

    GDPathMotion@ jcell_EMPTY;
    GDPathMotion@ get_EMPTY() property { jclinit(); return jcell_EMPTY; }
    void set_EMPTY(GDPathMotion@ value) property { jclinit(); @jcell_EMPTY = value; }
    

    void registerNavigation(GDPathMotion_NavigationFactory@ factory)
    {
        @GDPathMotion::factory = factory;
    }
}

// Optional mesh providers work in grid units and return XYZ triples with both endpoints. 
interface GDPathMotion_Navigation : JObject
{
        float[]@ findPath(float startX, float startY, float endX, float endY);
}

interface GDPathMotion_NavigationFactory : JObject
{
        GDPathMotion_Navigation@ bake(string cells, int columns, int rows);
}

// No mesh provider: the cells are searched here. 
class GDPathMotion_GridNavigation : JObjectBase, GDPathMotion_Navigation
{

    GDPathMotion_GridNavigation@ jinit_GDPathMotion_GridNavigation()
    {
        return this;
    }
        

        float[]@ findPath(float startX, float startY, float endX, float endY)
        {
            return array<float>(0);
        }
}

class GDPathMotion_GridNavigationFactory : JObjectBase, GDPathMotion_NavigationFactory
{

    GDPathMotion_GridNavigationFactory@ jinit_GDPathMotion_GridNavigationFactory()
    {
        return this;
    }
        

        GDPathMotion_Navigation@ bake(string cells, int columns, int rows)
        {
            return GDPathMotion::GRID;
        }
}

class GDPathMotion_Obstacle : JObjectBase
{
    BasicArrayList@ objects;
    double cost;
        

        GDPathMotion_Obstacle@ jinit_GDPathMotion_Obstacle(BasicArrayList@ objects, double cost)
        {
            @this.objects = objects;
            this.cost = cost;
            return this;
        }
}

class GDPathMotion_Node : JObjectBase, Comparable
{
    int id;
    double score;
        

        GDPathMotion_Node@ jinit_GDPathMotion_Node(int id, double score)
        {
            this.id = id;
            this.score = score;
            return this;
        }
        

        int compareTo(GDPathMotion_Node@ other)
        {
            return Double::compare(this.score, other.score);
        }

    // Comparable bridge
    int compareTo(JObject@ jother)
    {
        return this.compareTo(cast<GDPathMotion_Node>(jother));
    }
}

class GDPathMotion_Route : JObjectBase
{
    ArrayList@ points;
    double x;
    double y;
    double speed;
    double angle;
    double heading;
    int targetX;
    int targetY;
    int next;
    bool pending;
    bool failedRefresh;

    // Java field initializers run after the super constructor
    void jfields_GDPathMotion_Route()
    {
        @this.points = ArrayList().jinit_ArrayList();
        
        
        
        
        
        
        
        
        this.pending = true;
        
    }
        

        GDPathMotion_Route@ jinit_GDPathMotion_Route(GDObject@ anyType, int x, int y)
        {
            this.jfields_GDPathMotion_Route();
            this.x = double(anyType.X());
            this.y = double(anyType.Y());
            this.angle = double(anyType.Angle());
            this.targetX = x;
            this.targetY = y;
            return this;
        }
}

