/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
import { Arrays } from '../../../../java/util/Arrays.js';
//sameFolderImports - not GWT import - same folder const GDWorldImage
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a) { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$div(a, b) { if (b === 0)
    jr$zero(); return a / b | 0; }
const jr$imul = globalThis.Math.imul;
function jr$l2i(a) { return typeof a === 'number' ? a | 0 : Number(globalThis.BigInt.asIntN(32, a)); }
function jr$rem(a, b) { if (b === 0)
    jr$zero(); return a % b | 0; }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$zero() { var _a, _b; const type = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.ArithmeticException; if (type)
    throw new type("/ by zero"); const e = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Inverse-square samples in scene space. Render and collision share the same threshold contour. 
export class GDMarchingField extends Object {
    static combine(old, value, operation) {
        switch (operation) {
            case "Addition": {
                //if statement needs to be on the same line and ternary does not work the same way.
                return old + value;
            }
            case "Subtraction": {
                //if statement needs to be on the same line and ternary does not work the same way.
                return old - value;
            }
            case "Multiplication": {
                //if statement needs to be on the same line and ternary does not work the same way.
                return old * value;
            }
            case "Minimum": {
                //if statement needs to be on the same line and ternary does not work the same way.
                return Math.min(old, value);
                ;
            }
            default: {
                //if statement needs to be on the same line and ternary does not work the same way.
                return Math.max(old, value);
                ;
            }
        }
    }
    setFill(red, green, blue, alpha) {
        this.fill = (alpha << 24) | (red << 16) | (green << 8) | blue;
        this.pixels = new Array(jr$imul(this.width_, this.height_)).fill(0);
        this.dirty = true;
    }
    fillOpacity() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.fill >>> 24;
    }
    setFillColor(color) {
        let next = (this.fill & -16777216) | (color & 0xffffff);
        ;
        if (this.fill != next && this != GDMarchingField.EMPTY) {
            this.fill = next;
            this.dirty = true;
        }
    }
    setFillOpacity(opacity) {
        let next = (this.fill & 0xffffff) | (Math.max(0, Math.min(255, opacity)) << 24);
        ;
        if (this.fill != next && this != GDMarchingField.EMPTY) {
            this.fill = next;
            this.dirty = true;
        }
    }
    threshold() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.threshold_;
    }
    cellWidth() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.cellWidth_;
    }
    cellHeight() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.cellHeight_;
    }
    fillOutside() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.outside;
    }
    setInterpolated(value) {
        this.interpolated = value;
    }
    setThreshold(threshold) {
        if (this != GDMarchingField.EMPTY && this.threshold_ != threshold) {
            this.threshold_ = threshold;
            this.dirty = true;
            this.hitboxesDirty = true;
        }
    }
    setFillOutside(value) {
        if (this != GDMarchingField.EMPTY && this.outside != value) {
            this.outside = value;
            this.dirty = true;
        }
    }
    setCellSize(width, height) {
        if (this == GDMarchingField.EMPTY || width < 1 || height < 1 || Number.isNaN(width) || Number.isNaN(height)) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (width != this.cellWidth_ || height != this.cellHeight_) {
            this.cellWidth_ = width;
            this.cellHeight_ = height;
            if (this.interpolated) {
                this.clear();
            }
            this.dirty = true;
            this.hitboxesDirty = true;
        }
    }
    valueAt(x, y) {
        let column = jr$d2i(Math.floor(x / this.cellWidth_));
        ;
        let row = jr$d2i(Math.floor(y / this.cellHeight_));
        ;
        if (row < 0 || column < 0 || row >= this.values.length || column >= this.values[0].length) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return 0;
        }
        if (!this.interpolated) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return this.values[row][column];
        }
        if ((row + 1 | 0) >= this.rows() || (column + 1 | 0) >= this.columns()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return 0;
        }
        let gridX = x / this.cellWidth_;
        ;
        let gridY = y / this.cellHeight_;
        ;
        let weighted = 0;
        ;
        let total = 0;
        ;
        for (let v = row; v <= (row + 1 | 0); v = v + 1 | 0) {
            for (let u = column; u <= (column + 1 | 0); u = u + 1 | 0) {
                let distance = Math.hypot(u - gridX, v - gridY);
                ;
                if (distance == 0) {
                    //if statement needs to be on the same line and ternary does not work the same way.
                    return this.values[v][u];
                }
                weighted += this.values[v][u] / distance;
                total += 1 / distance;
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return weighted / total;
    }
    contains(x, y) {
        if (this.interpolated && this.outside) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return this.valueAt(x, y) < this.threshold_;
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.valueAt(x, y) > this.threshold_;
    }
    initializeTerritory(border) {
        if (this == GDMarchingField.EMPTY) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        this.territoryBorder = border;
        this.clear();
        this.stroke$overload1(0, 0, this.width_, 0, border, 1.5, false);
        this.stroke$overload1(this.width_, 0, this.width_, this.height_, border, 1.5, false);
        this.stroke$overload1(this.width_, this.height_, 0, this.height_, border, 1.5, false);
        this.stroke$overload1(0, this.height_, 0, 0, border, 1.5, false);
        this.draw();
        this.updateHitboxes();
    }
    completion() {
        let start = this.territoryBorder * 1.5;
        ;
        let strideX = (this.width_ - 2 * start) / 9;
        ;
        let strideY = (this.height_ - 2 * start) / 9;
        ;
        let count = 0;
        ;
        for (let y = 0; y < 10; y++) {
            for (let x = 0; x < 10; x++) {
                if (this.valueAt(start + x * strideX, start + y * strideY) > 1) {
                    count = count + 1 | 0;
                }
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return count;
    }
    visit(x, y, threshold, fillValue, erase, count) {
        if (x < 0 || x >= this.columns() || y < 0 || y >= this.rows()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return count;
        }
        let old = this.values[y][x];
        ;
        if (old == fillValue || ((erase ? old <= threshold : old >= threshold))) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return count;
        }
        this.values[y][x] = fillValue;
        this.floodQueue[count] = jr$imul(y, this.columns()) + x | 0;
        //if statement needs to be on the same line and ternary does not work the same way.
        return count + 1 | 0;
    }
    flood(originX, originY, limit, thickness, cappingRatio, erase) {
        if (this == GDMarchingField.EMPTY) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let columns = this.columns();
        ;
        let rows = this.rows();
        ;
        if (this.floodQueue.length < jr$imul(rows, columns)) {
            this.floodQueue = new Array(jr$imul(rows, columns)).fill(0);
        }
        let radius = thickness / this.cellWidth_;
        ;
        let fillValue = (erase ? 0 : Math.max(limit, radius * radius * 1024 * 1024));
        ;
        let count = this.visit(jr$l2i(jr$d2l(Math.round(originX / this.cellWidth_))), jr$l2i(jr$d2l(Math.round(originY / this.cellHeight_))), limit, fillValue, erase, 0);
        ;
        if (count == 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        for (let i = 0; i < count; i++) {
            let x = jr$rem(this.floodQueue[i], columns);
            ;
            let y = jr$div(this.floodQueue[i], columns);
            ;
            count = this.visit((x - 1 | 0), y, limit, fillValue, erase, count);
            count = this.visit((x + 1 | 0), y, limit, fillValue, erase, count);
            count = this.visit(x, (y - 1 | 0), limit, fillValue, erase, count);
            count = this.visit(x, (y + 1 | 0), limit, fillValue, erase, count);
        }
        if (cappingRatio > 0 && thickness > 0) {
            for (let i = 0; i < count; i++) {
                let x = jr$rem(this.floodQueue[i], columns);
                ;
                let y = jr$div(this.floodQueue[i], columns);
                ;
                if ((x > 0 && this.values[y][x - 1] != fillValue) || ((x + 1 | 0) < columns && this.values[y][x + 1] != fillValue) || (y > 0 && this.values[y - 1][x] != fillValue) || ((y + 1 | 0) < rows && this.values[y + 1][x] != fillValue)) {
                    this.stroke$overload1(x * this.cellWidth_, y * this.cellHeight_, x * this.cellWidth_, y * this.cellHeight_, thickness, cappingRatio, erase);
                    this.values[y][x] = fillValue;
                }
            }
        }
        this.dirty = true;
        this.hitboxesDirty = true;
    }
    width() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.width_;
    }
    height() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.height_;
    }
    columns() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.values[0].length;
    }
    rows() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.values.length;
    }
    setGridValue(column, row, value) {
        if (this == GDMarchingField.EMPTY || column < 0 || row < 0 || column >= this.columns() || row >= this.rows()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        if (this.values[row][column] != value) {
            this.values[row][column] = value;
            this.dirty = true;
            this.hitboxesDirty = true;
        }
    }
    transform(coefficient, offset) {
        if (this == GDMarchingField.EMPTY) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        for (const row of this.values) {
            for (let x = 0; x < row.length; x++) {
                row[x] = (coefficient == 0 ? offset : coefficient * row[x] + offset);
            }
        }
        this.dirty = true;
        this.hitboxesDirty = true;
    }
    clamp(minimum, maximum) {
        if (this == GDMarchingField.EMPTY) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        for (const row of this.values) {
            for (let x = 0; x < row.length; x++) {
                row[x] = Math.max(minimum, Math.min(maximum, row[x]));
            }
        }
        this.dirty = true;
        this.hitboxesDirty = true;
    }
    hill(centerX, centerY, height, radius, opacity, cappingRatio, operation) {
        if (this == GDMarchingField.EMPTY || radius <= 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let peak = Math.max(1, height);
        ;
        let scale = Math.log(peak) * this.cellWidth_ * this.cellWidth_ / (radius * radius);
        ;
        let reach = radius * cappingRatio;
        ;
        let firstX = Math.max(0, jr$d2i(Math.floor((centerX - reach) / this.cellWidth_)));
        ;
        let lastX = Math.min((this.columns() - 1 | 0), jr$d2i(Math.ceil((centerX + reach) / this.cellWidth_)));
        ;
        let firstY = Math.max(0, jr$d2i(Math.floor((centerY - reach) / this.cellHeight_)));
        ;
        let lastY = Math.min((this.rows() - 1 | 0), jr$d2i(Math.ceil((centerY + reach) / this.cellHeight_)));
        ;
        for (let y = firstY; y <= lastY; y = y + 1 | 0) {
            let dy = y - centerY / this.cellHeight_;
            ;
            for (let x = firstX; x <= lastX; x = x + 1 | 0) {
                let dx = x - centerX / this.cellWidth_;
                ;
                let distanceSquared = Math.max(1.0 / (1024 * 1024), dx * dx + dy * dy);
                ;
                let strength = opacity * peak * Math.exp(-distanceSquared * scale);
                ;
                this.setGridValue(x, y, GDMarchingField.combine(this.values[y][x], strength, operation));
            }
        }
    }
    normal(pointX, pointY, component) {
        if (pointX < 0 || pointY < 0 || pointX > this.width_ || pointY > this.height_) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return 0;
        }
        if (this.rows() < 3 || this.columns() < 3) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return (component == 2 ? 1 : 0);
        }
        let gridX = Math.max(1, Math.min((this.columns() - 2 | 0), pointX / this.cellWidth_));
        ;
        let gridY = Math.max(1, Math.min((this.rows() - 2 | 0), pointY / this.cellHeight_));
        ;
        let column = jr$d2i(gridX);
        ;
        let row = jr$d2i(gridY);
        ;
        let nx = 0;
        ;
        let ny = 0;
        ;
        let nz = 0;
        ;
        for (let y = row; y <= Math.ceil(gridY); y = y + 1 | 0) {
            for (let x = column; x <= Math.ceil(gridX); x = x + 1 | 0) {
                let z = this.values[y][x];
                ;
                let left = this.values[y][x - 1] - z;
                ;
                let right = this.values[y][x + 1] - z;
                ;
                let top = this.values[y - 1][x] - z;
                ;
                let bottom = this.values[y + 1][x] - z;
                ;
                let l = 1 / Math.hypot(1, left);
                ;
                let r = 1 / Math.hypot(1, right);
                ;
                let t = 1 / Math.hypot(1, top);
                ;
                let b = 1 / Math.hypot(1, bottom);
                ;
                let distance = Math.hypot(gridX - x, gridY - y);
                ;
                let weight = (distance == 0 ? 1 : 1 / distance);
                ;
                nx += (left * l - right * r) * (t + b) * weight;
                ny += (top * t - bottom * b) * (l + r) * weight;
                nz += (l + r) * (t + b) * weight;
            }
        }
        let length = Math.sqrt(nx * nx + ny * ny + nz * nz);
        ;
        if (length == 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return (component == 2 ? 1 : 0);
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return ((component == 0 ? nx : (component == 1 ? ny : nz))) / length;
    }
    merge(source, operation) {
        if (this == GDMarchingField.EMPTY || source == GDMarchingField.EMPTY) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let rows = Math.min(this.values.length, source.values.length);
        ;
        let columns = Math.min(this.values[0].length, source.values[0].length);
        ;
        for (let row = 0; row < rows; row++) {
            let output = this.values[row];
            ;
            let input = source.values[row];
            ;
            for (let column = 0; column < columns; column++) {
                let old = output[column];
                ;
                let value = input[column];
                ;
                output[column] = GDMarchingField.combine(old, value, operation);
                if (output[column] != old) {
                    this.dirty = true;
                    this.hitboxesDirty = true;
                }
            }
        }
    }
    clear() {
        let columns = 1 + jr$d2i(Math.ceil(this.width_ / this.cellWidth_)) | 0;
        ;
        let rows = 1 + jr$d2i(Math.ceil(this.height_ / this.cellHeight_)) | 0;
        ;
        if (this.values.length != rows || this.values[0].length != columns) {
            this.values = new Array(rows).fill(null).map(() => new Array(columns).fill(0));
        }
        else {
            for (const row of this.values) {
                Arrays.fill(row, 0.0);
            }
        }
        this.dirty = true;
        this.hitboxesDirty = true;
    }
    constructor(width, height, cellWidth, cellHeight) {
        super();
        this.cellWidth_ = 0.0;
        this.cellHeight_ = 0.0;
        this.threshold_ = 1;
        this.outside = false;
        this.interpolated = false;
        this.territoryBorder = 19;
        this.runs = [];
        this.bounds = [];
        this.dirty = false;
        this.hitboxesDirty = false;
        this.pixels = [];
        this.fill = 0;
        this.firstRow = 0;
        this.lastRow = 0;
        this.floodQueue = [];
        this.width_ = width;
        this.height_ = height;
        this.cellWidth_ = Math.max(1, cellWidth);
        this.cellHeight_ = Math.max(1, cellHeight);
        this.values = new Array((1 + jr$d2i(Math.ceil(height / this.cellHeight_)) | 0)).fill(null).map(() => new Array((1 + jr$d2i(Math.ceil(width / this.cellWidth_)) | 0)).fill(0));
    }
    stroke(...args) {
        if (args.length === 8 && typeof args[0] === 'number' && typeof args[1] === 'number' && typeof args[2] === 'number' && typeof args[3] === 'number' && typeof args[4] === 'number' && typeof args[5] === 'number' && typeof args[6] === 'boolean' && typeof args[7] === 'boolean')
            return this.stroke$overload2(args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7]);
        if (args.length === 7 && typeof args[0] === 'number' && typeof args[1] === 'number' && typeof args[2] === 'number' && typeof args[3] === 'number' && typeof args[4] === 'number' && typeof args[5] === 'number' && typeof args[6] === 'boolean')
            return this.stroke$overload1(args[0], args[1], args[2], args[3], args[4], args[5], args[6]);
        throw new TypeError('No matching overload: stroke');
    }
    stroke$overload1(startX, startY, endX, endY, radius, cap, erase) {
        this.stroke$overload2(startX, startY, endX, endY, radius, cap, erase, false);
    }
    stroke$overload2(startX, startY, endX, endY, radius, cap, erase, additive) {
        if (radius <= 0 || this == GDMarchingField.EMPTY) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let dx = endX - startX;
        ;
        let dy = endY - startY;
        ;
        let length2 = dx * dx + dy * dy;
        ;
        let r2 = radius * radius;
        ;
        let reach = (cap <= 0 ? Infinity : cap * radius);
        ;
        let firstX = Math.max(0, jr$d2i(Math.ceil((Math.min(startX, endX) - reach) / this.cellWidth_)));
        ;
        let lastX = Math.min(this.values[0].length - 1, jr$d2i(Math.floor((Math.max(startX, endX) + reach) / this.cellWidth_)));
        ;
        let firstY = Math.max(0, jr$d2i(Math.ceil((Math.min(startY, endY) - reach) / this.cellHeight_)));
        ;
        let lastY = Math.min(this.values.length - 1, jr$d2i(Math.floor((Math.max(startY, endY) + reach) / this.cellHeight_)));
        ;
        for (let row = firstY; row <= lastY; row = row + 1 | 0) {
            let y = row * this.cellHeight_ - startY;
            ;
            for (let col = firstX; col <= lastX; col = col + 1 | 0) {
                let x = col * this.cellWidth_ - startX;
                ;
                let t = (length2 == 0 ? 0 : Math.max(0, Math.min(1, (x * dx + y * dy) / length2)));
                ;
                let a = x - t * dx;
                ;
                let b = y - t * dy;
                ;
                let d2 = a * a + b * b;
                ;
                if (cap > 0 && d2 > cap * cap * r2) {
                    continue;
                }
                let old = this.values[row][col];
                ;
                let strength = r2 / Math.max(d2, 0.000001);
                ;
                let value = (erase ? Math.min(old, d2 / r2) : (additive ? old + strength : Math.max(old, strength)));
                ;
                if (old != value) {
                    this.values[row][col] = value;
                    this.dirty = true;
                    this.hitboxesDirty = true;
                }
            }
        }
    }
    spans(vertical) {
        let across = (vertical ? this.height_ : this.width_);
        ;
        let along = (vertical ? this.width_ : this.height_);
        ;
        let step = (vertical ? this.cellHeight_ : this.cellWidth_);
        ;
        let stride = (vertical ? this.cellWidth_ : this.cellHeight_);
        ;
        let axis = (vertical ? 1 : 0);
        ;
        let cells = ((vertical ? this.values.length : this.values[0].length)) - 1 | 0;
        ;
        let strips = ((vertical ? this.values[0].length : this.values.length)) - 1 | 0;
        ;
        let inverse = !vertical && this.outside;
        ;
        let result = new Array(128).fill(0);
        ;
        let size = 0;
        ;
        for (let offset = 0; offset < along; offset = offset + 2 | 0) {
            let index = jr$d2i(offset / stride);
            ;
            if (index >= strips) {
                break;
            }
            let fraction = Math.min(1, (offset % stride + 0.5) / stride);
            ;
            let start = -1;
            ;
            let previous = 0;
            ;
            let wasInside = false;
            ;
            for (let i = 0; i <= cells; i = i + 1 | 0) {
                let lo = (vertical ? this.values[i][index] : this.values[index][i]);
                ;
                let hi = (vertical ? this.values[i][index + 1] : this.values[index + 1][i]);
                ;
                let value = lo + (hi - lo) * fraction;
                ;
                let inside = inverse != (value >= this.threshold_);
                ;
                if (inside != wasInside || (inside && i == cells)) {
                    let edge = 0;
                    ;
                    if (inside && wasInside) {
                        edge = across;
                    }
                    else if (i == 0) {
                        edge = 0;
                    }
                    else {
                        edge = Math.min(across, jr$l2i(jr$d2l(Math.round(((i - 1 | 0) + (this.threshold_ - previous) / (value - previous)) * step))));
                    }
                    if (inside && !wasInside) {
                        start = edge;
                    }
                    wasInside = inside;
                    if (!inside || i == cells) {
                        if ((size + 4 | 0) > result.length) {
                            result = Arrays.copyOf(result, (result.length * 2 | 0));
                        }
                        let end = (inside ? across : edge);
                        ;
                        let thickness = Math.min(2, (along - offset | 0));
                        ;
                        if (end == start) {
                            previous = value;
                            continue;
                        }
                        if (size >= 4 && result[size - 4 + axis] == start && result[size - 2 + axis] == (end - start | 0) && (result[size - 3 - axis] + result[size - 1 - axis] | 0) == offset) {
                            result[size - 1 - axis] = result[size - 1 - axis] + thickness | 0;
                            previous = value;
                            continue;
                        }
                        result[size++] = (vertical ? offset : start);
                        result[size++] = (vertical ? start : offset);
                        result[size++] = (vertical ? thickness : (end - start | 0));
                        result[size++] = (vertical ? (end - start | 0) : thickness);
                    }
                }
                previous = value;
            }
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return Arrays.copyOf(result, size);
        ;
    }
    draw() {
        if (this.dirty) {
            this.runs = this.spans(false);
            if (this.pixels.length > 0) {
                Arrays.fill(this.pixels, 0);
                this.firstRow = this.height_;
                this.lastRow = 0;
                for (let i = 0; i < this.runs.length; i = i + 4 | 0) {
                    let top = this.runs[i + 1];
                    ;
                    let bottom = top + this.runs[i + 3] | 0;
                    ;
                    this.firstRow = Math.min(this.firstRow, top);
                    this.lastRow = Math.max(this.lastRow, bottom);
                    for (let y = top; y < bottom; y++) {
                        let start = jr$imul(this.width_, y) + this.runs[i] | 0;
                        ;
                        Arrays.fill(this.pixels, start, (start + this.runs[i + 2] | 0), this.fill);
                    }
                }
            }
            this.dirty = false;
        }
    }
    updateHitboxes() {
        if (this.hitboxesDirty) {
            this.bounds = this.spans(true);
            this.hitboxesDirty = false;
        }
    }
    hitboxes() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.bounds;
    }
    paintFill(graphics) {
        if (this.lastRow > this.firstRow) {
            graphics.drawRGB(this.pixels, jr$imul(this.firstRow, this.width_), this.width_, 0, this.firstRow, this.width_, (this.lastRow - this.firstRow | 0), true);
        }
    }
    paint(graphics, image, x, y) {
        let spans = this.runs;
        ;
        for (let i = 0; i < spans.length; i = i + 4 | 0) {
            image.region(graphics, x, y, spans[i], spans[i + 1], spans[i + 2], spans[i + 3]);
        }
    }
}
GDMarchingField.EMPTY = new GDMarchingField(0, 0, 1, 1);
