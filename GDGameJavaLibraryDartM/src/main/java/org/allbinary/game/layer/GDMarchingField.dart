// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/Arrays.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/layer/GDWorldImage.dart';

// Inverse-square samples in scene space. Render and collision share the same threshold contour. 
class GDMarchingField {
    static final GDMarchingField EMPTY = GDMarchingField(0, 0, 1, 1);
    double cellWidth_jfield = 0.0;
    double cellHeight_jfield = 0.0;
    double threshold_jfield = 0.0;
    bool outside = false;
    bool interpolated = false;
    double territoryBorder = 0.0;
    dynamic values;
    int width_jfield = 0;
    int height_jfield = 0;
    dynamic runs;
    dynamic bounds;
    bool dirty = false;
    bool hitboxesDirty = false;
    dynamic pixels;
    int fill = 0;
    int firstRow = 0;
    int lastRow = 0;
    late List<int> floodQueue;

    // Java field initializers run after the base constructor
    void initFieldsGDMarchingField() {
    
    
    this.threshold_jfield = 1.0;
    this.outside = false;
    this.interpolated = false;
    this.territoryBorder = 19.0;
    
    
    
    this.runs = jTagJavaArray('INT', List<int>.filled(0, 0));
    this.bounds = jTagJavaArray('INT', List<int>.filled(0, 0));
    this.dirty = false;
    this.hitboxesDirty = false;
    this.pixels = jTagJavaArray('INT', List<int>.filled(0, 0));
    this.fill = 0;
    this.firstRow = 0;
    this.lastRow = 0;
    this.floodQueue = jTagJavaArray('INT', List<int>.filled(0, 0));
    }
    

    void setFill(int red, int green, int blue, int alpha) {
        this.fill = jint((alpha << 24) | (red << 16) | (green << 8) | blue);
        this.pixels = jTagJavaArray('INT', List<int>.filled(jint(this.width_jfield * this.height_jfield), 0));
        this.dirty = true;
    }
    

    int fillOpacity() {
        return ((this.fill) & 0xFFFFFFFF) >> 24;
    }
    

    void setFillColor(int color) {
        final int next = (this.fill & -16777216) | (color & 0xffffff);
        if (this.fill != next && !identical(this, GDMarchingField.EMPTY)) {
            this.fill = next;
            this.dirty = true;
        }
    }
    

    void setFillOpacity(int opacity) {
        final int next = jint((this.fill & 0xffffff) | (JMath.maxInt(0, (255 < opacity ? 255 : opacity)) << 24));
        if (this.fill != next && !identical(this, GDMarchingField.EMPTY)) {
            this.fill = next;
            this.dirty = true;
        }
    }
    

    double threshold() {
        return this.threshold_jfield;
    }
    

    double cellWidth() {
        return this.cellWidth_jfield;
    }
    

    double cellHeight() {
        return this.cellHeight_jfield;
    }
    

    bool fillOutside() {
        return this.outside;
    }
    

    void setInterpolated(bool value) {
        this.interpolated = value;
    }
    

    void setThreshold(double threshold) {
        if (!identical(this, GDMarchingField.EMPTY) && this.threshold_jfield != threshold) {
            this.threshold_jfield = threshold;
            this.dirty = true;
            this.hitboxesDirty = true;
        }
    }
    

    void setFillOutside(bool value) {
        if (!identical(this, GDMarchingField.EMPTY) && this.outside != value) {
            this.outside = value;
            this.dirty = true;
        }
    }
    

    void setCellSize(double width, double height) {
        if (identical(this, GDMarchingField.EMPTY) || width < 1.0 || height < 1.0 || Double.isNaN(width) || Double.isNaN(height)) {
            return;
        }
        if (width != this.cellWidth_jfield || height != this.cellHeight_jfield) {
            this.cellWidth_jfield = width;
            this.cellHeight_jfield = height;
            if (this.interpolated) {
                this.clear();
            }
            this.dirty = true;
            this.hitboxesDirty = true;
        }
    }
    

