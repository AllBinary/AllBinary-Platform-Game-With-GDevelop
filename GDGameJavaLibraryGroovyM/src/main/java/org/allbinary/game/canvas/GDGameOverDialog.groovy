/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;

/** Score and retry controls for the GameOverDialog extension. */
@groovy.transform.CompileStatic
public final class GDGameOverDialog {
    public static final GDGameOverDialog EMPTY = new GDGameOverDialog('', '', '', 0, new int[0]);

    private final String header;

    private final String highScore;

    private final String retry;

    private final int maximum;

    private final int[] bounds;

    private boolean ready;

    private String scoreLabel = '';

    private String challenge = '';

    public GDGameOverDialog(final String header, final String highScore, final String retry, final int maximum, final int[] bounds) {
        this.@header = header;
        this.@highScore = highScore;
        this.@retry = retry;
        this.@maximum = maximum;
        this.@bounds = bounds;
    }

    public void reset() {
        this.@ready = false;
    }

    @groovy.transform.PackageScope void setScore(final int score) {
        this.@scoreLabel = 'You got ' + score + ' points!';
        this.@challenge = score < this.maximum ? 'Can you get ' + this.maximum + ' points?' : this.highScore;
        this.@ready = true;
    }

    @groovy.transform.PackageScope boolean retryClicked(final GDInstructionState state, final GDGameLayer layer) {
        return this.ready && layer.isVisible() && state.titleHit(layer, this.bounds) == 0;
    }

    public void paint(final Graphics graphics, final int x, final int y, final int width, final int height) {
        if (!this.ready || width <= 0 || height <= 0 || this.bounds[0] <= 0 || this.bounds[1] <= 0) {
            return;
        }
        final Font font = graphics.getFont();
        final int color = graphics.getColor();
        try {
            final int center = x + Math.divideExact(width, 2);
            GDSettingsDialog.box(graphics, x, y, width, height, 0x20213b);
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(12, Math.divideExact(height, 11))));
            GDSettingsDialog.center(graphics, this.header, center, y + Math.divideExact(height, 4));
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, Math.max(10, Math.divideExact(height, 16))));
            GDSettingsDialog.center(graphics, this.scoreLabel, center, y + Math.divideExact(height * 2, 5));
            GDSettingsDialog.center(graphics, this.challenge, center, y + Math.divideExact(height * 3, 5));
            final int left = x + Math.divideExact(this.bounds[2] * width, this.bounds[0]);
            final int top = y + Math.divideExact(this.bounds[3] * height, this.bounds[1]);
            final int w = Math.divideExact(this.bounds[4] * width, this.bounds[0]);
            final int h = Math.divideExact(this.bounds[5] * height, this.bounds[1]);
            GDSettingsDialog.box(graphics, left, top, w, h, 0x783ac2);
            GDSettingsDialog.center(graphics, this.retry, left + Math.divideExact(w, 2), top + Math.divideExact(h, 2));
        } finally {
            graphics.setFont(font);
            graphics.setColor(color);
        }
    }

}


