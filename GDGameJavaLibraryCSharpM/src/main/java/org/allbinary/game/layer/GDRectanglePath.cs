// Generated Code Do Not Modify

using System;
using System.Linq;

namespace org.allbinary.game.layer;

// Clockwise phase follows the four edge durations, with a movable origin. 
public class GDRectanglePath
{
    public static readonly GDRectanglePath EMPTY = new GDRectanglePath();
    private double left;
    private double right;
    private double top;
    private double bottom;
    private double horizontal;
    private double vertical;
    private double progress = 0.0;
    private string easing = "";
    private int previousX;
    private int previousY;
    private bool clockwise;
    private GDRectanglePath()
    {
    }

    public GDRectanglePath(GDGameLayer layer, double width, double height, double horizontal, double vertical, bool clockwise, string corner, string easing)
    {
        this.previousX = layer.getXP();
        this.previousY = layer.getYP();
        this.left = this.previousX - ((corner.Contains("right") ? width : 0));
        this.top = this.previousY - ((corner.startsWith("Bottom") ? height : 0));
        this.right = this.left + width;
        this.bottom = this.top + height;
        this.horizontal = Math.Max(0.001, horizontal);
        this.vertical = Math.Max(0.001, vertical);
        this.clockwise = clockwise;
        this.easing = easing;
        this.corner(corner);
    }

    private double duration()
    {
        return 2.0 * (this.horizontal + this.vertical);
    }

    public virtual void nearestCorner(double x, double y)
    {
        bool rightSide = JavaOps.abs(this.right - x) < JavaOps.abs(this.left - x);
        bool bottomSide = JavaOps.abs(this.bottom - y) < JavaOps.abs(this.top - y);
        if (bottomSide) {
            this.corner((rightSide ? "Bottom-right corner" : "Bottom-left corner"));
        } else {
            this.corner((rightSide ? "Top-right corner" : "Top-left corner"));
        }
    }

    public virtual void corner(string corner)
    {
        switch (corner) {
            case "Top-right corner":
                this.progress = this.horizontal / this.duration();
                break;
            case "Bottom-right corner":
                this.progress = 0.5;
                break;
            case "Bottom-left corner":
                this.progress = 0.5 + this.horizontal / this.duration();
                break;
            default:
                this.progress = 0.0;
                break;
        }
    }

    private int edge()
    {
        double t = this.progress * this.duration();
        if (t < this.horizontal) {
            return 0;
        }
        if (t < this.horizontal + this.vertical) {
            return 1;
        }
        if (t < 2.0 * this.horizontal + this.vertical) {
            return 2;
        }
        return 3;
    }

    public virtual bool matches(string condition)
    {
        int edge = this.edge();
        int moving = (edge + ((this.clockwise ? 0 : 2))) % 4;
        switch (condition) {
            case "IsMovingClockwise":
                return this.clockwise;
            case "IsMovingRight":
                return moving == 0;
            case "IsMovingDown":
                return moving == 1;
            case "IsMovingLeft":
                return moving == 2;
            case "IsMovingUp":
                return moving == 3;
            case "IsOnTop":
                return edge == 0;
            case "IsOnRight":
                return edge == 1;
            case "IsOnBottom":
                return edge == 2;
            case "IsOnLeft":
                return edge == 3;
            default:
                throw new ArgumentException(condition);
        }
    }

    public virtual double value(string property)
    {
        switch (property) {
            case "HorizontalEdgeDuration":
                return this.horizontal;
            case "VerticalEdgeDuration":
                return this.vertical;
            case "Left":
                return this.left;
            case "Right":
                return this.right;
            case "Top":
                return this.top;
            case "Bottom":
                return this.bottom;
            case "Width":
                return this.right - this.left;
            case "Height":
                return this.bottom - this.top;
            case "LoopDuration":
                return this.duration();
            case "CurrentTime":
                return this.progress * this.duration();
            default:
                throw new ArgumentException(property);
        }
    }

    public virtual void toggle()
    {
        this.clockwise = !this.clockwise;
    }

    public virtual void set(string property, double value)
    {
        switch (property) {
            case "SetLeft":
                this.left = value;
                break;
            case "SetRight":
                this.right = value;
                break;
            case "SetTop":
                this.top = value;
                break;
            case "SetBottom":
                this.bottom = value;
                break;
            case "SetHorizontalEdgeDuration":
                this.horizontal = Math.Max(0.001, value);
                break;
            case "SetVerticalEdgeDuration":
                this.vertical = Math.Max(0.001, value);
                break;
            default:
                throw new ArgumentException(property);
        }
    }

    private double ease(double t)
    {
        if ("easeInOutSine".Equals(this.easing)) {
            return (1 - Math.Cos(Math.PI * t)) * 0.5;
        }
        if ("easeInOutBack".Equals(this.easing)) {
            double s = 1.70158 * 1.525;
            double x = (t < 0.5 ? 2.0 * t : 2.0 * t - 2.0);
            return (t < 0.5 ? x * x * ((s + 1.0) * x - s) / 2.0 : (x * x * ((s + 1.0) * x + s) + 2.0) / 2.0);
        }
        if ("easeInOutQuad".Equals(this.easing)) {
            return (t < 0.5 ? 2.0 * t * t : 1.0 - 2.0 * (1.0 - t) * (1.0 - t));
        }
        return t;
    }

    // throws Exception
    public virtual void step(GDGameLayer layer, long millis)
    {
        if (this == GDRectanglePath.EMPTY) {
            return;
        }
        int dx = layer.getXP() - this.previousX;
        int dy = layer.getYP() - this.previousY;
        this.left += dx;
        this.right += dx;
        this.top += dy;
        this.bottom += dy;
        double time = this.duration() * this.progress;
        int edge = this.edge();
        double x = this.left;
        double y = this.top;
        double width = this.right - this.left;
        double height = this.bottom - this.top;
        switch (edge) {
            case 0:
                x += width * this.ease(time / this.horizontal);
                break;
            case 1:
                x = this.right;
                y += height * this.ease((time - this.horizontal) / this.vertical);
                break;
            case 2:
                y = this.bottom;
                x = this.right - width * this.ease((time - this.horizontal - this.vertical) / this.horizontal);
                break;
            case 3:
                y = this.bottom - height * this.ease((time - 2.0 * this.horizontal - this.vertical) / this.vertical);
                break;
            default:
                throw new InvalidOperationException();
        }
        this.previousX = ((int) global::java.lang.JavaMath.round(x));
        this.previousY = ((int) global::java.lang.JavaMath.round(y));
        layer.gdObject.setX(this.previousX);
        layer.gdObject.setY(this.previousY);
        layer.updatePosition();
        this.progress += ((double) (unchecked(((long) ((this.clockwise ? 1 : -1)))) * millis)) / (1000.0 * this.duration());
        this.progress -= Math.Floor(this.progress);
    }

}

