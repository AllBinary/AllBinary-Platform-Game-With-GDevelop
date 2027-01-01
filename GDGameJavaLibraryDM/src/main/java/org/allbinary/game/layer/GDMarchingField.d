// Generated Code Do Not Modify
module org_allbinary_game_layer_GDMarchingField;

import jall;
static import java_util_Arrays;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_layer_GDWorldImage;

//Inverse-square samples in scene space. Render and collision share the same threshold contour.
final class GDMarchingField : JObjectBase
{
    alias Arrays = java_util_Arrays.Arrays;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GDWorldImage = org_allbinary_game_layer_GDWorldImage.GDWorldImage;
    private double cellWidth_jfield = 0;
    private double cellHeight_jfield = 0;
    private double threshold_jfield = 1.0;
    private bool outside; alias outside_jfield = outside;
    private bool interpolated; alias interpolated_jfield = interpolated;
    private double territoryBorder = 19.0; alias territoryBorder_jfield = territoryBorder;
    private double[][] values; alias values_jfield = values;
    private int width_jfield;
    private int height_jfield;
    private int[] runs; alias runs_jfield = runs;
    private int[] bounds; alias bounds_jfield = bounds;
    private bool dirty; alias dirty_jfield = dirty;
    private bool hitboxesDirty; alias hitboxesDirty_jfield = hitboxesDirty;
    private int[] pixels; alias pixels_jfield = pixels;
    private int fill; alias fill_jfield = fill;
    private int firstRow; alias firstRow_jfield = firstRow;
    private int lastRow; alias lastRow_jfield = lastRow;
    private int[] floodQueue; alias floodQueue_jfield = floodQueue;
    private static __gshared GDMarchingField jcell_EMPTY;
    static ref GDMarchingField EMPTY() { jclinit(); return jcell_EMPTY; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_EMPTY = new GDMarchingField(0, 0, 1, 1);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDMarchingField()
{
    this.runs = jnewArray!(int[])(0);
    this.bounds = jnewArray!(int[])(0);
    this.pixels = jnewArray!(int[])(0);
    this.floodQueue = jnewArray!(int[])(0);
}
    

    void setFill(int red, int green, int blue, int alpha)
    {
        this.fill = (alpha << 24) | (red << 16) | (green << 8) | blue;
        this.pixels = jnewArray!(int[])(this.width_jfield * this.height_jfield);
        this.dirty = true;
    }
    

    int fillOpacity()
    {
        return this.fill >>> 24;
    }
    

    void setFillColor(int color)
    {
        int next = (this.fill & cast(int) 0xff000000) | (color & 0xffffff);
        if (this.fill != next && this !is GDMarchingField.EMPTY) {
            this.fill = next;
            this.dirty = true;
        }
    }
    

    void setFillOpacity(int opacity)
    {
        int next = (this.fill & 0xffffff) | (Math.max(0, Math.min(255, opacity)) << 24);
        if (this.fill != next && this !is GDMarchingField.EMPTY) {
            this.fill = next;
            this.dirty = true;
        }
    }
    

    double threshold()
    {
        return this.threshold_jfield;
    }
    

    double cellWidth()
    {
        return this.cellWidth_jfield;
    }
    

    double cellHeight()
    {
        return this.cellHeight_jfield;
    }
    

    bool fillOutside()
    {
        return this.outside;
    }
    

    void setInterpolated(bool value)
    {
        this.interpolated = value;
    }
    

    void setThreshold(double threshold)
    {
        if (this !is GDMarchingField.EMPTY && this.threshold_jfield != threshold) {
            this.threshold_jfield = threshold;
            this.dirty = true;
            this.hitboxesDirty = true;
        }
    }
    

    void setFillOutside(bool value)
    {
        if (this !is GDMarchingField.EMPTY && this.outside != value) {
            this.outside = value;
            this.dirty = true;
        }
    }
    

    void setCellSize(double width, double height)
    {
        if (this is GDMarchingField.EMPTY || width < 1.0 || height < 1.0 || Double.isNaN(width) || Double.isNaN(height)) {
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
    

    double valueAt(double x, double y)
    {
        int column = jdoubleToInt(Math.floor(x / this.cellWidth_jfield));
        int row = jdoubleToInt(Math.floor(y / this.cellHeight_jfield));
        if (row < 0 || column < 0 || row >= cast(int) this.values.length || column >= cast(int) this.values[0].length) {
            return 0.0;
        }
        if (!this.interpolated) {
            return this.values[row][column];
        }
        if (row + 1 >= this.rows() || column + 1 >= this.columns()) {
            return 0.0;
        }
        double gridX = x / this.cellWidth_jfield;
        double gridY = y / this.cellHeight_jfield;
        double weighted = 0.0;
        double total = 0.0;
        for (int v = row; v <= row + 1; v++) {
            for (int u = column; u <= column + 1; u++) {
                double distance = Math.hypot(cast(double) (u) - gridX, cast(double) (v) - gridY);
                if (distance == 0.0) {
                    return this.values[v][u];
                }
                weighted += this.values[v][u] / distance;
                total += 1.0 / distance;
            }
        }
        return weighted / total;
    }
    

    bool contains(double x, double y)
    {
        if (this.interpolated && this.outside) {
            return this.valueAt(x, y) < this.threshold_jfield;
        }
        return this.valueAt(x, y) > this.threshold_jfield;
    }
    

    void initializeTerritory(double border)
    {
        if (this is GDMarchingField.EMPTY) {
            return;
        }
        this.territoryBorder = border;
        this.clear();
        this.stroke(0, 0, this.width_jfield, 0, border, 1.5, false);
        this.stroke(this.width_jfield, 0, this.width_jfield, this.height_jfield, border, 1.5, false);
        this.stroke(this.width_jfield, this.height_jfield, 0, this.height_jfield, border, 1.5, false);
        this.stroke(0, this.height_jfield, 0, 0, border, 1.5, false);
        this.draw();
        this.updateHitboxes();
    }
    

    int completion()
    {
        double start = this.territoryBorder * 1.5;
        double strideX = (cast(double) (this.width_jfield) - 2.0 * start) / 9.0;
        double strideY = (cast(double) (this.height_jfield) - 2.0 * start) / 9.0;
        int count = 0;
        for (int y = 0; y < 10; y++) {
            for (int x = 0; x < 10; x++) {
                if (this.valueAt(start + cast(double) (x) * strideX, start + cast(double) (y) * strideY) > 1.0) {
                    count++;
                }
            }
        }
        return count;
    }
    

    private int visit(int x, int y, double threshold, double fillValue, bool erase, int count)
    {
        if (x < 0 || x >= this.columns() || y < 0 || y >= this.rows()) {
            return count;
        }
        double old = this.values[y][x];
        if (old == fillValue || ((erase ? old <= threshold : old >= threshold))) {
            return count;
        }
        this.values[y][x] = fillValue;
        this.floodQueue[count] = y * this.columns() + x;
        return count + 1;
    }
    

    void flood(double originX, double originY, double limit, double thickness, double cappingRatio, bool erase)
    {
        if (this is GDMarchingField.EMPTY) {
            return;
        }
        int columns = this.columns();
        int rows = this.rows();
        if (cast(int) this.floodQueue.length < rows * columns) {
            this.floodQueue = jnewArray!(int[])(rows * columns);
        }
        double radius = thickness / this.cellWidth_jfield;
        double fillValue = (erase ? 0 : Math.max(limit, radius * radius * 1024.0 * 1024.0));
        int count = this.visit(jprim!(int)(Math.round(originX / this.cellWidth_jfield)), jprim!(int)(Math.round(originY / this.cellHeight_jfield)), limit, fillValue, erase, 0);
        if (count == 0) {
            return;
        }
        for (int i = 0; i < count; i++) {
            int x = jrem(this.floodQueue[i], columns);
            int y = jdiv(this.floodQueue[i], columns);
            count = this.visit(x - 1, y, limit, fillValue, erase, count);
            count = this.visit(x + 1, y, limit, fillValue, erase, count);
            count = this.visit(x, y - 1, limit, fillValue, erase, count);
            count = this.visit(x, y + 1, limit, fillValue, erase, count);
        }
        if (cappingRatio > 0.0 && thickness > 0.0) {
            for (int i = 0; i < count; i++) {
                int x = jrem(this.floodQueue[i], columns);
                int y = jdiv(this.floodQueue[i], columns);
                if ((x > 0 && this.values[y][x - 1] != fillValue) || (x + 1 < columns && this.values[y][x + 1] != fillValue) || (y > 0 && this.values[y - 1][x] != fillValue) || (y + 1 < rows && this.values[y + 1][x] != fillValue)) {
                    this.stroke(cast(double) (x) * this.cellWidth_jfield, cast(double) (y) * this.cellHeight_jfield, cast(double) (x) * this.cellWidth_jfield, cast(double) (y) * this.cellHeight_jfield, thickness, cappingRatio, erase);
                    this.values[y][x] = fillValue;
                }
            }
        }
        this.dirty = true;
        this.hitboxesDirty = true;
    }
    

    int width()
    {
        return this.width_jfield;
    }
    

    int height()
    {
        return this.height_jfield;
    }
    

    int columns()
    {
        return cast(int) this.values[0].length;
    }
    

    int rows()
    {
        return cast(int) this.values.length;
    }
    

    void setGridValue(int column, int row, double value)
    {
        if (this is GDMarchingField.EMPTY || column < 0 || row < 0 || column >= this.columns() || row >= this.rows()) {
            return;
        }
        if (this.values[row][column] != value) {
            this.values[row][column] = value;
            this.dirty = true;
            this.hitboxesDirty = true;
        }
    }
    

    void transform(double coefficient, double offset)
    {
        if (this is GDMarchingField.EMPTY) {
            return;
        }
        foreach (double[] row; this.values) {
            for (int x = 0; x < cast(int) row.length; x++) {
                row[x] = (coefficient == 0.0 ? offset : coefficient * row[x] + offset);
            }
        }
        this.dirty = true;
        this.hitboxesDirty = true;
    }
    

    void clamp(double minimum, double maximum)
    {
        if (this is GDMarchingField.EMPTY) {
            return;
        }
        foreach (double[] row; this.values) {
            for (int x = 0; x < cast(int) row.length; x++) {
                row[x] = Math.max(minimum, Math.min(maximum, row[x]));
            }
        }
        this.dirty = true;
        this.hitboxesDirty = true;
    }
    

    static double combine(double old, double value, string operation)
    {
        switch (operation) {
        case "Addition": {
                return old + value;
        }
        case "Subtraction": {
                return old - value;
        }
        case "Multiplication": {
                return old * value;
        }
        case "Minimum": {
                return Math.min(old, value);
        }
        default: {
                return Math.max(old, value);
        }
        }
        return 0.0;
    }
    

    void hill(double centerX, double centerY, double height, double radius, double opacity, double cappingRatio, string operation)
    {
        if (this is GDMarchingField.EMPTY || radius <= 0.0) {
            return;
        }
        double peak = Math.max(1, height);
        double scale = Math.log(peak) * this.cellWidth_jfield * this.cellWidth_jfield / (radius * radius);
        double reach = radius * cappingRatio;
        int firstX = Math.max(0, jdoubleToInt(Math.floor((centerX - reach) / this.cellWidth_jfield)));
        int lastX = Math.min(this.columns() - 1, jdoubleToInt(Math.ceil((centerX + reach) / this.cellWidth_jfield)));
        int firstY = Math.max(0, jdoubleToInt(Math.floor((centerY - reach) / this.cellHeight_jfield)));
        int lastY = Math.min(this.rows() - 1, jdoubleToInt(Math.ceil((centerY + reach) / this.cellHeight_jfield)));
        for (int y = firstY; y <= lastY; y++) {
            double dy = cast(double) (y) - centerY / this.cellHeight_jfield;
            for (int x = firstX; x <= lastX; x++) {
                double dx = cast(double) (x) - centerX / this.cellWidth_jfield;
                double distanceSquared = Math.max(1.0 / cast(double) ((1024 * 1024)), dx * dx + dy * dy);
                double strength = opacity * peak * Math.exp(-distanceSquared * scale);
                this.setGridValue(x, y, GDMarchingField.combine(this.values[y][x], strength, operation));
            }
        }
    }
    

    double normal(double pointX, double pointY, int component)
    {
        if (pointX < 0.0 || pointY < 0.0 || pointX > cast(double) (this.width_jfield) || pointY > cast(double) (this.height_jfield)) {
            return 0.0;
        }
        if (this.rows() < 3 || this.columns() < 3) {
            return cast(double) ((component == 2 ? 1 : 0));
        }
        double gridX = Math.max(1, Math.min(this.columns() - 2, pointX / this.cellWidth_jfield));
        double gridY = Math.max(1, Math.min(this.rows() - 2, pointY / this.cellHeight_jfield));
        int column = jdoubleToInt(gridX);
        int row = jdoubleToInt(gridY);
        double nx = 0.0;
        double ny = 0.0;
        double nz = 0.0;
        for (int y = row; cast(double) (y) <= Math.ceil(gridY); y++) {
            for (int x = column; cast(double) (x) <= Math.ceil(gridX); x++) {
                double z = this.values[y][x];
                double left = this.values[y][x - 1] - z;
                double right = this.values[y][x + 1] - z;
                double top = this.values[y - 1][x] - z;
                double bottom = this.values[y + 1][x] - z;
                double l = 1.0 / Math.hypot(1, left);
                double r = 1.0 / Math.hypot(1, right);
                double t = 1.0 / Math.hypot(1, top);
                double b = 1.0 / Math.hypot(1, bottom);
                double distance = Math.hypot(gridX - cast(double) (x), gridY - cast(double) (y));
                double weight = (distance == 0.0 ? 1 : 1.0 / distance);
                nx += (left * l - right * r) * (t + b) * weight;
                ny += (top * t - bottom * b) * (l + r) * weight;
                nz += (l + r) * (t + b) * weight;
            }
        }
        double length = Math.sqrt(nx * nx + ny * ny + nz * nz);
        if (length == 0.0) {
            return cast(double) ((component == 2 ? 1 : 0));
        }
        return ((component == 0 ? nx : (component == 1 ? ny : nz))) / length;
    }
    

    void merge(GDMarchingField source, string operation)
    {
        if (this is GDMarchingField.EMPTY || source is GDMarchingField.EMPTY) {
            return;
        }
        int rows = Math.min(cast(int) this.values.length, cast(int) source.values.length);
        int columns = Math.min(cast(int) this.values[0].length, cast(int) source.values[0].length);
        for (int row = 0; row < rows; row++) {
            double[] output = this.values[row];
            double[] input = source.values[row];
            for (int column = 0; column < columns; column++) {
                double old = output[column];
                double value = input[column];
                output[column] = GDMarchingField.combine(old, value, operation);
                if (output[column] != old) {
                    this.dirty = true;
                    this.hitboxesDirty = true;
                }
            }
        }
    }
    

    void clear()
    {
        int columns = 1 + jdoubleToInt(Math.ceil(cast(double) (this.width_jfield) / this.cellWidth_jfield));
        int rows = 1 + jdoubleToInt(Math.ceil(cast(double) (this.height_jfield) / this.cellHeight_jfield));
        if (cast(int) this.values.length != rows || cast(int) this.values[0].length != columns) {
            this.values = jnewArray!(double[][])(rows, columns);
        } else {
            foreach (double[] row; this.values) {
                Arrays.fill(row, 0.0);
            }
        }
        this.dirty = true;
        this.hitboxesDirty = true;
    }
    

    this(int width, int height, int cellWidth, int cellHeight)
    {
        this.jfields_GDMarchingField();
        this.width_jfield = width;
        this.height_jfield = height;
        this.cellWidth_jfield = Math.max(1, cellWidth);
        this.cellHeight_jfield = Math.max(1, cellHeight);
        this.values = jnewArray!(double[][])(1 + jdoubleToInt(Math.ceil(cast(double) (height) / this.cellHeight_jfield)), 1 + jdoubleToInt(Math.ceil(cast(double) (width) / this.cellWidth_jfield)));
    }
    

    void stroke(double startX, double startY, double endX, double endY, double radius, double cap, bool erase)
    {
        this.stroke(startX, startY, endX, endY, radius, cap, erase, false);
    }
    

    void stroke(double startX, double startY, double endX, double endY, double radius, double cap, bool erase, bool additive)
    {
        if (radius <= 0.0 || this is GDMarchingField.EMPTY) {
            return;
        }
        double dx = endX - startX;
        double dy = endY - startY;
        double length2 = dx * dx + dy * dy;
        double r2 = radius * radius;
        double reach = (cap <= 0.0 ? Double.POSITIVE_INFINITY : cap * radius);
        int firstX = Math.max(0, jdoubleToInt(Math.ceil((Math.min(startX, endX) - reach) / this.cellWidth_jfield)));
        int lastX = Math.min(cast(int) this.values[0].length - 1, jdoubleToInt(Math.floor((Math.max(startX, endX) + reach) / this.cellWidth_jfield)));
        int firstY = Math.max(0, jdoubleToInt(Math.ceil((Math.min(startY, endY) - reach) / this.cellHeight_jfield)));
        int lastY = Math.min(cast(int) this.values.length - 1, jdoubleToInt(Math.floor((Math.max(startY, endY) + reach) / this.cellHeight_jfield)));
        for (int row = firstY; row <= lastY; row++) {
            double y = cast(double) (row) * this.cellHeight_jfield - startY;
            for (int col = firstX; col <= lastX; col++) {
                double x = cast(double) (col) * this.cellWidth_jfield - startX;
                double t = (length2 == 0.0 ? 0 : Math.max(0, Math.min(1, (x * dx + y * dy) / length2)));
                double a = x - t * dx;
                double b = y - t * dy;
                double d2 = a * a + b * b;
                if (cap > 0.0 && d2 > cap * cap * r2) {
                    continue;
                }
                double old = this.values[row][col];
                double strength = r2 / Math.max(d2, 0.000001);
                double value = (erase ? Math.min(old, d2 / r2) : (additive ? old + strength : Math.max(old, strength)));
                if (old != value) {
                    this.values[row][col] = value;
                    this.dirty = true;
                    this.hitboxesDirty = true;
                }
            }
        }
    }
    

    private int[] spans(bool vertical)
    {
        int across = (vertical ? this.height_jfield : this.width_jfield);
        int along = (vertical ? this.width_jfield : this.height_jfield);
        double step = (vertical ? this.cellHeight_jfield : this.cellWidth_jfield);
        double stride = (vertical ? this.cellWidth_jfield : this.cellHeight_jfield);
        int axis = (vertical ? 1 : 0);
        int cells = ((vertical ? cast(int) this.values.length : cast(int) this.values[0].length)) - 1;
        int strips = ((vertical ? cast(int) this.values[0].length : cast(int) this.values.length)) - 1;
        bool inverse = !vertical && this.outside;
        int[] result = new int[](128);
        int size = 0;
        for (int offset = 0; offset < along; offset += 2) {
            int index = jdoubleToInt((cast(double) (offset) / stride));
            if (index >= strips) {
                break;
            }
            double fraction = Math.min(1, (cast(double) (offset) % stride + 0.5) / stride);
            int start = -1;
            double previous = 0.0;
            bool wasInside = false;
            for (int i = 0; i <= cells; i++) {
                double lo = (vertical ? this.values[i][index] : this.values[index][i]);
                double hi = (vertical ? this.values[i][index + 1] : this.values[index + 1][i]);
                double value = lo + (hi - lo) * fraction;
                bool inside = inverse != (value >= this.threshold_jfield);
                if (inside != wasInside || (inside && i == cells)) {
                    int edge;
                    if (inside && wasInside) {
                        edge = across;
                    } else if (i == 0) {
                        edge = 0;
                    } else {
                        edge = Math.min(across, jprim!(int)(Math.round((cast(double) (i - 1) + (this.threshold_jfield - previous) / (value - previous)) * step)));
                    }
                    if (inside && !wasInside) {
                        start = edge;
                    }
                    wasInside = inside;
                    if (!inside || i == cells) {
                        if (size + 4 > cast(int) result.length) {
                            result = Arrays.copyOf(result, cast(int) result.length * 2);
                        }
                        int end = (inside ? across : edge);
                        int thickness = Math.min(2, along - offset);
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
        }
        return Arrays.copyOf(result, size);
    }
    

    void draw()
    {
        if (this.dirty) {
            this.runs = this.spans(false);
            if (cast(int) this.pixels.length > 0) {
                Arrays.fill(this.pixels, 0);
                this.firstRow = this.height_jfield;
                this.lastRow = 0;
                for (int i = 0; i < cast(int) this.runs.length; i += 4) {
                    int top = this.runs[i + 1];
                    int bottom = top + this.runs[i + 3];
                    this.firstRow = Math.min(this.firstRow, top);
                    this.lastRow = Math.max(this.lastRow, bottom);
                    for (int y = top; y < bottom; y++) {
                        int start = this.width_jfield * y + this.runs[i];
                        Arrays.fill(this.pixels, start, start + this.runs[i + 2], this.fill);
                    }
                }
            }
            this.dirty = false;
        }
    }
    

    void updateHitboxes()
    {
        if (this.hitboxesDirty) {
            this.bounds = this.spans(true);
            this.hitboxesDirty = false;
        }
    }
    

    int[] hitboxes()
    {
        return this.bounds;
    }
    

    void paintFill(Graphics graphics)
    {
        if (this.lastRow > this.firstRow) {
            graphics.drawRGB(this.pixels, this.firstRow * this.width_jfield, this.width_jfield, 0, this.firstRow, this.width_jfield, this.lastRow - this.firstRow, true);
        }
    }
    

    void paint(Graphics graphics, GDWorldImage image, int x, int y)
    {
        int[] spans = this.runs;
        for (int i = 0; i < cast(int) spans.length; i += 4) {
            image.region(graphics, x, y, spans[i], spans[i + 1], spans[i + 2], spans[i + 3]);
        }
    }
}

