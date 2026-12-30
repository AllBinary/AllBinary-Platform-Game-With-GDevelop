// Generated Code Do Not Modify
// package org.allbinary.game.layer

// One editable square-tile layer, with shared visual and platform state. 
::GDMutableGrid <- class(::JObject) {
    static jclassname = "GDMutableGrid";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDMutableGrid"];
    columns = 0;
    rows = 0;
    size = 0;
    stride = 0;
    ids = null;
    source = null;
    picture = null;
    solid = null;
    bounds = null;

    function initFields_GDMutableGrid() {
        ;
        ;
        ;
        ;
        this.ids = ::jnewarray(0, 0);
        this.source = ::jnewarray(0, 0);
        this.picture = ::jnewarray(0, 0);
        this.solid = ::jnewarray(0, false);
        this.bounds = ::jnewarray(0, 0);
    }
    function staticGet_EMPTY() {
        if (::GDMutableGrid.jclinitstate[0] != 3) {
            ::jclinit(::GDMutableGrid);
            if (!("GDMutableGrid.EMPTY" in ::jstatic)) {
                ::jstatic["GDMutableGrid.EMPTY"] <- null;
                ::jstatic["GDMutableGrid.EMPTY"] <- ::GDMutableGrid().jinit_GDMutableGrid_0();
            }
        }
        return ::jstatic["GDMutableGrid.EMPTY"];
    }
    function staticSet_EMPTY(value) {
        if (::GDMutableGrid.jclinitstate[0] != 3) ::jclinit(::GDMutableGrid);
        ::jstatic["GDMutableGrid.EMPTY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDMutableGrid, ["EMPTY"]);
    }
    

    function jinit_GDMutableGrid_0() {
        if (::GDMutableGrid.jclinitstate[0] != 3) ::jclinit(::GDMutableGrid);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDMutableGrid();
        return this;
    }
    

    function jinit_GDMutableGrid_7(map, resource, columns, rows, size, cells, collision) {
        if (::GDMutableGrid.jclinitstate[0] != 3) ::jclinit(::GDMutableGrid);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDMutableGrid();
        this.columns = columns;
        this.rows = rows;
        this.size = size;
        local image = ::GDWorldImage.load_1(resource);
        this.stride = image.getWidth_0();
        this.source = ::jnewarray(::jint(this.stride * image.getHeight_0()), 0);
        image.getRGB_7(this.source, 0, this.stride, 0, 0, this.stride, image.getHeight_0());
        this.solid = ::jnewarray(::jint(::jint(this.stride / size) * (::jint(image.getHeight_0() / size))), false);
        foreach (token in ::jforeach(::jcall(collision, "split_1", ","))) {
            if (!::jcall(::jcall(token, "trim_0"), "isEmpty_0")) {
                this.solid[::Integer.parseInt_1(::jcall(token, "trim_0"))] = true;
            }
        }
        this.picture = ::jnewarray(::jint(::jint(::jint(columns * rows) * size) * size), 0);
        local tokens = ::jcall(cells, "split_1", ",");
        if ((tokens.len() != ::jint(columns * rows))) {
            throw ::IllegalArgumentException().jinit_IllegalArgumentException_1("Bad grid length");
        }
        this.ids = ::jnewarray(tokens.len(), 0);
        for (local i = 0; (i < this.ids.len()); i++) {
            this.ids[i] = ::Integer.parseInt_1(tokens[i]);
            this.copyCell_1(i);
        }
        this.rebuild_1(map);
        return this;
    }
    

    function copyCell_1(at) {
        local id = this.ids[at];
        local across = ::jint(this.stride / this.size);
        local from = ::jint((::jint(::jint(::jint(id / across) * this.stride) + (id % across))) * this.size);
        local width = ::jint(this.columns * this.size);
        local to = ::jint((::jint(::jint(::jint(at / this.columns) * width) + (at % this.columns))) * this.size);
        for (local y = 0; (y < this.size); y++) {
            if ((id < 0)) {
                ::Arrays.fill_4(this.picture, ::jint(to + ::jint(y * width)), ::jint(::jint(to + ::jint(y * width)) + this.size), 0);
            } else {
                ::System.arraycopy_5(this.source, ::jint(from + ::jint(y * this.stride)), this.picture, ::jint(to + ::jint(y * width)), this.size);
            }
        }
    }
    

    function rebuild_1(map) {
        map.worldImage[0].setFrame_1(this.picture);
        local rectangles = ::jnewarray(::jint(this.ids.len() * 4), 0);
        local used = 0;
        for (local i = 0; (i < this.ids.len()); i++) {
            local id = this.ids[i];
            if (((id < 0) || !this.solid[id])) {
                continue;
            }
            local x = (i % this.columns);
            local y = ::jint(i / this.columns);
            local left = ::jint(::jint(x * map.gdObject.width) / this.columns);
            local top = ::jint(::jint(y * map.gdObject.height) / this.rows);
            rectangles[used++] = left;
            rectangles[used++] = top;
            { let jix1 = used++; rectangles[jix1] = ::jint(::jint(::jint((::jint(x + 1)) * map.gdObject.width) / this.columns) - left) };
            { let jix1 = used++; rectangles[jix1] = ::jint(::jint(::jint((::jint(y + 1)) * map.gdObject.height) / this.rows) - top) };
        }
        this.bounds = ::Arrays.copyOf_2(rectangles, used);
        map.tileSurfaces = ::Arrays.copyOf_2(this.bounds, this.bounds.len());
        for (local r = 0; (r < used); r += (r <= 2147483643 ? 4 : 4 - 4294967296)) {
            map.tileSurfaces[::jint(r + 2)] = ::jint(map.tileSurfaces[::jint(r + 2)] + map.tileSurfaces[r]);
            map.tileSurfaces[::jint(r + 3)] = ::jint(map.tileSurfaces[::jint(r + 3)] + map.tileSurfaces[::jint(r + 1)]);
        }
    }
    

    function at_2(map, cursor) {
        local x = ::jint(cursor.gdObject.CenterX_0() - map.gdObject.X_0());
        local y = ::jint(cursor.gdObject.CenterY_0() - map.gdObject.Y_0());
        if (((((x < 0) || (y < 0)) || (x >= map.gdObject.width)) || (y >= map.gdObject.height))) {
            return ::jint(-1);
        }
        return ::jint(::jint((::jint(::jint(y * this.rows) / map.gdObject.height)) * this.columns) + ::jint(::jint(x * this.columns) / map.gdObject.width));
    }
    

    function id_1(cell) {
        return (((cell < 0) || (cell >= this.ids.len())) ? ::jint(-1) : this.ids[cell]);
    }
    

    function set_3(map, cell, value) {
        if ((((((cell < 0) || (cell >= this.ids.len())) || (value < ::jint(-1))) || (value >= this.solid.len())) || (this.ids[cell] == value))) {
            return;
        }
        this.ids[cell] = value;
        this.copyCell_1(cell);
        this.rebuild_1(map);
    }
    

    function snap_3(map, cursor, cell) {
        if ((cell < 0)) {
            return;
        }
        local x = ::jint(map.gdObject.X_0() + ::jint(::jint((::jint(::jint(2 * ((cell % this.columns))) + 1)) * map.gdObject.width) / (::jint(2 * this.columns))));
        local y = ::jint(map.gdObject.Y_0() + ::jint(::jint((::jint(::jint(2 * (::jint(cell / this.columns))) + 1)) * map.gdObject.height) / (::jint(2 * this.rows))));
        cursor.setPosition_3(::jint(x - (cursor.gdObject.width / 2)), ::jint(y - (cursor.gdObject.height / 2)), cursor.getZP_0());
        cursor.updateGDObject_1(0);
    }
}


