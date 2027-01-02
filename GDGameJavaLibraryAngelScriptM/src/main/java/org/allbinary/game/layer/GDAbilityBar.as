// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Runtime for the standard AbilityBar slot list. Times are measured on the scene clock. 
class GDAbilityBar : JObjectBase
{
    ArrayList@ slots_GDAbilityBar;
    ArrayList@ icons_GDAbilityBar;
    int startX_GDAbilityBar;
    int startY_GDAbilityBar;
    int stepX_GDAbilityBar;
    int stepY_GDAbilityBar;
    int size_GDAbilityBar;
    int width_GDAbilityBar;
    int height_GDAbilityBar;
    int stride_GDAbilityBar;
    int[]@ pixels_GDAbilityBar;
    bool useKeys_GDAbilityBar;
    int64 time_GDAbilityBar;

    // Java field initializers run after the super constructor
    void jfields_GDAbilityBar()
    {
    @this.slots_GDAbilityBar = ArrayList().jinit_ArrayList();
    @this.icons_GDAbilityBar = ArrayList().jinit_ArrayList();
    
    
    
    
    
    
    
    
    @this.pixels_GDAbilityBar = array<int>(0);
    
    
    }
    

    GDAbilityBar@ jinit_GDAbilityBar()
    {
        this.jfields_GDAbilityBar();
        return this;
    }
    

    GDAbilityBar@ jinit_GDAbilityBar(string atlas, string names, int width, int height, int x, int y, int size, int spacing, bool vertical, bool keys)
    {
        this.jfields_GDAbilityBar();
        this.width_GDAbilityBar = width;
        this.height_GDAbilityBar = height;
        this.startX_GDAbilityBar = x;
        this.startY_GDAbilityBar = y;
        this.size_GDAbilityBar = size;
        this.stepX_GDAbilityBar = (vertical ? 0 : size + spacing);
        this.stepY_GDAbilityBar = (vertical ? size + spacing : 0);
        this.useKeys_GDAbilityBar = keys;
        { auto@ jeach0 = String::split(names, ","); for (uint jindex0 = 0; jindex0 < jeach0.length(); jindex0++) {
            string icon = jeach0[jindex0];
            this.icons_GDAbilityBar.add(jbox(icon));
        } }
        Image@ image = GDWorldImage::load(atlas);
        this.stride_GDAbilityBar = image.getWidth();
        @this.pixels_GDAbilityBar = array<int>(this.stride_GDAbilityBar * image.getHeight());
        auto jo1 = this.pixels_GDAbilityBar; image.getRGB(jo1, 0, this.stride_GDAbilityBar, 0, 0, this.stride_GDAbilityBar, image.getHeight());
        return this;
    }
    

    GDAbilityBar_Slot@ slot(string id)
    {
        { Iterator@ jeach1 = this.slots_GDAbilityBar.iterator(); while (jeach1.hasNext()) {
            GDAbilityBar_Slot@ slot = cast<GDAbilityBar_Slot>(jeach1.next());
            if ((slot.id == id)) {
                return slot;
            }
        } }
        jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Unknown ability " + id));
        return null;
    }
    

    void add(string id, string name, string icon, string key, double seconds, int maximum)
    {
        if (this is GDAbilityBar::EMPTY) {
            jthrow(IllegalStateException().jinit_IllegalStateException("Uninitialized ability bar"));
        }
        bool found = false;
        { Iterator@ jeach2 = this.slots_GDAbilityBar.iterator(); while (jeach2.hasNext()) {
            GDAbilityBar_Slot@ existing = cast<GDAbilityBar_Slot>(jeach2.next());
            if ((existing.id == id)) {
                found = true;
                break;
            }
        } }
        GDAbilityBar_Slot@ slot = (found ? this.slot(id) : GDAbilityBar_Slot().jinit_GDAbilityBar_Slot());
        slot.id = id;
        slot.name = name;
        slot.key = key;
        slot.icon = this.icons_GDAbilityBar.indexOf(jbox(icon));
        if (slot.icon < 0) {
            jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Missing ability icon " + icon));
        }
        slot.interval = Math::max(int64(0), Math::round(seconds * 1000.0));
        slot.maximum = Math::max(0, maximum);
        slot.reset();
        if (!found) {
            this.slots_GDAbilityBar.add(slot);
        }
    }
    

