/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.Arrays;
import javax.microedition.lcdui.Graphics;

/** The FlashTransitionPainter object paints in camera space even if its origin is off screen. */
@groovy.transform.CompileStatic
public final class GDFlashTransition {
    public static final GDFlashTransition[] NONE = new GDFlashTransition[0];

    private final GDInstructionState clock;

    private final long start;

    private final long duration;

    private final int color;

    private final int opacity;

    private final String type;

    private final String direction;

    private int[] row = new int[0];

    GDFlashTransition(final GDInstructionState clock, final int color, final double seconds, final String type, final String direction, final int opacity) {
        this.@clock = clock;
        this.@start = clock.sceneTime();
        this.@duration = Math.max(0L, Math.round(seconds * 1000));
        this.@color = color & 0xffffff;
        this.@opacity = opacity <= 0 ? 255 : Math.min(255, opacity);
        this.@type = type.isEmpty() ? 'Flash' : type;
        this.@direction = direction;
    }

    @groovy.transform.PackageScope boolean ended() {
        return this.clock.sceneTime() - this.start >= this.duration;
    }

    @groovy.transform.PackageScope double progress() {
        final long elapsed = Math.max(0L, this.clock.sceneTime() - this.start);
        final double t = this.duration == 0 ? 1 : Math.min(1.0d, ((double) elapsed) / this.duration);
        if (this.direction.equals('Backward')) {
            return 1 - t;
        }
        if (this.direction.equals('Both')) {
            return Math.min(2 * t, 2 * (1 - t));
        }
        return t;
    }

    public void paint(final Graphics graphics) {
        final double progress = this.progress();
        if (progress <= 0) {
            return;
        }
        final int left = graphics.getClipX();
        final int top = graphics.getClipY();
        final int width = graphics.getClipWidth();
        final int height = graphics.getClipHeight();
        if (width <= 0 || height <= 0) {
            return;
        }
        final int alpha = this.type.equals('Flash') ? ((int) Math.round(progress * this.opacity)) : this.opacity;
        if (alpha == 0) {
            return;
        }
        final int w = this.type.equals('Horizontal') ? ((int) Math.round(progress * width)) : width;
        final int h = this.type.equals('Vertical') ? ((int) Math.round(progress * height)) : height;
        if (w == 0 || h == 0) {
            return;
        }
        final boolean circle = this.type.equals('Circular') && progress < 1;
        final int radius = ((int) Math.ceil((Math.hypot(width, height) * 0.5d + 1) * progress));
        if (alpha == 255) {
            final int original = graphics.getColor();
            try {
                graphics.setColor(((int) 0xff000000L) | this.color);
                if (circle) {
                    graphics.fillArc(left + Math.divideExact(width, 2) - radius, top + Math.divideExact(height, 2) - radius, radius * 2, radius * 2, 0, 360);
                } else {
                    graphics.fillRect(left, top, w, h);
                }
            } finally {
                graphics.setColor(original);
            }
            return;
        }
        if (this.row.length < w) {
            this.@row = new int[w];
        }
        Arrays.fill(this.row, (alpha << 24) | this.color);
        for (int y = 0; y < h; y++) {
            int inset = 0;
            if (circle) {
                final int dy = y - Math.divideExact(height, 2);
                if (Math.abs(dy) >= radius) {
                    continue;
                }
                final int half = ((int) Math.sqrt(((double) radius) * radius - ((double) dy) * dy));
                inset = Math.max(0, Math.divideExact(width, 2) - half);
            }
            graphics.drawRGB(this.row, 0, w, left + inset, top + y, w - 2 * inset, 1, true);
        }
    }

}


