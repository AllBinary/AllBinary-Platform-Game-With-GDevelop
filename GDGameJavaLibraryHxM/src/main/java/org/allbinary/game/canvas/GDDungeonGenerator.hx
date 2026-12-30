// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.HashMap;
import jre.util.Random;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
using StringTools;
using jre.lang.JavaStringMethods;

// Event extension implemented with tile coordinates. Positive cells are one-based room IDs. 
class GDDungeonGenerator {
    public static final CORRIDOR : Int = -1;
    public static final FLOOR : Int = -2;
    private static final MAX_CELLS : Int = 65536;
    private final random : Random;
    public final width : Int;
    public final height : Int;
    public final tiles : haxe.ds.Vector<Int>;
    public final roomsField : ArrayList<haxe.ds.Vector<Int>> = new ArrayList();
    public var steps : Int = 0;
    public var restarts : Int = 0;
    public function new(width : Int, height : Int, random : Random) {
        if (width < 3 || height < 3 || width > jre.lang.JavaNumber.divide(GDDungeonGenerator.MAX_CELLS, height)) {
            throw new IllegalArgumentException("Invalid dungeon grid");
        }
        this.width = width;
        this.height = height;
        this.tiles = haxe.ds.Vector.fromArrayCopy([for (index in 0...width * height) 0]);
        this.random = random;
    }

    private function range(min : Int, max : Int) : Int {
        return jre.lang.JavaNumber.toInt(min + this.random.nextInt(jre.lang.JavaMath.imax(1, max - min + 1)));
    }

    private function free(x : Int, y : Int, w : Int, h : Int) : Bool {
        for (row in y - 1...Std.int(y + h) + 1) {
            for (col in x - 1...Std.int(x + w) + 1) {
                if (this.tiles[row * this.width + col] != 0) {
                    return false;
                }
            }
        }
        return true;
    }

    public function rooms(count : Int, minW : Int, maxW : Int, minH : Int, maxH : Int, attempts : Int, thickness : Int, loop : Bool, extra : Int) : Void {
        if (minW > this.width - 2 || minH > this.height - 2) {
            return;
        }
        {
            var attempt : Int = 0;
            while (attempt < attempts && this.roomsField.size() < count) {
                // continue skips the update below
            final w : Int = this.range(jre.lang.JavaMath.imax(1, minW), jre.lang.JavaMath.imin(this.width - 2, maxW));
            final h : Int = this.range(jre.lang.JavaMath.imax(1, minH), jre.lang.JavaMath.imin(this.height - 2, maxH));
            final x : Int = this.range(1, this.width - w - 1);
            final y : Int = this.range(1, this.height - h - 1);
            if (!this.free(x, y, w, h)) {
                { attempt++; continue; }
            }
            this.roomsField.add(haxe.ds.Vector.fromArrayCopy(([x, y, w, h] : Array<Int>)));
            for (row in y...Std.int(y + h)) {
                for (col in x...Std.int(x + w)) {
                    this.tiles[row * this.width + col] = this.roomsField.size();
                }
            }
                attempt++;
            }
        }
        final size : Int = this.roomsField.size();
        if (size < 2) {
            return;
        }
        for (i in 1...size) {
            this.join(i - 1, i, thickness);
        }
        if (loop && size > 2) {
            this.join(size - 1, 0, thickness);
        }
        for (i in 0...extra) {
            final start : Int = this.random.nextInt(size);
            this.join(start, jre.lang.JavaMath.irem((start + this.range(1, size - 1)), size), thickness);
        }
    }

    private function join(from : Int, to : Int, thickness : Int) : Void {
        final a : haxe.ds.Vector<Int> = this.roomsField.get(from);
        final b : haxe.ds.Vector<Int> = this.roomsField.get(to);
        var x : Int = a[0] + Std.int(a[2] / 2);
        var y : Int = a[1] + Std.int(a[3] / 2);
        final targetX : Int = b[0] + Std.int(b[2] / 2);
        final targetY : Int = b[1] + Std.int(b[3] / 2);
        final horizontal : Bool = this.random.nextBoolean();
        final size : Int = jre.lang.JavaMath.max(1, jre.lang.JavaMath.min(thickness, jre.lang.JavaMath.imin(this.width, this.height)));
        while (x != targetX || y != targetY) {
            if (x != targetX && (horizontal || y == targetY)) {
                x += (x < targetX ? 1 : -1);
            } else {
                y += (y < targetY ? 1 : -1);
            }
            for (row in jre.lang.JavaMath.imax(1, y - Std.int(size / 2))...jre.lang.JavaMath.imin(this.height - 1, y + Std.int((size + 1) / 2))) {
                for (col in jre.lang.JavaMath.imax(1, x - Std.int(size / 2))...jre.lang.JavaMath.imin(this.width - 1, x + Std.int((size + 1) / 2))) {
                    final cell : Int = row * this.width + col;
                    if (this.tiles[cell] == 0) {
                        this.tiles[cell] = GDDungeonGenerator.CORRIDOR;
                    }
                }
            }
            this.steps++;
        }
    }

