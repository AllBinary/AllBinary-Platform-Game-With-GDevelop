/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.ArrayList;
import java.util.HashMap;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.json.me.JSONObject;

/** Original dialog bounds and labels, shared settings by storage name. */
@groovy.transform.CompileStatic
public final class GDSettingsDialog {
    public static final GDSettingsDialog EMPTY = new GDSettingsDialog(false, false, false, false, '', '', '', new int[0], new String[0]);

    private static final int SLIDER = 0;

    private static final int TOGGLE = 1;

    private static final int CHOICE = 2;

    public static final class Values {
        private final HashMap<String, Item> settings = new HashMap<>();

        private String active = '';

        private AbeClientInformationInterface client;

        @groovy.transform.PackageScope void bind(final AbeClientInformationInterface client) {
            this.@client = client;
        }

        @groovy.transform.PackageScope void clear() {
            this.settings.clear();
            this.@active = '';
        }

        private Item register(final GDInstructionState state, final GDSettingsDialog dialog, final Item item) throws Exception {
            this.@active = dialog.@storage;
            final String key = this.active + '/' + item.@id;
            if (this.settings.containsKey(key)) {
                return this.settings.get(key);
            }
            if (dialog.@save && !this.active.isEmpty()) {
                final JSONObject record = state.load(this.active, this.client, true);
                if (record.has(item.@id)) {
                    final Object entry = record.get(item.@id);
                    final Object number = entry instanceof JSONObject ? (((JSONObject) entry)).get('value') : entry;
                    item.assign(Double.parseDouble(number.toString()));
                }
            }
            this.settings.put(key, item);
            return item;
        }

        private void write(final GDInstructionState state, final GDSettingsDialog dialog, final Item item) throws Exception {
            this.@active = dialog.@storage;
            if (dialog.@save && !this.active.isEmpty()) {
                state.storeValue(this.active, state.load(this.active, this.client, false), item.@id, item.@value, this.client);
            }
        }

        public double number(final String id) {
            final String key = this.active + '/' + id;
            return this.settings.containsKey(key) ? this.settings.get(key).@value : 0;
        }

        public String label(final String id) {
            final String key = this.active + '/' + id;
            return this.settings.containsKey(key) ? this.settings.get(key).label() : '';
        }

    }

    private static final class Item {
        @groovy.transform.PackageScope final int kind;

        @groovy.transform.PackageScope final String id;

        @groovy.transform.PackageScope final double low;

        @groovy.transform.PackageScope final double high;

        @groovy.transform.PackageScope final double step;

        @groovy.transform.PackageScope final double initial;

        @groovy.transform.PackageScope final String[] choices;

        @groovy.transform.PackageScope final String suffix;

        @groovy.transform.PackageScope double value;

        Item(final int kind, final String id, final double low, final double high, final double step, final double initial, final String[] choices, final String suffix) {
            this.@kind = kind;
            this.@id = id;
            this.@low = low;
            this.@high = Math.max(low, high);
            this.@step = step > 0 ? step : 1;
            this.@initial = initial;
            this.@choices = choices;
            this.@suffix = suffix;
            this.assign(initial);
        }

        @groovy.transform.PackageScope void assign(final double requested) {
            final double snapped = this.low + Math.round((requested - this.low) / this.step) * this.step;
            this.@value = Math.max(this.low, Math.min(this.high, Math.round(snapped * 1000000.0d) / 1000000.0d));
        }

        @groovy.transform.PackageScope String label() {
            if (this.kind == GDSettingsDialog.TOGGLE) {
                return this.value >= 0.5d ? 'On' : 'Off';
            }
            if (this.kind == GDSettingsDialog.CHOICE && this.choices.length > 0) {
                return this.choices[((int) this.value)].trim();
            }
            return (this.value == ((long) this.value) ? Long.toString(((long) this.value)) : Double.toString(this.value)) + this.suffix;
        }

    }

    private static final class Row {
        @groovy.transform.PackageScope final Item item;

        @groovy.transform.PackageScope final String caption;

        @groovy.transform.PackageScope final String category;

        @groovy.transform.PackageScope String description = '';

        Row(final Item item, final String caption, final String category) {
            this.@item = item;
            this.@caption = caption;
            this.@category = category;
        }

    }

    private final boolean pause;

    private final boolean freeze;

    private final boolean save;

    private final boolean closeOnEscape;

    private final String title;

    private final String storage;

    private final String resetLabel;

    private final int[] bounds;

    private final String[] buttons;

    private final ArrayList<Row> rows = new ArrayList<>();

    private final ArrayList<String> categories = new ArrayList<>();

    private int page;

    private int selection;

    private int first;

    private double previousScale = 1;

    private long lastInput = -1;

    private long changed = -1;

