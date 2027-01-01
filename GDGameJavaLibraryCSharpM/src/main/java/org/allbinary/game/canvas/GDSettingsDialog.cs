// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using Font = javax.microedition.lcdui.Font;
using Graphics = javax.microedition.lcdui.Graphics;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using AbeClientInformationInterface = org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
using JSONObject = org.json.me.JSONObject;

namespace org.allbinary.game.canvas;

// Original dialog bounds and labels, shared settings by storage name. 
public class GDSettingsDialog
{
    public static readonly GDSettingsDialog EMPTY = new GDSettingsDialog(false, false, false, false, "", "", "", new int[0], new string[0]);
    private const int SLIDER = 0;
    private const int TOGGLE = 1;
    private const int CHOICE = 2;
    public class Values
    {
        internal readonly HashMap<string, Item> settings = new HashMap<string, Item>();
        internal string active = "";
        internal AbeClientInformationInterface client = null;
        public virtual void bind(AbeClientInformationInterface client)
        {
            this.client = client;
        }

        public virtual void clear()
        {
            this.settings.clear();
            this.active = "";
        }

        // throws Exception
        internal Item register(GDInstructionState state, GDSettingsDialog dialog, Item item)
        {
            this.active = dialog.storage;
            string key = JavaText.of(this.active) + "/" + JavaText.of(item.id);
            if (this.settings.containsKey(key)) {
                return this.settings.get(key);
            }
            if (dialog.save && !(this.active.Length == 0)) {
                JSONObject record = state.load(this.active, this.client, true);
                if (record.has(item.id)) {
                    object entry = record.get(item.id);
                    object number = (entry is JSONObject ? (((JSONObject) entry)).get("value") : entry);
                    item.assign(JavaOps.parseDouble(JavaText.toString(number)));
                }
            }
            this.settings.put(key, item);
            return item;
        }

        // throws Exception
        internal void write(GDInstructionState state, GDSettingsDialog dialog, Item item)
        {
            this.active = dialog.storage;
            if (dialog.save && !(this.active.Length == 0)) {
                state.storeValue(this.active, state.load(this.active, this.client, false), item.id, item.value, this.client);
            }
        }

        public virtual double number(string id)
        {
            string key = JavaText.of(this.active) + "/" + JavaText.of(id);
            return (this.settings.containsKey(key) ? this.settings.get(key).value : 0);
        }

        public virtual string label(string id)
        {
            string key = JavaText.of(this.active) + "/" + JavaText.of(id);
            return (this.settings.containsKey(key) ? this.settings.get(key).label() : "");
        }

    }
    public class Item
    {
        public readonly int kind;
        public readonly string id;
        public readonly double low;
        public readonly double high;
        public readonly double step;
        public readonly double initial;
        public readonly string[] choices;
        public readonly string suffix;
        public double value = 0.0;
        public Item(int kind, string id, double low, double high, double step, double initial, string[] choices, string suffix)
        {
            this.kind = kind;
            this.id = id;
            this.low = low;
            this.high = Math.Max(low, high);
            this.step = (step > 0.0 ? step : 1);
            this.initial = initial;
            this.choices = choices;
            this.suffix = suffix;
            this.assign(initial);
        }

        public virtual void assign(double requested)
        {
            double snapped = this.low + global::java.lang.JavaMath.round((requested - this.low) / this.step) * this.step;
            this.value = Math.Max(this.low, Math.Min(this.high, global::java.lang.JavaMath.round(snapped * 1000000.0) / 1000000.0));
        }

