// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Clockwise phase follows the four edge durations, with a movable origin. 
class GDRectanglePath : JObjectBase
{
    double left_GDRectanglePath;
    double right_GDRectanglePath;
    double top_GDRectanglePath;
    double bottom_GDRectanglePath;
    double horizontal_GDRectanglePath;
    double vertical_GDRectanglePath;
    double progress_GDRectanglePath;
    string easing_GDRectanglePath;
    int previousX_GDRectanglePath;
    int previousY_GDRectanglePath;
    bool clockwise_GDRectanglePath;

    // Java field initializers run after the super constructor
    void jfields_GDRectanglePath()
    {
    
    
    
    
    
    
    
    this.easing_GDRectanglePath = "";
    
    
    
    }
    

    GDRectanglePath@ jinit_GDRectanglePath()
    {
        this.jfields_GDRectanglePath();
        return this;
    }
    

    GDRectanglePath@ jinit_GDRectanglePath(GDGameLayer@ layer, double width, double height, double horizontal, double vertical, bool clockwise, string corner, string easing)
    {
        this.jfields_GDRectanglePath();
        this.previousX_GDRectanglePath = layer.getXP();
        this.previousY_GDRectanglePath = layer.getYP();
        this.left_GDRectanglePath = this.previousX_GDRectanglePath - ((String::contains(corner, "right") ? width : 0));
        this.top_GDRectanglePath = this.previousY_GDRectanglePath - ((String::startsWith(corner, "Bottom") ? height : 0));
        this.right_GDRectanglePath = this.left_GDRectanglePath + width;
        this.bottom_GDRectanglePath = this.top_GDRectanglePath + height;
        this.horizontal_GDRectanglePath = Math::max((4611686018427388.0 / 1125899906842624.0 / 4096.0), horizontal);
        this.vertical_GDRectanglePath = Math::max((4611686018427388.0 / 1125899906842624.0 / 4096.0), vertical);
        this.clockwise_GDRectanglePath = clockwise;
        this.easing_GDRectanglePath = easing;
        this.corner(corner);
        return this;
    }
    

    double duration()
    {
        return 2.0 * (this.horizontal_GDRectanglePath + this.vertical_GDRectanglePath);
    }
    

    void nearestCorner(double x, double y)
    {
        bool rightSide = Math::abs(this.right_GDRectanglePath - x) < Math::abs(this.left_GDRectanglePath - x);
        bool bottomSide = Math::abs(this.bottom_GDRectanglePath - y) < Math::abs(this.top_GDRectanglePath - y);
        if (bottomSide) {
            this.corner((rightSide ? "Bottom-right corner" : "Bottom-left corner"));
        } else {
            this.corner((rightSide ? "Top-right corner" : "Top-left corner"));
        }
    }
    

    void corner(string corner)
    {
        { string jswitch0 = corner; int jcase0 = -1;
        if (jswitch0 == "Top-right corner") { jcase0 = 0; } else if (jswitch0 == "Bottom-right corner") { jcase0 = 1; } else if (jswitch0 == "Bottom-left corner") { jcase0 = 2; }
        switch (jcase0) {
        case 0:
                this.progress_GDRectanglePath = jdiv(this.duration(), this.horizontal_GDRectanglePath);
                break;
        case 1:
                this.progress_GDRectanglePath = 0.5;
                break;
        case 2:
                this.progress_GDRectanglePath = 0.5 + jdiv(this.duration(), this.horizontal_GDRectanglePath);
                break;
        default:
                this.progress_GDRectanglePath = 0.0;
        } }
    }
    

    int edge()
    {
        double t = this.progress_GDRectanglePath * this.duration();
        if (t < this.horizontal_GDRectanglePath) {
            return 0;
        }
        if (t < this.horizontal_GDRectanglePath + this.vertical_GDRectanglePath) {
            return 1;
        }
        if (t < 2.0 * this.horizontal_GDRectanglePath + this.vertical_GDRectanglePath) {
            return 2;
        }
        return 3;
    }
    

