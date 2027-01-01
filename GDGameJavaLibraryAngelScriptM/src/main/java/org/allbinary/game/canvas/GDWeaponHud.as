// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Local weapon HUD. The firing behavior remains the source of ammunition counts. 
class GDWeaponHud : JObjectBase
{
    ArrayList@ slots_GDWeaponHud;
    bool hotkeys_GDWeaponHud;
    int width_GDWeaponHud;
    int height_GDWeaponHud;
    int[]@ bounds_GDWeaponHud;
    int selected_GDWeaponHud;
    int64 changedFrame_GDWeaponHud;
    int64 lastInput_GDWeaponHud;
    int64 flashUntil_GDWeaponHud;
    int flashColor_GDWeaponHud;
    double remaining_GDWeaponHud;
    double duration_GDWeaponHud;

    // Java field initializers run after the super constructor
    void jfields_GDWeaponHud()
    {
    @this.slots_GDWeaponHud = ArrayList().jinit_ArrayList();
    
    
    
    @this.bounds_GDWeaponHud = array<int>(2);
    
    this.changedFrame_GDWeaponHud = int64(-1);
    this.lastInput_GDWeaponHud = int64(-1);
    
    
    
    
    }
    

    GDWeaponHud@ jinit_GDWeaponHud(int width, int height, bool hotkeys)
    {
        this.jfields_GDWeaponHud();
        this.width_GDWeaponHud = width;
        this.height_GDWeaponHud = height;
        this.hotkeys_GDWeaponHud = hotkeys;
        return this;
    }
    

    void setSlot(int index, string name, int magazine, int capacity, int reserve, bool locked)
    {
        if (index < 1 || index > 64) {
            return;
        }
        while (this.slots_GDWeaponHud.size() < index) {
            this.slots_GDWeaponHud.add(GDWeaponHud_Slot().jinit_GDWeaponHud_Slot());
        }
        GDWeaponHud_Slot@ slot = cast<GDWeaponHud_Slot>(this.slots_GDWeaponHud.get(index - 1));
        slot.name = name;
        slot.locked = locked;
        GDWeaponHud::ammo_jstatic(slot, magazine, capacity, reserve);
        if (this.selected_GDWeaponHud == 0 && !locked) {
            this.selected_GDWeaponHud = index;
        }
        @this.bounds_GDWeaponHud = array<int>(2 + this.slots_GDWeaponHud.size() * 4);
        int step = jdiv(this.slots_GDWeaponHud.size(), this.width_GDWeaponHud);
        for (int i = 0; i < this.slots_GDWeaponHud.size(); i++) {
            int at = 2 + 4 * i;
            this.bounds_GDWeaponHud[at] = step * i;
            this.bounds_GDWeaponHud[at + 1] = this.height_GDWeaponHud * 2 / 3;
            this.bounds_GDWeaponHud[at + 2] = step - 2;
            this.bounds_GDWeaponHud[at + 3] = this.height_GDWeaponHud / 3;
        }
    }
    

    void select(int index, int64 frame)
    {
        if (index < 1 || index > this.slots_GDWeaponHud.size() || this.selected_GDWeaponHud == index || (cast<GDWeaponHud_Slot>(this.slots_GDWeaponHud.get(index - 1))).locked) {
            return;
        }
        this.selected_GDWeaponHud = index;
        this.changedFrame_GDWeaponHud = frame;
    }
    

    int selected()
    {
        return this.selected_GDWeaponHud;
    }
    

    bool changed(GDInstructionState@ state, GDGameLayer@ layer)
    {
        int64 frame = state.frameIndex();
        if (this.lastInput_GDWeaponHud != frame && state.layerVisible(layer.gdObject.gdLayerName)) {
            this.lastInput_GDWeaponHud = frame;
            int hit = state.titleHit(layer, this.bounds_GDWeaponHud);
            if (hit >= 0) {
                this.select(hit + 1, frame);
            } else if (this.hotkeys_GDWeaponHud) {
                if (state.justPressed("q") && !this.slots_GDWeaponHud.isEmpty()) {
                    this.select(jrem(this.slots_GDWeaponHud.size(), this.selected_GDWeaponHud) + 1, frame);
                }
                for (int i = 1; i <= this.slots_GDWeaponHud.size(); i++) {
                    if (state.justPressed("Num" + jstr(i))) {
                        this.select(i, frame);
                    }
                }
            }
        }
        return this.changedFrame_GDWeaponHud == frame;
    }
    

    void ammo(int magazine, int capacity, int reserve)
    {
        if (this.selected_GDWeaponHud > 0) {
            GDWeaponHud::ammo_jstatic(cast<GDWeaponHud_Slot>(this.slots_GDWeaponHud.get(this.selected_GDWeaponHud - 1)), magazine, capacity, reserve);
        }
    }
    

