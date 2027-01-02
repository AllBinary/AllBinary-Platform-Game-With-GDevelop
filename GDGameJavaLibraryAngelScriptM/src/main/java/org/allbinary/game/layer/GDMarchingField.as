// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Inverse-square samples in scene space. Render and collision share the same threshold contour. 
class GDMarchingField : JObjectBase
{
    double cellWidth_GDMarchingField;
    double cellHeight_GDMarchingField;
    double threshold_GDMarchingField;
    bool outside_GDMarchingField;
    bool interpolated_GDMarchingField;
    double territoryBorder_GDMarchingField;
    double[]@[]@ values_GDMarchingField;
    int width_GDMarchingField;
    int height_GDMarchingField;
    int[]@ runs_GDMarchingField;
    int[]@ bounds_GDMarchingField;
    bool dirty_GDMarchingField;
    bool hitboxesDirty_GDMarchingField;
    int[]@ pixels_GDMarchingField;
    int fill_GDMarchingField;
    int firstRow_GDMarchingField;
    int lastRow_GDMarchingField;
    int[]@ floodQueue_GDMarchingField;

    // Java field initializers run after the super constructor
    void jfields_GDMarchingField()
    {
    
    
    this.threshold_GDMarchingField = 1.0;
    
    
    this.territoryBorder_GDMarchingField = 19.0;
    
    
    
    @this.runs_GDMarchingField = array<int>(0);
    @this.bounds_GDMarchingField = array<int>(0);
    
    
    @this.pixels_GDMarchingField = array<int>(0);
    
    
    
    @this.floodQueue_GDMarchingField = array<int>(0);
    }
    

    void setFill(int red, int green, int blue, int alpha)
    {
        this.fill_GDMarchingField = (alpha << 24) | (red << 16) | (green << 8) | blue;
        @this.pixels_GDMarchingField = array<int>(this.width_GDMarchingField * this.height_GDMarchingField);
        this.dirty_GDMarchingField = true;
    }
    

    int fillOpacity()
    {
        return this.fill_GDMarchingField >> 24;
    }
    

    void setFillColor(int color)
    {
        int next = (this.fill_GDMarchingField & int(0xff000000)) | (color & int(0xffffff));
        if (this.fill_GDMarchingField != next && this !is GDMarchingField::EMPTY) {
            this.fill_GDMarchingField = next;
            this.dirty_GDMarchingField = true;
        }
    }
    

    void setFillOpacity(int opacity)
    {
        int next = (this.fill_GDMarchingField & int(0xffffff)) | (Math::max(0, Math::min(255, opacity)) << 24);
        if (this.fill_GDMarchingField != next && this !is GDMarchingField::EMPTY) {
            this.fill_GDMarchingField = next;
            this.dirty_GDMarchingField = true;
        }
    }
    

    double threshold()
    {
        return this.threshold_GDMarchingField;
    }
    

    double cellWidth()
    {
        return this.cellWidth_GDMarchingField;
    }
    

    double cellHeight()
    {
        return this.cellHeight_GDMarchingField;
    }
    

    bool fillOutside()
    {
        return this.outside_GDMarchingField;
    }
    

    void setInterpolated(bool value)
    {
        this.interpolated_GDMarchingField = value;
    }
    

    void setThreshold(double threshold)
    {
        if (this !is GDMarchingField::EMPTY && this.threshold_GDMarchingField != threshold) {
            this.threshold_GDMarchingField = threshold;
            this.dirty_GDMarchingField = true;
            this.hitboxesDirty_GDMarchingField = true;
        }
    }
    

    void setFillOutside(bool value)
    {
        if (this !is GDMarchingField::EMPTY && this.outside_GDMarchingField != value) {
            this.outside_GDMarchingField = value;
            this.dirty_GDMarchingField = true;
        }
    }
    

    void setCellSize(double width, double height)
    {
        if (this is GDMarchingField::EMPTY || width < 1.0 || height < 1.0 || Double::isNaN(width) || Double::isNaN(height)) {
            return;
        }
        if (width != this.cellWidth_GDMarchingField || height != this.cellHeight_GDMarchingField) {
            this.cellWidth_GDMarchingField = width;
            this.cellHeight_GDMarchingField = height;
            if (this.interpolated_GDMarchingField) {
                this.clear();
            }
            this.dirty_GDMarchingField = true;
            this.hitboxesDirty_GDMarchingField = true;
        }
    }
    

