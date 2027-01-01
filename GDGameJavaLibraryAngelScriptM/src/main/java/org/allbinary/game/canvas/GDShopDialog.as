// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// An in-memory inventory and dialog for game tokens, with no payment or network API. 
class GDShopDialog : JObjectBase
{
    ArrayList@ items_GDShopDialog;
    ArrayList@ groups_GDShopDialog;
    HashMap@ byId_GDShopDialog;
    HashMap@ equipped_GDShopDialog;
    HashMap@ balances_GDShopDialog;
    HashMap@ icons_GDShopDialog;
    int[]@ bounds_GDShopDialog;
    string title_GDShopDialog;
    bool counter_GDShopDialog;
    bool autoEquip_GDShopDialog;
    int page_GDShopDialog;
    int offset_GDShopDialog;
    int amount_GDShopDialog;
    int64 last_GDShopDialog;
    int64 closed_GDShopDialog;
    string bought_GDShopDialog;
    string failure_GDShopDialog;

    // Java field initializers run after the super constructor
    void jfields_GDShopDialog()
    {
    @this.items_GDShopDialog = ArrayList().jinit_ArrayList();
    @this.groups_GDShopDialog = ArrayList().jinit_ArrayList();
    @this.byId_GDShopDialog = HashMap().jinit_HashMap();
    @this.equipped_GDShopDialog = HashMap().jinit_HashMap();
    @this.balances_GDShopDialog = HashMap().jinit_HashMap();
    @this.icons_GDShopDialog = HashMap().jinit_HashMap();
    
    
    
    
    
    
    
    this.last_GDShopDialog = int64(-1);
    this.closed_GDShopDialog = int64(-1);
    this.bought_GDShopDialog = "";
    this.failure_GDShopDialog = "";
    }
    

    GDShopDialog@ jinit_GDShopDialog(string title, bool counter, bool autoEquip, int[]@ bounds)
    {
        this.jfields_GDShopDialog();
        this.title_GDShopDialog = title;
        this.counter_GDShopDialog = counter;
        this.autoEquip_GDShopDialog = autoEquip;
        @this.bounds_GDShopDialog = bounds;
        return this;
    }
    

    void icon(string key, GDWorldImage@[]@ texture)
    {
        this.icons_GDShopDialog.put(jbox(key), jboxRef(ref(@texture)));
    }
    

    int money(string currency)
    {
        return (cast<JInteger>(this.balances_GDShopDialog.getOrDefault(jbox(currency), Integer::valueOf(0)))).intValue();
    }
    

    int amount()
    {
        return this.amount_GDShopDialog;
    }
    

    int count()
    {
        return this.items_GDShopDialog.size();
    }
    

    int level(string id)
    {
        return (this.byId_GDShopDialog.containsKey(jbox(id)) ? (cast<GDShopDialog_Item>(this.byId_GDShopDialog.get(jbox(id)))).level : 0);
    }
    

    string image(string id)
    {
        return (this.byId_GDShopDialog.containsKey(jbox(id)) ? (cast<GDShopDialog_Item>(this.byId_GDShopDialog.get(jbox(id)))).icon : "");
    }
    

    string equipped(string group)
    {
        return (jstringOf(this.equipped_GDShopDialog.getOrDefault(jbox(group), jbox(""))));
    }
    

    string failure()
    {
        return this.failure_GDShopDialog;
    }
    

    string bought()
    {
        return this.bought_GDShopDialog;
    }
    

    bool closed(int64 frame)
    {
        return this.closed_GDShopDialog == frame;
    }
    

    bool known(string id)
    {
        return this.byId_GDShopDialog.containsKey(jbox(id));
    }
    

    GDShopDialog_Item@ item(string id)
    {
        return (cast<GDShopDialog_Item>(this.byId_GDShopDialog.get(jbox(id))));
    }
    

    void money(string currency, int total)
    {
        this.balances_GDShopDialog.put(jbox(currency), Integer::valueOf(Math::max(0, total)));
    }
    

    void amount(int total)
    {
        this.amount_GDShopDialog = Math::max(0, total);
    }
    

