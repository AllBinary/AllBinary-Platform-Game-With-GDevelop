/* Generated Code Do Not Modify */
package org.allbinary.game.layer;

import java.util.ArrayList;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;

/** Runtime for the standard AbilityBar slot list. Times are measured on the scene clock. */
@groovy.transform.CompileStatic
public final class GDAbilityBar {
    public static final GDAbilityBar EMPTY = new GDAbilityBar();

    private final ArrayList<Slot> slots = new ArrayList<>();

    private final ArrayList<String> icons = new ArrayList<>();

    private int startX;

    private int startY;

    private int stepX;

    private int stepY;

    private int size;

    private int width;

    private int height;

    private int stride;

    private int[] pixels = new int[0];

    private boolean useKeys;

    private long time;

    private static final class Slot {
        @groovy.transform.PackageScope String id = '';

        @groovy.transform.PackageScope String name = '';

        @groovy.transform.PackageScope String key = '';

        @groovy.transform.PackageScope int icon;

        @groovy.transform.PackageScope long interval;

        @groovy.transform.PackageScope long deadline;

        @groovy.transform.PackageScope int maximum;

        @groovy.transform.PackageScope int charges;

        @groovy.transform.PackageScope boolean locked;

        @groovy.transform.PackageScope boolean highlighted;

        @groovy.transform.PackageScope boolean triggered;

        @groovy.transform.PackageScope boolean held;

        @groovy.transform.PackageScope void reset() {
            this.@deadline = 0;
            this.@charges = this.maximum;
        }

        @groovy.transform.PackageScope void advance(final long now) {
            this.@triggered = false;
            if (this.deadline == 0 || this.deadline > now) {
                return;
            }
            if (this.maximum > 0 && this.charges < this.maximum) {
                this.charges++;
            }
            this.@deadline = this.charges < this.maximum ? now + this.interval : 0;
        }

        @groovy.transform.PackageScope void trigger(final long now) {
            if (this.locked || this.triggered || (this.maximum == 0 ? this.deadline > now : this.charges == 0)) {
                return;
            }
            if (this.maximum > 0) {
                this.charges--;
            }
            if (this.interval > 0 && this.deadline == 0) {
                this.@deadline = now + this.interval;
            }
            this.@triggered = true;
        }

    }

    private GDAbilityBar() {
    }

    public GDAbilityBar(final String atlas, final String names, final int width, final int height, final int x, final int y, final int size, final int spacing, final boolean vertical, final boolean keys) throws Exception {
        this.@width = width;
        this.@height = height;
        this.@startX = x;
        this.@startY = y;
        this.@size = size;
        this.@stepX = vertical ? 0 : size + spacing;
        this.@stepY = vertical ? size + spacing : 0;
        this.@useKeys = keys;
        for (final String icon : names.split(',')) {
            this.icons.add(icon);
        }
        final Image image = GDWorldImage.load(atlas);
        this.@stride = image.getWidth();
        this.@pixels = new int[this.stride * image.getHeight()];
        image.getRGB(this.pixels, 0, this.stride, 0, 0, this.stride, image.getHeight());
    }

    private Slot slot(final String id) {
        for (final Slot slot : this.slots) {
            if (slot.@id.equals(id)) {
                return slot;
            }
        }
        throw new IllegalArgumentException('Unknown ability ' + id);
    }

    public void add(final String id, final String name, final String icon, final String key, final double seconds, final int maximum) {
        if (this === GDAbilityBar.EMPTY) {
            throw new IllegalStateException('Uninitialized ability bar');
        }
        boolean found = false;
        for (final Slot existing : this.slots) {
            if (existing.@id.equals(id)) {
                found = true;
                break;
            }
        }
        final Slot slot = found ? this.slot(id) : new Slot();
        slot.@id = id;
        slot.@name = name;
        slot.@key = key;
        slot.@icon = this.icons.indexOf(icon);
        if (slot.@icon < 0) {
            throw new IllegalArgumentException('Missing ability icon ' + icon);
        }
        slot.@interval = Math.max(0L, Math.round(seconds * 1000));
        slot.@maximum = Math.max(0, maximum);
        slot.reset();
        if (!found) {
            this.slots.add(slot);
        }
    }

