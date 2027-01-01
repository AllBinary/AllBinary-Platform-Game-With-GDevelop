// Generated Code Do Not Modify
module org_allbinary_game_layer_GDMinimap;

import jall;
static import java_util_ArrayList;
static import java_util_Arrays;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layer_GDRichText;

//Projects live layer positions into a fixed map or a player-relative radar.
final class GDMinimap : JObjectBase
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias Arrays = java_util_Arrays.Arrays;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDRichText = org_allbinary_game_layer_GDRichText.GDRichText;
    private ArrayList dots; alias dots_jfield = dots;
    private int[] pixels; alias pixels_jfield = pixels;
    private int used; alias used_jfield = used;
    private int count; alias count_jfield = count;
    private int width; alias width_jfield = width;
    private int height; alias height_jfield = height;
    private int shiftX; alias shiftX_jfield = shiftX;
    private int shiftY; alias shiftY_jfield = shiftY;
    private bool follow; alias follow_jfield = follow;
    private bool round; alias round_jfield = round;
    private bool rotate; alias rotate_jfield = rotate;
    private double sweep = 0; alias sweep_jfield = sweep;
    private double speed = 0; alias speed_jfield = speed;
    private double focusX = 0; alias focusX_jfield = focusX;
    private double focusY = 0; alias focusY_jfield = focusY;
    private double angle = 0; alias angle_jfield = angle;
    private double radiusX = 0; alias radiusX_jfield = radiusX;
    private double radiusY = 0; alias radiusY_jfield = radiusY;
    private double scaleX = 0; alias scaleX_jfield = scaleX;
    private double scaleY = 0; alias scaleY_jfield = scaleY;
    private static __gshared GDMinimap jcell_NONE;
    static ref GDMinimap NONE() { jclinit(); return jcell_NONE; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NONE = new GDMinimap();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDMinimap()
{
    this.dots = new ArrayList();
    this.pixels = jnewArray!(int[])(0);
}

this()
{
    this.jfields_GDMinimap();
}
    

    void begin(GDGameLayer map, bool follow, bool round, bool rotate, double padding, double range, double speed, double left, double top, double areaWidth, double areaHeight, int shiftX, int shiftY, long elapsed)
    {
        this.used = 0;
        this.width_jfield = map.gdObject.width_jfield;
        this.height_jfield = map.gdObject.height_jfield;
        this.shiftX = shiftX;
        this.shiftY = shiftY;
        this.follow = follow;
        this.round = round;
        this.rotate = rotate;
        this.speed = speed;
        this.sweep = (this.sweep + cast(double) (elapsed) * speed * 0.001) % 360.0;
        this.focusX = left + areaWidth / 2.0;
        this.focusY = top + areaHeight / 2.0;
        this.angle = 0.0;
        this.radiusX = Math.max(1, cast(double) (this.width_jfield) / 2.0 - padding);
        this.radiusY = Math.max(1, cast(double) (this.height_jfield) / 2.0 - padding);
        this.scaleX = this.radiusX / Math.max(1, (follow ? range : areaWidth / 2.0));
        this.scaleY = this.radiusY / Math.max(1, (follow ? range : areaHeight / 2.0));
    }
    

    void focus(BasicArrayList candidates)
    {
        if (!this.follow || candidates.size() == 0) {
            return;
        }
        GDGameLayer target = jcast!(GDGameLayer)(candidates.get(0));
        this.focusX = cast(double) (target.gdObject.CenterX() + this.shiftX - target.viewOriginX);
        this.focusY = cast(double) (target.gdObject.CenterY() + this.shiftY - target.viewOriginY);
        if (this.rotate) {
            this.angle = cast(double) (-target.gdObject.Angle());
        }
    }
    

    void mark(BasicArrayList layers, string color, string shape, double size, bool edge, bool rotateMarker)
    {
        int rgb = GDRichText.rgb(color);
        double cos = Math.cos(Math.toRadians(this.angle));
        double sin = Math.sin(Math.toRadians(this.angle));
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer layer = jcast!(GDGameLayer)(layers.get(i));
            if (layer.isDestroyed()) {
                continue;
            }
            double dx = cast(double) (layer.gdObject.CenterX() + this.shiftX - layer.viewOriginX) - this.focusX;
            double dy = cast(double) (layer.gdObject.CenterY() + this.shiftY - layer.viewOriginY) - this.focusY;
            double x = (dx * cos - dy * sin) * this.scaleX;
            double y = (dy * cos + dx * sin) * this.scaleY;
            double distance = (this.round ? Math.hypot(x / this.radiusX, y / this.radiusY) : Math.max(Math.abs(x / this.radiusX), Math.abs(y / this.radiusY)));
            if (distance > 1.0) {
                if (!edge) {
                    continue;
                }
                x /= distance;
                y /= distance;
            }
            if (this.used == this.dots.size()) {
                this.dots.add(jboxAny(new int[](6)));
            }
            int[] dot = jarrayOf!(int[])(this.dots.get(this.used++));
            dot[0] = jprim!(int)(Math.round(x));
            dot[1] = jprim!(int)(Math.round(y));
            dot[2] = rgb;
            dot[3] = Math.max(1, jprim!(int)(Math.round(size / 2.0)));
            dot[4] = (jstring_equals("Square", shape) ? 4 : (jstring_equals("Triangle", shape) ? 3 : (jstring_equals("Star", shape) ? 10 : (jstring_equals("Diamond", shape) ? 8 : 0))));
            dot[5] = jdoubleToInt(this.angle) + ((rotateMarker ? layer.gdObject.Angle() : 0));
        }
    }
    

    void finish()
    {
        this.count = this.used;
    }
    

    private void line(int x1, int y1, int x2, int y2, int rgb)
    {
        int length = Math.max(1, Math.max(Math.abs(x2 - x1), Math.abs(y2 - y1)));
        for (int i = 0; i <= length; i++) {
            int x = x1 + Math.round(cast(float) ((x2 - x1)) * cast(float) (i) / cast(float) (length));
            int y = y1 + Math.round(cast(float) ((y2 - y1)) * cast(float) (i) / cast(float) (length));
            if (x >= 0 && x < this.width_jfield && y >= 0 && y < this.height_jfield) {
                this.pixels[y * this.width_jfield + x] = cast(int) 0xff000000 | rgb;
            }
        }
    }
    

    void paint(Graphics graphics, int left, int top)
    {
        if (this.width_jfield <= 0 || this.height_jfield <= 0) {
            return;
        }
        if (cast(int) this.pixels.length != this.width_jfield * this.height_jfield) {
            this.pixels = jnewArray!(int[])(this.width_jfield * this.height_jfield);
        } else {
            Arrays.fill(this.pixels, 0);
        }
        int cx = this.width_jfield / 2;
        int cy = this.height_jfield / 2;
        if (this.speed != 0.0) {
            this.line(cx, cy, cx + jdoubleToInt((this.radiusX * Math.cos(Math.toRadians(this.sweep)))), cy + jdoubleToInt((this.radiusY * Math.sin(Math.toRadians(this.sweep)))), 0x55bb99);
        }
        for (int i = 0; i < this.count; i++) {
            int[] dot = jarrayOf!(int[])(this.dots.get(i));
            int x = cx + dot[0];
            int y = cy + dot[1];
            int r = dot[3];
            if (dot[4] == 0 || dot[4] == 4) {
                for (int row = -r; row <= r; row++) {
                    int extent = (dot[4] == 4 ? r : jdoubleToInt(Math.sqrt(r * r - row * row)));
                    this.line(x - extent, y + row, x + extent, y + row, dot[2]);
                }
            } else {
                int sides = (dot[4] == 8 ? 4 : dot[4]);
                int previousX = x;
                int previousY = y;
                for (int point = 0; point <= sides; point++) {
                    double angle = Math.toRadians(cast(double) (dot[5]) + cast(double) (point) * 360.0 / cast(double) (sides));
                    int radius = (sides == 10 && point % 2 == 1 ? r / 2 : r);
                    int nextX = x + jprim!(int)(Math.round(cast(double) (radius) * Math.cos(angle)));
                    int nextY = y + jprim!(int)(Math.round(cast(double) (radius) * Math.sin(angle)));
                    if (point > 0) {
                        this.line(previousX, previousY, nextX, nextY, dot[2]);
                    }
                    previousX = nextX;
                    previousY = nextY;
                }
            }
        }
        graphics.drawRGB(this.pixels, 0, this.width_jfield, left, top, this.width_jfield, this.height_jfield, true);
    }
}