        public virtual string label()
        {
            if (this.kind == GDSettingsDialog.TOGGLE) {
                return (this.value >= 0.5 ? "On" : "Off");
            }
            if (this.kind == GDSettingsDialog.CHOICE && this.choices.Length > 0) {
                return this.choices[((int) this.value)].trim();
            }
            return JavaText.of(((this.value == ((double) (((long) this.value))) ? (((long) this.value)).ToString() : JavaText.valueOf(this.value)))) + JavaText.of(this.suffix);
        }

    }
    public class Row
    {
        public readonly Item item;
        public readonly string caption;
        public readonly string category;
        public string description = "";
        public Row(Item item, string caption, string category)
        {
            this.item = item;
            this.caption = caption;
            this.category = category;
        }

    }
    private readonly bool pause;
    private readonly bool freeze;
    private readonly bool save;
    private readonly bool closeOnEscape;
    private readonly string title;
    private readonly string storage;
    private readonly string resetLabel;
    private readonly int[] bounds;
    private readonly string[] buttons;
    private readonly ArrayList<Row> rows = new ArrayList<Row>();
    private readonly ArrayList<string> categories = new ArrayList<string>();
    private int pageField = 0;
    private int selection = 0;
    private int first = 0;
    private double previousScale = 1.0;
    private long lastInput = unchecked(((long) (-1)));
    private long changedField = unchecked(((long) (-1)));
    private long movedField = unchecked(((long) (-1)));
    private long closed = unchecked(((long) (-1)));
    private string clickedField = "";
    public GDSettingsDialog(bool pause, bool freeze, bool save, bool closeOnEscape, string title, string storage, string resetLabel, int[] bounds, string[] buttons)
    {
        this.pause = pause;
        this.freeze = freeze;
        this.save = save;
        this.closeOnEscape = closeOnEscape;
        this.title = title;
        this.storage = storage;
        this.resetLabel = resetLabel;
        this.bounds = bounds;
        this.buttons = buttons;
    }

    // throws Exception
    private void add(GDInstructionState state, Item item, string caption, string category)
    {
        foreach (Row row in this.rows) {
            if (row.item.id.Equals(item.id)) {
                return;
            }
        }
        Item shared = state.dialogs.register(state, this, item);
        this.rows.add(new Row(shared, caption, category));
        if (!this.categories.contains(category)) {
            this.categories.add(category);
        }
    }

    // throws Exception
    public virtual void slider(GDInstructionState state, string id, string label, double low, double high, double initial, double step, string suffix, string group)
    {
        this.add(state, new Item(GDSettingsDialog.SLIDER, id, low, high, step, initial, new string[0], suffix), label, group);
    }

    // throws Exception
    public virtual void toggle(GDInstructionState state, string id, string label, bool on, string group)
    {
        this.add(state, new Item(GDSettingsDialog.TOGGLE, id, 0, 1, 1, (on ? 1 : 0), new string[0], ""), label, group);
    }

    // throws Exception
    public virtual void choice(GDInstructionState state, string id, string label, string values, int initial, string group)
    {
        string[] options = values.split(",");
        this.add(state, new Item(GDSettingsDialog.CHOICE, id, 0, options.Length - 1, 1, initial, options, ""), label, group);
    }

    public virtual void describe(string id, string text)
    {
        foreach (Row row in this.rows) {
            if (row.item.id.Equals(id)) {
                row.description = text;
            }
        }
    }

    public virtual void reset(GDGameLayer layer)
    {
        this.rows.clear();
        this.categories.clear();
        this.lastInput = unchecked(((long) (-1)));
        this.closed = unchecked(((long) (-1)));
        this.movedField = unchecked(((long) (-1)));
        this.changedField = unchecked(((long) (-1)));
        this.clickedField = "";
        layer.setVisible(false);
    }

    public virtual void open(GDInstructionState state, GDGameLayer layer)
    {
        if (!layer.isVisible() && this.freeze) {
            this.previousScale = state.timeScale;
            state.timeScale = 0;
        }
        if (!this.pause) {
            state.dialogs.active = this.storage;
        }
        this.pageField = 0;
        this.selection = 0;
        this.first = 0;
        this.lastInput = state.frameIndex();
        this.closed = unchecked(((long) (-1)));
        this.clickedField = "";
        layer.setVisible(true);
    }

