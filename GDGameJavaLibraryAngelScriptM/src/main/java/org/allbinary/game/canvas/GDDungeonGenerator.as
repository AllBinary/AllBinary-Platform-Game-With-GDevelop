// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Event extension implemented with tile coordinates. Positive cells are one-based room IDs. 
class GDDungeonGenerator : JObjectBase
{
    Random@ random_GDDungeonGenerator;
    int width;
    int height;
    int[]@ tiles;
    ArrayList@ rooms_jfield;
    int steps;
    int restarts;

    // Java field initializers run after the super constructor
    void jfields_GDDungeonGenerator()
    {
    
    
    
    
    @this.rooms_jfield = ArrayList().jinit_ArrayList();
    
    
    }
    

    GDDungeonGenerator@ jinit_GDDungeonGenerator(int width, int height, Random@ random)
    {
        this.jfields_GDDungeonGenerator();
        if (width < 3 || height < 3 || width > (height == -1 ? jdiv(height, GDDungeonGenerator::MAX_CELLS) : GDDungeonGenerator::MAX_CELLS / height)) {
            jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Invalid dungeon grid"));
        }
        this.width = width;
        this.height = height;
        @this.tiles = array<int>(width * height);
        @this.random_GDDungeonGenerator = random;
        return this;
    }
    

    int range(int min, int max)
    {
        return min + this.random_GDDungeonGenerator.nextInt(Math::max(1, max - min + 1));
    }
    

    bool free(int x, int y, int w, int h)
    {
        for (int row = y - 1; row <= y + h; row++) {
            for (int col = x - 1; col <= x + w; col++) {
                if (this.tiles[row * this.width + col] != 0) {
                    return false;
                }
            }
        }
        return true;
    }
    