    double valueAt(double x, double y)
    {
        int column = int(jdoubleToInt(Math::floor((this.cellWidth_GDMarchingField == 0 ? jdiv(this.cellWidth_GDMarchingField, x) : x / this.cellWidth_GDMarchingField))));
        int row = int(jdoubleToInt(Math::floor((this.cellHeight_GDMarchingField == 0 ? jdiv(this.cellHeight_GDMarchingField, y) : y / this.cellHeight_GDMarchingField))));
        if (row < 0 || column < 0 || row >= int(this.values_GDMarchingField.length()) || column >= int(this.values_GDMarchingField[0].length())) {
            return 0.0;
        }
        if (!this.interpolated_GDMarchingField) {
            return this.values_GDMarchingField[row][column];
        }
        if (row + 1 >= this.rows() || column + 1 >= this.columns()) {
            return 0.0;
        }
        double gridX = (this.cellWidth_GDMarchingField == 0 ? jdiv(this.cellWidth_GDMarchingField, x) : x / this.cellWidth_GDMarchingField);
        double gridY = (this.cellHeight_GDMarchingField == 0 ? jdiv(this.cellHeight_GDMarchingField, y) : y / this.cellHeight_GDMarchingField);
        double weighted = 0.0;
        double total = 0.0;
        for (int v = row; v <= row + 1; v++) {
            for (int u = column; u <= column + 1; u++) {
                double distance = Math::hypot(double(u) - gridX, double(v) - gridY);
                if (distance == 0.0) {
                    return this.values_GDMarchingField[v][u];
                }
                weighted += (distance == 0 ? jdiv(distance, this.values_GDMarchingField[v][u]) : this.values_GDMarchingField[v][u] / distance);
                total += (distance == 0 ? jdiv(distance, 1.0) : 1.0 / distance);
            }
        }
        return (total == 0 ? jdiv(total, weighted) : weighted / total);
    }
    

    bool contains(double x, double y)
    {
        if (this.interpolated_GDMarchingField && this.outside_GDMarchingField) {
            return this.valueAt(x, y) < this.threshold_GDMarchingField;
        }
        return this.threshold_GDMarchingField < this.valueAt(x, y);
    }
    

    void initializeTerritory(double border)
    {
        if (this is GDMarchingField::EMPTY) {
            return;
        }
        this.territoryBorder_GDMarchingField = border;
        this.clear();
        this.stroke(0, 0, this.width_GDMarchingField, 0, border, 1.5, false);
        this.stroke(this.width_GDMarchingField, 0, this.width_GDMarchingField, this.height_GDMarchingField, border, 1.5, false);
        this.stroke(this.width_GDMarchingField, this.height_GDMarchingField, 0, this.height_GDMarchingField, border, 1.5, false);
        this.stroke(0, this.height_GDMarchingField, 0, 0, border, 1.5, false);
        this.draw();
        this.updateHitboxes();
    }
    

    int completion()
    {
        double start = this.territoryBorder_GDMarchingField * 1.5;
        double strideX = (double(this.width_GDMarchingField) - 2.0 * start) / 9.0;
        double strideY = (double(this.height_GDMarchingField) - 2.0 * start) / 9.0;
        int count = 0;
        for (int y = 0; y < 10; y++) {
            for (int x = 0; x < 10; x++) {
                if (1.0 < this.valueAt(start + double(x) * strideX, start + double(y) * strideY)) {
                    count++;
                }
            }
        }
        return count;
    }
    

    int visit(int x, int y, double threshold, double fillValue, bool erase, int count)
    {
        if (x < 0 || x >= this.columns() || y < 0 || y >= this.rows()) {
            return count;
        }
        double old = this.values_GDMarchingField[y][x];
        if (old == fillValue || ((erase ? old <= threshold : threshold <= old))) {
            return count;
        }
        this.values_GDMarchingField[y][x] = fillValue;
        this.floodQueue_GDMarchingField[count] = y * this.columns() + x;
        return count + 1;
    }
    

