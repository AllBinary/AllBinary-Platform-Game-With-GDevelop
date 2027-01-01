/* Generated Code Do Not Modify */
package org.allbinary.game.layer;

import java.util.Arrays;
import javax.microedition.lcdui.Graphics;

/** Inverse-square samples in scene space. Render and collision share the same threshold contour. */
@groovy.transform.CompileStatic
public final class GDMarchingField {
    public static final GDMarchingField EMPTY = new GDMarchingField(0, 0, 1, 1);

    private double cellWidth;

    private double cellHeight;

    private double threshold = 1;

    private boolean outside;

    private boolean interpolated;

    private double territoryBorder = 19;

    private double[][] values;

    private final int width;

    private final int height;

    private int[] runs = new int[0];

    private int[] bounds = new int[0];

    private boolean dirty;

    private boolean hitboxesDirty;

    private int[] pixels = new int[0];

    private int fill;

    private int firstRow;

    private int lastRow;

    public void setFill(final int red, final int green, final int blue, final int alpha) {
        this.@fill = (alpha << 24) | (red << 16) | (green << 8) | blue;
        this.@pixels = new int[this.width * this.height];
        this.@dirty = true;
    }

    public int fillOpacity() {
        return this.fill >>> 24;
    }

    public void setFillColor(final int color) {
        final int next = (this.fill & ((int) 0xff000000L)) | (color & 0xffffff);
        if (this.fill != next && this !== GDMarchingField.EMPTY) {
            this.@fill = next;
            this.@dirty = true;
        }
    }

    public void setFillOpacity(final int opacity) {
        final int next = (this.fill & 0xffffff) | (Math.max(0, Math.min(255, opacity)) << 24);
        if (this.fill != next && this !== GDMarchingField.EMPTY) {
            this.@fill = next;
            this.@dirty = true;
        }
    }

    public double threshold() {
        return this.threshold;
    }

    public double cellWidth() {
        return this.cellWidth;
    }

    public double cellHeight() {
        return this.cellHeight;
    }

    public boolean fillOutside() {
        return this.outside;
    }

    public void setInterpolated(final boolean value) {
        this.@interpolated = value;
    }

    public void setThreshold(final double threshold) {
        if (this !== GDMarchingField.EMPTY && this.threshold != threshold) {
            this.@threshold = threshold;
            this.@dirty = true;
            this.@hitboxesDirty = true;
        }
    }

    public void setFillOutside(final boolean value) {
        if (this !== GDMarchingField.EMPTY && this.outside != value) {
            this.@outside = value;
            this.@dirty = true;
        }
    }

    public void setCellSize(final double width, final double height) {
        if (this === GDMarchingField.EMPTY || width < 1 || height < 1 || Double.isNaN(width) || Double.isNaN(height)) {
            return;
        }
        if (width != this.cellWidth || height != this.cellHeight) {
            this.@cellWidth = width;
            this.@cellHeight = height;
            if (this.interpolated) {
                this.clear();
            }
            this.@dirty = true;
            this.@hitboxesDirty = true;
        }
    }

    // Early versions used the cell's first vertex. Height-map versions interpolate four samples.
    public double valueAt(final double x, final double y) {
        final int column = ((int) Math.floor(x / this.cellWidth));
        final int row = ((int) Math.floor(y / this.cellHeight));
        if (row < 0 || column < 0 || row >= this.values.length || column >= this.values[0].length) {
            return 0;
        }
        if (!this.interpolated) {
            return this.values[row][column];
        }
        if (row + 1 >= this.rows() || column + 1 >= this.columns()) {
            return 0;
        }
        final double gridX = x / this.cellWidth;
        final double gridY = y / this.cellHeight;
        double weighted = 0;
        double total = 0;
        for (int v = row; v <= row + 1; v++) {
            for (int u = column; u <= column + 1; u++) {
                final double distance = Math.hypot(u - gridX, v - gridY);
                if (distance == 0) {
                    return this.values[v][u];
                }
                weighted += this.values[v][u] / distance;
                total += 1 / distance;
            }
        }
        return weighted / total;
    }

