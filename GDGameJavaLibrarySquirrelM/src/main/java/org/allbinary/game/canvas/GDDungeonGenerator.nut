// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Event extension implemented with tile coordinates. Positive cells are one-based room IDs. 
class GDDungeonGenerator extends ::JObject {
    static jclassname = "GDDungeonGenerator";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    random = null;
    width = 0;
    height = 0;
    tiles = null;
    rooms = null;
    steps = 0;
    restarts = 0;

    function initFields_GDDungeonGenerator() {
        ;
        ;
        ;
        ;
        this.rooms = ::ArrayList().jinit_ArrayList_0();
        ;
        ;
    }
    function staticGet_CORRIDOR() {
        if (!("GDDungeonGenerator.CORRIDOR" in ::jstatic)) {
            ::jstatic["GDDungeonGenerator.CORRIDOR"] <- 0;
            ::jstatic["GDDungeonGenerator.CORRIDOR"] <- jint(-1);
        }
        return ::jstatic["GDDungeonGenerator.CORRIDOR"];
    }
    function staticSet_CORRIDOR(value) {
        ::jstatic["GDDungeonGenerator.CORRIDOR"] <- value;
        return value;
    };
    function staticGet_FLOOR() {
        if (!("GDDungeonGenerator.FLOOR" in ::jstatic)) {
            ::jstatic["GDDungeonGenerator.FLOOR"] <- 0;
            ::jstatic["GDDungeonGenerator.FLOOR"] <- jint(-2);
        }
        return ::jstatic["GDDungeonGenerator.FLOOR"];
    }
    function staticSet_FLOOR(value) {
        ::jstatic["GDDungeonGenerator.FLOOR"] <- value;
        return value;
    };
    function staticGet_MAX_CELLS() {
        if (!("GDDungeonGenerator.MAX_CELLS" in ::jstatic)) {
            ::jstatic["GDDungeonGenerator.MAX_CELLS"] <- 0;
            ::jstatic["GDDungeonGenerator.MAX_CELLS"] <- 65536;
        }
        return ::jstatic["GDDungeonGenerator.MAX_CELLS"];
    }
    function staticSet_MAX_CELLS(value) {
        ::jstatic["GDDungeonGenerator.MAX_CELLS"] <- value;
        return value;
    };
    

    function jinit_GDDungeonGenerator_3(width, height, random) {
        base.jinit_JObject_0();
        this.initFields_GDDungeonGenerator();
        if ((((width < 3) || (height < 3)) || (width > jint(::GDDungeonGenerator.staticGet_MAX_CELLS() / height)))) {
            throw ::IllegalArgumentException().jinit_IllegalArgumentException_1("Invalid dungeon grid");
        }
        this.width = width;
        this.height = height;
        this.tiles = jnewarray(jint(width * height), 0);
        this.random = random;
        return this;
    }
    

    function range_2(min, max) {
        return jint(min + this.random.nextInt_1(::Math.max_2(1, jint(jint(max - min) + 1))));
    }
    

    function free_4(x, y, w, h) {
        for (local row = jint(y - 1); (row <= jint(y + h)); row += (row != 2147483647 ? 1 : -4294967295)) {
            for (local col = jint(x - 1); (col <= jint(x + w)); col += (col != 2147483647 ? 1 : -4294967295)) {
                if ((this.tiles[jint(jint(row * this.width) + col)] != 0)) {
                    return false;
                }
            }
        }
        return true;
    }
    

