/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.ArrayList;
import java.util.HashMap;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDWorldImage;
import org.json.me.JSONObject;

/** An in-memory inventory and dialog for game tokens, with no payment or network API. */
@groovy.transform.CompileStatic
public final class GDShopDialog {
    public static final GDShopDialog EMPTY = new GDShopDialog('', false, false, new int[0]);

    public static final class Item {
        @groovy.transform.PackageScope final String id;

        @groovy.transform.PackageScope final String title;

        @groovy.transform.PackageScope final String description;

        @groovy.transform.PackageScope final String icon;

        @groovy.transform.PackageScope final String category;

        @groovy.transform.PackageScope final int base;

        @groovy.transform.PackageScope String currency = 'Coins';

        @groovy.transform.PackageScope String lockReason = '';

        @groovy.transform.PackageScope double multiplier = 1;

        @groovy.transform.PackageScope int level;

        @groovy.transform.PackageScope int max = 1;

        @groovy.transform.PackageScope boolean equip;

        @groovy.transform.PackageScope boolean locked;

        Item(final String id, final String title, final String description, final int price, final String icon, final String category) {
            this.@id = id;
            this.@title = title;
            this.@description = description;
            this.@base = Math.max(0, price);
            this.@icon = icon;
            this.@category = category;
        }

        public int price() {
            return ((int) Math.min(Integer.MAX_VALUE, Math.round(this.base * Math.pow(this.multiplier, this.level))));
        }

        @groovy.transform.PackageScope boolean maxed() {
            return this.max > 0 && this.level >= this.max;
        }

    }

    private final ArrayList<Item> items = new ArrayList<>();

    private final ArrayList<String> groups = new ArrayList<>();

    private final HashMap<String, Item> byId = new HashMap<>();

    private final HashMap<String, String> equipped = new HashMap<>();

    private final HashMap<String, Integer> balances = new HashMap<>();

    private final HashMap<String, GDWorldImage[]> icons = new HashMap<>();

    private final int[] bounds;

    private final String title;

    private final boolean counter;

    private final boolean autoEquip;

    private int page;

    private int offset;

    private int amount;

    private long last = -1;

    private long closed = -1;

    private String bought = '';

    private String failure = '';

    public GDShopDialog(final String title, final boolean counter, final boolean autoEquip, final int[] bounds) {
        this.@title = title;
        this.@counter = counter;
        this.@autoEquip = autoEquip;
        this.@bounds = bounds;
    }

    public void icon(final String key, final GDWorldImage[] texture) {
        this.icons.put(key, texture);
    }

    public int money(final String currency) {
        return this.balances.getOrDefault(currency, 0);
    }

    public int amount() {
        return this.amount;
    }

    public int count() {
        return this.items.size();
    }

    public int level(final String id) {
        return this.byId.containsKey(id) ? this.byId.get(id).@level : 0;
    }

    public String image(final String id) {
        return this.byId.containsKey(id) ? this.byId.get(id).@icon : '';
    }

    public String equipped(final String group) {
        return this.equipped.getOrDefault(group, '');
    }

    public String failure() {
        return this.failure;
    }

    @groovy.transform.PackageScope String bought() {
        return this.bought;
    }

    @groovy.transform.PackageScope boolean closed(final long frame) {
        return this.closed == frame;
    }

    @groovy.transform.PackageScope boolean known(final String id) {
        return this.byId.containsKey(id);
    }

    @groovy.transform.PackageScope Item item(final String id) {
        return this.byId.get(id);
    }

    @groovy.transform.PackageScope void money(final String currency, final int total) {
        this.balances.put(currency, Math.max(0, total));
    }

    @groovy.transform.PackageScope void amount(final int total) {
        this.@amount = Math.max(0, total);
    }

    public void reset(final GDGameLayer layer) {
        this.items.clear();
        this.groups.clear();
        this.byId.clear();
        this.equipped.clear();
        this.balances.clear();
        this.@amount = 0;
        this.@closed = -1;
        this.@last = -1;
        this.@bought = '';
        this.@failure = '';
        layer.setVisible(this.counter);
    }

    @groovy.transform.PackageScope void add(final String id, final String title, final String description, final int price, final String icon, final String category) {
        if (id.isEmpty() || this.byId.containsKey(id)) {
            return;
        }
        final Item item = new Item(id, title, description, price, icon, category);
        this.items.add(item);
        this.byId.put(id, item);
        if (!this.groups.contains(category)) {
            this.groups.add(category);
        }
    }

    @groovy.transform.PackageScope void equip(final Item item) {
        if (item.@equip && item.@level > 0) {
            this.equipped.put(item.@category, item.@id);
        }
    }

    @groovy.transform.PackageScope String save() throws Exception {
        final JSONObject data = new JSONObject();
        for (final Item item : this.items) {
            if (item.@level <= 0) {
                continue;
            }
            final JSONObject state = new JSONObject();
            state.put('level', item.@level);
            state.put('equipped', item.@id.equals(this.equipped(item.@category)));
            data.put(item.@id, state);
        }
        return data.toString();
    }