    double valueAt(double x, double y) {
        final int column = JMath.toInt32(JMath.floor(x / this.cellWidth_jfield));
        final int row = JMath.toInt32(JMath.floor(y / this.cellHeight_jfield));
        if (row < 0 || column < 0 || row >= this.values.length || column >= this.values[0]!.length) {
            return 0.0;
        }
        if (!this.interpolated) {
            return this.values[row]![column];
        }
        if (jint(row + 1) >= this.rows() || jint(column + 1) >= this.columns()) {
            return 0.0;
        }
        final double gridX = x / this.cellWidth_jfield;
        final double gridY = y / this.cellHeight_jfield;
        double weighted = 0.0;
        double total = 0.0;
        for (int v = row; v <= jint(row + 1); v = jint(v + 1)) {
            for (int u = column; u <= jint(column + 1); u = jint(u + 1)) {
                final double distance = JMath.hypot((u).toDouble() - gridX, (v).toDouble() - gridY);
                if (distance == 0.0) {
                    return this.values[v]![u];
                }
                weighted += this.values[v]![u] / distance;
                total += 1.0 / distance;
            }
        }
        return weighted / total;
    }
    

    bool contains(double x, double y) {
        if (this.interpolated && this.outside) {
            return this.valueAt(x, y) < this.threshold_jfield;
        }
        return this.valueAt(x, y) > this.threshold_jfield;
    }
    

    void initializeTerritory(double border) {
        if (identical(this, GDMarchingField.EMPTY)) {
            return;
        }
        this.territoryBorder = border;
        this.clear();
        this.stroke(0.0, 0.0, (this.width_jfield).toDouble(), 0.0, border, 1.5, false);
        this.stroke((this.width_jfield).toDouble(), 0.0, (this.width_jfield).toDouble(), (this.height_jfield).toDouble(), border, 1.5, false);
        this.stroke((this.width_jfield).toDouble(), (this.height_jfield).toDouble(), 0.0, (this.height_jfield).toDouble(), border, 1.5, false);
        this.stroke(0.0, (this.height_jfield).toDouble(), 0.0, 0.0, border, 1.5, false);
        this.draw();
        this.updateHitboxes();
    }
    

    int completion() {
        final double start = this.territoryBorder * 1.5;
        final double strideX = ((this.width_jfield).toDouble() - 2.0 * start) / 9.0;
        final double strideY = ((this.height_jfield).toDouble() - 2.0 * start) / 9.0;
        int count = 0;
        for (int y = 0; y < 10; y++) {
            for (int x = 0; x < 10; x++) {
                if (this.valueAt(start + (x).toDouble() * strideX, start + (y).toDouble() * strideY) > 1.0) {
                    count = jint(count + 1);
                }
            }
        }
        return count;
    }
    

    int visit(int x, int y, double threshold, double fillValue, bool erase, int count) {
        if (x < 0 || x >= this.columns() || y < 0 || y >= this.rows()) {
            return count;
        }
        final double old = this.values[y]![x];
        if (old == fillValue || ((erase ? old <= threshold : old >= threshold))) {
            return count;
        }
        this.values[y]![x] = fillValue;
        this.floodQueue[count] = jint(y * (this.columns() as int) + x);
        return jint(count + 1);
    }
    

    void flood(double originX, double originY, double limit, double thickness, double cappingRatio, bool erase) {
        if (identical(this, GDMarchingField.EMPTY)) {
            return;
        }
        final int columns = this.columns();
        final int rows = this.rows();
        if (this.floodQueue.length < jint(rows * columns)) {
            this.floodQueue = jTagJavaArray('INT', List<int>.filled(jint(rows * columns), 0));
        }
        final double radius = thickness / this.cellWidth_jfield;
        final double fillValue = (erase ? 0.0 : JMath.maxDouble(limit, radius * radius * 1024.0 * 1024.0));
        int count = this.visit(jint(JMath.round(originX / this.cellWidth_jfield)), jint(JMath.round(originY / this.cellHeight_jfield)), limit, fillValue, erase, 0);
        if (count == 0) {
            return;
        }
        for (int i = 0; i < count; i++) {
            final int x = (this.floodQueue[i]).remainder(columns);
            final int y = jint(this.floodQueue[i] ~/ columns);
            count = this.visit(x - 1, y, limit, fillValue, erase, count);
            count = this.visit(jint(x + 1), y, limit, fillValue, erase, count);
            count = this.visit(x, jint(y - 1), limit, fillValue, erase, count);
            count = this.visit(x, jint(y + 1), limit, fillValue, erase, count);
        }
        if (cappingRatio > 0.0 && thickness > 0.0) {
            for (int i = 0; i < count; i++) {
                final int x = (this.floodQueue[i]).remainder(columns);
                final int y = jint(this.floodQueue[i] ~/ columns);
                if ((x > 0 && this.values[y]![x - 1] != fillValue) || (jint(x + 1) < columns && this.values[y]![x + 1] != fillValue) || (y > 0 && this.values[y - 1]![x] != fillValue) || (jint(y + 1) < rows && this.values[y + 1]![x] != fillValue)) {
                    this.stroke((x).toDouble() * this.cellWidth_jfield, (y).toDouble() * this.cellHeight_jfield, (x).toDouble() * this.cellWidth_jfield, (y).toDouble() * this.cellHeight_jfield, thickness, cappingRatio, erase);
                    this.values[y]![x] = fillValue;
                }
            }
        }
        this.dirty = true;
        this.hitboxesDirty = true;
    }
    