    function rooms_9(count, minW, maxW, minH, maxH, attempts, thickness, loop, extra) {
        if (((minW > jint(this.width - 2)) || (minH > jint(this.height - 2)))) {
            return;
        }
        for (local attempt = 0; ((attempt < attempts) && (this.rooms.size_0() < count)); attempt++) {
            local w = this.range_2(::Math.max_2(1, minW), ::Math.min_2(jint(this.width - 2), maxW));
            local h = this.range_2(::Math.max_2(1, minH), ::Math.min_2(jint(this.height - 2), maxH));
            local x = this.range_2(1, jint(jint(this.width - w) - 1));
            local y = this.range_2(1, jint(jint(this.height - h) - 1));
            if (!this.free_4(x, y, w, h)) {
                continue;
            }
            this.rooms.add_1([x, y, w, h]);
            for (local row = y; (row < jint(y + h)); row++) {
                for (local col = x; (col < jint(x + w)); col++) {
                    { local jix1 = jint(jint(row * this.width) + col); this.tiles[jix1] = this.rooms.size_0() };
                }
            }
        }
        local size = this.rooms.size_0();
        if ((size < 2)) {
            return;
        }
        for (local i = 1; (i < size); i++) {
            this.join_3(jint(i - 1), i, thickness);
        }
        if ((loop && (size > 2))) {
            this.join_3(jint(size - 1), 0, thickness);
        }
        for (local i = 0; (i < extra); i++) {
            local start = this.random.nextInt_1(size);
            this.join_3(start, (size != 0 ? (jint(start + this.range_2(1, jint(size - 1)))) % size : ::jirem((jint(start + this.range_2(1, jint(size - 1)))), 0)), thickness);
        }
    }
    

    function join_3(from, to, thickness) {
        local a = this.rooms.get_1(from);
        local b = this.rooms.get_1(to);
        local x = jint(a[0] + (a[2] / 2));
        local y = jint(a[1] + (a[3] / 2));
        local targetX = jint(b[0] + (b[2] / 2));
        local targetY = jint(b[1] + (b[3] / 2));
        local horizontal = this.random.nextBoolean_0();
        local size = ::Math.max_2(1, ::Math.min_2(thickness, ::Math.min_2(this.width, this.height)));
        while (((x != targetX) || (y != targetY))) {
            if (((x != targetX) && ((horizontal || (y == targetY))))) {
                x = jint(x + ((x < targetX) ? 1 : jint(-1)));
            } else {
                y = jint(y + ((y < targetY) ? 1 : jint(-1)));
            }
            for (local row = ::Math.max_2(1, jint(y - (size / 2))); (row < ::Math.min_2(jint(this.height - 1), jint(y + ((jint(size + 1)) / 2)))); row++) {
                for (local col = ::Math.max_2(1, jint(x - (size / 2))); (col < ::Math.min_2(jint(this.width - 1), jint(x + ((jint(size + 1)) / 2)))); col++) {
                    local cell = jint(jint(row * this.width) + col);
                    if ((this.tiles[cell] == 0)) {
                        this.tiles[cell] = ::GDDungeonGenerator.staticGet_CORRIDOR();
                    }
                }
            }
            this.steps += (this.steps != 2147483647 ? 1 : -4294967295);
        }
    }
    