    private void close(GDInstructionState state, GDGameLayer layer)
    {
        if (this.freeze) {
            state.timeScale = this.previousScale;
        }
        this.closed = state.frameIndex();
        layer.setVisible(false);
    }

    public virtual int page()
    {
        return this.pageField;
    }

    public virtual int rowCount()
    {
        return this.rows.size();
    }

    public virtual bool wasClosed(long frame)
    {
        return this.closed == frame;
    }

    public virtual bool moved(long frame)
    {
        return this.movedField == frame;
    }

    public virtual bool changed(long frame)
    {
        return this.changedField == frame;
    }

    public virtual bool clicked(string name)
    {
        return !(name.Length == 0) && string.Equals(this.clickedField, name, StringComparison.OrdinalIgnoreCase);
    }

    private int count()
    {
        if (this.pause) {
            return this.buttons.Length;
        }
        if (this.categories.isEmpty()) {
            return 0;
        }
        int count = 0;
        string category = this.categories.get(this.pageField);
        foreach (Row row in this.rows) {
            if (row.category.Equals(category)) {
                count++;
            }
        }
        return count;
    }

    private Row row(int index)
    {
        string category = this.categories.get(this.pageField);
        int current = 0;
        foreach (Row row in this.rows) {
            if (row.category.Equals(category) && current++ == index) {
                return row;
            }
        }
        throw new IndexOutOfRangeException("Settings row " + index);
    }

    private int capacity()
    {
        if (this.pause) {
            return this.buttons.Length;
        }
        return Math.Max(1, JavaOps.div((this.bounds[22] + this.bounds[2]), (this.bounds[6] + this.bounds[2])));
    }

    private int top(int index)
    {
        return this.bounds[4] + (index - this.first) * (this.bounds[6] + this.bounds[2]);
    }

    private static bool contains(int[] bounds, int offset, int x, int y)
    {
        return x >= bounds[offset] && y >= bounds[offset + 1] && x < bounds[offset] + bounds[offset + 2] && y < bounds[offset + 1] + bounds[offset + 3];
    }

    // throws Exception
    private void adjust(GDInstructionState state, Item item, double desired)
    {
        double previous = item.value;
        item.assign(desired);
        if (previous != item.value) {
            this.changedField = state.frameIndex();
            state.dialogs.write(state, this, item);
        }
    }

    private void select(GDInstructionState state, int index)
    {
        if (this.selection != index) {
            this.movedField = state.frameIndex();
        }
        this.selection = index;
        this.first = Math.Max(0, Math.Min(this.first, index));
        if (index >= this.first + this.capacity()) {
            this.first = index - this.capacity() + 1;
        }
    }

