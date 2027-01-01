// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object. 
class GDUpgradePicker : JObjectBase
{
    ArrayList@ cards_GDUpgradePicker;
    string originalTitle_GDUpgradePicker;
    string originalSubtitle_GDUpgradePicker;
    string originalRerollText_GDUpgradePicker;
    int originalCount_GDUpgradePicker;
    int spacing_GDUpgradePicker;
    bool pause_GDUpgradePicker;
    bool darken_GDUpgradePicker;
    bool escape_GDUpgradePicker;
    int64 lastFrame_GDUpgradePicker;
    int64 pickedFrame_GDUpgradePicker;
    int64 rerollFrame_GDUpgradePicker;
    string picked_GDUpgradePicker;
    int focused_GDUpgradePicker;
    int[]@ bounds_GDUpgradePicker;
    bool opened_GDUpgradePicker;
    double previousScale_GDUpgradePicker;
    string title;
    string subtitle;
    string rerollText;
    int rerolls;

    // Java field initializers run after the super constructor
    void jfields_GDUpgradePicker()
    {
    @this.cards_GDUpgradePicker = ArrayList().jinit_ArrayList();
    
    
    
    
    
    
    
    
    this.lastFrame_GDUpgradePicker = int64(-1);
    this.pickedFrame_GDUpgradePicker = int64(-1);
    this.rerollFrame_GDUpgradePicker = int64(-1);
    this.picked_GDUpgradePicker = "";
    
    @this.bounds_GDUpgradePicker = array<int>(0);
    
    this.previousScale_GDUpgradePicker = 1.0;
    
    
    
    
    }
    

    GDUpgradePicker@ jinit_GDUpgradePicker(string title, string subtitle, string rerollText, int rerolls, int spacing, bool pause, bool darken, bool escape)
    {
        this.jfields_GDUpgradePicker();
        this.originalTitle_GDUpgradePicker = title;
        this.originalSubtitle_GDUpgradePicker = subtitle;
        this.originalRerollText_GDUpgradePicker = rerollText;
        this.originalCount_GDUpgradePicker = Math::max(0, rerolls);
        this.spacing_GDUpgradePicker = Math::max(0, spacing);
        this.pause_GDUpgradePicker = pause;
        this.darken_GDUpgradePicker = darken;
        this.escape_GDUpgradePicker = escape;
        this.reset();
        return this;
    }
    

    void reset()
    {
        this.clear();
        this.title = this.originalTitle_GDUpgradePicker;
        this.subtitle = this.originalSubtitle_GDUpgradePicker;
        this.rerollText = this.originalRerollText_GDUpgradePicker;
        this.rerolls = this.originalCount_GDUpgradePicker;
        this.opened_GDUpgradePicker = false;
        this.lastFrame_GDUpgradePicker = int64(-1);
        this.pickedFrame_GDUpgradePicker = int64(-1);
        this.rerollFrame_GDUpgradePicker = int64(-1);
        this.picked_GDUpgradePicker = "";
    }
    

    void clear()
    {
        this.cards_GDUpgradePicker.clear();
        this.focused_GDUpgradePicker = 0;
        @this.bounds_GDUpgradePicker = array<int>(0);
    }
    

    void add(string id, string title, string description, string icon, string rarity, string badge, string stat)
    {
        this.cards_GDUpgradePicker.add(GDUpgradePicker_Card().jinit_GDUpgradePicker_Card(id, title, description, icon, rarity, badge, stat));
    }
    

    int count()
    {
        return this.cards_GDUpgradePicker.size();
    }
    

    bool isOpen()
    {
        return this.opened_GDUpgradePicker;
    }
    

    bool rerolled(int64 frame)
    {
        return this.rerollFrame_GDUpgradePicker == frame;
    }
    

    bool wasPicked(int64 frame)
    {
        return this.pickedFrame_GDUpgradePicker == frame;
    }
    

    bool picked(int64 frame, string id)
    {
        return this.wasPicked(frame) && (this.picked_GDUpgradePicker == id);
    }
    

    void open(GDInstructionState@ state)
    {
        if (!this.opened_GDUpgradePicker && this.pause_GDUpgradePicker) {
            this.previousScale_GDUpgradePicker = state.timeScale;
            state.timeScale = 0.0;
        }
        this.opened_GDUpgradePicker = true;
        this.lastFrame_GDUpgradePicker = state.frameIndex();
        this.focused_GDUpgradePicker = 0;
    }
    

    void close(GDInstructionState@ state)
    {
        if (this.opened_GDUpgradePicker && this.pause_GDUpgradePicker) {
            state.timeScale = this.previousScale_GDUpgradePicker;
        }
        this.opened_GDUpgradePicker = false;
    }
    