    void rooms(int count, int minW, int maxW, int minH, int maxH, int attempts, int thickness, bool loop, int extra)
    {
        if (minW > this.width - 2 || minH > this.height - 2) {
            return;
        }
        for (int attempt = 0; attempt < attempts && this.rooms_jfield.size() < count; attempt++) {
            auto jo1 = Math::max(1, minW); int w = this.range(jo1, Math::min(this.width - 2, maxW));
            auto jo2 = Math::max(1, minH); int h = this.range(jo2, Math::min(this.height - 2, maxH));
            int x = this.range(1, this.width - w - 1);
            int y = this.range(1, this.height - h - 1);
            if (!this.free(x, y, w, h)) {
                continue;
            }
            this.rooms_jfield.add(jbox(array<int> = {x, y, w, h}));
            for (int row = y; row < y + h; row++) {
                for (int col = x; col < x + w; col++) {
                    this.tiles[row * this.width + col] = this.rooms_jfield.size();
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
            int start = this.random_GDDungeonGenerator.nextInt(size);
            this.join(start, (size == -1 ? jrem(size, (start + this.range(1, size - 1))) : (start + this.range(1, size - 1)) % size), thickness);
        }
    }
    

    void join(int from, int to, int thickness)
    {
        int[]@ a = jarrayOf_Int(this.rooms_jfield.get(from));
        int[]@ b = jarrayOf_Int(this.rooms_jfield.get(to));
        int x = a[0] + a[2] / 2;
        int y = a[1] + a[3] / 2;
        int targetX = b[0] + b[2] / 2;
        int targetY = b[1] + b[3] / 2;
        bool horizontal = this.random_GDDungeonGenerator.nextBoolean();
        int size = Math::max(1, Math::min(thickness, Math::min(this.width, this.height)));
        while (x != targetX || y != targetY) {
            if (x != targetX && (horizontal || y == targetY)) {
                x += (x < targetX ? 1 : -1);
            } else {
                y += (y < targetY ? 1 : -1);
            }
            for (int row = Math::max(1, y - size / 2); row < Math::min(this.height - 1, y + (size + 1) / 2); row++) {
                for (int col = Math::max(1, x - size / 2); col < Math::min(this.width - 1, x + (size + 1) / 2); col++) {
                    int cell = row * this.width + col;
                    if (this.tiles[cell] == 0) {
                        this.tiles[cell] = GDDungeonGenerator::CORRIDOR;
                    }
                }
            }
            this.steps++;
        }
    }
    

    void cave(double fraction, int brush, int border)
    {
        int margin = Math::max(1, border);
        if (margin > (Math::min(this.width, this.height) - 1) / 2) {
            return;
        }
        int target = Math::min((this.width - 2 * margin) * (this.height - 2 * margin), int(Math::round(Math::min(1, fraction) * int(this.tiles.length()))));
        int[]@ frontier = array<int>(int(this.tiles.length()));
        bool[]@ queued = array<bool>(int(this.tiles.length()));
        int center = this.height / 2 * this.width + this.width / 2;
        int head = center;
        frontier[0] = head;
        queued[head] = true;
        int active = 1;
        int carved = 0;
        int retraced = 0;
        int[]@ directions = array<int> = {1, -1, this.width, -this.width};
        int size = Math::max(1, Math::min(brush, Math::min(this.width, this.height)));
        while (carved < target && active > 0) {
            if (retraced >= size * 4) {
                int index = this.random_GDDungeonGenerator.nextInt(active);
                head = frontier[index];
                frontier[index] = frontier[--active];
                if (this.tiles[head] != 0) {
                    continue;
                }
                this.restarts++;
            }
            int previous = carved;
            int x = (this.width == -1 ? jrem(this.width, head) : head % this.width);
            int y = (this.width == -1 ? jdiv(this.width, head) : head / this.width);
            for (int row = Math::max(margin, y - size / 2); row < Math::min(this.height - margin, y + (size + 1) / 2); row++) {
                for (int col = Math::max(margin, x - size / 2); col < Math::min(this.width - margin, x + (size + 1) / 2); col++) {
                    int cell = row * this.width + col;
                    if (this.tiles[cell] != 0) {
                        continue;
                    }
                    this.tiles[cell] = GDDungeonGenerator::FLOOR;
                    carved++;
                    { auto@ jeach0 = directions; for (uint jindex0 = 0; jindex0 < jeach0.length(); jindex0++) {
                        int delta = jeach0[jindex0];
                        int next = cell + delta;
                        int nx = (this.width == -1 ? jrem(this.width, next) : next % this.width);
                        int ny = (this.width == -1 ? jdiv(this.width, next) : next / this.width);
                        if (!queued[next] && this.tiles[next] == 0 && nx >= margin && nx < this.width - margin && ny >= margin && ny < this.height - margin) {
                            frontier[active++] = next;
                            queued[next] = true;
                        }
                    } }
                }
            }
            this.steps++;
            retraced = (previous == carved ? retraced + 1 : 0);
            int next = head + directions[this.random_GDDungeonGenerator.nextInt(4)];
            if ((this.width == -1 ? jrem(this.width, next) : next % this.width) < margin || (this.width == -1 ? jrem(this.width, next) : next % this.width) >= this.width - margin || (this.width == -1 ? jdiv(this.width, next) : next / this.width) < margin || (this.width == -1 ? jdiv(this.width, next) : next / this.width) >= this.height - margin) {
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
                int x = (this.width == -1 ? jrem(this.width, cell) : cell % this.width) + dx;
                int y = (this.width == -1 ? jdiv(this.width, cell) : cell / this.width) + dy;
                if ((dx == 0 && dy == 0) || x < 0 || y < 0 || x >= this.width || y >= this.height) {
                    continue;
                }
                int adjacent = this.tiles[y * this.width + x];
                if (adjacent != 0) {
                    count++;
                }
            }
        }
        return count;
    }
    

    bool entrance(int cell)
    {
        return this.tiles[cell] == GDDungeonGenerator::CORRIDOR && (this.tiles[cell - 1] > 0 || this.tiles[cell + 1] > 0 || this.tiles[cell - this.width] > 0 || this.tiles[cell + this.width] > 0);
    }
}

namespace GDDungeonGenerator
{
    const int CORRIDOR = -1;
    const int FLOOR = -2;
    const int MAX_CELLS = 65536;
    

    bool enabled(string value)
    {
        return String::equalsIgnoreCase("yes", value) || String::equalsIgnoreCase("true", value) || ("1" == value);
    }
    

    bool generate(GDInstruction@ call, bool cave, HashMap@ objects, HashMap@ images)
    {
        int tile = int(jdoubleToInt(call.n(1)));
        int width = int(jdoubleToInt(call.n(2)));
        int height = int(jdoubleToInt(call.n(3)));
        if (tile <= 0 || width < 3 || height < 3 || width > (height == -1 ? jdiv(height, GDDungeonGenerator::MAX_CELLS) : GDDungeonGenerator::MAX_CELLS / height) || tile > jdiv(Math::max(width, height), Integer::MAX_VALUE)) {
            return false;
        }
        GDDungeonGenerator@ map = GDDungeonGenerator().jinit_GDDungeonGenerator(width, height, call.state.instanceRandom);
        string layer = GDInstructionOperands::unquote(call.p((cave ? 6 : 8)));
        bool clear = GDDungeonGenerator::enabled(call.p((cave ? 11 : 19)));
        string floor = call.p(5);
        string wall = call.p((cave ? 12 : 20));
        if (!objects.containsKey(jbox(floor)) || (!cave && !objects.containsKey(jbox(call.p(6))))) {
            return false;
        }
        if (cave) {
            auto jo3 = call.n(8); auto jo4 = int(jdoubleToInt(call.n(9))); map.cave(jo3, jo4, int(jdoubleToInt(call.n(10))));
        } else {
            auto jo5 = int(jdoubleToInt(call.n(7))); auto jo6 = int(jdoubleToInt(call.n(9))); auto jo7 = int(jdoubleToInt(call.n(10))); auto jo8 = int(jdoubleToInt(call.n(11))); auto jo9 = int(jdoubleToInt(call.n(12))); auto jo10 = int(jdoubleToInt(call.n(15))); auto jo11 = int(jdoubleToInt(call.n(17))); auto jo12 = GDDungeonGenerator::enabled(call.p(16)); map.rooms(jo5, jo6, jo7, jo8, jo9, jo10, jo11, jo12, int(jdoubleToInt(call.n(18))));
        }
        call.variables.set(call.scene, "__DungeonGenerator.StepsTaken", Integer::valueOf(map.steps));
        call.variables.set(call.scene, "__DungeonGenerator.WalkerRestarts", Integer::valueOf(map.restarts));
        GDInstructionState@ state = call.state;
        if (state.dungeonLayers.add(jbox(layer))) {
            auto jo13 = (width * tile - call.util.SceneWindowWidth()) / 2; state.centerWorldView(layer, jo13, (height * tile - call.util.SceneWindowHeight()) / 2);
            double preview = call.numericVariable(call.scene, "ZoomTarget");
            if (0.0 < preview) {
                state.setCameraZoom(layer, preview);
            }
        }
        for (int i = 0; i < map.rooms_jfield.size(); i++) {
            int[]@ bounds = jarrayOf_Int(map.rooms_jfield.get(i));
            GDGameLayer@ room = GDDungeonGenerator::place(state, cast<GDExtensionObjectList>(objects.get(jbox(floor))), jstringOf(images.get(jbox(floor))), layer, tile * bounds[0], tile * bounds[1], tile * bounds[2], tile * bounds[3]);
            state.variables.set(room.gdObject, "__DungeonGenerator.RoomID", Integer::valueOf(i + 1));
            state.variables.set(room.gdObject, "__DungeonGenerator.RoomWidth", Integer::valueOf(bounds[2]));
            state.variables.set(room.gdObject, "__DungeonGenerator.RoomHeight", Integer::valueOf(bounds[3]));
            auto jo14 = room.gdObject; state.variables.set(jo14, "__DungeonGenerator.Visited", Boolean::valueOf(true));
        }
        for (int cell = 0; cell < int(map.tiles.length()); cell++) {
            int kind = map.tiles[cell];
            if (kind > 0) {
                continue;
            }
            string name = "";
            if (kind == GDDungeonGenerator::FLOOR) {
                name = floor;
            } else if (kind == GDDungeonGenerator::CORRIDOR) {
                name = call.p(6);
            } else if (objects.containsKey(jbox(wall)) && map.neighbors(cell) != 0) {
                name = wall;
            } else if (!clear && objects.containsKey(jbox(call.p(4)))) {
                name = call.p(4);
            } else {
                continue;
            }
            GDGameLayer@ item = GDDungeonGenerator::place(state, cast<GDExtensionObjectList>(objects.get(jbox(name))), jstringOf(images.get(jbox(name))), layer, tile * ((width == -1 ? jrem(width, cell) : cell % width)), tile * ((width == -1 ? jdiv(width, cell) : cell / width)), tile, tile);
            if (kind == GDDungeonGenerator::CORRIDOR) {
                state.variables.set(item.gdObject, "__DungeonGenerator.IsRoomEntrance", Integer::valueOf((map.entrance(cell) ? 1 : 0)));
            } else if (kind == GDDungeonGenerator::FLOOR && GDDungeonGenerator::enabled(call.p(13))) {
                state.variables.set(item.gdObject, "__DungeonGenerator.Neighbors", Integer::valueOf(map.neighbors(cell)));
            }
        }
        return true;
    }
    

    GDGameLayer@ place(GDInstructionState@ state, GDExtensionObjectList@ factory, string image, string layer, int x, int y, int width, int height)
    {
        GDGameLayer@ item = factory.createSized(state, x, y, layer, width, height, (image.isEmpty() ? GDObject::NO_SHARED_FRAME : state.worldImage(image)));
        item.setTextGeometry(width, height);
        item.viewZoom = state.cameraZoom(layer);
        item.viewOriginX = state.cameraLeft(layer);
        item.viewOriginY = state.cameraTop(layer);
        return item;
    }
}