    public boolean contains(final double x, final double y) {
        if (this.interpolated && this.outside) {
            return this.valueAt(x, y) < this.threshold;
        }
        return this.valueAt(x, y) > this.threshold;
    }

    public void initializeTerritory(final double border) {
        if (this === GDMarchingField.EMPTY) {
            return;
        }
        this.@territoryBorder = border;
        this.clear();
        this.stroke(0, 0, this.width, 0, border, 1.5d, false);
        this.stroke(this.width, 0, this.width, this.height, border, 1.5d, false);
        this.stroke(this.width, this.height, 0, this.height, border, 1.5d, false);
        this.stroke(0, this.height, 0, 0, border, 1.5d, false);
        this.draw();
        this.updateHitboxes();
    }

    public int completion() {
        final double start = this.territoryBorder * 1.5d;
        final double strideX = (this.width - 2 * start) / 9;
        final double strideY = (this.height - 2 * start) / 9;
        int count = 0;
        for (int y = 0; y < 10; y++) {
            for (int x = 0; x < 10; x++) {
                if (this.valueAt(start + x * strideX, start + y * strideY) > 1) {
                    count++;
                }
            }
        }
        return count;
    }

    private int[] floodQueue = new int[0];

    private int visit(final int x, final int y, final double threshold, final double fillValue, final boolean erase, final int count) {
        if (x < 0 || x >= this.columns() || y < 0 || y >= this.rows()) {
            return count;
        }
        final double old = this.values[y][x];
        if (old == fillValue || (erase ? old <= threshold : old >= threshold)) {
            return count;
        }
        this.values[y][x] = fillValue;
        this.floodQueue[count] = y * this.columns() + x;
        return count + 1;
    }

    // Four-neighbour fill, marking on enqueue so each sample occupies at most one queue slot.
    public void flood(final double originX, final double originY, final double limit, final double thickness, final double cappingRatio, final boolean erase) {
        if (this === GDMarchingField.EMPTY) {
            return;
        }
        final int columns = this.columns();
        final int rows = this.rows();
        if (this.floodQueue.length < rows * columns) {
            this.@floodQueue = new int[rows * columns];
        }
        final double radius = thickness / this.cellWidth;
        final double fillValue = erase ? 0 : Math.max(limit, radius * radius * 1024 * 1024);
        int count = this.visit(((int) Math.round(originX / this.cellWidth)), ((int) Math.round(originY / this.cellHeight)), limit, fillValue, erase, 0);
        if (count == 0) {
            return;
        }
        for (int i = 0; i < count; i++) {
            final int x = this.floodQueue[i] % columns;
            final int y = Math.divideExact(this.floodQueue[i], columns);
            count = this.visit(x - 1, y, limit, fillValue, erase, count);
            count = this.visit(x + 1, y, limit, fillValue, erase, count);
            count = this.visit(x, y - 1, limit, fillValue, erase, count);
            count = this.visit(x, y + 1, limit, fillValue, erase, count);
        }
        if (cappingRatio > 0 && thickness > 0) {
            for (int i = 0; i < count; i++) {
                final int x = this.floodQueue[i] % columns;
                final int y = Math.divideExact(this.floodQueue[i], columns);
                if ((x > 0 && this.values[y][x - 1] != fillValue) || (x + 1 < columns && this.values[y][x + 1] != fillValue) || (y > 0 && this.values[y - 1][x] != fillValue) || (y + 1 < rows && this.values[y + 1][x] != fillValue)) {
                    this.stroke(x * this.cellWidth, y * this.cellHeight, x * this.cellWidth, y * this.cellHeight, thickness, cappingRatio, erase);
                    this.values[y][x] = fillValue;
                }
            }
        }
        this.@dirty = true;
        this.@hitboxesDirty = true;
    }

    public int width() {
        return this.width;
    }

    public int height() {
        return this.height;
    }

    public int columns() {
        return this.values[0].length;
    }

    public int rows() {
        return this.values.length;
    }

    public void setGridValue(final int column, final int row, final double value) {
        if (this === GDMarchingField.EMPTY || column < 0 || row < 0 || column >= this.columns() || row >= this.rows()) {
            return;
        }
        if (this.values[row][column] != value) {
            this.values[row][column] = value;
            this.@dirty = true;
            this.@hitboxesDirty = true;
        }
    }