    // throws Exception
    public virtual void input(GDInstructionState state, GDGameLayer layer)
    {
        long frame = state.frameIndex();
        if (this.lastInput == frame) {
            return;
        }
        this.lastInput = frame;
        this.clickedField = "";
        if (!layer.isVisible()) {
            return;
        }
        int px = state.dialogCoordinate(layer, true);
        int py = state.dialogCoordinate(layer, false);
        if ((this.closeOnEscape && state.justPressed("Escape")) || (!this.pause && GDSettingsDialog.contains(this.bounds, 11, px, py))) {
            this.close(state, layer);
            return;
        }
        if (!this.pause) {
            if (GDSettingsDialog.contains(this.bounds, 15, px, py)) {
                foreach (Row row in this.rows) {
                    this.adjust(state, row.item, row.item.initial);
                }
                return;
            }
            if (this.categories.size() > 1 && py >= this.bounds[8] && py < this.bounds[8] + this.bounds[10] && px >= this.bounds[7]) {
                int requested = JavaOps.div((px - this.bounds[7]), (this.bounds[9] + this.bounds[2]));
                if (requested < this.categories.size() && requested != this.pageField) {
                    this.pageField = requested;
                    this.first = 0;
                    this.selection = 0;
                    this.movedField = frame;
                }
                return;
            }
        }
        int count = this.count();
        if (count == 0) {
            return;
        }
        if (state.justPressed("Up") || state.justPressed("w")) {
            this.select(state, JavaOps.rem((this.selection + count - 1), count));
        }
        if (state.justPressed("Down") || state.justPressed("s")) {
            this.select(state, JavaOps.rem((this.selection + 1), count));
        }
        int left = this.bounds[3];
        int width = this.bounds[5];
        bool hit = false;
        if (px >= left && px < left + width) {
            for (int i = this.first; i < Math.Min(count, this.first + this.capacity()); i++) {
                if (py >= this.top(i) && py < this.top(i) + this.bounds[6]) {
                    this.select(state, i);
                    hit = true;
                    break;
                }
            }
        }
        bool confirm = state.justPressed("Return") || state.justPressed("Space");
        if (this.pause) {
            if (hit || confirm) {
                this.clickedField = this.buttons[this.selection];
                this.close(state, layer);
            }
            return;
        }
        bool previous = state.justPressed("Left") || state.justPressed("a");
        bool next = state.justPressed("Right") || state.justPressed("d");
        if (!hit && !previous && !next && !confirm) {
            return;
        }
        Item item = this.row(this.selection).item;
        if (item.kind == GDSettingsDialog.TOGGLE) {
            this.adjust(state, item, (item.value >= 0.5 ? 0 : 1));
        } else if (item.kind == GDSettingsDialog.CHOICE) {
            int step = (previous || hit && px < left + width * 3 / 5 ? -1 : 1);
            int size = item.choices.Length;
            if (size > 0) {
                this.adjust(state, item, JavaOps.rem((((int) item.value) + size + step), size));
            }
        } else if (hit) {
            int sliderLeft = left + width / 2;
            double fraction = ((double) (px - sliderLeft)) / ((double) Math.Max(1, width / 2 - 100));
            this.adjust(state, item, JavaOps.plus(item.low, (item.high - item.low) * Math.Max(0, Math.Min(1, fraction))));
        } else if (!confirm) {
            this.adjust(state, item, JavaOps.plus(item.value, ((previous ? -item.step : item.step))));
        }
    }

    public static void box(Graphics g, int left, int top, int w, int h, int color)
    {
        if (w <= 0 || h <= 0) {
            return;
        }
        g.setColor(unchecked((int) 0xff000000) | color);
        if (w < 12 || h < 12) {
            g.fillRect(left, top, w, h);
            return;
        }
        g.fillRect(left, top + 4, w, h - 8);
        g.fillRect(left + 1, top + 2, w - 2, 2);
        g.fillRect(left + 1, top + h - 4, w - 2, 2);
        g.fillRect(left + 2, top + 1, w - 4, 1);
        g.fillRect(left + 2, top + h - 2, w - 4, 1);
        g.fillRect(left + 4, top, w - 8, 1);
        g.fillRect(left + 4, top + h - 1, w - 8, 1);
    }

    public static void text(Graphics g, string label, int left, int middle, int color)
    {
        g.setColor(unchecked((int) 0xff000000) | color);
        g.drawString(label, left, middle - g.getFont().getHeight() / 2, Graphics.TOP | Graphics.LEFT);
    }

    public static void center(Graphics g, string label, int x, int middle)
    {
        GDSettingsDialog.text(g, label, x - g.getFont().stringWidth(label) / 2, middle, 0xffffff);
    }