    int width() {
        return this.width_jfield;
    }
    

    int height() {
        return this.height_jfield;
    }
    

    int columns() {
        return this.values[0]!.length;
    }
    

    int rows() {
        return this.values.length;
    }
    

    void setGridValue(int column, int row, double value) {
        if (identical(this, GDMarchingField.EMPTY) || column < 0 || row < 0 || column >= this.columns() || row >= this.rows()) {
            return;
        }
        if (this.values[row]![column] != value) {
            this.values[row]![column] = value;
            this.dirty = true;
            this.hitboxesDirty = true;
        }
    }
    

    void transform(double coefficient, double offset) {
        if (identical(this, GDMarchingField.EMPTY)) {
            return;
        }
        for (List<double> row in jiterate<List<double>>(this.values)) {
            for (int x = 0; x < row.length; x++) {
                row[x] = (coefficient == 0.0 ? offset : coefficient * row[x] + offset);
            }
        }
        this.dirty = true;
        this.hitboxesDirty = true;
    }
    

    void clamp(double minimum, double maximum) {
        if (identical(this, GDMarchingField.EMPTY)) {
            return;
        }
        for (List<double> row in jiterate<List<double>>(this.values)) {
            for (int x = 0; x < row.length; x++) {
                row[x] = JMath.maxDouble(minimum, JMath.minDouble(maximum, row[x]));
            }
        }
        this.dirty = true;
        this.hitboxesDirty = true;
    }
    

    static double combine(double old, double value, dynamic operation) {
        switch (operation) {
            case "Addition":
                return old + value;
            case "Subtraction":
                return old - value;
            case "Multiplication":
                return old * value;
            case "Minimum":
                return JMath.minDouble(old, value);
            default:
                return JMath.maxDouble(old, value);
        }
    }
    

    void hill(double centerX, double centerY, double height, double radius, double opacity, double cappingRatio, dynamic operation) {
        if (identical(this, GDMarchingField.EMPTY) || radius <= 0.0) {
            return;
        }
        final double peak = JMath.maxDouble(1.0, height);
        final double scale = JMath.log(peak) * this.cellWidth_jfield * this.cellWidth_jfield / (radius * radius);
        final double reach = radius * cappingRatio;
        final int firstX = JMath.maxInt(0, JMath.toInt32(JMath.floor((centerX - reach) / this.cellWidth_jfield)));
        final int lastX = JMath.minInt(jint(this.columns() - 1), JMath.toInt32(JMath.ceil((centerX + reach) / this.cellWidth_jfield)));
        final int firstY = JMath.maxInt(0, JMath.toInt32(JMath.floor((centerY - reach) / this.cellHeight_jfield)));
        final int lastY = JMath.minInt(jint(this.rows() - 1), JMath.toInt32(JMath.ceil((centerY + reach) / this.cellHeight_jfield)));
        for (int y = firstY; y <= lastY; y = jint(y + 1)) {
            final double dy = (y).toDouble() - centerY / this.cellHeight_jfield;
            for (int x = firstX; x <= lastX; x = jint(x + 1)) {
                final double dx = (x).toDouble() - centerX / this.cellWidth_jfield;
                final double distanceSquared = JMath.maxDouble(1.0 / ((1024 * 1024)).toDouble(), dx * dx + dy * dy);
                final double strength = opacity * peak * JMath.exp(-distanceSquared * scale);
                this.setGridValue(x, y, GDMarchingField.combine(this.values[y]![x], strength, operation));
            }
        }
    }
    

