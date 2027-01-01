// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using Graphics = javax.microedition.lcdui.Graphics;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;

namespace org.allbinary.game.canvas;

// Local weapon HUD. The firing behavior remains the source of ammunition counts. 
public class GDWeaponHud
{
    public static readonly GDWeaponHud EMPTY = new GDWeaponHud(0, 0, false);
    private const int PANEL = 0x142231;
    private const int TEXT = 0xf3f6ff;
    private const int ACTIVE = 0x52dcff;
    private const int LOW = 0xff9455;
    private const int DISABLED = 0x405063;
    private const int FLASH_MILLIS = 120;
    private readonly ArrayList<Slot> slots = new ArrayList<Slot>();
    private readonly bool hotkeys;
    private readonly int width;
    private readonly int height;
    private int[] bounds = new int[2];
    private int selectedField = 0;
    private long changedFrame = unchecked(((long) (-1)));
    private long lastInput = unchecked(((long) (-1)));
    private long flashUntil = 0L;
    private int flashColor = 0;
    private double remaining = 0.0;
    private double duration = 0.0;
    public class Slot
    {
        public string name = "";
        public int magazine = 0;
        public int capacity = 0;
        public int reserve = 0;
        public bool locked = false;
    }
    public GDWeaponHud(int width, int height, bool hotkeys)
    {
        this.width = width;
        this.height = height;
        this.hotkeys = hotkeys;
    }

    public virtual void setSlot(int index, string name, int magazine, int capacity, int reserve, bool locked)
    {
        if (index < 1 || index > 64) {
            return;
        }
        while (this.slots.size() < index) {
            this.slots.add(new Slot());
        }
        Slot slot = this.slots.get(index - 1);
        slot.name = name;
        slot.locked = locked;
        GDWeaponHud.ammo(slot, magazine, capacity, reserve);
        if (this.selectedField == 0 && !locked) {
            this.selectedField = index;
        }
        this.bounds = new int[2 + this.slots.size() * 4];
        int step = JavaOps.div(this.width, this.slots.size());
        for (int i = 0; i < this.slots.size(); i++) {
            int at = 2 + 4 * i;
            this.bounds[at] = step * i;
            this.bounds[at + 1] = this.height * 2 / 3;
            this.bounds[at + 2] = step - 2;
            this.bounds[at + 3] = this.height / 3;
        }
    }

    private static void ammo(Slot slot, int magazine, int capacity, int reserve)
    {
        slot.capacity = Math.Max(1, capacity);
        slot.magazine = Math.Min(slot.capacity, magazine);
        slot.reserve = reserve;
    }

    public virtual void select(int index, long frame)
    {
        if (index < 1 || index > this.slots.size() || this.selectedField == index || this.slots.get(index - 1).locked) {
            return;
        }
        this.selectedField = index;
        this.changedFrame = frame;
    }

    public virtual int selected()
    {
        return this.selectedField;
    }

    public virtual bool changed(GDInstructionState state, GDGameLayer layer)
    {
        long frame = state.frameIndex();
        if (this.lastInput != frame && state.layerVisible(layer.gdObject.gdLayerName)) {
            this.lastInput = frame;
            int hit = state.titleHit(layer, this.bounds);
            if (hit >= 0) {
                this.select(hit + 1, frame);
            } else if (this.hotkeys) {
                if (state.justPressed("q") && !this.slots.isEmpty()) {
                    this.select(JavaOps.rem(this.selectedField, this.slots.size()) + 1, frame);
                }
                for (int i = 1; i <= this.slots.size(); i++) {
                    if (state.justPressed("Num" + i)) {
                        this.select(i, frame);
                    }
                }
            }
        }
        return this.changedFrame == frame;
    }

    public virtual void ammo(int magazine, int capacity, int reserve)
    {
        if (this.selectedField > 0) {
            GDWeaponHud.ammo(this.slots.get(this.selectedField - 1), magazine, capacity, reserve);
        }
    }

    public virtual void reload(double remaining, double duration)
    {
        this.remaining = Math.Max(0, remaining);
        this.duration = Math.Max(0, duration);
    }

    public virtual void flash(long now, bool empty)
    {
        this.flashUntil = now + GDWeaponHud.FLASH_MILLIS;
        this.flashColor = (empty ? GDWeaponHud.LOW : GDWeaponHud.TEXT);
    }

    public virtual void paint(Graphics graphics, int x, int y, long now)
    {
        if (this.selectedField == 0) {
            return;
        }
        Slot slot = this.slots.get(this.selectedField - 1);
        int color = graphics.getColor();
        int accent = (now < this.flashUntil ? this.flashColor : (slot.magazine >= 0 && slot.magazine * 4 <= slot.capacity ? GDWeaponHud.LOW : GDWeaponHud.ACTIVE));
        GDSettingsDialog.box(graphics, x, y, this.width, this.height, GDWeaponHud.PANEL);
        string label = (slot.magazine < 0 ? "Unlimited" : JavaText.of(slot.magazine) + " / " + JavaText.of(((slot.reserve < 0 ? "Unlimited" : slot.reserve))));
        GDSettingsDialog.text(graphics, slot.name, x + 8, y + this.height / 6, GDWeaponHud.TEXT);
        GDSettingsDialog.text(graphics, label, x + 8, y + this.height * 2 / 5, accent);
        double fill = (this.remaining > 0.0 && this.duration > 0.0 ? Math.Max(0, 1.0 - this.remaining / this.duration) : (slot.magazine < 0 ? 1 : ((double) slot.magazine) / slot.capacity));
        graphics.setColor(unchecked((int) 0xff000000) | accent);
        graphics.fillRect(x + 8, y + this.height * 11 / 20, ((int) (((double) (this.width - 16)) * fill)), 4);
        for (int i = 0; i < this.slots.size(); i++) {
            int at = 2 + 4 * i;
            int left = x + this.bounds[at];
            int top = y + this.bounds[at + 1];
            int w = this.bounds[at + 2];
            int h = this.bounds[at + 3];
            GDSettingsDialog.box(graphics, left, top, w, h, (this.selectedField == i + 1 ? accent : GDWeaponHud.DISABLED));
            GDSettingsDialog.text(graphics, (this.slots.get(i).locked ? "-" : (i + 1).ToString()), left + w / 2 - 4, top + h / 2, (this.selectedField == i + 1 ? GDWeaponHud.PANEL : GDWeaponHud.TEXT));
        }
        graphics.setColor(color);
    }

}