    function cave_3(fraction, brush, border) {
        local margin = ::Math.max_2(1, border);
        if ((margin > (((::Math.min_2(this.width, this.height) - 1)) / 2))) {
            return;
        }
        local target = ::Math.min_2(jint((jint(this.width - jint(2 * margin))) * (jint(this.height - jint(2 * margin)))), jint(::Math.round_1((::Math.min_2(1, fraction) * this.tiles.len()))));
        local frontier = jnewarray(this.tiles.len(), 0);
        local queued = jnewarray(this.tiles.len(), false);
        local center = jint(jint((this.height / 2) * this.width) + (this.width / 2));
        local head = center;
        frontier[0] = head;
        queued[head] = true;
        local active = 1;
        local carved = 0;
        local retraced = 0;
        local directions = [1, jint(-1), this.width, jint(-this.width)];
        local size = ::Math.max_2(1, ::Math.min_2(brush, ::Math.min_2(this.width, this.height)));
        while (((carved < target) && (active > 0))) {
            if ((retraced >= jint(size * 4))) {
                local index = this.random.nextInt_1(active);
                head = frontier[index];
                { local jix1 = index; frontier[jix1] = frontier[--active] };
                if ((this.tiles[head] != 0)) {
                    continue;
                }
                this.restarts += (this.restarts != 2147483647 ? 1 : -4294967295);
            }
            local previous = carved;
            local x = (this.width != 0 ? head % this.width : ::jirem(head, 0));
            local y = jint(head / this.width);
            for (local row = ::Math.max_2(margin, jint(y - (size / 2))); (row < ::Math.min_2(jint(this.height - margin), jint(y + ((jint(size + 1)) / 2)))); row++) {
                for (local col = ::Math.max_2(margin, jint(x - (size / 2))); (col < ::Math.min_2(jint(this.width - margin), jint(x + ((jint(size + 1)) / 2)))); col++) {
                    local cell = jint(jint(row * this.width) + col);
                    if ((this.tiles[cell] != 0)) {
                        continue;
                    }
                    this.tiles[cell] = ::GDDungeonGenerator.staticGet_FLOOR();
                    carved += (carved != 2147483647 ? 1 : -4294967295);
                    foreach (delta in ::jforeach(directions)) {
                        local next = jint(cell + delta);
                        local nx = (this.width != 0 ? next % this.width : ::jirem(next, 0));
                        local ny = jint(next / this.width);
                        if ((((((!queued[next] && (this.tiles[next] == 0)) && (nx >= margin)) && (nx < jint(this.width - margin))) && (ny >= margin)) && (ny < jint(this.height - margin)))) {
                            { local jix1 = active++; frontier[jix1] = next };
                            queued[next] = true;
                        }
                    }
                }
            }
            this.steps += (this.steps != 2147483647 ? 1 : -4294967295);
            retraced = ((previous == carved) ? jint(retraced + 1) : 0);
            local next = jint(head + directions[this.random.nextInt_1(4)]);
            if ((((((this.width != 0 ? next % this.width : ::jirem(next, 0)) < margin) || ((this.width != 0 ? next % this.width : ::jirem(next, 0)) >= jint(this.width - margin))) || (jint(next / this.width) < margin)) || (jint(next / this.width) >= jint(this.height - margin)))) {
                head = center;
                this.restarts += (this.restarts != 2147483647 ? 1 : -4294967295);
            } else {
                head = next;
            }
        }
    }
    

    function neighbors_1(cell) {
        local count = 0;
        for (local dy = jint(-1); (dy <= 1); dy += (dy != 2147483647 ? 1 : -4294967295)) {
            for (local dx = jint(-1); (dx <= 1); dx += (dx != 2147483647 ? 1 : -4294967295)) {
                local x = jint((this.width != 0 ? cell % this.width : ::jirem(cell, 0)) + dx);
                local y = jint(jint(cell / this.width) + dy);
                if ((((((((dx == 0) && (dy == 0))) || (x < 0)) || (y < 0)) || (x >= this.width)) || (y >= this.height))) {
                    continue;
                }
                local adjacent = this.tiles[jint(jint(y * this.width) + x)];
                if ((adjacent != 0)) {
                    count += (count != 2147483647 ? 1 : -4294967295);
                }
            }
        }
        return count;
    }
    

    function entrance_1(cell) {
        return ((this.tiles[cell] == ::GDDungeonGenerator.staticGet_CORRIDOR()) && (((((this.tiles[jint(cell - 1)] > 0) || (this.tiles[jint(cell + 1)] > 0)) || (this.tiles[jint(cell - this.width)] > 0)) || (this.tiles[jint(cell + this.width)] > 0))));
    }
    

    function enabled_1(value) {
        return (("yes".equalsIgnoreCase_1(value) || "true".equalsIgnoreCase_1(value)) || "1".equals_1(value));
    }
    

