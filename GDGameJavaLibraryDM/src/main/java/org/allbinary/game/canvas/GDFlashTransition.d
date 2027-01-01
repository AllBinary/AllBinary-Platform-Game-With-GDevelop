// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDFlashTransition;

import jall;
static import java_util_Arrays;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_canvas_GDInstructionState;

//The FlashTransitionPainter object paints in camera space even if its origin is off screen.
final class GDFlashTransition : JObjectBase
{
    alias Arrays = java_util_Arrays.Arrays;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    private GDInstructionState clock; alias clock_jfield = clock;
    private long start; alias start_jfield = start;
    private long duration; alias duration_jfield = duration;
    private int color; alias color_jfield = color;
    private int opacity; alias opacity_jfield = opacity;
    private string type; alias type_jfield = type;
    private string direction; alias direction_jfield = direction;
    private int[] row; alias row_jfield = row;
    private static __gshared GDFlashTransition[] jcell_NONE;
    static ref GDFlashTransition[] NONE() { jclinit(); return jcell_NONE; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NONE = jnewArray!(GDFlashTransition[])(0);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDFlashTransition()
{
    this.row = jnewArray!(int[])(0);
}
    

    this(GDInstructionState clock, int color, double seconds, string type, string direction, int opacity)
    {
        this.jfields_GDFlashTransition();
        this.clock = clock;
        this.start = clock.sceneTime();
        this.duration = Math.max(0L, Math.round(seconds * 1000.0));
        this.color = color & 0xffffff;
        this.opacity = (opacity <= 0 ? 255 : Math.min(255, opacity));
        this.type = (jstring_isEmpty(type) ? "Flash" : type);
        this.direction = direction;
    }
    

    bool ended()
    {
        return this.clock.sceneTime() - this.start >= this.duration;
    }
    

    double progress()
    {
        long elapsed = Math.max(0L, this.clock.sceneTime() - this.start);
        double t = (this.duration == 0L ? 1 : Math.min(1.0, cast(double) (elapsed) / cast(double) (this.duration)));
        if (jstring_equals(this.direction, "Backward")) {
            return 1.0 - t;
        }
        if (jstring_equals(this.direction, "Both")) {
            return Math.min(2.0 * t, 2.0 * (1.0 - t));
        }
        return t;
    }
    

    void paint(Graphics graphics)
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
        int alpha = (jstring_equals(this.type, "Flash") ? jprim!(int)(Math.round(progress * cast(double) (this.opacity))) : this.opacity);
        if (alpha == 0) {
            return;
        }
        int w = (jstring_equals(this.type, "Horizontal") ? jprim!(int)(Math.round(progress * cast(double) (width))) : width);
        int h = (jstring_equals(this.type, "Vertical") ? jprim!(int)(Math.round(progress * cast(double) (height))) : height);
        if (w == 0 || h == 0) {
            return;
        }
        bool circle = jstring_equals(this.type, "Circular") && progress < 1.0;
        int radius = jdoubleToInt(Math.ceil((Math.hypot(width, height) * 0.5 + 1.0) * progress));
        if (alpha == 255) {
            int original = graphics.getColor();
            { bool jthrown0; void jfinally0() {
                graphics.setColor(original);
            }
            try {
                graphics.setColor(cast(int) 0xff000000 | this.color);
                if (circle) {
                    graphics.fillArc(left + width / 2 - radius, top + height / 2 - radius, radius * 2, radius * 2, 0, 360);
                } else {
                    graphics.fillRect(left, top, w, h);
                }
            } catch (Throwable jthrowable0) { jthrown0 = true; jfinally0(); throw jthrowable0; } finally { if (!jthrown0) { jfinally0(); } } }
            return;
        }
        if (cast(int) this.row.length < w) {
            this.row = jnewArray!(int[])(w);
        }
        Arrays.fill(this.row, (alpha << 24) | this.color);
        for (int y = 0; y < h; y++) {
            int inset = 0;
            if (circle) {
                int dy = y - height / 2;
                if (Math.abs(dy) >= radius) {
                    continue;
                }
                int half = jdoubleToInt(Math.sqrt(cast(double) (radius) * cast(double) (radius) - cast(double) (dy) * cast(double) (dy)));
                inset = Math.max(0, width / 2 - half);
            }
            graphics.drawRGB(this.row, 0, w, left + inset, top + y, w - 2 * inset, 1, true);
        }
    }
}