    double normal(double pointX, double pointY, int component) {
        if (pointX < 0.0 || pointY < 0.0 || pointX > (this.width_jfield).toDouble() || pointY > (this.height_jfield).toDouble()) {
            return 0.0;
        }
        if (this.rows() < 3 || this.columns() < 3) {
            return ((component == 2 ? 1 : 0)).toDouble();
        }
        final double gridX = JMath.maxDouble(1.0, JMath.minDouble((jint(this.columns() - 2)).toDouble(), pointX / this.cellWidth_jfield));
        final double gridY = JMath.maxDouble(1.0, JMath.minDouble((jint(this.rows() - 2)).toDouble(), pointY / this.cellHeight_jfield));
        final int column = JMath.toInt32(gridX);
        final int row = JMath.toInt32(gridY);
        double nx = 0.0;
        double ny = 0.0;
        double nz = 0.0;
        for (int y = row; (y).toDouble() <= JMath.ceil(gridY); y = jint(y + 1)) {
            for (int x = column; (x).toDouble() <= JMath.ceil(gridX); x = jint(x + 1)) {
                final double z = this.values[y]![x];
                final double left = this.values[y]![x - 1] - z;
                final double right = this.values[y]![x + 1] - z;
                final double top = this.values[y - 1]![x] - z;
                final double bottom = this.values[y + 1]![x] - z;
                final double l = 1.0 / JMath.hypot(1.0, left);
                final double r = 1.0 / JMath.hypot(1.0, right);
                final double t = 1.0 / JMath.hypot(1.0, top);
                final double b = 1.0 / JMath.hypot(1.0, bottom);
                final double distance = JMath.hypot(gridX - (x).toDouble(), gridY - (y).toDouble());
                final double weight = (distance == 0.0 ? 1.0 : 1.0 / distance);
                nx += (left * l - right * r) * (t + b) * weight;
                ny += (top * t - bottom * b) * (l + r) * weight;
                nz += (l + r) * (t + b) * weight;
            }
        }
        final double length = JMath.sqrt(nx * nx + ny * ny + nz * nz);
        if (length == 0.0) {
            return ((component == 2 ? 1 : 0)).toDouble();
        }
        return ((component == 0 ? nx : (component == 1 ? ny : nz))) / length;
    }
    

    void merge(GDMarchingField source, String operation) {
        if (identical(this, GDMarchingField.EMPTY) || identical(source, GDMarchingField.EMPTY)) {
            return;
        }
        final int rows = JMath.minInt(this.values.length, source.values.length);
        final int columns = JMath.minInt(this.values[0]!.length, source.values[0]!.length);
        for (int row = 0; row < rows; row++) {
            final List<double> output = this.values[row]!;
            final List<double> input = source.values[row]!;
            for (int column = 0; column < columns; column++) {
                final double old = output[column];
                final double value = input[column];
                output[column] = GDMarchingField.combine(old, value, operation);
                if (output[column] != old) {
                    this.dirty = true;
                    this.hitboxesDirty = true;
                }
            }
        }
    }
    

    void clear() {
        final int columns = jint(1 + JMath.toInt32(JMath.ceil((this.width_jfield).toDouble() / this.cellWidth_jfield)));
        final int rows = jint(1 + JMath.toInt32(JMath.ceil((this.height_jfield).toDouble() / this.cellHeight_jfield)));
        if (this.values.length != rows || this.values[0]!.length != columns) {
            this.values = List<List<double>>.generate(rows, (_) => List<double>.filled(columns, 0.0));
        } else {
            for (List<double> row in jiterate<List<double>>(this.values)) {
                Arrays.fill(row, 0.0);
            }
        }
        this.dirty = true;
        this.hitboxesDirty = true;
    }
    