    void flood(double originX, double originY, double limit, double thickness, double cappingRatio, bool erase)
    {
        if (this is GDMarchingField::EMPTY) {
            return;
        }
        int columns = this.columns();
        int rows = this.rows();
        if (int(this.floodQueue_GDMarchingField.length()) < rows * columns) {
            @this.floodQueue_GDMarchingField = array<int>(rows * columns);
        }
        double radius = (this.cellWidth_GDMarchingField == 0 ? jdiv(this.cellWidth_GDMarchingField, thickness) : thickness / this.cellWidth_GDMarchingField);
        double fillValue = (erase ? 0 : Math::max(limit, radius * radius * 1024.0 * 1024.0));
        auto jo1 = int(Math::round((this.cellWidth_GDMarchingField == 0 ? jdiv(this.cellWidth_GDMarchingField, originX) : originX / this.cellWidth_GDMarchingField))); int count = this.visit(jo1, int(Math::round((this.cellHeight_GDMarchingField == 0 ? jdiv(this.cellHeight_GDMarchingField, originY) : originY / this.cellHeight_GDMarchingField))), limit, fillValue, erase, 0);
        if (count == 0) {
            return;
        }
        for (int i = 0; i < count; i++) {
            int x = (columns == -1 ? jrem(columns, this.floodQueue_GDMarchingField[i]) : this.floodQueue_GDMarchingField[i] % columns);
            int y = (columns == -1 ? jdiv(columns, this.floodQueue_GDMarchingField[i]) : this.floodQueue_GDMarchingField[i] / columns);
            count = this.visit(x - 1, y, limit, fillValue, erase, count);
            count = this.visit(x + 1, y, limit, fillValue, erase, count);
            count = this.visit(x, y - 1, limit, fillValue, erase, count);
            count = this.visit(x, y + 1, limit, fillValue, erase, count);
        }
        if (0.0 < cappingRatio && 0.0 < thickness) {
            for (int i = 0; i < count; i++) {
                int x = (columns == -1 ? jrem(columns, this.floodQueue_GDMarchingField[i]) : this.floodQueue_GDMarchingField[i] % columns);
                int y = (columns == -1 ? jdiv(columns, this.floodQueue_GDMarchingField[i]) : this.floodQueue_GDMarchingField[i] / columns);
                if ((x > 0 && this.values_GDMarchingField[y][x - 1] != fillValue) || (x + 1 < columns && this.values_GDMarchingField[y][x + 1] != fillValue) || (y > 0 && this.values_GDMarchingField[y - 1][x] != fillValue) || (y + 1 < rows && this.values_GDMarchingField[y + 1][x] != fillValue)) {
                    this.stroke(double(x) * this.cellWidth_GDMarchingField, double(y) * this.cellHeight_GDMarchingField, double(x) * this.cellWidth_GDMarchingField, double(y) * this.cellHeight_GDMarchingField, thickness, cappingRatio, erase);
                    this.values_GDMarchingField[y][x] = fillValue;
                }
            }
        }
        this.dirty_GDMarchingField = true;
        this.hitboxesDirty_GDMarchingField = true;
    }
    

    int width()
    {
        return this.width_GDMarchingField;
    }
    

    int height()
    {
        return this.height_GDMarchingField;
    }
    

    int columns()
    {
        return int(this.values_GDMarchingField[0].length());
    }
    

    int rows()
    {
        return int(this.values_GDMarchingField.length());
    }
    

    void setGridValue(int column, int row, double value)
    {
        if (this is GDMarchingField::EMPTY || column < 0 || row < 0 || column >= this.columns() || row >= this.rows()) {
            return;
        }
        if (this.values_GDMarchingField[row][column] != value) {
            this.values_GDMarchingField[row][column] = value;
            this.dirty_GDMarchingField = true;
            this.hitboxesDirty_GDMarchingField = true;
        }
    }
    

    void transform(double coefficient, double offset)
    {
        if (this is GDMarchingField::EMPTY) {
            return;
        }
        { auto@ jeach0 = this.values_GDMarchingField; for (uint jindex0 = 0; jindex0 < jeach0.length(); jindex0++) {
            double[]@ row = jeach0[jindex0];
            for (int x = 0; x < int(row.length()); x++) {
                row[x] = (coefficient == 0.0 ? offset : coefficient * row[x] + offset);
            }
        } }
        this.dirty_GDMarchingField = true;
        this.hitboxesDirty_GDMarchingField = true;
    }
    

    void clamp(double minimum, double maximum)
    {
        if (this is GDMarchingField::EMPTY) {
            return;
        }
        { auto@ jeach1 = this.values_GDMarchingField; for (uint jindex1 = 0; jindex1 < jeach1.length(); jindex1++) {
            double[]@ row = jeach1[jindex1];
            for (int x = 0; x < int(row.length()); x++) {
                row[x] = Math::max(minimum, Math::min(maximum, row[x]));
            }
        } }
        this.dirty_GDMarchingField = true;
        this.hitboxesDirty_GDMarchingField = true;
    }
    