    bool matches(string condition)
    {
        int edge = this.edge();
        int moving = (edge + ((this.clockwise_GDRectanglePath ? 0 : 2))) % 4;
        { string jswitch1 = condition; int jcase1 = -1;
        switch (int(jswitch1.length())) {
        case 17: if (jswitch1 == "IsMovingClockwise") { jcase1 = 0; } break;
        case 13: if (jswitch1 == "IsMovingRight") { jcase1 = 1; } break;
        case 12: if (jswitch1 == "IsMovingDown") { jcase1 = 2; } else if (jswitch1 == "IsMovingLeft") { jcase1 = 3; } break;
        case 10: if (jswitch1 == "IsMovingUp") { jcase1 = 4; } else if (jswitch1 == "IsOnBottom") { jcase1 = 7; } break;
        case 7: if (jswitch1 == "IsOnTop") { jcase1 = 5; } break;
        case 9: if (jswitch1 == "IsOnRight") { jcase1 = 6; } break;
        case 8: if (jswitch1 == "IsOnLeft") { jcase1 = 8; } break; }
        switch (jcase1) {
        case 0:
                return this.clockwise_GDRectanglePath;
        case 1:
                return moving == 0;
        case 2:
                return moving == 1;
        case 3:
                return moving == 2;
        case 4:
                return moving == 3;
        case 5:
                return edge == 0;
        case 6:
                return edge == 1;
        case 7:
                return edge == 2;
        case 8:
                return edge == 3;
        default:
                jthrow(IllegalArgumentException().jinit_IllegalArgumentException(condition));
        } }
        return false;
    }
    

    double value(string property)
    {
        { string jswitch2 = property; int jcase2 = -1;
        switch (int(jswitch2.length())) {
        case 22: if (jswitch2 == "HorizontalEdgeDuration") { jcase2 = 0; } break;
        case 20: if (jswitch2 == "VerticalEdgeDuration") { jcase2 = 1; } break;
        case 4: if (jswitch2 == "Left") { jcase2 = 2; } break;
        case 5: if (jswitch2 == "Right") { jcase2 = 3; } else if (jswitch2 == "Width") { jcase2 = 6; } break;
        case 3: if (jswitch2 == "Top") { jcase2 = 4; } break;
        case 6: if (jswitch2 == "Bottom") { jcase2 = 5; } else if (jswitch2 == "Height") { jcase2 = 7; } break;
        case 12: if (jswitch2 == "LoopDuration") { jcase2 = 8; } break;
        case 11: if (jswitch2 == "CurrentTime") { jcase2 = 9; } break; }
        switch (jcase2) {
        case 0:
                return this.horizontal_GDRectanglePath;
        case 1:
                return this.vertical_GDRectanglePath;
        case 2:
                return this.left_GDRectanglePath;
        case 3:
                return this.right_GDRectanglePath;
        case 4:
                return this.top_GDRectanglePath;
        case 5:
                return this.bottom_GDRectanglePath;
        case 6:
                return this.right_GDRectanglePath - this.left_GDRectanglePath;
        case 7:
                return this.bottom_GDRectanglePath - this.top_GDRectanglePath;
        case 8:
                return this.duration();
        case 9:
                return this.progress_GDRectanglePath * this.duration();
        default:
                jthrow(IllegalArgumentException().jinit_IllegalArgumentException(property));
        } }
        return 0.0;
    }
    

    void toggle()
    {
        this.clockwise_GDRectanglePath = !this.clockwise_GDRectanglePath;
    }
    

    void set(string property, double value)
    {
        { string jswitch3 = property; int jcase3 = -1;
        switch (int(jswitch3.length())) {
        case 7: if (jswitch3 == "SetLeft") { jcase3 = 0; } break;
        case 8: if (jswitch3 == "SetRight") { jcase3 = 1; } break;
        case 6: if (jswitch3 == "SetTop") { jcase3 = 2; } break;
        case 9: if (jswitch3 == "SetBottom") { jcase3 = 3; } break;
        case 25: if (jswitch3 == "SetHorizontalEdgeDuration") { jcase3 = 4; } break;
        case 23: if (jswitch3 == "SetVerticalEdgeDuration") { jcase3 = 5; } break; }
        switch (jcase3) {
        case 0:
                this.left_GDRectanglePath = value;
                break;
        case 1:
                this.right_GDRectanglePath = value;
                break;
        case 2:
                this.top_GDRectanglePath = value;
                break;
        case 3:
                this.bottom_GDRectanglePath = value;
                break;
        case 4:
                this.horizontal_GDRectanglePath = Math::max((4611686018427388.0 / 1125899906842624.0 / 4096.0), value);
                break;
        case 5:
                this.vertical_GDRectanglePath = Math::max((4611686018427388.0 / 1125899906842624.0 / 4096.0), value);
                break;
        default:
                jthrow(IllegalArgumentException().jinit_IllegalArgumentException(property));
        } }
    }
    

