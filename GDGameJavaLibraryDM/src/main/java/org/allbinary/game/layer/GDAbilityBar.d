// Generated Code Do Not Modify
module org_allbinary_game_layer_GDAbilityBar;

import jall;
static import java_util_ArrayList;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import org_allbinary_game_layer_GDWorldImage;

//Runtime for the standard AbilityBar slot list. Times are measured on the scene clock.
final class GDAbilityBar : JObjectBase
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias GDWorldImage = org_allbinary_game_layer_GDWorldImage.GDWorldImage;
    private ArrayList slots; alias slots_jfield = slots;
    private ArrayList icons; alias icons_jfield = icons;
    private int startX; alias startX_jfield = startX;
    private int startY; alias startY_jfield = startY;
    private int stepX; alias stepX_jfield = stepX;
    private int stepY; alias stepY_jfield = stepY;
    private int size; alias size_jfield = size;
    private int width; alias width_jfield = width;
    private int height; alias height_jfield = height;
    private int stride; alias stride_jfield = stride;
    private int[] pixels; alias pixels_jfield = pixels;
    private bool useKeys; alias useKeys_jfield = useKeys;
    private long time; alias time_jfield = time;
    private static __gshared GDAbilityBar jcell_EMPTY;
    static ref GDAbilityBar EMPTY() { jclinit(); return jcell_EMPTY; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_EMPTY = new GDAbilityBar();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDAbilityBar()
{
    this.slots = new ArrayList();
    this.icons = new ArrayList();
    this.pixels = jnewArray!(int[])(0);
}
    

    this()
    {
        this.jfields_GDAbilityBar();
    }
    

    this(string atlas, string names, int width, int height, int x, int y, int size, int spacing, bool vertical, bool keys)
    {
        this.jfields_GDAbilityBar();
        this.width = width;
        this.height = height;
        this.startX = x;
        this.startY = y;
        this.size = size;
        this.stepX = (vertical ? 0 : size + spacing);
        this.stepY = (vertical ? size + spacing : 0);
        this.useKeys = keys;
        foreach (string icon; jiterableOf!(string)(jstring_split(names, ","))) {
            this.icons.add(jbox(icon));
        }
        Image image = GDWorldImage.load(atlas);
        this.stride = image.getWidth();
        this.pixels = jnewArray!(int[])(this.stride * image.getHeight());
        image.getRGB(this.pixels, 0, this.stride, 0, 0, this.stride, image.getHeight());
    }
    

    private GDAbilityBar.Slot slot(string id)
    {
        foreach (GDAbilityBar.Slot slot; jiterableOf!(GDAbilityBar.Slot)(this.slots)) {
            if (jstring_equals(slot.id, id)) {
                return slot;
            }
        }
        throw jthrowable(new JIllegalArgumentException("Unknown ability " ~ jstr(id)));
    }
    

    void add(string id, string name, string icon, string key, double seconds, int maximum)
    {
        if (this is GDAbilityBar.EMPTY) {
            throw jthrowable(new JIllegalStateException("Uninitialized ability bar"));
        }
        bool found = false;
        foreach (GDAbilityBar.Slot existing; jiterableOf!(GDAbilityBar.Slot)(this.slots)) {
            if (jstring_equals(existing.id, id)) {
                found = true;
                break;
            }
        }
        GDAbilityBar.Slot slot = (found ? this.slot(id) : new GDAbilityBar.Slot());
        slot.id = id;
        slot.name = name;
        slot.key = key;
        slot.icon = this.icons.indexOf(jbox(icon));
        if (slot.icon < 0) {
            throw jthrowable(new JIllegalArgumentException("Missing ability icon " ~ jstr(icon)));
        }
        slot.interval = Math.max(0L, Math.round(seconds * 1000.0));
        slot.maximum = Math.max(0, maximum);
        slot.reset();
        if (!found) {
            this.slots.add(slot);
        }
    }
    

    void reset()
    {
        foreach (GDAbilityBar.Slot item; jiterableOf!(GDAbilityBar.Slot)(this.slots)) {
            item.reset();
        }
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
        return this.slots.size();
    }
    

    string key(int index)
    {
        return (jcast!(GDAbilityBar.Slot)(this.slots.get(index))).key;
    }
    

    bool keys()
    {
        return this.useKeys;
    }
    

    long remaining(string id)
    {
        return Math.max(0, this.slot(id).deadline - this.time);
    }
    

    void begin(long now)
    {
        this.time = now;
        foreach (GDAbilityBar.Slot item; jiterableOf!(GDAbilityBar.Slot)(this.slots)) {
            item.advance(now);
        }
    }
    

    void input(int index, bool held, bool pressed)
    {
        GDAbilityBar.Slot slot = jcast!(GDAbilityBar.Slot)(this.slots.get(index));
        if (pressed || (held && !slot.held)) {
            slot.trigger(this.time);
        }
        slot.held = held;
    }
    

    private int at(int x, int y)
    {
        for (int index = 0; index < this.slots.size(); index++) {
            int dx = x - this.startX - index * this.stepX;
            int dy = y - this.startY - index * this.stepY;
            if (dx >= 0 && dx < this.size && dy >= 0 && dy < this.size) {
                return index;
            }
        }
        return -1;
    }
    

    void click(int x1, int y1, int x2, int y2)
    {
        int index = this.at(x1, y1);
        if (index >= 0 && index == this.at(x2, y2)) {
            (jcast!(GDAbilityBar.Slot)(this.slots.get(index))).trigger(this.time);
        }
    }
    

    private void draw(Graphics graphics, int index, int x, int y, int rows)
    {
        int start = this.size - rows;
        if (rows > 0) {
            int offset = (this.height + index / 4 * this.size + start) * this.stride + index % 4 * this.size;
            graphics.drawRGB(this.pixels, offset, this.stride, x, y + start, this.size, rows, true);
        }
    }
    

    private void label(Graphics graphics, string value, int kind, int x, int y)
    {
        int first = this.height + this.size * ((this.icons.size() + 6) / 4);
        for (int i = 0; i < jlength(value); i++) {
            int glyph = jstring_indexOf("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ", Character.toUpperCase(jstring_charAt(value, i)));
            if (glyph < 0) {
                continue;
            }
            int offset = (first + (kind + glyph / 10) * 30) * this.stride + glyph % 10 * 28;
            graphics.drawRGB(this.pixels, offset, this.stride, x + i * 16, y, 28, 30, true);
        }
    }
    

    void paint(Graphics graphics, int x, int y)
    {
        graphics.drawRGB(this.pixels, 0, this.stride, x, y, this.width, this.height, true);
        for (int index = 0; index < this.slots.size(); index++) {
            GDAbilityBar.Slot slot = jcast!(GDAbilityBar.Slot)(this.slots.get(index));
            int left = x + this.startX + index * this.stepX;
            int top = y + this.startY + index * this.stepY;
            this.draw(graphics, slot.icon, left, top, this.size);
            if (slot.highlighted) {
                this.draw(graphics, this.icons.size() + 1, left, top, this.size);
            }
            if (slot.locked) {
                this.draw(graphics, this.icons.size(), left, top, this.size);
            }
            long remaining = Math.max(0, slot.deadline - this.time);
            if (remaining > 0L && slot.interval > 0) {
                this.draw(graphics, this.icons.size() + 2, left, top, jprim!(int)(Math.min(this.size, jdiv(remaining * cast(long) (this.size), slot.interval))));
                this.label(graphics, Long.toString((remaining + 999L) / 1000L), 5, left + this.size / 2 - 14, top + this.size / 2 - 12);
            }
            if (this.useKeys) {
                this.label(graphics, slot.key, 0, left, top - 3);
            }
            if (slot.maximum > 0) {
                this.label(graphics, Integer.toString(slot.charges), 4, left + this.size - 29, top + this.size - 31);
            }
        }
    }

    static final class Slot : JObjectBase
    {
        string id = ""; alias id_jfield = id;
        string name = ""; alias name_jfield = name;
        string key = ""; alias key_jfield = key;
        int icon; alias icon_jfield = icon;
        long interval; alias interval_jfield = interval;
        long deadline; alias deadline_jfield = deadline;
        int maximum; alias maximum_jfield = maximum;
        int charges; alias charges_jfield = charges;
        bool locked; alias locked_jfield = locked;
        bool highlighted; alias highlighted_jfield = highlighted;
        bool triggered; alias triggered_jfield = triggered;
        bool held; alias held_jfield = held;
        

        void reset()
        {
            this.deadline = 0L;
            this.charges = this.maximum;
        }
        

        void advance(long now)
        {
            this.triggered = false;
            if (this.deadline == 0L || this.deadline > now) {
                return;
            }
            if (this.maximum > 0 && this.charges < this.maximum) {
                this.charges++;
            }
            this.deadline = (this.charges < this.maximum ? now + this.interval : 0);
        }
        

        void trigger(long now)
        {
            if (this.locked || this.triggered || ((this.maximum == 0 ? this.deadline > now : this.charges == 0))) {
                return;
            }
            if (this.maximum > 0) {
                this.charges--;
            }
            if (this.interval > 0L && this.deadline == 0L) {
                this.deadline = now + this.interval;
            }
            this.triggered = true;
        }
    }
}

