// Generated Code Do Not Modify
// package org.allbinary.game.layer
#allow-switch-statement

// Inverse-square samples in scene space. Render and collision share the same threshold contour. 
::GDMarchingField <- class(::JObject) {
    static jclassname = "GDMarchingField";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDMarchingField"];
    cellWidth = 0.0;
    cellHeight = 0.0;
    threshold = 0.0;
    outside = false;
    interpolated = false;
    territoryBorder = 0.0;
    values = null;
    width = 0;
    height = 0;
    runs = null;
    bounds = null;
    dirty = false;
    hitboxesDirty = false;
    pixels = null;
    fill = 0;
    firstRow = 0;
    lastRow = 0;
    floodQueue = null;

    function initFields_GDMarchingField() {
        ;
        ;
        this.threshold = 1.0;
        ;
        ;
        this.territoryBorder = 19.0;
        ;
        ;
        ;
        this.runs = ::jnewarray(0, 0);
        this.bounds = ::jnewarray(0, 0);
        ;
        ;
        this.pixels = ::jnewarray(0, 0);
        ;
        ;
        ;
        this.floodQueue = ::jnewarray(0, 0);
    }
    function staticGet_EMPTY() {
        if (::GDMarchingField.jclinitstate[0] != 3) {
            ::jclinit(::GDMarchingField);
            if (!("GDMarchingField.EMPTY" in ::jstatic)) {
                ::jstatic["GDMarchingField.EMPTY"] <- null;
                ::jstatic["GDMarchingField.EMPTY"] <- ::GDMarchingField().jinit_GDMarchingField_4(0, 0, 1, 1);
            }
        }
        return ::jstatic["GDMarchingField.EMPTY"];
    }
    function staticSet_EMPTY(value) {
        if (::GDMarchingField.jclinitstate[0] != 3) ::jclinit(::GDMarchingField);
        ::jstatic["GDMarchingField.EMPTY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDMarchingField, ["EMPTY"]);
    }
    

    function setFill_4(red, green, blue, alpha) {
        this.fill = ((((::jint(alpha << (24 & 31))) | (::jint(red << (16 & 31)))) | (::jint(green << (8 & 31)))) | blue);
        this.pixels = ::jnewarray(::jint(this.width * this.height), 0);
        this.dirty = true;
    }
    

    function fillOpacity_0() {
        return ::jint((this.fill & 0xFFFFFFFF) >>> (24 & 31));
    }
    

    function setFillColor_1(color) {
        local next = (((this.fill & ::jint(0xff000000))) | ((color & 0xffffff)));
        if (((this.fill != next) && (this != ::GDMarchingField.staticGet_EMPTY()))) {
            this.fill = next;
            this.dirty = true;
        }
    }
    

    function setFillOpacity_1(opacity) {
        local next = (((this.fill & 0xffffff)) | ((::Math.max_2(0, ::Math.min_2(255, opacity)) << 24)));
        if (((this.fill != next) && (this != ::GDMarchingField.staticGet_EMPTY()))) {
            this.fill = next;
            this.dirty = true;
        }
    }
    

    function threshold_0() {
        return this.threshold;
    }
    

    function cellWidth_0() {
        return this.cellWidth;
    }
    

    function cellHeight_0() {
        return this.cellHeight;
    }
    

    function fillOutside_0() {
        return this.outside;
    }
    

    function setInterpolated_1(value) {
        this.interpolated = value;
    }
    

    function setThreshold_1(threshold) {
        if (((this != ::GDMarchingField.staticGet_EMPTY()) && (this.threshold != threshold))) {
            this.threshold = threshold;
            this.dirty = true;
            this.hitboxesDirty = true;
        }
    }
    

    function setFillOutside_1(value) {
        if (((this != ::GDMarchingField.staticGet_EMPTY()) && (this.outside != value))) {
            this.outside = value;
            this.dirty = true;
        }
    }
    

    function setCellSize_2(width, height) {
        if ((((((this == ::GDMarchingField.staticGet_EMPTY()) || (width < 1.0)) || (height < 1.0)) || ::Double.isNaN_1(width)) || ::Double.isNaN_1(height))) {
            return;
        }
        if (((width != this.cellWidth) || (height != this.cellHeight))) {
            this.cellWidth = width;
            this.cellHeight = height;
            if (this.interpolated) {
                this.clear_0();
            }
            this.dirty = true;
            this.hitboxesDirty = true;
        }
    }
    

    function valueAt_2(x, y) {
        local column = ::jd2i(::Math.floor_1((this.cellWidth != 0 ? x / this.cellWidth : ::jfdiv(x, this.cellWidth))));
        local row = ::jd2i(::Math.floor_1((this.cellHeight != 0 ? y / this.cellHeight : ::jfdiv(y, this.cellHeight))));
        if (((((row < 0) || (column < 0)) || (row >= this.values.len())) || (column >= this.values[0].len()))) {
            return 0.0;
        }
        if (!this.interpolated) {
            return this.values[row][column];
        }
        if (((::jint(row + 1) >= this.rows_0()) || (::jint(column + 1) >= this.columns_0()))) {
            return 0.0;
        }
        local gridX = (this.cellWidth != 0 ? x / this.cellWidth : ::jfdiv(x, this.cellWidth));
        local gridY = (this.cellHeight != 0 ? y / this.cellHeight : ::jfdiv(y, this.cellHeight));
        local weighted = 0.0;
        local total = 0.0;
        for (local v = row; (v <= ::jint(row + 1)); v += (v != 2147483647 ? 1 : -4294967295)) {
            for (local u = column; (u <= ::jint(column + 1)); u += (u != 2147483647 ? 1 : -4294967295)) {
                local distance = ::Math.hypot_2(((u).tofloat() - gridX), ((v).tofloat() - gridY));
                if ((distance == 0.0)) {
                    return this.values[v][u];
                }
                weighted = (weighted + (distance != 0 ? this.values[v][u] / distance : ::jfdiv(this.values[v][u], distance)));
                total = (total + (distance != 0 ? (1.0).tofloat() / distance : ::jfdiv((1.0).tofloat(), distance)));
            }
        }
        return (total != 0 ? weighted / total : ::jfdiv(weighted, total));
    }
    

    function contains_2(x, y) {
        if ((this.interpolated && this.outside)) {
            return (this.valueAt_2(x, y) < this.threshold);
        }
        return (this.valueAt_2(x, y) > this.threshold);
    }
    

    function initializeTerritory_1(border) {
        if ((this == ::GDMarchingField.staticGet_EMPTY())) {
            return;
        }
        this.territoryBorder = border;
        this.clear_0();
        this.stroke_7(0, 0, this.width, 0, border, 1.5, false);
        this.stroke_7(this.width, 0, this.width, this.height, border, 1.5, false);
        this.stroke_7(this.width, this.height, 0, this.height, border, 1.5, false);
        this.stroke_7(0, this.height, 0, 0, border, 1.5, false);
        this.draw_0();
        this.updateHitboxes_0();
    }
    

    function completion_0() {
        local start = (this.territoryBorder * 1.5);
        local strideX = ((((this.width).tofloat() - (2.0 * start))) / (9.0).tofloat());
        local strideY = ((((this.height).tofloat() - (2.0 * start))) / (9.0).tofloat());
        local count = 0;
        for (local y = 0; (y < 10); y++) {
            for (local x = 0; (x < 10); x++) {
                if ((this.valueAt_2((start + ((x).tofloat() * strideX)), (start + ((y).tofloat() * strideY))) > 1.0)) {
                    count += (count != 2147483647 ? 1 : -4294967295);
                }
            }
        }
        return count;
    }
    

    function visit_6(x, y, threshold, fillValue, erase, count) {
        if (((((x < 0) || (x >= this.columns_0())) || (y < 0)) || (y >= this.rows_0()))) {
            return count;
        }
        local old = this.values[y][x];
        if (((old == fillValue) || ((erase ? (old <= threshold) : (old >= threshold))))) {
            return count;
        }
        this.values[y][x] = fillValue;
        this.floodQueue[count] = ::jint(::jint(y * this.columns_0()) + x);
        return ::jint(count + 1);
    }
    

    function flood_6(originX, originY, limit, thickness, cappingRatio, erase) {
        if ((this == ::GDMarchingField.staticGet_EMPTY())) {
            return;
        }
        local columns = this.columns_0();
        local rows = this.rows_0();
        if ((this.floodQueue.len() < ::jint(rows * columns))) {
            this.floodQueue = ::jnewarray(::jint(rows * columns), 0);
        }
        local radius = (this.cellWidth != 0 ? thickness / this.cellWidth : ::jfdiv(thickness, this.cellWidth));
        local fillValue = (erase ? 0 : ::Math.max_2(limit, (((radius * radius) * 1024.0) * 1024.0)));
        local count = this.visit_6(::jint(::Math.round_1((this.cellWidth != 0 ? originX / this.cellWidth : ::jfdiv(originX, this.cellWidth)))), ::jint(::Math.round_1((this.cellHeight != 0 ? originY / this.cellHeight : ::jfdiv(originY, this.cellHeight)))), limit, fillValue, erase, 0);
        if ((count == 0)) {
            return;
        }
        for (local i = 0; (i < count); i++) {
            local x = (this.floodQueue[i] % columns);
            local y = ::jint(this.floodQueue[i] / columns);
            count = this.visit_6(::jint(x - 1), y, limit, fillValue, erase, count);
            count = this.visit_6(::jint(x + 1), y, limit, fillValue, erase, count);
            count = this.visit_6(x, ::jint(y - 1), limit, fillValue, erase, count);
            count = this.visit_6(x, ::jint(y + 1), limit, fillValue, erase, count);
        }
        if (((cappingRatio > 0.0) && (thickness > 0.0))) {
            for (local i = 0; (i < count); i++) {
                local x = (this.floodQueue[i] % columns);
                local y = ::jint(this.floodQueue[i] / columns);
                if (((((((x > 0) && (this.values[y][::jint(x - 1)] != fillValue))) || (((::jint(x + 1) < columns) && (this.values[y][::jint(x + 1)] != fillValue)))) || (((y > 0) && (this.values[::jint(y - 1)][x] != fillValue)))) || (((::jint(y + 1) < rows) && (this.values[::jint(y + 1)][x] != fillValue))))) {
                    this.stroke_7(((x).tofloat() * this.cellWidth), ((y).tofloat() * this.cellHeight), ((x).tofloat() * this.cellWidth), ((y).tofloat() * this.cellHeight), thickness, cappingRatio, erase);
                    this.values[y][x] = fillValue;
                }
            }
        }
        this.dirty = true;
        this.hitboxesDirty = true;
    }
    

    function width_0() {
        return this.width;
    }
    

    function height_0() {
        return this.height;
    }
    

    function columns_0() {
        return this.values[0].len();
    }
    

    function rows_0() {
        return this.values.len();
    }
    

    function setGridValue_3(column, row, value) {
        if ((((((this == ::GDMarchingField.staticGet_EMPTY()) || (column < 0)) || (row < 0)) || (column >= this.columns_0())) || (row >= this.rows_0()))) {
            return;
        }
        if ((this.values[row][column] != value)) {
            this.values[row][column] = value;
            this.dirty = true;
            this.hitboxesDirty = true;
        }
    }
    

    function transform_2(coefficient, offset) {
        if ((this == ::GDMarchingField.staticGet_EMPTY())) {
            return;
        }
        foreach (row in ::jforeach(this.values)) {
            for (local x = 0; (x < row.len()); x++) {
                row[x] = ((coefficient == 0.0) ? offset : ((coefficient * row[x]) + offset));
            }
        }
        this.dirty = true;
        this.hitboxesDirty = true;
    }
    

    function clamp_2(minimum, maximum) {
        if ((this == ::GDMarchingField.staticGet_EMPTY())) {
            return;
        }
        foreach (row in ::jforeach(this.values)) {
            for (local x = 0; (x < row.len()); x++) {
                row[x] = ::Math.max_2(minimum, ::Math.min_2(maximum, row[x]));
            }
        }
        this.dirty = true;
        this.hitboxesDirty = true;
    }
    

    function combine_3(old, value, operation) {
        if (::GDMarchingField.jclinitstate[0] != 3) ::jclinit(::GDMarchingField);
        switch (operation) {
        case "Addition":
                return (old + value);
        case "Subtraction":
                return (old - value);
        case "Multiplication":
                return (old * value);
        case "Minimum":
                return ::Math.min_2(old, value);
        default:
                return ::Math.max_2(old, value);
        }
    }
    

    function hill_7(centerX, centerY, height, radius, opacity, cappingRatio, operation) {
        if (((this == ::GDMarchingField.staticGet_EMPTY()) || (radius <= 0.0))) {
            return;
        }
        local peak = ::Math.max_2(1, height);
        local scale = ::jfdiv(((::Math.log_1(peak) * this.cellWidth) * this.cellWidth), ((radius * radius)));
        local reach = (radius * cappingRatio);
        local firstX = ::Math.max_2(0, ::jd2i(::Math.floor_1((this.cellWidth != 0 ? ((centerX - reach)) / this.cellWidth : ::jfdiv(((centerX - reach)), this.cellWidth)))));
        local lastX = ::Math.min_2(::jint(this.columns_0() - 1), ::jd2i(::Math.ceil_1((this.cellWidth != 0 ? ((centerX + reach)) / this.cellWidth : ::jfdiv(((centerX + reach)), this.cellWidth)))));
        local firstY = ::Math.max_2(0, ::jd2i(::Math.floor_1((this.cellHeight != 0 ? ((centerY - reach)) / this.cellHeight : ::jfdiv(((centerY - reach)), this.cellHeight)))));
        local lastY = ::Math.min_2(::jint(this.rows_0() - 1), ::jd2i(::Math.ceil_1((this.cellHeight != 0 ? ((centerY + reach)) / this.cellHeight : ::jfdiv(((centerY + reach)), this.cellHeight)))));
        for (local y = firstY; (y <= lastY); y += (y != 2147483647 ? 1 : -4294967295)) {
            local dy = ((y).tofloat() - (this.cellHeight != 0 ? centerY / this.cellHeight : ::jfdiv(centerY, this.cellHeight)));
            for (local x = firstX; (x <= lastX); x += (x != 2147483647 ? 1 : -4294967295)) {
                local dx = ((x).tofloat() - (this.cellWidth != 0 ? centerX / this.cellWidth : ::jfdiv(centerX, this.cellWidth)));
                local distanceSquared = ::Math.max_2(::jfdiv(1.0, (((::jint(1024 * 1024))).tofloat()).tofloat()), ((dx * dx) + (dy * dy)));
                local strength = ((opacity * peak) * ::Math.exp_1((-distanceSquared * scale)));
                this.setGridValue_3(x, y, ::GDMarchingField.combine_3(this.values[y][x], strength, operation));
            }
        }
    }
    

    function normal_3(pointX, pointY, component) {
        if (((((pointX < 0.0) || (pointY < 0.0)) || (pointX > (this.width).tofloat())) || (pointY > (this.height).tofloat()))) {
            return 0.0;
        }
        if (((this.rows_0() < 3) || (this.columns_0() < 3))) {
            return (((component == 2) ? 1 : 0)).tofloat();
        }
        local gridX = ::Math.max_2(1, ::Math.min_2(::jint(this.columns_0() - 2), (this.cellWidth != 0 ? pointX / this.cellWidth : ::jfdiv(pointX, this.cellWidth))));
        local gridY = ::Math.max_2(1, ::Math.min_2(::jint(this.rows_0() - 2), (this.cellHeight != 0 ? pointY / this.cellHeight : ::jfdiv(pointY, this.cellHeight))));
        local column = ::jd2i(gridX);
        local row = ::jd2i(gridY);
        local nx = 0.0;
        local ny = 0.0;
        local nz = 0.0;
        for (local y = row; ((y).tofloat() <= ::Math.ceil_1(gridY)); y += (y != 2147483647 ? 1 : -4294967295)) {
            for (local x = column; ((x).tofloat() <= ::Math.ceil_1(gridX)); x += (x != 2147483647 ? 1 : -4294967295)) {
                local z = this.values[y][x];
                local left = (this.values[y][::jint(x - 1)] - z);
                local right = (this.values[y][::jint(x + 1)] - z);
                local top = (this.values[::jint(y - 1)][x] - z);
                local bottom = (this.values[::jint(y + 1)][x] - z);
                local l = (1 / ::Math.hypot_2(1, left));
                local r = (1 / ::Math.hypot_2(1, right));
                local t = (1 / ::Math.hypot_2(1, top));
                local b = (1 / ::Math.hypot_2(1, bottom));
                local distance = ::Math.hypot_2((gridX - (x).tofloat()), (gridY - (y).tofloat()));
                local weight = ((distance == 0.0) ? 1 : (distance != 0 ? (1.0).tofloat() / distance : ::jfdiv((1.0).tofloat(), distance)));
                nx = (nx + (((((left * l) - (right * r))) * ((t + b))) * weight));
                ny = (ny + (((((top * t) - (bottom * b))) * ((l + r))) * weight));
                nz = (nz + ((((l + r)) * ((t + b))) * weight));
            }
        }
        local length = ::Math.sqrt_1((((nx * nx) + (ny * ny)) + (nz * nz)));
        if ((length == 0.0)) {
            return (((component == 2) ? 1 : 0)).tofloat();
        }
        return (length != 0 ? (((component == 0) ? nx : ((component == 1) ? ny : nz))) / length : ::jfdiv((((component == 0) ? nx : ((component == 1) ? ny : nz))), length));
    }
    

    function merge_2(source, operation) {
        if (((this == ::GDMarchingField.staticGet_EMPTY()) || (source == ::GDMarchingField.staticGet_EMPTY()))) {
            return;
        }
        local rows = ::Math.min_2(this.values.len(), source.values.len());
        local columns = ::Math.min_2(this.values[0].len(), source.values[0].len());
        for (local row = 0; (row < rows); row++) {
            local output = this.values[row];
            local input = source.values[row];
            for (local column = 0; (column < columns); column++) {
                local old = output[column];
                local value = input[column];
                output[column] = ::GDMarchingField.combine_3(old, value, operation);
                if ((output[column] != old)) {
                    this.dirty = true;
                    this.hitboxesDirty = true;
                }
            }
        }
    }
    

    function clear_0() {
        local columns = ::jint(1 + ::jd2i(::Math.ceil_1((this.cellWidth != 0 ? ((this.width).tofloat()).tofloat() / this.cellWidth : ::jfdiv(((this.width).tofloat()).tofloat(), this.cellWidth)))));
        local rows = ::jint(1 + ::jd2i(::Math.ceil_1((this.cellHeight != 0 ? ((this.height).tofloat()).tofloat() / this.cellHeight : ::jfdiv(((this.height).tofloat()).tofloat(), this.cellHeight)))));
        if (((this.values.len() != rows) || (this.values[0].len() != columns))) {
            this.values = ::jnewarray2(rows, columns, 0.0);
        } else {
            foreach (row in ::jforeach(this.values)) {
                ::Arrays.fill_2(row, 0.0);
            }
        }
        this.dirty = true;
        this.hitboxesDirty = true;
    }
    

    function jinit_GDMarchingField_4(width, height, cellWidth, cellHeight) {
        if (::GDMarchingField.jclinitstate[0] != 3) ::jclinit(::GDMarchingField);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDMarchingField();
        this.width = width;
        this.height = height;
        this.cellWidth = ::Math.max_2(1, cellWidth);
        this.cellHeight = ::Math.max_2(1, cellHeight);
        this.values = ::jnewarray2(::jint(1 + ::jd2i(::Math.ceil_1((this.cellHeight != 0 ? ((height).tofloat()).tofloat() / this.cellHeight : ::jfdiv(((height).tofloat()).tofloat(), this.cellHeight))))), ::jint(1 + ::jd2i(::Math.ceil_1((this.cellWidth != 0 ? ((width).tofloat()).tofloat() / this.cellWidth : ::jfdiv(((width).tofloat()).tofloat(), this.cellWidth))))), 0.0);
        return this;
    }
    

    function stroke_7(startX, startY, endX, endY, radius, cap, erase) {
        this.stroke_8(startX, startY, endX, endY, radius, cap, erase, false);
    }
    

    function stroke_8(startX, startY, endX, endY, radius, cap, erase, additive) {
        if (((radius <= 0.0) || (this == ::GDMarchingField.staticGet_EMPTY()))) {
            return;
        }
        local dx = (endX - startX);
        local dy = (endY - startY);
        local length2 = ((dx * dx) + (dy * dy));
        local r2 = (radius * radius);
        local reach = ((cap <= 0.0) ? ::Double.staticGet_POSITIVE_INFINITY() : (cap * radius));
        local firstX = ::Math.max_2(0, ::jd2i(::Math.ceil_1((this.cellWidth != 0 ? ((::Math.min_2(startX, endX) - reach)) / this.cellWidth : ::jfdiv(((::Math.min_2(startX, endX) - reach)), this.cellWidth)))));
        local lastX = ::Math.min_2(::jint(this.values[0].len() - 1), ::jd2i(::Math.floor_1((this.cellWidth != 0 ? ((::Math.max_2(startX, endX) + reach)) / this.cellWidth : ::jfdiv(((::Math.max_2(startX, endX) + reach)), this.cellWidth)))));
        local firstY = ::Math.max_2(0, ::jd2i(::Math.ceil_1((this.cellHeight != 0 ? ((::Math.min_2(startY, endY) - reach)) / this.cellHeight : ::jfdiv(((::Math.min_2(startY, endY) - reach)), this.cellHeight)))));
        local lastY = ::Math.min_2(::jint(this.values.len() - 1), ::jd2i(::Math.floor_1((this.cellHeight != 0 ? ((::Math.max_2(startY, endY) + reach)) / this.cellHeight : ::jfdiv(((::Math.max_2(startY, endY) + reach)), this.cellHeight)))));
        for (local row = firstY; (row <= lastY); row += (row != 2147483647 ? 1 : -4294967295)) {
            local y = (((row).tofloat() * this.cellHeight) - startY);
            for (local col = firstX; (col <= lastX); col += (col != 2147483647 ? 1 : -4294967295)) {
                local x = (((col).tofloat() * this.cellWidth) - startX);
                local t = ((length2 == 0.0) ? 0 : ::Math.max_2(0, ::Math.min_2(1, (length2 != 0 ? (((x * dx) + (y * dy))) / length2 : ::jfdiv((((x * dx) + (y * dy))), length2)))));
                local a = (x - (t * dx));
                local b = (y - (t * dy));
                local d2 = ((a * a) + (b * b));
                if (((cap > 0.0) && (d2 > ((cap * cap) * r2)))) {
                    continue;
                }
                local old = this.values[row][col];
                local strength = ::jfdiv(r2, ::Math.max_2(d2, 0.000001));
                local value = (erase ? ::Math.min_2(old, (r2 != 0 ? d2 / r2 : ::jfdiv(d2, r2))) : (additive ? (old + strength) : ::Math.max_2(old, strength)));
                if ((old != value)) {
                    this.values[row][col] = value;
                    this.dirty = true;
                    this.hitboxesDirty = true;
                }
            }
        }
    }
    

    function spans_1(vertical) {
        local across = (vertical ? this.height : this.width);
        local along = (vertical ? this.width : this.height);
        local step = (vertical ? this.cellHeight : this.cellWidth);
        local stride = (vertical ? this.cellWidth : this.cellHeight);
        local axis = (vertical ? 1 : 0);
        local cells = ::jint(((vertical ? this.values.len() : this.values[0].len())) - 1);
        local strips = ::jint(((vertical ? this.values[0].len() : this.values.len())) - 1);
        local inverse = (!vertical && this.outside);
        local result = ::jnewarray(128, 0);
        local size = 0;
        for (local offset = 0; (offset < along); offset += (offset <= 2147483645 ? 2 : 2 - 4294967296)) {
            local index = ::jd2i(((stride != 0 ? ((offset).tofloat()).tofloat() / stride : ::jfdiv(((offset).tofloat()).tofloat(), stride))));
            if ((index >= strips)) {
                break;
            }
            local fraction = ::Math.min_2(1, (stride != 0 ? (((stride != 0 ? ((offset).tofloat()).tofloat() % stride : ::jfrem(((offset).tofloat()).tofloat(), stride)) + 0.5)) / stride : ::jfdiv((((stride != 0 ? ((offset).tofloat()).tofloat() % stride : ::jfrem(((offset).tofloat()).tofloat(), stride)) + 0.5)), stride)));
            local start = ::jint(-1);
            local previous = 0.0;
            local wasInside = false;
            for (local i = 0; (i <= cells); i += (i != 2147483647 ? 1 : -4294967295)) {
                local lo = (vertical ? this.values[i][index] : this.values[index][i]);
                local hi = (vertical ? this.values[i][::jint(index + 1)] : this.values[::jint(index + 1)][i]);
                local value = (lo + (((hi - lo)) * fraction));
                local inside = (inverse != ((value >= this.threshold)));
                if (((inside != wasInside) || ((inside && (i == cells))))) {
                    local edge = 0;
                    if ((inside && wasInside)) {
                        edge = across;
                    } else if ((i == 0)) {
                        edge = 0;
                    } else {
                        edge = ::Math.min_2(across, ::jint(::Math.round_1(((((::jint(i - 1)).tofloat() + ::jfdiv(((this.threshold - previous)), ((value - previous))))) * step))));
                    }
                    if ((inside && !wasInside)) {
                        start = edge;
                    }
                    wasInside = inside;
                    if ((!inside || (i == cells))) {
                        if ((::jint(size + 4) > result.len())) {
                            result = ::Arrays.copyOf_2(result, ::jint(result.len() * 2));
                        }
                        local end = (inside ? across : edge);
                        local thickness = ::Math.min_2(2, ::jint(along - offset));
                        if ((end == start)) {
                            previous = value;
                            continue;
                        }
                        if (((((size >= 4) && (result[::jint(::jint(size - 4) + axis)] == start)) && (result[::jint(::jint(size - 2) + axis)] == ::jint(end - start))) && (::jint(result[::jint(::jint(size - 3) - axis)] + result[::jint(::jint(size - 1) - axis)]) == offset))) {
                            result[::jint(::jint(size - 1) - axis)] = ::jint(result[::jint(::jint(size - 1) - axis)] + thickness);
                            previous = value;
                            continue;
                        }
                        { let jix1 = size++; result[jix1] = (vertical ? offset : start) };
                        { let jix1 = size++; result[jix1] = (vertical ? start : offset) };
                        { let jix1 = size++; result[jix1] = (vertical ? thickness : ::jint(end - start)) };
                        { let jix1 = size++; result[jix1] = (vertical ? ::jint(end - start) : thickness) };
                    }
                }
                previous = value;
            }
        }
        return ::Arrays.copyOf_2(result, size);
    }
    

    function draw_0() {
        if (this.dirty) {
            this.runs = this.spans_1(false);
            if ((this.pixels.len() > 0)) {
                ::Arrays.fill_2(this.pixels, 0);
                this.firstRow = this.height;
                this.lastRow = 0;
                for (local i = 0; (i < this.runs.len()); i += (i <= 2147483643 ? 4 : 4 - 4294967296)) {
                    local top = this.runs[::jint(i + 1)];
                    local bottom = ::jint(top + this.runs[::jint(i + 3)]);
                    this.firstRow = ::Math.min_2(this.firstRow, top);
                    this.lastRow = ::Math.max_2(this.lastRow, bottom);
                    for (local y = top; (y < bottom); y++) {
                        local start = ::jint(::jint(this.width * y) + this.runs[i]);
                        ::Arrays.fill_4(this.pixels, start, ::jint(start + this.runs[::jint(i + 2)]), this.fill);
                    }
                }
            }
            this.dirty = false;
        }
    }
    

    function updateHitboxes_0() {
        if (this.hitboxesDirty) {
            this.bounds = this.spans_1(true);
            this.hitboxesDirty = false;
        }
    }
    

    function hitboxes_0() {
        return this.bounds;
    }
    

    function paintFill_1(graphics) {
        if ((this.lastRow > this.firstRow)) {
            graphics.drawRGB_8(this.pixels, ::jint(this.firstRow * this.width), this.width, 0, this.firstRow, this.width, ::jint(this.lastRow - this.firstRow), true);
        }
    }
    

    function paint_4(graphics, image, x, y) {
        local spans = this.runs;
        for (local i = 0; (i < spans.len()); i += (i <= 2147483643 ? 4 : 4 - 4294967296)) {
            image.region_7(graphics, x, y, spans[i], spans[::jint(i + 1)], spans[::jint(i + 2)], spans[::jint(i + 3)]);
        }
    }
}