    void layout(int width, int height)
    {
        int count = this.cards_GDUpgradePicker.size();
        int length = 2 + 4 * (count + 1);
        if (int(this.bounds_GDUpgradePicker.length()) == length && this.bounds_GDUpgradePicker[0] == width && this.bounds_GDUpgradePicker[1] == height) {
            return;
        }
        @this.bounds_GDUpgradePicker = array<int>(length);
        this.bounds_GDUpgradePicker[0] = width;
        this.bounds_GDUpgradePicker[1] = height;
        int gap = Math::min(this.spacing_GDUpgradePicker, jdiv((3 * (count + 1)), width));
        int cardWidth = (width - (count + 1) * gap) / Math::max(1, count);
        for (int i = 0; i < count; i++) {
            int start = 2 + 4 * i;
            this.bounds_GDUpgradePicker[start] = gap + i * (cardWidth + gap);
            this.bounds_GDUpgradePicker[start + 1] = height / 5;
            this.bounds_GDUpgradePicker[start + 2] = cardWidth;
            this.bounds_GDUpgradePicker[start + 3] = height * 3 / 5;
        }
        this.bounds_GDUpgradePicker[length - 4] = width / 3;
        this.bounds_GDUpgradePicker[length - 3] = height * 5 / 6;
        this.bounds_GDUpgradePicker[length - 2] = width / 3;
        this.bounds_GDUpgradePicker[length - 1] = height / 8;
    }
    

    void input(GDInstructionState@ state, GDGameLayer@ layer)
    {
        int64 frame = state.frameIndex();
        if (!this.opened_GDUpgradePicker || this.lastFrame_GDUpgradePicker == frame || this.cards_GDUpgradePicker.isEmpty() || !layer.isVisible()) {
            return;
        }
        this.lastFrame_GDUpgradePicker = frame;
        this.layout(layer.gdObject.width, layer.gdObject.height);
        int hit = state.titleHit(layer, this.bounds_GDUpgradePicker);
        int count = this.cards_GDUpgradePicker.size();
        if (this.escape_GDUpgradePicker && state.justPressed("Escape")) {
            this.close(state);
            return;
        }
        int selection = hit;
        if (selection < 0) {
            for (int i = 0; i < Math::min(4, count); i++) {
                if (state.justPressed("Num" + jstr((i + 1)))) {
                    selection = i;
                    break;
                }
            }
        }
        if (this.rerolls > 0 && (hit == count || (selection < 0 && state.justPressed("r")))) {
            this.rerolls--;
            this.rerollFrame_GDUpgradePicker = frame;
            return;
        }
        if (selection < 0) {
            if (state.justPressed("Right") || state.justPressed("d")) {
                this.focused_GDUpgradePicker = (count == -1 ? jrem(count, (this.focused_GDUpgradePicker + 1)) : (this.focused_GDUpgradePicker + 1) % count);
            } else if (state.justPressed("Left") || state.justPressed("a")) {
                this.focused_GDUpgradePicker = (count == -1 ? jrem(count, (this.focused_GDUpgradePicker + count - 1)) : (this.focused_GDUpgradePicker + count - 1) % count);
            }
            if (state.justPressed("Space") || state.justPressed("Return")) {
                selection = this.focused_GDUpgradePicker;
            }
        }
        if (selection >= 0 && selection < count) {
            this.picked_GDUpgradePicker = (cast<GDUpgradePicker_Card>(this.cards_GDUpgradePicker.get(selection))).id;
            this.pickedFrame_GDUpgradePicker = frame;
            this.close(state);
        }
    }
    