    GDMarchingField(int width, int height, int cellWidth, int cellHeight) {
        this.initFieldsGDMarchingField();
        this.width_jfield = width;
        this.height_jfield = height;
        this.cellWidth_jfield = ((1 > cellWidth ? 1 : cellWidth)).toDouble();
        this.cellHeight_jfield = ((1 > cellHeight ? 1 : cellHeight)).toDouble();
        this.values = jlet2(jint(1 + JMath.toInt32(JMath.ceil((height).toDouble() / this.cellHeight_jfield))), jint(1 + JMath.toInt32(JMath.ceil((width).toDouble() / this.cellWidth_jfield))), (ja, jb) => List<List<double>>.generate(ja, (_) => List<double>.filled(jb, 0.0)));
    }
    

    void stroke([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone, dynamic p3 = jnone, dynamic p4 = jnone, dynamic p5 = jnone, dynamic p6 = jnone, dynamic p7 = jnone]) {
        if (!identical(p6, jnone) && identical(p7, jnone) && p0 is double && p1 is double && p2 is double && p3 is double && p4 is double && p5 is double && p6 is bool) {
            this.stroke$7(p0, p1, p2, p3, p4, p5, p6);
            return;
        }
        if (!identical(p7, jnone) && p0 is double && p1 is double && p2 is double && p3 is double && p4 is double && p5 is double && p6 is bool && p7 is bool) {
            this.stroke$8(p0, p1, p2, p3, p4, p5, p6, p7);
            return;
        }
        throw JException('NoSuchMethodError', 'stroke');
    }

    void stroke$7(double startX, double startY, double endX, double endY, double radius, double cap, bool erase) {
        this.stroke(startX, startY, endX, endY, radius, cap, erase, false);
    }
    

    void stroke$8(double startX, double startY, double endX, double endY, double radius, double cap, bool erase, bool additive) {
        if (radius <= 0.0 || identical(this, GDMarchingField.EMPTY)) {
            return;
        }
        final double dx = endX - startX;
        final double dy = endY - startY;
        final double length2 = dx * dx + dy * dy;
        final double r2 = radius * radius;
        final double reach = (cap <= 0.0 ? Double.POSITIVE_INFINITY : cap * radius);
        final int firstX = JMath.maxInt(0, JMath.toInt32(JMath.ceil((JMath.minDouble(startX, endX) - reach) / this.cellWidth_jfield)));
        final int lastX = JMath.minInt(this.values[0]!.length - 1, JMath.toInt32(JMath.floor((JMath.maxDouble(startX, endX) + reach) / this.cellWidth_jfield)));
        final int firstY = JMath.maxInt(0, JMath.toInt32(JMath.ceil((JMath.minDouble(startY, endY) - reach) / this.cellHeight_jfield)));
        final int lastY = JMath.minInt(this.values.length - 1, JMath.toInt32(JMath.floor((JMath.maxDouble(startY, endY) + reach) / this.cellHeight_jfield)));
        for (int row = firstY; row <= lastY; row++) {
            final double y = (row).toDouble() * this.cellHeight_jfield - startY;
            for (int col = firstX; col <= lastX; col++) {
                final double x = (col).toDouble() * this.cellWidth_jfield - startX;
                final double t = (length2 == 0.0 ? 0.0 : JMath.maxDouble(0.0, JMath.minDouble(1.0, (x * dx + y * dy) / length2)));
                final double a = x - t * dx;
                final double b = y - t * dy;
                final double d2 = a * a + b * b;
                if (cap > 0.0 && d2 > cap * cap * r2) {
                    continue;
                }
                final double old = this.values[row]![col];
                final double strength = r2 / JMath.maxDouble(d2, 0.000001);
                final double value = (erase ? JMath.minDouble(old, d2 / r2) : (additive ? old + strength : JMath.maxDouble(old, strength)));
                if (old != value) {
                    this.values[row]![col] = value;
                    this.dirty = true;
                    this.hitboxesDirty = true;
                }
            }
        }
    }
    

