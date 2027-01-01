// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Original dialog bounds and labels, shared settings by storage name. 
class GDSettingsDialog : JObjectBase
{
    bool pause_GDSettingsDialog;
    bool freeze_GDSettingsDialog;
    bool save_GDSettingsDialog;
    bool closeOnEscape_GDSettingsDialog;
    string title_GDSettingsDialog;
    string storage_GDSettingsDialog;
    string resetLabel_GDSettingsDialog;
    int[]@ bounds_GDSettingsDialog;
    string[]@ buttons_GDSettingsDialog;
    ArrayList@ rows_GDSettingsDialog;
    ArrayList@ categories_GDSettingsDialog;
    int page_GDSettingsDialog;
    int selection_GDSettingsDialog;
    int first_GDSettingsDialog;
    double previousScale_GDSettingsDialog;
    int64 lastInput_GDSettingsDialog;
    int64 changed_GDSettingsDialog;
    int64 moved_GDSettingsDialog;
    int64 closed_GDSettingsDialog;
    string clicked_GDSettingsDialog;

    // Java field initializers run after the super constructor
    void jfields_GDSettingsDialog()
    {
    
    
    
    
    
    
    
    
    
    @this.rows_GDSettingsDialog = ArrayList().jinit_ArrayList();
    @this.categories_GDSettingsDialog = ArrayList().jinit_ArrayList();
    
    
    
    this.previousScale_GDSettingsDialog = 1.0;
    this.lastInput_GDSettingsDialog = int64(-1);
    this.changed_GDSettingsDialog = int64(-1);
    this.moved_GDSettingsDialog = int64(-1);
    this.closed_GDSettingsDialog = int64(-1);
    this.clicked_GDSettingsDialog = "";
    }
    

    GDSettingsDialog@ jinit_GDSettingsDialog(bool pause, bool freeze, bool save, bool closeOnEscape, string title, string storage, string resetLabel, int[]@ bounds, string[]@ buttons)
    {
        this.jfields_GDSettingsDialog();
        this.pause_GDSettingsDialog = pause;
        this.freeze_GDSettingsDialog = freeze;
        this.save_GDSettingsDialog = save;
        this.closeOnEscape_GDSettingsDialog = closeOnEscape;
        this.title_GDSettingsDialog = title;
        this.storage_GDSettingsDialog = storage;
        this.resetLabel_GDSettingsDialog = resetLabel;
        @this.bounds_GDSettingsDialog = bounds;
        @this.buttons_GDSettingsDialog = buttons;
        return this;
    }
    

    void add(GDInstructionState@ state, GDSettingsDialog_Item@ item, string caption, string category)
    {
        { Iterator@ jeach0 = this.rows_GDSettingsDialog.iterator(); while (jeach0.hasNext()) {
            GDSettingsDialog_Row@ row = cast<GDSettingsDialog_Row>(jeach0.next());
            if ((row.item.id == item.id)) {
                return;
            }
        } }
        GDSettingsDialog_Item@ shared = state.dialogs.register(state, this, item);
        this.rows_GDSettingsDialog.add(GDSettingsDialog_Row().jinit_GDSettingsDialog_Row(shared, caption, category));
        if (!this.categories_GDSettingsDialog.contains(jbox(category))) {
            this.categories_GDSettingsDialog.add(jbox(category));
        }
    }
    

    void slider(GDInstructionState@ state, string id, string label, double low, double high, double initial, double step, string suffix, string group)
    {
        this.add(state, GDSettingsDialog_Item().jinit_GDSettingsDialog_Item(GDSettingsDialog::SLIDER, id, low, high, step, initial, array<string>(0), suffix), label, group);
    }
    

    void toggle(GDInstructionState@ state, string id, string label, bool on, string group)
    {
        this.add(state, GDSettingsDialog_Item().jinit_GDSettingsDialog_Item(GDSettingsDialog::TOGGLE, id, 0, 1, 1, (on ? 1 : 0), array<string>(0), ""), label, group);
    }
    

    void choice(GDInstructionState@ state, string id, string label, string values, int initial, string group)
    {
        string[]@ options = String::split(values, ",");
        this.add(state, GDSettingsDialog_Item().jinit_GDSettingsDialog_Item(GDSettingsDialog::CHOICE, id, 0, int(options.length()) - 1, 1, initial, options, ""), label, group);
    }
    

