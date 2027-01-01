/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;

/** Selection and hit areas for a sprite-backed GDevelop title menu. */
@groovy.transform.CompileStatic
public final class GDTitleMenu {
    public static final GDTitleMenu EMPTY = new GDTitleMenu(false, false, new String[0], new int[0]);

    private final boolean horizontal;

    private final boolean keyboard;

    private final String[] names;

    private final boolean[] disabled;

    private final int[] bounds;

    private int selected;

    private String clicked = '';

    private long lastFrame = -1;

    private boolean focused;

    private boolean initialized;

    private boolean initialVisibility;

    public GDTitleMenu(final boolean horizontal, final boolean keyboard, final String[] names, final int[] bounds) {
        this.@horizontal = horizontal;
        this.@keyboard = keyboard;
        this.@names = names;
        this.@disabled = new boolean[names.length];
        this.@bounds = bounds;
    }

    public String clicked() {
        return this.clicked;
    }

    private void move(final int step) {
        for (int i = 0; i < this.names.length; i++) {
            this.@selected = (this.selected + step + this.names.length) % this.names.length;
            if (!this.disabled[this.selected]) {
                break;
            }
        }
    }

    @groovy.transform.PackageScope void enable(final String name, final boolean enabled) {
        for (int i = 0; i < this.names.length; i++) {
            if (this.names[i].equals(name)) {
                this.disabled[i] = !enabled;
                if (!enabled && this.selected == i) {
                    this.move(1);
                }
            }
        }
    }

    @groovy.transform.PackageScope void show(final GDGameLayer layer, final boolean visible) {
        if (!this.initialized) {
            this.@initialVisibility = visible;
            this.@initialized = true;
        }
        layer.setVisible(visible);
        this.@clicked = '';
        this.@focused = false;
        this.@selected = 0;
        if (this.disabled.length > 0 && this.disabled[0]) {
            this.move(1);
        }
    }

    public void reset(final GDGameLayer layer) {
        this.@lastFrame = -1;
        for (int i = 0; i < this.disabled.length; i++) {
            this.disabled[i] = false;
        }
        this.show(layer, this.initialVisibility);
    }

    @groovy.transform.PackageScope boolean input(final GDInstructionState state, final GDGameLayer layer) {
        if (!layer.isVisible() || this.names.length == 0) {
            return false;
        }
        if (this.lastFrame == state.frameIndex()) {
            return !this.clicked.isEmpty();
        }
        this.@lastFrame = state.frameIndex();
        this.@clicked = '';
        final int hit = state.titleHit(layer, this.bounds);
        if (hit >= 0 && !this.disabled[hit]) {
            this.@selected = hit;
            this.@focused = true;
            this.@clicked = this.names[hit];
        } else if (this.keyboard) {
            final boolean next = state.justPressed(this.horizontal ? 'Right' : 'Down') || state.justPressed(this.horizontal ? 'd' : 's');
            final boolean previous = state.justPressed(this.horizontal ? 'Left' : 'Up') || state.justPressed(this.horizontal ? 'a' : 'w');
            if (next || previous) {
                this.move(next ? 1 : -1);
                this.@focused = true;
            }
            if (!this.disabled[this.selected] && (state.justPressed('Return') || state.justPressed('Space'))) {
                this.@clicked = this.names[this.selected];
            }
        }
        return !this.clicked.isEmpty();
    }

    public void paint(final Graphics graphics, final int x, final int y) {
        for (int i = 0; i < this.names.length; i++) {
            final int index = 2 + 4 * i;
            final int left = x + this.bounds[index];
            final int top = y + this.bounds[index + 1];
            final int width = this.bounds[index + 2];
            final int height = this.bounds[index + 3];
            if (this.disabled[i]) {
                graphics.setColor(0x393939);
                for (int row = 0; row < height; row += 3) {
                    graphics.fillRect(left, top + row, width, 1);
                }
            } else if (this.focused && i == this.selected) {
                graphics.setColor(0xffffff);
                graphics.drawRect(left - 2, top - 2, width + 3, height + 3);
            }
        }
    }

}


