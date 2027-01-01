// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Cell paths with rectangular obstacle costs, in layer coordinates. 
::GDPathMotion <- class(::JObject) {
    static jclassname = "GDPathMotion";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDPathMotion"];
    provider = null;
    obstacles = null;
    speedLimits = null;
    grids = null;
    routes = null;
    navigationCells = null;
    originX = 0;
    originY = 0;
    columns = 0;
    rows = 0;
    cellWidth = 0;
    cellHeight = 0;
    navigationObstacles = null;

    function initFields_GDPathMotion() {
        this.provider = ::GDPathMotion.staticGet_GRID();
        this.obstacles = ::ArrayList().jinit_ArrayList_0();
        this.speedLimits = ::WeakHashMap().jinit_WeakHashMap_0();
        this.grids = ::WeakHashMap().jinit_WeakHashMap_0();
        this.routes = ::WeakHashMap().jinit_WeakHashMap_0();
        this.navigationCells = "";
        ;
        ;
        ;
        ;
        ;
        ;
        this.navigationObstacles = "";
    }

    function jinit_GDPathMotion_0() {
        if (::GDPathMotion.jclinitstate[0] != 3) ::jclinit(::GDPathMotion);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDPathMotion();
        return this;
    }
    function staticGet_GRID() {
        if (::GDPathMotion.jclinitstate[0] != 3) {
            ::jclinit(::GDPathMotion);
            if (!("GDPathMotion.GRID" in ::jstatic)) {
                ::jstatic["GDPathMotion.GRID"] <- null;
                ::jstatic["GDPathMotion.GRID"] <- ::GDPathMotion_GridNavigation().jinit_GDPathMotion_GridNavigation_0();
            }
        }
        return ::jstatic["GDPathMotion.GRID"];
    }
    function staticSet_GRID(value) {
        if (::GDPathMotion.jclinitstate[0] != 3) ::jclinit(::GDPathMotion);
        ::jstatic["GDPathMotion.GRID"] <- value;
        return value;
    };
    function staticGet_factory() {
        if (::GDPathMotion.jclinitstate[0] != 3) {
            ::jclinit(::GDPathMotion);
            if (!("GDPathMotion.factory" in ::jstatic)) {
                ::jstatic["GDPathMotion.factory"] <- null;
                ::jstatic["GDPathMotion.factory"] <- ::GDPathMotion_GridNavigationFactory().jinit_GDPathMotion_GridNavigationFactory_0();
            }
        }
        return ::jstatic["GDPathMotion.factory"];
    }
    function staticSet_factory(value) {
        if (::GDPathMotion.jclinitstate[0] != 3) ::jclinit(::GDPathMotion);
        ::jstatic["GDPathMotion.factory"] <- value;
        return value;
    };
    function staticGet_EMPTY() {
        if (::GDPathMotion.jclinitstate[0] != 3) {
            ::jclinit(::GDPathMotion);
            if (!("GDPathMotion.EMPTY" in ::jstatic)) {
                ::jstatic["GDPathMotion.EMPTY"] <- null;
                ::jstatic["GDPathMotion.EMPTY"] <- ::GDPathMotion().jinit_GDPathMotion_0();
            }
        }
        return ::jstatic["GDPathMotion.EMPTY"];
    }
    function staticSet_EMPTY(value) {
        if (::GDPathMotion.jclinitstate[0] != 3) ::jclinit(::GDPathMotion);
        ::jstatic["GDPathMotion.EMPTY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDPathMotion, ["GRID", "factory", "EMPTY"]);
    }
    

    function registerNavigation_1(factory) {
        if (::GDPathMotion.jclinitstate[0] != 3) ::jclinit(::GDPathMotion);
        ::GDPathMotion.staticSet_factory(factory);
    }
    

    function movingAround_3(layer, angle, tolerance) {
        local route = this.routes.get_1(layer);
        return (((route != null) && (route.speed > 0)) && (::Math.abs_1(::Math.IEEEremainder_2((route.heading - angle), 360)) <= tolerance));
    }
    

    function speed_1(layer) {
        local route = this.routes.get_1(layer);
        return ((route == null) ? 0.0 : route.speed);
    }
    

    function found_1(layer) {
        local route = this.routes.get_1(layer);
        return ((((route != null) && !route.pending) && !route.failedRefresh) && !::jcall(route.points, "isEmpty_0"));
    }
    

    function paint_4(layer, graphics, x, y) {
        local route = this.routes.get_1(layer);
        if (((route == null) || route.pending)) {
            return;
        }
        local previous = graphics.getColor_0();
        graphics.setColor_1(0x4a4a4a);
        local startX = ::jint(x + (layer.gdObject.width / 2));
        local startY = ::jint(y + (layer.gdObject.height / 2));
        for (local index = route.next; (index < route.points.size_0()); index++) {
            local node = route.points.get_1(index);
            local nextX = ::jint(::jint(::jint(x + node[0]) - layer.gdObject.X_0()) + (layer.gdObject.width / 2));
            local nextY = ::jint(::jint(::jint(y + node[1]) - layer.gdObject.Y_0()) + (layer.gdObject.height / 2));
            graphics.drawLine_4(startX, startY, nextX, nextY);
            graphics.drawLine_4(startX, ::jint(startY + 1), nextX, ::jint(nextY + 1));
            startX = nextX;
            startY = nextY;
        }
        graphics.setColor_1(previous);
    }
    

    function limit_1(layer) {
        return this.speedLimits.getOrDefault_2(layer, 0.0);
    }
    

    function setSpeedLimit_2(layer, limit) {
        this.speedLimits.put_2(layer, ::Math.max_2(0, limit));
    }
    

    function containsObstacle_1(obstacle) {
        return (!::jcall(this.navigationCells, "isEmpty_0") && ::jcall(this.navigationObstacles, "contains_1", (("|" + obstacle.gdObject.name) + "|")));
    }
    

    function traversable_2(x, y) {
        return (this.cost_4(x, y, 0, 0) > 0.0);
    }
    

    function setNavigation_8(cells, x, y, width, height, cellWidth, cellHeight, obstacles) {
        if (((((((((this.columns == width) && (this.rows == height)) && (this.originX == x)) && (this.originY == y)) && (this.cellWidth == cellWidth)) && (this.cellHeight == cellHeight)) && ::jcall(this.navigationCells, "equals_1", cells)) && ::jcall(this.navigationObstacles, "equals_1", obstacles))) {
            return;
        }
        if ((((::jcall(cells, "length_0") != ::jint(width * height)) || (cellWidth < 1)) || (cellHeight < 1))) {
            throw ::IllegalArgumentException().jinit_IllegalArgumentException_1("Invalid scene navigation dimensions");
        }
        this.provider = ::GDPathMotion.staticGet_factory().bake_3(cells, width, height);
        this.navigationCells = cells;
        this.navigationObstacles = obstacles;
        this.originX = x;
        this.originY = y;
        this.columns = width;
        this.rows = height;
        this.cellWidth = cellWidth;
        this.cellHeight = cellHeight;
    }
    

    function distanceSquared_1(layer) {
        local route = this.routes.get_1(layer);
        if ((route == null)) {
            return 0;
        }
        local dx = (layer.gdObject.X_0() - route.targetX);
        local dy = (layer.gdObject.Y_0() - route.targetY);
        return ::jd2i((((dx * dx) + (dy * dy))));
    }
    

    function moving_1(layer) {
        return (this.found_1(layer) && (this.speed_1(layer) > 0.0));
    }
    

    function reached_1(layer) {
        return !this.routes.containsKey_1(layer);
    }
    

    function stepNavigation_12(layer, state, behavior, elapsed, speed, acceleration, rotate, rotation, offset, prefix, directions, directionOffset) {
        if (!state.enabled_2(layer, behavior)) {
            this.routes.remove_1(layer);
            return;
        }
        local width = ::Math.max_2(1, this.cellWidth);
        local height = ::Math.max_2(1, this.cellHeight);
        this.step_13(layer, elapsed, width, height, true, speed, acceleration, rotate, rotation, offset, 0, this.originX, this.originY);
        if (((!this.moving_1(layer) || (directions <= 0)) || ::jcall(prefix, "isEmpty_0"))) {
            return;
        }
        local route = this.routes.get_1(layer);
        local angle = (route.heading - directionOffset);
        local direction = ::Math.floorMod_2(::jint(::Math.round_1(((angle * (directions).tofloat()) / 360.0))), directions);
        local animation = layer.gdObject.getAnimation_1((prefix + ::jstr(direction)));
        if (layer.gdObject.setAnimation_1(animation)) {
            layer.resetAnimation_0();
        }
    }
    

    function clear_0() {
        this.provider = ::GDPathMotion.staticGet_GRID();
        this.navigationCells = "";
        this.obstacles.clear_0();
        this.speedLimits.clear_0();
        this.grids.clear_0();
        this.routes.clear_0();
    }
    

    function beginFrame_0() {
        this.obstacles.clear_0();
    }
    

    function obstacles_3(objects, blocked, cost) {
        this.obstacles.add_1(::GDPathMotion_Obstacle().jinit_GDPathMotion_Obstacle_2(objects, (blocked ? ::jint(-1) : ::Math.max_2(1, cost))));
    }
    

    function destination_3(layer, x, y) {
        local previous = this.routes.get_1(layer);
        if ((((previous != null) && (previous.targetX == x)) && (previous.targetY == y))) {
            previous.failedRefresh = false;
            return;
        }
        local route = ::GDPathMotion_Route().jinit_GDPathMotion_Route_3(layer.gdObject, x, y);
        if ((((previous != null) && (::Math.round_1(previous.x) == layer.gdObject.X_0())) && (::Math.round_1(previous.y) == layer.gdObject.Y_0()))) {
            route.x = previous.x;
            route.y = previous.y;
            route.speed = previous.speed;
            route.angle = previous.angle;
            route.heading = previous.heading;
        }
        this.routes.put_2(layer, route);
        local grid = this.grids.get_1(layer);
        if ((grid != null)) {
            this.plan_8(route, layer, grid[0], grid[1], (grid[2] != 0), grid[3], grid[4], grid[5]);
            if (((((::jcall(route.points, "isEmpty_0") && (previous != null)) && (previous.next < previous.points.size_0())) && (::Math.round_1(previous.x) == layer.gdObject.X_0())) && (::Math.round_1(previous.y) == layer.gdObject.Y_0()))) {
                previous.failedRefresh = true;
                this.routes.put_2(layer, previous);
            }
        }
    }
    

    function cellCost_6(costs, index, x, y, borderX, borderY) {
        if ((costs[index] == 0.0)) {
            costs[index] = this.cost_4(x, y, borderX, borderY);
        }
        return costs[index];
    }
    

    function cost_4(x, y, borderX, borderY) {
        if (!::jcall(this.navigationCells, "isEmpty_0")) {
            local col = ::Math.floorDiv_2(::jint(x - this.originX), this.cellWidth);
            local row = ::Math.floorDiv_2(::jint(y - this.originY), this.cellHeight);
            if (((((col < 0) || (row < 0)) || (col >= this.columns)) || (row >= this.rows))) {
                return (::jint(-1)).tofloat();
            }
            return (((::jcall(this.navigationCells, "charAt_1", ::jint(::jint(row * this.columns) + col)) == '1') ? ::jint(-1) : 1)).tofloat();
        }
        local rate = 1.0;
        foreach (set in ::jforeach(this.obstacles)) {
            for (local i = 0; (i < set.objects.size_0()); i++) {
                local obstacle = set.objects.get_1(i);
                if (obstacle.isDestroyed_0()) {
                    continue;
                }
                local obj = obstacle.gdObject;
                if (((((x >= ::jint(obj.X_0() - borderX)) && (x < ::jint(::jint(obj.X_0() + obj.width) + borderX))) && (y >= ::jint(obj.Y_0() - borderY))) && (y < ::jint(::jint(obj.Y_0() + obj.height) + borderY)))) {
                    if ((set.cost < 0)) {
                        return (::jint(-1)).tofloat();
                    }
                    rate = ::Math.max_2(rate, set.cost);
                }
            }
        }
        return rate;
    }
    

    function plan_8(route, layer, width, height, diagonal, border, offsetX, offsetY) {
        route.pending = false;
        local obj = layer.gdObject;
        if ((this.provider != ::GDPathMotion.staticGet_GRID())) {
            this.findRoute_5(obj.X_0(), obj.Y_0(), route.targetX, route.targetY, route.points);
            return;
        }
        local halfWidth = ((layer.hasPathOrigin_0() || !::jcall(this.navigationCells, "isEmpty_0")) ? 0 : (obj.width / 2));
        local halfHeight = ((layer.hasPathOrigin_0() || !::jcall(this.navigationCells, "isEmpty_0")) ? 0 : (obj.height / 2));
        local borderX = ::jint(halfWidth + border);
        local borderY = ::jint(halfHeight + border);
        local sx = ::Math.floorDiv_2(::jint(::jint(obj.X_0() + halfWidth) - offsetX), width);
        local sy = ::Math.floorDiv_2(::jint(::jint(obj.Y_0() + halfHeight) - offsetY), height);
        local tx = ::Math.floorDiv_2(((route.targetX + halfWidth) - offsetX), width);
        local ty = ::Math.floorDiv_2(((route.targetY + halfHeight) - offsetY), height);
        if (((((sx != tx) || (sy != ty))) && (this.cost_4(::jint(::jint(offsetX + ::jint(tx * width)) + (width / 2)), ::jint(::jint(offsetY + ::jint(ty * height)) + (height / 2)), borderX, borderY) < 0.0))) {
            return;
        }
        local left = (::Math.min_2(sx, tx) - 32);
        local top = (::Math.min_2(sy, ty) - 32);
        local cols = (::Math.abs_1(::jint(tx - sx)) + 65);
        local rows = (::Math.abs_1(::jint(ty - sy)) + 65);
        if ((((cols < 1) || (rows < 1)) || ((cols * rows) > 1000000))) {
            return;
        }
        local size = ::jint(cols * rows);
        local start = ::jint(::jint(::jint((::jint(sy - top)) * cols) + sx) - left);
        local end = ::jint(::jint(::jint((::jint(ty - top)) * cols) + tx) - left);
        local distances = ::jnewarray(size, 0.0);
        local costs = ::jnewarray(size, 0.0);
        local parent = ::jnewarray(size, 0);
        local visited = ::jnewarray(size, false);
        local queue = ::PriorityQueue().jinit_PriorityQueue_0();
        queue.add_1(::GDPathMotion_Node().jinit_GDPathMotion_Node_2(start, 0));
        while (!::jcall(queue, "isEmpty_0")) {
            local id = queue.remove_0().id;
            if (visited[id]) {
                continue;
            }
            visited[id] = true;
            if ((id == end)) {
                break;
            }
            local x = (id % cols);
            local y = ::jint(id / cols);
            for (local dy = ::jint(-1); (dy <= 1); dy += (dy != 2147483647 ? 1 : -4294967295)) {
                for (local dx = ::jint(-1); (dx <= 1); dx += (dx != 2147483647 ? 1 : -4294967295)) {
                    if (((((((!diagonal && (::jint(dx * dy) != 0))) || (::jint(x + dx) < 0)) || (::jint(x + dx) >= cols)) || (::jint(y + dy) < 0)) || (::jint(y + dy) >= rows))) {
                        continue;
                    }
                    local next = ::jint(::jint(id + dx) + ::jint(dy * cols));
                    if (visited[next]) {
                        continue;
                    }
                    local px = ::jint(::jint(offsetX + ::jint((::jint(::jint(x + dx) + left)) * width)) + (width / 2));
                    local py = ::jint(::jint(offsetY + ::jint((::jint(::jint(y + dy) + top)) * height)) + (height / 2));
                    local cost = this.cellCost_6(costs, next, px, py, borderX, borderY);
                    if (((cost < 0.0) || (((::jint(dx * dy) != 0) && (((this.cellCost_6(costs, ::jint(next - dx), ::jint(px - ::jint(dx * width)), py, borderX, borderY) < 0.0) || (this.cellCost_6(costs, ::jint(next - ::jint(dy * cols)), px, ::jint(py - ::jint(dy * height)), borderX, borderY) < 0.0))))))) {
                        continue;
                    }
                    local d = (distances[id] + (::Math.hypot_2(::jint(dx * width), ::jint(dy * height)) * cost));
                    if (((distances[next] != 0.0) && (distances[next] <= d))) {
                        continue;
                    }
                    distances[next] = d;
                    parent[next] = id;
                    queue.add_1(::GDPathMotion_Node().jinit_GDPathMotion_Node_2(next, (d + ::Math.hypot_2(::jint((::jint(::jint(::jint(tx - x) - dx) - left)) * width), ::jint((::jint(::jint(::jint(ty - y) - dy) - top)) * height)))));
                }
            }
        }
        if (!visited[end]) {
            return;
        }
        route.points.add_1([route.targetX, route.targetY]);
        if ((end != start)) {
            for (local v = parent[end]; (v != start); v = parent[v]) {
                route.points.add_1([::jint(::jint(::jint(offsetX + ::jint((::jint((v % cols) + left)) * width)) + (width / 2)) - halfWidth), ::jint(::jint(::jint(offsetY + ::jint((::jint(::jint(v / cols) + top)) * height)) + (height / 2)) - halfHeight)]);
            }
        }
        ::Collections.reverse_1(route.points);
    }
    

    function findRoute_5(x, y, tx, ty, points) {
        if ((!this.traversable_2(x, y) || !this.traversable_2(tx, ty))) {
            return;
        }
        local path = this.provider.findPath_4((::Math.floorDiv_2(::jint(x - this.originX), this.cellWidth) + ::jtofloat(0.5)), (::Math.floorDiv_2(::jint(y - this.originY), this.cellHeight) + ::jtofloat(0.5)), (::Math.floorDiv_2(::jint(tx - this.originX), this.cellWidth) + ::jtofloat(0.5)), (::Math.floorDiv_2(::jint(ty - this.originY), this.cellHeight) + ::jtofloat(0.5)));
        if ((path.len() == 0)) {
            return;
        }
        for (local i = 3; (i < ::jint(path.len() - 3)); i += (i <= 2147483644 ? 3 : 3 - 4294967296)) {
            points.add_1([(this.originX + ::Math.round_1(::jtofloat(path[i] * ::jtofloat(this.cellWidth)))), (this.originY + ::Math.round_1(::jtofloat(path[::jint(i + 1)] * ::jtofloat(this.cellHeight))))]);
        }
        points.add_1([tx, ty]);
    }
    

    function step_13(layer, milliseconds, cellWidth, cellHeight, diagonal, speed, acceleration, rotate, rotationSpeed, offset, border, offsetX, offsetY) {
        local route = this.routes.get_1(layer);
        if (!this.grids.containsKey_1(layer)) {
            this.grids.put_2(layer, [::Math.max_2(1, cellWidth), ::Math.max_2(1, cellHeight), (diagonal ? 1 : 0), border, offsetX, offsetY]);
        }
        if (((route == null) || (milliseconds <= 0))) {
            return;
        }
        local obj = layer.gdObject;
        if (route.pending) {
            this.plan_8(route, layer, ::Math.max_2(1, cellWidth), ::Math.max_2(1, cellHeight), diagonal, border, offsetX, offsetY);
        }
        local seconds = ((milliseconds).tofloat() * 0.001);
        local limitSpeed = this.speedLimits.getOrDefault_2(layer, speed);
        route.speed = ((acceleration > 0.0) ? ::Math.min_2(limitSpeed, (route.speed + (acceleration * seconds))) : limitSpeed);
        local remaining = (route.speed * seconds);
        while (((route.next < route.points.size_0()) && (remaining > 0.0))) {
            local point = route.points.get_1(route.next);
            local dx = (point[0] - route.x);
            local dy = (point[1] - route.y);
            local distance = ::Math.hypot_2(dx, dy);
            if ((distance > 0.0)) {
                route.heading = ::Math.toDegrees_1(::Math.atan2_2(dy, dx));
            }
            if ((rotate && (distance > 0.0))) {
                local turn = ::Math.IEEEremainder_2(((route.heading + offset) - route.angle), 360);
                local limit = (rotationSpeed * seconds);
                route.angle = (route.angle + ::Math.max_2(-limit, ::Math.min_2(turn, limit)));
                obj.setAngle_2(::jshort(::Math.round_1(route.angle)), layer);
            }
            if ((distance <= remaining)) {
                route.x = point[0];
                route.y = point[1];
                remaining = (remaining - distance);
                route.next++;
            } else {
                route.x = (route.x + (distance != 0 ? (dx * remaining) / distance : ::jfdiv((dx * remaining), distance)));
                route.y = (route.y + (distance != 0 ? (dy * remaining) / distance : ::jfdiv((dy * remaining), distance)));
                break;
            }
        }
        if (!::jcall(route.points, "isEmpty_0")) {
            obj.setX_1(::jint(::Math.round_1(route.x)));
            obj.setY_1(::jint(::Math.round_1(route.y)));
            layer.updatePosition_0();
        }
        if ((route.next >= route.points.size_0())) {
            this.routes.remove_1(layer);
        }
    }
}

// Optional mesh providers work in grid units and return XYZ triples with both endpoints. 
::GDPathMotion_Navigation <- class(::JObject) {
    static jclassname = "GDPathMotion_Navigation";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";

    function jinit_GDPathMotion_Navigation_0() {
        ::JObject.jinit_JObject_0.call(this);
        return this;
    }
        
}

::GDPathMotion_NavigationFactory <- class(::JObject) {
    static jclassname = "GDPathMotion_NavigationFactory";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";

    function jinit_GDPathMotion_NavigationFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        return this;
    }
        
}