    public function cave(fraction : Float, brush : Int, border : Int) : Void {
        final margin : Int = jre.lang.JavaMath.imax(1, border);
        if (margin > jre.lang.JavaNumber.divide((jre.lang.JavaMath.imin(this.width, this.height) - 1), 2)) {
            return;
        }
        final target : Int = jre.lang.JavaMath.imin((this.width - 2 * margin) * (this.height - 2 * margin), (jre.lang.JavaMath.roundD(cast (jre.lang.JavaMath.dmin(1, fraction) * this.tiles.length))).low);
        final frontier : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.tiles.length) 0]);
        final queued : haxe.ds.Vector<Bool> = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.tiles.length) false]);
        final center : Int = Std.int(this.height / 2) * this.width + Std.int(this.width / 2);
        var head : Int = center;
        frontier[0] = head;
        queued[head] = true;
        var active : Int = 1;
        var carved : Int = 0;
        var retraced : Int = 0;
        final directions : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy(([1, -1, this.width, -this.width] : Array<Int>));
        final size : Int = jre.lang.JavaMath.max(1, jre.lang.JavaMath.min(brush, jre.lang.JavaMath.imin(this.width, this.height)));
        while (carved < target && active > 0) {
            if (retraced >= size * 4) {
                final index : Int = this.random.nextInt(active);
                head = frontier[index];
                { var jta_N71290 = frontier; var jti_N71290 : Int = index; jta_N71290[jti_N71290] = frontier[--active]; };
                if (this.tiles[head] != 0) {
                    continue;
                }
                this.restarts++;
            }
            final previous : Int = carved;
            final x : Int = jre.lang.JavaMath.irem(head, this.width);
            final y : Int = jre.lang.JavaMath.idiv(head, this.width);
            for (row in jre.lang.JavaMath.imax(margin, y - Std.int(size / 2))...jre.lang.JavaMath.imin(this.height - margin, y + Std.int((size + 1) / 2))) {
                for (col in jre.lang.JavaMath.imax(margin, x - Std.int(size / 2))...jre.lang.JavaMath.imin(this.width - margin, x + Std.int((size + 1) / 2))) {
                    final cell : Int = row * this.width + col;
                    if (this.tiles[cell] != 0) {
                        continue;
                    }
                    this.tiles[cell] = GDDungeonGenerator.FLOOR;
                    carved++;
                    for (jforeachN71754 in jre.lang.JavaIterable.of(directions)) {
                        var delta : Int = jforeachN71754;
                        final next : Int = cell + delta;
                        final nx : Int = jre.lang.JavaMath.irem(next, this.width);
                        final ny : Int = jre.lang.JavaMath.idiv(next, this.width);
                        if (!queued[next] && this.tiles[next] == 0 && nx >= margin && nx < this.width - margin && ny >= margin && ny < this.height - margin) {
                            frontier[active++] = next;
                            queued[next] = true;
                        }
                    }
                }
            }
            this.steps++;
            retraced = (previous == carved ? retraced + 1 : 0);
            final next : Int = head + directions[this.random.nextInt(4)];
            if (jre.lang.JavaMath.irem(next, this.width) < margin || jre.lang.JavaMath.irem(next, this.width) >= this.width - margin || jre.lang.JavaMath.idiv(next, this.width) < margin || jre.lang.JavaMath.idiv(next, this.width) >= this.height - margin) {
                head = center;
                this.restarts++;
            } else {
                head = next;
            }
        }
    }

    public function neighbors(cell : Int) : Int {
        var count : Int = 0;
        for (dy in -1...1 + 1) {
            for (dx in -1...1 + 1) {
                final x : Int = jre.lang.JavaMath.irem(cell, this.width) + dx;
                final y : Int = jre.lang.JavaMath.idiv(cell, this.width) + dy;
                if ((dx == 0 && dy == 0) || x < 0 || y < 0 || x >= this.width || y >= this.height) {
                    continue;
                }
                final adjacent : Int = this.tiles[y * this.width + x];
                if (adjacent != 0) {
                    count++;
                }
            }
        }
        return count;
    }

    public function entrance(cell : Int) : Bool {
        return this.tiles[cell] == GDDungeonGenerator.CORRIDOR && (this.tiles[cell - 1] > 0 || this.tiles[cell + 1] > 0 || this.tiles[cell - this.width] > 0 || this.tiles[cell + this.width] > 0);
    }

    private static function enabled(value : String) : Bool {
        return ("yes".toLowerCase() == value.toLowerCase()) || ("true".toLowerCase() == value.toLowerCase()) || ("1" == value);
    }

    // throws Exception
    public static function generate(call : GDInstruction, cave : Bool, objects : HashMap<String, GDExtensionObjectList>, images : HashMap<String, String>) : Bool {
        final tile : Int = jre.lang.JavaNumber.toInt(call.n(1));
        final width : Int = jre.lang.JavaNumber.toInt(call.n(2));
        final height : Int = jre.lang.JavaNumber.toInt(call.n(3));
        if (tile <= 0 || width < 3 || height < 3 || width > jre.lang.JavaNumber.divide(GDDungeonGenerator.MAX_CELLS, height) || tile > jre.lang.JavaNumber.divide(Integer.MAX_VALUE, jre.lang.JavaMath.imax(width, height))) {
            return false;
        }
        final map : GDDungeonGenerator = new GDDungeonGenerator(width, height, call.state.instanceRandom);
        final layer : String = GDInstructionOperands.unquote(call.p((cave ? 6 : 8)));
        final clear : Bool = GDDungeonGenerator.enabled(call.p((cave ? 11 : 19)));
        final floor : String = call.p(5);
        final wall : String = call.p((cave ? 12 : 20));
        if (!objects.containsKey(floor) || (!cave && !objects.containsKey(call.p(6)))) {
            return false;
        }
        if (cave) {
            map.cave(call.n(8), jre.lang.JavaNumber.toInt(call.n(9)), jre.lang.JavaNumber.toInt(call.n(10)));
        } else {
            map.rooms(jre.lang.JavaNumber.toInt(call.n(7)), jre.lang.JavaNumber.toInt(call.n(9)), jre.lang.JavaNumber.toInt(call.n(10)), jre.lang.JavaNumber.toInt(call.n(11)), jre.lang.JavaNumber.toInt(call.n(12)), jre.lang.JavaNumber.toInt(call.n(15)), jre.lang.JavaNumber.toInt(call.n(17)), GDDungeonGenerator.enabled(call.p(16)), jre.lang.JavaNumber.toInt(call.n(18)));
        }
        call.variables.set(call.scene, "__DungeonGenerator.StepsTaken", map.steps);
        call.variables.set(call.scene, "__DungeonGenerator.WalkerRestarts", map.restarts);
        final state : GDInstructionState = call.state;
        if (state.dungeonLayers.add(layer)) {
            state.centerWorldView(layer, jre.lang.JavaNumber.divide((width * tile - call.util.SceneWindowWidth()), 2), jre.lang.JavaNumber.divide((height * tile - call.util.SceneWindowHeight()), 2));
            final preview : Float = jre.lang.JavaNumber.toFloat(call.numericVariable(call.scene, "ZoomTarget"));
            if (preview > 0.0) {
                state.setCameraZoom(layer, preview);
            }
        }
        for (i in 0...map.roomsField.size()) {
            final bounds : haxe.ds.Vector<Int> = map.roomsField.get(i);
            final room : GDGameLayer = GDDungeonGenerator.place(state, objects.get(floor), images.get(floor), layer, tile * bounds[0], tile * bounds[1], tile * bounds[2], tile * bounds[3]);
            state.variables.set(room.gdObject, "__DungeonGenerator.RoomID", i + 1);
            state.variables.set(room.gdObject, "__DungeonGenerator.RoomWidth", bounds[2]);
            state.variables.set(room.gdObject, "__DungeonGenerator.RoomHeight", bounds[3]);
            state.variables.set(room.gdObject, "__DungeonGenerator.Visited", true);
        }
        for (cell in 0...map.tiles.length) {
            final kind : Int = map.tiles[cell];
            if (kind > 0) {
                continue;
            }
            var name : String = null;
            if (kind == GDDungeonGenerator.FLOOR) {
                name = floor;
            } else if (kind == GDDungeonGenerator.CORRIDOR) {
                name = call.p(6);
            } else if (objects.containsKey(wall) && map.neighbors(cell) != 0) {
                name = wall;
            } else if (!clear && objects.containsKey(call.p(4))) {
                name = call.p(4);
            } else {
                continue;
            }
            final item : GDGameLayer = GDDungeonGenerator.place(state, objects.get(name), images.get(name), layer, tile * (jre.lang.JavaMath.irem(cell, width)), tile * (jre.lang.JavaMath.idiv(cell, width)), tile, tile);
            if (kind == GDDungeonGenerator.CORRIDOR) {
                state.variables.set(item.gdObject, "__DungeonGenerator.IsRoomEntrance", (map.entrance(cell) ? 1 : 0));
            } else if (kind == GDDungeonGenerator.FLOOR && GDDungeonGenerator.enabled(call.p(13))) {
                state.variables.set(item.gdObject, "__DungeonGenerator.Neighbors", map.neighbors(cell));
            }
        }
        return true;
    }

    // throws Exception
    private static function place(state : GDInstructionState, factory : GDExtensionObjectList, image : String, layer : String, x : Int, y : Int, width : Int, height : Int) : GDGameLayer {
        final item : GDGameLayer = factory.createSized(state, x, y, layer, width, height, ((image.length == 0) ? GDObject.NO_SHARED_FRAME : state.worldImage(image)));
        item.setTextGeometry(width, height);
        item.viewZoom = state.cameraZoom(layer);
        item.viewOriginX = state.cameraLeft(layer);
        item.viewOriginY = state.cameraTop(layer);
        return item;
    }

}