    @groovy.transform.PackageScope void load(final String saved) throws Exception {
        if (saved.isEmpty()) {
            return;
        }
        final JSONObject data = new JSONObject(saved);
        for (final Item item : this.items) {
            if (!data.has(item.@id)) {
                continue;
            }
            final JSONObject fields = data.getJSONObject(item.@id);
            item.@level = Math.max(0, fields.getInt('level'));
            if (fields.getBoolean('equipped')) {
                this.equip(item);
            }
        }
    }

    @groovy.transform.PackageScope void open(final GDGameLayer layer, final long frame) {
        this.@page = 0;
        this.@offset = 0;
        this.@bought = '';
        this.@failure = '';
        this.@last = frame;
        this.@closed = -1;
        layer.setVisible(true);
    }

    private void spendTokens(final Item item) {
        if (item.@locked) {
            this.@failure = 'Locked';
            return;
        }
        if (item.maxed()) {
            if (item.@equip) {
                this.equip(item);
            } else {
                this.@failure = 'MaxLevel';
            }
            return;
        }
        final int funds = this.money(item.@currency);
        final int price = item.price();
        if (funds < price) {
            this.@failure = 'NotEnoughMoney';
            return;
        }
        this.money(item.@currency, funds - price);
        item.@level++;
        if (this.autoEquip) {
            this.equip(item);
        }
        this.@bought = item.@id;
    }

    private boolean current(final Item item) {
        return this.groups.isEmpty() || this.groups.get(this.page).equals(item.@category);
    }

    private int columns() {
        return Math.max(1, this.bounds[2]);
    }

    private int rowHeight() {
        return this.columns() > 1 ? Math.min(this.bounds[8], Math.divideExact((this.bounds[20] - this.bounds[3]), 2)) : this.bounds[8];
    }

    private int capacity() {
        return this.columns() * Math.max(1, Math.divideExact((this.bounds[20] + this.bounds[3]), (this.rowHeight() + this.bounds[3])));
    }

    private int left(final int index) {
        return this.bounds[5] + index % this.columns() * (this.bounds[7] + this.bounds[4]);
    }

    private int top(final int index) {
        return this.bounds[6] + Math.divideExact(index, this.columns()) * (this.rowHeight() + this.bounds[3]);
    }

    private int visibleCount() {
        int size = 0;
        for (final Item item : this.items) {
            if (this.current(item)) {
                size++;
            }
        }
        return size;
    }

    @groovy.transform.PackageScope void input(final GDInstructionState state, final GDGameLayer layer) {
        if (this.counter || this.last == state.frameIndex()) {
            return;
        }
        this.@last = state.frameIndex();
        this.@bought = '';
        this.@failure = '';
        if (!layer.isVisible()) {
            return;
        }
        final int x = state.dialogCoordinate(layer, true);
        final int y = state.dialogCoordinate(layer, false);
        if (state.justPressed('Escape') || (x >= this.bounds[13] && x < this.bounds[13] + this.bounds[15] && y >= this.bounds[14] && y < this.bounds[14] + this.bounds[16])) {
            this.@closed = this.last;
            layer.setVisible(false);
            return;
        }
        if (this.groups.size() > 1 && x >= this.bounds[9] && y >= this.bounds[10] && y < this.bounds[10] + this.bounds[12]) {
            final int tab = Math.divideExact((x - this.bounds[9]), (this.bounds[11] + this.bounds[4]));
            if (tab < this.groups.size()) {
                this.@page = tab;
                this.@offset = 0;
            }
            return;
        }
        final int size = this.visibleCount();
        if (size > this.capacity()) {
            final boolean edge = x >= this.bounds[0] - 66 && x < this.bounds[0] && y >= this.bounds[6];
            if (state.justPressed('Up') || (edge && y < Math.divideExact(this.bounds[1], 2))) {
                this.@offset = Math.max(0, this.offset - this.columns());
                return;
            }
            if (state.justPressed('Down') || edge) {
                if (this.offset + this.capacity() < size) {
                    this.@offset += this.columns();
                }
                return;
            }
        }
        if (x < 0 || y < 0) {
            return;
        }
        int available = 0;
        for (final Item item : this.items) {
            if (!this.current(item)) {
                continue;
            }
            final int index = available++ - this.offset;
            if (index < 0) {
                continue;
            }
            if (index >= this.capacity()) {
                break;
            }
            final int left = this.left(index);
            final int top = this.top(index);
            if (x >= left && x < left + this.bounds[7] && y >= top && y < top + this.rowHeight()) {
                this.spendTokens(item);
                return;
            }
        }
    }

    private void glyph(final Graphics g, final String key, final int x, final int y, final int size) {
        if (this.icons.containsKey(key)) {
            this.icons.get(key)[0].draw(g, x, y, 0, size, size);
        }
    }

