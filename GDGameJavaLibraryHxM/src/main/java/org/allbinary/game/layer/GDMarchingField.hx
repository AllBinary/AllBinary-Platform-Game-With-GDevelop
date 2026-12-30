// Generated Code Do Not Modify
package org.allbinary.game.layer;

import jre.util.Arrays;
import javax.microedition.lcdui.Graphics;
using StringTools;
using jre.lang.JavaStringMethods;

// Inverse-square samples in scene space. Render and collision share the same threshold contour. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDMarchingField {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_EMPTY = new GDMarchingField(0, 0, 1, 1);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_EMPTY : GDMarchingField;
    private static function get_EMPTY() : GDMarchingField { ensureJavaStaticFields(); return jvalue_EMPTY; }
    public static var EMPTY(get, never) : GDMarchingField
    #else
    public static final EMPTY : GDMarchingField = new GDMarchingField(0, 0, 1, 1)
    #end
    ;
    private var cellWidthField : Float;
    private var cellHeightField : Float;
    private var thresholdField : Float = 1.0;
    private var outside : Bool = false;
    private var interpolated : Bool = false;
    private var territoryBorder : Float = 19.0;
    private var values : haxe.ds.Vector<haxe.ds.Vector<Float>>;
    private final widthField : Int;
    private final heightField : Int;
    private var runs : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private var bounds : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private var dirty : Bool = false;
    private var hitboxesDirty : Bool = false;
    private var pixels : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private var fill : Int = 0;
    private var firstRow : Int = 0;
    private var lastRow : Int = 0;
    public function setFill(red : Int, green : Int, blue : Int, alpha : Int) : Void {
        this.fill = (alpha << 24) | (red << 16) | (green << 8) | blue;
        this.pixels = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.widthField * this.heightField) 0]);
        this.dirty = true;
    }

    public function fillOpacity() : Int {
        return this.fill >>> 24;
    }

    public function setFillColor(color : Int) : Void {
        final next : Int = (this.fill & 0xff000000) | (color & 0xffffff);
        if (this.fill != next && this != GDMarchingField.EMPTY) {
            this.fill = next;
            this.dirty = true;
        }
    }

    public function setFillOpacity(opacity : Int) : Void {
        final next : Int = jre.lang.JavaNumber.toInt((this.fill & 0xffffff) | (jre.lang.JavaMath.max(0, jre.lang.JavaMath.imin(255, opacity)) << 24));
        if (this.fill != next && this != GDMarchingField.EMPTY) {
            this.fill = next;
            this.dirty = true;
        }
    }

    public function threshold() : Float {
        return this.thresholdField;
    }

    public function cellWidth() : Float {
        return this.cellWidthField;
    }

    public function cellHeight() : Float {
        return this.cellHeightField;
    }

    public function fillOutside() : Bool {
        return this.outside;
    }

    public function setInterpolated(value : Bool) : Void {
        this.interpolated = value;
    }

    public function setThreshold(threshold : Float) : Void {
        if (this != GDMarchingField.EMPTY && this.thresholdField != threshold) {
            this.thresholdField = threshold;
            this.dirty = true;
            this.hitboxesDirty = true;
        }
    }

    public function setFillOutside(value : Bool) : Void {
        if (this != GDMarchingField.EMPTY && this.outside != value) {
            this.outside = value;
            this.dirty = true;
        }
    }

    public function setCellSize(width : Float, height : Float) : Void {
        if (jre.lang.JavaNumber.promoted(this == GDMarchingField.EMPTY) || width < 1.0 || height < 1.0 || Math.isNaN(width) || Math.isNaN(height)) {
            return;
        }
        if (width != this.cellWidthField || height != this.cellHeightField) {
            this.cellWidthField = width;
            this.cellHeightField = height;
            if (this.interpolated) {
                this.clear();
            }
            this.dirty = true;
            this.hitboxesDirty = true;
        }
    }

    public function valueAt(x : Float, y : Float) : Float {
        final column : Int = jre.lang.JavaMath.d2i(Math.ffloor(x / this.cellWidthField));
        final row : Int = jre.lang.JavaMath.d2i(Math.ffloor(y / this.cellHeightField));
        if (row < 0 || column < 0 || row >= this.values.length || column >= this.values[0].length) {
            return 0.0;
        }
        if (!this.interpolated) {
            return this.values[row][column];
        }
        if (row + 1 >= this.rows() || column + 1 >= this.columns()) {
            return 0.0;
        }
        final gridX : Float = x / this.cellWidthField;
        final gridY : Float = y / this.cellHeightField;
        var weighted : Float = 0.0;
        var total : Float = 0.0;
        for (v in row...Std.int(row + 1) + 1) {
            for (u in column...Std.int(column + 1) + 1) {
                final distance : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.hypot(u - gridX, v - gridY)
            );
                if (distance == 0.0) {
                    return this.values[v][u];
                }
                weighted += jre.lang.JavaNumber.toFloat(this.values[v][u]) /distance;
                total += 1.0 / distance;
            }
        }
        return weighted / total;
    }

    public function contains(x : Float, y : Float) : Bool {
        if (this.interpolated && this.outside) {
            return this.valueAt(x, y) < this.thresholdField;
        }
        return this.valueAt(x, y) > this.thresholdField;
    }

    public function initializeTerritory(border : Float) : Void {
        if (jre.lang.JavaNumber.promoted(this == GDMarchingField.EMPTY)) {
            return;
        }
        this.territoryBorder = border;
        this.clear();
        this.stroke_double_double_double_double_double_double_boolean(0, 0, this.widthField, 0, border, 1.5, false);
        this.stroke_double_double_double_double_double_double_boolean(this.widthField, 0, this.widthField, this.heightField, border, 1.5, false);
        this.stroke_double_double_double_double_double_double_boolean(this.widthField, this.heightField, 0, this.heightField, border, 1.5, false);
        this.stroke_double_double_double_double_double_double_boolean(0, this.heightField, 0, 0, border, 1.5, false);
        this.draw();
        this.updateHitboxes();
    }

    public function completion() : Int {
        final start : Float = this.territoryBorder * 1.5;
        final strideX : Float = (this.widthField - 2.0 * start) / 9.0;
        final strideY : Float = (this.heightField - 2.0 * start) / 9.0;
        var count : Int = 0;
        for (y in 0...10) {
            for (x in 0...10) {
                if (this.valueAt(start + x * strideX, start + y * strideY) > 1.0) {
                    count++;
                }
            }
        }
        return count;
    }

    private var floodQueue : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private function visit(x : Int, y : Int, threshold : Float, fillValue : Float, erase : Bool, count : Int) : Int {
        if (x < 0 || x >= this.columns() || y < 0 || y >= this.rows()) {
            return count;
        }
        final old : Float = this.values[y][x];
        if (old == fillValue || ((erase ? old <= threshold : old >= threshold))) {
            return count;
        }
        this.values[y][x] = fillValue;
        this.floodQueue[count] = jre.lang.JavaNumber.toInt(y * this.columns()) + x;
        return count + 1;
    }

    public function flood(originX : Float, originY : Float, limit : Float, thickness : Float, cappingRatio : Float, erase : Bool) : Void {
        if (jre.lang.JavaNumber.promoted(this == GDMarchingField.EMPTY)) {
            return;
        }
        final columns : Int = this.columns();
        final rows : Int = this.rows();
        if (this.floodQueue.length < rows * columns) {
            this.floodQueue = haxe.ds.Vector.fromArrayCopy([for (index in 0...rows * columns) 0]);
        }
        final radius : Float = thickness / this.cellWidthField;
        final fillValue : Float = (erase ? 0 : jre.lang.JavaMath.dmax(limit, radius * radius * 1024.0 * 1024.0));
        var count : Int = this.visit((jre.lang.JavaMath.roundD(originX / this.cellWidthField)).low, (jre.lang.JavaMath.roundD(originY / this.cellHeightField)).low, limit, fillValue, erase, 0);
        if (count == 0) {
            return;
        }
        for (i in 0...count) {
            final x : Int = jre.lang.JavaMath.irem(this.floodQueue[i], columns);
            final y : Int = jre.lang.JavaMath.idiv(this.floodQueue[i], columns);
            count = this.visit(x - 1, y, limit, fillValue, erase, count);
            count = this.visit(x + 1, y, limit, fillValue, erase, count);
            count = this.visit(x, y - 1, limit, fillValue, erase, count);
            count = this.visit(x, y + 1, limit, fillValue, erase, count);
        }
        if (cappingRatio > 0.0 && thickness > 0.0) {
            for (i in 0...count) {
                final x : Int = jre.lang.JavaMath.irem(this.floodQueue[i], columns);
                final y : Int = jre.lang.JavaMath.idiv(this.floodQueue[i], columns);
                if ((x > 0 && this.values[y][x - 1] != fillValue) || (x + 1 < columns && this.values[y][x + 1] != fillValue) || (y > 0 && this.values[y - 1][x] != fillValue) || (y + 1 < rows && this.values[y + 1][x] != fillValue)) {
                    this.stroke_double_double_double_double_double_double_boolean(x * this.cellWidthField, y * this.cellHeightField, x * this.cellWidthField, y * this.cellHeightField, thickness, cappingRatio, erase);
                    this.values[y][x] = fillValue;
                }
            }
        }
        this.dirty = true;
        this.hitboxesDirty = true;
    }

    public function width() : Int {
        return this.widthField;
    }

    public function height() : Int {
        return this.heightField;
    }

    public function columns() : Int {
        return this.values[0].length;
    }

    public function rows() : Int {
        return this.values.length;
    }

    public function setGridValue(column : Int, row : Int, value : Float) : Void {
        if (jre.lang.JavaNumber.promoted(this == GDMarchingField.EMPTY) || column < 0 || row < 0 || column >= this.columns() || row >= this.rows()) {
            return;
        }
        if (this.values[row][column] != value) {
            this.values[row][column] = value;
            this.dirty = true;
            this.hitboxesDirty = true;
        }
    }

    public function transform(coefficient : Float, offset : Float) : Void {
        if (jre.lang.JavaNumber.promoted(this == GDMarchingField.EMPTY)) {
            return;
        }
        for (jforeachN73867 in jre.lang.JavaIterable.of(this.values)) {
            var row : haxe.ds.Vector<Float> = jforeachN73867;
            for (x in 0...row.length) {
                row[x] = (coefficient == 0.0 ? offset : coefficient * row[x] + offset);
            }
        }
        this.dirty = true;
        this.hitboxesDirty = true;
    }

    public function clamp(minimum : Float, maximum : Float) : Void {
        if (jre.lang.JavaNumber.promoted(this == GDMarchingField.EMPTY)) {
            return;
        }
        for (jforeachN74260 in jre.lang.JavaIterable.of(this.values)) {
            var row : haxe.ds.Vector<Float> = jforeachN74260;
            for (x in 0...row.length) {
                row[x] = jre.lang.JavaMath.dmax(minimum, jre.lang.JavaMath.dmin(maximum, row[x]));
            }
        }
        this.dirty = true;
        this.hitboxesDirty = true;
    }

    private static function combine(old : Float, value : Float, operation : String) : Float {
        switch (operation) {
            case switchValue if (switchValue == "Addition"):
                return old + value;
            case switchValue if (switchValue == "Subtraction"):
                return old - value;
            case switchValue if (switchValue == "Multiplication"):
                return old * value;
            case switchValue if (switchValue == "Minimum"):
                return jre.lang.JavaMath.dmin(old, value);
            default:
                return jre.lang.JavaMath.dmax(old, value);
        }
    }

    public function hill(centerX : Float, centerY : Float, height : Float, radius : Float, opacity : Float, cappingRatio : Float, operation : String) : Void {
        if (jre.lang.JavaNumber.promoted(this == GDMarchingField.EMPTY) || radius <= 0.0) {
            return;
        }
        final peak : Float = jre.lang.JavaMath.dmax(1, height);
        final scale : Float = Math.log(peak) * this.cellWidthField * this.cellWidthField / (radius * radius);
        final reach : Float = radius * cappingRatio;
        final firstX : Int = jre.lang.JavaMath.imax(0, jre.lang.JavaMath.d2i(Math.ffloor((centerX - reach) / this.cellWidthField)));
        final lastX : Int = jre.lang.JavaMath.imin(this.columns() - 1, jre.lang.JavaMath.d2i(Math.fceil((centerX + reach) / this.cellWidthField)));
        final firstY : Int = jre.lang.JavaMath.imax(0, jre.lang.JavaMath.d2i(Math.ffloor((centerY - reach) / this.cellHeightField)));
        final lastY : Int = jre.lang.JavaMath.imin(this.rows() - 1, jre.lang.JavaMath.d2i(Math.fceil((centerY + reach) / this.cellHeightField)));
        for (y in firstY...lastY + 1) {
            final dy : Float = y - centerY / this.cellHeightField;
            for (x in firstX...lastX + 1) {
                final dx : Float = x - centerX / this.cellWidthField;
                final distanceSquared : Float = jre.lang.JavaMath.dmax(1.0 / (1024 * 1024), dx * dx + dy * dy);
                final strength : Float = opacity * peak * Math.exp(-distanceSquared * scale);
                this.setGridValue(x, y, GDMarchingField.combine(this.values[y][x], strength, operation));
            }
        }
    }

    public function normal(pointX : Float, pointY : Float, component : Int) : Float {
        if (pointX < 0.0 || pointY < 0.0 || pointX > this.widthField || pointY > this.heightField) {
            return 0.0;
        }
        if (this.rows() < 3 || this.columns() < 3) {
            return (component == 2 ? 1 : 0);
        }
        final gridX : Float = jre.lang.JavaMath.dmax(1, jre.lang.JavaMath.dmin(this.columns() - 2, pointX / this.cellWidthField));
        final gridY : Float = jre.lang.JavaMath.dmax(1, jre.lang.JavaMath.dmin(this.rows() - 2, pointY / this.cellHeightField));
        final column : Int = jre.lang.JavaMath.d2i(gridX);
        final row : Int = jre.lang.JavaMath.d2i(gridY);
        var nx : Float = 0.0;
        var ny : Float = 0.0;
        var nz : Float = 0.0;
        for (y in row...Std.int(Math.fceil(gridY)) + 1) {
            for (x in column...Std.int(Math.fceil(gridX)) + 1) {
                final z : Float = this.values[y][x];
                final left : Float = jre.lang.JavaNumber.toFloat(this.values[y][x - 1]) -z;
                final right : Float = jre.lang.JavaNumber.toFloat(this.values[y][x + 1]) -z;
                final top : Float = jre.lang.JavaNumber.toFloat(this.values[y - 1][x]) -z;
                final bottom : Float = jre.lang.JavaNumber.toFloat(this.values[y + 1][x]) -z;
                final l : Float = jre.lang.JavaNumber.divide(1, jre.lang.JavaMath.hypot(1, left)
            );
                final r : Float = jre.lang.JavaNumber.divide(1, jre.lang.JavaMath.hypot(1, right)
            );
                final t : Float = jre.lang.JavaNumber.divide(1, jre.lang.JavaMath.hypot(1, top)
            );
                final b : Float = jre.lang.JavaNumber.divide(1, jre.lang.JavaMath.hypot(1, bottom)
            );
                final distance : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.hypot(gridX - x, gridY - y)
            );
                final weight : Float = (distance == 0.0 ? 1 : 1.0 / distance);
                nx += (left * l - right * r) * (t + b) * weight;
                ny += (top * t - bottom * b) * (l + r) * weight;
                nz += (l + r) * (t + b) * weight;
            }
        }
        final length : Float = Math.sqrt(nx * nx + ny * ny + nz * nz);
        if (length == 0.0) {
            return (component == 2 ? 1 : 0);
        }
        return ((component == 0 ? nx : (component == 1 ? ny : nz))) / length;
    }

    public function merge(source : GDMarchingField, operation : String) : Void {
        if (jre.lang.JavaNumber.promoted(this == GDMarchingField.EMPTY) || jre.lang.JavaNumber.promoted(source == GDMarchingField.EMPTY)) {
            return;
        }
        final rows : Int = jre.lang.JavaMath.imin(this.values.length, source.values.length);
        final columns : Int = jre.lang.JavaMath.imin(this.values[0].length, source.values[0].length);
        for (row in 0...rows) {
            final output : haxe.ds.Vector<Float> = this.values[row];
            final input : haxe.ds.Vector<Float> = source.values[row];
            for (column in 0...columns) {
                final old : Float = output[column];
                final value : Float = input[column];
                output[column] = jre.lang.JavaNumber.toFloat(GDMarchingField.combine(old, value, operation));
                if (output[column] != old) {
                    this.dirty = true;
                    this.hitboxesDirty = true;
                }
            }
        }
    }

    public function clear() : Void {
        final columns : Int = 1 + jre.lang.JavaMath.d2i(Math.fceil(this.widthField / this.cellWidthField));
        final rows : Int = 1 + jre.lang.JavaMath.d2i(Math.fceil(this.heightField / this.cellHeightField));
        if (this.values.length != rows || this.values[0].length != columns) {
            this.values = haxe.ds.Vector.fromArrayCopy([for (index in 0...rows) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...columns) 0.0])]);
        } else {
            for (jforeachN80034 in jre.lang.JavaIterable.of(this.values)) {
                var row : haxe.ds.Vector<Float> = jforeachN80034;
                Arrays.fill(row, 0.0);
            }
        }
        this.dirty = true;
        this.hitboxesDirty = true;
    }

    public function new(width : Int, height : Int, cellWidth : Int, cellHeight : Int) {
        this.widthField = width;
        this.heightField = height;
        this.cellWidthField = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.imax(1, cellWidth));
        this.cellHeightField = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.imax(1, cellHeight));
        this.values = haxe.ds.Vector.fromArrayCopy([for (index in 0...1 + jre.lang.JavaMath.d2i(Math.fceil(height / this.cellHeightField))) haxe.ds.Vector.fromArrayCopy([for (index2 in 0...1 + jre.lang.JavaMath.d2i(Math.fceil(width / this.cellWidthField))) 0.0])]);
    }

    public function stroke(...args : Dynamic) : Dynamic {
        if (args.length == 7) {
            this.stroke_double_double_double_double_double_double_boolean(args[0], args[1], args[2], args[3], args[4], args[5], args[6]);
            return null;
        }
        if (args.length == 8) {
            this.stroke_double_double_double_double_double_double_boolean_boolean(args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: stroke");
    }

    public function stroke_double_double_double_double_double_double_boolean(startX : Float, startY : Float, endX : Float, endY : Float, radius : Float, cap : Float, erase : Bool) : Void {
        this.stroke_double_double_double_double_double_double_boolean_boolean(startX, startY, endX, endY, radius, cap, erase, false);
    }

    public function stroke_double_double_double_double_double_double_boolean_boolean(startX : Float, startY : Float, endX : Float, endY : Float, radius : Float, cap : Float, erase : Bool, additive : Bool) : Void {
        if (radius <= 0.0 || jre.lang.JavaNumber.promoted(this == GDMarchingField.EMPTY)) {
            return;
        }
        final dx : Float = endX - startX;
        final dy : Float = endY - startY;
        final length2 : Float = dx * dx + dy * dy;
        final r2 : Float = radius * radius;
        final reach : Float = (cap <= 0.0 ? Math.POSITIVE_INFINITY : cap * radius);
        final firstX : Int = jre.lang.JavaMath.imax(0, jre.lang.JavaMath.d2i(Math.fceil((jre.lang.JavaMath.dmin(startX, endX) - reach) / this.cellWidthField)));
        final lastX : Int = jre.lang.JavaMath.imin(this.values[0].length - 1, jre.lang.JavaMath.d2i(Math.ffloor((jre.lang.JavaMath.dmax(startX, endX) + reach) / this.cellWidthField)));
        final firstY : Int = jre.lang.JavaMath.imax(0, jre.lang.JavaMath.d2i(Math.fceil((jre.lang.JavaMath.dmin(startY, endY) - reach) / this.cellHeightField)));
        final lastY : Int = jre.lang.JavaMath.imin(this.values.length - 1, jre.lang.JavaMath.d2i(Math.ffloor((jre.lang.JavaMath.dmax(startY, endY) + reach) / this.cellHeightField)));
        for (row in firstY...lastY + 1) {
            final y : Float = row * this.cellHeightField - startY;
            for (col in firstX...lastX + 1) {
                final x : Float = col * this.cellWidthField - startX;
                final t : Float = (length2 == 0.0 ? 0 : jre.lang.JavaMath.dmax(0, jre.lang.JavaMath.dmin(1, (x * dx + y * dy) / length2)));
                final a : Float = x - t * dx;
                final b : Float = y - t * dy;
                final d2 : Float = a * a + b * b;
                if (cap > 0.0 && d2 > cap * cap * r2) {
                    continue;
                }
                final old : Float = this.values[row][col];
                final strength : Float = r2 / jre.lang.JavaMath.dmax(d2, 0.000001);
                final value : Float = (erase ? jre.lang.JavaMath.dmin(old, d2 / r2) : (additive ? old + strength : jre.lang.JavaMath.dmax(old, strength)));
                if (old != value) {
                    this.values[row][col] = value;
                    this.dirty = true;
                    this.hitboxesDirty = true;
                }
            }
        }
    }

    private function spans(vertical : Bool) : haxe.ds.Vector<Int> {
        final across : Int = (vertical ? this.heightField : this.widthField);
        final along : Int = (vertical ? this.widthField : this.heightField);
        final step : Float = (vertical ? this.cellHeightField : this.cellWidthField);
        final stride : Float = (vertical ? this.cellWidthField : this.cellHeightField);
        final axis : Int = (vertical ? 1 : 0);
        final cells : Int = ((vertical ? this.values.length : this.values[0].length)) - 1;
        final strips : Int = ((vertical ? this.values[0].length : this.values.length)) - 1;
        final inverse : Bool = !vertical && this.outside;
        var result : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...128) 0]);
        var size : Int = 0;
        {
            var offset : Int = 0;
            while (offset < along) {
                // continue skips the update below
            final index : Int = jre.lang.JavaMath.d2i((offset / stride));
            if (index >= strips) {
                break;
            }
            final fraction : Float = jre.lang.JavaMath.dmin(1, (offset % stride + 0.5) / stride);
            var start : Int = -1;
            var previous : Float = 0.0;
            var wasInside : Bool = false;
            for (i in 0...cells + 1) {
                final lo : Float = (vertical ? this.values[i][index] : this.values[index][i]);
                final hi : Float = (vertical ? this.values[i][index + 1] : this.values[index + 1][i]);
                final value : Float = lo + (hi - lo) * fraction;
                final inside : Bool = inverse != (value >= this.thresholdField);
                if (inside != wasInside || (inside && i == cells)) {
                    var edge : Int = 0;
                    if (inside && wasInside) {
                        edge = across;
                    } else if (i == 0) {
                        edge = 0;
                    } else {
                        edge = jre.lang.JavaMath.imin(across, (jre.lang.JavaMath.roundD((i - 1 + (this.thresholdField - previous) / (value - previous)) * step)).low);
                    }
                    if (inside && !wasInside) {
                        start = edge;
                    }
                    wasInside = inside;
                    if (!inside || i == cells) {
                        if (size + 4 > result.length) {
                            result = Arrays.copyOf(result, result.length * 2);
                        }
                        final end : Int = (inside ? across : edge);
                        final thickness : Int = jre.lang.JavaMath.imin(2, along - offset);
                        if (end == start) {
                            previous = value;
                            continue;
                        }
                        if (size >= 4 && result[size - 4 + axis] == start && result[size - 2 + axis] == end - start && result[size - 3 - axis] + result[size - 1 - axis] == offset) {
                            result[size - 1 - axis] += thickness;
                            previous = value;
                            continue;
                        }
                        result[size++] = (vertical ? offset : start);
                        result[size++] = (vertical ? start : offset);
                        result[size++] = (vertical ? thickness : end - start);
                        result[size++] = (vertical ? end - start : thickness);
                    }
                }
                previous = value;
            }
                offset += 2;
            }
        }
        return Arrays.copyOf(result, size);
    }

    public function draw() : Void {
        if (this.dirty) {
            this.runs = this.spans(false);
            if (this.pixels.length > 0) {
                Arrays.fill(this.pixels, 0);
                this.firstRow = this.heightField;
                this.lastRow = 0;
                {
                    var i : Int = 0;
                    while (i < this.runs.length) {
                    final top : Int = this.runs[i + 1];
                    final bottom : Int = top + this.runs[i + 3];
                    this.firstRow = jre.lang.JavaMath.imin(this.firstRow, top);
                    this.lastRow = jre.lang.JavaMath.imax(this.lastRow, bottom);
                    for (y in top...bottom) {
                        final start : Int = this.widthField * y + this.runs[i];
                        Arrays.fill(this.pixels, start, start + this.runs[i + 2], this.fill);
                    }
                        i += 4;
                    }
                }
            }
            this.dirty = false;
        }
    }

    public function updateHitboxes() : Void {
        if (this.hitboxesDirty) {
            this.bounds = this.spans(true);
            this.hitboxesDirty = false;
        }
    }

    public function hitboxes() : haxe.ds.Vector<Int> {
        return this.bounds;
    }

    public function paintFill(graphics : Graphics) : Void {
        if (this.lastRow > this.firstRow) {
            graphics.drawRGB(this.pixels, this.firstRow * this.widthField, this.widthField, 0, this.firstRow, this.widthField, this.lastRow - this.firstRow, true);
        }
    }

    public function paint(graphics : Graphics, image : GDWorldImage, x : Int, y : Int) : Void {
        final spans : haxe.ds.Vector<Int> = this.runs;
        {
            var i : Int = 0;
            while (i < spans.length) {
            image.region(graphics, x, y, spans[i], spans[i + 1], spans[i + 2], spans[i + 3]);
                i += 4;
            }
        }
    }

}