    void hill(double centerX, double centerY, double height, double radius, double opacity, double cappingRatio, string operation)
    {
        if (this is GDMarchingField::EMPTY || radius <= 0.0) {
            return;
        }
        double peak = Math::max(1, height);
        double scale = jdiv((radius * radius), Math::log(peak) * this.cellWidth_GDMarchingField * this.cellWidth_GDMarchingField);
        double reach = radius * cappingRatio;
        int firstX = Math::max(0, int(jdoubleToInt(Math::floor((this.cellWidth_GDMarchingField == 0 ? jdiv(this.cellWidth_GDMarchingField, (centerX - reach)) : (centerX - reach) / this.cellWidth_GDMarchingField)))));
        int lastX = Math::min(this.columns() - 1, int(jdoubleToInt(Math::ceil((this.cellWidth_GDMarchingField == 0 ? jdiv(this.cellWidth_GDMarchingField, (centerX + reach)) : (centerX + reach) / this.cellWidth_GDMarchingField)))));
        int firstY = Math::max(0, int(jdoubleToInt(Math::floor((this.cellHeight_GDMarchingField == 0 ? jdiv(this.cellHeight_GDMarchingField, (centerY - reach)) : (centerY - reach) / this.cellHeight_GDMarchingField)))));
        int lastY = Math::min(this.rows() - 1, int(jdoubleToInt(Math::ceil((this.cellHeight_GDMarchingField == 0 ? jdiv(this.cellHeight_GDMarchingField, (centerY + reach)) : (centerY + reach) / this.cellHeight_GDMarchingField)))));
        for (int y = firstY; y <= lastY; y++) {
            double dy = double(y) - (this.cellHeight_GDMarchingField == 0 ? jdiv(this.cellHeight_GDMarchingField, centerY) : centerY / this.cellHeight_GDMarchingField);
            for (int x = firstX; x <= lastX; x++) {
                double dx = double(x) - (this.cellWidth_GDMarchingField == 0 ? jdiv(this.cellWidth_GDMarchingField, centerX) : centerX / this.cellWidth_GDMarchingField);
                double distanceSquared = Math::max(jdiv(double((1024 * 1024)), 1.0), dx * dx + dy * dy);
                double strength = opacity * peak * Math::exp(-distanceSquared * scale);
                this.setGridValue(x, y, GDMarchingField::combine(this.values_GDMarchingField[y][x], strength, operation));
            }
        }
    }
    

    double normal(double pointX, double pointY, int component)
    {
        if (pointX < 0.0 || pointY < 0.0 || double(this.width_GDMarchingField) < pointX || double(this.height_GDMarchingField) < pointY) {
            return 0.0;
        }
        if (this.rows() < 3 || this.columns() < 3) {
            return double((component == 2 ? 1 : 0));
        }
        double gridX = Math::max(1, Math::min(this.columns() - 2, (this.cellWidth_GDMarchingField == 0 ? jdiv(this.cellWidth_GDMarchingField, pointX) : pointX / this.cellWidth_GDMarchingField)));
        double gridY = Math::max(1, Math::min(this.rows() - 2, (this.cellHeight_GDMarchingField == 0 ? jdiv(this.cellHeight_GDMarchingField, pointY) : pointY / this.cellHeight_GDMarchingField)));
        int column = int(jdoubleToInt(gridX));
        int row = int(jdoubleToInt(gridY));
        double nx = 0.0;
        double ny = 0.0;
        double nz = 0.0;
        for (int y = row; double(y) <= Math::ceil(gridY); y++) {
            for (int x = column; double(x) <= Math::ceil(gridX); x++) {
                double z = this.values_GDMarchingField[y][x];
                double left = this.values_GDMarchingField[y][x - 1] - z;
                double right = this.values_GDMarchingField[y][x + 1] - z;
                double top = this.values_GDMarchingField[y - 1][x] - z;
                double bottom = this.values_GDMarchingField[y + 1][x] - z;
                double l = jdiv(Math::hypot(1, left), 1.0);
                double r = jdiv(Math::hypot(1, right), 1.0);
                double t = jdiv(Math::hypot(1, top), 1.0);
                double b = jdiv(Math::hypot(1, bottom), 1.0);
                double distance = Math::hypot(gridX - double(x), gridY - double(y));
                double weight = (distance == 0.0 ? 1 : (distance == 0 ? jdiv(distance, 1.0) : 1.0 / distance));
                nx += (left * l - right * r) * (t + b) * weight;
                ny += (top * t - bottom * b) * (l + r) * weight;
                nz += (l + r) * (t + b) * weight;
            }
        }
        double length = Math::sqrt(nx * nx + ny * ny + nz * nz);
        if (length == 0.0) {
            return double((component == 2 ? 1 : 0));
        }
        return (length == 0 ? jdiv(length, ((component == 0 ? nx : (component == 1 ? ny : nz)))) : ((component == 0 ? nx : (component == 1 ? ny : nz))) / length);
    }
    

