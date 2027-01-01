// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDSettingsDialog;

import jall;
static import java_util_ArrayList;
static import java_util_HashMap;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_json_me_JSONObject;
static import org_allbinary_game_canvas_GDInstructionState;

//Original dialog bounds and labels, shared settings by storage name.
final class GDSettingsDialog : JObjectBase
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias HashMap = java_util_HashMap.HashMap;
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias JSONObject = org_json_me_JSONObject.JSONObject;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    private bool pause; alias pause_jfield = pause;
    private bool freeze; alias freeze_jfield = freeze;
    private bool save; alias save_jfield = save;
    private bool closeOnEscape; alias closeOnEscape_jfield = closeOnEscape;
    private string title; alias title_jfield = title;
    private string storage; alias storage_jfield = storage;
    private string resetLabel; alias resetLabel_jfield = resetLabel;
    private int[] bounds; alias bounds_jfield = bounds;
    private string[] buttons; alias buttons_jfield = buttons;
    private ArrayList rows; alias rows_jfield = rows;
    private ArrayList categories; alias categories_jfield = categories;
    private int page_jfield;
    private int selection; alias selection_jfield = selection;
    private int first; alias first_jfield = first;
    private double previousScale = 1.0; alias previousScale_jfield = previousScale;
    private long lastInput = cast(long) (-1); alias lastInput_jfield = lastInput;
    private long changed_jfield = cast(long) (-1);
    private long moved_jfield = cast(long) (-1);
    private long closed = cast(long) (-1); alias closed_jfield = closed;
    private string clicked_jfield = "";
    private static __gshared GDSettingsDialog jcell_EMPTY;
    static ref GDSettingsDialog EMPTY() { jclinit(); return jcell_EMPTY; }
    enum int SLIDER = 0;
    enum int TOGGLE = 1;
    enum int CHOICE = 2;
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_EMPTY = new GDSettingsDialog(false, false, false, false, "", "", "", jnewArray!(int[])(0), jnewArray!(string[])(0));
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDSettingsDialog()
{
    this.rows = new ArrayList();
    this.categories = new ArrayList();
}
    

    this(bool pause, bool freeze, bool save, bool closeOnEscape, string title, string storage, string resetLabel, int[] bounds, string[] buttons)
    {
        this.jfields_GDSettingsDialog();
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
    

    private void add(GDInstructionState state, GDSettingsDialog.Item item, string caption, string category)
    {
        foreach (GDSettingsDialog.Row row; jiterableOf!(GDSettingsDialog.Row)(this.rows)) {
            if (row.item.id.equals(item.id)) {
                return;
            }
        }
        GDSettingsDialog.Item shared_ = state.dialogs.register(state, this, item);
        this.rows.add(new GDSettingsDialog.Row(shared_, caption, category));
        if (!this.categories.contains(jbox(category))) {
            this.categories.add(jbox(category));
        }
    }
    

    void slider(GDInstructionState state, string id, string label, double low, double high, double initial, double step, string suffix, string group)
    {
        this.add(state, new GDSettingsDialog.Item(GDSettingsDialog.SLIDER, id, low, high, step, initial, jnewArray!(string[])(0), suffix), label, group);
    }
    

    void toggle(GDInstructionState state, string id, string label, bool on, string group)
    {
        this.add(state, new GDSettingsDialog.Item(GDSettingsDialog.TOGGLE, id, 0, 1, 1, (on ? 1 : 0), jnewArray!(string[])(0), ""), label, group);
    }
    

    void choice(GDInstructionState state, string id, string label, string values, int initial, string group)
    {
        string[] options = jstring_split(values, ",");
        this.add(state, new GDSettingsDialog.Item(GDSettingsDialog.CHOICE, id, 0, cast(int) options.length - 1, 1, initial, options, ""), label, group);
    }
    

    void describe(string id, string text)
    {
        foreach (GDSettingsDialog.Row row; jiterableOf!(GDSettingsDialog.Row)(this.rows)) {
            if (row.item.id.equals(jbox(id))) {
                row.description = text;
            }
        }
    }
    

    void reset(GDGameLayer layer)
    {
        this.rows.clear();
        this.categories.clear();
        this.lastInput = cast(long) (-1);
        this.closed_jfield = cast(long) (-1);
        this.moved_jfield = cast(long) (-1);
        this.changed_jfield = cast(long) (-1);
        this.clicked_jfield = "";
        layer.setVisible(false);
    }
    

    void open(GDInstructionState state, GDGameLayer layer)
    {
        if (!layer.isVisible() && this.freeze) {
            this.previousScale = state.timeScale;
            state.timeScale = 0.0;
        }
        if (!this.pause) {
            state.dialogs.active_jfield = this.storage;
        }
        this.page_jfield = 0;
        this.selection = 0;
        this.first = 0;
        this.lastInput = state.frameIndex();
        this.closed_jfield = cast(long) (-1);
        this.clicked_jfield = "";
        layer.setVisible(true);
    }
    

    private void close(GDInstructionState state, GDGameLayer layer)
    {
        if (this.freeze) {
            state.timeScale = this.previousScale;
        }
        this.closed_jfield = state.frameIndex();
        layer.setVisible(false);
    }
    

    int page()
    {
        return this.page_jfield;
    }
    

    int rowCount()
    {
        return this.rows.size();
    }
    

    bool wasClosed(long frame)
    {
        return this.closed_jfield == frame;
    }
    

    bool moved(long frame)
    {
        return this.moved_jfield == frame;
    }
    

    bool changed(long frame)
    {
        return this.changed_jfield == frame;
    }
    

    bool clicked(string name)
    {
        return !jstring_isEmpty(name) && jstring_equalsIgnoreCase(this.clicked_jfield, name);
    }
    

    private int count()
    {
        if (this.pause) {
            return cast(int) this.buttons.length;
        }
        if (this.categories.isEmpty()) {
            return 0;
        }
        int count = 0;
        string category = jstringOf(this.categories.get(this.page_jfield));
        foreach (GDSettingsDialog.Row row; jiterableOf!(GDSettingsDialog.Row)(this.rows)) {
            if (jstring_equals(row.category, category)) {
                count++;
            }
        }
        return count;
    }
    

    private GDSettingsDialog.Row row(int index)
    {
        string category = jstringOf(this.categories.get(this.page_jfield));
        int current = 0;
        foreach (GDSettingsDialog.Row row; jiterableOf!(GDSettingsDialog.Row)(this.rows)) {
            if (jstring_equals(row.category, category) && current++ == index) {
                return row;
            }
        }
        throw jthrowable(new JIndexOutOfBoundsException("Settings row " ~ jstr(index)));
    }
    

    private int capacity()
    {
        if (this.pause) {
            return cast(int) this.buttons.length;
        }
        return Math.max(1, jdiv((this.bounds[22] + this.bounds[2]), (this.bounds[6] + this.bounds[2])));
    }
    

    private int top(int index)
    {
        return this.bounds[4] + (index - this.first) * (this.bounds[6] + this.bounds[2]);
    }
    

    static bool contains(int[] bounds, int offset, int x, int y)
    {
        return x >= bounds[offset] && y >= bounds[offset + 1] && x < bounds[offset] + bounds[offset + 2] && y < bounds[offset + 1] + bounds[offset + 3];
    }
    

    private void adjust(GDInstructionState state, GDSettingsDialog.Item item, double desired)
    {
        double previous = item.value_jfield;
        item.assign(desired);
        if (previous != item.value_jfield) {
            this.changed_jfield = state.frameIndex();
            state.dialogs.write(state, this, item);
        }
    }
    

    private void select(GDInstructionState state, int index)
    {
        if (this.selection != index) {
            this.moved_jfield = state.frameIndex();
        }
        this.selection = index;
        this.first = Math.max(0, Math.min(this.first, index));
        if (index >= this.first + this.capacity()) {
            this.first = index - this.capacity() + 1;
        }
    }
    

    void input(GDInstructionState state, GDGameLayer layer)
    {
        long frame = state.frameIndex();
        if (this.lastInput == frame) {
            return;
        }
        this.lastInput = frame;
        this.clicked_jfield = "";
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
                foreach (GDSettingsDialog.Row row; jiterableOf!(GDSettingsDialog.Row)(this.rows)) {
                    this.adjust(state, row.item, row.item.initial);
                }
                return;
            }
            if (this.categories.size() > 1 && py >= this.bounds[8] && py < this.bounds[8] + this.bounds[10] && px >= this.bounds[7]) {
                int requested = jdiv((px - this.bounds[7]), (this.bounds[9] + this.bounds[2]));
                if (requested < this.categories.size() && requested != this.page_jfield) {
                    this.page_jfield = requested;
                    this.first = 0;
                    this.selection = 0;
                    this.moved_jfield = frame;
                }
                return;
            }
        }
        int count = this.count();
        if (count == 0) {
            return;
        }
        if (state.justPressed("Up") || state.justPressed("w")) {
            this.select(state, jrem((this.selection + count - 1), count));
        }
        if (state.justPressed("Down") || state.justPressed("s")) {
            this.select(state, jrem((this.selection + 1), count));
        }
        int left = this.bounds[3];
        int width = this.bounds[5];
        bool hit = false;
        if (px >= left && px < left + width) {
            for (int i = this.first; i < Math.min(count, this.first + this.capacity()); i++) {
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
                this.clicked_jfield = this.buttons[this.selection];
                this.close(state, layer);
            }
            return;
        }
        bool previous = state.justPressed("Left") || state.justPressed("a");
        bool next = state.justPressed("Right") || state.justPressed("d");
        if (!hit && !previous && !next && !confirm) {
            return;
        }
        GDSettingsDialog.Item item = this.row(this.selection).item;
        if (item.kind == GDSettingsDialog.TOGGLE) {
            this.adjust(state, item, (item.value_jfield >= 0.5 ? 0 : 1));
        } else if (item.kind == GDSettingsDialog.CHOICE) {
            int step = (previous || hit && px < left + width * 3 / 5 ? -1 : 1);
            int size = cast(int) item.choices.length;
            if (size > 0) {
                this.adjust(state, item, jrem((jprim!(int)(item.value_jfield) + size + step), size));
            }
        } else if (hit) {
            int sliderLeft = left + width / 2;
            double fraction = cast(double) ((px - sliderLeft)) / cast(double) (Math.max(1, width / 2 - 100));
            this.adjust(state, item, item.low + (item.high - item.low) * Math.max(0, Math.min(1, fraction)));
        } else if (!confirm) {
            this.adjust(state, item, item.value_jfield + ((previous ? -item.step : item.step)));
        }
    }
    

    static void box(Graphics g, int left, int top, int w, int h, int color)
    {
        if (w <= 0 || h <= 0) {
            return;
        }
        g.setColor(cast(int) 0xff000000 | color);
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
    

    static void text(Graphics g, string label, int left, int middle, int color)
    {
        g.setColor(cast(int) 0xff000000 | color);
        g.drawString(label, left, middle - g.getFont().getHeight() / 2, Graphics.TOP | Graphics.LEFT);
    }
    

    static void center(Graphics g, string label, int x, int middle)
    {
        GDSettingsDialog.text(g, label, x - g.getFont().stringWidth(label) / 2, middle, 0xffffff);
    }
    

    void paint(Graphics graphics, int x, int y)
    {
        Font original = graphics.getFont();
        int color = graphics.getColor();
        int width = this.bounds[0];
        int height = this.bounds[1];
        int accent = (this.pause ? 0x9959ba : 0x316eaf);
        { bool jthrown0; void jfinally0() {
            graphics.setFont(original);
            graphics.setColor(color);
        }
        try {
            GDSettingsDialog.box(graphics, x + 16, y + 16, width - 32, height - 32, 0x172640);
            graphics.setFont(Font.getFont_jstatic(Font.FACE_SYSTEM, Font.STYLE_BOLD, 30));
            GDSettingsDialog.center(graphics, this.title, x + width / 2, y + 58);
            graphics.setFont(Font.getFont_jstatic(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22));
            if (!this.pause) {
                GDSettingsDialog.box(graphics, x + this.bounds[11], y + this.bounds[12], this.bounds[13], this.bounds[14], 0x953a64);
                GDSettingsDialog.center(graphics, "X", x + this.bounds[11] + this.bounds[13] / 2, y + this.bounds[12] + this.bounds[14] / 2);
                if (this.categories.size() > 1) {
                    for (int i = 0; i < this.categories.size(); i++) {
                        int left = x + this.bounds[7] + i * (this.bounds[9] + this.bounds[2]);
                        GDSettingsDialog.box(graphics, left, y + this.bounds[8], this.bounds[9], this.bounds[10], (i == this.page_jfield ? accent : 0x324763));
                        GDSettingsDialog.center(graphics, jstringOf(this.categories.get(i)), left + this.bounds[9] / 2, y + this.bounds[8] + this.bounds[10] / 2);
                    }
                }
                GDSettingsDialog.box(graphics, x + this.bounds[15], y + this.bounds[16], this.bounds[17], this.bounds[18], 0x804666);
                GDSettingsDialog.center(graphics, this.resetLabel, x + this.bounds[15] + this.bounds[17] / 2, y + this.bounds[16] + this.bounds[18] / 2);
                if (this.count() > 0 && !jstring_isEmpty(this.row(this.selection).description) && width > 700) {
                    graphics.setFont(Font.getFont_jstatic(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 18));
                    GDSettingsDialog.text(graphics, this.row(this.selection).description, x + this.bounds[15] + this.bounds[17] + 14, y + this.bounds[16] + this.bounds[18] / 2, 0xbbcde4);
                    graphics.setFont(Font.getFont_jstatic(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22));
                }
            }
            int left = x + this.bounds[3];
            int w = this.bounds[5];
            int h = this.bounds[6];
            for (int i = this.first; i < Math.min(this.count(), this.first + this.capacity()); i++) {
                int top = y + this.top(i);
                int middle = top + h / 2;
                GDSettingsDialog.box(graphics, left, top, w, h, (i == this.selection ? accent : 0x2a415e));
                if (this.pause) {
                    GDSettingsDialog.center(graphics, this.buttons[i], left + w / 2, middle);
                } else {
                    GDSettingsDialog.Row row = this.row(i);
                    GDSettingsDialog.Item item = row.item;
                    GDSettingsDialog.text(graphics, row.caption, left + 16, middle, 0xffffff);
                    if (item.kind == GDSettingsDialog.SLIDER) {
                        int track = left + w / 2;
                        int range = w / 2 - 100;
                        int fill = jprim!(int)(Math.round(jdiv(range * (item.value_jfield - item.low), Math.max(0.000001, item.high - item.low))));
                        GDSettingsDialog.box(graphics, track, middle - 4, range, 8, 0x101c2b);
                        if (fill > 0) {
                            GDSettingsDialog.box(graphics, track, middle - 4, fill, 8, 0x88d9ed);
                        }
                        graphics.setColor(cast(int) 0xffffffff);
                        graphics.fillArc(track + fill - 8, middle - 8, 16, 16, 0, 360);
                        GDSettingsDialog.center(graphics, item.label(), left + w - 51, middle);
                    } else if (item.kind == GDSettingsDialog.TOGGLE) {
                        GDSettingsDialog.box(graphics, left + w - 108, top + 14, 90, h - 28, (item.value_jfield >= 0.5 ? 0x267958 : 0x536079));
                        GDSettingsDialog.center(graphics, item.label(), left + w - 63, middle);
                    } else {
                        GDSettingsDialog.center(graphics, "<  " ~ jstr(item.label()) ~ "  >", left + 3 * w / 4, middle);
                    }
                }
            }
        } catch (Throwable jthrowable0) { jthrown0 = true; jfinally0(); throw jthrowable0; } finally { if (!jthrown0) { jfinally0(); } } }
    }

    static final class Values : JObjectBase
    {
        private HashMap settings; alias settings_jfield = settings;
        private string active = ""; alias active_jfield = active;
        private AbeClientInformationInterface client; alias client_jfield = client;

    // Java field initializers and instance initializer blocks run after the super constructor
    private void jfields_Values()
    {
        this.settings = new HashMap();
    }

    this()
    {
        this.jfields_Values();
    }
        

        void bind(AbeClientInformationInterface client)
        {
            this.client = client;
        }
        

        void clear()
        {
            this.settings.clear();
            this.active_jfield = "";
        }
        

        private GDSettingsDialog.Item register(GDInstructionState state, GDSettingsDialog dialog, GDSettingsDialog.Item item)
        {
            this.active_jfield = dialog.storage;
            string key = jstr(this.active_jfield) ~ "/" ~ jstr(item.id);
            if (this.settings.containsKey(jbox(key))) {
                return (jcast!(GDSettingsDialog.Item)(this.settings.get(jbox(key))));
            }
            if (dialog.save && !jstring_isEmpty(this.active_jfield)) {
                JSONObject record = state.load(this.active_jfield, this.client, true);
                if (record.has(item.id)) {
                    JObject entry = jboxAny(record.get(item.id));
                    JObject number = jboxAny(((jcast!(JSONObject)(entry) !is null) ? (jcast!(JSONObject)(entry)).get("value") : entry));
                    item.assign(Double.parseDouble(jstr(number)));
                }
            }
            this.settings.put(jbox(key), item);
            return item;
        }
        

        private void write(GDInstructionState state, GDSettingsDialog dialog, GDSettingsDialog.Item item)
        {
            this.active_jfield = dialog.storage;
            if (dialog.save && !jstring_isEmpty(this.active_jfield)) {
                state.storeValue(this.active_jfield, state.load(this.active_jfield, this.client, false), item.id, Double.valueOf(item.value_jfield), this.client);
            }
        }
        

        double number(string id)
        {
            string key = jstr(this.active_jfield) ~ "/" ~ jstr(id);
            return (this.settings.containsKey(jbox(key)) ? (jcast!(GDSettingsDialog.Item)(this.settings.get(jbox(key)))).value_jfield : 0);
        }
        

        string label(string id)
        {
            string key = jstr(this.active_jfield) ~ "/" ~ jstr(id);
            return (this.settings.containsKey(jbox(key)) ? (jcast!(GDSettingsDialog.Item)(this.settings.get(jbox(key)))).label() : "");
        }
    }

    static final class Item : JObjectBase
    {
        int kind; alias kind_jfield = kind;
        string id; alias id_jfield = id;
        double low = 0; alias low_jfield = low;
        double high = 0; alias high_jfield = high;
        double step = 0; alias step_jfield = step;
        double initial = 0; alias initial_jfield = initial;
        string[] choices; alias choices_jfield = choices;
        string suffix; alias suffix_jfield = suffix;
        double value = 0; alias value_jfield = value;
        

        this(int kind, string id, double low, double high, double step, double initial, string[] choices, string suffix)
        {
            this.kind = kind;
            this.id = id;
            this.low = low;
            this.high = Math.max(low, high);
            this.step = (step > 0.0 ? step : 1);
            this.initial = initial;
            this.choices = choices;
            this.suffix = suffix;
            this.assign(initial);
        }
        

        void assign(double requested)
        {
            double snapped = this.low + Math.round((requested - this.low) / this.step) * this.step;
            this.value_jfield = Math.max(this.low, Math.min(this.high, Math.round(snapped * 1000000.0) / 1000000.0));
        }
        

        string label()
        {
            if (this.kind == GDSettingsDialog.TOGGLE) {
                return (this.value_jfield >= 0.5 ? "On" : "Off");
            }
            if (this.kind == GDSettingsDialog.CHOICE && cast(int) this.choices.length > 0) {
                return jstring_trim(this.choices[jdoubleToInt(this.value_jfield)]);
            }
            return jnonNull(jstr(((this.value_jfield == cast(double) (jdoubleToLong(this.value_jfield)) ? Long.toString(jdoubleToLong(this.value_jfield)) : Double.toString(this.value_jfield)))) ~ jstr(this.suffix));
        }
    }

    static final class Row : JObjectBase
    {
        GDSettingsDialog.Item item; alias item_jfield = item;
        string caption; alias caption_jfield = caption;
        string category; alias category_jfield = category;
        string description = ""; alias description_jfield = description;
        

        this(GDSettingsDialog.Item item, string caption, string category)
        {
            this.item = item;
            this.caption = caption;
            this.category = category;
        }
    }
}

