// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// The FlashTransitionPainter object paints in camera space even if its origin is off screen. 
class GDFlashTransition : JObjectBase
{
    GDInstructionState@ clock_GDFlashTransition;
    int64 start_GDFlashTransition;
    int64 duration_GDFlashTransition;
    int color_GDFlashTransition;
    int opacity_GDFlashTransition;
    string type_GDFlashTransition;
    string direction_GDFlashTransition;
    int[]@ row_GDFlashTransition;

    // Java field initializers run after the super constructor
    void jfields_GDFlashTransition()
    {
    
    
    
    
    
    
    
    @this.row_GDFlashTransition = array<int>(0);
    }
    

    GDFlashTransition@ jinit_GDFlashTransition(GDInstructionState@ clock, int color, double seconds, string type, string direction, int opacity)
    {
        this.jfields_GDFlashTransition();
        @this.clock_GDFlashTransition = clock;
        this.start_GDFlashTransition = clock.sceneTime();
        this.duration_GDFlashTransition = Math::max(int64(0), Math::round(seconds * 1000.0));
        this.color_GDFlashTransition = color & int(0xffffff);
        this.opacity_GDFlashTransition = (opacity <= 0 ? 255 : Math::min(255, opacity));
        this.type_GDFlashTransition = (type.isEmpty() ? "Flash" : type);
        this.direction_GDFlashTransition = direction;
        return this;
    }
    

    bool ended()
    {
        return this.clock_GDFlashTransition.sceneTime() - this.start_GDFlashTransition >= this.duration_GDFlashTransition;
    }
    

    double progress()
    {
        int64 elapsed = Math::max(int64(0), this.clock_GDFlashTransition.sceneTime() - this.start_GDFlashTransition);
        double t = (this.duration_GDFlashTransition == 0 ? 1 : Math::min(1.0, (double(this.duration_GDFlashTransition) == 0 ? jdiv(double(this.duration_GDFlashTransition), double(elapsed)) : double(elapsed) / double(this.duration_GDFlashTransition))));
        if ((this.direction_GDFlashTransition == "Backward")) {
            return 1.0 - t;
        }
        if ((this.direction_GDFlashTransition == "Both")) {
            return Math::min(2.0 * t, 2.0 * (1.0 - t));
        }
        return t;
    }
    

    void paint(Graphics@ graphics)
    {
        double progress = this.progress();
        if (progress <= 0.0) {
            return;
        }
        int left = graphics.getClipX();
        int top = graphics.getClipY();
        int width = graphics.getClipWidth();
        int height = graphics.getClipHeight();
        if (width <= 0 || height <= 0) {
            return;
        }
        int alpha = ((this.type_GDFlashTransition == "Flash") ? int(Math::round(progress * double(this.opacity_GDFlashTransition))) : this.opacity_GDFlashTransition);
        if (alpha == 0) {
            return;
        }
        int w = ((this.type_GDFlashTransition == "Horizontal") ? int(Math::round(progress * double(width))) : width);
        int h = ((this.type_GDFlashTransition == "Vertical") ? int(Math::round(progress * double(height))) : height);
        if (w == 0 || h == 0) {
            return;
        }
        bool circle = (this.type_GDFlashTransition == "Circular") && progress < 1.0;
        int radius = int(jdoubleToInt(Math::ceil((Math::hypot(width, height) * 0.5 + 1.0) * progress)));
        if (alpha == 255) {
            int original = graphics.getColor();
            {
                Throwable@ jfinally0;
                try {
                graphics.setColor(int(0xff000000) | this.color_GDFlashTransition);
                if (circle) {
                    graphics.fillArc(left + width / 2 - radius, top + height / 2 - radius, radius * 2, radius * 2, 0, 360);
                } else {
                    graphics.fillRect(left, top, w, h);
                }
                } catch {
                    @jfinally0 = jcatch();
                }
                graphics.setColor(original);
                if (jfinally0 !is null) { jthrow(jfinally0); }
            }
            return;
        }
        if (int(this.row_GDFlashTransition.length()) < w) {
            @this.row_GDFlashTransition = array<int>(w);
        }
        Arrays::fill(this.row_GDFlashTransition, (alpha << 24) | this.color_GDFlashTransition);
        for (int y = 0; y < h; y++) {
            int inset = 0;
            if (circle) {
                int dy = y - height / 2;
                if (Math::abs(dy) >= radius) {
                    continue;
                }
                int half = int(jdoubleToInt(Math::sqrt(double(radius) * double(radius) - double(dy) * double(dy))));
                inset = Math::max(0, width / 2 - half);
            }
            graphics.drawRGB(this.row_GDFlashTransition, 0, w, left + inset, top + y, w - 2 * inset, 1, true);
        }
    }
}

namespace GDFlashTransition
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NONE = array<GDFlashTransition@>(0);
    }

    GDFlashTransition@[]@ jcell_NONE;
    GDFlashTransition@[]@ get_NONE() property { jclinit(); return jcell_NONE; }
    void set_NONE(GDFlashTransition@[]@ value) property { jclinit(); @jcell_NONE = value; }
}

