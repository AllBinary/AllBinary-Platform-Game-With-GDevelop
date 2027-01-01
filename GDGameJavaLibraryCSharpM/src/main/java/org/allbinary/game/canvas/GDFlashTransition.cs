// Generated Code Do Not Modify

using System;
using System.Linq;
using Arrays = java.util.Arrays;
using Graphics = javax.microedition.lcdui.Graphics;

namespace org.allbinary.game.canvas;

// The FlashTransitionPainter object paints in camera space even if its origin is off screen. 
public class GDFlashTransition
{
    public static readonly GDFlashTransition[] NONE = new GDFlashTransition[0];
    private readonly GDInstructionState clock;
    private readonly long start;
    private readonly long duration;
    private readonly int color;
    private readonly int opacity;
    private readonly string type;
    private readonly string direction;
    private int[] row = new int[0];
    public GDFlashTransition(GDInstructionState clock, int color, double seconds, string type, string direction, int opacity)
    {
        this.clock = clock;
        this.start = clock.sceneTime();
        this.duration = Math.Max(0L, global::java.lang.JavaMath.round(seconds * 1000.0));
        this.color = color & 0xffffff;
        this.opacity = (opacity <= 0 ? 255 : Math.Min(255, opacity));
        this.type = ((type.Length == 0) ? "Flash" : type);
        this.direction = direction;
    }

    public virtual bool ended()
    {
        return this.clock.sceneTime() - this.start >= this.duration;
    }

    public virtual double progress()
    {
        long elapsed = Math.Max(0L, this.clock.sceneTime() - this.start);
        double t = (this.duration == 0L ? 1 : Math.Min(1.0, ((double) elapsed) / ((double) this.duration)));
        if (this.direction.Equals("Backward")) {
            return 1.0 - t;
        }
        if (this.direction.Equals("Both")) {
            return Math.Min(2.0 * t, 2.0 * (1.0 - t));
        }
        return t;
    }

    public virtual void paint(Graphics graphics)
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
        int alpha = (this.type.Equals("Flash") ? ((int) global::java.lang.JavaMath.round(progress * ((double) this.opacity))) : this.opacity);
        if (alpha == 0) {
            return;
        }
        int w = (this.type.Equals("Horizontal") ? ((int) global::java.lang.JavaMath.round(progress * ((double) width))) : width);
        int h = (this.type.Equals("Vertical") ? ((int) global::java.lang.JavaMath.round(progress * ((double) height))) : height);
        if (w == 0 || h == 0) {
            return;
        }
        bool circle = this.type.Equals("Circular") && progress < 1.0;
        int radius = ((int) Math.Ceiling((global::java.lang.JavaMath.hypot(width, height) * 0.5 + 1) * progress));
        if (alpha == 255) {
            int original = graphics.getColor();
            try {
                graphics.setColor(unchecked((int) 0xff000000) | this.color);
                if (circle) {
                    graphics.fillArc(left + width / 2 - radius, top + height / 2 - radius, radius * 2, radius * 2, 0, 360);
                } else {
                    graphics.fillRect(left, top, w, h);
                }
            } finally {
                graphics.setColor(original);
            }
            return;
        }
        if (this.row.Length < w) {
            this.row = new int[w];
        }
        Arrays.fill(this.row, (alpha << 24) | this.color);
        for (int y = 0; y < h; y++) {
            int inset = 0;
            if (circle) {
                int dy = y - height / 2;
                if (JavaOps.abs(dy) >= radius) {
                    continue;
                }
                int half = ((int) Math.Sqrt(((double) radius) * ((double) radius) - ((double) dy) * ((double) dy)));
                inset = Math.Max(0, width / 2 - half);
            }
            graphics.drawRGB(this.row, 0, w, left + inset, top + y, w - 2 * inset, 1, true);
        }
    }

}

