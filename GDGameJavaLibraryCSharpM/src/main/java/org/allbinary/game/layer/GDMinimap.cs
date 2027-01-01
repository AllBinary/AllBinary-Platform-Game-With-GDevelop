// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using Arrays = java.util.Arrays;
using Graphics = javax.microedition.lcdui.Graphics;
using BasicArrayList = org.allbinary.util.BasicArrayList;

namespace org.allbinary.game.layer;

// Projects live layer positions into a fixed map or a player-relative radar. 
public class GDMinimap
{
    public static readonly GDMinimap NONE = new GDMinimap();
    private readonly ArrayList<int[]> dots = new ArrayList<int[]>();
    private int[] pixels = new int[0];
    private int used = 0;
    private int count = 0;
    private int width = 0;
    private int height = 0;
    private int shiftX = 0;
    private int shiftY = 0;
    private bool follow = false;
    private bool round = false;
    private bool rotate = false;
    private double sweep = 0.0;
    private double speed = 0.0;
    private double focusX = 0.0;
    private double focusY = 0.0;
    private double angle = 0.0;
    private double radiusX = 0.0;
    private double radiusY = 0.0;
    private double scaleX = 0.0;
    private double scaleY = 0.0;
    public virtual void begin(GDGameLayer map, bool follow, bool round, bool rotate, double padding, double range, double speed, double left, double top, double areaWidth, double areaHeight, int shiftX, int shiftY, long elapsed)
    {
        this.used = 0;
        this.width = map.gdObject.width;
        this.height = map.gdObject.height;
        this.shiftX = shiftX;
        this.shiftY = shiftY;
        this.follow = follow;
        this.round = round;
        this.rotate = rotate;
        this.speed = speed;
        this.sweep = (this.sweep + ((double) elapsed) * speed * 0.001) % 360.0;
        this.focusX = left + areaWidth / 2.0;
        this.focusY = top + areaHeight / 2.0;
        this.angle = 0.0;
        this.radiusX = Math.Max(1, ((double) this.width) / 2.0 - padding);
        this.radiusY = Math.Max(1, ((double) this.height) / 2.0 - padding);
        this.scaleX = this.radiusX / Math.Max(1, (follow ? range : areaWidth / 2.0));
        this.scaleY = this.radiusY / Math.Max(1, (follow ? range : areaHeight / 2.0));
    }

    public virtual void focus(BasicArrayList candidates)
    {
        if (!this.follow || candidates.size() == 0) {
            return;
        }
        GDGameLayer target = ((GDGameLayer) candidates.get(0));
        this.focusX = target.gdObject.CenterX() + this.shiftX - target.viewOriginX;
        this.focusY = target.gdObject.CenterY() + this.shiftY - target.viewOriginY;
        if (this.rotate) {
            this.angle = -target.gdObject.Angle();
        }
    }

    // throws Exception
    public virtual void mark(BasicArrayList layers, string color, string shape, double size, bool edge, bool rotateMarker)
    {
        int rgb = GDRichText.rgb(color);
        double cos = Math.Cos(((this.angle) * 0.017453292519943295));
        double sin = Math.Sin(((this.angle) * 0.017453292519943295));
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer layer = ((GDGameLayer) layers.get(i));
            if (layer.isDestroyed()) {
                continue;
            }
            double dx = layer.gdObject.CenterX() + this.shiftX - layer.viewOriginX - this.focusX;
            double dy = layer.gdObject.CenterY() + this.shiftY - layer.viewOriginY - this.focusY;
            double x = (dx * cos - dy * sin) * this.scaleX;
            double y = (dy * cos + dx * sin) * this.scaleY;
            double distance = (this.round ? global::java.lang.JavaMath.hypot(x / this.radiusX, y / this.radiusY) : Math.Max(JavaOps.abs(x / this.radiusX), JavaOps.abs(y / this.radiusY)));
            if (distance > 1.0) {
                if (!edge) {
                    continue;
                }
                x /= distance;
                y /= distance;
            }
            if (this.used == this.dots.size()) {
                this.dots.add(new int[6]);
            }
            int[] dot = this.dots.get(this.used++);
            dot[0] = ((int) global::java.lang.JavaMath.round(x));
            dot[1] = ((int) global::java.lang.JavaMath.round(y));
            dot[2] = rgb;
            dot[3] = Math.Max(1, ((int) global::java.lang.JavaMath.round(size / 2.0)));
            dot[4] = ("Square".Equals(shape) ? 4 : ("Triangle".Equals(shape) ? 3 : ("Star".Equals(shape) ? 10 : ("Diamond".Equals(shape) ? 8 : 0))));
            dot[5] = ((int) this.angle) + ((rotateMarker ? layer.gdObject.Angle() : 0));
        }
    }

    public virtual void finish()
    {
        this.count = this.used;
    }

    private void line(int x1, int y1, int x2, int y2, int rgb)
    {
        int length = Math.Max(1, Math.Max(JavaOps.abs(x2 - x1), JavaOps.abs(y2 - y1)));
        for (int i = 0; i <= length; i++) {
            int x = x1 + global::java.lang.JavaMath.round(((float) (x2 - x1)) * ((float) i) / ((float) length));
            int y = y1 + global::java.lang.JavaMath.round(((float) (y2 - y1)) * ((float) i) / ((float) length));
            if (x >= 0 && x < this.width && y >= 0 && y < this.height) {
                this.pixels[y * this.width + x] = unchecked((int) 0xff000000) | rgb;
            }
        }
    }

    public virtual void paint(Graphics graphics, int left, int top)
    {
        if (this.width <= 0 || this.height <= 0) {
            return;
        }
        if (this.pixels.Length != this.width * this.height) {
            this.pixels = new int[this.width * this.height];
        } else {
            Arrays.fill(this.pixels, 0);
        }
        int cx = this.width / 2;
        int cy = this.height / 2;
        if (this.speed != 0.0) {
            this.line(cx, cy, cx + ((int) (this.radiusX * Math.Cos(((this.sweep) * 0.017453292519943295)))), cy + ((int) (this.radiusY * Math.Sin(((this.sweep) * 0.017453292519943295)))), 0x55bb99);
        }
        for (int i = 0; i < this.count; i++) {
            int[] dot = this.dots.get(i);
            int x = cx + dot[0];
            int y = cy + dot[1];
            int r = dot[3];
            if (dot[4] == 0 || dot[4] == 4) {
                for (int row = -r; row <= r; row++) {
                    int extent = (dot[4] == 4 ? r : ((int) Math.Sqrt(r * r - row * row)));
                    this.line(x - extent, y + row, x + extent, y + row, dot[2]);
                }
            } else {
                int sides = (dot[4] == 8 ? 4 : dot[4]);
                int previousX = x;
                int previousY = y;
                for (int point = 0; point <= sides; point++) {
                    double angle = ((((double) dot[5]) + ((double) point) * 360.0 / ((double) sides)) * 0.017453292519943295);
                    int radius = (sides == 10 && point % 2 == 1 ? r / 2 : r);
                    int nextX = x + ((int) global::java.lang.JavaMath.round(radius * Math.Cos(angle)));
                    int nextY = y + ((int) global::java.lang.JavaMath.round(radius * Math.Sin(angle)));
                    if (point > 0) {
                        this.line(previousX, previousY, nextX, nextY, dot[2]);
                    }
                    previousX = nextX;
                    previousY = nextY;
                }
            }
        }
        graphics.drawRGB(this.pixels, 0, this.width, left, top, this.width, this.height, true);
    }

}

