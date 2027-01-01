// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDDungeonGenerator;

import jall;
static import java_util_ArrayList;
static import java_util_HashMap;
static import java_util_Random;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_game_canvas_GDInstructionOperands;
static import org_allbinary_game_canvas_GDInstructionState;
static import org_allbinary_game_canvas_GDExtensionObjectList;
static import org_allbinary_game_canvas_GDInstruction;

//Event extension implemented with tile coordinates. Positive cells are one-based room IDs.
final class GDDungeonGenerator : JObjectBase
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias HashMap = java_util_HashMap.HashMap;
    alias Random = java_util_Random.Random;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias GDInstructionOperands = org_allbinary_game_canvas_GDInstructionOperands.GDInstructionOperands;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    alias GDExtensionObjectList = org_allbinary_game_canvas_GDExtensionObjectList.GDExtensionObjectList;
    alias GDInstruction = org_allbinary_game_canvas_GDInstruction.GDInstruction;
    private Random random; alias random_jfield = random;
    int width; alias width_jfield = width;
    int height; alias height_jfield = height;
    int[] tiles; alias tiles_jfield = tiles;
    ArrayList rooms_jfield;
    int steps; alias steps_jfield = steps;
    int restarts; alias restarts_jfield = restarts;
    enum int CORRIDOR = -1;
    enum int FLOOR = -2;
    enum int MAX_CELLS = 65536;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDDungeonGenerator()
{
    this.rooms_jfield = new ArrayList();
}
    

    this(int width, int height, Random random)
    {
        this.jfields_GDDungeonGenerator();
        if (width < 3 || height < 3 || width > jdiv(GDDungeonGenerator.MAX_CELLS, height)) {
            throw jthrowable(new JIllegalArgumentException("Invalid dungeon grid"));
        }
        this.width_jfield = width;
        this.height_jfield = height;
        this.tiles = jnewArray!(int[])(width * height);
        this.random = random;
    }
    

    private int range(int min, int max)
    {
        return min + this.random.nextInt(Math.max(1, max - min + 1));
    }
    

    private bool free(int x, int y, int w, int h)
    {
        for (int row = y - 1; row <= y + h; row++) {
            for (int col = x - 1; col <= x + w; col++) {
                if (this.tiles[row * this.width_jfield + col] != 0) {
                    return false;
                }
            }
        }
        return true;
    }
    

    void rooms(int count, int minW, int maxW, int minH, int maxH, int attempts, int thickness, bool loop, int extra)
    {
        if (minW > this.width_jfield - 2 || minH > this.height_jfield - 2) {
            return;
        }
        for (int attempt = 0; attempt < attempts && this.rooms_jfield.size() < count; attempt++) {
            int w = this.range(Math.max(1, minW), Math.min(this.width_jfield - 2, maxW));
            int h = this.range(Math.max(1, minH), Math.min(this.height_jfield - 2, maxH));
            int x = this.range(1, this.width_jfield - w - 1);
            int y = this.range(1, this.height_jfield - h - 1);
            if (!this.free(x, y, w, h)) {
                continue;
            }
            this.rooms_jfield.add(jboxAny(jtyped(cast(int[])[x, y, w, h])));
            for (int row = y; row < y + h; row++) {
                for (int col = x; col < x + w; col++) {
                    this.tiles[row * this.width_jfield + col] = this.rooms_jfield.size();
                }
            }
        }
        int size = this.rooms_jfield.size();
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
            int start = this.random.nextInt(size);
            this.join(start, jrem((start + this.range(1, size - 1)), size), thickness);
        }
    }
    

    private void join(int from, int to, int thickness)
    {
        int[] a = jarrayOf!(int[])(this.rooms_jfield.get(from));
        int[] b = jarrayOf!(int[])(this.rooms_jfield.get(to));
        int x = a[0] + a[2] / 2;
        int y = a[1] + a[3] / 2;
        int targetX = b[0] + b[2] / 2;
        int targetY = b[1] + b[3] / 2;
        bool horizontal = this.random.nextBoolean();
        int size = Math.max(1, Math.min(thickness, Math.min(this.width_jfield, this.height_jfield)));
        while (x != targetX || y != targetY) {
            if (x != targetX && (horizontal || y == targetY)) {
                x += (x < targetX ? 1 : -1);
            } else {
                y += (y < targetY ? 1 : -1);
            }
            for (int row = Math.max(1, y - size / 2); row < Math.min(this.height_jfield - 1, y + (size + 1) / 2); row++) {
                for (int col = Math.max(1, x - size / 2); col < Math.min(this.width_jfield - 1, x + (size + 1) / 2); col++) {
                    int cell = row * this.width_jfield + col;
                    if (this.tiles[cell] == 0) {
                        this.tiles[cell] = GDDungeonGenerator.CORRIDOR;
                    }
                }
            }
            this.steps++;
        }
    }
    

    void cave(double fraction, int brush, int border)
    {
        int margin = Math.max(1, border);
        if (margin > (Math.min(this.width_jfield, this.height_jfield) - 1) / 2) {
            return;
        }
        int target = Math.min((this.width_jfield - 2 * margin) * (this.height_jfield - 2 * margin), jprim!(int)(Math.round(Math.min(1, fraction) * cast(int) this.tiles.length)));
        int[] frontier = jnewArray!(int[])(cast(int) this.tiles.length);
        bool[] queued = jnewArray!(bool[])(cast(int) this.tiles.length);
        int center = this.height_jfield / 2 * this.width_jfield + this.width_jfield / 2;
        int head = center;
        frontier[0] = head;
        queued[head] = true;
        int active = 1;
        int carved = 0;
        int retraced = 0;
        int[] directions = jtyped(cast(int[])[1, -1, this.width_jfield, -this.width_jfield]);
        int size = Math.max(1, Math.min(brush, Math.min(this.width_jfield, this.height_jfield)));
        while (carved < target && active > 0) {
            if (retraced >= size * 4) {
                int index = this.random.nextInt(active);
                head = frontier[index];
                frontier[index] = frontier[--active];
                if (this.tiles[head] != 0) {
                    continue;
                }
                this.restarts++;
            }
            int previous = carved;
            int x = jrem(head, this.width_jfield);
            int y = jdiv(head, this.width_jfield);
            for (int row = Math.max(margin, y - size / 2); row < Math.min(this.height_jfield - margin, y + (size + 1) / 2); row++) {
                for (int col = Math.max(margin, x - size / 2); col < Math.min(this.width_jfield - margin, x + (size + 1) / 2); col++) {
                    int cell = row * this.width_jfield + col;
                    if (this.tiles[cell] != 0) {
                        continue;
                    }
                    this.tiles[cell] = GDDungeonGenerator.FLOOR;
                    carved++;
                    foreach (int delta; directions) {
                        int next = cell + delta;
                        int nx = jrem(next, this.width_jfield);
                        int ny = jdiv(next, this.width_jfield);
                        if (!queued[next] && this.tiles[next] == 0 && nx >= margin && nx < this.width_jfield - margin && ny >= margin && ny < this.height_jfield - margin) {
                            frontier[active++] = next;
                            queued[next] = true;
                        }
                    }
                }
            }
            this.steps++;
            retraced = (previous == carved ? retraced + 1 : 0);
            int next = head + directions[this.random.nextInt(4)];
            if (jrem(next, this.width_jfield) < margin || jrem(next, this.width_jfield) >= this.width_jfield - margin || jdiv(next, this.width_jfield) < margin || jdiv(next, this.width_jfield) >= this.height_jfield - margin) {
                head = center;
                this.restarts++;
            } else {
                head = next;
            }
        }
    }
    

    int neighbors(int cell)
    {
        int count = 0;
        for (int dy = -1; dy <= 1; dy++) {
            for (int dx = -1; dx <= 1; dx++) {
                int x = jrem(cell, this.width_jfield) + dx;
                int y = jdiv(cell, this.width_jfield) + dy;
                if ((dx == 0 && dy == 0) || x < 0 || y < 0 || x >= this.width_jfield || y >= this.height_jfield) {
                    continue;
                }
                int adjacent = this.tiles[y * this.width_jfield + x];
                if (adjacent != 0) {
                    count++;
                }
            }
        }
        return count;
    }
    

    bool entrance(int cell)
    {
        return this.tiles[cell] == GDDungeonGenerator.CORRIDOR && (this.tiles[cell - 1] > 0 || this.tiles[cell + 1] > 0 || this.tiles[cell - this.width_jfield] > 0 || this.tiles[cell + this.width_jfield] > 0);
    }
    

    static bool enabled(string value)
    {
        return jstring_equalsIgnoreCase("yes", value) || jstring_equalsIgnoreCase("true", value) || jstring_equals("1", value);
    }
    

    static bool generate(GDInstruction call, bool cave, HashMap objects, HashMap images)
    {
        int tile = jdoubleToInt(call.n(1));
        int width = jdoubleToInt(call.n(2));
        int height = jdoubleToInt(call.n(3));
        if (tile <= 0 || width < 3 || height < 3 || width > jdiv(GDDungeonGenerator.MAX_CELLS, height) || tile > jdiv(Integer.MAX_VALUE, Math.max(width, height))) {
            return false;
        }
        GDDungeonGenerator map = new GDDungeonGenerator(width, height, call.state.instanceRandom);
        string layer = GDInstructionOperands.unquote(call.p((cave ? 6 : 8)));
        bool clear = GDDungeonGenerator.enabled(call.p((cave ? 11 : 19)));
        string floor = call.p(5);
        string wall = call.p((cave ? 12 : 20));
        if (!objects.containsKey(jbox(floor)) || (!cave && !objects.containsKey(jbox(call.p(6))))) {
            return false;
        }
        if (cave) {
            map.cave(call.n(8), jdoubleToInt(call.n(9)), jdoubleToInt(call.n(10)));
        } else {
            map.rooms(jdoubleToInt(call.n(7)), jdoubleToInt(call.n(9)), jdoubleToInt(call.n(10)), jdoubleToInt(call.n(11)), jdoubleToInt(call.n(12)), jdoubleToInt(call.n(15)), jdoubleToInt(call.n(17)), GDDungeonGenerator.enabled(call.p(16)), jdoubleToInt(call.n(18)));
        }
        call.variables.set(call.scene, "__DungeonGenerator.StepsTaken", Integer.valueOf(map.steps));
        call.variables.set(call.scene, "__DungeonGenerator.WalkerRestarts", Integer.valueOf(map.restarts));
        GDInstructionState state = call.state;
        if (state.dungeonLayers.add(jbox(layer))) {
            state.centerWorldView(layer, (width * tile - call.util.SceneWindowWidth()) / 2, (height * tile - call.util.SceneWindowHeight()) / 2);
            double preview = call.numericVariable(call.scene, "ZoomTarget");
            if (preview > 0.0) {
                state.setCameraZoom(layer, preview);
            }
        }
        for (int i = 0; i < map.rooms_jfield.size(); i++) {
            int[] bounds = jarrayOf!(int[])(map.rooms_jfield.get(i));
            GDGameLayer room = GDDungeonGenerator.place(state, jcast!(GDExtensionObjectList)(objects.get(jbox(floor))), jstringOf(images.get(jbox(floor))), layer, tile * bounds[0], tile * bounds[1], tile * bounds[2], tile * bounds[3]);
            state.variables.set(room.gdObject, "__DungeonGenerator.RoomID", Integer.valueOf(i + 1));
            state.variables.set(room.gdObject, "__DungeonGenerator.RoomWidth", Integer.valueOf(bounds[2]));
            state.variables.set(room.gdObject, "__DungeonGenerator.RoomHeight", Integer.valueOf(bounds[3]));
            state.variables.set(room.gdObject, "__DungeonGenerator.Visited", Boolean.valueOf(true));
        }
        for (int cell = 0; cell < cast(int) map.tiles.length; cell++) {
            int kind = map.tiles[cell];
            if (kind > 0) {
                continue;
            }
            string name;
            if (kind == GDDungeonGenerator.FLOOR) {
                name = floor;
            } else if (kind == GDDungeonGenerator.CORRIDOR) {
                name = call.p(6);
            } else if (objects.containsKey(jbox(wall)) && map.neighbors(cell) != 0) {
                name = wall;
            } else if (!clear && objects.containsKey(jbox(call.p(4)))) {
                name = call.p(4);
            } else {
                continue;
            }
            GDGameLayer item = GDDungeonGenerator.place(state, jcast!(GDExtensionObjectList)(objects.get(jbox(name))), jstringOf(images.get(jbox(name))), layer, tile * (jrem(cell, width)), tile * (jdiv(cell, width)), tile, tile);
            if (kind == GDDungeonGenerator.CORRIDOR) {
                state.variables.set(item.gdObject, "__DungeonGenerator.IsRoomEntrance", Integer.valueOf((map.entrance(cell) ? 1 : 0)));
            } else if (kind == GDDungeonGenerator.FLOOR && GDDungeonGenerator.enabled(call.p(13))) {
                state.variables.set(item.gdObject, "__DungeonGenerator.Neighbors", Integer.valueOf(map.neighbors(cell)));
            }
        }
        return true;
    }
    

    static GDGameLayer place(GDInstructionState state, GDExtensionObjectList factory, string image, string layer, int x, int y, int width, int height)
    {
        GDGameLayer item = factory.createSized(state, x, y, layer, width, height, (jstring_isEmpty(image) ? GDObject.NO_SHARED_FRAME : state.worldImage(image)));
        item.setTextGeometry(width, height);
        item.viewZoom = state.cameraZoom(layer);
        item.viewOriginX = state.cameraLeft(layer);
        item.viewOriginY = state.cameraTop(layer);
        return item;
    }
}