    void reset(GDGameLayer@ layer)
    {
        this.items_GDShopDialog.clear();
        this.groups_GDShopDialog.clear();
        this.byId_GDShopDialog.clear();
        this.equipped_GDShopDialog.clear();
        this.balances_GDShopDialog.clear();
        this.amount_GDShopDialog = 0;
        this.closed_GDShopDialog = int64(-1);
        this.last_GDShopDialog = int64(-1);
        this.bought_GDShopDialog = "";
        this.failure_GDShopDialog = "";
        layer.setVisible(this.counter_GDShopDialog);
    }
    

    void add(string id, string title, string description, int price, string icon, string category)
    {
        if (id.isEmpty() || this.byId_GDShopDialog.containsKey(jbox(id))) {
            return;
        }
        GDShopDialog_Item@ item = GDShopDialog_Item().jinit_GDShopDialog_Item(id, title, description, price, icon, category);
        this.items_GDShopDialog.add(item);
        this.byId_GDShopDialog.put(jbox(id), item);
        if (!this.groups_GDShopDialog.contains(jbox(category))) {
            this.groups_GDShopDialog.add(jbox(category));
        }
    }
    

    void equip(GDShopDialog_Item@ item)
    {
        if (item.equip && item.level > 0) {
            this.equipped_GDShopDialog.put(jbox(item.category), jbox(item.id));
        }
    }
    

    string save()
    {
        JSONObject@ data = JSONObject().jinit_JSONObject();
        { Iterator@ jeach0 = this.items_GDShopDialog.iterator(); while (jeach0.hasNext()) {
            GDShopDialog_Item@ item = cast<GDShopDialog_Item>(jeach0.next());
            if (item.level <= 0) {
                continue;
            }
            JSONObject@ state = JSONObject().jinit_JSONObject();
            state.put("level", item.level);
            state.put("equipped", (item.id == this.equipped(item.category)));
            data.put(item.id, state);
        } }
        return data.toString();
    }
    

    void load(string saved)
    {
        if (saved.isEmpty()) {
            return;
        }
        JSONObject@ data = JSONObject().jinit_JSONObject(saved);
        { Iterator@ jeach1 = this.items_GDShopDialog.iterator(); while (jeach1.hasNext()) {
            GDShopDialog_Item@ item = cast<GDShopDialog_Item>(jeach1.next());
            if (!data.has(item.id)) {
                continue;
            }
            JSONObject@ fields = data.getJSONObject(item.id);
            item.level = Math::max(0, fields.getInt("level"));
            if (fields.getBoolean("equipped")) {
                this.equip(item);
            }
        } }
    }
    

    void open(GDGameLayer@ layer, int64 frame)
    {
        this.page_GDShopDialog = 0;
        this.offset_GDShopDialog = 0;
        this.bought_GDShopDialog = "";
        this.failure_GDShopDialog = "";
        this.last_GDShopDialog = frame;
        this.closed_GDShopDialog = int64(-1);
        layer.setVisible(true);
    }
    

    void spendTokens(GDShopDialog_Item@ item)
    {
        if (item.locked) {
            this.failure_GDShopDialog = "Locked";
            return;
        }
        if (item.maxed()) {
            if (item.equip) {
                this.equip(item);
            } else {
                this.failure_GDShopDialog = "MaxLevel";
            }
            return;
        }
        int funds = this.money(item.currency);
        int price = item.price();
        if (funds < price) {
            this.failure_GDShopDialog = "NotEnoughMoney";
            return;
        }
        this.money(item.currency, funds - price);
        item.level++;
        if (this.autoEquip_GDShopDialog) {
            this.equip(item);
        }
        this.bought_GDShopDialog = item.id;
    }
    

    bool current(GDShopDialog_Item@ item)
    {
        return this.groups_GDShopDialog.isEmpty() || ((jstringOf(this.groups_GDShopDialog.get(this.page_GDShopDialog))) == jstr(jbox(item.category)));
    }
    

    int columns()
    {
        return Math::max(1, this.bounds_GDShopDialog[2]);
    }
    

    int rowHeight()
    {
        return (this.columns() > 1 ? Math::min(this.bounds_GDShopDialog[8], (this.bounds_GDShopDialog[20] - this.bounds_GDShopDialog[3]) / 2) : this.bounds_GDShopDialog[8]);
    }
    

