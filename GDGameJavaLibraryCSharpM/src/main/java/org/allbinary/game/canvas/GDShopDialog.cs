// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using Font = javax.microedition.lcdui.Font;
using Graphics = javax.microedition.lcdui.Graphics;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using GDWorldImage = org.allbinary.game.layer.GDWorldImage;
using JSONObject = org.json.me.JSONObject;

namespace org.allbinary.game.canvas;

// An in-memory inventory and dialog for game tokens, with no payment or network API. 
public class GDShopDialog
{
    public static readonly GDShopDialog EMPTY = new GDShopDialog("", false, false, new int[0]);
    public class Item
    {
        public readonly string id;
        public readonly string title;
        public readonly string description;
        public readonly string icon;
        public readonly string category;
        public readonly int @base;
        public string currency = "Coins";
        public string lockReason = "";
        public double multiplier = 1.0;
        public int level = 0;
        public int max = 1;
        public bool equip = false;
        public bool locked = false;
        public Item(string id, string title, string description, int price, string icon, string category)
        {
            this.id = id;
            this.title = title;
            this.description = description;
            this.@base = Math.Max(0, price);
            this.icon = icon;
            this.category = category;
        }

        public virtual int price()
        {
            return ((int) Math.Min(int.MaxValue, global::java.lang.JavaMath.round(this.@base * Math.Pow(this.multiplier, this.level))));
        }

        public virtual bool maxed()
        {
            return this.max > 0 && this.level >= this.max;
        }

    }
    private readonly ArrayList<Item> items = new ArrayList<Item>();
    private readonly ArrayList<string> groups = new ArrayList<string>();
    private readonly HashMap<string, Item> byId = new HashMap<string, Item>();
    private readonly HashMap<string, string> equippedField = new HashMap<string, string>();
    private readonly HashMap<string, int?> balances = new HashMap<string, int?>();
    private readonly HashMap<string, GDWorldImage[]> icons = new HashMap<string, GDWorldImage[]>();
    private readonly int[] bounds;
    private readonly string title;
    private readonly bool counter;
    private readonly bool autoEquip;
    private int page = 0;
    private int offset = 0;
    private int amountField = 0;
    private long last = unchecked(((long) (-1)));
    private long closedField = unchecked(((long) (-1)));
    private string boughtField = "";
    private string failureField = "";
    public GDShopDialog(string title, bool counter, bool autoEquip, int[] bounds)
    {
        this.title = title;
        this.counter = counter;
        this.autoEquip = autoEquip;
        this.bounds = bounds;
    }

    public virtual void icon(string key, GDWorldImage[] texture)
    {
        this.icons.put(key, texture);
    }

    public virtual int money(string currency)
    {
        return ((int) this.balances.getOrDefault(currency, 0));
    }

    public virtual int amount()
    {
        return this.amountField;
    }

    public virtual int count()
    {
        return this.items.size();
    }

    public virtual int level(string id)
    {
        return (this.byId.containsKey(id) ? this.byId.get(id).level : 0);
    }

    public virtual string image(string id)
    {
        return (this.byId.containsKey(id) ? this.byId.get(id).icon : "");
    }

    public virtual string equipped(string group)
    {
        return this.equippedField.getOrDefault(group, "");
    }

    public virtual string failure()
    {
        return this.failureField;
    }

    public virtual string bought()
    {
        return this.boughtField;
    }

    public virtual bool closed(long frame)
    {
        return this.closedField == frame;
    }

    public virtual bool known(string id)
    {
        return this.byId.containsKey(id);
    }

    public virtual Item item(string id)
    {
        return this.byId.get(id);
    }

    public virtual void money(string currency, int total)
    {
        this.balances.put(currency, Math.Max(0, total));
    }

    public virtual void amount(int total)
    {
        this.amountField = Math.Max(0, total);
    }

    public virtual void reset(GDGameLayer layer)
    {
        this.items.clear();
        this.groups.clear();
        this.byId.clear();
        this.equippedField.clear();
        this.balances.clear();
        this.amountField = 0;
        this.closedField = unchecked(((long) (-1)));
        this.last = unchecked(((long) (-1)));
        this.boughtField = "";
        this.failureField = "";
        layer.setVisible(this.counter);
    }

    public virtual void add(string id, string title, string description, int price, string icon, string category)
    {
        if ((id.Length == 0) || this.byId.containsKey(id)) {
            return;
        }
        Item item = new Item(id, title, description, price, icon, category);
        this.items.add(item);
        this.byId.put(id, item);
        if (!this.groups.contains(category)) {
            this.groups.add(category);
        }
    }

    public virtual void equip(Item item)
    {
        if (item.equip && item.level > 0) {
            this.equippedField.put(item.category, item.id);
        }
    }

    // throws Exception
    public virtual string save()
    {
        JSONObject data = new JSONObject();
        foreach (Item item in this.items) {
            if (item.level <= 0) {
                continue;
            }
            JSONObject state = new JSONObject();
            state.put("level", item.level);
            state.put("equipped", item.id.Equals(this.equipped(item.category)));
            data.put(item.id, state);
        }
        return data.ToString();
    }

