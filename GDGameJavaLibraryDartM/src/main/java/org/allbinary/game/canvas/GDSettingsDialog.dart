// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/java/util/HashMap.dart';
import 'package:allbinary/javax/microedition/lcdui/Font.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.dart';
import 'package:allbinary/org/json/me/JSONObject.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';

// Original dialog bounds and labels, shared settings by storage name. 
class GDSettingsDialog {
    static final GDSettingsDialog EMPTY = GDSettingsDialog(false, false, false, false, "", "", "", jTagJavaArray('INT', List<int>.filled(0, 0)), List<String?>.filled(0, null));
    static const int SLIDER = 0;
    static const int TOGGLE = 1;
    static const int CHOICE = 2;
    bool pause = false;
    bool freeze = false;
    bool save = false;
    bool closeOnEscape = false;
    late String title;
    late String storage;
    late String resetLabel;
    dynamic bounds;
    late List<String?> buttons;
    late ArrayList rows;
    late ArrayList categories;
    int page_jfield = 0;
    int selection = 0;
    int first = 0;
    double previousScale = 0.0;
    int lastInput = 0;
    int changed_jfield = 0;
    int moved_jfield = 0;
    int closed = 0;
    late String clicked_jfield;

    // Java field initializers run after the base constructor
    void initFieldsGDSettingsDialog() {
    
    
    
    
    
    
    
    
    
    this.rows = ArrayList();
    this.categories = ArrayList();
    this.page_jfield = 0;
    this.selection = 0;
    this.first = 0;
    this.previousScale = 1.0;
    this.lastInput = -1;
    this.changed_jfield = -1;
    this.moved_jfield = -1;
    this.closed = -1;
    this.clicked_jfield = "";
    }
    