    int capacity()
    {
        return this.columns() * Math::max(1, jdiv((this.rowHeight() + this.bounds_GDShopDialog[3]), (this.bounds_GDShopDialog[20] + this.bounds_GDShopDialog[3])));
    }
    

    int left(int index)
    {
        return this.bounds_GDShopDialog[5] + jrem(this.columns(), index) * (this.bounds_GDShopDialog[7] + this.bounds_GDShopDialog[4]);
    }
    

    int top(int index)
    {
        return this.bounds_GDShopDialog[6] + jdiv(this.columns(), index) * (this.rowHeight() + this.bounds_GDShopDialog[3]);
    }
    

    int visibleCount()
    {
        int size = 0;
        { Iterator@ jeach2 = this.items_GDShopDialog.iterator(); while (jeach2.hasNext()) {
            GDShopDialog_Item@ item = cast<GDShopDialog_Item>(jeach2.next());
            if (this.current(item)) {
                size++;
            }
        } }
        return size;
    }
    

    void input(GDInstructionState@ state, GDGameLayer@ layer)
    {
        if (this.counter_GDShopDialog || this.last_GDShopDialog == state.frameIndex()) {
            return;
        }
        this.last_GDShopDialog = state.frameIndex();
        this.bought_GDShopDialog = "";
        this.failure_GDShopDialog = "";
        if (!layer.isVisible()) {
            return;
        }
        int x = state.dialogCoordinate(layer, true);
        int y = state.dialogCoordinate(layer, false);
        if (state.justPressed("Escape") || (x >= this.bounds_GDShopDialog[13] && x < this.bounds_GDShopDialog[13] + this.bounds_GDShopDialog[15] && y >= this.bounds_GDShopDialog[14] && y < this.bounds_GDShopDialog[14] + this.bounds_GDShopDialog[16])) {
            this.closed_GDShopDialog = this.last_GDShopDialog;
            layer.setVisible(false);
            return;
        }
        if (this.groups_GDShopDialog.size() > 1 && x >= this.bounds_GDShopDialog[9] && y >= this.bounds_GDShopDialog[10] && y < this.bounds_GDShopDialog[10] + this.bounds_GDShopDialog[12]) {
            int tab = jdiv((this.bounds_GDShopDialog[11] + this.bounds_GDShopDialog[4]), (x - this.bounds_GDShopDialog[9]));
            if (tab < this.groups_GDShopDialog.size()) {
                this.page_GDShopDialog = tab;
                this.offset_GDShopDialog = 0;
            }
            return;
        }
        int size = this.visibleCount();
        if (size > this.capacity()) {
            bool edge = x >= this.bounds_GDShopDialog[0] - 66 && x < this.bounds_GDShopDialog[0] && y >= this.bounds_GDShopDialog[6];
            if (state.justPressed("Up") || (edge && y < this.bounds_GDShopDialog[1] / 2)) {
                this.offset_GDShopDialog = Math::max(0, this.offset_GDShopDialog - this.columns());
                return;
            }
            if (state.justPressed("Down") || edge) {
                if (this.offset_GDShopDialog + this.capacity() < size) {
                    this.offset_GDShopDialog += this.columns();
                }
                return;
            }
        }
        if (x < 0 || y < 0) {
            return;
        }
        int available = 0;
        { Iterator@ jeach3 = this.items_GDShopDialog.iterator(); while (jeach3.hasNext()) {
            GDShopDialog_Item@ item = cast<GDShopDialog_Item>(jeach3.next());
            if (!this.current(item)) {
                continue;
            }
            int index = available++ - this.offset_GDShopDialog;
            if (index < 0) {
                continue;
            }
            if (index >= this.capacity()) {
                break;
            }
            int left = this.left(index);
            int top = this.top(index);
            if (x >= left && x < left + this.bounds_GDShopDialog[7] && y >= top && y < top + this.rowHeight()) {
                this.spendTokens(item);
                return;
            }
        } }
    }
    

    void glyph(Graphics@ g, string key, int x, int y, int size)
    {
        if (this.icons_GDShopDialog.containsKey(jbox(key))) {
            (cast<array<GDWorldImage@>>(jrefOf(this.icons_GDShopDialog.get(jbox(key)))))[0].draw(g, x, y, 0, size, size);
        }
    }
    