    public void reset() {
        for (final Slot item : this.slots) {
            item.reset();
        }
    }

    public void lock(final String id, final boolean locked) {
        this.slot(id).@locked = locked;
    }

    public void highlight(final String id, final boolean active) {
        this.slot(id).@highlighted = active;
    }

    public boolean triggered(final String id) {
        return this.slot(id).@triggered;
    }

    public boolean locked(final String id) {
        return this.slot(id).@locked;
    }

    public int charges(final String id) {
        return this.slot(id).@charges;
    }

    public int count() {
        return this.slots.size();
    }

    public String key(final int index) {
        return this.slots.get(index).@key;
    }

    public boolean keys() {
        return this.useKeys;
    }

    public long remaining(final String id) {
        return Math.max(0, this.slot(id).@deadline - this.time);
    }

    public void begin(final long now) {
        this.@time = now;
        for (final Slot item : this.slots) {
            item.advance(now);
        }
    }

    public void input(final int index, final boolean held, final boolean pressed) {
        final Slot slot = this.slots.get(index);
        if (pressed || (held && !slot.@held)) {
            slot.trigger(this.time);
        }
        slot.@held = held;
    }

    private int at(final int x, final int y) {
        for (int index = 0; index < this.slots.size(); index++) {
            final int dx = x - this.startX - index * this.stepX;
            final int dy = y - this.startY - index * this.stepY;
            if (dx >= 0 && dx < this.size && dy >= 0 && dy < this.size) {
                return index;
            }
        }
        return -1;
    }

    public void click(final int x1, final int y1, final int x2, final int y2) {
        final int index = this.at(x1, y1);
        if (index >= 0 && index == this.at(x2, y2)) {
            this.slots.get(index).trigger(this.time);
        }
    }

    private void draw(final Graphics graphics, final int index, final int x, final int y, final int rows) {
        final int start = this.size - rows;
        if (rows > 0) {
            final int offset = (this.height + Math.divideExact(index, 4) * this.size + start) * this.stride + index % 4 * this.size;
            graphics.drawRGB(this.pixels, offset, this.stride, x, y + start, this.size, rows, true);
        }
    }

    private void label(final Graphics graphics, final String value, final int kind, final int x, final int y) {
        final int first = this.height + this.size * (Math.divideExact((this.icons.size() + 6), 4));
        for (int i = 0; i < value.length(); i++) {
            final int glyph = '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ'.indexOf(((int) Character.toUpperCase(value.charAt(i))));
            if (glyph < 0) {
                continue;
            }
            final int offset = (first + (kind + Math.divideExact(glyph, 10)) * 30) * this.stride + glyph % 10 * 28;
            graphics.drawRGB(this.pixels, offset, this.stride, x + i * 16, y, 28, 30, true);
        }
    }

    public void paint(final Graphics graphics, final int x, final int y) {
        graphics.drawRGB(this.pixels, 0, this.stride, x, y, this.width, this.height, true);
        for (int index = 0; index < this.slots.size(); index++) {
            final Slot slot = this.slots.get(index);
            final int left = x + this.startX + index * this.stepX;
            final int top = y + this.startY + index * this.stepY;
            this.draw(graphics, slot.@icon, left, top, this.size);
            if (slot.@highlighted) {
                this.draw(graphics, this.icons.size() + 1, left, top, this.size);
            }
            if (slot.@locked) {
                this.draw(graphics, this.icons.size(), left, top, this.size);
            }
            final long remaining = Math.max(0, slot.@deadline - this.time);
            if (remaining > 0 && slot.@interval > 0) {
                this.draw(graphics, this.icons.size() + 2, left, top, ((int) Math.min(this.size, Math.divideExact(remaining * this.size, slot.@interval))));
                this.label(graphics, Long.toString(Math.divideExact((remaining + 999), ((long) 1000))), 5, left + Math.divideExact(this.size, 2) - 14, top + Math.divideExact(this.size, 2) - 12);
            }
            if (this.useKeys) {
                this.label(graphics, slot.@key, 0, left, top - 3);
            }
            if (slot.@maximum > 0) {
                this.label(graphics, Integer.toString(slot.@charges), 4, left + this.size - 29, top + this.size - 31);
            }
        }
    }

}


