/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.Random;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;

/** Event extension implemented with tile coordinates. Positive cells are one-based room IDs. */
@groovy.transform.CompileStatic
final class GDDungeonGenerator {
    @groovy.transform.PackageScope static final int CORRIDOR = -1;

    @groovy.transform.PackageScope static final int FLOOR = -2;

    private static final int MAX_CELLS = 65536;

    private final Random random;

    @groovy.transform.PackageScope final int width;

    @groovy.transform.PackageScope final int height;

    @groovy.transform.PackageScope final int[] tiles;

    @groovy.transform.PackageScope final ArrayList<int[]> rooms = new ArrayList<>();

    @groovy.transform.PackageScope int steps;

    @groovy.transform.PackageScope int restarts;

    GDDungeonGenerator(final int width, final int height, final Random random) {
        if (width < 3 || height < 3 || width > Math.divideExact(GDDungeonGenerator.MAX_CELLS, height)) {
            throw new IllegalArgumentException('Invalid dungeon grid');
        }
        this.@width = width;
        this.@height = height;
        this.@tiles = new int[width * height];
        this.@random = random;
    }

    private int range(final int min, final int max) {
        return min + this.random.nextInt(Math.max(1, max - min + 1));
    }

    private boolean free(final int x, final int y, final int w, final int h) {
        for (int row = y - 1; row <= y + h; row++) {
            for (int col = x - 1; col <= x + w; col++) {
                if (this.tiles[row * this.width + col] != 0) {
                    return false;
                }
            }
        }
        return true;
    }