    public void transform(final double coefficient, final double offset) {
        if (this === GDMarchingField.EMPTY) {
            return;
        }
        for (final double[] row : this.values) {
            for (int x = 0; x < row.length; x++) {
                row[x] = coefficient == 0 ? offset : coefficient * row[x] + offset;
            }
        }
        this.@dirty = true;
        this.@hitboxesDirty = true;
    }

    public void clamp(final double minimum, final double maximum) {
        if (this === GDMarchingField.EMPTY) {
            return;
        }
        for (final double[] row : this.values) {
            for (int x = 0; x < row.length; x++) {
                row[x] = Math.max(minimum, Math.min(maximum, row[x]));
            }
        }
        this.@dirty = true;
        this.@hitboxesDirty = true;
    }

    private static double combine(final double old, final double value, final String operation) {
        switch (operation) {
            case 'Addition':
                return old + value;
            case 'Subtraction':
                return old - value;
            case 'Multiplication':
                return old * value;
            case 'Minimum':
                return Math.min(old, value);
            default:
                return Math.max(old, value);
        }
    }

    // A hill has strength height * opacity at its peak and opacity one radius away.
    public void hill(final double centerX, final double centerY, final double height, final double radius, final double opacity, final double cappingRatio, final String operation) {
        if (this === GDMarchingField.EMPTY || radius <= 0) {
            return;
        }
        final double peak = Math.max(1, height);
        final double scale = Math.log(peak) * this.cellWidth * this.cellWidth / (radius * radius);
        final double reach = radius * cappingRatio;
        final int firstX = Math.max(0, ((int) Math.floor((centerX - reach) / this.cellWidth)));
        final int lastX = Math.min(this.columns() - 1, ((int) Math.ceil((centerX + reach) / this.cellWidth)));
        final int firstY = Math.max(0, ((int) Math.floor((centerY - reach) / this.cellHeight)));
        final int lastY = Math.min(this.rows() - 1, ((int) Math.ceil((centerY + reach) / this.cellHeight)));
        for (int y = firstY; y <= lastY; y++) {
            final double dy = y - centerY / this.cellHeight;
            for (int x = firstX; x <= lastX; x++) {
                final double dx = x - centerX / this.cellWidth;
                final double distanceSquared = Math.max(1.0d / (1024 * 1024), dx * dx + dy * dy);
                final double strength = opacity * peak * Math.exp(-distanceSquared * scale);
                this.setGridValue(x, y, GDMarchingField.combine(this.values[y][x], strength, operation));
            }
        }
    }

    // of the differences between opposite unit edges.
    public double normal(final double pointX, final double pointY, final int component) {
        if (pointX < 0 || pointY < 0 || pointX > this.width || pointY > this.height) {
            return 0;
        }
        if (this.rows() < 3 || this.columns() < 3) {
            return component == 2 ? 1 : 0;
        }
        final double gridX = Math.max(1, Math.min(this.columns() - 2, pointX / this.cellWidth));
        final double gridY = Math.max(1, Math.min(this.rows() - 2, pointY / this.cellHeight));
        final int column = ((int) gridX);
        final int row = ((int) gridY);
        double nx = 0;
        double ny = 0;
        double nz = 0;
        for (int y = row; y <= Math.ceil(gridY); y++) {
            for (int x = column; x <= Math.ceil(gridX); x++) {
                final double z = this.values[y][x];
                final double left = this.values[y][x - 1] - z;
                final double right = this.values[y][x + 1] - z;
                final double top = this.values[y - 1][x] - z;
                final double bottom = this.values[y + 1][x] - z;
                final double l = 1 / Math.hypot(1, left);
                final double r = 1 / Math.hypot(1, right);
                final double t = 1 / Math.hypot(1, top);
                final double b = 1 / Math.hypot(1, bottom);
                final double distance = Math.hypot(gridX - x, gridY - y);
                final double weight = distance == 0 ? 1 : 1 / distance;
                nx += (left * l - right * r) * (t + b) * weight;
                ny += (top * t - bottom * b) * (l + r) * weight;
                nz += (l + r) * (t + b) * weight;
            }
        }
        final double length = Math.sqrt(nx * nx + ny * ny + nz * nz);
        if (length == 0) {
            return component == 2 ? 1 : 0;
        }
        return (component == 0 ? nx : component == 1 ? ny : nz) / length;
    }

