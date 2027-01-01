// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using Random = java.util.Random;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using GDObject = org.allbinary.game.layout.GDObject;

namespace org.allbinary.game.canvas;

// Event extension implemented with tile coordinates. Positive cells are one-based room IDs. 
public class GDDungeonGenerator
{
    public const int CORRIDOR = -1;
    public const int FLOOR = -2;
    private const int MAX_CELLS = 65536;
    private readonly Random random;
    public readonly int width;
    public readonly int height;
    public readonly int[] tiles;
    public readonly ArrayList<int[]> roomsField = new ArrayList<int[]>();
    public int steps = 0;
    public int restarts = 0;
    public GDDungeonGenerator(int width, int height, Random random)
    {
        if (width < 3 || height < 3 || width > JavaOps.div(GDDungeonGenerator.MAX_CELLS, height)) {
            throw new ArgumentException("Invalid dungeon grid");
        }
        this.width = width;
        this.height = height;
        this.tiles = new int[width * height];
        this.random = random;
    }

    private int range(int min, int max)
    {
        return min + this.random.nextInt(Math.Max(1, max - min + 1));
    }

    private bool free(int x, int y, int w, int h)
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

    public virtual void rooms(int count, int minW, int maxW, int minH, int maxH, int attempts, int thickness, bool loop, int extra)
    {
        if (minW > this.width - 2 || minH > this.height - 2) {
            return;
        }
        for (int attempt = 0; attempt < attempts && this.roomsField.size() < count; attempt++) {
            int w = this.range(Math.Max(1, minW), Math.Min(this.width - 2, maxW));
            int h = this.range(Math.Max(1, minH), Math.Min(this.height - 2, maxH));
            int x = this.range(1, this.width - w - 1);
            int y = this.range(1, this.height - h - 1);
            if (!this.free(x, y, w, h)) {
                continue;
            }
            this.roomsField.add(new int[] { x, y, w, h });
            for (int row = y; row < y + h; row++) {
                for (int col = x; col < x + w; col++) {
                    this.tiles[row * this.width + col] = this.roomsField.size();
                }
            }
        }
        int size = this.roomsField.size();
        if (size < 2) {
            return;
        }
        for (int i_swtLocal0 = 1; i_swtLocal0 < size; i_swtLocal0++) {
            this.join(i_swtLocal0 - 1, i_swtLocal0, thickness);
        }
        if (loop && size > 2) {
            this.join(size - 1, 0, thickness);
        }
        for (int i_swtLocal1 = 0; i_swtLocal1 < extra; i_swtLocal1++) {
            int start = this.random.nextInt(size);
            this.join(start, JavaOps.rem((start + this.range(1, size - 1)), size), thickness);
        }
    }

    private void join(int from, int to, int thickness)
    {
        int[] a = this.roomsField.get(from);
        int[] b = this.roomsField.get(to);
        int x = a[0] + a[2] / 2;
        int y = a[1] + a[3] / 2;
        int targetX = b[0] + b[2] / 2;
        int targetY = b[1] + b[3] / 2;
        bool horizontal = this.random.nextBoolean();
        int size = Math.Max(1, Math.Min(thickness, Math.Min(this.width, this.height)));
        while (x != targetX || y != targetY) {
            if (x != targetX && (horizontal || y == targetY)) {
                x += (x < targetX ? 1 : -1);
            } else {
                y += (y < targetY ? 1 : -1);
            }
            for (int row = Math.Max(1, y - size / 2); row < Math.Min(this.height - 1, y + (size + 1) / 2); row++) {
                for (int col = Math.Max(1, x - size / 2); col < Math.Min(this.width - 1, x + (size + 1) / 2); col++) {
                    int cell = row * this.width + col;
                    if (this.tiles[cell] == 0) {
                        this.tiles[cell] = GDDungeonGenerator.CORRIDOR;
                    }
                }
            }
            this.steps++;
        }
    }

