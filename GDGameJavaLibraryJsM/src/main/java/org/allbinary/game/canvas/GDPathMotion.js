/* Generated Code Do Not Modify */
var _a, _b;
var _c;
import { Object } from '../../../../java/lang/Object.js';
import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
import { Math } from '../../../../java/lang/Math.js';
//import { Double } from '../../../../java/lang/Double.js';
const Double = ((_c = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.Double) !== null && _c !== void 0 ? _c : class {
});
//not GWT import const Graphics
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList
import { Collections } from '../../../../java/util/Collections.js';
//not GWT import const Collections
import { PriorityQueue } from '../../../../java/util/PriorityQueue.js';
//not GWT import const PriorityQueue
import { WeakHashMap } from '../../../../java/util/WeakHashMap.js';
//not GWT import const GDObject
//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
//sameFolderImports - not GWT import - same folder const GDInstructionState
//import { Obstacle } from './Obstacle.js';
//sameFolderImports - not GWT import - same folder const Obstacle
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a) { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$div(a, b) { if (b === 0)
    jr$zero(); return a / b | 0; }
const jr$fround = globalThis.Math.fround;
const jr$imul = globalThis.Math.imul;
function jr$l2i(a) { return typeof a === 'number' ? a | 0 : Number(globalThis.BigInt.asIntN(32, a)); }
function jr$lmul(a, b) { if (typeof a === 'number' && typeof b === 'number') {
    const c = a * b + 0;
    if (jr$safe(c))
        return c;
} return jr$long(jr$big(a) * jr$big(b)); }
function jr$long(a) { const b = globalThis.BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$null() { throw new TypeError('null'); }
function jr$num(a) { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.doubleValue ? a.doubleValue() : a.longValue ? a.longValue() : a.valueOf(); }
function jr$rem(a, b) { if (b === 0)
    jr$zero(); return a % b | 0; }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$zero() { var _a, _b; const type = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.ArithmeticException; if (type)
    throw new type("/ by zero"); const e = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
export class GDPathMotion extends Object {
    constructor() {
        super(...arguments);
        this.provider = GDPathMotion.GRID;
        this.obstacles_ = new ArrayList();
        this.speedLimits = new WeakHashMap();
        this.grids = new WeakHashMap();
        this.routes = new WeakHashMap();
        this.navigationCells = "";
        this.originX = 0;
        this.originY = 0;
        this.columns = 0;
        this.rows = 0;
        this.cellWidth = 0;
        this.cellHeight = 0;
        this.navigationObstacles = "";
    }
    static registerNavigation(factory) {
        GDPathMotion.factory = factory;
    }
    movingAround(layer, angle, tolerance) {
        let route = this.routes.get(layer);
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return route !=
            null
            && route.speed > 0 && Math.abs(Math.IEEEremainder(route.heading - angle, 360)) <= tolerance;
    }
    speed(layer) {
        let route = this.routes.get(layer);
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return (route ==
            null
            ? 0.0 : route.speed);
    }
    found(layer) {
        let route = this.routes.get(layer);
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return route !=
            null
            && !route.pending && !route.failedRefresh && !route.points.isEmpty();
    }
    paint(layer, graphics, x, y) {
        let route = this.routes.get(layer);
        ;
        if (route ==
            null
            || route.pending) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let previous = graphics.getColor();
        ;
        graphics.setColor(0x4a4a4a);
        let startX = x + (layer.gdObject.width / 2 | 0) | 0;
        ;
        let startY = y + (layer.gdObject.height / 2 | 0) | 0;
        ;
        for (let index = route.next; index < route.points.length; index++) {
            let node = route.points.get(index);
            ;
            let nextX = x + node[0] - layer.gdObject.X() + (layer.gdObject.width / 2 | 0) | 0;
            ;
            let nextY = y + node[1] - layer.gdObject.Y() + (layer.gdObject.height / 2 | 0) | 0;
            ;
            graphics.drawLine(startX, startY, nextX, nextY);
            graphics.drawLine(startX, (startY + 1 | 0), nextX, (nextY + 1 | 0));
            startX = nextX;
            startY = nextY;
        }
        graphics.setColor(previous);
    }
    limit(layer) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$num(this.speedLimits.getOrDefault(layer, 0.0));
    }
    setSpeedLimit(layer, limit) {
        this.speedLimits.put(layer, Math.max(0, limit));
    }
    containsObstacle(obstacle) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return !(this.navigationCells.length === 0) && this.navigationObstacles.includes("|" + obstacle.gdObject.name + "|");
    }
    //@Throws(Exception.constructor)
    traversable(x, y) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.cost(x, y, 0, 0) > 0;
    }
    setNavigation(cells, x, y, width, height, cellWidth, cellHeight, obstacles) {
        if (this.columns == width && this.rows == height && this.originX == x && this.originY == y && this.cellWidth == cellWidth && this.cellHeight == cellHeight && (this.navigationCells === cells) && (this.navigationObstacles === obstacles)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (cells.length != jr$imul(width, height) || cellWidth < 1 || cellHeight < 1) {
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
    distanceSquared(layer) {
        let route = this.routes.get(layer);
        ;
        if (route ==
            null) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return 0;
        }
        let dx = layer.gdObject.X() - route.targetX | 0;
        ;
        let dy = layer.gdObject.Y() - route.targetY | 0;
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$d2i(dx * dx + dy * dy);
    }
    moving(layer) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.found(layer) && this.speed(layer) > 0;
    }
    reached(layer) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return !this.routes.containsKey(layer);
    }
    //@Throws(Exception.constructor)
    stepNavigation(layer, state, behavior, elapsed, speed, acceleration, rotate, rotation, offset, prefix, directions, directionOffset) {
        if (!state.enabled(layer, behavior)) {
            this.routes.remove(layer);
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let width = Math.max(1, this.cellWidth);
        ;
        let height = Math.max(1, this.cellHeight);
        ;
        this.step(layer, elapsed, width, height, true, speed, acceleration, rotate, rotation, offset, 0, this.originX, this.originY);
        if (!this.moving(layer) || directions <= 0 || (prefix.length === 0)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let route = this.routes.get(layer);
        ;
        let angle = route.heading - directionOffset;
        ;
        let direction = Math.floorMod(jr$l2i(jr$d2l(Math.round(angle * directions / 360.0))), directions);
        ;
        let animation = layer.gdObject.getAnimation(prefix + direction);
        ;
        if (layer.gdObject.setAnimation(animation)) {
            layer.resetAnimation();
        }
    }
    clear() {
        this.provider = GDPathMotion.GRID;
        this.navigationCells = "";
        this.obstacles_.clear();
        this.speedLimits.clear();
        this.grids.clear();
        this.routes.clear();
    }
    beginFrame() {
        this.obstacles_.clear();
    }
    obstacles(objects, blocked, cost) {
        this.obstacles_.add(new GDPathMotion.Obstacle(objects, (blocked ? -1 : Math.max(1, cost))));
    }
    //@Throws(Exception.constructor)
    destination(layer, x, y) {
        let previous = this.routes.get(layer);
        ;
        if (previous !=
            null
            && previous.targetX == x && previous.targetY == y) {
            previous.failedRefresh = false;
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let route = new GDPathMotion.Route(layer.gdObject, x, y);
        ;
        if (previous !=
            null
            && jr$d2l(Math.round(previous.x)) == layer.gdObject.X() && jr$d2l(Math.round(previous.y)) == layer.gdObject.Y()) {
            route.x = previous.x;
            route.y = previous.y;
            route.speed = previous.speed;
            route.angle = previous.angle;
            route.heading = previous.heading;
        }
        this.routes.put(layer, route);
        let grid = this.grids.get(layer);
        ;
        if (grid !=
            null) {
            this.plan(route, layer, grid[0], grid[1], grid[2] != 0, grid[3], grid[4], grid[5]);
            if (route.points.isEmpty() && previous !=
                null
                && previous.next < previous.points.length && jr$d2l(Math.round(previous.x)) == layer.gdObject.X() && jr$d2l(Math.round(previous.y)) == layer.gdObject.Y()) {
                previous.failedRefresh = true;
                this.routes.put(layer, previous);
            }
        }
    }
    //@Throws(Exception.constructor)
    cellCost(costs, index, x, y, borderX, borderY) {
        if (costs[index] == 0) {
            costs[index] = this.cost(x, y, borderX, borderY);
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return costs[index];
    }
    //@Throws(Exception.constructor)
    cost(x, y, borderX, borderY) {
        if (!(this.navigationCells.length === 0)) {
            let col = Math.floorDiv((x - this.originX | 0), this.cellWidth);
            ;
            let row = Math.floorDiv((y - this.originY | 0), this.cellHeight);
            ;
            if (col < 0 || row < 0 || col >= this.columns || row >= this.rows) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return -1;
            }
            //if statement needs to be on the same line and ternary does not work the same way.
            return (this.navigationCells[(jr$imul(row, this.columns) + col | 0)] == '1' ? -1 : 1);
        }
        let rate = 1;
        ;
        for (const set of this.obstacles_) {
            for (let i = 0; i < set.objects.size(); i++) {
                let obstacle = set.objects.get(i);
                ;
                if (obstacle.isDestroyed()) {
                    continue;
                }
                let obj = obstacle.gdObject;
                ;
                if (x >= (obj.X() - borderX | 0) && x < (obj.X() + obj.width + borderX | 0) && y >= (obj.Y() - borderY | 0) && y < (obj.Y() + obj.height + borderY | 0)) {
                    if (set.cost < 0) {
                        //if statement needs to be on the same line and ternary does not work the same way.
                        return -1;
                    }
                    rate = Math.max(rate, set.cost);
                }
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return rate;
    }
    //@Throws(Exception.constructor)
    plan(route, layer, width, height, diagonal, border, offsetX, offsetY) {
        route.pending = false;
        let obj = layer.gdObject;
        ;
        if (this.provider != GDPathMotion.GRID) {
            this.findRoute(obj.X(), obj.Y(), route.targetX, route.targetY, route.points);
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let halfWidth = (layer.hasPathOrigin() || !(this.navigationCells.length === 0) ? 0 : (obj.width / 2 | 0));
        ;
        let halfHeight = (layer.hasPathOrigin() || !(this.navigationCells.length === 0) ? 0 : (obj.height / 2 | 0));
        ;
        let borderX = halfWidth + border | 0;
        ;
        let borderY = halfHeight + border | 0;
        ;
        let sx = Math.floorDiv((obj.X() + halfWidth - offsetX | 0), width);
        ;
        let sy = Math.floorDiv((obj.Y() + halfHeight - offsetY | 0), height);
        ;
        let tx = Math.floorDiv((route.targetX + halfWidth - offsetX | 0), width);
        ;
        let ty = Math.floorDiv((route.targetY + halfHeight - offsetY | 0), height);
        ;
        if ((sx != tx || sy != ty) && this.cost((offsetX + jr$imul(tx, width) + (width / 2 | 0) | 0), (offsetY + jr$imul(ty, height) + (height / 2 | 0) | 0), borderX, borderY) < 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let left = Math.min(sx, tx) - 32 | 0;
        ;
        let top = Math.min(sy, ty) - 32 | 0;
        ;
        let cols = Math.abs((tx - sx | 0)) + 65 | 0;
        ;
        let rows = Math.abs((ty - sy | 0)) + 65 | 0;
        ;
        if (cols < 1 || rows < 1 || jr$lmul(cols, rows) > 1000000) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let size = jr$imul(cols, rows);
        ;
        let start = jr$imul((sy - top), cols) + sx - left | 0;
        ;
        let end = jr$imul((ty - top), cols) + tx - left | 0;
        ;
        let distances = new Array(size).fill(0);
        ;
        let costs = new Array(size).fill(0);
        ;
        let parent = new Array(size).fill(0);
        ;
        let visited = new Array(size).fill(false);
        ;
        let queue = new PriorityQueue();
        ;
        queue.add(new GDPathMotion.Node(start, 0));
        while (!queue.isEmpty()) {
            let id = queue.remove().id;
            ;
            if (visited[id]) {
                continue;
            }
            visited[id] = true;
            if (id == end) {
                break;
            }
            let x = jr$rem(id, cols);
            ;
            let y = jr$div(id, cols);
            ;
            for (let dy = -1; dy <= 1; dy++) {
                for (let dx = -1; dx <= 1; dx++) {
                    if ((!diagonal && jr$imul(dx, dy) != 0) || (x + dx | 0) < 0 || (x + dx | 0) >= cols || (y + dy | 0) < 0 || (y + dy | 0) >= rows) {
                        continue;
                    }
                    let next = id + dx + jr$imul(dy, cols) | 0;
                    ;
                    if (visited[next]) {
                        continue;
                    }
                    let px = offsetX + jr$imul((x + dx + left), width) + (width / 2 | 0) | 0;
                    ;
                    let py = offsetY + jr$imul((y + dy + top), height) + (height / 2 | 0) | 0;
                    ;
                    let cost = this.cellCost(costs, next, px, py, borderX, borderY);
                    ;
                    if (cost < 0 || (jr$imul(dx, dy) != 0 && (this.cellCost(costs, (next - dx | 0), (px - jr$imul(dx, width) | 0), py, borderX, borderY) < 0 || this.cellCost(costs, (next - jr$imul(dy, cols) | 0), px, (py - jr$imul(dy, height) | 0), borderX, borderY) < 0))) {
                        continue;
                    }
                    let d = distances[id] + Math.hypot(jr$imul(dx, width), jr$imul(dy, height)) * cost;
                    ;
                    if (distances[next] != 0 && distances[next] <= d) {
                        continue;
                    }
                    distances[next] = d;
                    parent[next] = id;
                    queue.add(new GDPathMotion.Node(next, d + Math.hypot(jr$imul((tx - x - dx - left), width), jr$imul((ty - y - dy - top), height))));
                }
            }
        }
        if (!visited[end]) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        route.points.add([route.targetX, route.targetY]);
        if (end != start) {
            for (let v = parent[end]; v != start; v = parent[v]) {
                route.points.add([(offsetX + jr$imul((jr$rem(v, cols) + left), width) + (width / 2 | 0) - halfWidth | 0), (offsetY + jr$imul((jr$div(v, cols) + top), height) + (height / 2 | 0) - halfHeight | 0)]);
            }
        }
        Collections.reverse(route.points);
    }
    //@Throws(Exception.constructor)
    findRoute(x, y, tx, ty, points) {
        if (!this.traversable(x, y) || !this.traversable(tx, ty)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let path = this.provider.findPath(jr$fround(jr$fround(Math.floorDiv((x - this.originX | 0), this.cellWidth)) + 0.5), jr$fround(jr$fround(Math.floorDiv((y - this.originY | 0), this.cellHeight)) + 0.5), jr$fround(jr$fround(Math.floorDiv((tx - this.originX | 0), this.cellWidth)) + 0.5), jr$fround(jr$fround(Math.floorDiv((ty - this.originY | 0), this.cellHeight)) + 0.5));
        ;
        if (path.length == 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        for (let i = 3; i < path.length - 3; i = i + 3 | 0) {
            points.add([(this.originX + Math.round(jr$fround(path[i] * jr$fround(this.cellWidth))) | 0), (this.originY + Math.round(jr$fround(path[i + 1] * jr$fround(this.cellHeight))) | 0)]);
        }
        points.add([tx, ty]);
    }
    //@Throws(Exception.constructor)
    step(layer, milliseconds, cellWidth, cellHeight, diagonal, speed, acceleration, rotate, rotationSpeed, offset, border, offsetX, offsetY) {
        let route = this.routes.get(layer);
        ;
        if (!this.grids.containsKey(layer)) {
            this.grids.put(layer, [Math.max(1, cellWidth), Math.max(1, cellHeight), (diagonal ? 1 : 0), border, offsetX, offsetY]);
        }
        if (route ==
            null
            || milliseconds <= 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let obj = layer.gdObject;
        ;
        if (route.pending) {
            this.plan(route, layer, Math.max(1, cellWidth), Math.max(1, cellHeight), diagonal, border, offsetX, offsetY);
        }
        let seconds = Number(milliseconds) * 0.001;
        ;
        let limitSpeed = jr$num(this.speedLimits.getOrDefault(layer, speed));
        ;
        route.speed = (acceleration > 0 ? Math.min(limitSpeed, route.speed + acceleration * seconds) : limitSpeed);
        let remaining = route.speed * seconds;
        ;
        while (route.next < route.points.length && remaining > 0) {
            let point = route.points.get(route.next);
            ;
            let dx = point[0] - route.x;
            ;
            let dy = point[1] - route.y;
            ;
            let distance = Math.hypot(dx, dy);
            ;
            if (distance > 0) {
                route.heading = Math.toDegrees(Math.atan2(dy, dx));
            }
            if (rotate && distance > 0) {
                let turn = Math.IEEEremainder(route.heading + offset - route.angle, 360);
                ;
                let limit = rotationSpeed * seconds;
                ;
                route.angle += Math.max(-limit, Math.min(turn, limit));
                obj.setAngle$overload2((jr$l2i(jr$d2l(Math.round(route.angle))) << 16 >> 16), layer);
            }
            if (distance <= remaining) {
                route.x = point[0];
                route.y = point[1];
                remaining -= distance;
                route.next = route.next + 1 | 0;
            }
            else {
                route.x += dx * remaining / distance;
                route.y += dy * remaining / distance;
                break;
            }
        }
        if (!route.points.isEmpty()) {
            obj.setX$overload2(jr$l2i(jr$d2l(Math.round(route.x))));
            obj.setY$overload2(jr$l2i(jr$d2l(Math.round(route.y))));
            layer.updatePosition();
        }
        if (route.next >= route.points.length) {
            this.routes.remove(layer);
        }
    }
}
// No mesh provider: the cells are searched here. 
//inner= member=true isStatic=static
GDPathMotion.GridNavigation = class GridNavigation extends Object {
    /*Static stuff is not allowed for TypeScript inner classes*/ /**/
    findPath(startX, startY, endX, endY) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return [];
    }
};
//inner= member=true isStatic=static
GDPathMotion.GridNavigationFactory = class GridNavigationFactory extends Object {
    /*Static stuff is not allowed for TypeScript inner classes*/ /**/
    bake(cells, columns, rows) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return GDPathMotion.GRID;
    }
};
//inner= member=true isStatic=static
GDPathMotion.Obstacle = class Obstacle extends Object {
    constructor(objects, cost) {
        super();
        this.objects = objects;
        this.cost = cost;
    }
};
//inner= member=true isStatic=static
GDPathMotion.Node = class Node extends Object {
    constructor(id, score) {
        super();
        this.id = id;
        this.score = score;
    }
    compareTo(other) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return Double.compare(this.score, other.score);
        ;
    }
};
//inner= member=true isStatic=static
GDPathMotion.Route = class Route extends Object {
    constructor(anyType, x, y) {
        super();
        /*Static stuff is not allowed for TypeScript inner classes*/ /**/
        this.points = new ArrayList();
        this.x = 0.0;
        this.y = 0.0;
        this.speed = 0.0;
        this.angle = 0.0;
        this.heading = 0.0;
        this.targetX = 0;
        this.targetY = 0;
        this.next = 0;
        this.pending = true;
        this.failedRefresh = false;
        this.x = anyType.X();
        this.y = anyType.Y();
        this.angle = anyType.Angle$overload2();
        this.targetX = x;
        this.targetY = y;
    }
};
GDPathMotion.GRID = new GDPathMotion.GridNavigation();
GDPathMotion.factory = new GDPathMotion.GridNavigationFactory();
GDPathMotion.EMPTY = new GDPathMotion();