    void merge(GDMarchingField@ source, string operation)
    {
        if (this is GDMarchingField::EMPTY || source is GDMarchingField::EMPTY) {
            return;
        }
        int rows = Math::min(int(this.values_GDMarchingField.length()), int(source.values_GDMarchingField.length()));
        int columns = Math::min(int(this.values_GDMarchingField[0].length()), int(source.values_GDMarchingField[0].length()));
        for (int row = 0; row < rows; row++) {
            double[]@ output = this.values_GDMarchingField[row];
            double[]@ input = source.values_GDMarchingField[row];
            for (int column = 0; column < columns; column++) {
                double old = output[column];
                double value = input[column];
                output[column] = GDMarchingField::combine(old, value, operation);
                if (output[column] != old) {
                    this.dirty_GDMarchingField = true;
                    this.hitboxesDirty_GDMarchingField = true;
                }
            }
        }
    }
    

    void clear()
    {
        int columns = 1 + int(jdoubleToInt(Math::ceil((this.cellWidth_GDMarchingField == 0 ? jdiv(this.cellWidth_GDMarchingField, double(this.width_GDMarchingField)) : double(this.width_GDMarchingField) / this.cellWidth_GDMarchingField))));
        int rows = 1 + int(jdoubleToInt(Math::ceil((this.cellHeight_GDMarchingField == 0 ? jdiv(this.cellHeight_GDMarchingField, double(this.height_GDMarchingField)) : double(this.height_GDMarchingField) / this.cellHeight_GDMarchingField))));
        if (int(this.values_GDMarchingField.length()) != rows || int(this.values_GDMarchingField[0].length()) != columns) {
            @this.values_GDMarchingField = jnewArray2_Double(rows, columns);
        } else {
            { auto@ jeach2 = this.values_GDMarchingField; for (uint jindex2 = 0; jindex2 < jeach2.length(); jindex2++) {
                double[]@ row = jeach2[jindex2];
                Arrays::fill(row, 0.0);
            } }
        }
        this.dirty_GDMarchingField = true;
        this.hitboxesDirty_GDMarchingField = true;
    }
    

    GDMarchingField@ jinit_GDMarchingField(int width, int height, int cellWidth, int cellHeight)
    {
        this.jfields_GDMarchingField();
        this.width_GDMarchingField = width;
        this.height_GDMarchingField = height;
        this.cellWidth_GDMarchingField = Math::max(1, cellWidth);
        this.cellHeight_GDMarchingField = Math::max(1, cellHeight);
        auto jo2 = 1 + int(jdoubleToInt(Math::ceil((this.cellHeight_GDMarchingField == 0 ? jdiv(this.cellHeight_GDMarchingField, double(height)) : double(height) / this.cellHeight_GDMarchingField)))); @this.values_GDMarchingField = jnewArray2_Double(jo2, 1 + int(jdoubleToInt(Math::ceil((this.cellWidth_GDMarchingField == 0 ? jdiv(this.cellWidth_GDMarchingField, double(width)) : double(width) / this.cellWidth_GDMarchingField)))));
        return this;
    }
    

    void stroke(double startX, double startY, double endX, double endY, double radius, double cap, bool erase)
    {
        this.stroke(startX, startY, endX, endY, radius, cap, erase, false);
    }
    

