// Generated Code Do Not Modify

using System;
using System.Linq;
using Arrays = java.util.Arrays;
using Graphics = javax.microedition.lcdui.Graphics;

namespace org.allbinary.game.layer;

// Inverse-square samples in scene space. Render and collision share the same threshold contour. 
public class GDMarchingField
{
    public static readonly GDMarchingField EMPTY = new GDMarchingField(0, 0, 1, 1);
    private double cellWidthField;
    private double cellHeightField;
    private double thresholdField = 1.0;
    private bool outside = false;
    private bool interpolated = false;
    private double territoryBorder = 19.0;
    private double[][] values;
    private readonly int widthField;
    private readonly int heightField;
    private int[] runs = new int[0];
    private int[] bounds = new int[0];
    private bool dirty = false;
    private bool hitboxesDirty = false;
    private int[] pixels = new int[0];
    private int fill = 0;
    private int firstRow = 0;
    private int lastRow = 0;
    public virtual void setFill(int red, int green, int blue, int alpha)
    {
        this.fill = (alpha << 24) | (red << 16) | (green << 8) | blue;
        this.pixels = new int[this.widthField * this.heightField];
        this.dirty = true;
    }

    public virtual int fillOpacity()
    {
        return this.fill >>> 24;
    }

    public virtual void setFillColor(int color)
    {
        int next = (this.fill & unchecked((int) 0xff000000)) | (color & 0xffffff);
        if (this.fill != next && this != GDMarchingField.EMPTY) {
            this.fill = next;
            this.dirty = true;
        }
    }

    public virtual void setFillOpacity(int opacity)
    {
        int next = (this.fill & 0xffffff) | (Math.Max(0, Math.Min(255, opacity)) << 24);
        if (this.fill != next && this != GDMarchingField.EMPTY) {
            this.fill = next;
            this.dirty = true;
        }
    }

    public virtual double threshold()
    {
        return this.thresholdField;
    }

    public virtual double cellWidth()
    {
        return this.cellWidthField;
    }

    public virtual double cellHeight()
    {
        return this.cellHeightField;
    }

    public virtual bool fillOutside()
    {
        return this.outside;
    }

    public virtual void setInterpolated(bool value)
    {
        this.interpolated = value;
    }

    public virtual void setThreshold(double threshold)
    {
        if (this != GDMarchingField.EMPTY && this.thresholdField != threshold) {
            this.thresholdField = threshold;
            this.dirty = true;
            this.hitboxesDirty = true;
        }
    }

    public virtual void setFillOutside(bool value)
    {
        if (this != GDMarchingField.EMPTY && this.outside != value) {
            this.outside = value;
            this.dirty = true;
        }
    }

