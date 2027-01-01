// Generated Code Do Not Modify

using System;
using System.Linq;
using Arrays = java.util.Arrays;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using GDMarchingField = org.allbinary.game.layer.GDMarchingField;
using GDPrimitiveDrawing = org.allbinary.game.layer.GDPrimitiveDrawing;

namespace org.allbinary.game.canvas;

// A PathPainter stroke advances once per scene frame, even when several conditions inspect it. 
public class GDFieldPath
{
    private readonly double width;
    private readonly double height;
    private readonly double minimumLength;
    private double[] x = new double[32];
    private double[] y = new double[32];
    private int count = 0;
    private long frame = unchecked(((long) (-1)));
    private double length = 0.0;
    private bool start = false;
    private bool vertex = false;
    private bool done = false;
    private bool drawing = false;
    public double hitX = 0.0;
    public double hitY = 0.0;
    public GDFieldPath(double width, double height, double minimumLength)
    {
        this.width = Math.Max(1, width);
        this.height = Math.Max(1, height);
        this.minimumLength = minimumLength;
    }

    private void append(double x, double y)
    {
        if (this.count == this.x.Length) {
            this.x = Arrays.copyOf(this.x, this.count * 2);
            this.y = Arrays.copyOf(this.y, this.count * 2);
        }
        if (this.count > 0) {
            this.length += global::java.lang.JavaMath.hypot(this.x[this.count - 1] - x, this.y[this.count - 1] - y);
        }
        this.x[this.count] = x;
        this.y[this.count] = y;
        this.count++;
    }

    public virtual void reset(bool down, double x, double y)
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

    public virtual bool step(long frame, bool down, double x, double y)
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
            if (Math.Floor(x / this.width) != Math.Floor(this.x[last] / this.width) || Math.Floor(y / this.height) != Math.Floor(this.y[last] / this.height)) {
                this.append(x, y);
                this.vertex = true;
            }
            if (!down) {
                this.drawing = false;
                this.done = ((double) this.length) >= this.minimumLength;
                this.vertex = false;
            }
        }
        return true;
    }

    public virtual bool condition(string type)
    {
        if (type.endsWith("::PathIsStarted")) {
            return this.start;
        }
        if (type.endsWith("::VertexIsAdded")) {
            return this.vertex;
        }
        if (type.endsWith("::PathIsDone")) {
            return this.done;
        }
        if (type.endsWith("::IsDrawingPath")) {
            return this.drawing;
        }
        if (type.endsWith("::PathIsLongEnough")) {
            return ((double) this.length) >= this.minimumLength;
        }
        if (type.endsWith("::HasIntersection")) {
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

    public virtual bool intersects(GDMarchingField field, double x, double y)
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

    public virtual void deposit(GDMarchingField field)
    {
        for (int i = 1; i < this.count; i++) {
            field.stroke(this.x[i - 1], this.y[i - 1], this.x[i], this.y[i], 10, 1.5, false);
        }
    }

    public virtual void display(GDGameLayer layer, double x, double y)
    {
        if (!(layer.primitiveDrawing is GDPrimitiveDrawing)) {
            return;
        }
        GDPrimitiveDrawing painter = ((GDPrimitiveDrawing) layer.primitiveDrawing);
        painter.clearShapes();
        if (!this.drawing) {
            return;
        }
        for (int i = 1; i <= this.count; i++) {
            double px = (i == this.count ? x : this.x[i]);
            double py = (i == this.count ? y : this.y[i]);
            painter.draw(false, ((int) this.x[i - 1]) - layer.getXP(), ((int) this.y[i - 1]) - layer.getYP(), ((int) px) - layer.getXP(), ((int) py) - layer.getYP(), 4);
        }
    }

        public double Length { get => length; set => length = value; }

}