    // throws Exception
    public virtual void load(string saved)
    {
        if ((saved.Length == 0)) {
            return;
        }
        JSONObject data = new JSONObject(saved);
        foreach (Item item in this.items) {
            if (!data.has(item.id)) {
                continue;
            }
            JSONObject fields = data.getJSONObject(item.id);
            item.level = Math.Max(0, fields.getInt("level"));
            if (fields.getBoolean("equipped")) {
                this.equip(item);
            }
        }
    }

    public virtual void open(GDGameLayer layer, long frame)
    {
        this.page = 0;
        this.offset = 0;
        this.boughtField = "";
        this.failureField = "";
        this.last = frame;
        this.closedField = unchecked(((long) (-1)));
        layer.setVisible(true);
    }

    private void spendTokens(Item item)
    {
        if (item.locked) {
            this.failureField = "Locked";
            return;
        }
        if (item.maxed()) {
            if (item.equip) {
                this.equip(item);
            } else {
                this.failureField = "MaxLevel";
            }
            return;
        }
        int funds = this.money(item.currency);
        int price = item.price();
        if (funds < price) {
            this.failureField = "NotEnoughMoney";
            return;
        }
        this.money(item.currency, funds - price);
        item.level++;
        if (this.autoEquip) {
            this.equip(item);
        }
        this.boughtField = item.id;
    }

    private bool current(Item item)
    {
        return this.groups.isEmpty() || this.groups.get(this.page).Equals(item.category);
    }

    private int columns()
    {
        return Math.Max(1, this.bounds[2]);
    }

    private int rowHeight()
    {
        return (this.columns() > 1 ? Math.Min(this.bounds[8], (this.bounds[20] - this.bounds[3]) / 2) : this.bounds[8]);
    }

    private int capacity()
    {
        return this.columns() * Math.Max(1, JavaOps.div((this.bounds[20] + this.bounds[3]), (this.rowHeight() + this.bounds[3])));
    }

    private int left(int index)
    {
        return this.bounds[5] + JavaOps.rem(index, this.columns()) * (this.bounds[7] + this.bounds[4]);
    }

    private int top(int index)
    {
        return this.bounds[6] + JavaOps.div(index, this.columns()) * (this.rowHeight() + this.bounds[3]);
    }

    private int visibleCount()
    {
        int size = 0;
        foreach (Item item in this.items) {
            if (this.current(item)) {
                size++;
            }
        }
        return size;
    }

    public virtual void input(GDInstructionState state, GDGameLayer layer)
    {
        if (this.counter || this.last == state.frameIndex()) {
            return;
        }
        this.last = state.frameIndex();
        this.boughtField = "";
        this.failureField = "";
        if (!layer.isVisible()) {
            return;
        }
        int x = state.dialogCoordinate(layer, true);
        int y = state.dialogCoordinate(layer, false);
        if (state.justPressed("Escape") || (x >= this.bounds[13] && x < this.bounds[13] + this.bounds[15] && y >= this.bounds[14] && y < this.bounds[14] + this.bounds[16])) {
            this.closedField = this.last;
            layer.setVisible(false);
            return;
        }
        if (this.groups.size() > 1 && x >= this.bounds[9] && y >= this.bounds[10] && y < this.bounds[10] + this.bounds[12]) {
            int tab = JavaOps.div((x - this.bounds[9]), (this.bounds[11] + this.bounds[4]));
            if (tab < this.groups.size()) {
                this.page = tab;
                this.offset = 0;
            }
            return;
        }
        int size = this.visibleCount();
        if (size > this.capacity()) {
            bool edge = x >= this.bounds[0] - 66 && x < this.bounds[0] && y >= this.bounds[6];
            if (state.justPressed("Up") || (edge && y < this.bounds[1] / 2)) {
                this.offset = Math.Max(0, this.offset - this.columns());
                return;
            }
            if (state.justPressed("Down") || edge) {
                if (this.offset + this.capacity() < size) {
                    this.offset += this.columns();
                }
                return;
            }
        }
        if (x < 0 || y < 0) {
            return;
        }
        int available = 0;
        foreach (Item item in this.items) {
            if (!this.current(item)) {
                continue;
            }
            int index = available++ - this.offset;
            if (index < 0) {
                continue;
            }
            if (index >= this.capacity()) {
                break;
            }
            int left = this.left(index);
            int top = this.top(index);
            if (x >= left && x < left + this.bounds[7] && y >= top && y < top + this.rowHeight()) {
                this.spendTokens(item);
                return;
            }
        }
    }

    private void glyph(Graphics g, string key, int x, int y, int size)
    {
        if (this.icons.containsKey(key)) {
            this.icons.get(key)[0].draw(g, x, y, 0, size, size);
        }
    }

