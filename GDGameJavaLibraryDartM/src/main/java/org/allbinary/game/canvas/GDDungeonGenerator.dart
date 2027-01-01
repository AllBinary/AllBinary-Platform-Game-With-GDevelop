// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/java/util/HashMap.dart';
import 'package:allbinary/java/util/Random.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionOperands.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstruction.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDExtensionObjectList.dart';

// Event extension implemented with tile coordinates. Positive cells are one-based room IDs. 
class GDDungeonGenerator {
    static const int CORRIDOR = -1;
    static const int FLOOR = -2;
    static const int MAX_CELLS = 65536;
    late Random random;
    int width = 0;
    int height = 0;
    late List<int> tiles;
    late ArrayList rooms_jfield;
    int steps = 0;
    int restarts = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDDungeonGenerator() {
    
    
    
    
    this.rooms_jfield = ArrayList();
    this.steps = 0;
    this.restarts = 0;
    }
    

    GDDungeonGenerator(int width, int height, Random random) {
        this.initFieldsGDDungeonGenerator();
        if (width < 3 || height < 3 || width > GDDungeonGenerator.MAX_CELLS ~/ height) {
            throw JException('IllegalArgumentException', "Invalid dungeon grid");
        }
        this.width = width;
        this.height = height;
        this.tiles = jTagJavaArray('INT', List<int>.filled(jint(width * height), 0));
        this.random = random;
    }
    

    int range(int min, int max) {
        return jint(min + (this.random.nextInt(JMath.maxInt(1, jint(max - min + 1))) as int));
    }
    

    bool free(int x, int y, int w, int h) {
        for (int row = jint(y - 1); row <= jint(y + h); row = jint(row + 1)) {
            for (int col = jint(x - 1); col <= jint(x + w); col = jint(col + 1)) {
                if (this.tiles[row * this.width + col] != 0) {
                    return false;
                }
            }
        }
        return true;
    }
    

    void rooms(int count, int minW, int maxW, int minH, int maxH, int attempts, int thickness, bool loop, int extra) {
        if (minW > jint(this.width - 2) || minH > jint(this.height - 2)) {
            return;
        }
        for (int attempt = 0; attempt < attempts && this.rooms_jfield.size() < count; attempt = jint(attempt + 1)) {
            final int w = this.range((1 > minW ? 1 : minW), JMath.minInt(jint(this.width - 2), maxW));
            final int h = this.range((1 > minH ? 1 : minH), JMath.minInt(jint(this.height - 2), maxH));
            final int x = this.range(1, jint(this.width - w - 1));
            final int y = this.range(1, jint(this.height - h - 1));
            if (!this.free(x, y, w, h)) {
                continue;
            }
            this.rooms_jfield.add(jTagJavaArray('INT', <int>[x, y, w, h]));
            for (int row = y; row < jint(y + h); row++) {
                for (int col = x; col < jint(x + w); col++) {
                    this.tiles[row * this.width + col] = this.rooms_jfield.size();
                }
            }
        }
        final int size = this.rooms_jfield.size();
        if (size < 2) {
            return;
        }
        for (int i = 1; i < size; i++) {
            this.join(i - 1, i, thickness);
        }
        if (loop && size > 2) {
            this.join(size - 1, 0, thickness);
        }
        for (int i = 0; i < extra; i++) {
            final int start = this.random.nextInt(size);
            this.join(start, (jint((start + (this.range(1, size - 1) as int)))).remainder(size), thickness);
        }
    }
    

    void join(int from, int to, int thickness) {
        final List<int> a = this.rooms_jfield.get(from);
        final List<int> b = this.rooms_jfield.get(to);
        int x = jint(a[0] + (a[2] ~/ 2 as int));
        int y = jint(a[1] + (a[3] ~/ 2 as int));
        final int targetX = jint(b[0] + (b[2] ~/ 2 as int));
        final int targetY = jint(b[1] + (b[3] ~/ 2 as int));
        final bool horizontal = this.random.nextBoolean();
        final int size = JMath.maxInt(1, JMath.minInt(thickness, (this.width < this.height ? this.width : this.height)));
        while (x != targetX || y != targetY) {
            if (x != targetX && (horizontal || y == targetY)) {
                x = jint(x + (x < targetX ? 1 : -1));
            } else {
                y = jint(y + (y < targetY ? 1 : -1));
            }
            for (int row = JMath.maxInt(1, jint(y - size ~/ 2)); row < JMath.minInt(jint(this.height - 1), jint(y + jint((size + 1)) ~/ 2)); row++) {
                for (int col = JMath.maxInt(1, jint(x - size ~/ 2)); col < JMath.minInt(jint(this.width - 1), jint(x + jint((size + 1)) ~/ 2)); col++) {
                    final int cell = jint(row * this.width + col);
                    if (this.tiles[cell] == 0) {
                        this.tiles[cell] = GDDungeonGenerator.CORRIDOR;
                    }
                }
            }
            this.steps = jint(this.steps + 1);
        }
    }
    