    function generate_4(call, cave, objects, images) {
        local tile = jd2i(call.n_1(1));
        local width = jd2i(call.n_1(2));
        local height = jd2i(call.n_1(3));
        if ((((((tile <= 0) || (width < 3)) || (height < 3)) || (width > jint(::GDDungeonGenerator.staticGet_MAX_CELLS() / height))) || (tile > (::Integer.staticGet_MAX_VALUE() / ::Math.max_2(width, height))))) {
            return false;
        }
        local map = ::GDDungeonGenerator().jinit_GDDungeonGenerator_3(width, height, call.state.instanceRandom);
        local layer = ::GDInstructionOperands.unquote_1(call.p_1((cave ? 6 : 8)));
        local clear = ::GDDungeonGenerator.enabled_1(call.p_1((cave ? 11 : 19)));
        local floor = call.p_1(5);
        local wall = call.p_1((cave ? 12 : 20));
        if ((!objects.containsKey_1(floor) || ((!cave && !objects.containsKey_1(call.p_1(6)))))) {
            return false;
        }
        if (cave) {
            map.cave_3(call.n_1(8), jd2i(call.n_1(9)), jd2i(call.n_1(10)));
        } else {
            map.rooms_9(jd2i(call.n_1(7)), jd2i(call.n_1(9)), jd2i(call.n_1(10)), jd2i(call.n_1(11)), jd2i(call.n_1(12)), jd2i(call.n_1(15)), jd2i(call.n_1(17)), ::GDDungeonGenerator.enabled_1(call.p_1(16)), jd2i(call.n_1(18)));
        }
        call.variables.set_3(call.scene, "__DungeonGenerator.StepsTaken", map.steps);
        call.variables.set_3(call.scene, "__DungeonGenerator.WalkerRestarts", map.restarts);
        local state = call.state;
        if (state.dungeonLayers.add_1(layer)) {
            state.centerWorldView_3(layer, ((jint(jint(width * tile) - call.util.SceneWindowWidth_0())) / 2), ((jint(jint(height * tile) - call.util.SceneWindowHeight_0())) / 2));
            local preview = call.numericVariable_2(call.scene, "ZoomTarget");
            if ((preview > 0.0)) {
                state.setCameraZoom_2(layer, preview);
            }
        }
        for (local i = 0; (i < map.rooms.size_0()); i++) {
            local bounds = map.rooms.get_1(i);
            local room = ::GDDungeonGenerator.place_8(state, objects.get_1(floor), images.get_1(floor), layer, jint(tile * bounds[0]), jint(tile * bounds[1]), jint(tile * bounds[2]), jint(tile * bounds[3]));
            state.variables.set_3(room.gdObject, "__DungeonGenerator.RoomID", jint(i + 1));
            state.variables.set_3(room.gdObject, "__DungeonGenerator.RoomWidth", bounds[2]);
            state.variables.set_3(room.gdObject, "__DungeonGenerator.RoomHeight", bounds[3]);
            state.variables.set_3(room.gdObject, "__DungeonGenerator.Visited", true);
        }
        for (local cell = 0; (cell < map.tiles.len()); cell++) {
            local kind = map.tiles[cell];
            if ((kind > 0)) {
                continue;
            }
            local name = null;
            if ((kind == ::GDDungeonGenerator.staticGet_FLOOR())) {
                name = floor;
            } else if ((kind == ::GDDungeonGenerator.staticGet_CORRIDOR())) {
                name = call.p_1(6);
            } else if ((objects.containsKey_1(wall) && (map.neighbors_1(cell) != 0))) {
                name = wall;
            } else if ((!clear && objects.containsKey_1(call.p_1(4)))) {
                name = call.p_1(4);
            } else {
                continue;
            }
            local item = ::GDDungeonGenerator.place_8(state, objects.get_1(name), images.get_1(name), layer, jint(tile * ((width != 0 ? cell % width : ::jirem(cell, 0)))), jint(tile * (jint(cell / width))), tile, tile);
            if ((kind == ::GDDungeonGenerator.staticGet_CORRIDOR())) {
                state.variables.set_3(item.gdObject, "__DungeonGenerator.IsRoomEntrance", (map.entrance_1(cell) ? 1 : 0));
            } else if (((kind == ::GDDungeonGenerator.staticGet_FLOOR()) && ::GDDungeonGenerator.enabled_1(call.p_1(13)))) {
                state.variables.set_3(item.gdObject, "__DungeonGenerator.Neighbors", map.neighbors_1(cell));
            }
        }
        return true;
    }
    

    function place_8(state, factory, image, layer, x, y, width, height) {
        local item = factory.createSized_7(state, x, y, layer, width, height, (image.isEmpty_0() ? ::GDObject.staticGet_NO_SHARED_FRAME() : state.worldImage_1(image)));
        item.setTextGeometry_2(width, height);
        item.viewZoom = state.cameraZoom_1(layer);
        item.viewOriginX = state.cameraLeft_1(layer);
        item.viewOriginY = state.cameraTop_1(layer);
        return item;
    }
}