    GDSettingsDialog(bool pause, bool freeze, bool save, bool closeOnEscape, String title, String storage, String resetLabel, List<int> bounds, List<String?> buttons) {
        this.initFieldsGDSettingsDialog();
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
    

    void add(dynamic state, dynamic item, dynamic caption, dynamic category) {
        for (Row row in jiterate<Row>(this.rows)) {
            if ((row.item.id == item.id)) {
                return;
            }
        }
        final Item shared = state.dialogs.register(state, this, item);
        this.rows.add(Row(shared, caption, category));
        if (!this.categories.contains(category)) {
            this.categories.add(category);
        }
    }
    

    void slider(GDInstructionState state, dynamic id, dynamic label, double low, double high, double initial, double step, dynamic suffix, dynamic group) {
        this.add(state, Item(GDSettingsDialog.SLIDER, id, low, high, step, initial, List<String?>.filled(0, null), suffix), label, group);
    }
    

    void toggle(GDInstructionState state, dynamic id, dynamic label, bool on, dynamic group) {
        this.add(state, Item(GDSettingsDialog.TOGGLE, id, 0.0, 1.0, 1.0, ((on ? 1 : 0)).toDouble(), List<String?>.filled(0, null), ""), label, group);
    }
    

    void choice(GDInstructionState state, dynamic id, dynamic label, dynamic values, int initial, dynamic group) {
        final List<String?> options = JString.split(values, ",");
        this.add(state, Item(GDSettingsDialog.CHOICE, id, 0.0, (options.length - 1).toDouble(), 1.0, (initial).toDouble(), options, ""), label, group);
    }
    

    void describe(dynamic id, dynamic text) {
        for (Row row in jiterate<Row>(this.rows)) {
            if ((row.item.id == id)) {
                row.description = text;
            }
        }
    }
    

    void reset(GDGameLayer layer) {
        this.rows.clear();
        this.categories.clear();
        this.lastInput = -1;
        this.closed = -1;
        this.moved_jfield = -1;
        this.changed_jfield = -1;
        this.clicked_jfield = "";
        layer.setVisible(false);
    }
    

    void open(GDInstructionState state, GDGameLayer layer) {
        if (!layer.isVisible() && this.freeze) {
            this.previousScale = state.timeScale;
            state.timeScale = 0.0;
        }
        if (!this.pause) {
            state.dialogs.active = this.storage;
        }
        this.page_jfield = 0;
        this.selection = 0;
        this.first = 0;
        this.lastInput = state.frameIndex();
        this.closed = -1;
        this.clicked_jfield = "";
        layer.setVisible(true);
    }
    

    void close(dynamic state, GDGameLayer layer) {
        if (this.freeze) {
            state.timeScale = this.previousScale;
        }
        this.closed = state.frameIndex();
        layer.setVisible(false);
    }
    

    int page() {
        return this.page_jfield;
    }
    

    int rowCount() {
        return this.rows.size();
    }
    

    bool wasClosed(int frame) {
        return this.closed == frame;
    }
    

    bool moved(int frame) {
        return this.moved_jfield == frame;
    }
    

    bool changed(int frame) {
        return this.changed_jfield == frame;
    }
    

    bool clicked(dynamic name) {
        return !name.isEmpty && (this.clicked_jfield.toLowerCase() == name.toLowerCase());
    }
    

    int count() {
        if (this.pause) {
            return this.buttons.length;
        }
        if (this.categories.isEmpty()) {
            return 0;
        }
        int count = 0;
        final String category = this.categories.get(this.page_jfield);
        for (Row row in jiterate<Row>(this.rows)) {
            if ((row.category == category)) {
                count = jint(count + 1);
            }
        }
        return count;
    }
    

    Row row(int index) {
        final String category = this.categories.get(this.page_jfield);
        int current = 0;
        for (Row row in jiterate<Row>(this.rows)) {
            if ((row.category == category) && jold(current, current = jint(current + 1)) == index) {
                return row;
            }
        }
        throw JException('IndexOutOfBoundsException', "Settings row " + jstr(index));
    }
    

    int capacity() {
        if (this.pause) {
            return this.buttons.length;
        }
        return JMath.maxInt(1, jint(jint((this.bounds[22] + (this.bounds[2] as int))) ~/ jint((this.bounds[6] + (this.bounds[2] as int)))));
    }
    

    int top(int index) {
        return jint(this.bounds[4] + (index - this.first) * ((this.bounds[6] + (this.bounds[2] as int)) as int));
    }
    

    static bool contains(List<int> bounds, int offset, int x, int y) {
        return x >= bounds[offset] && y >= bounds[offset + 1] && x < jint(bounds[offset] + (bounds[offset + 2] as int)) && y < jint(bounds[offset + 1] + (bounds[offset + 3] as int));
    }
    

    void adjust(dynamic state, Item item, double desired) {
        final double previous = item.value;
        item.assign(desired);
        if (previous != item.value) {
            this.changed_jfield = state.frameIndex();
            state.dialogs.write(state, this, item);
        }
    }
    

    void select(dynamic state, int index) {
        if (this.selection != index) {
            this.moved_jfield = state.frameIndex();
        }
        this.selection = index;
        this.first = JMath.maxInt(0, (this.first < index ? this.first : index));
        if (index >= jint(this.first + (this.capacity() as int))) {
            this.first = jint(index - (this.capacity() as int) + 1);
        }
    }
    

    void input(dynamic state, GDGameLayer layer) {
        final int frame = state.frameIndex();
        if (this.lastInput == frame) {
            return;
        }
        this.lastInput = frame;
        this.clicked_jfield = "";
        if (!layer.isVisible()) {
            return;
        }
        final int px = state.dialogCoordinate(layer, true);
        final int py = state.dialogCoordinate(layer, false);
        if ((this.closeOnEscape && state.justPressed("Escape")) || (!this.pause && GDSettingsDialog.contains(this.bounds, 11, px, py))) {
            this.close(state, layer);
            return;
        }
        if (!this.pause) {
            if (GDSettingsDialog.contains(this.bounds, 15, px, py)) {
                for (Row row in jiterate<Row>(this.rows)) {
                    this.adjust(state, row.item, row.item.initial);
                }
                return;
            }
            if (this.categories.size() > 1 && py >= this.bounds[8] && py < jint(this.bounds[8] + (this.bounds[10] as int)) && px >= this.bounds[7]) {
                final int requested = jint(jint((px - (this.bounds[7] as int))) ~/ jint((this.bounds[9] + (this.bounds[2] as int))));
                if (requested < this.categories.size() && requested != this.page_jfield) {
                    this.page_jfield = requested;
                    this.first = 0;
                    this.selection = 0;
                    this.moved_jfield = frame;
                }
                return;
            }
        }
        final int count = this.count();
        if (count == 0) {
            return;
        }
        if (state.justPressed("Up") || state.justPressed("w")) {
            this.select(state, (jint((this.selection + count - 1))).remainder(count));
        }
        if (state.justPressed("Down") || state.justPressed("s")) {
            this.select(state, (jint((this.selection + 1))).remainder(count));
        }
        final int left = this.bounds[3];
        final int width = this.bounds[5];
        bool hit = false;
        if (px >= left && px < jint(left + width)) {
            for (int i = this.first; i < JMath.minInt(count, jint(this.first + (this.capacity() as int))); i++) {
                if (py >= this.top(i) && py < jint(this.top(i) + (this.bounds[6] as int))) {
                    this.select(state, i);
                    hit = true;
                    break;
                }
            }
        }
        final bool confirm = state.justPressed("Return") || state.justPressed("Space");
        if (this.pause) {
            if (hit || confirm) {
                this.clicked_jfield = (this.buttons[this.selection] as dynamic);
                this.close(state, layer);
            }
            return;
        }
        final bool previous = state.justPressed("Left") || state.justPressed("a");
        final bool next = state.justPressed("Right") || state.justPressed("d");
        if (!hit && !previous && !next && !confirm) {
            return;
        }
        final Item item = this.row(this.selection).item;
        if (item.kind == GDSettingsDialog.TOGGLE) {
            this.adjust(state, item, ((item.value >= 0.5 ? 0 : 1)).toDouble());
        } else if (item.kind == GDSettingsDialog.CHOICE) {
            final int step = (previous || hit && px < jint(left + jint(width * 3) ~/ 5) ? -1 : 1);
            final int size = item.choices.length;
            if (size > 0) {
                this.adjust(state, item, ((jint((JMath.toInt32(item.value) + size + step))).remainder(size)).toDouble());
            }
        } else if (hit) {
            final int sliderLeft = jint(left + width ~/ 2);
            final double fraction = (jint((px - sliderLeft))).toDouble() / (JMath.maxInt(1, width ~/ 2 - 100)).toDouble();
            this.adjust(state, item, item.low + (item.high - item.low) * JMath.maxDouble(0.0, JMath.minDouble(1.0, fraction)));
        } else if (!confirm) {
            this.adjust(state, item, item.value + ((previous ? -item.step : item.step)));
        }
    }
    

    static void box(dynamic g, int left, int top, int w, int h, int color) {
        if (w <= 0 || h <= 0) {
            return;
        }
        g.setColor(-16777216 | color);
        if (w < 12 || h < 12) {
            g.fillRect(left, top, w, h);
            return;
        }
        g.fillRect(left, jint(top + 4), w, jint(h - 8));
        g.fillRect(jint(left + 1), jint(top + 2), jint(w - 2), 2);
        g.fillRect(jint(left + 1), jint(top + h - 4), jint(w - 2), 2);
        g.fillRect(jint(left + 2), jint(top + 1), jint(w - 4), 1);
        g.fillRect(jint(left + 2), jint(top + h - 2), jint(w - 4), 1);
        g.fillRect(jint(left + 4), top, jint(w - 8), 1);
        g.fillRect(jint(left + 4), jint(top + h - 1), jint(w - 8), 1);
    }
    

    static void text(dynamic g, dynamic label, int left, int middle, int color) {
        g.setColor(-16777216 | color);
        g.drawString(label, left, jint(middle - (g.getFont().getHeight() ~/ 2 as int)), Graphics.TOP | Graphics.LEFT);
    }
    

    static void center(dynamic g, dynamic label, int x, int middle) {
        GDSettingsDialog.text(g, label, jint(x - (g.getFont().stringWidth(label) ~/ 2 as int)), middle, 0xffffff);
    }
    

    void paint(dynamic graphics, int x, int y) {
        final dynamic original = graphics.getFont();
        final int color = graphics.getColor();
        final int width = this.bounds[0];
        final int height = this.bounds[1];
        final int accent = (this.pause ? 0x9959ba : 0x316eaf);
        try {
            GDSettingsDialog.box(graphics, jint(x + 16), jint(y + 16), jint(width - 32), jint(height - 32), 0x172640);
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 30));
            GDSettingsDialog.center(graphics, this.title, jint(x + width ~/ 2), jint(y + 58));
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22));
            if (!this.pause) {
                GDSettingsDialog.box(graphics, jint(x + (this.bounds[11] as int)), jint(y + (this.bounds[12] as int)), this.bounds[13], this.bounds[14], 0x953a64);
                GDSettingsDialog.center(graphics, "X", jint(x + (this.bounds[11] as int) + (this.bounds[13] ~/ 2 as int)), jint(y + (this.bounds[12] as int) + (this.bounds[14] ~/ 2 as int)));
                if (this.categories.size() > 1) {
                    for (int i = 0; i < this.categories.size(); i++) {
                        final int left = jint(x + (this.bounds[7] as int) + i * ((this.bounds[9] + (this.bounds[2] as int)) as int));
                        GDSettingsDialog.box(graphics, left, jint(y + (this.bounds[8] as int)), this.bounds[9], this.bounds[10], (i == this.page_jfield ? accent : 0x324763));
                        GDSettingsDialog.center(graphics, this.categories.get(i), jint(left + (this.bounds[9] ~/ 2 as int)), jint(y + (this.bounds[8] as int) + (this.bounds[10] ~/ 2 as int)));
                    }
                }
                GDSettingsDialog.box(graphics, jint(x + (this.bounds[15] as int)), jint(y + (this.bounds[16] as int)), this.bounds[17], this.bounds[18], 0x804666);
                GDSettingsDialog.center(graphics, this.resetLabel, jint(x + (this.bounds[15] as int) + (this.bounds[17] ~/ 2 as int)), jint(y + (this.bounds[16] as int) + (this.bounds[18] ~/ 2 as int)));
                if (this.count() > 0 && !this.row(this.selection).description.isEmpty && width > 700) {
                    graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 18));
                    GDSettingsDialog.text(graphics, this.row(this.selection).description, jint(x + (this.bounds[15] as int) + (this.bounds[17] as int) + 14), jint(y + (this.bounds[16] as int) + (this.bounds[18] ~/ 2 as int)), 0xbbcde4);
                    graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22));
                }
            }
            final int left = jint(x + (this.bounds[3] as int));
            final int w = this.bounds[5];
            final int h = this.bounds[6];
            for (int i = this.first; i < JMath.minInt(this.count(), jint(this.first + (this.capacity() as int))); i++) {
                final int top = jint(y + (this.top(i) as int));
                final int middle = jint(top + h ~/ 2);
                GDSettingsDialog.box(graphics, left, top, w, h, (i == this.selection ? accent : 0x2a415e));
                if (this.pause) {
                    GDSettingsDialog.center(graphics, (this.buttons[i] as dynamic), jint(left + w ~/ 2), middle);
                } else {
                    final Row row = this.row(i);
                    final Item item = row.item;
                    GDSettingsDialog.text(graphics, row.caption, jint(left + 16), middle, 0xffffff);
                    if (item.kind == GDSettingsDialog.SLIDER) {
                        final int track = jint(left + w ~/ 2);
                        final int range = w ~/ 2 - 100;
                        final int fill = jint(JMath.round((range).toDouble() * (item.value - item.low) / JMath.maxDouble(0.000001, item.high - item.low)));
                        GDSettingsDialog.box(graphics, track, jint(middle - 4), range, 8, 0x101c2b);
                        if (fill > 0) {
                            GDSettingsDialog.box(graphics, track, jint(middle - 4), fill, 8, 0x88d9ed);
                        }
                        graphics.setColor(-1);
                        graphics.fillArc(jint(track + fill - 8), jint(middle - 8), 16, 16, 0, 360);
                        GDSettingsDialog.center(graphics, item.label(), jint(left + w - 51), middle);
                    } else if (item.kind == GDSettingsDialog.TOGGLE) {
                        GDSettingsDialog.box(graphics, jint(left + w - 108), jint(top + 14), 90, jint(h - 28), (item.value >= 0.5 ? 0x267958 : 0x536079));
                        GDSettingsDialog.center(graphics, item.label(), jint(left + w - 63), middle);
                    } else {
                        GDSettingsDialog.center(graphics, "<  " + jstr(item.label()) + "  >", jint(left + jint(3 * w) ~/ 4), middle);
                    }
                }
            }
        } finally {
            graphics.setFont(original);
            graphics.setColor(color);
        }
    }
}