    private void paintRow(Graphics g, Item item, int left, int top)
    {
        int w = this.bounds[7];
        int h = this.rowHeight();
        GDSettingsDialog.box(g, left, top, w, h, (item.locked ? 0x503b54 : 0x283f5e));
        string state = (item.locked ? item.lockReason : (item.maxed() ? ((item.id.Equals(this.equipped(item.category)) ? "Equipped" : (item.equip ? "Equip" : "Owned"))) : JavaText.of(item.price()) + " " + JavaText.of(item.currency)));
        if (this.columns() == 1) {
            this.glyph(g, item.icon, left + 14, top + (h - 54) / 2, 54);
            GDSettingsDialog.text(g, JavaText.of(item.title) + JavaText.of(((item.max > 1 ? "   " + JavaText.of(item.level) + "/" + JavaText.of(item.max) : ""))), left + 86, top + h / 3, 0xffffff);
            GDSettingsDialog.text(g, item.description, left + 86, top + 2 * h / 3, 0x99c4ef);
            GDSettingsDialog.box(g, left + w - 177, top + 16, 158, h - 32, (item.locked ? 0x7e4863 : 0x1b7260));
            GDSettingsDialog.center(g, state, left + w - 98, top + h / 2);
        } else {
            int center = left + w / 2;
            this.glyph(g, item.icon, center - 40, top + 22, 80);
            GDSettingsDialog.center(g, item.title, center, top + 122);
            GDSettingsDialog.box(g, left + 8, top + h - 63, w - 16, 50, 0x1b7260);
            GDSettingsDialog.center(g, state, center, top + h - 38);
        }
    }

    public static void paintNotice(Graphics g, int x, int y, string message)
    {
        Font font = g.getFont();
        int color = g.getColor();
        try {
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 26));
            int w = g.getFont().stringWidth(message) + 22;
            GDSettingsDialog.box(g, x - w / 2, y - 20, w, 40, 0x18354e);
            GDSettingsDialog.center(g, message, x, y);
        } finally {
            g.setFont(font);
            g.setColor(color);
        }
    }

    public virtual void paint(Graphics g, int x, int y)
    {
        Font original = g.getFont();
        int color = g.getColor();
        int width = this.bounds[0];
        int height = this.bounds[1];
        try {
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22));
            if (this.counter) {
                GDSettingsDialog.box(g, x + 5, y + 5, width - 10, height - 10, 0x162944);
                this.glyph(g, this.title, x + 13, y + 7, 32);
                GDSettingsDialog.text(g, (this.amountField).ToString(), x + 51, y + height / 2, 0xffffff);
                return;
            }
            GDSettingsDialog.box(g, x + 15, y + 15, width - 30, height - 30, 0x18263a);
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 30));
            GDSettingsDialog.text(g, this.title, x + this.bounds[5], y + 64, 0xffffff);
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22));
            GDSettingsDialog.text(g, "Coins " + JavaText.of(this.money("Coins")) + "     Gems " + JavaText.of(this.money("Gems")), x + width / 2, y + 64, 0xfadb77);
            GDSettingsDialog.box(g, x + this.bounds[13], y + this.bounds[14], this.bounds[15], this.bounds[16], 0x9b4564);
            GDSettingsDialog.center(g, "X", x + this.bounds[13] + this.bounds[15] / 2, y + this.bounds[14] + this.bounds[16] / 2);
            if (this.groups.size() > 1) {
                for (int i = 0; i < this.groups.size(); i++) {
                    int tab = x + this.bounds[9] + i * (this.bounds[11] + this.bounds[4]);
                    GDSettingsDialog.box(g, tab, y + this.bounds[10], this.bounds[11], this.bounds[12], (this.page == i ? 0x3574aa : 0x324763));
                    GDSettingsDialog.center(g, this.groups.get(i), tab + this.bounds[11] / 2, y + this.bounds[10] + this.bounds[12] / 2);
                }
            }
            int available = 0;
            foreach (Item item in this.items) {
                if (!this.current(item)) {
                    continue;
                }
                int index = available++ - this.offset;
                if (index < 0) {
                    continue;
                }
                if (index >= this.capacity()) {
                    break;
                }
                this.paintRow(g, item, x + this.left(index), y + this.top(index));
            }
            int count = this.visibleCount();
            if (count > this.capacity()) {
                int edge = x + width - 61;
                GDSettingsDialog.box(g, edge, y + this.bounds[6], 39, 50, 0x316eaf);
                GDSettingsDialog.center(g, "^", edge + 20, y + this.bounds[6] + 25);
                GDSettingsDialog.box(g, edge, y + height - 89, 39, 50, 0x316eaf);
                GDSettingsDialog.center(g, "v", edge + 20, y + height - 64);
                GDSettingsDialog.text(g, (this.offset + 1) + " - " + JavaText.of(Math.Min(count, this.offset + this.capacity())) + " / " + count, x + this.bounds[5], y + 139, 0xb5deff);
            }
        } finally {
            g.setFont(original);
            g.setColor(color);
        }
    }

}

