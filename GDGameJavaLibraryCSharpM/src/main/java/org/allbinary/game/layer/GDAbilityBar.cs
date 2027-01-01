// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using Graphics = javax.microedition.lcdui.Graphics;
using Image = javax.microedition.lcdui.Image;

namespace org.allbinary.game.layer;

// Runtime for the standard AbilityBar slot list. Times are measured on the scene clock. 
public class GDAbilityBar
{
    public static readonly GDAbilityBar EMPTY = new GDAbilityBar();
    private readonly ArrayList<Slot> slots = new ArrayList<Slot>();
    private readonly ArrayList<string> icons = new ArrayList<string>();
    private int startX;
    private int startY;
    private int stepX;
    private int stepY;
    private int size;
    private int width;
    private int height;
    private int stride;
    private int[] pixels = new int[0];
    private bool useKeys;
    private long time = 0L;
    public class Slot
    {
        public string id = "";
        public string name = "";
        public string key = "";
        public int icon = 0;
        public long interval = 0L;
        public long deadline = 0L;
        public int maximum = 0;
        public int charges = 0;
        public bool locked = false;
        public bool highlighted = false;
        public bool triggered = false;
        public bool held = false;
        public virtual void reset()
        {
            this.deadline = 0L;
            this.charges = this.maximum;
        }

        public virtual void advance(long now)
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

        public virtual void trigger(long now)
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
    private GDAbilityBar()
    {
    }

    public GDAbilityBar(string atlas, string names, int width, int height, int x, int y, int size, int spacing, bool vertical, bool keys)
    {
        this.width = width;
        this.height = height;
        this.startX = x;
        this.startY = y;
        this.size = size;
        this.stepX = (vertical ? 0 : size + spacing);
        this.stepY = (vertical ? size + spacing : 0);
        this.useKeys = keys;
        foreach (string icon in names.split(",")) {
            this.icons.add(icon);
        }
        Image image = GDWorldImage.load(atlas);
        this.stride = image.getWidth();
        this.pixels = new int[this.stride * image.getHeight()];
        image.getRGB(this.pixels, 0, this.stride, 0, 0, this.stride, image.getHeight());
    }

    private Slot slot(string id)
    {
        foreach (Slot slot in this.slots) {
            if (slot.id.Equals(id)) {
                return slot;
            }
        }
        throw new ArgumentException("Unknown ability " + JavaText.of(id));
    }

    public virtual void add(string id, string name, string icon, string key, double seconds, int maximum)
    {
        if (this == GDAbilityBar.EMPTY) {
            throw new InvalidOperationException("Uninitialized ability bar");
        }
        bool found = false;
        foreach (Slot existing in this.slots) {
            if (existing.id.Equals(id)) {
                found = true;
                break;
            }
        }
        Slot slot = (found ? this.slot(id) : new Slot());
        slot.id = id;
        slot.name = name;
        slot.key = key;
        slot.icon = this.icons.indexOf(icon);
        if (slot.icon < 0) {
            throw new ArgumentException("Missing ability icon " + JavaText.of(icon));
        }
        slot.interval = Math.Max(0L, global::java.lang.JavaMath.round(seconds * 1000.0));
        slot.maximum = Math.Max(0, maximum);
        slot.reset();
        if (!found) {
            this.slots.add(slot);
        }
    }

    public virtual void reset()
    {
        foreach (Slot item in this.slots) {
            item.reset();
        }
    }

    public virtual void @lock(string id, bool locked)
    {
        this.slot(id).locked = locked;
    }

    public virtual void highlight(string id, bool active)
    {
        this.slot(id).highlighted = active;
    }

    public virtual bool triggered(string id)
    {
        return this.slot(id).triggered;
    }

    public virtual bool locked(string id)
    {
        return this.slot(id).locked;
    }

    public virtual int charges(string id)
    {
        return this.slot(id).charges;
    }

    public virtual int count()
    {
        return this.slots.size();
    }

    public virtual string key(int index)
    {
        return this.slots.get(index).key;
    }

    public virtual bool keys()
    {
        return this.useKeys;
    }

    public virtual long remaining(string id)
    {
        return Math.Max(0, this.slot(id).deadline - this.time);
    }

    public virtual void begin(long now)
    {
        this.time = now;
        foreach (Slot item in this.slots) {
            item.advance(now);
        }
    }

    public virtual void input(int index, bool held, bool pressed)
    {
        Slot slot = this.slots.get(index);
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

    public virtual void click(int x1, int y1, int x2, int y2)
    {
        int index = this.at(x1, y1);
        if (index >= 0 && index == this.at(x2, y2)) {
            this.slots.get(index).trigger(this.time);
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
        for (int i = 0; i < value.Length; i++) {
            int glyph = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ".indexOf(global::java.lang.JavaCharacter.toUpperCase(value[i]));
            if (glyph < 0) {
                continue;
            }
            int offset = (first + (kind + glyph / 10) * 30) * this.stride + glyph % 10 * 28;
            graphics.drawRGB(this.pixels, offset, this.stride, x + i * 16, y, 28, 30, true);
        }
    }

    public virtual void paint(Graphics graphics, int x, int y)
    {
        graphics.drawRGB(this.pixels, 0, this.stride, x, y, this.width, this.height, true);
        for (int index = 0; index < this.slots.size(); index++) {
            Slot slot = this.slots.get(index);
            int left = x + this.startX + index * this.stepX;
            int top = y + this.startY + index * this.stepY;
            this.draw(graphics, slot.icon, left, top, this.size);
            if (slot.highlighted) {
                this.draw(graphics, this.icons.size() + 1, left, top, this.size);
            }
            if (slot.locked) {
                this.draw(graphics, this.icons.size(), left, top, this.size);
            }
            long remaining = Math.Max(0, slot.deadline - this.time);
            if (remaining > 0L && slot.interval > 0) {
                this.draw(graphics, this.icons.size() + 2, left, top, ((int) Math.Min(this.size, JavaOps.div(remaining * unchecked(((long) this.size)), slot.interval))));
                this.label(graphics, ((remaining + 999L) / 1000L).ToString(), 5, left + this.size / 2 - 14, top + this.size / 2 - 12);
            }
            if (this.useKeys) {
                this.label(graphics, slot.key, 0, left, top - 3);
            }
            if (slot.maximum > 0) {
                this.label(graphics, (slot.charges).ToString(), 4, left + this.size - 29, top + this.size - 31);
            }
        }
    }

}