    void describe(string id, string text)
    {
        { Iterator@ jeach1 = this.rows_GDSettingsDialog.iterator(); while (jeach1.hasNext()) {
            GDSettingsDialog_Row@ row = cast<GDSettingsDialog_Row>(jeach1.next());
            if ((row.item.id == id)) {
                row.description = text;
            }
        } }
    }
    

    void reset(GDGameLayer@ layer)
    {
        this.rows_GDSettingsDialog.clear();
        this.categories_GDSettingsDialog.clear();
        this.lastInput_GDSettingsDialog = int64(-1);
        this.closed_GDSettingsDialog = int64(-1);
        this.moved_GDSettingsDialog = int64(-1);
        this.changed_GDSettingsDialog = int64(-1);
        this.clicked_GDSettingsDialog = "";
        layer.setVisible(false);
    }
    

    void open(GDInstructionState@ state, GDGameLayer@ layer)
    {
        if (!layer.isVisible() && this.freeze_GDSettingsDialog) {
            this.previousScale_GDSettingsDialog = state.timeScale;
            state.timeScale = 0.0;
        }
        if (!this.pause_GDSettingsDialog) {
            state.dialogs.active_Values = this.storage_GDSettingsDialog;
        }
        this.page_GDSettingsDialog = 0;
        this.selection_GDSettingsDialog = 0;
        this.first_GDSettingsDialog = 0;
        this.lastInput_GDSettingsDialog = state.frameIndex();
        this.closed_GDSettingsDialog = int64(-1);
        this.clicked_GDSettingsDialog = "";
        layer.setVisible(true);
    }
    

    void close(GDInstructionState@ state, GDGameLayer@ layer)
    {
        if (this.freeze_GDSettingsDialog) {
            state.timeScale = this.previousScale_GDSettingsDialog;
        }
        this.closed_GDSettingsDialog = state.frameIndex();
        layer.setVisible(false);
    }
    

    int page()
    {
        return this.page_GDSettingsDialog;
    }
    

    int rowCount()
    {
        return this.rows_GDSettingsDialog.size();
    }
    

    bool wasClosed(int64 frame)
    {
        return this.closed_GDSettingsDialog == frame;
    }
    

    bool moved(int64 frame)
    {
        return this.moved_GDSettingsDialog == frame;
    }
    

    bool changed(int64 frame)
    {
        return this.changed_GDSettingsDialog == frame;
    }
    

    bool clicked(string name)
    {
        return !name.isEmpty() && String::equalsIgnoreCase(this.clicked_GDSettingsDialog, name);
    }
    

    int count()
    {
        if (this.pause_GDSettingsDialog) {
            return int(this.buttons_GDSettingsDialog.length());
        }
        if (this.categories_GDSettingsDialog.isEmpty()) {
            return 0;
        }
        int count = 0;
        string category = jstringOf(this.categories_GDSettingsDialog.get(this.page_GDSettingsDialog));
        { Iterator@ jeach2 = this.rows_GDSettingsDialog.iterator(); while (jeach2.hasNext()) {
            GDSettingsDialog_Row@ row = cast<GDSettingsDialog_Row>(jeach2.next());
            if ((row.category == category)) {
                count++;
            }
        } }
        return count;
    }
    

    GDSettingsDialog_Row@ row(int index)
    {
        string category = jstringOf(this.categories_GDSettingsDialog.get(this.page_GDSettingsDialog));
        int current = 0;
        { Iterator@ jeach3 = this.rows_GDSettingsDialog.iterator(); while (jeach3.hasNext()) {
            GDSettingsDialog_Row@ row = cast<GDSettingsDialog_Row>(jeach3.next());
            if ((row.category == category) && current++ == index) {
                return row;
            }
        } }
        jthrow(IndexOutOfBoundsException().jinit_IndexOutOfBoundsException("Settings row " + jstr(index)));
        return null;
    }
    

    int capacity()
    {
        if (this.pause_GDSettingsDialog) {
            return int(this.buttons_GDSettingsDialog.length());
        }
        return Math::max(1, jdiv((this.bounds_GDSettingsDialog[6] + this.bounds_GDSettingsDialog[2]), (this.bounds_GDSettingsDialog[22] + this.bounds_GDSettingsDialog[2])));
    }
    

    int top(int index)
    {
        return this.bounds_GDSettingsDialog[4] + (index - this.first_GDSettingsDialog) * (this.bounds_GDSettingsDialog[6] + this.bounds_GDSettingsDialog[2]);
    }
    