    private void paintRow(final Graphics g, final Item item, final int left, final int top) {
        final int w = this.bounds[7];
        final int h = this.rowHeight();
        GDSettingsDialog.box(g, left, top, w, h, item.@locked ? 0x503b54 : 0x283f5e);
        final String state = item.@locked ? item.@lockReason : item.maxed() ? (item.@id.equals(this.equipped(item.@category)) ? 'Equipped' : item.@equip ? 'Equip' : 'Owned') : item.price() + ' ' + item.@currency;
        if (this.columns() == 1) {
            this.glyph(g, item.@icon, left + 14, top + Math.divideExact((h - 54), 2), 54);
            GDSettingsDialog.text(g, item.@title + (item.@max > 1 ? '   ' + item.@level + '/' + item.@max : ''), left + 86, top + Math.divideExact(h, 3), 0xffffff);
            GDSettingsDialog.text(g, item.@description, left + 86, top + Math.divideExact(2 * h, 3), 0x99c4ef);
            GDSettingsDialog.box(g, left + w - 177, top + 16, 158, h - 32, item.@locked ? 0x7e4863 : 0x1b7260);
            GDSettingsDialog.center(g, state, left + w - 98, top + Math.divideExact(h, 2));
        } else {
            final int center = left + Math.divideExact(w, 2);
            this.glyph(g, item.@icon, center - 40, top + 22, 80);
            GDSettingsDialog.center(g, item.@title, center, top + 122);
            GDSettingsDialog.box(g, left + 8, top + h - 63, w - 16, 50, 0x1b7260);
            GDSettingsDialog.center(g, state, center, top + h - 38);
        }
    }

    public static void paintNotice(final Graphics g, final int x, final int y, final String message) {
        final Font font = g.getFont();
        final int color = g.getColor();
        try {
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 26));
            final int w = g.getFont().stringWidth(message) + 22;
            GDSettingsDialog.box(g, x - Math.divideExact(w, 2), y - 20, w, 40, 0x18354e);
            GDSettingsDialog.center(g, message, x, y);
        } finally {
            g.setFont(font);
            g.setColor(color);
        }
    }

    public void paint(final Graphics g, final int x, final int y) {
        final Font original = g.getFont();
        final int color = g.getColor();
        final int width = this.bounds[0];
        final int height = this.bounds[1];
        try {
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22));
            if (this.counter) {
                GDSettingsDialog.box(g, x + 5, y + 5, width - 10, height - 10, 0x162944);
                this.glyph(g, this.title, x + 13, y + 7, 32);
                GDSettingsDialog.text(g, Integer.toString(this.amount), x + 51, y + Math.divideExact(height, 2), 0xffffff);
                return;
            }
            GDSettingsDialog.box(g, x + 15, y + 15, width - 30, height - 30, 0x18263a);
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 30));
            GDSettingsDialog.text(g, this.title, x + this.bounds[5], y + 64, 0xffffff);
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22));
            GDSettingsDialog.text(g, 'Coins ' + this.money('Coins') + '     Gems ' + this.money('Gems'), x + Math.divideExact(width, 2), y + 64, 0xfadb77);
            GDSettingsDialog.box(g, x + this.bounds[13], y + this.bounds[14], this.bounds[15], this.bounds[16], 0x9b4564);
            GDSettingsDialog.center(g, 'X', x + this.bounds[13] + Math.divideExact(this.bounds[15], 2), y + this.bounds[14] + Math.divideExact(this.bounds[16], 2));
            if (this.groups.size() > 1) {
                for (int i = 0; i < this.groups.size(); i++) {
                    final int tab = x + this.bounds[9] + i * (this.bounds[11] + this.bounds[4]);
                    GDSettingsDialog.box(g, tab, y + this.bounds[10], this.bounds[11], this.bounds[12], this.page == i ? 0x3574aa : 0x324763);
                    GDSettingsDialog.center(g, this.groups.get(i), tab + Math.divideExact(this.bounds[11], 2), y + this.bounds[10] + Math.divideExact(this.bounds[12], 2));
                }
            }
            int available = 0;
            for (final Item item : this.items) {
                if (!this.current(item)) {
                    continue;
                }
                final int index = available++ - this.offset;
                if (index < 0) {
                    continue;
                }
                if (index >= this.capacity()) {
                    break;
                }
                this.paintRow(g, item, x + this.left(index), y + this.top(index));
            }
            final int count = this.visibleCount();
            if (count > this.capacity()) {
                final int edge = x + width - 61;
                GDSettingsDialog.box(g, edge, y + this.bounds[6], 39, 50, 0x316eaf);
                GDSettingsDialog.center(g, '^', edge + 20, y + this.bounds[6] + 25);
                GDSettingsDialog.box(g, edge, y + height - 89, 39, 50, 0x316eaf);
                GDSettingsDialog.center(g, 'v', edge + 20, y + height - 64);
                GDSettingsDialog.text(g, (this.offset + 1) + ' - ' + Math.min(count, this.offset + this.capacity()) + ' / ' + count, x + this.bounds[5], y + 139, 0xb5deff);
            }
        } finally {
            g.setFont(original);
            g.setColor(color);
        }
    }

}