    public virtual void paint(Graphics graphics, int x, int y)
    {
        Font original = graphics.getFont();
        int color = graphics.getColor();
        int width = this.bounds[0];
        int height = this.bounds[1];
        int accent = (this.pause ? 0x9959ba : 0x316eaf);
        try {
            GDSettingsDialog.box(graphics, x + 16, y + 16, width - 32, height - 32, 0x172640);
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 30));
            GDSettingsDialog.center(graphics, this.title, x + width / 2, y + 58);
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22));
            if (!this.pause) {
                GDSettingsDialog.box(graphics, x + this.bounds[11], y + this.bounds[12], this.bounds[13], this.bounds[14], 0x953a64);
                GDSettingsDialog.center(graphics, "X", x + this.bounds[11] + this.bounds[13] / 2, y + this.bounds[12] + this.bounds[14] / 2);
                if (this.categories.size() > 1) {
                    for (int i_swtLocal0 = 0; i_swtLocal0 < this.categories.size(); i_swtLocal0++) {
                        int left_swtLocal2 = x + this.bounds[7] + i_swtLocal0 * (this.bounds[9] + this.bounds[2]);
                        GDSettingsDialog.box(graphics, left_swtLocal2, y + this.bounds[8], this.bounds[9], this.bounds[10], (i_swtLocal0 == this.pageField ? accent : 0x324763));
                        GDSettingsDialog.center(graphics, this.categories.get(i_swtLocal0), left_swtLocal2 + this.bounds[9] / 2, y + this.bounds[8] + this.bounds[10] / 2);
                    }
                }
                GDSettingsDialog.box(graphics, x + this.bounds[15], y + this.bounds[16], this.bounds[17], this.bounds[18], 0x804666);
                GDSettingsDialog.center(graphics, this.resetLabel, x + this.bounds[15] + this.bounds[17] / 2, y + this.bounds[16] + this.bounds[18] / 2);
                if (this.count() > 0 && !this.row(this.selection).description.isEmpty() && width > 700) {
                    graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 18));
                    GDSettingsDialog.text(graphics, this.row(this.selection).description, x + this.bounds[15] + this.bounds[17] + 14, y + this.bounds[16] + this.bounds[18] / 2, 0xbbcde4);
                    graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22));
                }
            }
            int left_swtLocal3 = x + this.bounds[3];
            int w = this.bounds[5];
            int h = this.bounds[6];
            for (int i_swtLocal1 = this.first; i_swtLocal1 < Math.Min(this.count(), this.first + this.capacity()); i_swtLocal1++) {
                int top = y + this.top(i_swtLocal1);
                int middle = top + h / 2;
                GDSettingsDialog.box(graphics, left_swtLocal3, top, w, h, (i_swtLocal1 == this.selection ? accent : 0x2a415e));
                if (this.pause) {
                    GDSettingsDialog.center(graphics, this.buttons[i_swtLocal1], left_swtLocal3 + w / 2, middle);
                } else {
                    Row row = this.row(i_swtLocal1);
                    Item item = row.item;
                    GDSettingsDialog.text(graphics, row.caption, left_swtLocal3 + 16, middle, 0xffffff);
                    if (item.kind == GDSettingsDialog.SLIDER) {
                        int track = left_swtLocal3 + w / 2;
                        int range = w / 2 - 100;
                        int fill = ((int) global::java.lang.JavaMath.round(JavaOps.div(range * (item.value - item.low), Math.Max(0.000001, item.high - item.low))));
                        GDSettingsDialog.box(graphics, track, middle - 4, range, 8, 0x101c2b);
                        if (fill > 0) {
                            GDSettingsDialog.box(graphics, track, middle - 4, fill, 8, 0x88d9ed);
                        }
                        graphics.setColor(unchecked((int) 0xffffffff));
                        graphics.fillArc(track + fill - 8, middle - 8, 16, 16, 0, 360);
                        GDSettingsDialog.center(graphics, item.label(), left_swtLocal3 + w - 51, middle);
                    } else if (item.kind == GDSettingsDialog.TOGGLE) {
                        GDSettingsDialog.box(graphics, left_swtLocal3 + w - 108, top + 14, 90, h - 28, (item.value >= 0.5 ? 0x267958 : 0x536079));
                        GDSettingsDialog.center(graphics, item.label(), left_swtLocal3 + w - 63, middle);
                    } else {
                        GDSettingsDialog.center(graphics, "<  " + JavaText.of(item.label()) + "  >", left_swtLocal3 + 3 * w / 4, middle);
                    }
                }
            }
        } finally {
            graphics.setFont(original);
            graphics.setColor(color);
        }
    }

}