    private long moved = -1;

    private long closed = -1;

    private String clicked = '';

    public GDSettingsDialog(final boolean pause, final boolean freeze, final boolean save, final boolean closeOnEscape, final String title, final String storage, final String resetLabel, final int[] bounds, final String[] buttons) {
        this.@pause = pause;
        this.@freeze = freeze;
        this.@save = save;
        this.@closeOnEscape = closeOnEscape;
        this.@title = title;
        this.@storage = storage;
        this.@resetLabel = resetLabel;
        this.@bounds = bounds;
        this.@buttons = buttons;
    }

    private void add(final GDInstructionState state, final Item item, final String caption, final String category) throws Exception {
        for (final Row row : this.rows) {
            if (row.@item.@id.equals(item.@id)) {
                return;
            }
        }
        final Item shared = state.@dialogs.register(state, this, item);
        this.rows.add(new Row(shared, caption, category));
        if (!this.categories.contains(category)) {
            this.categories.add(category);
        }
    }

    @groovy.transform.PackageScope void slider(final GDInstructionState state, final String id, final String label, final double low, final double high, final double initial, final double step, final String suffix, final String group) throws Exception {
        this.add(state, new Item(GDSettingsDialog.SLIDER, id, low, high, step, initial, new String[0], suffix), label, group);
    }

    @groovy.transform.PackageScope void toggle(final GDInstructionState state, final String id, final String label, final boolean on, final String group) throws Exception {
        this.add(state, new Item(GDSettingsDialog.TOGGLE, id, 0, 1, 1, on ? 1 : 0, new String[0], ''), label, group);
    }

    @groovy.transform.PackageScope void choice(final GDInstructionState state, final String id, final String label, final String values, final int initial, final String group) throws Exception {
        final String[] options = values.split(',');
        this.add(state, new Item(GDSettingsDialog.CHOICE, id, 0, options.length - 1, 1, initial, options, ''), label, group);
    }

    @groovy.transform.PackageScope void describe(final String id, final String text) {
        for (final Row row : this.rows) {
            if (row.@item.@id.equals(id)) {
                row.@description = text;
            }
        }
    }

    public void reset(final GDGameLayer layer) {
        this.rows.clear();
        this.categories.clear();
        this.@lastInput = -1;
        this.@closed = -1;
        this.@moved = -1;
        this.@changed = -1;
        this.@clicked = '';
        layer.setVisible(false);
    }

    @groovy.transform.PackageScope void open(final GDInstructionState state, final GDGameLayer layer) {
        if (!layer.isVisible() && this.freeze) {
            this.@previousScale = state.@timeScale;
            state.@timeScale = 0;
        }
        if (!this.pause) {
            state.@dialogs.@active = this.storage;
        }
        this.@page = 0;
        this.@selection = 0;
        this.@first = 0;
        this.@lastInput = state.frameIndex();
        this.@closed = -1;
        this.@clicked = '';
        layer.setVisible(true);
    }

    private void close(final GDInstructionState state, final GDGameLayer layer) {
        if (this.freeze) {
            state.@timeScale = this.previousScale;
        }
        this.@closed = state.frameIndex();
        layer.setVisible(false);
    }

    public int page() {
        return this.page;
    }

    public int rowCount() {
        return this.rows.size();
    }

    public boolean wasClosed(final long frame) {
        return this.closed == frame;
    }

    public boolean moved(final long frame) {
        return this.moved == frame;
    }

    public boolean changed(final long frame) {
        return this.changed == frame;
    }

    public boolean clicked(final String name) {
        return !name.isEmpty() && this.clicked.equalsIgnoreCase(name);
    }

    private int count() {
        if (this.pause) {
            return this.buttons.length;
        }
        if (this.categories.isEmpty()) {
            return 0;
        }
        int count = 0;
        final String category = this.categories.get(this.page);
        for (final Row row : this.rows) {
            if (row.@category.equals(category)) {
                count++;
            }
        }
        return count;
    }

    private Row row(final int index) {
        final String category = this.categories.get(this.page);
        int current = 0;
        for (final Row row : this.rows) {
            if (row.@category.equals(category) && current++ == index) {
                return row;
            }
        }
        throw new IndexOutOfBoundsException('Settings row ' + index);
    }

    private int capacity() {
        if (this.pause) {
            return this.buttons.length;
        }
        return Math.max(1, Math.divideExact((this.bounds[22] + this.bounds[2]), (this.bounds[6] + this.bounds[2])));
    }

    private int top(final int index) {
        return this.bounds[4] + (index - this.first) * (this.bounds[6] + this.bounds[2]);
    }

