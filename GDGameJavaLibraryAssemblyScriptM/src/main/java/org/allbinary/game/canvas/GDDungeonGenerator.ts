// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.ArrayList
// import java.util.HashMap
// import java.util.Random
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.GDObject

// Event extension implemented with tile coordinates. Positive cells are one-based room IDs. 
@global export class GDDungeonGenerator extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDDungeonGenerator";
    }
    static readonly CORRIDOR: i32 = -1;
    static readonly FLOOR: i32 = -2;
    static readonly MAX_CELLS: i32 = 65536;
    random: JRandom | null = null;
    width: i32 = 0;
    height: i32 = 0;
    tiles: StaticArray<i32> | null = null;
    rooms_f: JArrayList | null = null;
    steps: i32 = 0;
    restarts: i32 = 0;

    jfields_GDDungeonGenerator(): void {
    
    
    
    
    this.rooms_f = new JArrayList().jinit_JArrayList_0();
    this.steps = 0;
    this.restarts = 0;
    }
    

    jinit_GDDungeonGenerator_3(width: i32, height: i32, random: JRandom | null): GDDungeonGenerator {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDDungeonGenerator();
        if (width < 3 || height < 3 || width > jidiv(<i32>(GDDungeonGenerator.MAX_CELLS), <i32>(height))) { if (JThrowable.pending !== null) return this;
            { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1("Invalid dungeon grid")); return this; }
        } if (JThrowable.pending !== null) return this;
        this.width = width;
        this.height = height;
        this.tiles = new StaticArray<i32>(width * height);
        this.random = random;
        return this;
    }
    

    range(min_: i32, max_: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        return min_ + this.random!.nextInt1(JMath.max(1, max_ - min_ + 1));
    }
    

    free(x: i32, y: i32, w: i32, h: i32): bool {
        if (JThrowable.pending !== null) return false;
        for (let row: i32 = y - 1; row <= y + h; row++) {
            for (let col: i32 = x - 1; col <= x + w; col++) {
                if (JArrays.get(this.tiles, row * this.width + col) != 0) { if (JThrowable.pending !== null) return false;
                    return false;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    rooms(count: i32, minW: i32, maxW: i32, minH: i32, maxH: i32, attempts: i32, thickness: i32, loop: bool, extra: i32): void {
        if (JThrowable.pending !== null) return;
        if (minW > this.width - 2 || minH > this.height - 2) {
            return;
        }
        for (let attempt: i32 = 0; (attempt < attempts && this.rooms_f!.size() < count) && JThrowable.pending === null; attempt++) {
            let w: i32 = this.range(JMath.max(1, minW), JMath.min(this.width - 2, maxW)); if (JThrowable.pending !== null) return;
            let h: i32 = this.range(JMath.max(1, minH), JMath.min(this.height - 2, maxH)); if (JThrowable.pending !== null) return;
            let x: i32 = this.range(1, this.width - w - 1); if (JThrowable.pending !== null) return;
            let y: i32 = this.range(1, this.height - h - 1); if (JThrowable.pending !== null) return;
            if (!this.free(x, y, w, h)) { if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            this.rooms_f!.add1(StaticArray.fromArray<i32>([x, y, w, h])); if (JThrowable.pending !== null) return;
            for (let row: i32 = y; row < y + h; row++) {
                for (let col: i32 = x; col < x + w; col++) {
                    JArrays.put(this.tiles, row * this.width + col, this.rooms_f!.size()); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let size: i32 = this.rooms_f!.size(); if (JThrowable.pending !== null) return;
        if (size < 2) {
            return;
        }
        for (let i: i32 = 1; i < size; i++) {
            this.join(i - 1, i, thickness); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (loop && size > 2) {
            this.join(size - 1, 0, thickness); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; i < extra; i++) {
            let start: i32 = this.random!.nextInt1(size); if (JThrowable.pending !== null) return;
            this.join(start, jirem(<i32>((start + this.range(1, size - 1))), <i32>(size)), thickness); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    join(from: i32, to: i32, thickness: i32): void {
        if (JThrowable.pending !== null) return;
        let a: StaticArray<i32> | null = this.rooms_f!.get(from); if (JThrowable.pending !== null) return;
        let b: StaticArray<i32> | null = this.rooms_f!.get(to); if (JThrowable.pending !== null) return;
        let x: i32 = JArrays.get(a, 0) + JArrays.get(a, 2) / 2; if (JThrowable.pending !== null) return;
        let y: i32 = JArrays.get(a, 1) + JArrays.get(a, 3) / 2; if (JThrowable.pending !== null) return;
        let targetX: i32 = JArrays.get(b, 0) + JArrays.get(b, 2) / 2; if (JThrowable.pending !== null) return;
        let targetY: i32 = JArrays.get(b, 1) + JArrays.get(b, 3) / 2; if (JThrowable.pending !== null) return;
        let horizontal: bool = this.random!.nextBoolean(); if (JThrowable.pending !== null) return;
        let size: i32 = JMath.max(1, JMath.min(thickness, JMath.min(this.width, this.height))); if (JThrowable.pending !== null) return;
        while (x != targetX || y != targetY) {
            if (x != targetX && (horizontal || y == targetY)) {
                x += (x < targetX ? 1 : -1);
            } else {
                y += (y < targetY ? 1 : -1);
            }
            for (let row: i32 = JMath.max(1, y - size / 2); (row < JMath.min(this.height - 1, y + (size + 1) / 2)) && JThrowable.pending === null; row++) {
                for (let col: i32 = JMath.max(1, x - size / 2); (col < JMath.min(this.width - 1, x + (size + 1) / 2)) && JThrowable.pending === null; col++) {
                    let cell: i32 = row * this.width + col;
                    if (JArrays.get(this.tiles, cell) == 0) { if (JThrowable.pending !== null) return;
                        JArrays.put(this.tiles, cell, GDDungeonGenerator.CORRIDOR); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            this.steps++;
        } if (JThrowable.pending !== null) return;
    }
    

    cave(fraction: f64, brush: i32, border: i32): void {
        if (JThrowable.pending !== null) return;
        let margin: i32 = JMath.max(1, border); if (JThrowable.pending !== null) return;
        if (margin > (JMath.min(this.width, this.height) - 1) / 2) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let target: i32 = JMath.min((this.width - 2 * margin) * (this.height - 2 * margin), (<i32>(JMath.round(JMath.min(1, fraction) * this.tiles!.length)))); if (JThrowable.pending !== null) return;
        let frontier: StaticArray<i32> | null = new StaticArray<i32>(this.tiles!.length);
        let queued: StaticArray<bool> | null = new StaticArray<bool>(this.tiles!.length);
        let center: i32 = this.height / 2 * this.width + this.width / 2; if (JThrowable.pending !== null) return;
        let head: i32 = center;
        JArrays.put(frontier, 0, head); if (JThrowable.pending !== null) return;
        JArrays.put(queued, head, true); if (JThrowable.pending !== null) return;
        let active: i32 = 1;
        let carved: i32 = 0;
        let retraced: i32 = 0;
        let directions: StaticArray<i32> | null = StaticArray.fromArray<i32>([1, -1, this.width, -this.width]);
        let size: i32 = JMath.max(1, JMath.min(brush, JMath.min(this.width, this.height))); if (JThrowable.pending !== null) return;
        while (carved < target && active > 0) {
            if (retraced >= size * 4) {
                let index: i32 = this.random!.nextInt1(active); if (JThrowable.pending !== null) return;
                head = JArrays.get(frontier, index); if (JThrowable.pending !== null) return;
                JArrays.put(frontier, index, JArrays.get(frontier, --active)); if (JThrowable.pending !== null) return;
                if (JArrays.get(this.tiles, head) != 0) { if (JThrowable.pending !== null) return;
                    continue;
                } if (JThrowable.pending !== null) return;
                this.restarts++;
            } if (JThrowable.pending !== null) return;
            let previous: i32 = carved;
            let x: i32 = jirem(<i32>(head), <i32>(this.width)); if (JThrowable.pending !== null) return;
            let y: i32 = jidiv(<i32>(head), <i32>(this.width)); if (JThrowable.pending !== null) return;
            for (let row: i32 = JMath.max(margin, y - size / 2); (row < JMath.min(this.height - margin, y + (size + 1) / 2)) && JThrowable.pending === null; row++) {
                for (let col: i32 = JMath.max(margin, x - size / 2); (col < JMath.min(this.width - margin, x + (size + 1) / 2)) && JThrowable.pending === null; col++) {
                    let cell: i32 = row * this.width + col;
                    if (JArrays.get(this.tiles, cell) != 0) { if (JThrowable.pending !== null) return;
                        continue;
                    } if (JThrowable.pending !== null) return;
                    JArrays.put(this.tiles, cell, GDDungeonGenerator.FLOOR); if (JThrowable.pending !== null) return;
                    carved++;
                    const jiterable_1 = directions;
                    for (let jindex_1: i32 = 0; jindex_1 < jiterable_1!.length; jindex_1++) {
                        let delta: i32 = jiterable_1![jindex_1];
                        let next: i32 = cell + delta;
                        let nx: i32 = jirem(<i32>(next), <i32>(this.width)); if (JThrowable.pending !== null) return;
                        let ny: i32 = jidiv(<i32>(next), <i32>(this.width)); if (JThrowable.pending !== null) return;
                        if (!JArrays.get(queued, next) && JArrays.get(this.tiles, next) == 0 && nx >= margin && nx < this.width - margin && ny >= margin && ny < this.height - margin) { if (JThrowable.pending !== null) return;
                            JArrays.put(frontier, active++, next); if (JThrowable.pending !== null) return;
                            JArrays.put(queued, next, true); if (JThrowable.pending !== null) return;
                        } if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            this.steps++;
            retraced = (previous == carved ? retraced + 1 : 0);
            let next: i32 = head + JArrays.get(directions, this.random!.nextInt1(4)); if (JThrowable.pending !== null) return;
            if (jirem(<i32>(next), <i32>(this.width)) < margin || jirem(<i32>(next), <i32>(this.width)) >= this.width - margin || jidiv(<i32>(next), <i32>(this.width)) < margin || jidiv(<i32>(next), <i32>(this.width)) >= this.height - margin) { if (JThrowable.pending !== null) return;
                head = center;
                this.restarts++;
            } else { if (JThrowable.pending !== null) return;
                head = next;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    neighbors(cell: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        let count: i32 = 0;
        for (let dy: i32 = -1; dy <= 1; dy++) {
            for (let dx: i32 = -1; dx <= 1; dx++) {
                let x: i32 = jirem(<i32>(cell), <i32>(this.width)) + dx; if (JThrowable.pending !== null) return 0;
                let y: i32 = jidiv(<i32>(cell), <i32>(this.width)) + dy; if (JThrowable.pending !== null) return 0;
                if ((dx == 0 && dy == 0) || x < 0 || y < 0 || x >= this.width || y >= this.height) {
                    continue;
                }
                let adjacent: i32 = JArrays.get(this.tiles, y * this.width + x); if (JThrowable.pending !== null) return 0;
                if (adjacent != 0) {
                    count++;
                }
            } if (JThrowable.pending !== null) return 0;
        } if (JThrowable.pending !== null) return 0;
        return count;
    }
    

    entrance(cell: i32): bool {
        return JArrays.get(this.tiles, cell) == GDDungeonGenerator.CORRIDOR && (JArrays.get(this.tiles, cell - 1) > 0 || JArrays.get(this.tiles, cell + 1) > 0 || JArrays.get(this.tiles, cell - this.width) > 0 || JArrays.get(this.tiles, cell + this.width) > 0);
    }
    

    static enabled(value: string | null): bool {
        if (JThrowable.pending !== null) return false;
        return JString.equalsIgnoreCase1("yes", value) || JString.equalsIgnoreCase1("true", value) || JString.equals1("1", value);
    }
    

    static generate(call: GDInstruction | null, cave: bool, objects: JHashMap | null, images: JHashMap | null): bool {
        if (JThrowable.pending !== null) return false;
        let tile: i32 = JMath.toInt(call!.n(1)); if (JThrowable.pending !== null) return false;
        let width: i32 = JMath.toInt(call!.n(2)); if (JThrowable.pending !== null) return false;
        let height: i32 = JMath.toInt(call!.n(3)); if (JThrowable.pending !== null) return false;
        if (tile <= 0 || width < 3 || height < 3 || width > jidiv(<i32>(GDDungeonGenerator.MAX_CELLS), <i32>(height)) || tile > JInteger.MAX_VALUE / JMath.max(width, height)) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        let map: GDDungeonGenerator | null = new GDDungeonGenerator().jinit_GDDungeonGenerator_3(width, height, call!.state!.instanceRandom); if (JThrowable.pending !== null) return false;
        let layer: string | null = GDInstructionOperands.unquote(call!.p((cave ? 6 : 8))); if (JThrowable.pending !== null) return false;
        let clear: bool = GDDungeonGenerator.enabled(call!.p((cave ? 11 : 19))); if (JThrowable.pending !== null) return false;
        let floor_: string | null = call!.p(5); if (JThrowable.pending !== null) return false;
        let wall: string | null = call!.p((cave ? 12 : 20)); if (JThrowable.pending !== null) return false;
        if (!objects!.containsKey(floor_) || (!cave && !objects!.containsKey(call!.p(6)))) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        if (cave) {
            map!.cave(call!.n(8), JMath.toInt(call!.n(9)), JMath.toInt(call!.n(10))); if (JThrowable.pending !== null) return false;
        } else {
            map!.rooms(JMath.toInt(call!.n(7)), JMath.toInt(call!.n(9)), JMath.toInt(call!.n(10)), JMath.toInt(call!.n(11)), JMath.toInt(call!.n(12)), JMath.toInt(call!.n(15)), JMath.toInt(call!.n(17)), GDDungeonGenerator.enabled(call!.p(16)), JMath.toInt(call!.n(18))); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        call!.variables!.set(call!.scene, "__DungeonGenerator.StepsTaken", map!.steps); if (JThrowable.pending !== null) return false;
        call!.variables!.set(call!.scene, "__DungeonGenerator.WalkerRestarts", map!.restarts); if (JThrowable.pending !== null) return false;
        let state: GDInstructionState | null = call!.state;
        if (state!.dungeonLayers!.add1(layer)) { if (JThrowable.pending !== null) return false;
            state!.centerWorldView(layer, (width * tile - call!.util!.SceneWindowWidth()) / 2, (height * tile - call!.util!.SceneWindowHeight()) / 2); if (JThrowable.pending !== null) return false;
            let preview: f64 = call!.numericVariable(call!.scene, "ZoomTarget"); if (JThrowable.pending !== null) return false;
            if (preview > 0.0) {
                state!.setCameraZoom(layer, preview); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        for (let i: i32 = 0; (i < map!.rooms!.size()) && JThrowable.pending === null; i++) {
            let bounds: StaticArray<i32> | null = map!.rooms!.get(i); if (JThrowable.pending !== null) return false;
            let room: GDGameLayer | null = GDDungeonGenerator.place(state, objects!.get(floor_), images!.get(floor_), layer, tile * JArrays.get(bounds, 0), tile * JArrays.get(bounds, 1), tile * JArrays.get(bounds, 2), tile * JArrays.get(bounds, 3)); if (JThrowable.pending !== null) return false;
            state!.variables!.set(room!.gdObject, "__DungeonGenerator.RoomID", jbox(i + 1)); if (JThrowable.pending !== null) return false;
            state!.variables!.set(room!.gdObject, "__DungeonGenerator.RoomWidth", jbox(JArrays.get(bounds, 2))); if (JThrowable.pending !== null) return false;
            state!.variables!.set(room!.gdObject, "__DungeonGenerator.RoomHeight", jbox(JArrays.get(bounds, 3))); if (JThrowable.pending !== null) return false;
            state!.variables!.set(room!.gdObject, "__DungeonGenerator.Visited", jbox(true)); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        for (let cell: i32 = 0; cell < map!.tiles!.length; cell++) {
            let kind: i32 = JArrays.get(map!.tiles, cell); if (JThrowable.pending !== null) return false;
            if (kind > 0) {
                continue;
            }
            let name: string | null = null;
            if (kind == GDDungeonGenerator.FLOOR) {
                name = floor_;
            } else if (kind == GDDungeonGenerator.CORRIDOR) {
                { const jt = call!.p(6); if (JThrowable.pending !== null) return false; name = jt; }; if (JThrowable.pending !== null) return false;
            } else if (objects!.containsKey(wall) && map!.neighbors(cell) != 0) { if (JThrowable.pending !== null) return false;
                name = wall;
            } else { if (JThrowable.pending !== null) return false; if (!clear && objects!.containsKey(call!.p(4))) { if (JThrowable.pending !== null) return false;
                { const jt = call!.p(4); if (JThrowable.pending !== null) return false; name = jt; }; if (JThrowable.pending !== null) return false;
            } else { if (JThrowable.pending !== null) return false;
                continue;
            } } if (JThrowable.pending !== null) return false;
            let item: GDGameLayer | null = GDDungeonGenerator.place(state, objects!.get(name), images!.get(name), layer, tile * (jirem(<i32>(cell), <i32>(width))), tile * (jidiv(<i32>(cell), <i32>(width))), tile, tile); if (JThrowable.pending !== null) return false;
            if (kind == GDDungeonGenerator.CORRIDOR) {
                state!.variables!.set(item!.gdObject, "__DungeonGenerator.IsRoomEntrance", jbox((map!.entrance(cell) ? 1 : 0))); if (JThrowable.pending !== null) return false;
            } else if (kind == GDDungeonGenerator.FLOOR && GDDungeonGenerator.enabled(call!.p(13))) { if (JThrowable.pending !== null) return false;
                state!.variables!.set(item!.gdObject, "__DungeonGenerator.Neighbors", jbox(map!.neighbors(cell))); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    static place(state: GDInstructionState | null, factory: GDExtensionObjectList | null, image: string | null, layer: string | null, x: i32, y: i32, width: i32, height: i32): GDGameLayer | null {
        if (JThrowable.pending !== null) return null;
        let item: GDGameLayer | null = factory!.createSized(state, x, y, layer, width, height, (JString.isEmpty0(image) ? GDObject.NO_SHARED_FRAME : state!.worldImage(image))); if (JThrowable.pending !== null) return null;
        item!.setTextGeometry(width, height); if (JThrowable.pending !== null) return null;
        { const jo = item; const jt = state!.cameraZoom(layer); if (JThrowable.pending !== null) return null; jo!.viewZoom = jt; }; if (JThrowable.pending !== null) return null;
        { const jo = item; const jt = state!.cameraLeft(layer); if (JThrowable.pending !== null) return null; jo!.viewOriginX = jt; }; if (JThrowable.pending !== null) return null;
        { const jo = item; const jt = state!.cameraTop(layer); if (JThrowable.pending !== null) return null; jo!.viewOriginY = jt; }; if (JThrowable.pending !== null) return null;
        return item;
    }
}