    void adjust(GDInstructionState@ state, GDSettingsDialog_Item@ item, double desired)
    {
        double previous = item.value;
        item.assign(desired);
        if (previous != item.value) {
            this.changed_GDSettingsDialog = state.frameIndex();
            state.dialogs.write(state, this, item);
        }
    }
    

    void select(GDInstructionState@ state, int index)
    {
        if (this.selection_GDSettingsDialog != index) {
            this.moved_GDSettingsDialog = state.frameIndex();
        }
        this.selection_GDSettingsDialog = index;
        this.first_GDSettingsDialog = Math::max(0, Math::min(this.first_GDSettingsDialog, index));
        if (index >= this.first_GDSettingsDialog + this.capacity()) {
            this.first_GDSettingsDialog = index - this.capacity() + 1;
        }
    }
    

    void input(GDInstructionState@ state, GDGameLayer@ layer)
    {
        int64 frame = state.frameIndex();
        if (this.lastInput_GDSettingsDialog == frame) {
            return;
        }
        this.lastInput_GDSettingsDialog = frame;
        this.clicked_GDSettingsDialog = "";
        if (!layer.isVisible()) {
            return;
        }
        int px = state.dialogCoordinate(layer, true);
        int py = state.dialogCoordinate(layer, false);
        if ((this.closeOnEscape_GDSettingsDialog && state.justPressed("Escape")) || (!this.pause_GDSettingsDialog && GDSettingsDialog::contains(this.bounds_GDSettingsDialog, 11, px, py))) {
            this.close(state, layer);
            return;
        }
        if (!this.pause_GDSettingsDialog) {
            if (GDSettingsDialog::contains(this.bounds_GDSettingsDialog, 15, px, py)) {
                { Iterator@ jeach4 = this.rows_GDSettingsDialog.iterator(); while (jeach4.hasNext()) {
                    GDSettingsDialog_Row@ row = cast<GDSettingsDialog_Row>(jeach4.next());
                    this.adjust(state, row.item, row.item.initial);
                } }
                return;
            }
            if (this.categories_GDSettingsDialog.size() > 1 && py >= this.bounds_GDSettingsDialog[8] && py < this.bounds_GDSettingsDialog[8] + this.bounds_GDSettingsDialog[10] && px >= this.bounds_GDSettingsDialog[7]) {
                int requested = jdiv((this.bounds_GDSettingsDialog[9] + this.bounds_GDSettingsDialog[2]), (px - this.bounds_GDSettingsDialog[7]));
                if (requested < this.categories_GDSettingsDialog.size() && requested != this.page_GDSettingsDialog) {
                    this.page_GDSettingsDialog = requested;
                    this.first_GDSettingsDialog = 0;
                    this.selection_GDSettingsDialog = 0;
                    this.moved_GDSettingsDialog = frame;
                }
                return;
            }
        }
        int count = this.count();
        if (count == 0) {
            return;
        }
        if (state.justPressed("Up") || state.justPressed("w")) {
            this.select(state, (count == -1 ? jrem(count, (this.selection_GDSettingsDialog + count - 1)) : (this.selection_GDSettingsDialog + count - 1) % count));
        }
        if (state.justPressed("Down") || state.justPressed("s")) {
            this.select(state, (count == -1 ? jrem(count, (this.selection_GDSettingsDialog + 1)) : (this.selection_GDSettingsDialog + 1) % count));
        }
        int left = this.bounds_GDSettingsDialog[3];
        int width = this.bounds_GDSettingsDialog[5];
        bool hit = false;
        if (px >= left && px < left + width) {
            for (int i = this.first_GDSettingsDialog; i < Math::min(count, this.first_GDSettingsDialog + this.capacity()); i++) {
                if (py >= this.top(i) && py < this.top(i) + this.bounds_GDSettingsDialog[6]) {
                    this.select(state, i);
                    hit = true;
                    break;
                }
            }
        }
        bool confirm = state.justPressed("Return") || state.justPressed("Space");
        if (this.pause_GDSettingsDialog) {
            if (hit || confirm) {
                this.clicked_GDSettingsDialog = this.buttons_GDSettingsDialog[this.selection_GDSettingsDialog];
                this.close(state, layer);
            }
            return;
        }
        bool previous = state.justPressed("Left") || state.justPressed("a");
        bool next = state.justPressed("Right") || state.justPressed("d");
        if (!hit && !previous && !next && !confirm) {
            return;
        }
        GDSettingsDialog_Item@ item = this.row(this.selection_GDSettingsDialog).item;
        if (item.kind == GDSettingsDialog::TOGGLE) {
            this.adjust(state, item, (0.5 <= item.value ? 0 : 1));
        } else if (item.kind == GDSettingsDialog::CHOICE) {
            int step = (previous || hit && px < left + width * 3 / 5 ? -1 : 1);
            int size = int(item.choices.length());
            if (size > 0) {
                this.adjust(state, item, (size == -1 ? jrem(size, (int(jdoubleToInt(item.value)) + size + step)) : (int(jdoubleToInt(item.value)) + size + step) % size));
            }
        } else if (hit) {
            int sliderLeft = left + width / 2;
            double fraction = double((px - sliderLeft)) / double(Math::max(1, width / 2 - 100));
            this.adjust(state, item, item.low + (item.high - item.low) * Math::max(0, Math::min(1, fraction)));
        } else if (!confirm) {
            this.adjust(state, item, item.value + ((previous ? -item.step : item.step)));
        }
    }
    