// No mesh provider: the cells are searched here. 
::GDPathMotion_GridNavigation <- class(::JObject) {
    static jclassname = "GDPathMotion_GridNavigation";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " GDPathMotion_Navigation ";

    function initFields_GDPathMotion_GridNavigation() {
    }

    function jinit_GDPathMotion_GridNavigation_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDPathMotion_GridNavigation();
        return this;
    }
        

        function findPath_4(startX, startY, endX, endY) {
            return ::jnewarray(0, 0.0);
        }
}

::GDPathMotion_GridNavigationFactory <- class(::JObject) {
    static jclassname = "GDPathMotion_GridNavigationFactory";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " GDPathMotion_NavigationFactory ";

    function initFields_GDPathMotion_GridNavigationFactory() {
    }

    function jinit_GDPathMotion_GridNavigationFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDPathMotion_GridNavigationFactory();
        return this;
    }
        

        function bake_3(cells, columns, rows) {
            return ::GDPathMotion.staticGet_GRID();
        }
}

::GDPathMotion_Obstacle <- class(::JObject) {
    static jclassname = "GDPathMotion_Obstacle";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    objects = null;
    cost = 0.0;

    function initFields_GDPathMotion_Obstacle() {
            ;
            ;
    }
        

        function jinit_GDPathMotion_Obstacle_2(objects, cost) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDPathMotion_Obstacle();
            this.objects = objects;
            this.cost = cost;
            return this;
        }
}

