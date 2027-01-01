// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDUpgradePicker;

import jall;
static import java_util_ArrayList;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_canvas_GDInstructionState;
static import org_allbinary_game_canvas_GDSettingsDialog;

//Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object.
final class GDUpgradePicker : JObjectBase
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    alias GDSettingsDialog = org_allbinary_game_canvas_GDSettingsDialog.GDSettingsDialog;
    private ArrayList cards; alias cards_jfield = cards;
    private string originalTitle; alias originalTitle_jfield = originalTitle;
    private string originalSubtitle; alias originalSubtitle_jfield = originalSubtitle;
    private string originalRerollText; alias originalRerollText_jfield = originalRerollText;
    private int originalCount; alias originalCount_jfield = originalCount;
    private int spacing; alias spacing_jfield = spacing;
    private bool pause; alias pause_jfield = pause;
    private bool darken; alias darken_jfield = darken;
    private bool escape; alias escape_jfield = escape;
    private long lastFrame = cast(long) (-1); alias lastFrame_jfield = lastFrame;
    private long pickedFrame = cast(long) (-1); alias pickedFrame_jfield = pickedFrame;
    private long rerollFrame = cast(long) (-1); alias rerollFrame_jfield = rerollFrame;
    private string picked_jfield = "";
    private int focused; alias focused_jfield = focused;
    private int[] bounds; alias bounds_jfield = bounds;
    private bool opened; alias opened_jfield = opened;
    private double previousScale = 1.0; alias previousScale_jfield = previousScale;
    string title; alias title_jfield = title;
    string subtitle; alias subtitle_jfield = subtitle;
    string rerollText; alias rerollText_jfield = rerollText;
    int rerolls; alias rerolls_jfield = rerolls;
    private static __gshared GDUpgradePicker jcell_EMPTY;
    static ref GDUpgradePicker EMPTY() { jclinit(); return jcell_EMPTY; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_EMPTY = new GDUpgradePicker("", "", "", 0, 0, false, false, false);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDUpgradePicker()
{
    this.cards = new ArrayList();
    this.bounds = jnewArray!(int[])(0);
}
    

    this(string title, string subtitle, string rerollText, int rerolls, int spacing, bool pause, bool darken, bool escape)
    {
        this.jfields_GDUpgradePicker();
        this.originalTitle = title;
        this.originalSubtitle = subtitle;
        this.originalRerollText = rerollText;
        this.originalCount = Math.max(0, rerolls);
        this.spacing = Math.max(0, spacing);
        this.pause = pause;
        this.darken = darken;
        this.escape = escape;
        this.reset();
    }
    

    void reset()
    {
        this.clear();
        this.title = this.originalTitle;
        this.subtitle = this.originalSubtitle;
        this.rerollText = this.originalRerollText;
        this.rerolls = this.originalCount;
        this.opened = false;
        this.lastFrame = cast(long) (-1);
        this.pickedFrame = cast(long) (-1);
        this.rerollFrame = cast(long) (-1);
        this.picked_jfield = "";
    }
    

    void clear()
    {
        this.cards.clear();
        this.focused_jfield = 0;
        this.bounds = jnewArray!(int[])(0);
    }
    

    void add(string id, string title, string description, string icon, string rarity, string badge, string stat)
    {
        this.cards.add(new GDUpgradePicker.Card(id, title, description, icon, rarity, badge, stat));
    }
    

    int count()
    {
        return this.cards.size();
    }
    

    bool isOpen()
    {
        return this.opened;
    }
    

    bool rerolled(long frame)
    {
        return this.rerollFrame == frame;
    }
    

    bool wasPicked(long frame)
    {
        return this.pickedFrame == frame;
    }
    

    bool picked(long frame, string id)
    {
        return this.wasPicked(frame) && jstring_equals(this.picked_jfield, id);
    }
    

    void open(GDInstructionState state)
    {
        if (!this.opened && this.pause) {
            this.previousScale = state.timeScale;
            state.timeScale = 0.0;
        }
        this.opened = true;
        this.lastFrame = state.frameIndex();
        this.focused_jfield = 0;
    }
    

    void close(GDInstructionState state)
    {
        if (this.opened && this.pause) {
            state.timeScale = this.previousScale;
        }
        this.opened = false;
    }
    

    private void layout(int width, int height)
    {
        int count = this.cards.size();
        int length = 2 + 4 * (count + 1);
        if (cast(int) this.bounds.length == length && this.bounds[0] == width && this.bounds[1] == height) {
            return;
        }
        this.bounds = jnewArray!(int[])(length);
        this.bounds[0] = width;
        this.bounds[1] = height;
        int gap = Math.min(this.spacing, jdiv(width, (3 * (count + 1))));
        int cardWidth = jdiv((width - (count + 1) * gap), Math.max(1, count));
        for (int i = 0; i < count; i++) {
            int start = 2 + 4 * i;
            this.bounds[start] = gap + i * (cardWidth + gap);
            this.bounds[start + 1] = height / 5;
            this.bounds[start + 2] = cardWidth;
            this.bounds[start + 3] = height * 3 / 5;
        }
        this.bounds[length - 4] = width / 3;
        this.bounds[length - 3] = height * 5 / 6;
        this.bounds[length - 2] = width / 3;
        this.bounds[length - 1] = height / 8;
    }
    

    void input(GDInstructionState state, GDGameLayer layer)
    {
        long frame = state.frameIndex();
        if (!this.opened || this.lastFrame == frame || this.cards.isEmpty() || !layer.isVisible()) {
            return;
        }
        this.lastFrame = frame;
        this.layout(layer.gdObject.width_jfield, layer.gdObject.height_jfield);
        int hit = state.titleHit(layer, this.bounds);
        int count = this.cards.size();
        if (this.escape && state.justPressed("Escape")) {
            this.close(state);
            return;
        }
        int selection = hit;
        if (selection < 0) {
            for (int i = 0; i < Math.min(4, count); i++) {
                if (state.justPressed("Num" ~ jstr((i + 1)))) {
                    selection = i;
                    break;
                }
            }
        }
        if (this.rerolls > 0 && (hit == count || (selection < 0 && state.justPressed("r")))) {
            this.rerolls--;
            this.rerollFrame = frame;
            return;
        }
        if (selection < 0) {
            if (state.justPressed("Right") || state.justPressed("d")) {
                this.focused_jfield = jrem((this.focused_jfield + 1), count);
            } else if (state.justPressed("Left") || state.justPressed("a")) {
                this.focused_jfield = jrem((this.focused_jfield + count - 1), count);
            }
            if (state.justPressed("Space") || state.justPressed("Return")) {
                selection = this.focused_jfield;
            }
        }
        if (selection >= 0 && selection < count) {
            this.picked_jfield = (jcast!(GDUpgradePicker.Card)(this.cards.get(selection))).id;
            this.pickedFrame = frame;
            this.close(state);
        }
    }
    

    static void description(Graphics graphics, string text, int center, int y, int width)
    {
        Font font = graphics.getFont();
        int start = 0;
        for (int row = 0; row < 3 && start < jlength(text); row++) {
            int end = jlength(text);
            while (end > start + 1 && font.stringWidth(jstring_substring(text, start, end)) > width) {
                end--;
            }
            if (end < jlength(text)) {
                int space = jstring_lastIndexOf(text, cast(wchar) ' ', end);
                if (space > start) {
                    end = space;
                }
            }
            GDSettingsDialog.center(graphics, jstring_substring(text, start, end), center, y + row * font.getHeight());
            start = end;
            while (start < jlength(text) && jstring_charAt(text, start) == cast(wchar) ' ') {
                start++;
            }
        }
    }
    

    void paint(Graphics graphics, int x, int y, int width, int height)
    {
        if (!this.opened || width <= 0 || height <= 0) {
            return;
        }
        this.layout(width, height);
        Font font = graphics.getFont();
        int color = graphics.getColor();
        { bool jthrown0; void jfinally0() {
            graphics.setFont(font);
            graphics.setColor(color);
        }
        try {
            if (this.darken) {
                GDSettingsDialog.box(graphics, x, y, width, height, 0x141a30);
            }
            graphics.setFont(Font.getFont_jstatic(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(12, height / 16)));
            GDSettingsDialog.center(graphics, this.title, x + width / 2, y + height / 15);
            Font regular = Font.getFont_jstatic(Font.FACE_SYSTEM, Font.STYLE_PLAIN, Math.max(10, height / 30));
            graphics.setFont(regular);
            GDSettingsDialog.center(graphics, this.subtitle, x + width / 2, y + height / 7);
            for (int i = 0; i < this.cards.size(); i++) {
                GDUpgradePicker.Card card = jcast!(GDUpgradePicker.Card)(this.cards.get(i));
                int offset = 2 + 4 * i;
                int left = x + this.bounds[offset];
                int top = y + this.bounds[offset + 1];
                int w = this.bounds[offset + 2];
                int h = this.bounds[offset + 3];
                int center = left + w / 2;
                GDSettingsDialog.box(graphics, left, top, w, h, (i == this.focused_jfield ? 0xffffff : card.color()));
                GDSettingsDialog.box(graphics, left + 4, top + 4, w - 8, h - 8, (i == this.focused_jfield ? 0x394575 : 0x283253));
                GDSettingsDialog.text(graphics, jstr((i + 1)) ~ "  " ~ jstr(card.rarity), left + 14, top + h / 10, card.color());
                GDSettingsDialog.center(graphics, card.badge, center, top + h / 4);
                graphics.setFont(Font.getFont_jstatic(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(11, Math.min(w / 10, h / 13))));
                GDSettingsDialog.center(graphics, card.title, center, top + h * 2 / 5);
                graphics.setFont(regular);
                GDUpgradePicker.description(graphics, card.description, center, top + h * 11 / 20, w - 26);
                GDSettingsDialog.center(graphics, card.stat, center, top + h * 7 / 8);
            }
            int button = cast(int) this.bounds.length - 4;
            GDSettingsDialog.box(graphics, x + this.bounds[button], y + this.bounds[button + 1], this.bounds[button + 2], this.bounds[button + 3], (this.rerolls > 0 ? 0x395d90 : 0x3e4353));
            GDSettingsDialog.center(graphics, jstr(this.rerollText) ~ " (" ~ jstr(this.rerolls) ~ ")", x + width / 2, y + this.bounds[button + 1] + this.bounds[button + 3] / 2);
        } catch (Throwable jthrowable0) { jthrown0 = true; jfinally0(); throw jthrowable0; } finally { if (!jthrown0) { jfinally0(); } } }
    }

    static final class Card : JObjectBase
    {
        string id; alias id_jfield = id;
        string title; alias title_jfield = title;
        string description; alias description_jfield = description;
        string icon; alias icon_jfield = icon;
        string rarity; alias rarity_jfield = rarity;
        string badge; alias badge_jfield = badge;
        string stat; alias stat_jfield = stat;
        

        this(string id, string title, string description, string icon, string rarity, string badge, string stat)
        {
            this.id = id;
            this.title = title;
            this.description = description;
            this.icon = icon;
            this.rarity = rarity;
            this.badge = badge;
            this.stat = stat;
        }
        

        int color()
        {
            if (jstring_equalsIgnoreCase("Legendary", this.rarity)) {
                return 0xffbd42;
            }
            if (jstring_equalsIgnoreCase("Epic", this.rarity)) {
                return 0xc48aff;
            }
            if (jstring_equalsIgnoreCase("Rare", this.rarity)) {
                return 0x61c9ff;
            }
            return 0x7be3b2;
        }
    }
}