    void paint(Graphics@ graphics, int x, int y)
    {
        Font@ original = graphics.getFont();
        int color = graphics.getColor();
        int width = this.bounds_GDSettingsDialog[0];
        int height = this.bounds_GDSettingsDialog[1];
        int accent = (this.pause_GDSettingsDialog ? int(0x9959ba) : int(0x316eaf));
        {
            Throwable@ jfinally0;
            try {
            GDSettingsDialog::box(graphics, x + 16, y + 16, width - 32, height - 32, int(0x172640));
            graphics.setFont(Font::getFont_jstatic(Font::FACE_SYSTEM, Font::STYLE_BOLD, 30));
            GDSettingsDialog::center(graphics, this.title_GDSettingsDialog, x + width / 2, y + 58);
            graphics.setFont(Font::getFont_jstatic(Font::FACE_SYSTEM, Font::STYLE_BOLD, 22));
            if (!this.pause_GDSettingsDialog) {
                GDSettingsDialog::box(graphics, x + this.bounds_GDSettingsDialog[11], y + this.bounds_GDSettingsDialog[12], this.bounds_GDSettingsDialog[13], this.bounds_GDSettingsDialog[14], int(0x953a64));
                GDSettingsDialog::center(graphics, "X", x + this.bounds_GDSettingsDialog[11] + this.bounds_GDSettingsDialog[13] / 2, y + this.bounds_GDSettingsDialog[12] + this.bounds_GDSettingsDialog[14] / 2);
                if (this.categories_GDSettingsDialog.size() > 1) {
                    for (int i = 0; i < this.categories_GDSettingsDialog.size(); i++) {
                        int left = x + this.bounds_GDSettingsDialog[7] + i * (this.bounds_GDSettingsDialog[9] + this.bounds_GDSettingsDialog[2]);
                        GDSettingsDialog::box(graphics, left, y + this.bounds_GDSettingsDialog[8], this.bounds_GDSettingsDialog[9], this.bounds_GDSettingsDialog[10], (i == this.page_GDSettingsDialog ? accent : int(0x324763)));
                        GDSettingsDialog::center(graphics, jstringOf(this.categories_GDSettingsDialog.get(i)), left + this.bounds_GDSettingsDialog[9] / 2, y + this.bounds_GDSettingsDialog[8] + this.bounds_GDSettingsDialog[10] / 2);
                    }
                }
                GDSettingsDialog::box(graphics, x + this.bounds_GDSettingsDialog[15], y + this.bounds_GDSettingsDialog[16], this.bounds_GDSettingsDialog[17], this.bounds_GDSettingsDialog[18], int(0x804666));
                GDSettingsDialog::center(graphics, this.resetLabel_GDSettingsDialog, x + this.bounds_GDSettingsDialog[15] + this.bounds_GDSettingsDialog[17] / 2, y + this.bounds_GDSettingsDialog[16] + this.bounds_GDSettingsDialog[18] / 2);
                if (this.count() > 0 && !this.row(this.selection_GDSettingsDialog).description.isEmpty() && width > 700) {
                    graphics.setFont(Font::getFont_jstatic(Font::FACE_SYSTEM, Font::STYLE_PLAIN, 18));
                    GDSettingsDialog::text(graphics, this.row(this.selection_GDSettingsDialog).description, x + this.bounds_GDSettingsDialog[15] + this.bounds_GDSettingsDialog[17] + 14, y + this.bounds_GDSettingsDialog[16] + this.bounds_GDSettingsDialog[18] / 2, int(0xbbcde4));
                    graphics.setFont(Font::getFont_jstatic(Font::FACE_SYSTEM, Font::STYLE_BOLD, 22));
                }
            }
            int left = x + this.bounds_GDSettingsDialog[3];
            int w = this.bounds_GDSettingsDialog[5];
            int h = this.bounds_GDSettingsDialog[6];
            int jo3; for (int i = this.first_GDSettingsDialog; (((jo3 = this.count()) == jo3 || true) && i < Math::min(jo3, this.first_GDSettingsDialog + this.capacity())); i++) {
                int top = y + this.top(i);
                int middle = top + h / 2;
                GDSettingsDialog::box(graphics, left, top, w, h, (i == this.selection_GDSettingsDialog ? accent : int(0x2a415e)));
                if (this.pause_GDSettingsDialog) {
                    GDSettingsDialog::center(graphics, this.buttons_GDSettingsDialog[i], left + w / 2, middle);
                } else {
                    GDSettingsDialog_Row@ row = this.row(i);
                    GDSettingsDialog_Item@ item = row.item;
                    GDSettingsDialog::text(graphics, row.caption, left + 16, middle, int(0xffffff));
                    if (item.kind == GDSettingsDialog::SLIDER) {
                        int track = left + w / 2;
                        int range = w / 2 - 100;
                        int fill = int(Math::round(range * (item.value - item.low) / Math::max((4722366482869645.0 / 1125899906842624.0 / 4194304.0), item.high - item.low)));
                        GDSettingsDialog::box(graphics, track, middle - 4, range, 8, int(0x101c2b));
                        if (fill > 0) {
                            GDSettingsDialog::box(graphics, track, middle - 4, fill, 8, int(0x88d9ed));
                        }
                        graphics.setColor(int(0xffffffff));
                        graphics.fillArc(track + fill - 8, middle - 8, 16, 16, 0, 360);
                        GDSettingsDialog::center(graphics, item.label(), left + w - 51, middle);
                    } else if (item.kind == GDSettingsDialog::TOGGLE) {
                        GDSettingsDialog::box(graphics, left + w - 108, top + 14, 90, h - 28, (0.5 <= item.value ? int(0x267958) : int(0x536079)));
                        GDSettingsDialog::center(graphics, item.label(), left + w - 63, middle);
                    } else {
                        GDSettingsDialog::center(graphics, "<  " + item.label() + "  >", left + 3 * w / 4, middle);
                    }
                }
            }
            } catch {
                @jfinally0 = jcatch();
            }
            graphics.setFont(original);
            graphics.setColor(color);
            if (jfinally0 !is null) { jthrow(jfinally0); }
        }
    }
}

