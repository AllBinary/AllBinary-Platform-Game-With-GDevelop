// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Projects live layer positions into a fixed map or a player-relative radar. 
class GDMinimap : JObjectBase
{
    ArrayList@ dots_GDMinimap;
    int[]@ pixels_GDMinimap;
    int used_GDMinimap;
    int count_GDMinimap;
    int width_GDMinimap;
    int height_GDMinimap;
    int shiftX_GDMinimap;
    int shiftY_GDMinimap;
    bool follow_GDMinimap;
    bool round_GDMinimap;
    bool rotate_GDMinimap;
    double sweep_GDMinimap;
    double speed_GDMinimap;
    double focusX_GDMinimap;
    double focusY_GDMinimap;
    double angle_GDMinimap;
    double radiusX_GDMinimap;
    double radiusY_GDMinimap;
    double scaleX_GDMinimap;
    double scaleY_GDMinimap;

    // Java field initializers run after the super constructor
    void jfields_GDMinimap()
    {
    @this.dots_GDMinimap = ArrayList().jinit_ArrayList();
    @this.pixels_GDMinimap = array<int>(0);
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    }

    GDMinimap@ jinit_GDMinimap()
    {
        this.jfields_GDMinimap();
        return this;
    }
    

    void begin(GDGameLayer@ map, bool follow, bool round, bool rotate, double padding, double range, double speed, double left, double top, double areaWidth, double areaHeight, int shiftX, int shiftY, int64 elapsed)
    {
        this.used_GDMinimap = 0;
        this.width_GDMinimap = map.gdObject.width_GDMinimap;
        this.height_GDMinimap = map.gdObject.height_GDMinimap;
        this.shiftX_GDMinimap = shiftX;
        this.shiftY_GDMinimap = shiftY;
        this.follow_GDMinimap = follow;
        this.round_GDMinimap = round;
        this.rotate_GDMinimap = rotate;
        this.speed_GDMinimap = speed;
        this.sweep_GDMinimap = (this.sweep_GDMinimap + double(elapsed) * speed * (4611686018427388.0 / 1125899906842624.0 / 4096.0)) % 360.0;
        this.focusX_GDMinimap = left + areaWidth / 2.0;
        this.focusY_GDMinimap = top + areaHeight / 2.0;
        this.angle_GDMinimap = 0.0;
        this.radiusX_GDMinimap = Math::max(1, double(this.width_GDMinimap) / 2.0 - padding);
        this.radiusY_GDMinimap = Math::max(1, double(this.height_GDMinimap) / 2.0 - padding);
        this.scaleX_GDMinimap = this.radiusX_GDMinimap / Math::max(1, (follow ? range : areaWidth / 2.0));
        this.scaleY_GDMinimap = this.radiusY_GDMinimap / Math::max(1, (follow ? range : areaHeight / 2.0));
    }
    

    void focus(BasicArrayList@ candidates)
    {
        if (!this.follow_GDMinimap || candidates.size() == 0) {
            return;
        }
        GDGameLayer@ target = cast<GDGameLayer>(candidates.get(0));
        this.focusX_GDMinimap = double(target.gdObject.CenterX() + this.shiftX_GDMinimap - target.viewOriginX);
        this.focusY_GDMinimap = double(target.gdObject.CenterY() + this.shiftY_GDMinimap - target.viewOriginY);
        if (this.rotate_GDMinimap) {
            this.angle_GDMinimap = double(-int(target.gdObject.Angle()));
        }
    }
    