    void reset()
    {
        { Iterator@ jeach3 = this.slots_GDAbilityBar.iterator(); while (jeach3.hasNext()) {
            GDAbilityBar_Slot@ item = cast<GDAbilityBar_Slot>(jeach3.next());
            item.reset();
        } }
    }
    

    void lock(string id, bool locked)
    {
        this.slot(id).locked = locked;
    }
    

    void highlight(string id, bool active)
    {
        this.slot(id).highlighted = active;
    }
    

    bool triggered(string id)
    {
        return this.slot(id).triggered;
    }
    

    bool locked(string id)
    {
        return this.slot(id).locked;
    }
    

    int charges(string id)
    {
        return this.slot(id).charges;
    }
    

    int count()
    {
        return this.slots_GDAbilityBar.size();
    }
    

    string key(int index)
    {
        return (cast<GDAbilityBar_Slot>(this.slots_GDAbilityBar.get(index))).key;
    }
    

    bool keys()
    {
        return this.useKeys_GDAbilityBar;
    }
    

    int64 remaining(string id)
    {
        return Math::max(0, this.slot(id).deadline - this.time_GDAbilityBar);
    }
    

    void begin(int64 now)
    {
        this.time_GDAbilityBar = now;
        { Iterator@ jeach4 = this.slots_GDAbilityBar.iterator(); while (jeach4.hasNext()) {
            GDAbilityBar_Slot@ item = cast<GDAbilityBar_Slot>(jeach4.next());
            item.advance(now);
        } }
    }
    

    void input(int index, bool held, bool pressed)
    {
        GDAbilityBar_Slot@ slot = cast<GDAbilityBar_Slot>(this.slots_GDAbilityBar.get(index));
        if (pressed || (held && !slot.held)) {
            slot.trigger(this.time_GDAbilityBar);
        }
        slot.held = held;
    }
    

    int at(int x, int y)
    {
        for (int index = 0; index < this.slots_GDAbilityBar.size(); index++) {
            int dx = x - this.startX_GDAbilityBar - index * this.stepX_GDAbilityBar;
            int dy = y - this.startY_GDAbilityBar - index * this.stepY_GDAbilityBar;
            if (dx >= 0 && dx < this.size_GDAbilityBar && dy >= 0 && dy < this.size_GDAbilityBar) {
                return index;
            }
        }
        return -1;
    }
    

    void click(int x1, int y1, int x2, int y2)
    {
        int index = this.at(x1, y1);
        if (index >= 0 && index == this.at(x2, y2)) {
            (cast<GDAbilityBar_Slot>(this.slots_GDAbilityBar.get(index))).trigger(this.time_GDAbilityBar);
        }
    }
    

    void draw(Graphics@ graphics, int index, int x, int y, int rows)
    {
        int start = this.size_GDAbilityBar - rows;
        if (rows > 0) {
            int offset = (this.height_GDAbilityBar + index / 4 * this.size_GDAbilityBar + start) * this.stride_GDAbilityBar + index % 4 * this.size_GDAbilityBar;
            graphics.drawRGB(this.pixels_GDAbilityBar, offset, this.stride_GDAbilityBar, x, y + start, this.size_GDAbilityBar, rows, true);
        }
    }
    

    void label(Graphics@ graphics, string value, int kind, int x, int y)
    {
        int first = this.height_GDAbilityBar + this.size_GDAbilityBar * ((this.icons_GDAbilityBar.size() + 6) / 4);
        for (int i = 0; i < int(value.length()); i++) {
            int glyph = String::indexOf("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ", Character::toUpperCase(String::charAt(value, i)));
            if (glyph < 0) {
                continue;
            }
            int offset = (first + (kind + glyph / 10) * 30) * this.stride_GDAbilityBar + glyph % 10 * 28;
            graphics.drawRGB(this.pixels_GDAbilityBar, offset, this.stride_GDAbilityBar, x + i * 16, y, 28, 30, true);
        }
    }
    