    void paint(Graphics@ graphics, int x, int y, int width, int height)
    {
        if (!this.opened_GDUpgradePicker || width <= 0 || height <= 0) {
            return;
        }
        this.layout(width, height);
        Font@ font = graphics.getFont();
        int color = graphics.getColor();
        {
            Throwable@ jfinally0;
            try {
            if (this.darken_GDUpgradePicker) {
                GDSettingsDialog::box(graphics, x, y, width, height, int(0x141a30));
            }
            graphics.setFont(Font::getFont_jstatic(Font::FACE_SYSTEM, Font::STYLE_BOLD, Math::max(12, height / 16)));
            GDSettingsDialog::center(graphics, this.title, x + width / 2, y + height / 15);
            Font@ regular = Font::getFont_jstatic(Font::FACE_SYSTEM, Font::STYLE_PLAIN, Math::max(10, height / 30));
            graphics.setFont(regular);
            GDSettingsDialog::center(graphics, this.subtitle, x + width / 2, y + height / 7);
            for (int i = 0; i < this.cards_GDUpgradePicker.size(); i++) {
                GDUpgradePicker_Card@ card = cast<GDUpgradePicker_Card>(this.cards_GDUpgradePicker.get(i));
                int offset = 2 + 4 * i;
                int left = x + this.bounds_GDUpgradePicker[offset];
                int top = y + this.bounds_GDUpgradePicker[offset + 1];
                int w = this.bounds_GDUpgradePicker[offset + 2];
                int h = this.bounds_GDUpgradePicker[offset + 3];
                int center = left + w / 2;
                GDSettingsDialog::box(graphics, left, top, w, h, (i == this.focused_GDUpgradePicker ? int(0xffffff) : card.color()));
                GDSettingsDialog::box(graphics, left + 4, top + 4, w - 8, h - 8, (i == this.focused_GDUpgradePicker ? int(0x394575) : int(0x283253)));
                GDSettingsDialog::text(graphics, jstr((i + 1)) + "  " + card.rarity, left + 14, top + h / 10, card.color());
                GDSettingsDialog::center(graphics, card.badge, center, top + h / 4);
                graphics.setFont(Font::getFont_jstatic(Font::FACE_SYSTEM, Font::STYLE_BOLD, Math::max(11, Math::min(w / 10, h / 13))));
                GDSettingsDialog::center(graphics, card.title, center, top + h * 2 / 5);
                graphics.setFont(regular);
                GDUpgradePicker::description(graphics, card.description, center, top + h * 11 / 20, w - 26);
                GDSettingsDialog::center(graphics, card.stat, center, top + h * 7 / 8);
            }
            int button = int(this.bounds_GDUpgradePicker.length()) - 4;
            GDSettingsDialog::box(graphics, x + this.bounds_GDUpgradePicker[button], y + this.bounds_GDUpgradePicker[button + 1], this.bounds_GDUpgradePicker[button + 2], this.bounds_GDUpgradePicker[button + 3], (this.rerolls > 0 ? int(0x395d90) : int(0x3e4353)));
            GDSettingsDialog::center(graphics, this.rerollText + " (" + jstr(this.rerolls) + ")", x + width / 2, y + this.bounds_GDUpgradePicker[button + 1] + this.bounds_GDUpgradePicker[button + 3] / 2);
            } catch {
                @jfinally0 = jcatch();
            }
            graphics.setFont(font);
            graphics.setColor(color);
            if (jfinally0 !is null) { jthrow(jfinally0); }
        }
    }
}

namespace GDUpgradePicker
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_EMPTY = GDUpgradePicker().jinit_GDUpgradePicker("", "", "", 0, 0, false, false, false);
    }

    GDUpgradePicker@ jcell_EMPTY;
    GDUpgradePicker@ get_EMPTY() property { jclinit(); return jcell_EMPTY; }
    void set_EMPTY(GDUpgradePicker@ value) property { jclinit(); @jcell_EMPTY = value; }
    

    void description(Graphics@ graphics, string text, int center, int y, int width)
    {
        Font@ font = graphics.getFont();
        int start = 0;
        for (int row = 0; row < 3 && start < int(text.length()); row++) {
            int end = int(text.length());
            while (end > start + 1 && font.stringWidth(String::substring(text, start, end)) > width) {
                end--;
            }
            if (end < int(text.length())) {
                int space = String::lastIndexOf(text, uint16(' '), end);
                if (space > start) {
                    end = space;
                }
            }
            auto jo1 = String::substring(text, start, end); GDSettingsDialog::center(graphics, jo1, center, y + row * font.getHeight());
            start = end;
            while (start < int(text.length()) && String::charAt(text, start) == uint16(' ')) {
                start++;
            }
        }
    }
}

class GDUpgradePicker_Card : JObjectBase
{
    string id;
    string title;
    string description;
    string icon;
    string rarity;
    string badge;
    string stat;
        

        GDUpgradePicker_Card@ jinit_GDUpgradePicker_Card(string id, string title, string description, string icon, string rarity, string badge, string stat)
        {
            this.id = id;
            this.title = title;
            this.description = description;
            this.icon = icon;
            this.rarity = rarity;
            this.badge = badge;
            this.stat = stat;
            return this;
        }
        

        int color()
        {
            if (String::equalsIgnoreCase("Legendary", this.rarity)) {
                return int(0xffbd42);
            }
            if (String::equalsIgnoreCase("Epic", this.rarity)) {
                return int(0xc48aff);
            }
            if (String::equalsIgnoreCase("Rare", this.rarity)) {
                return int(0x61c9ff);
            }
            return int(0x7be3b2);
        }
}