    void reload(double remaining, double duration)
    {
        this.remaining_GDWeaponHud = Math::max(0, remaining);
        this.duration_GDWeaponHud = Math::max(0, duration);
    }
    

    void flash(int64 now, bool empty)
    {
        this.flashUntil_GDWeaponHud = now + int64(GDWeaponHud::FLASH_MILLIS);
        this.flashColor_GDWeaponHud = (empty ? GDWeaponHud::LOW : GDWeaponHud::TEXT);
    }
    

    void paint(Graphics@ graphics, int x, int y, int64 now)
    {
        if (this.selected_GDWeaponHud == 0) {
            return;
        }
        GDWeaponHud_Slot@ slot = cast<GDWeaponHud_Slot>(this.slots_GDWeaponHud.get(this.selected_GDWeaponHud - 1));
        int color = graphics.getColor();
        int accent = (now < this.flashUntil_GDWeaponHud ? this.flashColor_GDWeaponHud : (slot.magazine >= 0 && slot.magazine * 4 <= slot.capacity ? GDWeaponHud::LOW : GDWeaponHud::ACTIVE));
        GDSettingsDialog::box(graphics, x, y, this.width_GDWeaponHud, this.height_GDWeaponHud, GDWeaponHud::PANEL);
        string label = (slot.magazine < 0 ? "Unlimited" : jstr(slot.magazine) + " / " + jstr(((slot.reserve < 0 ? (jbox("Unlimited")) : Integer::valueOf(slot.reserve)))));
        GDSettingsDialog::text(graphics, slot.name, x + 8, y + this.height_GDWeaponHud / 6, GDWeaponHud::TEXT);
        GDSettingsDialog::text(graphics, label, x + 8, y + this.height_GDWeaponHud * 2 / 5, accent);
        double fill = (0.0 < this.remaining_GDWeaponHud && 0.0 < this.duration_GDWeaponHud ? Math::max(0, 1.0 - (this.duration_GDWeaponHud == 0 ? jdiv(this.duration_GDWeaponHud, this.remaining_GDWeaponHud) : this.remaining_GDWeaponHud / this.duration_GDWeaponHud)) : (slot.magazine < 0 ? 1 : jdiv(slot.capacity, double(slot.magazine))));
        graphics.setColor(int(0xff000000) | accent);
        graphics.fillRect(x + 8, y + this.height_GDWeaponHud * 11 / 20, int(jdoubleToInt((double((this.width_GDWeaponHud - 16)) * fill))), 4);
        for (int i = 0; i < this.slots_GDWeaponHud.size(); i++) {
            int at = 2 + 4 * i;
            int left = x + this.bounds_GDWeaponHud[at];
            int top = y + this.bounds_GDWeaponHud[at + 1];
            int w = this.bounds_GDWeaponHud[at + 2];
            int h = this.bounds_GDWeaponHud[at + 3];
            GDSettingsDialog::box(graphics, left, top, w, h, (this.selected_GDWeaponHud == i + 1 ? accent : GDWeaponHud::DISABLED));
            GDSettingsDialog::text(graphics, ((cast<GDWeaponHud_Slot>(this.slots_GDWeaponHud.get(i))).locked ? "-" : Integer::toString(i + 1)), left + w / 2 - 4, top + h / 2, (this.selected_GDWeaponHud == i + 1 ? GDWeaponHud::PANEL : GDWeaponHud::TEXT));
        }
        graphics.setColor(color);
    }
}

namespace GDWeaponHud
{
    const int PANEL = int(0x142231);
    const int TEXT = int(0xf3f6ff);
    const int ACTIVE = int(0x52dcff);
    const int LOW = int(0xff9455);
    const int DISABLED = int(0x405063);
    const int FLASH_MILLIS = 120;

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_EMPTY = GDWeaponHud().jinit_GDWeaponHud(0, 0, false);
        
        
        
        
        
        
    }

    GDWeaponHud@ jcell_EMPTY;
    GDWeaponHud@ get_EMPTY() property { jclinit(); return jcell_EMPTY; }
    void set_EMPTY(GDWeaponHud@ value) property { jclinit(); @jcell_EMPTY = value; }
    

    void ammo_jstatic(GDWeaponHud_Slot@ slot, int magazine, int capacity, int reserve)
    {
        slot.capacity = Math::max(1, capacity);
        slot.magazine = Math::min(slot.capacity, magazine);
        slot.reserve = reserve;
    }
}

class GDWeaponHud_Slot : JObjectBase
{
    string name;
    int magazine;
    int capacity;
    int reserve;
    bool locked;

    // Java field initializers run after the super constructor
    void jfields_GDWeaponHud_Slot()
    {
        this.name = "";
        
        
        
        
    }

    GDWeaponHud_Slot@ jinit_GDWeaponHud_Slot()
    {
        this.jfields_GDWeaponHud_Slot();
        return this;
    }
}