    public void merge(final GDMarchingField source, final String operation) {
        if (this === GDMarchingField.EMPTY || source === GDMarchingField.EMPTY) {
            return;
        }
        final int rows = Math.min(this.values.length, source.@values.length);
        final int columns = Math.min(this.values[0].length, source.@values[0].length);
        for (int row = 0; row < rows; row++) {
            final double[] output = this.values[row];
            final double[] input = source.@values[row];
            for (int column = 0; column < columns; column++) {
                final double old = output[column];
                final double value = input[column];
                output[column] = GDMarchingField.combine(old, value, operation);
                if (output[column] != old) {
                    this.@dirty = true;
                    this.@hitboxesDirty = true;
                }
            }
        }
    }

    public void clear() {
        final int columns = 1 + ((int) Math.ceil(this.width / this.cellWidth));
        final int rows = 1 + ((int) Math.ceil(this.height / this.cellHeight));
        if (this.values.length != rows || this.values[0].length != columns) {
            this.@values = new double[rows][columns];
        } else {
            for (final double[] row : this.values) {
                Arrays.fill(row, 0.0d);
            }
        }
        this.@dirty = true;
        this.@hitboxesDirty = true;
    }

    public GDMarchingField(final int width, final int height, final int cellWidth, final int cellHeight) {
        this.@width = width;
        this.@height = height;
        this.@cellWidth = Math.max(1, cellWidth);
        this.@cellHeight = Math.max(1, cellHeight);
        this.@values = new double[1 + ((int) Math.ceil(height / this.cellHeight))][1 + ((int) Math.ceil(width / this.cellWidth))];
    }

    public void stroke(final double startX, final double startY, final double endX, final double endY, final double radius, final double cap, final boolean erase) {
        this.stroke(startX, startY, endX, endY, radius, cap, erase, false);
    }

    public void stroke(final double startX, final double startY, final double endX, final double endY, final double radius, final double cap, final boolean erase, final boolean additive) {
        if (radius <= 0 || this === GDMarchingField.EMPTY) {
            return;
        }
        final double dx = endX - startX;
        final double dy = endY - startY;
        final double length2 = dx * dx + dy * dy;
        final double r2 = radius * radius;
        final double reach = cap <= 0 ? Double.POSITIVE_INFINITY : cap * radius;
        final int firstX = Math.max(0, ((int) Math.ceil((Math.min(startX, endX) - reach) / this.cellWidth)));
        final int lastX = Math.min(this.values[0].length - 1, ((int) Math.floor((Math.max(startX, endX) + reach) / this.cellWidth)));
        final int firstY = Math.max(0, ((int) Math.ceil((Math.min(startY, endY) - reach) / this.cellHeight)));
        final int lastY = Math.min(this.values.length - 1, ((int) Math.floor((Math.max(startY, endY) + reach) / this.cellHeight)));
        for (int row = firstY; row <= lastY; row++) {
            final double y = row * this.cellHeight - startY;
            for (int col = firstX; col <= lastX; col++) {
                final double x = col * this.cellWidth - startX;
                final double t = length2 == 0 ? 0 : Math.max(0, Math.min(1, (x * dx + y * dy) / length2));
                final double a = x - t * dx;
                final double b = y - t * dy;
                final double d2 = a * a + b * b;
                if (cap > 0 && d2 > cap * cap * r2) {
                    continue;
                }
                final double old = this.values[row][col];
                final double strength = r2 / Math.max(d2, 0.000001d);
                final double value = erase ? Math.min(old, d2 / r2) : additive ? old + strength : Math.max(old, strength);
                if (old != value) {
                    this.values[row][col] = value;
                    this.@dirty = true;
                    this.@hitboxesDirty = true;
                }
            }
        }
    }

