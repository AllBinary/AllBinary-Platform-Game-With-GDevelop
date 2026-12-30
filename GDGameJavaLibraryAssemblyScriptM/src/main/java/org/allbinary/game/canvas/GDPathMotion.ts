// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import java.util.ArrayList
// import java.util.Collections
// import java.util.PriorityQueue
// import java.util.WeakHashMap
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.GDObject
// import org.allbinary.util.BasicArrayList

// Cell paths with rectangular obstacle costs, in layer coordinates. 
@global export class GDPathMotion extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDPathMotion";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDPathMotion.jclinitDone) return;
        const jsaved = JThrowable.take(); GDPathMotion.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDPathMotion.jclinitDone = true;
        GDPathMotion.jclinit_GRID(); if (JThrowable.pending !== null) return;
        GDPathMotion.jclinit_factory(); if (JThrowable.pending !== null) return;
        GDPathMotion.jclinit_EMPTY(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_GRID: Navigation | null = null;
    static get GRID(): Navigation | null {
        GDPathMotion.jclinit();
        return GDPathMotion.jv_GRID;
    }
    static set GRID(value: Navigation | null) {
        GDPathMotion.jclinit();
        GDPathMotion.jv_GRID = value;
    }
    static jclinit_GRID(): void {
        GDPathMotion.jv_GRID = new GDPathMotion_Anon_GRID_1().jinit_GDPathMotion_Anon_GRID_1_0();
    }
    @lazy static jv_factory: NavigationFactory | null = null;
    static get factory(): NavigationFactory | null {
        GDPathMotion.jclinit();
        return GDPathMotion.jv_factory;
    }
    static set factory(value: NavigationFactory | null) {
        GDPathMotion.jclinit();
        GDPathMotion.jv_factory = value;
    }
    static jclinit_factory(): void {
        GDPathMotion.jv_factory = new GDPathMotion_Anon_factory_1().jinit_GDPathMotion_Anon_factory_1_0();
    }
    @lazy static jv_EMPTY: GDPathMotion | null = null;
    static get EMPTY(): GDPathMotion | null {
        GDPathMotion.jclinit();
        return GDPathMotion.jv_EMPTY;
    }
    static set EMPTY(value: GDPathMotion | null) {
        GDPathMotion.jclinit();
        GDPathMotion.jv_EMPTY = value;
    }
    static jclinit_EMPTY(): void {
        GDPathMotion.jv_EMPTY = new GDPathMotion().jinit_GDPathMotion_0();
    }
    provider: Navigation | null = null;
    obstacles_f: JArrayList | null = null;
    speedLimits: JWeakHashMap | null = null;
    grids: JWeakHashMap | null = null;
    routes: JWeakHashMap | null = null;
    navigationCells: string | null = null;
    originX: i32 = 0;
    originY: i32 = 0;
    columns: i32 = 0;
    rows: i32 = 0;
    cellWidth: i32 = 0;
    cellHeight: i32 = 0;
    navigationObstacles: string | null = null;

    jfields_GDPathMotion(): void {
    this.provider = GDPathMotion.GRID;
    this.obstacles_f = new JArrayList().jinit_JArrayList_0();
    this.speedLimits = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.grids = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.routes = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.navigationCells = "";
    this.originX = 0;
    this.originY = 0;
    this.columns = 0;
    this.rows = 0;
    this.cellWidth = 0;
    this.cellHeight = 0;
    this.navigationObstacles = "";
    }

    jinit_GDPathMotion_0(): GDPathMotion {
        super.jinit_JObject_0();
        this.jfields_GDPathMotion();
        return this;
    }
    

    static registerNavigation(factory: NavigationFactory | null): void {
        if (JThrowable.pending !== null) return;
        GDPathMotion.factory = factory;
    }
    

    movingAround(layer: GDGameLayer | null, angle: f64, tolerance: f64): bool {
        if (JThrowable.pending !== null) return false;
        let route: Route | null = changetype<Route | null>(this.routes!.get(layer)); if (JThrowable.pending !== null) return false;
        return route != null && route!.speed > 0 && JMath.abs(JMath.IEEEremainder(route!.heading - angle, 360)) <= tolerance;
    }
    

    speed(layer: GDGameLayer | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let route: Route | null = changetype<Route | null>(this.routes!.get(layer)); if (JThrowable.pending !== null) return 0.0;
        return (route == null ? 0.0 : route!.speed);
    }
    

    found(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        let route: Route | null = changetype<Route | null>(this.routes!.get(layer)); if (JThrowable.pending !== null) return false;
        return route != null && !route!.pending && !route!.failedRefresh && !route!.points!.isEmpty();
    }
    

    paint(layer: GDGameLayer | null, graphics: Graphics | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        let route: Route | null = changetype<Route | null>(this.routes!.get(layer)); if (JThrowable.pending !== null) return;
        if (route == null || route!.pending) {
            return;
        }
        let previous: i32 = graphics!.getColor(); if (JThrowable.pending !== null) return;
        graphics!.setColor(0x4a4a4a); if (JThrowable.pending !== null) return;
        let startX: i32 = x + layer!.gdObject!.width / 2; if (JThrowable.pending !== null) return;
        let startY: i32 = y + layer!.gdObject!.height / 2; if (JThrowable.pending !== null) return;
        for (let index: i32 = route!.next; (index < route!.points!.size()) && JThrowable.pending === null; index++) {
            let node: StaticArray<i32> | null = changetype<StaticArray<i32> | null>(route!.points!.get(index)); if (JThrowable.pending !== null) return;
            let nextX: i32 = x + JArrays.get(node, 0) - layer!.gdObject!.X() + layer!.gdObject!.width / 2; if (JThrowable.pending !== null) return;
            let nextY: i32 = y + JArrays.get(node, 1) - layer!.gdObject!.Y() + layer!.gdObject!.height / 2; if (JThrowable.pending !== null) return;
            graphics!.drawLine(startX, startY, nextX, nextY); if (JThrowable.pending !== null) return;
            graphics!.drawLine(startX, startY + 1, nextX, nextY + 1); if (JThrowable.pending !== null) return;
            startX = nextX;
            startY = nextY;
        } if (JThrowable.pending !== null) return;
        graphics!.setColor(previous); if (JThrowable.pending !== null) return;
    }
    

    limit(layer: GDGameLayer | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return this.speedLimits!.getOrDefault(layer, 0.0);
    }
    

    setSpeedLimit(layer: GDGameLayer | null, limit: f64): void {
        if (JThrowable.pending !== null) return;
        this.speedLimits!.put(layer, JMath.max(0, limit)); if (JThrowable.pending !== null) return;
    }
    

    containsObstacle(obstacle: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        return !JString.isEmpty0(this.navigationCells) && JString.contains1(this.navigationObstacles, jstr(jstr("|") + jstr(obstacle!.gdObject!.name)) + jstr("|"));
    }
    

    traversable(x: i32, y: i32): bool {
        if (JThrowable.pending !== null) return false;
        return this.cost(x, y, 0, 0) > 0.0;
    }
    

    setNavigation(cells: string | null, x: i32, y: i32, width: i32, height: i32, cellWidth: i32, cellHeight: i32, obstacles: string | null): void {
        if (JThrowable.pending !== null) return;
        if (this.columns == width && this.rows == height && this.originX == x && this.originY == y && this.cellWidth == cellWidth && this.cellHeight == cellHeight && JString.equals1(this.navigationCells, cells) && JString.equals1(this.navigationObstacles, obstacles)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (JString.length0(cells) != width * height || cellWidth < 1 || cellHeight < 1) { if (JThrowable.pending !== null) return;
            { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1("Invalid scene navigation dimensions")); return; }
        } if (JThrowable.pending !== null) return;
        { const jt = GDPathMotion.factory!.bake(cells, width, height); if (JThrowable.pending !== null) return; this.provider = jt; }; if (JThrowable.pending !== null) return;
        this.navigationCells = cells;
        this.navigationObstacles = obstacles;
        this.originX = x;
        this.originY = y;
        this.columns = width;
        this.rows = height;
        this.cellWidth = cellWidth;
        this.cellHeight = cellHeight;
    }
    

    distanceSquared(layer: GDGameLayer | null): i32 {
        if (JThrowable.pending !== null) return 0;
        let route: Route | null = changetype<Route | null>(this.routes!.get(layer)); if (JThrowable.pending !== null) return 0;
        if (route == null) {
            return 0;
        }
        let dx: f64 = layer!.gdObject!.X() - route!.targetX; if (JThrowable.pending !== null) return 0;
        let dy: f64 = layer!.gdObject!.Y() - route!.targetY; if (JThrowable.pending !== null) return 0;
        return JMath.toInt((dx * dx + dy * dy));
    }
    

    moving(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.found(layer) && this.speed(layer) > 0.0;
    }
    

    reached(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        return !this.routes!.containsKey(layer);
    }
    

    stepNavigation(layer: GDGameLayer | null, state: GDInstructionState | null, behavior: string | null, elapsed: i64, speed: f64, acceleration: f64, rotate: bool, rotation: f64, offset: f64, prefix: string | null, directions: i32, directionOffset: f64): void {
        if (JThrowable.pending !== null) return;
        if (!state!.enabled(layer, behavior)) { if (JThrowable.pending !== null) return;
            this.routes!.remove1(layer); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let width: i32 = JMath.max(1, this.cellWidth); if (JThrowable.pending !== null) return;
        let height: i32 = JMath.max(1, this.cellHeight); if (JThrowable.pending !== null) return;
        this.step(layer, elapsed, width, height, true, speed, acceleration, rotate, rotation, offset, 0, this.originX, this.originY); if (JThrowable.pending !== null) return;
        if (!this.moving(layer) || directions <= 0 || JString.isEmpty0(prefix)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let route: Route | null = changetype<Route | null>(this.routes!.get(layer)); if (JThrowable.pending !== null) return;
        let angle: f64 = route!.heading - directionOffset;
        let direction: i32 = JMath.floorMod((<i32>(JMath.round(angle * (<f64>(directions)) / 360.0))), directions); if (JThrowable.pending !== null) return;
        let animation: string | null = layer!.gdObject!.getAnimation(jstr(prefix) + jstr(direction)); if (JThrowable.pending !== null) return;
        if (layer!.gdObject!.setAnimation(animation)) { if (JThrowable.pending !== null) return;
            layer!.resetAnimation(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    clear(): void {
        if (JThrowable.pending !== null) return;
        this.provider = GDPathMotion.GRID;
        this.navigationCells = "";
        this.obstacles_f!.clear(); if (JThrowable.pending !== null) return;
        this.speedLimits!.clear(); if (JThrowable.pending !== null) return;
        this.grids!.clear(); if (JThrowable.pending !== null) return;
        this.routes!.clear(); if (JThrowable.pending !== null) return;
    }
    

    beginFrame(): void {
        if (JThrowable.pending !== null) return;
        this.obstacles_f!.clear(); if (JThrowable.pending !== null) return;
    }
    

    obstacles(objects: BasicArrayList | null, blocked: bool, cost: f64): void {
        if (JThrowable.pending !== null) return;
        this.obstacles_f!.add1(new Obstacle().jinit_Obstacle_2(objects, (blocked ? -1 : JMath.max(1, cost)))); if (JThrowable.pending !== null) return;
    }
    

    destination(layer: GDGameLayer | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        let previous: Route | null = changetype<Route | null>(this.routes!.get(layer)); if (JThrowable.pending !== null) return;
        if (previous != null && previous!.targetX == x && previous!.targetY == y) {
            previous!.failedRefresh = false;
            return;
        }
        let route: Route | null = new Route().jinit_Route_3(layer!.gdObject, x, y); if (JThrowable.pending !== null) return;
        if (previous != null && JMath.round(previous!.x) == layer!.gdObject!.X() && JMath.round(previous!.y) == layer!.gdObject!.Y()) { if (JThrowable.pending !== null) return;
            route!.x = previous!.x;
            route!.y = previous!.y;
            route!.speed = previous!.speed;
            route!.angle = previous!.angle;
            route!.heading = previous!.heading;
        } if (JThrowable.pending !== null) return;
        this.routes!.put(layer, route); if (JThrowable.pending !== null) return;
        let grid: StaticArray<i32> | null = this.grids!.get(layer); if (JThrowable.pending !== null) return;
        if (grid != null) {
            this.plan(route, layer, JArrays.get(grid, 0), JArrays.get(grid, 1), JArrays.get(grid, 2) != 0, JArrays.get(grid, 3), JArrays.get(grid, 4), JArrays.get(grid, 5)); if (JThrowable.pending !== null) return;
            if (route!.points!.isEmpty() && previous != null && previous!.next < previous!.points!.size() && JMath.round(previous!.x) == layer!.gdObject!.X() && JMath.round(previous!.y) == layer!.gdObject!.Y()) { if (JThrowable.pending !== null) return;
                previous!.failedRefresh = true;
                this.routes!.put(layer, previous); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    cellCost(costs: StaticArray<f64> | null, index: i32, x: i32, y: i32, borderX: i32, borderY: i32): f64 {
        if (JThrowable.pending !== null) return 0.0;
        if (JArrays.get(costs, index) == 0.0) { if (JThrowable.pending !== null) return 0.0;
            JArrays.put(costs, index, this.cost(x, y, borderX, borderY)); if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        return JArrays.get(costs, index);
    }
    

    cost(x: i32, y: i32, borderX: i32, borderY: i32): f64 {
        if (JThrowable.pending !== null) return 0.0;
        if (!JString.isEmpty0(this.navigationCells)) { if (JThrowable.pending !== null) return 0.0;
            let col: i32 = JMath.floorDiv(x - this.originX, this.cellWidth); if (JThrowable.pending !== null) return 0.0;
            let row: i32 = JMath.floorDiv(y - this.originY, this.cellHeight); if (JThrowable.pending !== null) return 0.0;
            if (col < 0 || row < 0 || col >= this.columns || row >= this.rows) {
                return (<f64>(-1));
            }
            return (<f64>((JString.charAt1(this.navigationCells, row * this.columns + col) == (<u16>0x31) ? -1 : 1)));
        } if (JThrowable.pending !== null) return 0.0;
        let rate: f64 = 1.0;
        const jiterable_1 = this.obstacles_f;
        const jiterator_1 = jiterable_1!.iterator()!;
        while (jiterator_1.hasNext()) {
            let set: Obstacle | null = changetype<Obstacle | null>(jiterator_1.next());
            for (let i: i32 = 0; (i < set!.objects!.size()) && JThrowable.pending === null; i++) {
                let obstacle: GDGameLayer | null = changetype<GDGameLayer | null>(set!.objects!.get(i)); if (JThrowable.pending !== null) return 0.0;
                if (obstacle!.isDestroyed()) { if (JThrowable.pending !== null) return 0.0;
                    continue;
                } if (JThrowable.pending !== null) return 0.0;
                let obj: GDObject | null = obstacle!.gdObject;
                if (x >= obj!.X() - borderX && x < obj!.X() + obj!.width + borderX && y >= obj!.Y() - borderY && y < obj!.Y() + obj!.height + borderY) { if (JThrowable.pending !== null) return 0.0;
                    if (set!.cost < 0) {
                        return (<f64>(-1));
                    }
                    { const jt = JMath.max(rate, set!.cost); if (JThrowable.pending !== null) return 0.0; rate = jt; }; if (JThrowable.pending !== null) return 0.0;
                } if (JThrowable.pending !== null) return 0.0;
            } if (JThrowable.pending !== null) return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        return rate;
    }
    

    plan(route: Route | null, layer: GDGameLayer | null, width: i32, height: i32, diagonal: bool, border: i32, offsetX: i32, offsetY: i32): void {
        if (JThrowable.pending !== null) return;
        route!.pending = false;
        let obj: GDObject | null = layer!.gdObject;
        if (this.provider != GDPathMotion.GRID) {
            this.findRoute(obj!.X(), obj!.Y(), route!.targetX, route!.targetY, route!.points); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let halfWidth: i32 = (layer!.hasPathOrigin() || !JString.isEmpty0(this.navigationCells) ? 0 : obj!.width / 2); if (JThrowable.pending !== null) return;
        let halfHeight: i32 = (layer!.hasPathOrigin() || !JString.isEmpty0(this.navigationCells) ? 0 : obj!.height / 2); if (JThrowable.pending !== null) return;
        let borderX: i32 = halfWidth + border;
        let borderY: i32 = halfHeight + border;
        let sx: i32 = JMath.floorDiv(obj!.X() + halfWidth - offsetX, width); if (JThrowable.pending !== null) return;
        let sy: i32 = JMath.floorDiv(obj!.Y() + halfHeight - offsetY, height); if (JThrowable.pending !== null) return;
        let tx: i32 = JMath.floorDiv(route!.targetX + halfWidth - offsetX, width); if (JThrowable.pending !== null) return;
        let ty: i32 = JMath.floorDiv(route!.targetY + halfHeight - offsetY, height); if (JThrowable.pending !== null) return;
        if ((sx != tx || sy != ty) && this.cost(offsetX + tx * width + width / 2, offsetY + ty * height + height / 2, borderX, borderY) < 0.0) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let left: i32 = JMath.min(sx, tx) - 32; if (JThrowable.pending !== null) return;
        let top: i32 = JMath.min(sy, ty) - 32; if (JThrowable.pending !== null) return;
        let cols: i32 = JMath.abs(tx - sx) + 65; if (JThrowable.pending !== null) return;
        let rows: i32 = JMath.abs(ty - sy) + 65; if (JThrowable.pending !== null) return;
        if (cols < 1 || rows < 1 || (<i64>(cols)) * (<i64>(rows)) > (<i64>1000000)) {
            return;
        }
        let size: i32 = cols * rows;
        let start: i32 = (sy - top) * cols + sx - left;
        let end: i32 = (ty - top) * cols + tx - left;
        let distances: StaticArray<f64> | null = new StaticArray<f64>(size);
        let costs: StaticArray<f64> | null = new StaticArray<f64>(size);
        let parent: StaticArray<i32> | null = new StaticArray<i32>(size);
        let visited: StaticArray<bool> | null = new StaticArray<bool>(size);
        let queue: JPriorityQueue | null = new JPriorityQueue().jinit_JPriorityQueue_0(); if (JThrowable.pending !== null) return;
        queue!.add1(new Node().jinit_Node_2(start, 0)); if (JThrowable.pending !== null) return;
        while ((!queue!.isEmpty()) && JThrowable.pending === null) {
            let id: i32 = jnp(queue!.remove0()).id; if (JThrowable.pending !== null) return;
            if (JArrays.get(visited, id)) { if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            JArrays.put(visited, id, true); if (JThrowable.pending !== null) return;
            if (id == end) {
                break;
            }
            let x: i32 = jirem(<i32>(id), <i32>(cols)); if (JThrowable.pending !== null) return;
            let y: i32 = jidiv(<i32>(id), <i32>(cols)); if (JThrowable.pending !== null) return;
            for (let dy: i32 = -1; dy <= 1; dy++) {
                for (let dx: i32 = -1; dx <= 1; dx++) {
                    if ((!diagonal && dx * dy != 0) || x + dx < 0 || x + dx >= cols || y + dy < 0 || y + dy >= rows) {
                        continue;
                    }
                    let next: i32 = id + dx + dy * cols;
                    if (JArrays.get(visited, next)) { if (JThrowable.pending !== null) return;
                        continue;
                    } if (JThrowable.pending !== null) return;
                    let px: i32 = offsetX + (x + dx + left) * width + width / 2; if (JThrowable.pending !== null) return;
                    let py: i32 = offsetY + (y + dy + top) * height + height / 2; if (JThrowable.pending !== null) return;
                    let cost: f64 = this.cellCost(costs, next, px, py, borderX, borderY); if (JThrowable.pending !== null) return;
                    if (cost < 0.0 || (dx * dy != 0 && (this.cellCost(costs, next - dx, px - dx * width, py, borderX, borderY) < 0.0 || this.cellCost(costs, next - dy * cols, px, py - dy * height, borderX, borderY) < 0.0))) { if (JThrowable.pending !== null) return;
                        continue;
                    } if (JThrowable.pending !== null) return;
                    let d: f64 = JArrays.get(distances, id) + JMath.hypot(dx * width, dy * height) * cost; if (JThrowable.pending !== null) return;
                    if (JArrays.get(distances, next) != 0.0 && JArrays.get(distances, next) <= d) { if (JThrowable.pending !== null) return;
                        continue;
                    } if (JThrowable.pending !== null) return;
                    JArrays.put(distances, next, d); if (JThrowable.pending !== null) return;
                    JArrays.put(parent, next, id); if (JThrowable.pending !== null) return;
                    queue!.add1(new Node().jinit_Node_2(next, d + JMath.hypot((tx - x - dx - left) * width, (ty - y - dy - top) * height))); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (!JArrays.get(visited, end)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        route!.points!.add1(StaticArray.fromArray<i32>([route!.targetX, route!.targetY])); if (JThrowable.pending !== null) return;
        if (end != start) {
            for (let v: i32 = JArrays.get(parent, end); (v != start) && JThrowable.pending === null; v = JArrays.get(parent, v)) {
                route!.points!.add1(StaticArray.fromArray<i32>([offsetX + (jirem(<i32>(v), <i32>(cols)) + left) * width + width / 2 - halfWidth, offsetY + (jidiv(<i32>(v), <i32>(cols)) + top) * height + height / 2 - halfHeight])); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        JCollections.reverse(route!.points); if (JThrowable.pending !== null) return;
    }
    

    findRoute(x: i32, y: i32, tx: i32, ty: i32, points: JArrayList | null): void {
        if (JThrowable.pending !== null) return;
        if (!this.traversable(x, y) || !this.traversable(tx, ty)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let path: StaticArray<f32> | null = this.provider!.findPath(JMath.floorDiv(x - this.originX, this.cellWidth) + (<f32>0.5), JMath.floorDiv(y - this.originY, this.cellHeight) + (<f32>0.5), JMath.floorDiv(tx - this.originX, this.cellWidth) + (<f32>0.5), JMath.floorDiv(ty - this.originY, this.cellHeight) + (<f32>0.5)); if (JThrowable.pending !== null) return;
        if (path!.length == 0) {
            return;
        }
        for (let i: i32 = 3; i < path!.length - 3; i += 3) {
            points!.add1(StaticArray.fromArray<i32>([this.originX + JMath.roundf(JArrays.get(path, i) * (<f32>(this.cellWidth))), this.originY + JMath.roundf(JArrays.get(path, i + 1) * (<f32>(this.cellHeight)))])); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        points!.add1(StaticArray.fromArray<i32>([tx, ty])); if (JThrowable.pending !== null) return;
    }
    

    step(layer: GDGameLayer | null, milliseconds: i64, cellWidth: i32, cellHeight: i32, diagonal: bool, speed: f64, acceleration: f64, rotate: bool, rotationSpeed: f64, offset: f64, border: i32, offsetX: i32, offsetY: i32): void {
        if (JThrowable.pending !== null) return;
        let route: Route | null = changetype<Route | null>(this.routes!.get(layer)); if (JThrowable.pending !== null) return;
        if (!this.grids!.containsKey(layer)) { if (JThrowable.pending !== null) return;
            this.grids!.put(layer, StaticArray.fromArray<i32>([JMath.max(1, cellWidth), JMath.max(1, cellHeight), (diagonal ? 1 : 0), border, offsetX, offsetY])); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (route == null || milliseconds <= (<i64>0)) {
            return;
        }
        let obj: GDObject | null = layer!.gdObject;
        if (route!.pending) {
            this.plan(route, layer, JMath.max(1, cellWidth), JMath.max(1, cellHeight), diagonal, border, offsetX, offsetY); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let seconds: f64 = (<f64>(milliseconds)) * 0.001;
        let limitSpeed: f64 = this.speedLimits!.getOrDefault(layer, speed); if (JThrowable.pending !== null) return;
        { const jo = route; const jt = (acceleration > 0.0 ? JMath.min(limitSpeed, route!.speed + acceleration * seconds) : limitSpeed); if (JThrowable.pending !== null) return; jo!.speed = jt; }; if (JThrowable.pending !== null) return;
        let remaining: f64 = route!.speed * seconds;
        while ((route!.next < route!.points!.size() && remaining > 0.0) && JThrowable.pending === null) {
            let point: StaticArray<i32> | null = route!.points!.get(route!.next); if (JThrowable.pending !== null) return;
            let dx: f64 = JArrays.get(point, 0) - route!.x; if (JThrowable.pending !== null) return;
            let dy: f64 = JArrays.get(point, 1) - route!.y; if (JThrowable.pending !== null) return;
            let distance: f64 = JMath.hypot(dx, dy); if (JThrowable.pending !== null) return;
            if (distance > 0.0) {
                { const jo = route; const jt = JMath.toDegrees(JMath.atan2(dy, dx)); if (JThrowable.pending !== null) return; jo!.heading = jt; }; if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (rotate && distance > 0.0) {
                let turn: f64 = JMath.IEEEremainder(route!.heading + offset - route!.angle, 360); if (JThrowable.pending !== null) return;
                let limit: f64 = rotationSpeed * seconds;
                { const jo = route; const jl = jo!.angle; const jt = JMath.max(-limit, JMath.min(turn, limit)); if (JThrowable.pending !== null) return; jo!.angle = jl + jt; }; if (JThrowable.pending !== null) return;
                obj!.setAngle_2((<i16>(JMath.round(route!.angle))), layer); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (distance <= remaining) {
                { const jo = route; const jt = JArrays.get(point, 0); if (JThrowable.pending !== null) return; jo!.x = jt; }; if (JThrowable.pending !== null) return;
                { const jo = route; const jt = JArrays.get(point, 1); if (JThrowable.pending !== null) return; jo!.y = jt; }; if (JThrowable.pending !== null) return;
                remaining -= distance;
                route!.next++;
            } else {
                { const jo = route; const jl = jo!.x; const jt = dx * remaining / distance; if (JThrowable.pending !== null) return; jo!.x = jl + jt; }; if (JThrowable.pending !== null) return;
                { const jo = route; const jl = jo!.y; const jt = dy * remaining / distance; if (JThrowable.pending !== null) return; jo!.y = jl + jt; }; if (JThrowable.pending !== null) return;
                break;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (!route!.points!.isEmpty()) { if (JThrowable.pending !== null) return;
            obj!.setX_1_int((<i32>(JMath.round(route!.x)))); if (JThrowable.pending !== null) return;
            obj!.setY_1_int((<i32>(JMath.round(route!.y)))); if (JThrowable.pending !== null) return;
            layer!.updatePosition(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (route!.next >= route!.points!.size()) { if (JThrowable.pending !== null) return;
            this.routes!.remove1(layer); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

@global export interface Navigation {
        

        findPath(startX: f32, startY: f32, endX: f32, endY: f32): StaticArray<f32> | null;
}

@global export interface NavigationFactory {
        

        bake(cells: string | null, columns: i32, rows: i32): Navigation | null;
}

export class Obstacle extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Obstacle";
    }
    objects: BasicArrayList | null = null;
    cost: f64 = 0.0;

    jfields_Obstacle(): void {
        
        
    }
        

        jinit_Obstacle_2(objects: BasicArrayList | null, cost: f64): Obstacle {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Obstacle();
            this.objects = objects;
            this.cost = cost;
            return this;
        }
}

export class Node extends JObject implements JComparable {

    jclassName(): string {
        return "org.allbinary.game.canvas.Node";
    }
    id: i32 = 0;
    score: f64 = 0.0;

    jfields_Node(): void {
        
        
    }
        

        jinit_Node_2(id: i32, score: f64): Node {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Node();
            this.id = id;
            this.score = score;
            return this;
        }
        

        compareTo(other: Node | null): i32 {
            if (JThrowable.pending !== null) return 0;
            return JDouble.compare(this.score, other!.score);
        }
}

@global export class Route extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Route";
    }
    points: JArrayList | null = null;
    x: f64 = 0.0;
    y: f64 = 0.0;
    speed: f64 = 0.0;
    angle: f64 = 0.0;
    heading: f64 = 0.0;
    targetX: i32 = 0;
    targetY: i32 = 0;
    next: i32 = 0;
    pending: bool = false;
    failedRefresh: bool = false;

    jfields_Route(): void {
        this.points = new JArrayList().jinit_JArrayList_0();
        
        
        this.speed = 0.0;
        
        this.heading = 0.0;
        
        
        this.next = 0;
        this.pending = true;
        this.failedRefresh = false;
    }
        

        jinit_Route_3(anyType: GDObject | null, x: i32, y: i32): Route {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Route();
            { const jt = (<f64>(anyType!.X())); if (JThrowable.pending !== null) return this; this.x = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = (<f64>(anyType!.Y())); if (JThrowable.pending !== null) return this; this.y = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = (<f64>(anyType!.Angle_0())); if (JThrowable.pending !== null) return this; this.angle = jt; }; if (JThrowable.pending !== null) return this;
            this.targetX = x;
            this.targetY = y;
            return this;
        }
}

@global export class GDPathMotion_Anon_GRID_1 extends JObject implements Navigation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDPathMotion_Anon_GRID_1";
    }
        

        jinit_GDPathMotion_Anon_GRID_1_0(): GDPathMotion_Anon_GRID_1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            return this;
        }
        

        findPath(x: f32, y: f32, tx: f32, ty: f32): StaticArray<f32> | null {
            return changetype<StaticArray<f32> | null>(new StaticArray<f32>(0));
        }
}

@global export class GDPathMotion_Anon_factory_1 extends JObject implements NavigationFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDPathMotion_Anon_factory_1";
    }
        

        jinit_GDPathMotion_Anon_factory_1_0(): GDPathMotion_Anon_factory_1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            return this;
        }
        

        bake(cells: string | null, columns: i32, rows: i32): Navigation | null {
            return GDPathMotion.GRID;
        }
}