namespace GDSettingsDialog
{
    const int SLIDER = 0;
    const int TOGGLE = 1;
    const int CHOICE = 2;

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_EMPTY = GDSettingsDialog().jinit_GDSettingsDialog(false, false, false, false, "", "", "", array<int>(0), array<string>(0));
        
        
        
    }

    GDSettingsDialog@ jcell_EMPTY;
    GDSettingsDialog@ get_EMPTY() property { jclinit(); return jcell_EMPTY; }
    void set_EMPTY(GDSettingsDialog@ value) property { jclinit(); @jcell_EMPTY = value; }
    

    bool contains(int[]@ bounds, int offset, int x, int y)
    {
        return x >= bounds[offset] && y >= bounds[offset + 1] && x < bounds[offset] + bounds[offset + 2] && y < bounds[offset + 1] + bounds[offset + 3];
    }
    

    void box(Graphics@ g, int left, int top, int w, int h, int color)
    {
        if (w <= 0 || h <= 0) {
            return;
        }
        g.setColor(int(0xff000000) | color);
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
    

    void text(Graphics@ g, string label, int left, int middle, int color)
    {
        g.setColor(int(0xff000000) | color);
        g.drawString(label, left, middle - g.getFont().getHeight() / 2, Graphics::TOP | Graphics::LEFT);
    }
    

    void center(Graphics@ g, string label, int x, int middle)
    {
        GDSettingsDialog::text(g, label, x - g.getFont().stringWidth(label) / 2, middle, int(0xffffff));
    }
}

class GDSettingsDialog_Values : JObjectBase
{
    HashMap@ settings_Values;
    string active_Values;
    AbeClientInformationInterface@ client_Values;

    // Java field initializers run after the super constructor
    void jfields_GDSettingsDialog_Values()
    {
        @this.settings_Values = HashMap().jinit_HashMap();
        this.active_Values = "";
        
    }

