// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDWeaponHud;

import jall;
static import java_util_ArrayList;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_canvas_GDInstructionState;
static import org_allbinary_game_canvas_GDSettingsDialog;

//Local weapon HUD. The firing behavior remains the source of ammunition counts.
final class GDWeaponHud : JObjectBase
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    alias GDSettingsDialog = org_allbinary_game_canvas_GDSettingsDialog.GDSettingsDialog;
    private ArrayList slots; alias slots_jfield = slots;
    private bool hotkeys; alias hotkeys_jfield = hotkeys;
    private int width; alias width_jfield = width;
    private int height; alias height_jfield = height;
    private int[] bounds; alias bounds_jfield = bounds;
    private int selected_jfield;
    private long changedFrame = cast(long) (-1); alias changedFrame_jfield = changedFrame;
    private long lastInput = cast(long) (-1); alias lastInput_jfield = lastInput;
    private long flashUntil; alias flashUntil_jfield = flashUntil;
    private int flashColor; alias flashColor_jfield = flashColor;
    private double remaining = 0; alias remaining_jfield = remaining;
    private double duration = 0; alias duration_jfield = duration;
    private static __gshared GDWeaponHud jcell_EMPTY;
    static ref GDWeaponHud EMPTY() { jclinit(); return jcell_EMPTY; }
    enum int PANEL = 0x142231;
    enum int TEXT = 0xf3f6ff;
    enum int ACTIVE = 0x52dcff;
    enum int LOW = 0xff9455;
    enum int DISABLED = 0x405063;
    enum int FLASH_MILLIS = 120;
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_EMPTY = new GDWeaponHud(0, 0, false);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDWeaponHud()
{
    this.slots = new ArrayList();
    this.bounds = new int[](2);
}
    

    this(int width, int height, bool hotkeys)
    {
        this.jfields_GDWeaponHud();
        this.width_jfield = width;
        this.height_jfield = height;
        this.hotkeys = hotkeys;
    }
    

    void setSlot(int index, string name, int magazine, int capacity, int reserve, bool locked)
    {
        if (index < 1 || index > 64) {
            return;
        }
        while (this.slots.size() < index) {
            this.slots.add(new GDWeaponHud.Slot());
        }
        GDWeaponHud.Slot slot = jcast!(GDWeaponHud.Slot)(this.slots.get(index - 1));
        slot.name = name;
        slot.locked = locked;
        GDWeaponHud.ammo_jstatic(slot, magazine, capacity, reserve);
        if (this.selected_jfield == 0 && !locked) {
            this.selected_jfield = index;
        }
        this.bounds = jnewArray!(int[])(2 + this.slots.size() * 4);
        int step = jdiv(this.width_jfield, this.slots.size());
        for (int i = 0; i < this.slots.size(); i++) {
            int at = 2 + 4 * i;
            this.bounds[at] = step * i;
            this.bounds[at + 1] = this.height_jfield * 2 / 3;
            this.bounds[at + 2] = step - 2;
            this.bounds[at + 3] = this.height_jfield / 3;
        }
    }
    

    static void ammo_jstatic(GDWeaponHud.Slot slot, int magazine, int capacity, int reserve)
    {
        slot.capacity_jfield = Math.max(1, capacity);
        slot.magazine = Math.min(slot.capacity_jfield, magazine);
        slot.reserve = reserve;
    }
    

    void select(int index, long frame)
    {
        if (index < 1 || index > this.slots.size() || this.selected_jfield == index || (jcast!(GDWeaponHud.Slot)(this.slots.get(index - 1))).locked) {
            return;
        }
        this.selected_jfield = index;
        this.changedFrame = frame;
    }
    

    int selected()
    {
        return this.selected_jfield;
    }
    

    bool changed(GDInstructionState state, GDGameLayer layer)
    {
        long frame = state.frameIndex();
        if (this.lastInput != frame && state.layerVisible(layer.gdObject.gdLayerName)) {
            this.lastInput = frame;
            int hit = state.titleHit(layer, this.bounds);
            if (hit >= 0) {
                this.select(hit + 1, frame);
            } else if (this.hotkeys) {
                if (state.justPressed("q") && !this.slots.isEmpty()) {
                    this.select(jrem(this.selected_jfield, this.slots.size()) + 1, frame);
                }
                for (int i = 1; i <= this.slots.size(); i++) {
                    if (state.justPressed("Num" ~ jstr(i))) {
                        this.select(i, frame);
                    }
                }
            }
        }
        return this.changedFrame == frame;
    }
    

    void ammo(int magazine, int capacity, int reserve)
    {
        if (this.selected_jfield > 0) {
            GDWeaponHud.ammo_jstatic(jcast!(GDWeaponHud.Slot)(this.slots.get(this.selected_jfield - 1)), magazine, capacity, reserve);
        }
    }
    

    void reload(double remaining, double duration)
    {
        this.remaining = Math.max(0, remaining);
        this.duration = Math.max(0, duration);
    }
    

    void flash(long now, bool empty)
    {
        this.flashUntil = now + cast(long) (GDWeaponHud.FLASH_MILLIS);
        this.flashColor = (empty ? GDWeaponHud.LOW : GDWeaponHud.TEXT);
    }
    

    void paint(Graphics graphics, int x, int y, long now)
    {
        if (this.selected_jfield == 0) {
            return;
        }
        GDWeaponHud.Slot slot = jcast!(GDWeaponHud.Slot)(this.slots.get(this.selected_jfield - 1));
        int color = graphics.getColor();
        int accent = (now < this.flashUntil ? this.flashColor : (slot.magazine >= 0 && slot.magazine * 4 <= slot.capacity_jfield ? GDWeaponHud.LOW : GDWeaponHud.ACTIVE));
        GDSettingsDialog.box(graphics, x, y, this.width_jfield, this.height_jfield, GDWeaponHud.PANEL);
        string label = (slot.magazine < 0 ? "Unlimited" : jstr(slot.magazine) ~ " / " ~ jstr(((slot.reserve < 0 ? jbox("Unlimited") : Integer.valueOf(slot.reserve)))));
        GDSettingsDialog.text(graphics, slot.name, x + 8, y + this.height_jfield / 6, GDWeaponHud.TEXT);
        GDSettingsDialog.text(graphics, label, x + 8, y + this.height_jfield * 2 / 5, accent);
        double fill = (this.remaining > 0.0 && this.duration > 0.0 ? Math.max(0, 1.0 - this.remaining / this.duration) : (slot.magazine < 0 ? 1 : cast(double) (slot.magazine) / slot.capacity_jfield));
        graphics.setColor(cast(int) 0xff000000 | accent);
        graphics.fillRect(x + 8, y + this.height_jfield * 11 / 20, jdoubleToInt((cast(double) ((this.width_jfield - 16)) * fill)), 4);
        for (int i = 0; i < this.slots.size(); i++) {
            int at = 2 + 4 * i;
            int left = x + this.bounds[at];
            int top = y + this.bounds[at + 1];
            int w = this.bounds[at + 2];
            int h = this.bounds[at + 3];
            GDSettingsDialog.box(graphics, left, top, w, h, (this.selected_jfield == i + 1 ? accent : GDWeaponHud.DISABLED));
            GDSettingsDialog.text(graphics, ((jcast!(GDWeaponHud.Slot)(this.slots.get(i))).locked ? "-" : Integer.toString(i + 1)), left + w / 2 - 4, top + h / 2, (this.selected_jfield == i + 1 ? GDWeaponHud.PANEL : GDWeaponHud.TEXT));
        }
        graphics.setColor(color);
    }

    static final class Slot : JObjectBase
    {
        string name = ""; alias name_jfield = name;
        int magazine; alias magazine_jfield = magazine;
        int capacity; alias capacity_jfield = capacity;
        int reserve; alias reserve_jfield = reserve;
        bool locked; alias locked_jfield = locked;
    }
}