    void cave(double fraction, int brush, int border) {
        final int margin = (1 > border ? 1 : border);
        if (margin > jint(((this.width < this.height ? this.width : this.height) - 1)) ~/ 2) {
            return;
        }
        final int target = JMath.minInt(jint((this.width - 2 * margin) * (this.height - 2 * margin)), jint(JMath.round(JMath.minDouble(1.0, fraction) * (this.tiles.length).toDouble())));
        final List<int> frontier = jTagJavaArray('INT', List<int>.filled(this.tiles.length, 0));
        final List<bool> queued = jTagJavaArray('BOOLEAN', List<bool>.filled(this.tiles.length, false));
        final int center = jint(this.height ~/ 2 * this.width + this.width ~/ 2);
        int head = center;
        frontier[0] = head;
        queued[head] = true;
        int active = 1;
        int carved = 0;
        int retraced = 0;
        final List<int> directions = jTagJavaArray('INT', <int>[1, -1, this.width, jint(-this.width)]);
        final int size = JMath.maxInt(1, JMath.minInt(brush, (this.width < this.height ? this.width : this.height)));
        while (carved < target && active > 0) {
            if (retraced >= jint(size * 4)) {
                final int index = this.random.nextInt(active);
                head = frontier[index];
                frontier[index] = frontier[(active = jint(active - 1))];
                if (this.tiles[head] != 0) {
                    continue;
                }
                this.restarts = jint(this.restarts + 1);
            }
            final int previous = carved;
            final int x = (head).remainder(this.width);
            final int y = jint(head ~/ this.width);
            for (int row = JMath.maxInt(margin, jint(y - size ~/ 2)); row < JMath.minInt(jint(this.height - margin), jint(y + jint((size + 1)) ~/ 2)); row++) {
                for (int col = JMath.maxInt(margin, jint(x - size ~/ 2)); col < JMath.minInt(jint(this.width - margin), jint(x + jint((size + 1)) ~/ 2)); col++) {
                    final int cell = jint(row * this.width + col);
                    if (this.tiles[cell] != 0) {
                        continue;
                    }
                    this.tiles[cell] = GDDungeonGenerator.FLOOR;
                    carved = jint(carved + 1);
                    for (int delta in jiterate<int>(directions)) {
                        final int next = jint(cell + delta);
                        final int nx = (next).remainder(this.width);
                        final int ny = jint(next ~/ this.width);
                        if (!queued[next] && this.tiles[next] == 0 && nx >= margin && nx < jint(this.width - margin) && ny >= margin && ny < jint(this.height - margin)) {
                            frontier[active++] = next;
                            queued[next] = true;
                        }
                    }
                }
            }
            this.steps = jint(this.steps + 1);
            retraced = (previous == carved ? jint(retraced + 1) : 0);
            final int next = jint(head + (directions[this.random.nextInt(4)] as int));
            if ((next).remainder(this.width) < margin || (next).remainder(this.width) >= jint(this.width - margin) || jint(next ~/ this.width) < margin || jint(next ~/ this.width) >= jint(this.height - margin)) {
                head = center;
                this.restarts = jint(this.restarts + 1);
            } else {
                head = next;
            }
        }
    }
    

    int neighbors(int cell) {
        int count = 0;
        for (int dy = -1; dy <= 1; dy++) {
            for (int dx = -1; dx <= 1; dx++) {
                final int x = jint((cell).remainder(this.width) + dx);
                final int y = jint(cell ~/ this.width + dy);
                if ((dx == 0 && dy == 0) || x < 0 || y < 0 || x >= this.width || y >= this.height) {
                    continue;
                }
                final int adjacent = this.tiles[y * this.width + x];
                if (adjacent != 0) {
                    count = jint(count + 1);
                }
            }
        }
        return count;
    }
    

    bool entrance(int cell) {
        return this.tiles[cell] == GDDungeonGenerator.CORRIDOR && (this.tiles[cell - 1] > 0 || this.tiles[cell + 1] > 0 || this.tiles[cell - this.width] > 0 || this.tiles[cell + this.width] > 0);
    }
    