    GDSettingsDialog_Values@ jinit_GDSettingsDialog_Values()
    {
        this.jfields_GDSettingsDialog_Values();
        return this;
    }
        

        void bind(AbeClientInformationInterface@ client)
        {
            @this.client_Values = client;
        }
        

        void clear()
        {
            this.settings_Values.clear();
            this.active_Values = "";
        }
        

        GDSettingsDialog_Item@ register(GDInstructionState@ state, GDSettingsDialog@ dialog, GDSettingsDialog_Item@ item)
        {
            this.active_Values = dialog.storage_GDSettingsDialog;
            string key = this.active_Values + "/" + item.id;
            if (this.settings_Values.containsKey(jbox(key))) {
                return (cast<GDSettingsDialog_Item>(this.settings_Values.get(jbox(key))));
            }
            if (dialog.save_GDSettingsDialog && !this.active_Values.isEmpty()) {
                JSONObject@ record = state.load(this.active_Values, this.client_Values, true);
                if (record.has(item.id)) {
                    JObject@ entry = record.get(item.id);
                    JObject@ number = ((cast<JSONObject>(entry) !is null) ? (cast<JSONObject>(entry)).get("value") : entry);
                    item.assign(Double::parseDouble(number.toString()));
                }
            }
            this.settings_Values.put(jbox(key), item);
            return item;
        }
        

        void write(GDInstructionState@ state, GDSettingsDialog@ dialog, GDSettingsDialog_Item@ item)
        {
            this.active_Values = dialog.storage_GDSettingsDialog;
            if (dialog.save_GDSettingsDialog && !this.active_Values.isEmpty()) {
                auto jo1 = this.active_Values; auto jo2 = state.load(this.active_Values, this.client_Values, false); state.storeValue(jo1, jo2, item.id, Double::valueOf(item.value), this.client_Values);
            }
        }
        

        double number(string id)
        {
            string key = this.active_Values + "/" + id;
            return (this.settings_Values.containsKey(jbox(key)) ? (cast<GDSettingsDialog_Item>(this.settings_Values.get(jbox(key)))).value : 0);
        }
        

        string label(string id)
        {
            string key = this.active_Values + "/" + id;
            return (this.settings_Values.containsKey(jbox(key)) ? (cast<GDSettingsDialog_Item>(this.settings_Values.get(jbox(key)))).label() : "");
        }
}

class GDSettingsDialog_Item : JObjectBase
{
    int kind;
    string id;
    double low;
    double high;
    double step;
    double initial;
    string[]@ choices;
    string suffix;
    double value;
        

        GDSettingsDialog_Item@ jinit_GDSettingsDialog_Item(int kind, string id, double low, double high, double step, double initial, string[]@ choices, string suffix)
        {
            this.kind = kind;
            this.id = id;
            this.low = low;
            this.high = Math::max(low, high);
            this.step = (0.0 < step ? step : 1);
            this.initial = initial;
            @this.choices = choices;
            this.suffix = suffix;
            this.assign(initial);
            return this;
        }
        

        void assign(double requested)
        {
            double snapped = this.low + Math::round((this.step == 0 ? jdiv(this.step, (requested - this.low)) : (requested - this.low) / this.step)) * this.step;
            this.value = Math::max(this.low, Math::min(this.high, Math::round(snapped * 1000000.0) / 1000000.0));
        }
        

        string label()
        {
            if (this.kind == GDSettingsDialog::TOGGLE) {
                return (0.5 <= this.value ? "On" : "Off");
            }
            if (this.kind == GDSettingsDialog::CHOICE && int(this.choices.length()) > 0) {
                return String::trim(this.choices[int(jdoubleToInt(this.value))]);
            }
            return ((this.value == double(jdoubleToLong(this.value)) ? Long::toString(jdoubleToLong(this.value)) : Double::toString(this.value))) + this.suffix;
        }
}

class GDSettingsDialog_Row : JObjectBase
{
    GDSettingsDialog_Item@ item;
    string caption;
    string category;
    string description;

    // Java field initializers run after the super constructor
    void jfields_GDSettingsDialog_Row()
    {
        
        
        
        this.description = "";
    }
        

        GDSettingsDialog_Row@ jinit_GDSettingsDialog_Row(GDSettingsDialog_Item@ item, string caption, string category)
        {
            this.jfields_GDSettingsDialog_Row();
            @this.item = item;
            this.caption = caption;
            this.category = category;
            return this;
        }
}

