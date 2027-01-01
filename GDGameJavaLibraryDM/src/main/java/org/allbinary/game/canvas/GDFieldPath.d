// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDFieldPath;

import jall;
static import java_util_Arrays;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layer_GDMarchingField;
static import org_allbinary_game_layer_GDPrimitiveDrawing;

//A PathPainter stroke advances once per scene frame, even when several conditions inspect it.
final class GDFieldPath : JObjectBase
{
    alias Arrays = java_util_Arrays.Arrays;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDMarchingField = org_allbinary_game_layer_GDMarchingField.GDMarchingField;
    alias GDPrimitiveDrawing = org_allbinary_game_layer_GDPrimitiveDrawing.GDPrimitiveDrawing;
    private double width = 0; alias width_jfield = width;
    private double height = 0; alias height_jfield = height;
    private double minimumLength = 0; alias minimumLength_jfield = minimumLength;
    private double[] x; alias x_jfield = x;
    private double[] y; alias y_jfield = y;
    private int count; alias count_jfield = count;
    private long frame = cast(long) (-1); alias frame_jfield = frame;
    private double length = 0; alias length_jfield = length;
    private bool start; alias start_jfield = start;
    private bool vertex; alias vertex_jfield = vertex;
    private bool done; alias done_jfield = done;
    private bool drawing; alias drawing_jfield = drawing;
    double hitX = 0; alias hitX_jfield = hitX;
    double hitY = 0; alias hitY_jfield = hitY;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDFieldPath()
{
    this.x = jnewArray!(double[])(32);
    this.y = jnewArray!(double[])(32);
}
    

    this(double width, double height, double minimumLength)
    {
        this.jfields_GDFieldPath();
        this.width_jfield = Math.max(1, width);
        this.height_jfield = Math.max(1, height);
        this.minimumLength = minimumLength;
    }
    

    private void append(double x, double y)
    {
        if (this.count == cast(int) this.x.length) {
            this.x = Arrays.copyOf(this.x, this.count * 2);
            this.y = Arrays.copyOf(this.y, this.count * 2);
        }
        if (this.count > 0) {
            jop!"+"(this.length, Math.hypot(this.x[this.count - 1] - x, this.y[this.count - 1] - y));
        }
        this.x[this.count] = x;
        this.y[this.count] = y;
        this.count++;
    }
    

    void reset(bool down, double x, double y)
    {
        this.start = false;
        this.vertex = false;
        this.done = false;
        this.drawing = down;
        this.count = 0;
        this.length = 0;
        if (down) {
            this.append(x, y);
        }
    }
    

    bool step(long frame, bool down, double x, double y)
    {
        if (this.frame == frame) {
            return false;
        }
        this.frame = frame;
        this.start = false;
        this.vertex = false;
        this.done = false;
        if (!this.drawing && down) {
            this.reset(true, x, y);
            this.start = true;
        } else if (this.drawing) {
            int last = this.count - 1;
            if (Math.floor(x / this.width_jfield) != Math.floor(this.x[last] / this.width_jfield) || Math.floor(y / this.height_jfield) != Math.floor(this.y[last] / this.height_jfield)) {
                this.append(x, y);
                this.vertex = true;
            }
            if (!down) {
                this.drawing = false;
                this.done = cast(double) (this.length) >= this.minimumLength;
                this.vertex = false;
            }
        }
        return true;
    }
    

    bool condition(string type)
    {
        if (jstring_endsWith(type, "::PathIsStarted")) {
            return this.start;
        }
        if (jstring_endsWith(type, "::VertexIsAdded")) {
            return this.vertex;
        }
        if (jstring_endsWith(type, "::PathIsDone")) {
            return this.done;
        }
        if (jstring_endsWith(type, "::IsDrawingPath")) {
            return this.drawing;
        }
        if (jstring_endsWith(type, "::PathIsLongEnough")) {
            return cast(double) (this.length) >= this.minimumLength;
        }
        if (jstring_endsWith(type, "::HasIntersection")) {
            return this.crossed();
        }
        return false;
    }
    

    private bool crossed()
    {
        int last = this.count - 1;
        if (last < 3) {
            return false;
        }
        double ax = this.x[last - 1];
        double ay = this.y[last - 1];
        double dx = this.x[last] - ax;
        double dy = this.y[last] - ay;
        for (int i = 1; i < last - 1; i++) {
            double ex = this.x[i] - this.x[i - 1];
            double ey = this.y[i] - this.y[i - 1];
            double divisor = dx * ey - dy * ex;
            if (divisor == 0.0) {
                continue;
            }
            double ux = this.x[i - 1] - ax;
            double uy = this.y[i - 1] - ay;
            double t = (ux * ey - uy * ex) / divisor;
            double u = (ux * dy - uy * dx) / divisor;
            if (t >= 0.0 && t <= 1.0 && u >= 0.0 && u <= 1.0) {
                this.hitX = ax + t * dx;
                this.hitY = ay + t * dy;
                return true;
            }
        }
        return false;
    }
    

    bool intersects(GDMarchingField field, double x, double y)
    {
        for (int i = 0; i <= this.count; i++) {
            double px = (i == this.count ? x : this.x[i]);
            double py = (i == this.count ? y : this.y[i]);
            if (field.contains(px, py)) {
                this.hitX = px;
                this.hitY = py;
                return true;
            }
        }
        return false;
    }
    

    void deposit(GDMarchingField field)
    {
        for (int i = 1; i < this.count; i++) {
            field.stroke(this.x[i - 1], this.y[i - 1], this.x[i], this.y[i], 10, 1.5, false);
        }
    }
    

    void display(GDGameLayer layer, double x, double y)
    {
        if (!((jcast!(GDPrimitiveDrawing)(layer.primitiveDrawing) !is null))) {
            return;
        }
        GDPrimitiveDrawing painter = jcast!(GDPrimitiveDrawing)(layer.primitiveDrawing);
        painter.clearShapes();
        if (!this.drawing) {
            return;
        }
        for (int i = 1; i <= this.count; i++) {
            double px = (i == this.count ? x : this.x[i]);
            double py = (i == this.count ? y : this.y[i]);
            painter.draw(false, jdoubleToInt(this.x[i - 1]) - layer.getXP(), jdoubleToInt(this.y[i - 1]) - layer.getYP(), jdoubleToInt(px) - layer.getXP(), jdoubleToInt(py) - layer.getYP(), 4);
        }
    }
}