class Values {
    late HashMap settings;
    dynamic active;
    late AbeClientInformationInterface client;

    // Java field initializers run after the base constructor
    void initFieldsValues() {
        this.settings = HashMap();
        this.active = "";
        
    }

    Values() {
        this.initFieldsValues();
    }
        

        void bind(AbeClientInformationInterface client) {
            this.client = client;
        }
        

        void clear() {
            this.settings.clear();
            this.active = "";
        }
        

        dynamic register(dynamic state, GDSettingsDialog dialog, dynamic item) {
            this.active = dialog.storage;
            final String key = jstr(this.active) + "/" + jfieldstr(() => item.id);
            if (this.settings.containsKey(key)) {
                return this.settings.get(key);
            }
            if (dialog.save && !this.active.isEmpty) {
                final JSONObject record = state.load(this.active, this.client, true);
                if (record.has(item.id)) {
                    final dynamic entry = record.get(item.id);
                    final dynamic number = ((entry is JSONObject) ? ((entry as JSONObject)).get("value") : entry);
                    item.assign(Double.parseDouble(jToString(number)));
                }
            }
            this.settings.put(key, item);
            return item;
        }
        

        void write(dynamic state, dynamic dialog, dynamic item) {
            this.active = dialog.storage;
            if (dialog.save && !this.active.isEmpty) {
                state.storeValue(this.active, state.load(this.active, this.client, false), item.id, item.value, this.client);
            }
        }
        