    private int[] spans(final boolean vertical) {
        final int across = vertical ? this.height : this.width;
        final int along = vertical ? this.width : this.height;
        final double step = vertical ? this.cellHeight : this.cellWidth;
        final double stride = vertical ? this.cellWidth : this.cellHeight;
        final int axis = vertical ? 1 : 0;
        final int cells = (vertical ? this.values.length : this.values[0].length) - 1;
        final int strips = (vertical ? this.values[0].length : this.values.length) - 1;
        final boolean inverse = !vertical && this.outside;
        int[] result = new int[128];
        int size = 0;
        for (int offset = 0; offset < along; offset += 2) {
            final int index = ((int) (offset / stride));
            if (index >= strips) {
                break;
            }
            final double fraction = Math.min(1, (offset % stride + 0.5d) / stride);
            int start = -1;
            double previous = 0;
            boolean wasInside = false;
            for (int i = 0; i <= cells; i++) {
                final double lo = vertical ? this.values[i][index] : this.values[index][i];
                final double hi = vertical ? this.values[i][index + 1] : this.values[index + 1][i];
                final double value = lo + (hi - lo) * fraction;
                final boolean inside = inverse != (value >= this.threshold);
                if (inside != wasInside || (inside && i == cells)) {
                    final int edge;
                    if (inside && wasInside) {
                        edge = across;
                    } else if (i == 0) {
                        edge = 0;
                    } else {
                        edge = Math.min(across, ((int) Math.round((i - 1 + (this.threshold - previous) / (value - previous)) * step)));
                    }
                    if (inside && !wasInside) {
                        start = edge;
                    }
                    wasInside = inside;
                    if (!inside || i == cells) {
                        if (size + 4 > result.length) {
                            result = Arrays.copyOf(result, result.length * 2);
                        }
                        final int end = inside ? across : edge;
                        final int thickness = Math.min(2, along - offset);
                        if (end == start) {
                            previous = value;
                            continue;
                        }
                        // Merge adjacent equal strips into one rectangle on flat surfaces.
                        if (size >= 4 && result[size - 4 + axis] == start && result[size - 2 + axis] == end - start && result[size - 3 - axis] + result[size - 1 - axis] == offset) {
                            result[size - 1 - axis] += thickness;
                            previous = value;
                            continue;
                        }
                        result[size++] = vertical ? offset : start;
                        result[size++] = vertical ? start : offset;
                        result[size++] = vertical ? thickness : end - start;
                        result[size++] = vertical ? end - start : thickness;
                    }
                }
                previous = value;
            }
        }
        return Arrays.copyOf(result, size);
    }

    public void draw() {
        if (this.dirty) {
            this.@runs = this.spans(false);
            if (this.pixels.length > 0) {
                Arrays.fill(this.pixels, 0);
                this.@firstRow = this.height;
                this.@lastRow = 0;
                for (int i = 0; i < this.runs.length; i += 4) {
                    final int top = this.runs[i + 1];
                    final int bottom = top + this.runs[i + 3];
                    this.@firstRow = Math.min(this.firstRow, top);
                    this.@lastRow = Math.max(this.lastRow, bottom);
                    for (int y = top; y < bottom; y++) {
                        final int start = this.width * y + this.runs[i];
                        Arrays.fill(this.pixels, start, start + this.runs[i + 2], this.fill);
                    }
                }
            }
            this.@dirty = false;
        }
    }

    public void updateHitboxes() {
        if (this.hitboxesDirty) {
            this.@bounds = this.spans(true);
            this.@hitboxesDirty = false;
        }
    }

    public int[] hitboxes() {
        return this.bounds;
    }

    public void paintFill(final Graphics graphics) {
        if (this.lastRow > this.firstRow) {
            graphics.drawRGB(this.pixels, this.firstRow * this.width, this.width, 0, this.firstRow, this.width, this.lastRow - this.firstRow, true);
        }
    }

    public void paint(final Graphics graphics, final GDWorldImage image, final int x, final int y) {
        final int[] spans = this.runs;
        for (int i = 0; i < spans.length; i += 4) {
            image.region(graphics, x, y, spans[i], spans[i + 1], spans[i + 2], spans[i + 3]);
        }
    }

}