    double ease(double t)
    {
        if (("easeInOutSine" == this.easing_GDRectanglePath)) {
            return (1.0 - Math::cos(Math::PI * t)) * 0.5;
        }
        if (("easeInOutBack" == this.easing_GDRectanglePath)) {
            double s = 1.70158 * 1.525;
            double x = (t < 0.5 ? 2.0 * t : 2.0 * t - 2.0);
            return (t < 0.5 ? x * x * ((s + 1.0) * x - s) / 2.0 : (x * x * ((s + 1.0) * x + s) + 2.0) / 2.0);
        }
        if (("easeInOutQuad" == this.easing_GDRectanglePath)) {
            return (t < 0.5 ? 2.0 * t * t : 1.0 - 2.0 * (1.0 - t) * (1.0 - t));
        }
        return t;
    }
    

    void step(GDGameLayer@ layer, int64 millis)
    {
        if (this is GDRectanglePath::EMPTY) {
            return;
        }
        int dx = layer.getXP() - this.previousX_GDRectanglePath;
        int dy = layer.getYP() - this.previousY_GDRectanglePath;
        this.left_GDRectanglePath += double(dx);
        this.right_GDRectanglePath += double(dx);
        this.top_GDRectanglePath += double(dy);
        this.bottom_GDRectanglePath += double(dy);
        double time = this.duration() * this.progress_GDRectanglePath;
        int edge = this.edge();
        double x = this.left_GDRectanglePath;
        double y = this.top_GDRectanglePath;
        double width = this.right_GDRectanglePath - this.left_GDRectanglePath;
        double height = this.bottom_GDRectanglePath - this.top_GDRectanglePath;
        switch (edge) {
        case 0:
                x += width * this.ease((this.horizontal_GDRectanglePath == 0 ? jdiv(this.horizontal_GDRectanglePath, time) : time / this.horizontal_GDRectanglePath));
                break;
        case 1:
                x = this.right_GDRectanglePath;
                y += height * this.ease((this.vertical_GDRectanglePath == 0 ? jdiv(this.vertical_GDRectanglePath, (time - this.horizontal_GDRectanglePath)) : (time - this.horizontal_GDRectanglePath) / this.vertical_GDRectanglePath));
                break;
        case 2:
                y = this.bottom_GDRectanglePath;
                x = this.right_GDRectanglePath - width * this.ease((this.horizontal_GDRectanglePath == 0 ? jdiv(this.horizontal_GDRectanglePath, (time - this.horizontal_GDRectanglePath - this.vertical_GDRectanglePath)) : (time - this.horizontal_GDRectanglePath - this.vertical_GDRectanglePath) / this.horizontal_GDRectanglePath));
                break;
        case 3:
                y = this.bottom_GDRectanglePath - height * this.ease((this.vertical_GDRectanglePath == 0 ? jdiv(this.vertical_GDRectanglePath, (time - 2.0 * this.horizontal_GDRectanglePath - this.vertical_GDRectanglePath)) : (time - 2.0 * this.horizontal_GDRectanglePath - this.vertical_GDRectanglePath) / this.vertical_GDRectanglePath));
                break;
        default:
                jthrow(IllegalStateException().jinit_IllegalStateException());
        }
        this.previousX_GDRectanglePath = int(Math::round(x));
        this.previousY_GDRectanglePath = int(Math::round(y));
        layer.gdObject.setX(this.previousX_GDRectanglePath);
        layer.gdObject.setY(this.previousY_GDRectanglePath);
        layer.updatePosition();
        this.progress_GDRectanglePath += jdiv((1000.0 * this.duration()), double(int64(((this.clockwise_GDRectanglePath ? 1 : -1))) * millis));
        this.progress_GDRectanglePath -= Math::floor(this.progress_GDRectanglePath);
    }
}

namespace GDRectanglePath
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_EMPTY = GDRectanglePath().jinit_GDRectanglePath();
    }

    GDRectanglePath@ jcell_EMPTY;
    GDRectanglePath@ get_EMPTY() property { jclinit(); return jcell_EMPTY; }
    void set_EMPTY(GDRectanglePath@ value) property { jclinit(); @jcell_EMPTY = value; }
}