        double number(dynamic id) {
            final String key = jstr(this.active) + "/" + jstr(id);
            return (this.settings.containsKey(key) ? this.settings.get(key).value : 0.0);
        }
        

        String label(dynamic id) {
            final String key = jstr(this.active) + "/" + jstr(id);
            return (this.settings.containsKey(key) ? this.settings.get(key).label() : "");
        }
}

class Item {
    int kind = 0;
    dynamic id;
    double low = 0.0;
    double high = 0.0;
    double step = 0.0;
    double initial = 0.0;
    late List<String?> choices;
    dynamic suffix;
    double value = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsItem() {
        
        
        
        
        
        
        
        
        this.value = 0.0;
    }
        

        Item(int kind, dynamic id, double low, double high, double step, double initial, List<String?> choices, dynamic suffix) {
            this.initFieldsItem();
            this.kind = kind;
            this.id = id;
            this.low = low;
            this.high = JMath.maxDouble(low, high);
            this.step = (step > 0.0 ? step : 1.0);
            this.initial = initial;
            this.choices = choices;
            this.suffix = suffix;
            this.assign(initial);
        }
        

        void assign(double requested) {
            final double snapped = this.low + (JMath.round((requested - this.low) / this.step)).toDouble() * this.step;
            this.value = JMath.maxDouble(this.low, JMath.minDouble(this.high, (JMath.round(snapped * 1000000.0)).toDouble() / 1000000.0));
        }
        

        String label() {
            if (this.kind == GDSettingsDialog.TOGGLE) {
                return (this.value >= 0.5 ? "On" : "Off");
            }
            if (this.kind == GDSettingsDialog.CHOICE && this.choices.length > 0) {
                return this.choices[JMath.toInt32(this.value)]!.trim();
            }
            return jstr(((this.value == (JMath.toInt64(this.value)).toDouble() ? jstr(JMath.toInt64(this.value)) : jdstr(this.value)))) + jstr(this.suffix);
        }
}

class Row {
    dynamic item;
    dynamic caption;
    dynamic category;
    late String description;

    // Java field initializers run after the base constructor
    void initFieldsRow() {
        
        
        
        this.description = "";
    }
        

        Row(Item item, dynamic caption, dynamic category) {
            this.initFieldsRow();
            this.item = item;
            this.caption = caption;
            this.category = category;
        }
}