    List<int> spans(bool vertical) {
        final int across = (vertical ? this.height_jfield : this.width_jfield);
        final int along = (vertical ? this.width_jfield : this.height_jfield);
        final double step = (vertical ? this.cellHeight_jfield : this.cellWidth_jfield);
        final double stride = (vertical ? this.cellWidth_jfield : this.cellHeight_jfield);
        final int axis = (vertical ? 1 : 0);
        final int cells = ((vertical ? this.values.length : this.values[0]!.length)) - 1;
        final int strips = ((vertical ? this.values[0]!.length : this.values.length)) - 1;
        final bool inverse = !vertical && this.outside;
        List<int> result = jTagJavaArray('INT', List<int>.filled(128, 0));
        int size = 0;
        for (int offset = 0; offset < along; offset = jint(offset + 2)) {
            final int index = JMath.toInt32(((offset).toDouble() / stride));
            if (index >= strips) {
                break;
            }
            final double fraction = JMath.minDouble(1.0, (((offset).toDouble()).remainder(stride) + 0.5) / stride);
            int start = -1;
            double previous = 0.0;
            bool wasInside = false;
            for (int i = 0; i <= cells; i++) {
                final double lo = (vertical ? this.values[i]![index] : this.values[index]![i]);
                final double hi = (vertical ? this.values[i]![index + 1] : this.values[index + 1]![i]);
                final double value = lo + (hi - lo) * fraction;
                final bool inside = inverse != (value >= this.threshold_jfield);
                if (inside != wasInside || (inside && i == cells)) {
                    int edge = 0;
                    if (inside && wasInside) {
                        edge = across;
                    } else if (i == 0) {
                        edge = 0;
                    } else {
                        edge = JMath.minInt(across, jint(JMath.round(((i - 1).toDouble() + (this.threshold_jfield - previous) / (value - previous)) * step)));
                    }
                    if (inside && !wasInside) {
                        start = edge;
                    }
                    wasInside = inside;
                    if (!inside || i == cells) {
                        if (jint(size + 4) > result.length) {
                            result = Arrays.copyOf(result, jint(result.length * 2));
                        }
                        final int end = (inside ? across : edge);
                        final int thickness = JMath.minInt(2, jint(along - offset));
                        if (end == start) {
                            previous = value;
                            continue;
                        }
                        if (size >= 4 && result[size - 4 + axis] == start && result[size - 2 + axis] == jint(end - start) && jint(result[size - 3 - axis] + (result[size - 1 - axis] as int)) == offset) {
                            result[size - 1 - axis] = jint(result[size - 1 - axis] + thickness);
                            previous = value;
                            continue;
                        }
                        result[size++] = (vertical ? offset : start);
                        result[size++] = (vertical ? start : offset);
                        result[size++] = (vertical ? thickness : jint(end - start));
                        result[size++] = (vertical ? jint(end - start) : thickness);
                    }
                }
                previous = value;
            }
        }
        return Arrays.copyOf(result, size);
    }
    

    void draw() {
        if (this.dirty) {
            this.runs = this.spans(false);
            if (this.pixels.length > 0) {
                Arrays.fill(this.pixels, 0);
                this.firstRow = this.height_jfield;
                this.lastRow = 0;
                for (int i = 0; i < this.runs.length; i = jint(i + 4)) {
                    final int top = this.runs[i + 1];
                    final int bottom = jint(top + (this.runs[i + 3] as int));
                    this.firstRow = (this.firstRow < top ? this.firstRow : top);
                    this.lastRow = (this.lastRow > bottom ? this.lastRow : bottom);
                    for (int y = top; y < bottom; y++) {
                        final int start = jint(this.width_jfield * y + (this.runs[i] as int));
                        Arrays.fill(this.pixels, start, jint(start + (this.runs[i + 2] as int)), this.fill);
                    }
                }
            }
            this.dirty = false;
        }
    }
    

    void updateHitboxes() {
        if (this.hitboxesDirty) {
            this.bounds = this.spans(true);
            this.hitboxesDirty = false;
        }
    }
    

    List<int> hitboxes() {
        return this.bounds;
    }
    

    void paintFill(dynamic graphics) {
        if (this.lastRow > this.firstRow) {
            graphics.drawRGB(this.pixels, jint(this.firstRow * this.width_jfield), this.width_jfield, 0, this.firstRow, this.width_jfield, jint(this.lastRow - this.firstRow), true);
        }
    }
    

    void paint(dynamic graphics, dynamic image, int x, int y) {
        final List<int> spans = this.runs;
        for (int i = 0; i < spans.length; i = jint(i + 4)) {
            image.region(graphics, x, y, spans[i], spans[i + 1], spans[i + 2], spans[i + 3]);
        }
    }
}

