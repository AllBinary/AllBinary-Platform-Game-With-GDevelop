/* Generated Code Do Not Modify */
package org.allbinary.game.layer;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;

/** Grid and map buttons use the authored tile order, including snake layouts. */
@groovy.transform.CompileStatic
public final class GDLevelSelector {
    public static final GDLevelSelector NONE = new GDLevelSelector();

    private final int[] positions;

    private final int total;

    private final int slots;

    private final Image[] atlas;

    private final boolean showStars;

    private Object[] stars = new Object[0];

    public int unlocked;

    public int chosen;

    public int page;

    private GDLevelSelector() {
        this.@positions = new int[0];
        this.@total = 0;
        this.@slots = 0;
        this.@atlas = new Image[0];
        this.@showStars = false;
    }

    public GDLevelSelector(final String resource, final int count, final int available, final boolean showStars, final int[] positions) throws Exception {
        this.@positions = positions;
        this.@total = count;
        this.@unlocked = available;
        this.@slots = Math.divideExact(positions.length, 2) - 3;
        this.@showStars = showStars;
        this.@atlas = new Image[] {GDWorldImage.load(resource)};
    }

    public void setStars(final Object[] values) {
        this.@stars = values;
    }

    public void goToLevel(final int level) {
        if (this.slots > 0) {
            this.@page = Math.divideExact(Math.max(0, Math.min(level, this.total) - 1), this.slots);
        }
    }

    public void click(final int x, final int y) {
        for (int i = 0; i < this.slots + 2; i++) {
            final int dx = x - this.positions[i * 2];
            final int dy = y - this.positions[i * 2 + 1];
            final int size = i < this.slots ? 96 : 64;
            if (dx < 0 || dy < 0 || dx >= size || dy >= size) {
                continue;
            }
            if (i == this.slots) {
                this.@page = Math.max(0, this.page - 1);
            } else if (i > this.slots) {
                if ((this.page + 1) * this.slots < this.total) {
                    this.page++;
                }
            } else {
                final int level = this.page * this.slots + i + 1;
                if (level <= this.unlocked && level <= this.total) {
                    this.@chosen = level;
                }
            }
            return;
        }
    }

    private void region(final Graphics graphics, final int index, final int width, final int height, final int x, final int y) {
        graphics.drawRegion(this.atlas[0], index % 10 * 96, Math.divideExact(index, 10) * 96, width, height, 0, x, y, Graphics.TOP | Graphics.LEFT);
    }

    public void paint(final Graphics graphics, final int x, final int y) {
        for (int i = 0; i < this.slots; i++) {
            final int level = this.page * this.slots + i + 1;
            if (level > this.total) {
                break;
            }
            final int left = x + this.positions[2 * i];
            final int top = y + this.positions[2 * i + 1];
            this.region(graphics, level <= this.unlocked ? level : 0, 96, 96, left, top);
            if (this.showStars) {
                final int score = level <= this.stars.length && this.stars[level - 1] instanceof Number ? (((Number) this.stars[level - 1])).intValue() : 0;
                this.region(graphics, this.total + 1 + Math.max(0, Math.min(3, score)), 91, 35, left + 2, top + 98);
            }
        }
        if (this.total > this.slots) {
            this.region(graphics, this.total + 7 + this.page, 96, 40, x + this.positions[this.positions.length - 2], y + this.positions[this.positions.length - 1]);
            for (int i = 0; i < 2; i++) {
                final int offset = 2 * (this.slots + i);
                this.region(graphics, this.total + 5 + i, 64, 64, x + this.positions[offset], y + this.positions[offset + 1]);
            }
        }
    }

}