    public virtual void cave(double fraction, int brush, int border)
    {
        int margin = Math.Max(1, border);
        if (margin > (Math.Min(this.width, this.height) - 1) / 2) {
            return;
        }
        int target = Math.Min((this.width - 2 * margin) * (this.height - 2 * margin), ((int) global::java.lang.JavaMath.round(Math.Min(1, fraction) * this.tiles.Length)));
        int[] frontier = new int[this.tiles.Length];
        bool[] queued = new bool[this.tiles.Length];
        int center = this.height / 2 * this.width + this.width / 2;
        int head = center;
        frontier[0] = head;
        queued[head] = true;
        int active = 1;
        int carved = 0;
        int retraced = 0;
        int[] directions = new int[] { 1, -1, this.width, -this.width };
        int size = Math.Max(1, Math.Min(brush, Math.Min(this.width, this.height)));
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
            int x = JavaOps.rem(head, this.width);
            int y = JavaOps.div(head, this.width);
            for (int row = Math.Max(margin, y - size / 2); row < Math.Min(this.height - margin, y + (size + 1) / 2); row++) {
                for (int col = Math.Max(margin, x - size / 2); col < Math.Min(this.width - margin, x + (size + 1) / 2); col++) {
                    int cell = row * this.width + col;
                    if (this.tiles[cell] != 0) {
                        continue;
                    }
                    this.tiles[cell] = GDDungeonGenerator.FLOOR;
                    carved++;
                    foreach (int delta in directions) {
                        int next_swtLocal2 = cell + delta;
                        int nx = JavaOps.rem(next_swtLocal2, this.width);
                        int ny = JavaOps.div(next_swtLocal2, this.width);
                        if (!queued[next_swtLocal2] && this.tiles[next_swtLocal2] == 0 && nx >= margin && nx < this.width - margin && ny >= margin && ny < this.height - margin) {
                            frontier[active++] = next_swtLocal2;
                            queued[next_swtLocal2] = true;
                        }
                    }
                }
            }
            this.steps++;
            retraced = (previous == carved ? retraced + 1 : 0);
            int next_swtLocal3 = head + directions[this.random.nextInt(4)];
            if (JavaOps.rem(next_swtLocal3, this.width) < margin || JavaOps.rem(next_swtLocal3, this.width) >= this.width - margin || JavaOps.div(next_swtLocal3, this.width) < margin || JavaOps.div(next_swtLocal3, this.width) >= this.height - margin) {
                head = center;
                this.restarts++;
            } else {
                head = next_swtLocal3;
            }
        }
    }

    public virtual int neighbors(int cell)
    {
        int count = 0;
        for (int dy = -1; dy <= 1; dy++) {
            for (int dx = -1; dx <= 1; dx++) {
                int x = JavaOps.rem(cell, this.width) + dx;
                int y = JavaOps.div(cell, this.width) + dy;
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

    public virtual bool entrance(int cell)
    {
        return this.tiles[cell] == GDDungeonGenerator.CORRIDOR && (this.tiles[cell - 1] > 0 || this.tiles[cell + 1] > 0 || this.tiles[cell - this.width] > 0 || this.tiles[cell + this.width] > 0);
    }

    private static bool enabled(string value)
    {
        return string.Equals("yes", value, StringComparison.OrdinalIgnoreCase) || string.Equals("true", value, StringComparison.OrdinalIgnoreCase) || "1".Equals(value);
    }

    // throws Exception
    public static bool generate(GDInstruction call, bool cave, HashMap<string, GDExtensionObjectList> objects, HashMap<string, string> images)
    {
        int tile = ((int) call.n(1));
        int width = ((int) call.n(2));
        int height = ((int) call.n(3));
        if (tile <= 0 || width < 3 || height < 3 || width > JavaOps.div(GDDungeonGenerator.MAX_CELLS, height) || tile > JavaOps.div(int.MaxValue, Math.Max(width, height))) {
            return false;
        }
        GDDungeonGenerator map = new GDDungeonGenerator(width, height, call.state.instanceRandom);
        string layer = GDInstructionOperands.unquote(call.p((cave ? 6 : 8)));
        bool clear = GDDungeonGenerator.enabled(call.p((cave ? 11 : 19)));
        string floor = call.p(5);
        string wall = call.p((cave ? 12 : 20));
        if (!objects.containsKey(floor) || (!cave && !objects.containsKey(call.p(6)))) {
            return false;
        }
        if (cave) {
            map.cave(call.n(8), ((int) call.n(9)), ((int) call.n(10)));
        } else {
            map.rooms(((int) call.n(7)), ((int) call.n(9)), ((int) call.n(10)), ((int) call.n(11)), ((int) call.n(12)), ((int) call.n(15)), ((int) call.n(17)), GDDungeonGenerator.enabled(call.p(16)), ((int) call.n(18)));
        }
        call.variables.set(call.scene, "__DungeonGenerator.StepsTaken", map.steps);
        call.variables.set(call.scene, "__DungeonGenerator.WalkerRestarts", map.restarts);
        GDInstructionState state = call.state;
        if (state.dungeonLayers.add(layer)) {
            state.centerWorldView(layer, (width * tile - call.util.SceneWindowWidth()) / 2, (height * tile - call.util.SceneWindowHeight()) / 2);
            double preview = call.numericVariable(call.scene, "ZoomTarget");
            if (preview > 0.0) {
                state.setCameraZoom(layer, preview);
            }
        }
        for (int i = 0; i < map.roomsField.size(); i++) {
            int[] bounds = map.roomsField.get(i);
            GDGameLayer room = GDDungeonGenerator.place(state, objects.get(floor), images.get(floor), layer, tile * bounds[0], tile * bounds[1], tile * bounds[2], tile * bounds[3]);
            state.variables.set(room.gdObject, "__DungeonGenerator.RoomID", i + 1);
            state.variables.set(room.gdObject, "__DungeonGenerator.RoomWidth", bounds[2]);
            state.variables.set(room.gdObject, "__DungeonGenerator.RoomHeight", bounds[3]);
            state.variables.set(room.gdObject, "__DungeonGenerator.Visited", true);
        }
        for (int cell = 0; cell < map.tiles.Length; cell++) {
            int kind = map.tiles[cell];
            if (kind > 0) {
                continue;
            }
            string name = null;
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
            GDGameLayer item = GDDungeonGenerator.place(state, objects.get(name), images.get(name), layer, tile * (JavaOps.rem(cell, width)), tile * (JavaOps.div(cell, width)), tile, tile);
            if (kind == GDDungeonGenerator.CORRIDOR) {
                state.variables.set(item.gdObject, "__DungeonGenerator.IsRoomEntrance", (map.entrance(cell) ? 1 : 0));
            } else if (kind == GDDungeonGenerator.FLOOR && GDDungeonGenerator.enabled(call.p(13))) {
                state.variables.set(item.gdObject, "__DungeonGenerator.Neighbors", map.neighbors(cell));
            }
        }
        return true;
    }

    // throws Exception
    private static GDGameLayer place(GDInstructionState state, GDExtensionObjectList factory, string image, string layer, int x, int y, int width, int height)
    {
        GDGameLayer item = factory.createSized(state, x, y, layer, width, height, ((image.Length == 0) ? GDObject.NO_SHARED_FRAME : state.worldImage(image)));
        item.setTextGeometry(width, height);
        item.viewZoom = state.cameraZoom(layer);
        item.viewOriginX = state.cameraLeft(layer);
        item.viewOriginY = state.cameraTop(layer);
        return item;
    }

}