    void paintRow(Graphics@ g, GDShopDialog_Item@ item, int left, int top)
    {
        int w = this.bounds_GDShopDialog[7];
        int h = this.rowHeight();
        GDSettingsDialog::box(g, left, top, w, h, (item.locked ? int(0x503b54) : int(0x283f5e)));
        string state = (item.locked ? item.lockReason : (item.maxed() ? (((item.id == this.equipped(item.category)) ? "Equipped" : (item.equip ? "Equip" : "Owned"))) : jstr(item.price()) + " " + item.currency));
        if (this.columns() == 1) {
            this.glyph(g, item.icon, left + 14, top + (h - 54) / 2, 54);
            GDSettingsDialog::text(g, item.title + ((item.max > 1 ? "   " + jstr(item.level) + "/" + jstr(item.max) : "")), left + 86, top + h / 3, int(0xffffff));
            GDSettingsDialog::text(g, item.description, left + 86, top + 2 * h / 3, int(0x99c4ef));
            GDSettingsDialog::box(g, left + w - 177, top + 16, 158, h - 32, (item.locked ? int(0x7e4863) : int(0x1b7260)));
            GDSettingsDialog::center(g, state, left + w - 98, top + h / 2);
        } else {
            int center = left + w / 2;
            this.glyph(g, item.icon, center - 40, top + 22, 80);
            GDSettingsDialog::center(g, item.title, center, top + 122);
            GDSettingsDialog::box(g, left + 8, top + h - 63, w - 16, 50, int(0x1b7260));
            GDSettingsDialog::center(g, state, center, top + h - 38);
        }
    }
    

    void paint(Graphics@ g, int x, int y)
    {
        Font@ original = g.getFont();
        int color = g.getColor();
        int width = this.bounds_GDShopDialog[0];
        int height = this.bounds_GDShopDialog[1];
        {
            Throwable@ jfinally1; bool jfdone1 = false;
            try {
            g.setFont(Font::getFont_jstatic(Font::FACE_SYSTEM, Font::STYLE_BOLD, 22));
            if (this.counter_GDShopDialog) {
                GDSettingsDialog::box(g, x + 5, y + 5, width - 10, height - 10, int(0x162944));
                this.glyph(g, this.title_GDShopDialog, x + 13, y + 7, 32);
                GDSettingsDialog::text(g, Integer::toString(this.amount_GDShopDialog), x + 51, y + height / 2, int(0xffffff));
                { jfdone1 = true; {
            g.setFont(original);
            g.setColor(color);
        } return; }
            }
            GDSettingsDialog::box(g, x + 15, y + 15, width - 30, height - 30, int(0x18263a));
            g.setFont(Font::getFont_jstatic(Font::FACE_SYSTEM, Font::STYLE_BOLD, 30));
            GDSettingsDialog::text(g, this.title_GDShopDialog, x + this.bounds_GDShopDialog[5], y + 64, int(0xffffff));
            g.setFont(Font::getFont_jstatic(Font::FACE_SYSTEM, Font::STYLE_BOLD, 22));
            GDSettingsDialog::text(g, "Coins " + jstr(this.money("Coins")) + "     Gems " + jstr(this.money("Gems")), x + width / 2, y + 64, int(0xfadb77));
            GDSettingsDialog::box(g, x + this.bounds_GDShopDialog[13], y + this.bounds_GDShopDialog[14], this.bounds_GDShopDialog[15], this.bounds_GDShopDialog[16], int(0x9b4564));
            GDSettingsDialog::center(g, "X", x + this.bounds_GDShopDialog[13] + this.bounds_GDShopDialog[15] / 2, y + this.bounds_GDShopDialog[14] + this.bounds_GDShopDialog[16] / 2);
            if (this.groups_GDShopDialog.size() > 1) {
                for (int i = 0; i < this.groups_GDShopDialog.size(); i++) {
                    int tab = x + this.bounds_GDShopDialog[9] + i * (this.bounds_GDShopDialog[11] + this.bounds_GDShopDialog[4]);
                    GDSettingsDialog::box(g, tab, y + this.bounds_GDShopDialog[10], this.bounds_GDShopDialog[11], this.bounds_GDShopDialog[12], (this.page_GDShopDialog == i ? int(0x3574aa) : int(0x324763)));
                    GDSettingsDialog::center(g, jstringOf(this.groups_GDShopDialog.get(i)), tab + this.bounds_GDShopDialog[11] / 2, y + this.bounds_GDShopDialog[10] + this.bounds_GDShopDialog[12] / 2);
                }
            }
            int available = 0;
            { Iterator@ jeach4 = this.items_GDShopDialog.iterator(); while (jeach4.hasNext()) {
                GDShopDialog_Item@ item = cast<GDShopDialog_Item>(jeach4.next());
                if (!this.current(item)) {
                    continue;
                }
                int index = available++ - this.offset_GDShopDialog;
                if (index < 0) {
                    continue;
                }
                if (index >= this.capacity()) {
                    break;
                }
                auto jo1 = x + this.left(index); this.paintRow(g, item, jo1, y + this.top(index));
            } }
            int count = this.visibleCount();
            if (count > this.capacity()) {
                int edge = x + width - 61;
                GDSettingsDialog::box(g, edge, y + this.bounds_GDShopDialog[6], 39, 50, int(0x316eaf));
                GDSettingsDialog::center(g, "^", edge + 20, y + this.bounds_GDShopDialog[6] + 25);
                GDSettingsDialog::box(g, edge, y + height - 89, 39, 50, int(0x316eaf));
                GDSettingsDialog::center(g, "v", edge + 20, y + height - 64);
                GDSettingsDialog::text(g, jstr((this.offset_GDShopDialog + 1)) + " - " + jstr(Math::min(count, this.offset_GDShopDialog + this.capacity())) + " / " + jstr(count), x + this.bounds_GDShopDialog[5], y + 139, int(0xb5deff));
            }
            } catch {
                @jfinally1 = jcatch();
            } if (!jfdone1) {
            g.setFont(original);
            g.setColor(color); }
            if (jfinally1 !is null) { jthrow(jfinally1); }
        }
    }
}