    void paint(Graphics@ graphics, int x, int y)
    {
        graphics.drawRGB(this.pixels_GDAbilityBar, 0, this.stride_GDAbilityBar, x, y, this.width_GDAbilityBar, this.height_GDAbilityBar, true);
        for (int index = 0; index < this.slots_GDAbilityBar.size(); index++) {
            GDAbilityBar_Slot@ slot = cast<GDAbilityBar_Slot>(this.slots_GDAbilityBar.get(index));
            int left = x + this.startX_GDAbilityBar + index * this.stepX_GDAbilityBar;
            int top = y + this.startY_GDAbilityBar + index * this.stepY_GDAbilityBar;
            this.draw(graphics, slot.icon, left, top, this.size_GDAbilityBar);
            if (slot.highlighted) {
                this.draw(graphics, this.icons_GDAbilityBar.size() + 1, left, top, this.size_GDAbilityBar);
            }
            if (slot.locked) {
                this.draw(graphics, this.icons_GDAbilityBar.size(), left, top, this.size_GDAbilityBar);
            }
            int64 remaining = Math::max(0, slot.deadline - this.time_GDAbilityBar);
            if (remaining > 0 && slot.interval > 0) {
                this.draw(graphics, this.icons_GDAbilityBar.size() + 2, left, top, int(Math::min(this.size_GDAbilityBar, jdiv(slot.interval, remaining * int64(this.size_GDAbilityBar)))));
                this.label(graphics, Long::toString((remaining + 999) / 1000), 5, left + this.size_GDAbilityBar / 2 - 14, top + this.size_GDAbilityBar / 2 - 12);
            }
            if (this.useKeys_GDAbilityBar) {
                this.label(graphics, slot.key, 0, left, top - 3);
            }
            if (slot.maximum > 0) {
                this.label(graphics, Integer::toString(slot.charges), 4, left + this.size_GDAbilityBar - 29, top + this.size_GDAbilityBar - 31);
            }
        }
    }
}

namespace GDAbilityBar
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_EMPTY = GDAbilityBar().jinit_GDAbilityBar();
    }

    GDAbilityBar@ jcell_EMPTY;
    GDAbilityBar@ get_EMPTY() property { jclinit(); return jcell_EMPTY; }
    void set_EMPTY(GDAbilityBar@ value) property { jclinit(); @jcell_EMPTY = value; }
}

class GDAbilityBar_Slot : JObjectBase
{
    string id;
    string name;
    string key;
    int icon;
    int64 interval;
    int64 deadline;
    int maximum;
    int charges;
    bool locked;
    bool highlighted;
    bool triggered;
    bool held;

    // Java field initializers run after the super constructor
    void jfields_GDAbilityBar_Slot()
    {
        this.id = "";
        this.name = "";
        this.key = "";
        
        
        
        
        
        
        
        
        
    }

    GDAbilityBar_Slot@ jinit_GDAbilityBar_Slot()
    {
        this.jfields_GDAbilityBar_Slot();
        return this;
    }
        

        void reset()
        {
            this.deadline = 0;
            this.charges = this.maximum;
        }
        

        void advance(int64 now)
        {
            this.triggered = false;
            if (this.deadline == 0 || this.deadline > now) {
                return;
            }
            if (this.maximum > 0 && this.charges < this.maximum) {
                this.charges++;
            }
            this.deadline = (this.charges < this.maximum ? now + this.interval : 0);
        }
        

        void trigger(int64 now)
        {
            if (this.locked || this.triggered || ((this.maximum == 0 ? this.deadline > now : this.charges == 0))) {
                return;
            }
            if (this.maximum > 0) {
                this.charges--;
            }
            if (this.interval > 0 && this.deadline == 0) {
                this.deadline = now + this.interval;
            }
            this.triggered = true;
        }
}