    @groovy.transform.PackageScope void rooms(final int count, final int minW, final int maxW, final int minH, final int maxH, final int attempts, final int thickness, final boolean loop, final int extra) {
        if (minW > this.width - 2 || minH > this.height - 2) {
            return;
        }
        for (int attempt = 0; attempt < attempts && this.rooms.size() < count; attempt++) {
            final int w = this.range(Math.max(1, minW), Math.min(this.width - 2, maxW));
            final int h = this.range(Math.max(1, minH), Math.min(this.height - 2, maxH));
            final int x = this.range(1, this.width - w - 1);
            final int y = this.range(1, this.height - h - 1);
            if (!this.free(x, y, w, h)) {
                continue;
            }
            this.rooms.add(new int[] {x, y, w, h});
            for (int row = y; row < y + h; row++) {
                for (int col = x; col < x + w; col++) {
                    this.tiles[row * this.width + col] = this.rooms.size();
                }
            }
        }
        final int size = this.rooms.size();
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
            this.join(start, (start + this.range(1, size - 1)) % size, thickness);
        }
    }

    private void join(final int from, final int to, final int thickness) {
        final int[] a = this.rooms.get(from);
        final int[] b = this.rooms.get(to);
        int x = a[0] + Math.divideExact(a[2], 2);
        int y = a[1] + Math.divideExact(a[3], 2);
        final int targetX = b[0] + Math.divideExact(b[2], 2);
        final int targetY = b[1] + Math.divideExact(b[3], 2);
        final boolean horizontal = this.random.nextBoolean();
        final int size = Math.max(1, Math.min(thickness, Math.min(this.width, this.height)));
        while (x != targetX || y != targetY) {
            if (x != targetX && (horizontal || y == targetY)) {
                x += x < targetX ? 1 : -1;
            } else {
                y += y < targetY ? 1 : -1;
            }
            for (int row = Math.max(1, y - Math.divideExact(size, 2)); row < Math.min(this.height - 1, y + Math.divideExact((size + 1), 2)); row++) {
                for (int col = Math.max(1, x - Math.divideExact(size, 2)); col < Math.min(this.width - 1, x + Math.divideExact((size + 1), 2)); col++) {
                    final int cell = row * this.width + col;
                    if (this.tiles[cell] == 0) {
                        this.tiles[cell] = GDDungeonGenerator.CORRIDOR;
                    }
                }
            }
            this.steps++;
        }
    }

    /** A walker that cannot advance resumes at a random edge of its connected component. */
    @groovy.transform.PackageScope void cave(final double fraction, final int brush, final int border) {
        final int margin = Math.max(1, border);
        if (margin > Math.divideExact((Math.min(this.width, this.height) - 1), 2)) {
            return;
        }
        final int target = Math.min((this.width - 2 * margin) * (this.height - 2 * margin), ((int) Math.round(Math.min(1, fraction) * this.tiles.length)));
        final int[] frontier = new int[this.tiles.length];
        final boolean[] queued = new boolean[this.tiles.length];
        final int center = Math.divideExact(this.height, 2) * this.width + Math.divideExact(this.width, 2);
        int head = center;
        frontier[0] = head;
        queued[head] = true;
        int active = 1;
        int carved = 0;
        int retraced = 0;
        final int[] directions = new int[] {1, -1, this.width, -this.width};
        final int size = Math.max(1, Math.min(brush, Math.min(this.width, this.height)));
        while (carved < target && active > 0) {
            // at a queued edge to finish even at a requested density of 100%.
            if (retraced >= size * 4) {
                final int index = this.random.nextInt(active);
                head = frontier[index];
                frontier[index] = frontier[--active];
                if (this.tiles[head] != 0) {
                    continue;
                }
                this.restarts++;
            }
            final int previous = carved;
            final int x = head % this.width;
            final int y = Math.divideExact(head, this.width);
            for (int row = Math.max(margin, y - Math.divideExact(size, 2)); row < Math.min(this.height - margin, y + Math.divideExact((size + 1), 2)); row++) {
                for (int col = Math.max(margin, x - Math.divideExact(size, 2)); col < Math.min(this.width - margin, x + Math.divideExact((size + 1), 2)); col++) {
                    final int cell = row * this.width + col;
                    if (this.tiles[cell] != 0) {
                        continue;
                    }
                    this.tiles[cell] = GDDungeonGenerator.FLOOR;
                    carved++;
                    for (final int delta : directions) {
                        final int next = cell + delta;
                        final int nx = next % this.width;
                        final int ny = Math.divideExact(next, this.width);
                        if (!queued[next] && this.tiles[next] == 0 && nx >= margin && nx < this.width - margin && ny >= margin && ny < this.height - margin) {
                            frontier[active++] = next;
                            queued[next] = true;
                        }
                    }
                }
            }
            this.steps++;
            retraced = previous == carved ? retraced + 1 : 0;
            final int next = head + directions[this.random.nextInt(4)];
            if (next % this.width < margin || next % this.width >= this.width - margin || Math.divideExact(next, this.width) < margin || Math.divideExact(next, this.width) >= this.height - margin) {
                head = center;
                this.restarts++;
            } else {
                head = next;
            }
        }
    }

    @groovy.transform.PackageScope int neighbors(final int cell) {
        int count = 0;
        for (int dy = -1; dy <= 1; dy++) {
            for (int dx = -1; dx <= 1; dx++) {
                final int x = cell % this.width + dx;
                final int y = Math.divideExact(cell, this.width) + dy;
                if ((dx == 0 && dy == 0) || x < 0 || y < 0 || x >= this.width || y >= this.height) {
                    continue;
                }
                final int adjacent = this.tiles[y * this.width + x];
                if (adjacent != 0) {
                    count++;
                }
            }
        }
        return count;
    }

    @groovy.transform.PackageScope boolean entrance(final int cell) {
        return this.tiles[cell] == GDDungeonGenerator.CORRIDOR && (this.tiles[cell - 1] > 0 || this.tiles[cell + 1] > 0 || this.tiles[cell - this.width] > 0 || this.tiles[cell + this.width] > 0);
    }

    private static boolean enabled(final String value) {
        return 'yes'.equalsIgnoreCase(value) || 'true'.equalsIgnoreCase(value) || '1'.equals(value);
    }

    @groovy.transform.PackageScope static boolean generate(final GDInstruction call, final boolean cave, final HashMap<String, GDExtensionObjectList> objects, final HashMap<String, String> images) throws Exception {
        final int tile = ((int) call.n(1));
        final int width = ((int) call.n(2));
        final int height = ((int) call.n(3));
        if (tile <= 0 || width < 3 || height < 3 || width > Math.divideExact(GDDungeonGenerator.MAX_CELLS, height) || tile > Math.divideExact(Integer.MAX_VALUE, Math.max(width, height))) {
            return false;
        }
        final GDDungeonGenerator map = new GDDungeonGenerator(width, height, call.@state.@instanceRandom);
        final String layer = GDInstructionOperands.unquote(call.p(cave ? 6 : 8));
        final boolean clear = GDDungeonGenerator.enabled(call.p(cave ? 11 : 19));
        final String floor = call.p(5);
        final String wall = call.p(cave ? 12 : 20);
        if (!objects.containsKey(floor) || (!cave && !objects.containsKey(call.p(6)))) {
            return false;
        }
        if (cave) {
            map.cave(call.n(8), ((int) call.n(9)), ((int) call.n(10)));
        } else {
            map.rooms(((int) call.n(7)), ((int) call.n(9)), ((int) call.n(10)), ((int) call.n(11)), ((int) call.n(12)), ((int) call.n(15)), ((int) call.n(17)), GDDungeonGenerator.enabled(call.p(16)), ((int) call.n(18)));
        }
        call.@variables.set(call.@scene, '__DungeonGenerator.StepsTaken', map.@steps);
        call.@variables.set(call.@scene, '__DungeonGenerator.WalkerRestarts', map.@restarts);
        final GDInstructionState state = call.@state;
        if (state.@dungeonLayers.add(layer)) {
            state.centerWorldView(layer, Math.divideExact((width * tile - call.@util.SceneWindowWidth()), 2), Math.divideExact((height * tile - call.@util.SceneWindowHeight()), 2));
            final double preview = call.numericVariable(call.@scene, 'ZoomTarget');
            if (preview > 0) {
                state.setCameraZoom(layer, preview);
            }
        }
        for (int i = 0; i < map.@rooms.size(); i++) {
            final int[] bounds = map.@rooms.get(i);
            final GDGameLayer room = GDDungeonGenerator.place(state, objects.get(floor), images.get(floor), layer, tile * bounds[0], tile * bounds[1], tile * bounds[2], tile * bounds[3]);
            state.@variables.set(room.@gdObject, '__DungeonGenerator.RoomID', i + 1);
            state.@variables.set(room.@gdObject, '__DungeonGenerator.RoomWidth', bounds[2]);
            state.@variables.set(room.@gdObject, '__DungeonGenerator.RoomHeight', bounds[3]);
            state.@variables.set(room.@gdObject, '__DungeonGenerator.Visited', true);
        }
        for (int cell = 0; cell < map.@tiles.length; cell++) {
            final int kind = map.@tiles[cell];
            if (kind > 0) {
                continue;
            }
            String name;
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
            final GDGameLayer item = GDDungeonGenerator.place(state, objects.get(name), images.get(name), layer, tile * (cell % width), tile * (Math.divideExact(cell, width)), tile, tile);
            if (kind == GDDungeonGenerator.CORRIDOR) {
                state.@variables.set(item.@gdObject, '__DungeonGenerator.IsRoomEntrance', map.entrance(cell) ? 1 : 0);
            } else if (kind == GDDungeonGenerator.FLOOR && GDDungeonGenerator.enabled(call.p(13))) {
                state.@variables.set(item.@gdObject, '__DungeonGenerator.Neighbors', map.neighbors(cell));
            }
        }
        return true;
    }

    private static GDGameLayer place(final GDInstructionState state, final GDExtensionObjectList factory, final String image, final String layer, final int x, final int y, final int width, final int height) throws Exception {
        final GDGameLayer item = factory.createSized(state, x, y, layer, width, height, image.isEmpty() ? GDObject.NO_SHARED_FRAME : state.worldImage(image));
        item.setTextGeometry(width, height);
        item.@viewZoom = state.cameraZoom(layer);
        item.@viewOriginX = state.cameraLeft(layer);
        item.@viewOriginY = state.cameraTop(layer);
        return item;
    }

}