    public virtual void setCellSize(double width, double height)
    {
        if (this == GDMarchingField.EMPTY || width < 1.0 || height < 1.0 || double.IsNaN(width) || double.IsNaN(height)) {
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

    public virtual double valueAt(double x, double y)
    {
        int column = ((int) Math.Floor(x / this.cellWidthField));
        int row = ((int) Math.Floor(y / this.cellHeightField));
        if (row < 0 || column < 0 || row >= this.values.Length || column >= this.values[0].Length) {
            return 0.0;
        }
        if (!this.interpolated) {
            return this.values[row][column];
        }
        if (row + 1 >= this.rows() || column + 1 >= this.columns()) {
            return 0.0;
        }
        double gridX = x / this.cellWidthField;
        double gridY = y / this.cellHeightField;
        double weighted = 0.0;
        double total = 0.0;
        for (int v = row; v <= row + 1; v++) {
            for (int u = column; u <= column + 1; u++) {
                double distance = global::java.lang.JavaMath.hypot(((double) u) - gridX, ((double) v) - gridY);
                if (distance == 0.0) {
                    return this.values[v][u];
                }
                weighted += this.values[v][u] / distance;
                total += 1.0 / distance;
            }
        }
        return weighted / total;
    }

    public virtual bool contains(double x, double y)
    {
        if (this.interpolated && this.outside) {
            return this.valueAt(x, y) < this.thresholdField;
        }
        return this.valueAt(x, y) > this.thresholdField;
    }

    public virtual void initializeTerritory(double border)
    {
        if (this == GDMarchingField.EMPTY) {
            return;
        }
        this.territoryBorder = border;
        this.clear();
        this.stroke(0, 0, this.widthField, 0, border, 1.5, false);
        this.stroke(this.widthField, 0, this.widthField, this.heightField, border, 1.5, false);
        this.stroke(this.widthField, this.heightField, 0, this.heightField, border, 1.5, false);
        this.stroke(0, this.heightField, 0, 0, border, 1.5, false);
        this.draw();
        this.updateHitboxes();
    }

    public virtual int completion()
    {
        double start = this.territoryBorder * 1.5;
        double strideX = (((double) this.widthField) - 2.0 * start) / 9.0;
        double strideY = (((double) this.heightField) - 2.0 * start) / 9.0;
        int count = 0;
        for (int y = 0; y < 10; y++) {
            for (int x = 0; x < 10; x++) {
                if (this.valueAt(start + ((double) x) * strideX, start + ((double) y) * strideY) > 1.0) {
                    count++;
                }
            }
        }
        return count;
    }

    private int[] floodQueue = new int[0];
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

    public virtual void flood(double originX, double originY, double limit, double thickness, double cappingRatio, bool erase)
    {
        if (this == GDMarchingField.EMPTY) {
            return;
        }
        int columns = this.columns();
        int rows = this.rows();
        if (this.floodQueue.Length < rows * columns) {
            this.floodQueue = new int[rows * columns];
        }
        double radius = thickness / this.cellWidthField;
        double fillValue = (erase ? 0 : Math.Max(limit, radius * radius * 1024.0 * 1024.0));
        int count = this.visit(((int) global::java.lang.JavaMath.round(originX / this.cellWidthField)), ((int) global::java.lang.JavaMath.round(originY / this.cellHeightField)), limit, fillValue, erase, 0);
        if (count == 0) {
            return;
        }
        for (int i_swtLocal0 = 0; i_swtLocal0 < count; i_swtLocal0++) {
            int x_swtLocal2 = JavaOps.rem(this.floodQueue[i_swtLocal0], columns);
            int y_swtLocal4 = JavaOps.div(this.floodQueue[i_swtLocal0], columns);
            count = this.visit(x_swtLocal2 - 1, y_swtLocal4, limit, fillValue, erase, count);
            count = this.visit(x_swtLocal2 + 1, y_swtLocal4, limit, fillValue, erase, count);
            count = this.visit(x_swtLocal2, y_swtLocal4 - 1, limit, fillValue, erase, count);
            count = this.visit(x_swtLocal2, y_swtLocal4 + 1, limit, fillValue, erase, count);
        }
        if (cappingRatio > 0.0 && thickness > 0.0) {
            for (int i_swtLocal1 = 0; i_swtLocal1 < count; i_swtLocal1++) {
                int x_swtLocal3 = JavaOps.rem(this.floodQueue[i_swtLocal1], columns);
                int y_swtLocal5 = JavaOps.div(this.floodQueue[i_swtLocal1], columns);
                if ((x_swtLocal3 > 0 && this.values[y_swtLocal5][x_swtLocal3 - 1] != fillValue) || (x_swtLocal3 + 1 < columns && this.values[y_swtLocal5][x_swtLocal3 + 1] != fillValue) || (y_swtLocal5 > 0 && this.values[y_swtLocal5 - 1][x_swtLocal3] != fillValue) || (y_swtLocal5 + 1 < rows && this.values[y_swtLocal5 + 1][x_swtLocal3] != fillValue)) {
                    this.stroke(((double) x_swtLocal3) * this.cellWidthField, ((double) y_swtLocal5) * this.cellHeightField, ((double) x_swtLocal3) * this.cellWidthField, ((double) y_swtLocal5) * this.cellHeightField, thickness, cappingRatio, erase);
                    this.values[y_swtLocal5][x_swtLocal3] = fillValue;
                }
            }
        }
        this.dirty = true;
        this.hitboxesDirty = true;
    }

    public virtual int width()
    {
        return this.widthField;
    }

    public virtual int height()
    {
        return this.heightField;
    }

    public virtual int columns()
    {
        return this.values[0].Length;
    }

    public virtual int rows()
    {
        return this.values.Length;
    }

    public virtual void setGridValue(int column, int row, double value)
    {
        if (this == GDMarchingField.EMPTY || column < 0 || row < 0 || column >= this.columns() || row >= this.rows()) {
            return;
        }
        if (this.values[row][column] != value) {
            this.values[row][column] = value;
            this.dirty = true;
            this.hitboxesDirty = true;
        }
    }

    public virtual void transform(double coefficient, double offset)
    {
        if (this == GDMarchingField.EMPTY) {
            return;
        }
        foreach (double[] row in this.values) {
            for (int x = 0; x < row.Length; x++) {
                row[x] = (coefficient == 0.0 ? offset : coefficient * row[x] + offset);
            }
        }
        this.dirty = true;
        this.hitboxesDirty = true;
    }

    public virtual void clamp(double minimum, double maximum)
    {
        if (this == GDMarchingField.EMPTY) {
            return;
        }
        foreach (double[] row in this.values) {
            for (int x = 0; x < row.Length; x++) {
                row[x] = Math.Max(minimum, Math.Min(maximum, row[x]));
            }
        }
        this.dirty = true;
        this.hitboxesDirty = true;
    }

    private static double combine(double old, double value, string operation)
    {
        switch (operation) {
            case "Addition":
                return old + value;
            case "Subtraction":
                return old - value;
            case "Multiplication":
                return old * value;
            case "Minimum":
                return Math.Min(old, value);
            default:
                return Math.Max(old, value);
        }
    }

    public virtual void hill(double centerX, double centerY, double height, double radius, double opacity, double cappingRatio, string operation)
    {
        if (this == GDMarchingField.EMPTY || radius <= 0.0) {
            return;
        }
        double peak = Math.Max(1, height);
        double scale = Math.Log(peak) * this.cellWidthField * this.cellWidthField / (radius * radius);
        double reach = radius * cappingRatio;
        int firstX = Math.Max(0, ((int) Math.Floor((centerX - reach) / this.cellWidthField)));
        int lastX = Math.Min(this.columns() - 1, ((int) Math.Ceiling((centerX + reach) / this.cellWidthField)));
        int firstY = Math.Max(0, ((int) Math.Floor((centerY - reach) / this.cellHeightField)));
        int lastY = Math.Min(this.rows() - 1, ((int) Math.Ceiling((centerY + reach) / this.cellHeightField)));
        for (int y = firstY; y <= lastY; y++) {
            double dy = ((double) y) - centerY / this.cellHeightField;
            for (int x = firstX; x <= lastX; x++) {
                double dx = ((double) x) - centerX / this.cellWidthField;
                double distanceSquared = Math.Max(1.0 / ((double) (unchecked(1024 * 1024))), dx * dx + dy * dy);
                double strength = opacity * peak * Math.Exp(-distanceSquared * scale);
                this.setGridValue(x, y, GDMarchingField.combine(this.values[y][x], strength, operation));
            }
        }
    }

    public virtual double normal(double pointX, double pointY, int component)
    {
        if (pointX < 0.0 || pointY < 0.0 || pointX > ((double) this.widthField) || pointY > ((double) this.heightField)) {
            return 0.0;
        }
        if (this.rows() < 3 || this.columns() < 3) {
            return ((double) ((component == 2 ? 1 : 0)));
        }
        double gridX = Math.Max(1, Math.Min(this.columns() - 2, pointX / this.cellWidthField));
        double gridY = Math.Max(1, Math.Min(this.rows() - 2, pointY / this.cellHeightField));
        int column = ((int) gridX);
        int row = ((int) gridY);
        double nx = 0.0;
        double ny = 0.0;
        double nz = 0.0;
        for (int y = row; y <= Math.Ceiling(gridY); y++) {
            for (int x = column; x <= Math.Ceiling(gridX); x++) {
                double z = this.values[y][x];
                double left = this.values[y][x - 1] - z;
                double right = this.values[y][x + 1] - z;
                double top = this.values[y - 1][x] - z;
                double bottom = this.values[y + 1][x] - z;
                double l = JavaOps.div(1, global::java.lang.JavaMath.hypot(1, left));
                double r = JavaOps.div(1, global::java.lang.JavaMath.hypot(1, right));
                double t = JavaOps.div(1, global::java.lang.JavaMath.hypot(1, top));
                double b = JavaOps.div(1, global::java.lang.JavaMath.hypot(1, bottom));
                double distance = global::java.lang.JavaMath.hypot(gridX - ((double) x), gridY - ((double) y));
                double weight = (distance == 0.0 ? 1 : 1.0 / distance);
                nx += (left * l - right * r) * (t + b) * weight;
                ny += (top * t - bottom * b) * (l + r) * weight;
                nz += (l + r) * (t + b) * weight;
            }
        }
        double length = Math.Sqrt(nx * nx + ny * ny + nz * nz);
        if (length == 0.0) {
            return ((double) ((component == 2 ? 1 : 0)));
        }
        return ((component == 0 ? nx : (component == 1 ? ny : nz))) / length;
    }

    public virtual void merge(GDMarchingField source, string operation)
    {
        if (this == GDMarchingField.EMPTY || source == GDMarchingField.EMPTY) {
            return;
        }
        int rows = Math.Min(this.values.Length, source.values.Length);
        int columns = Math.Min(this.values[0].Length, source.values[0].Length);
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

    public virtual void clear()
    {
        int columns = 1 + ((int) Math.Ceiling(((double) this.widthField) / this.cellWidthField));
        int rows = 1 + ((int) Math.Ceiling(((double) this.heightField) / this.cellHeightField));
        if (this.values.Length != rows || this.values[0].Length != columns) {
            this.values = JavaOps.array2<double>(rows, columns);
        } else {
            foreach (double[] row in this.values) {
                Arrays.fill(row, 0.0);
            }
        }
        this.dirty = true;
        this.hitboxesDirty = true;
    }

    public GDMarchingField(int width, int height, int cellWidth, int cellHeight)
    {
        this.widthField = width;
        this.heightField = height;
        this.cellWidthField = Math.Max(1, cellWidth);
        this.cellHeightField = Math.Max(1, cellHeight);
        this.values = JavaOps.array2<double>(1 + ((int) Math.Ceiling(((double) height) / this.cellHeightField)), 1 + ((int) Math.Ceiling(((double) width) / this.cellWidthField)));
    }

    public virtual void stroke(double startX, double startY, double endX, double endY, double radius, double cap, bool erase)
    {
        this.stroke(startX, startY, endX, endY, radius, cap, erase, false);
    }

    public virtual void stroke(double startX, double startY, double endX, double endY, double radius, double cap, bool erase, bool additive)
    {
        if (radius <= 0.0 || this == GDMarchingField.EMPTY) {
            return;
        }
        double dx = endX - startX;
        double dy = endY - startY;
        double length2 = dx * dx + dy * dy;
        double r2 = radius * radius;
        double reach = (cap <= 0.0 ? double.PositiveInfinity : cap * radius);
        int firstX = Math.Max(0, ((int) Math.Ceiling((Math.Min(startX, endX) - reach) / this.cellWidthField)));
        int lastX = Math.Min(this.values[0].Length - 1, ((int) Math.Floor((Math.Max(startX, endX) + reach) / this.cellWidthField)));
        int firstY = Math.Max(0, ((int) Math.Ceiling((Math.Min(startY, endY) - reach) / this.cellHeightField)));
        int lastY = Math.Min(this.values.Length - 1, ((int) Math.Floor((Math.Max(startY, endY) + reach) / this.cellHeightField)));
        for (int row = firstY; row <= lastY; row++) {
            double y = ((double) row) * this.cellHeightField - startY;
            for (int col = firstX; col <= lastX; col++) {
                double x = ((double) col) * this.cellWidthField - startX;
                double t = (length2 == 0.0 ? 0 : Math.Max(0, Math.Min(1, (x * dx + y * dy) / length2)));
                double a = x - t * dx;
                double b = y - t * dy;
                double d2 = a * a + b * b;
                if (cap > 0.0 && d2 > cap * cap * r2) {
                    continue;
                }
                double old = this.values[row][col];
                double strength = r2 / Math.Max(d2, 0.000001);
                double value = (erase ? Math.Min(old, d2 / r2) : (additive ? old + strength : Math.Max(old, strength)));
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
        int across = (vertical ? this.heightField : this.widthField);
        int along = (vertical ? this.widthField : this.heightField);
        double step = (vertical ? this.cellHeightField : this.cellWidthField);
        double stride = (vertical ? this.cellWidthField : this.cellHeightField);
        int axis = (vertical ? 1 : 0);
        int cells = ((vertical ? this.values.Length : this.values[0].Length)) - 1;
        int strips = ((vertical ? this.values[0].Length : this.values.Length)) - 1;
        bool inverse = !vertical && this.outside;
        int[] result = new int[128];
        int size = 0;
        for (int offset = 0; offset < along; offset += 2) {
            int index = ((int) (((double) offset) / stride));
            if (index >= strips) {
                break;
            }
            double fraction = Math.Min(1, (((double) offset) % stride + 0.5) / stride);
            int start = -1;
            double previous = 0.0;
            bool wasInside = false;
            for (int i = 0; i <= cells; i++) {
                double lo = (vertical ? this.values[i][index] : this.values[index][i]);
                double hi = (vertical ? this.values[i][index + 1] : this.values[index + 1][i]);
                double value = lo + (hi - lo) * fraction;
                bool inside = inverse != (value >= this.thresholdField);
                if (inside != wasInside || (inside && i == cells)) {
                    int edge = 0;
                    if (inside && wasInside) {
                        edge = across;
                    } else if (i == 0) {
                        edge = 0;
                    } else {
                        edge = Math.Min(across, ((int) global::java.lang.JavaMath.round((((double) (i - 1)) + (this.thresholdField - previous) / (value - previous)) * step)));
                    }
                    if (inside && !wasInside) {
                        start = edge;
                    }
                    wasInside = inside;
                    if (!inside || i == cells) {
                        if (size + 4 > result.Length) {
                            result = Arrays.copyOf(result, result.Length * 2);
                        }
                        int end = (inside ? across : edge);
                        int thickness = Math.Min(2, along - offset);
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

    public virtual void draw()
    {
        if (this.dirty) {
            this.runs = this.spans(false);
            if (this.pixels.Length > 0) {
                Arrays.fill(this.pixels, 0);
                this.firstRow = this.heightField;
                this.lastRow = 0;
                for (int i = 0; i < this.runs.Length; i += 4) {
                    int top = this.runs[i + 1];
                    int bottom = top + this.runs[i + 3];
                    this.firstRow = Math.Min(this.firstRow, top);
                    this.lastRow = Math.Max(this.lastRow, bottom);
                    for (int y = top; y < bottom; y++) {
                        int start = this.widthField * y + this.runs[i];
                        Arrays.fill(this.pixels, start, start + this.runs[i + 2], this.fill);
                    }
                }
            }
            this.dirty = false;
        }
    }

    public virtual void updateHitboxes()
    {
        if (this.hitboxesDirty) {
            this.bounds = this.spans(true);
            this.hitboxesDirty = false;
        }
    }

    public virtual int[] hitboxes()
    {
        return this.bounds;
    }

    public virtual void paintFill(Graphics graphics)
    {
        if (this.lastRow > this.firstRow) {
            graphics.drawRGB(this.pixels, this.firstRow * this.widthField, this.widthField, 0, this.firstRow, this.widthField, this.lastRow - this.firstRow, true);
        }
    }

    public virtual void paint(Graphics graphics, GDWorldImage image, int x, int y)
    {
        int[] spans = this.runs;
        for (int i = 0; i < spans.Length; i += 4) {
            image.region(graphics, x, y, spans[i], spans[i + 1], spans[i + 2], spans[i + 3]);
        }
    }

}

