// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDShopDialog;

import jall;
static import java_util_ArrayList;
static import java_util_HashMap;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layer_GDWorldImage;
static import org_json_me_JSONObject;
static import org_allbinary_game_canvas_GDInstructionState;
static import org_allbinary_game_canvas_GDSettingsDialog;

//An in-memory inventory and dialog for game tokens, with no payment or network API.
final class GDShopDialog : JObjectBase
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias HashMap = java_util_HashMap.HashMap;
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDWorldImage = org_allbinary_game_layer_GDWorldImage.GDWorldImage;
    alias JSONObject = org_json_me_JSONObject.JSONObject;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    alias GDSettingsDialog = org_allbinary_game_canvas_GDSettingsDialog.GDSettingsDialog;
    private ArrayList items; alias items_jfield = items;
    private ArrayList groups; alias groups_jfield = groups;
    private HashMap byId; alias byId_jfield = byId;
    private HashMap equipped_jfield;
    private HashMap balances; alias balances_jfield = balances;
    private HashMap icons; alias icons_jfield = icons;
    private int[] bounds; alias bounds_jfield = bounds;
    private string title; alias title_jfield = title;
    private bool counter; alias counter_jfield = counter;
    private bool autoEquip; alias autoEquip_jfield = autoEquip;
    private int page; alias page_jfield = page;
    private int offset; alias offset_jfield = offset;
    private int amount_jfield;
    private long last = cast(long) (-1); alias last_jfield = last;
    private long closed_jfield = cast(long) (-1);
    private string bought_jfield = "";
    private string failure_jfield = "";
    private static __gshared GDShopDialog jcell_EMPTY;
    static ref GDShopDialog EMPTY() { jclinit(); return jcell_EMPTY; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_EMPTY = new GDShopDialog("", false, false, jnewArray!(int[])(0));
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDShopDialog()
{
    this.items = new ArrayList();
    this.groups = new ArrayList();
    this.byId = new HashMap();
    this.equipped_jfield = new HashMap();
    this.balances = new HashMap();
    this.icons = new HashMap();
}
    

    this(string title, bool counter, bool autoEquip, int[] bounds)
    {
        this.jfields_GDShopDialog();
        this.title = title;
        this.counter = counter;
        this.autoEquip = autoEquip;
        this.bounds = bounds;
    }
    

    void icon(string key, GDWorldImage[] texture)
    {
        this.icons.put(jbox(key), jboxAny(texture));
    }
    

    int money(string currency)
    {
        return (jcast!(Integer)(this.balances.getOrDefault(jbox(currency), Integer.valueOf(0)))).intValue();
    }
    

    int amount()
    {
        return this.amount_jfield;
    }
    

    int count()
    {
        return this.items.size();
    }
    

    int level(string id)
    {
        return (this.byId.containsKey(jbox(id)) ? (jcast!(GDShopDialog.Item)(this.byId.get(jbox(id)))).level : 0);
    }
    

    string image(string id)
    {
        return (this.byId.containsKey(jbox(id)) ? (jcast!(GDShopDialog.Item)(this.byId.get(jbox(id)))).icon : "");
    }
    

    string equipped(string group)
    {
        return (jstringOf(this.equipped_jfield.getOrDefault(jbox(group), jbox(""))));
    }
    

    string failure()
    {
        return this.failure_jfield;
    }
    

    string bought()
    {
        return this.bought_jfield;
    }
    

    bool closed(long frame)
    {
        return this.closed_jfield == frame;
    }
    

    bool known(string id)
    {
        return this.byId.containsKey(jbox(id));
    }
    

    GDShopDialog.Item item(string id)
    {
        return (jcast!(GDShopDialog.Item)(this.byId.get(jbox(id))));
    }
    

    void money(string currency, int total)
    {
        this.balances.put(jbox(currency), Integer.valueOf(Math.max(0, total)));
    }
    

    void amount(int total)
    {
        this.amount_jfield = Math.max(0, total);
    }
    

    void reset(GDGameLayer layer)
    {
        this.items.clear();
        this.groups.clear();
        this.byId.clear();
        this.equipped_jfield.clear();
        this.balances.clear();
        this.amount_jfield = 0;
        this.closed_jfield = cast(long) (-1);
        this.last = cast(long) (-1);
        this.bought_jfield = "";
        this.failure_jfield = "";
        layer.setVisible(this.counter);
    }
    

    void add(string id, string title, string description, int price, string icon, string category)
    {
        if (jstring_isEmpty(id) || this.byId.containsKey(jbox(id))) {
            return;
        }
        GDShopDialog.Item item = new GDShopDialog.Item(id, title, description, price, icon, category);
        this.items.add(item);
        this.byId.put(jbox(id), item);
        if (!this.groups.contains(jbox(category))) {
            this.groups.add(jbox(category));
        }
    }
    

    void equip(GDShopDialog.Item item)
    {
        if (item.equip && item.level > 0) {
            this.equipped_jfield.put(jbox(item.category), jboxAny(item.id));
        }
    }
    

    string save()
    {
        JSONObject data = new JSONObject();
        foreach (GDShopDialog.Item item; jiterableOf!(GDShopDialog.Item)(this.items)) {
            if (item.level <= 0) {
                continue;
            }
            JSONObject state = new JSONObject();
            state.put("level", item.level);
            state.put("equipped", item.id.equals(jbox(this.equipped(item.category))));
            data.put(item.id, state);
        }
        return jstr(data);
    }
    

    void load(string saved)
    {
        if (jstring_isEmpty(saved)) {
            return;
        }
        JSONObject data = new JSONObject(saved);
        foreach (GDShopDialog.Item item; jiterableOf!(GDShopDialog.Item)(this.items)) {
            if (!data.has(item.id)) {
                continue;
            }
            JSONObject fields = data.getJSONObject(item.id);
            item.level = Math.max(0, fields.getInt("level"));
            if (fields.getBoolean("equipped")) {
                this.equip(item);
            }
        }
    }
    

    void open(GDGameLayer layer, long frame)
    {
        this.page_jfield = 0;
        this.offset = 0;
        this.bought_jfield = "";
        this.failure_jfield = "";
        this.last = frame;
        this.closed_jfield = cast(long) (-1);
        layer.setVisible(true);
    }
    

    private void spendTokens(GDShopDialog.Item item)
    {
        if (item.locked) {
            this.failure_jfield = "Locked";
            return;
        }
        if (item.maxed()) {
            if (item.equip) {
                this.equip(item);
            } else {
                this.failure_jfield = "MaxLevel";
            }
            return;
        }
        int funds = this.money(item.currency);
        int price = item.price();
        if (funds < price) {
            this.failure_jfield = "NotEnoughMoney";
            return;
        }
        this.money(item.currency, funds - price);
        item.level++;
        if (this.autoEquip) {
            this.equip(item);
        }
        this.bought_jfield = item.id;
    }
    

    private bool current(GDShopDialog.Item item)
    {
        return this.groups.isEmpty() || jstring_equals((jstringOf(this.groups.get(this.page_jfield))), jbox(item.category));
    }
    

    private int columns()
    {
        return Math.max(1, this.bounds[2]);
    }
    

    private int rowHeight()
    {
        return (this.columns() > 1 ? Math.min(this.bounds[8], (this.bounds[20] - this.bounds[3]) / 2) : this.bounds[8]);
    }
    

    private int capacity()
    {
        return this.columns() * Math.max(1, jdiv((this.bounds[20] + this.bounds[3]), (this.rowHeight() + this.bounds[3])));
    }
    

    private int left(int index)
    {
        return this.bounds[5] + jrem(index, this.columns()) * (this.bounds[7] + this.bounds[4]);
    }
    

    private int top(int index)
    {
        return this.bounds[6] + jdiv(index, this.columns()) * (this.rowHeight() + this.bounds[3]);
    }
    

    private int visibleCount()
    {
        int size = 0;
        foreach (GDShopDialog.Item item; jiterableOf!(GDShopDialog.Item)(this.items)) {
            if (this.current(item)) {
                size++;
            }
        }
        return size;
    }
    

    void input(GDInstructionState state, GDGameLayer layer)
    {
        if (this.counter || this.last == state.frameIndex()) {
            return;
        }
        this.last = state.frameIndex();
        this.bought_jfield = "";
        this.failure_jfield = "";
        if (!layer.isVisible()) {
            return;
        }
        int x = state.dialogCoordinate(layer, true);
        int y = state.dialogCoordinate(layer, false);
        if (state.justPressed("Escape") || (x >= this.bounds[13] && x < this.bounds[13] + this.bounds[15] && y >= this.bounds[14] && y < this.bounds[14] + this.bounds[16])) {
            this.closed_jfield = this.last;
            layer.setVisible(false);
            return;
        }
        if (this.groups.size() > 1 && x >= this.bounds[9] && y >= this.bounds[10] && y < this.bounds[10] + this.bounds[12]) {
            int tab = jdiv((x - this.bounds[9]), (this.bounds[11] + this.bounds[4]));
            if (tab < this.groups.size()) {
                this.page_jfield = tab;
                this.offset = 0;
            }
            return;
        }
        int size = this.visibleCount();
        if (size > this.capacity()) {
            bool edge = x >= this.bounds[0] - 66 && x < this.bounds[0] && y >= this.bounds[6];
            if (state.justPressed("Up") || (edge && y < this.bounds[1] / 2)) {
                this.offset = Math.max(0, this.offset - this.columns());
                return;
            }
            if (state.justPressed("Down") || edge) {
                if (this.offset + this.capacity() < size) {
                    jold(this.offset).op!"+"(this.columns());
                }
                return;
            }
        }
        if (x < 0 || y < 0) {
            return;
        }
        int available = 0;
        foreach (GDShopDialog.Item item; jiterableOf!(GDShopDialog.Item)(this.items)) {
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
        if (this.icons.containsKey(jbox(key))) {
            (jarrayOf!(GDWorldImage[])(this.icons.get(jbox(key))))[0].draw(g, x, y, 0, size, size);
        }
    }
    

    private void paintRow(Graphics g, GDShopDialog.Item item, int left, int top)
    {
        int w = this.bounds[7];
        int h = this.rowHeight();
        GDSettingsDialog.box(g, left, top, w, h, (item.locked ? 0x503b54 : 0x283f5e));
        string state = (item.locked ? item.lockReason : (item.maxed() ? ((item.id.equals(jbox(this.equipped(item.category))) ? "Equipped" : (item.equip ? "Equip" : "Owned"))) : jstr(item.price()) ~ " " ~ jstr(item.currency)));
        if (this.columns() == 1) {
            this.glyph(g, item.icon, left + 14, top + (h - 54) / 2, 54);
            GDSettingsDialog.text(g, jnonNull(jstr(item.title) ~ jstr(((item.max > 1 ? "   " ~ jstr(item.level) ~ "/" ~ jstr(item.max) : "")))), left + 86, top + h / 3, 0xffffff);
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
    

    static void paintNotice(Graphics g, int x, int y, string message)
    {
        Font font = g.getFont();
        int color = g.getColor();
        { bool jthrown0; void jfinally0() {
            g.setFont(font);
            g.setColor(color);
        }
        try {
            g.setFont(Font.getFont_jstatic(Font.FACE_SYSTEM, Font.STYLE_BOLD, 26));
            int w = g.getFont().stringWidth(message) + 22;
            GDSettingsDialog.box(g, x - w / 2, y - 20, w, 40, 0x18354e);
            GDSettingsDialog.center(g, message, x, y);
        } catch (Throwable jthrowable0) { jthrown0 = true; jfinally0(); throw jthrowable0; } finally { if (!jthrown0) { jfinally0(); } } }
    }
    

    void paint(Graphics g, int x, int y)
    {
        Font original = g.getFont();
        int color = g.getColor();
        int width = this.bounds[0];
        int height = this.bounds[1];
        { bool jthrown0; void jfinally0() {
            g.setFont(original);
            g.setColor(color);
        }
        try {
            g.setFont(Font.getFont_jstatic(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22));
            if (this.counter) {
                GDSettingsDialog.box(g, x + 5, y + 5, width - 10, height - 10, 0x162944);
                this.glyph(g, this.title, x + 13, y + 7, 32);
                GDSettingsDialog.text(g, Integer.toString(this.amount_jfield), x + 51, y + height / 2, 0xffffff);
                return;
            }
            GDSettingsDialog.box(g, x + 15, y + 15, width - 30, height - 30, 0x18263a);
            g.setFont(Font.getFont_jstatic(Font.FACE_SYSTEM, Font.STYLE_BOLD, 30));
            GDSettingsDialog.text(g, this.title, x + this.bounds[5], y + 64, 0xffffff);
            g.setFont(Font.getFont_jstatic(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22));
            GDSettingsDialog.text(g, "Coins " ~ jstr(this.money("Coins")) ~ "     Gems " ~ jstr(this.money("Gems")), x + width / 2, y + 64, 0xfadb77);
            GDSettingsDialog.box(g, x + this.bounds[13], y + this.bounds[14], this.bounds[15], this.bounds[16], 0x9b4564);
            GDSettingsDialog.center(g, "X", x + this.bounds[13] + this.bounds[15] / 2, y + this.bounds[14] + this.bounds[16] / 2);
            if (this.groups.size() > 1) {
                for (int i = 0; i < this.groups.size(); i++) {
                    int tab = x + this.bounds[9] + i * (this.bounds[11] + this.bounds[4]);
                    GDSettingsDialog.box(g, tab, y + this.bounds[10], this.bounds[11], this.bounds[12], (this.page_jfield == i ? 0x3574aa : 0x324763));
                    GDSettingsDialog.center(g, jstringOf(this.groups.get(i)), tab + this.bounds[11] / 2, y + this.bounds[10] + this.bounds[12] / 2);
                }
            }
            int available = 0;
            foreach (GDShopDialog.Item item; jiterableOf!(GDShopDialog.Item)(this.items)) {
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
                GDSettingsDialog.text(g, jstr((this.offset + 1)) ~ " - " ~ jstr(Math.min(count, this.offset + this.capacity())) ~ " / " ~ jstr(count), x + this.bounds[5], y + 139, 0xb5deff);
            }
        } catch (Throwable jthrowable0) { jthrown0 = true; jfinally0(); throw jthrowable0; } finally { if (!jthrown0) { jfinally0(); } } }
    }

    static final class Item : JObjectBase
    {
        string id; alias id_jfield = id;
        string title; alias title_jfield = title;
        string description; alias description_jfield = description;
        string icon; alias icon_jfield = icon;
        string category; alias category_jfield = category;
        int base; alias base_jfield = base;
        string currency = "Coins"; alias currency_jfield = currency;
        string lockReason = ""; alias lockReason_jfield = lockReason;
        double multiplier = 1.0; alias multiplier_jfield = multiplier;
        int level; alias level_jfield = level;
        int max = 1; alias max_jfield = max;
        bool equip; alias equip_jfield = equip;
        bool locked; alias locked_jfield = locked;
        

        this(string id, string title, string description, int price, string icon, string category)
        {
            this.id = id;
            this.title = title;
            this.description = description;
            this.base = Math.max(0, price);
            this.icon = icon;
            this.category = category;
        }
        

        int price()
        {
            return jprim!(int)(Math.min(Integer.MAX_VALUE, Math.round(cast(double) (this.base) * Math.pow(this.multiplier, this.level))));
        }
        

        bool maxed()
        {
            return this.max > 0 && this.level >= this.max;
        }
    }
}