::GDPathMotion_Node <- class(::JObject) {
    static jclassname = "GDPathMotion_Node";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " Comparable ";
    id = 0;
    score = 0.0;

    function initFields_GDPathMotion_Node() {
            ;
            ;
    }
        

        function jinit_GDPathMotion_Node_2(id, score) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDPathMotion_Node();
            this.id = id;
            this.score = score;
            return this;
        }
        

        function compareTo_1(other) {
            return ::Double.compare_2(this.score, other.score);
        }
}

::GDPathMotion_Route <- class(::JObject) {
    static jclassname = "GDPathMotion_Route";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    points = null;
    x = 0.0;
    y = 0.0;
    speed = 0.0;
    angle = 0.0;
    heading = 0.0;
    targetX = 0;
    targetY = 0;
    next = 0;
    pending = false;
    failedRefresh = false;

    function initFields_GDPathMotion_Route() {
            this.points = ::ArrayList().jinit_ArrayList_0();
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            this.pending = true;
            ;
    }
        

        function jinit_GDPathMotion_Route_3(anyType, x, y) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDPathMotion_Route();
            this.x = (anyType.X_0()).tofloat();
            this.y = (anyType.Y_0()).tofloat();
            this.angle = (anyType.Angle_0()).tofloat();
            this.targetX = x;
            this.targetY = y;
            return this;
        }
}