namespace GDShopDialog
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_EMPTY = GDShopDialog().jinit_GDShopDialog("", false, false, array<int>(0));
    }

    GDShopDialog@ jcell_EMPTY;
    GDShopDialog@ get_EMPTY() property { jclinit(); return jcell_EMPTY; }
    void set_EMPTY(GDShopDialog@ value) property { jclinit(); @jcell_EMPTY = value; }
    

    void paintNotice(Graphics@ g, int x, int y, string message)
    {
        Font@ font = g.getFont();
        int color = g.getColor();
        {
            Throwable@ jfinally0;
            try {
            g.setFont(Font::getFont_jstatic(Font::FACE_SYSTEM, Font::STYLE_BOLD, 26));
            int w = g.getFont().stringWidth(message) + 22;
            GDSettingsDialog::box(g, x - w / 2, y - 20, w, 40, int(0x18354e));
            GDSettingsDialog::center(g, message, x, y);
            } catch {
                @jfinally0 = jcatch();
            }
            g.setFont(font);
            g.setColor(color);
            if (jfinally0 !is null) { jthrow(jfinally0); }
        }
    }
}

class GDShopDialog_Item : JObjectBase
{
    string id;
    string title_GDShopDialog;
    string description;
    string icon;
    string category;
    int base;
    string currency;
    string lockReason;
    double multiplier;
    int level;
    int max;
    bool equip;
    bool locked;

    // Java field initializers run after the super constructor
    void jfields_GDShopDialog_Item()
    {
        
        
        
        
        
        
        this.currency = "Coins";
        this.lockReason = "";
        this.multiplier = 1.0;
        
        this.max = 1;
        
        
    }
        

        GDShopDialog_Item@ jinit_GDShopDialog_Item(string id, string title, string description, int price, string icon, string category)
        {
            this.jfields_GDShopDialog_Item();
            this.id = id;
            this.title_GDShopDialog = title;
            this.description = description;
            this.base = Math::max(0, price);
            this.icon = icon;
            this.category = category;
            return this;
        }
        

        int price()
        {
            return int(Math::min(Integer::MAX_VALUE, Math::round(double(this.base) * Math::pow(this.multiplier, this.level))));
        }
        

        bool maxed()
        {
            return this.max > 0 && this.level >= this.max;
        }
}