    void mark(BasicArrayList@ layers, string color, string shape, double size, bool edge, bool rotateMarker)
    {
        int rgb = GDRichText::rgb(color);
        double cos = Math::cos(Math::toRadians(this.angle_GDMinimap));
        double sin = Math::sin(Math::toRadians(this.angle_GDMinimap));
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer@ layer = cast<GDGameLayer>(layers.get(i));
            if (layer.isDestroyed()) {
                continue;
            }
            double dx = double(layer.gdObject.CenterX() + this.shiftX_GDMinimap - layer.viewOriginX) - this.focusX_GDMinimap;
            double dy = double(layer.gdObject.CenterY() + this.shiftY_GDMinimap - layer.viewOriginY) - this.focusY_GDMinimap;
            double x = (dx * cos - dy * sin) * this.scaleX_GDMinimap;
            double y = (dy * cos + dx * sin) * this.scaleY_GDMinimap;
            int jo1; double distance = (this.round_GDMinimap ? Math::hypot((this.radiusX_GDMinimap == 0 ? jdiv(this.radiusX_GDMinimap, x) : x / this.radiusX_GDMinimap), (this.radiusY_GDMinimap == 0 ? jdiv(this.radiusY_GDMinimap, y) : y / this.radiusY_GDMinimap)) : (((jo1 = Math::abs((this.radiusX_GDMinimap == 0 ? jdiv(this.radiusX_GDMinimap, x) : x / this.radiusX_GDMinimap))) == jo1 || true) ? Math::max(jo1, Math::abs((this.radiusY_GDMinimap == 0 ? jdiv(this.radiusY_GDMinimap, y) : y / this.radiusY_GDMinimap))) : Math::max(jo1, Math::abs((this.radiusY_GDMinimap == 0 ? jdiv(this.radiusY_GDMinimap, y) : y / this.radiusY_GDMinimap)))));
            if (1.0 < distance) {
                if (!edge) {
                    continue;
                }
                x = (distance == 0 ? jdiv(distance, x) : x / distance);
                y = (distance == 0 ? jdiv(distance, y) : y / distance);
            }
            if (this.used_GDMinimap == this.dots_GDMinimap.size()) {
                this.dots_GDMinimap.add(jbox(array<int>(6)));
            }
            int[]@ dot = jarrayOf_Int(this.dots_GDMinimap.get(this.used_GDMinimap++));
            dot[0] = int(Math::round(x));
            dot[1] = int(Math::round(y));
            dot[2] = rgb;
            dot[3] = Math::max(1, int(Math::round(size / 2.0)));
            dot[4] = (("Square" == shape) ? 4 : (("Triangle" == shape) ? 3 : (("Star" == shape) ? 10 : (("Diamond" == shape) ? 8 : 0))));
            dot[5] = int(jdoubleToInt(this.angle_GDMinimap)) + ((rotateMarker ? layer.gdObject.Angle() : 0));
        }
    }
    

    void finish()
    {
        this.count_GDMinimap = this.used_GDMinimap;
    }
    

    void line(int x1, int y1, int x2, int y2, int rgb)
    {
        auto jo2 = Math::abs(x2 - x1); int length = Math::max(1, Math::max(jo2, Math::abs(y2 - y1)));
        for (int i = 0; i <= length; i++) {
            int x = x1 + Math::round((float(length) == 0 ? jdiv(float(length), float((x2 - x1)) * float(i)) : float((x2 - x1)) * float(i) / float(length)));
            int y = y1 + Math::round((float(length) == 0 ? jdiv(float(length), float((y2 - y1)) * float(i)) : float((y2 - y1)) * float(i) / float(length)));
            if (x >= 0 && x < this.width_GDMinimap && y >= 0 && y < this.height_GDMinimap) {
                this.pixels_GDMinimap[y * this.width_GDMinimap + x] = int(0xff000000) | rgb;
            }
        }
    }
    

    void paint(Graphics@ graphics, int left, int top)
    {
        if (this.width_GDMinimap <= 0 || this.height_GDMinimap <= 0) {
            return;
        }
        if (int(this.pixels_GDMinimap.length()) != this.width_GDMinimap * this.height_GDMinimap) {
            @this.pixels_GDMinimap = array<int>(this.width_GDMinimap * this.height_GDMinimap);
        } else {
            Arrays::fill(this.pixels_GDMinimap, 0);
        }
        int cx = this.width_GDMinimap / 2;
        int cy = this.height_GDMinimap / 2;
        if (this.speed_GDMinimap != 0.0) {
            auto jo3 = cx + int(jdoubleToInt((this.radiusX_GDMinimap * Math::cos(Math::toRadians(this.sweep_GDMinimap))))); this.line(cx, cy, jo3, cy + int(jdoubleToInt((this.radiusY_GDMinimap * Math::sin(Math::toRadians(this.sweep_GDMinimap))))), int(0x55bb99));
        }
        for (int i = 0; i < this.count_GDMinimap; i++) {
            int[]@ dot = jarrayOf_Int(this.dots_GDMinimap.get(i));
            int x = cx + dot[0];
            int y = cy + dot[1];
            int r = dot[3];
            if (dot[4] == 0 || dot[4] == 4) {
                for (int row = -r; row <= r; row++) {
                    int extent = (dot[4] == 4 ? r : int(jdoubleToInt(Math::sqrt(r * r - row * row))));
                    this.line(x - extent, y + row, x + extent, y + row, dot[2]);
                }
            } else {
                int sides = (dot[4] == 8 ? 4 : dot[4]);
                int previousX = x;
                int previousY = y;
                for (int point = 0; point <= sides; point++) {
                    double angle = Math::toRadians(double(dot[5]) + (double(sides) == 0 ? jdiv(double(sides), double(point) * 360.0) : double(point) * 360.0 / double(sides)));
                    int radius = (sides == 10 && point % 2 == 1 ? r / 2 : r);
                    int nextX = x + int(Math::round(double(radius) * Math::cos(angle)));
                    int nextY = y + int(Math::round(double(radius) * Math::sin(angle)));
                    if (point > 0) {
                        this.line(previousX, previousY, nextX, nextY, dot[2]);
                    }
                    previousX = nextX;
                    previousY = nextY;
                }
            }
        }
        graphics.drawRGB(this.pixels_GDMinimap, 0, this.width_GDMinimap, left, top, this.width_GDMinimap, this.height_GDMinimap, true);
    }
}

namespace GDMinimap
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NONE = GDMinimap().jinit_GDMinimap();
    }

    GDMinimap@ jcell_NONE;
    GDMinimap@ get_NONE() property { jclinit(); return jcell_NONE; }
    void set_NONE(GDMinimap@ value) property { jclinit(); @jcell_NONE = value; }
}