    private static boolean contains(final int[] bounds, final int offset, final int x, final int y) {
        return x >= bounds[offset] && y >= bounds[offset + 1] && x < bounds[offset] + bounds[offset + 2] && y < bounds[offset + 1] + bounds[offset + 3];
    }

    private void adjust(final GDInstructionState state, final Item item, final double desired) throws Exception {
        final double previous = item.@value;
        item.assign(desired);
        if (previous != item.@value) {
            this.@changed = state.frameIndex();
            state.@dialogs.write(state, this, item);
        }
    }

    private void select(final GDInstructionState state, final int index) {
        if (this.selection != index) {
            this.@moved = state.frameIndex();
        }
        this.@selection = index;
        this.@first = Math.max(0, Math.min(this.first, index));
        if (index >= this.first + this.capacity()) {
            this.@first = index - this.capacity() + 1;
        }
    }

    public void input(final GDInstructionState state, final GDGameLayer layer) throws Exception {
        final long frame = state.frameIndex();
        if (this.lastInput == frame) {
            return;
        }
        this.@lastInput = frame;
        this.@clicked = '';
        if (!layer.isVisible()) {
            return;
        }
        final int px = state.dialogCoordinate(layer, true);
        final int py = state.dialogCoordinate(layer, false);
        if ((this.closeOnEscape && state.justPressed('Escape')) || (!this.pause && GDSettingsDialog.contains(this.bounds, 11, px, py))) {
            this.close(state, layer);
            return;
        }
        if (!this.pause) {
            if (GDSettingsDialog.contains(this.bounds, 15, px, py)) {
                for (final Row row : this.rows) {
                    this.adjust(state, row.@item, row.@item.@initial);
                }
                return;
            }
            if (this.categories.size() > 1 && py >= this.bounds[8] && py < this.bounds[8] + this.bounds[10] && px >= this.bounds[7]) {
                final int requested = Math.divideExact((px - this.bounds[7]), (this.bounds[9] + this.bounds[2]));
                if (requested < this.categories.size() && requested != this.page) {
                    this.@page = requested;
                    this.@first = 0;
                    this.@selection = 0;
                    this.@moved = frame;
                }
                return;
            }
        }
        final int count = this.count();
        if (count == 0) {
            return;
        }
        if (state.justPressed('Up') || state.justPressed('w')) {
            this.select(state, (this.selection + count - 1) % count);
        }
        if (state.justPressed('Down') || state.justPressed('s')) {
            this.select(state, (this.selection + 1) % count);
        }
        final int left = this.bounds[3];
        final int width = this.bounds[5];
        boolean hit = false;
        if (px >= left && px < left + width) {
            for (int i = this.first; i < Math.min(count, this.first + this.capacity()); i++) {
                if (py >= this.top(i) && py < this.top(i) + this.bounds[6]) {
                    this.select(state, i);
                    hit = true;
                    break;
                }
            }
        }
        final boolean confirm = state.justPressed('Return') || state.justPressed('Space');
        if (this.pause) {
            if (hit || confirm) {
                this.@clicked = this.buttons[this.selection];
                this.close(state, layer);
            }
            return;
        }
        final boolean previous = state.justPressed('Left') || state.justPressed('a');
        final boolean next = state.justPressed('Right') || state.justPressed('d');
        if (!hit && !previous && !next && !confirm) {
            return;
        }
        final Item item = this.row(this.selection).@item;
        if (item.@kind == GDSettingsDialog.TOGGLE) {
            this.adjust(state, item, item.@value >= 0.5d ? 0 : 1);
        } else if (item.@kind == GDSettingsDialog.CHOICE) {
            final int step = previous || hit && px < left + Math.divideExact(width * 3, 5) ? -1 : 1;
            final int size = item.@choices.length;
            if (size > 0) {
                this.adjust(state, item, (((int) item.@value) + size + step) % size);
            }
        } else if (hit) {
            final int sliderLeft = left + Math.divideExact(width, 2);
            final double fraction = (px - sliderLeft) / ((double) Math.max(1, Math.divideExact(width, 2) - 100));
            this.adjust(state, item, item.@low + (item.@high - item.@low) * Math.max(0, Math.min(1, fraction)));
        } else if (!confirm) {
            this.adjust(state, item, item.@value + (previous ? -item.@step : item.@step));
        }
    }