    void stroke(double startX, double startY, double endX, double endY, double radius, double cap, bool erase, bool additive)
    {
        if (radius <= 0.0 || this is GDMarchingField::EMPTY) {
            return;
        }
        double dx = endX - startX;
        double dy = endY - startY;
        double length2 = dx * dx + dy * dy;
        double r2 = radius * radius;
        double reach = (cap <= 0.0 ? Double::POSITIVE_INFINITY : cap * radius);
        int firstX = Math::max(0, int(jdoubleToInt(Math::ceil((this.cellWidth_GDMarchingField == 0 ? jdiv(this.cellWidth_GDMarchingField, (Math::min(startX, endX) - reach)) : (Math::min(startX, endX) - reach) / this.cellWidth_GDMarchingField)))));
        int lastX = Math::min(int(this.values_GDMarchingField[0].length()) - 1, int(jdoubleToInt(Math::floor((this.cellWidth_GDMarchingField == 0 ? jdiv(this.cellWidth_GDMarchingField, (Math::max(startX, endX) + reach)) : (Math::max(startX, endX) + reach) / this.cellWidth_GDMarchingField)))));
        int firstY = Math::max(0, int(jdoubleToInt(Math::ceil((this.cellHeight_GDMarchingField == 0 ? jdiv(this.cellHeight_GDMarchingField, (Math::min(startY, endY) - reach)) : (Math::min(startY, endY) - reach) / this.cellHeight_GDMarchingField)))));
        int lastY = Math::min(int(this.values_GDMarchingField.length()) - 1, int(jdoubleToInt(Math::floor((this.cellHeight_GDMarchingField == 0 ? jdiv(this.cellHeight_GDMarchingField, (Math::max(startY, endY) + reach)) : (Math::max(startY, endY) + reach) / this.cellHeight_GDMarchingField)))));
        for (int row = firstY; row <= lastY; row++) {
            double y = double(row) * this.cellHeight_GDMarchingField - startY;
            for (int col = firstX; col <= lastX; col++) {
                double x = double(col) * this.cellWidth_GDMarchingField - startX;
                double t = (length2 == 0.0 ? 0 : Math::max(0, Math::min(1, (length2 == 0 ? jdiv(length2, (x * dx + y * dy)) : (x * dx + y * dy) / length2))));
                double a = x - t * dx;
                double b = y - t * dy;
                double d2 = a * a + b * b;
                if (0.0 < cap && cap * cap * r2 < d2) {
                    continue;
                }
                double old = this.values_GDMarchingField[row][col];
                double strength = r2 / Math::max(d2, (4722366482869645.0 / 1125899906842624.0 / 4194304.0));
                double value = (erase ? Math::min(old, (r2 == 0 ? jdiv(r2, d2) : d2 / r2)) : (additive ? old + strength : Math::max(old, strength)));
                if (old != value) {
                    this.values_GDMarchingField[row][col] = value;
                    this.dirty_GDMarchingField = true;
                    this.hitboxesDirty_GDMarchingField = true;
                }
            }
        }
    }
    

