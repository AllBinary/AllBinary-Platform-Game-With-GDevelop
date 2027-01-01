/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.ArrayList;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;

/** Local weapon HUD. The firing behavior remains the source of ammunition counts. */
@groovy.transform.CompileStatic
public final class GDWeaponHud {
    public static final GDWeaponHud EMPTY = new GDWeaponHud(0, 0, false);

    private static final int PANEL = 0x142231;

    private static final int TEXT = 0xf3f6ff;

    private static final int ACTIVE = 0x52dcff;

    private static final int LOW = 0xff9455;

    private static final int DISABLED = 0x405063;

    private static final int FLASH_MILLIS = 120;

    private final ArrayList<Slot> slots = new ArrayList<>();

    private final boolean hotkeys;

    private final int width;

    private final int height;

    private int[] bounds = new int[2];

    private int selected;

    private long changedFrame = -1;

    private long lastInput = -1;

    private long flashUntil;

    private int flashColor;

    private double remaining;

    private double duration;

    private static final class Slot {
        @groovy.transform.PackageScope String name = '';

        @groovy.transform.PackageScope int magazine;

        @groovy.transform.PackageScope int capacity;

        @groovy.transform.PackageScope int reserve;

        @groovy.transform.PackageScope boolean locked;

    }

    public GDWeaponHud(final int width, final int height, final boolean hotkeys) {
        this.@width = width;
        this.@height = height;
        this.@hotkeys = hotkeys;
    }

    @groovy.transform.PackageScope void setSlot(final int index, final String name, final int magazine, final int capacity, final int reserve, final boolean locked) {
        if (index < 1 || index > 64) {
            return;
        }
        while (this.slots.size() < index) {
            this.slots.add(new Slot());
        }
        final Slot slot = this.slots.get(index - 1);
        slot.@name = name;
        slot.@locked = locked;
        GDWeaponHud.ammo(slot, magazine, capacity, reserve);
        if (this.selected == 0 && !locked) {
            this.@selected = index;
        }
        this.@bounds = new int[2 + this.slots.size() * 4];
        final int step = Math.divideExact(this.width, this.slots.size());
        for (int i = 0; i < this.slots.size(); i++) {
            final int at = 2 + 4 * i;
            this.bounds[at] = step * i;
            this.bounds[at + 1] = Math.divideExact(this.height * 2, 3);
            this.bounds[at + 2] = step - 2;
            this.bounds[at + 3] = Math.divideExact(this.height, 3);
        }
    }

    private static void ammo(final Slot slot, final int magazine, final int capacity, final int reserve) {
        slot.@capacity = Math.max(1, capacity);
        slot.@magazine = Math.min(slot.@capacity, magazine);
        slot.@reserve = reserve;
    }

    @groovy.transform.PackageScope void select(final int index, final long frame) {
        if (index < 1 || index > this.slots.size() || this.selected == index || this.slots.get(index - 1).@locked) {
            return;
        }
        this.@selected = index;
        this.@changedFrame = frame;
    }

    @groovy.transform.PackageScope int selected() {
        return this.selected;
    }

    @groovy.transform.PackageScope boolean changed(final GDInstructionState state, final GDGameLayer layer) {
        final long frame = state.frameIndex();
        if (this.lastInput != frame && state.layerVisible(layer.@gdObject.@gdLayerName)) {
            this.@lastInput = frame;
            final int hit = state.titleHit(layer, this.bounds);
            if (hit >= 0) {
                this.select(hit + 1, frame);
            } else if (this.hotkeys) {
                if (state.justPressed('q') && !this.slots.isEmpty()) {
                    this.select(this.selected % this.slots.size() + 1, frame);
                }
                for (int i = 1; i <= this.slots.size(); i++) {
                    if (state.justPressed('Num' + i)) {
                        this.select(i, frame);
                    }
                }
            }
        }
        return this.changedFrame == frame;
    }

    @groovy.transform.PackageScope void ammo(final int magazine, final int capacity, final int reserve) {
        if (this.selected > 0) {
            GDWeaponHud.ammo(this.slots.get(this.selected - 1), magazine, capacity, reserve);
        }
    }

    @groovy.transform.PackageScope void reload(final double remaining, final double duration) {
        this.@remaining = Math.max(0, remaining);
        this.@duration = Math.max(0, duration);
    }

    @groovy.transform.PackageScope void flash(final long now, final boolean empty) {
        this.@flashUntil = now + GDWeaponHud.FLASH_MILLIS;
        this.@flashColor = empty ? GDWeaponHud.LOW : GDWeaponHud.TEXT;
    }

    public void paint(final Graphics graphics, final int x, final int y, final long now) {
        if (this.selected == 0) {
            return;
        }
        final Slot slot = this.slots.get(this.selected - 1);
        final int color = graphics.getColor();
        final int accent = now < this.flashUntil ? this.flashColor : slot.@magazine >= 0 && slot.@magazine * 4 <= slot.@capacity ? GDWeaponHud.LOW : GDWeaponHud.ACTIVE;
        GDSettingsDialog.box(graphics, x, y, this.width, this.height, GDWeaponHud.PANEL);
        final String label = slot.@magazine < 0 ? 'Unlimited' : slot.@magazine + ' / ' + (slot.@reserve < 0 ? 'Unlimited' : slot.@reserve);
        GDSettingsDialog.text(graphics, slot.@name, x + 8, y + Math.divideExact(this.height, 6), GDWeaponHud.TEXT);
        GDSettingsDialog.text(graphics, label, x + 8, y + Math.divideExact(this.height * 2, 5), accent);
        final double fill = this.remaining > 0 && this.duration > 0 ? Math.max(0, 1 - this.remaining / this.duration) : slot.@magazine < 0 ? 1 : ((double) slot.@magazine) / slot.@capacity;
        graphics.setColor(((int) 0xff000000L) | accent);
        graphics.fillRect(x + 8, y + Math.divideExact(this.height * 11, 20), ((int) ((this.width - 16) * fill)), 4);
        for (int i = 0; i < this.slots.size(); i++) {
            final int at = 2 + 4 * i;
            final int left = x + this.bounds[at];
            final int top = y + this.bounds[at + 1];
            final int w = this.bounds[at + 2];
            final int h = this.bounds[at + 3];
            GDSettingsDialog.box(graphics, left, top, w, h, this.selected == i + 1 ? accent : GDWeaponHud.DISABLED);
            GDSettingsDialog.text(graphics, this.slots.get(i).@locked ? '-' : Integer.toString(i + 1), left + Math.divideExact(w, 2) - 4, top + Math.divideExact(h, 2), this.selected == i + 1 ? GDWeaponHud.PANEL : GDWeaponHud.TEXT);
        }
        graphics.setColor(color);
    }

}