    static bool enabled(String value) {
        return ("yes".toLowerCase() == value.toLowerCase()) || ("true".toLowerCase() == value.toLowerCase()) || ("1" == value);
    }
    

    static bool generate(GDInstruction call, bool cave, HashMap objects, HashMap images) {
        final int tile = JMath.toInt32(call.n(1));
        final int width = JMath.toInt32(call.n(2));
        final int height = JMath.toInt32(call.n(3));
        if (tile <= 0 || width < 3 || height < 3 || width > GDDungeonGenerator.MAX_CELLS ~/ height || tile > Integer.MAX_VALUE ~/ (width > height ? width : height)) {
            return false;
        }
        final GDDungeonGenerator map = GDDungeonGenerator(width, height, call.state.instanceRandom);
        final String layer = GDInstructionOperands.unquote(call.p((cave ? 6 : 8)));
        final bool clear = GDDungeonGenerator.enabled(call.p((cave ? 11 : 19)));
        final String floor = call.p(5);
        final String wall = call.p((cave ? 12 : 20));
        if (!objects.containsKey(floor) || (!cave && !objects.containsKey(call.p(6)))) {
            return false;
        }
        if (cave) {
            map.cave(call.n(8), JMath.toInt32(call.n(9)), JMath.toInt32(call.n(10)));
        } else {
            map.rooms(JMath.toInt32(call.n(7)), JMath.toInt32(call.n(9)), JMath.toInt32(call.n(10)), JMath.toInt32(call.n(11)), JMath.toInt32(call.n(12)), JMath.toInt32(call.n(15)), JMath.toInt32(call.n(17)), GDDungeonGenerator.enabled(call.p(16)), JMath.toInt32(call.n(18)));
        }
        call.variables.set(call.scene, "__DungeonGenerator.StepsTaken", map.steps);
        call.variables.set(call.scene, "__DungeonGenerator.WalkerRestarts", map.restarts);
        final GDInstructionState state = call.state;
        if (state.dungeonLayers.add(layer)) {
            state.centerWorldView(layer, jint((width * tile - (call.util.SceneWindowWidth() as int))) ~/ 2, jint((height * tile - (call.util.SceneWindowHeight() as int))) ~/ 2);
            final double preview = call.numericVariable(call.scene, "ZoomTarget");
            if (preview > 0.0) {
                state.setCameraZoom(layer, preview);
            }
        }
        for (int i = 0; i < map.rooms_jfield.size(); i++) {
            final List<int> bounds = map.rooms_jfield.get(i);
            final GDGameLayer room = GDDungeonGenerator.place(state, objects.get(floor), images.get(floor), layer, jint(tile * (bounds[0] as int)), jint(tile * (bounds[1] as int)), jint(tile * (bounds[2] as int)), jint(tile * (bounds[3] as int)));
            state.variables.set(room.gdObject, "__DungeonGenerator.RoomID", i + 1);
            state.variables.set(room.gdObject, "__DungeonGenerator.RoomWidth", bounds[2]);
            state.variables.set(room.gdObject, "__DungeonGenerator.RoomHeight", bounds[3]);
            state.variables.set(room.gdObject, "__DungeonGenerator.Visited", true);
        }
        for (int cell = 0; cell < map.tiles.length; cell++) {
            final int kind = map.tiles[cell];
            if (kind > 0) {
                continue;
            }
            late String name;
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
            final GDGameLayer item = GDDungeonGenerator.place(state, objects.get(name), images.get(name), layer, jint(tile * (cell % width)), jint(tile * (cell ~/ width)), tile, tile);
            if (kind == GDDungeonGenerator.CORRIDOR) {
                state.variables.set(item.gdObject, "__DungeonGenerator.IsRoomEntrance", (map.entrance(cell) ? 1 : 0));
            } else if (kind == GDDungeonGenerator.FLOOR && GDDungeonGenerator.enabled(call.p(13))) {
                state.variables.set(item.gdObject, "__DungeonGenerator.Neighbors", map.neighbors(cell));
            }
        }
        return true;
    }
    

    static GDGameLayer place(GDInstructionState state, dynamic factory, dynamic image, String layer, int x, int y, int width, int height) {
        final GDGameLayer item = factory.createSized(state, x, y, layer, width, height, (image.isEmpty ? GDObject.NO_SHARED_FRAME : state.worldImage(image)));
        item.setTextGeometry(width, height);
        item.viewZoom = state.cameraZoom(layer);
        item.viewOriginX = state.cameraLeft(layer);
        item.viewOriginY = state.cameraTop(layer);
        return item;
    }
}