    int[]@ spans(bool vertical)
    {
        int across = (vertical ? this.height_GDMarchingField : this.width_GDMarchingField);
        int along = (vertical ? this.width_GDMarchingField : this.height_GDMarchingField);
        double step = (vertical ? this.cellHeight_GDMarchingField : this.cellWidth_GDMarchingField);
        double stride = (vertical ? this.cellWidth_GDMarchingField : this.cellHeight_GDMarchingField);
        int axis = (vertical ? 1 : 0);
        int cells = ((vertical ? int(this.values_GDMarchingField.length()) : int(this.values_GDMarchingField[0].length()))) - 1;
        int strips = ((vertical ? int(this.values_GDMarchingField[0].length()) : int(this.values_GDMarchingField.length()))) - 1;
        bool inverse = !vertical && this.outside_GDMarchingField;
        int[]@ result = array<int>(128);
        int size = 0;
        for (int offset = 0; offset < along; offset += 2) {
            int index = int(jdoubleToInt(((stride == 0 ? jdiv(stride, double(offset)) : double(offset) / stride))));
            if (index >= strips) {
                break;
            }
            double fraction = Math::min(1, (stride == 0 ? jdiv(stride, ((stride == 0 ? jrem(stride, double(offset)) : double(offset) % stride) + 0.5)) : ((stride == 0 ? jrem(stride, double(offset)) : double(offset) % stride) + 0.5) / stride));
            int start = -1;
            double previous = 0.0;
            bool wasInside = false;
            for (int i = 0; i <= cells; i++) {
                double lo = (vertical ? this.values_GDMarchingField[i][index] : this.values_GDMarchingField[index][i]);
                double hi = (vertical ? this.values_GDMarchingField[i][index + 1] : this.values_GDMarchingField[index + 1][i]);
                double value = lo + (hi - lo) * fraction;
                bool inside = inverse != (this.threshold_GDMarchingField <= value);
                if (inside != wasInside || (inside && i == cells)) {
                    int edge = 0;
                    if (inside && wasInside) {
                        edge = across;
                    } else if (i == 0) {
                        edge = 0;
                    } else {
                        edge = Math::min(across, int(Math::round((double(i - 1) + jdiv((value - previous), (this.threshold_GDMarchingField - previous))) * step)));
                    }
                    if (inside && !wasInside) {
                        start = edge;
                    }
                    wasInside = inside;
                    if (!inside || i == cells) {
                        if (size + 4 > int(result.length())) {
                            @result = Arrays::copyOf(result, int(result.length()) * 2);
                        }
                        int end = (inside ? across : edge);
                        int thickness = Math::min(2, along - offset);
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
        return Arrays::copyOf(result, size);
    }
    

    void draw()
    {
        if (this.dirty_GDMarchingField) {
            @this.runs_GDMarchingField = this.spans(false);
            if (int(this.pixels_GDMarchingField.length()) > 0) {
                Arrays::fill(this.pixels_GDMarchingField, 0);
                this.firstRow_GDMarchingField = this.height_GDMarchingField;
                this.lastRow_GDMarchingField = 0;
                for (int i = 0; i < int(this.runs_GDMarchingField.length()); i += 4) {
                    int top = this.runs_GDMarchingField[i + 1];
                    int bottom = top + this.runs_GDMarchingField[i + 3];
                    this.firstRow_GDMarchingField = Math::min(this.firstRow_GDMarchingField, top);
                    this.lastRow_GDMarchingField = Math::max(this.lastRow_GDMarchingField, bottom);
                    for (int y = top; y < bottom; y++) {
                        int start = this.width_GDMarchingField * y + this.runs_GDMarchingField[i];
                        Arrays::fill(this.pixels_GDMarchingField, start, start + this.runs_GDMarchingField[i + 2], this.fill_GDMarchingField);
                    }
                }
            }
            this.dirty_GDMarchingField = false;
        }
    }
    

    void updateHitboxes()
    {
        if (this.hitboxesDirty_GDMarchingField) {
            @this.bounds_GDMarchingField = this.spans(true);
            this.hitboxesDirty_GDMarchingField = false;
        }
    }
    

    int[]@ hitboxes()
    {
        return this.bounds_GDMarchingField;
    }
    

    void paintFill(Graphics@ graphics)
    {
        if (this.lastRow_GDMarchingField > this.firstRow_GDMarchingField) {
            graphics.drawRGB(this.pixels_GDMarchingField, this.firstRow_GDMarchingField * this.width_GDMarchingField, this.width_GDMarchingField, 0, this.firstRow_GDMarchingField, this.width_GDMarchingField, this.lastRow_GDMarchingField - this.firstRow_GDMarchingField, true);
        }
    }
    

    void paint(Graphics@ graphics, GDWorldImage@ image, int x, int y)
    {
        int[]@ spans = this.runs_GDMarchingField;
        for (int i = 0; i < int(spans.length()); i += 4) {
            image.region(graphics, x, y, spans[i], spans[i + 1], spans[i + 2], spans[i + 3]);
        }
    }
}

namespace GDMarchingField
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_EMPTY = GDMarchingField().jinit_GDMarchingField(0, 0, 1, 1);
    }

    GDMarchingField@ jcell_EMPTY;
    GDMarchingField@ get_EMPTY() property { jclinit(); return jcell_EMPTY; }
    void set_EMPTY(GDMarchingField@ value) property { jclinit(); @jcell_EMPTY = value; }
    

    double combine(double old, double value, string operation)
    {
        { string jswitch0 = operation; int jcase0 = -1;
        if (jswitch0 == "Addition") { jcase0 = 0; } else if (jswitch0 == "Subtraction") { jcase0 = 1; } else if (jswitch0 == "Multiplication") { jcase0 = 2; } else if (jswitch0 == "Minimum") { jcase0 = 3; }
        switch (jcase0) {
        case 0:
                return old + value;
        case 1:
                return old - value;
        case 2:
                return old * value;
        case 3:
                return Math::min(old, value);
        default:
                return Math::max(old, value);
        } }
        return 0.0;
    }
}