    @groovy.transform.PackageScope static void box(final Graphics g, final int left, final int top, final int w, final int h, final int color) {
        if (w <= 0 || h <= 0) {
            return;
        }
        g.setColor(((int) 0xff000000L) | color);
        // SWT fills rounded rectangles with the device background. These opaque strips use the selected color.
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

    @groovy.transform.PackageScope static void text(final Graphics g, final String label, final int left, final int middle, final int color) {
        g.setColor(((int) 0xff000000L) | color);
        g.drawString(label, left, middle - Math.divideExact(g.getFont().getHeight(), 2), Graphics.TOP | Graphics.LEFT);
    }

    @groovy.transform.PackageScope static void center(final Graphics g, final String label, final int x, final int middle) {
        GDSettingsDialog.text(g, label, x - Math.divideExact(g.getFont().stringWidth(label), 2), middle, 0xffffff);
    }

    public void paint(final Graphics graphics, final int x, final int y) {
        final Font original = graphics.getFont();
        final int color = graphics.getColor();
        final int width = this.bounds[0];
        final int height = this.bounds[1];
        final int accent = this.pause ? 0x9959ba : 0x316eaf;
        try {
            GDSettingsDialog.box(graphics, x + 16, y + 16, width - 32, height - 32, 0x172640);
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 30));
            GDSettingsDialog.center(graphics, this.title, x + Math.divideExact(width, 2), y + 58);
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22));
            if (!this.pause) {
                GDSettingsDialog.box(graphics, x + this.bounds[11], y + this.bounds[12], this.bounds[13], this.bounds[14], 0x953a64);
                GDSettingsDialog.center(graphics, 'X', x + this.bounds[11] + Math.divideExact(this.bounds[13], 2), y + this.bounds[12] + Math.divideExact(this.bounds[14], 2));
                if (this.categories.size() > 1) {
                    for (int i = 0; i < this.categories.size(); i++) {
                        final int left = x + this.bounds[7] + i * (this.bounds[9] + this.bounds[2]);
                        GDSettingsDialog.box(graphics, left, y + this.bounds[8], this.bounds[9], this.bounds[10], i == this.page ? accent : 0x324763);
                        GDSettingsDialog.center(graphics, this.categories.get(i), left + Math.divideExact(this.bounds[9], 2), y + this.bounds[8] + Math.divideExact(this.bounds[10], 2));
                    }
                }
                GDSettingsDialog.box(graphics, x + this.bounds[15], y + this.bounds[16], this.bounds[17], this.bounds[18], 0x804666);
                GDSettingsDialog.center(graphics, this.resetLabel, x + this.bounds[15] + Math.divideExact(this.bounds[17], 2), y + this.bounds[16] + Math.divideExact(this.bounds[18], 2));
                if (this.count() > 0 && !this.row(this.selection).@description.isEmpty() && width > 700) {
                    graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 18));
                    GDSettingsDialog.text(graphics, this.row(this.selection).@description, x + this.bounds[15] + this.bounds[17] + 14, y + this.bounds[16] + Math.divideExact(this.bounds[18], 2), 0xbbcde4);
                    graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22));
                }
            }
            final int left = x + this.bounds[3];
            final int w = this.bounds[5];
            final int h = this.bounds[6];
            for (int i = this.first; i < Math.min(this.count(), this.first + this.capacity()); i++) {
                final int top = y + this.top(i);
                final int middle = top + Math.divideExact(h, 2);
                GDSettingsDialog.box(graphics, left, top, w, h, i == this.selection ? accent : 0x2a415e);
                if (this.pause) {
                    GDSettingsDialog.center(graphics, this.buttons[i], left + Math.divideExact(w, 2), middle);
                } else {
                    final Row row = this.row(i);
                    final Item item = row.@item;
                    GDSettingsDialog.text(graphics, row.@caption, left + 16, middle, 0xffffff);
                    if (item.@kind == GDSettingsDialog.SLIDER) {
                        final int track = left + Math.divideExact(w, 2);
                        final int range = Math.divideExact(w, 2) - 100;
                        final int fill = ((int) Math.round(range * (item.@value - item.@low) / Math.max(0.000001d, item.@high - item.@low)));
                        GDSettingsDialog.box(graphics, track, middle - 4, range, 8, 0x101c2b);
                        if (fill > 0) {
                            GDSettingsDialog.box(graphics, track, middle - 4, fill, 8, 0x88d9ed);
                        }
                        graphics.setColor(((int) 0xffffffffL));
                        graphics.fillArc(track + fill - 8, middle - 8, 16, 16, 0, 360);
                        GDSettingsDialog.center(graphics, item.label(), left + w - 51, middle);
                    } else if (item.@kind == GDSettingsDialog.TOGGLE) {
                        GDSettingsDialog.box(graphics, left + w - 108, top + 14, 90, h - 28, item.@value >= 0.5d ? 0x267958 : 0x536079);
                        GDSettingsDialog.center(graphics, item.label(), left + w - 63, middle);
                    } else {
                        GDSettingsDialog.center(graphics, '<  ' + item.label() + '  >', left + Math.divideExact(3 * w, 4), middle);
                    }
                }
            }
        } finally {
            graphics.setFont(original);
            graphics.setColor(color);
        }
    }

}


