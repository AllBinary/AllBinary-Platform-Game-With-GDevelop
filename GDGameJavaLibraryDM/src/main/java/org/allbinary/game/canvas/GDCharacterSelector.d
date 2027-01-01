// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDCharacterSelector;

import jall;
static import java_util_ArrayList;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layer_GDWorldImage;
static import org_allbinary_game_canvas_GDInstructionState;
static import org_allbinary_game_canvas_GDInstruction;
static import org_allbinary_game_canvas_GDSettingsDialog;

//CharacterSelector carousel. The selected item is distinct from the currently focused card.
final class GDCharacterSelector : JObjectBase
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDWorldImage = org_allbinary_game_layer_GDWorldImage.GDWorldImage;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    alias GDInstruction = org_allbinary_game_canvas_GDInstruction.GDInstruction;
    alias GDSettingsDialog = org_allbinary_game_canvas_GDSettingsDialog.GDSettingsDialog;
    private ArrayList cards; alias cards_jfield = cards;
    private string[] labels; alias labels_jfield = labels;
    private int[] bounds; alias bounds_jfield = bounds;
    private string[][] animations; alias animations_jfield = animations;
    private int focused_jfield;
    private string selected_jfield = "";
    private string lockedChoice_jfield = "";
    private long selectedFrame = cast(long) (-1); alias selectedFrame_jfield = selectedFrame;
    private long lockedFrame = cast(long) (-1); alias lockedFrame_jfield = lockedFrame;
    private long inputFrame = cast(long) (-1); alias inputFrame_jfield = inputFrame;
    private static __gshared GDCharacterSelector jcell_EMPTY;
    static ref GDCharacterSelector EMPTY() { jclinit(); return jcell_EMPTY; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_EMPTY = new GDCharacterSelector(jnewArray!(string[])(0), jnewArray!(int[])(0), jnewArray!(string[][])(0));
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDCharacterSelector()
{
    this.cards = new ArrayList();
}
    

    this(string[] labels, int[] bounds, string[][] animations)
    {
        this.jfields_GDCharacterSelector();
        this.labels = labels;
        this.bounds = bounds;
        this.animations = animations;
    }
    

    void reset()
    {
        this.cards.clear();
        this.focused_jfield = 0;
        this.selected_jfield = "";
        this.lockedChoice_jfield = "";
        this.selectedFrame = cast(long) (-1);
        this.lockedFrame = cast(long) (-1);
        this.inputFrame = cast(long) (-1);
    }
    

    private int find(string id)
    {
        for (int index = 0; index < this.cards.size(); index++) {
            if (jstring_equals(id, (jcast!(GDCharacterSelector.Card)(this.cards.get(index))).id)) {
                return index;
            }
        }
        return -1;
    }
    

    private void add(GDInstructionState state, GDCharacterSelector.Card card)
    {
        foreach (string[] frames; this.animations) {
            if (cast(int) frames.length > 1 && jstring_equals(frames[0], card.animation)) {
                card.images = jnewArray!(GDWorldImage[])(cast(int) frames.length - 1);
                for (int i = 1; i < cast(int) frames.length; i++) {
                    card.images[i - 1] = state.worldImage(frames[i])[0];
                }
                break;
            }
        }
        int index = this.find(card.id);
        if (index < 0) {
            this.cards.add(card);
        } else {
            this.cards.set(index, card);
        }
    }
    

    private void confirm(GDCharacterSelector.Card card, long frame)
    {
        if (card.locked) {
            this.lockedChoice_jfield = card.id;
            this.lockedFrame = frame;
        } else {
            this.selected_jfield = card.id;
            this.selectedFrame = frame;
        }
    }
    

    private void input(GDInstructionState state, GDGameLayer layer)
    {
        long frame = state.frameIndex();
        if (this.inputFrame == frame || this.cards.isEmpty() || !layer.isVisible()) {
            return;
        }
        this.inputFrame = frame;
        int hit = state.titleHit(layer, this.bounds);
        if (hit == 0 || state.justPressed("Left") || state.justPressed("a")) {
            this.focused_jfield = jrem((this.focused_jfield + this.cards.size() - 1), this.cards.size());
        } else if (hit == 1 || state.justPressed("Right") || state.justPressed("d")) {
            this.focused_jfield = jrem((this.focused_jfield + 1), this.cards.size());
        }
        if (hit == 2 || state.justPressed("Return") || state.justPressed("Space") || state.justPressed("NumpadReturn")) {
            this.confirm(jcast!(GDCharacterSelector.Card)(this.cards.get(this.focused_jfield)), frame);
        }
    }
    

    bool process(GDInstruction data, GDGameLayer layer, string operation)
    {
        long frame = data.state.frameIndex();
        if (jstring_equals("WasItemSelected", operation) || jstring_equals("WasLockedItemChosen", operation)) {
            this.input(data.state, layer);
            return (jstring_equals("WasItemSelected", operation) ? this.selectedFrame == frame : this.lockedFrame == frame);
        }
        string id = data.text(data.p(1));
        if (jstring_equals("AddItem", operation)) {
            this.add(data.state, new GDCharacterSelector.Card(id, data.text(data.p(2)), data.text(data.p(3)), data.text(data.p(4))));
            return true;
        }
        int index = this.find(id);
        if (index < 0) {
            return false;
        }
        GDCharacterSelector.Card card = jcast!(GDCharacterSelector.Card)(this.cards.get(index));
        switch (operation) {
        case "SetItemStats": {
                for (int i = 0; i < cast(int) card.stats.length; i++) {
                    card.stats[i] = Math.max(0, Math.min(100, jprim!(int)(Math.round(data.n(i + 2)))));
                }
                break;
        }
        case "LockItem": {
                card.locked = jstring_equalsIgnoreCase("yes", data.p(2)) || jstring_equalsIgnoreCase("true", data.p(2));
                card.price = jdoubleToInt(data.n(3));
                break;
        }
        case "SelectItem": {
                this.selected_jfield = id;
                this.focused_jfield = index;
                break;
        }
        case "FocusItem": {
                this.focused_jfield = index;
                break;
        }
        case "ChooseItem": {
                this.confirm(card, frame);
                break;
        }
        case "IsItemLocked": {
                return card.locked;
        }
        default: {
                return false;
        }
        }
        return true;
    }
    

    string selected()
    {
        return this.selected_jfield;
    }
    

    string lockedChoice()
    {
        return this.lockedChoice_jfield;
    }
    

    string focused()
    {
        return (this.cards.isEmpty() ? "" : (jcast!(GDCharacterSelector.Card)(this.cards.get(this.focused_jfield))).id);
    }
    

    static void button(Graphics g, int[] bounds, int index, int x, int y, string label)
    {
        int start = 2 + index * 4;
        int left = x + bounds[start];
        int top = y + bounds[start + 1];
        int width = bounds[start + 2];
        int height = bounds[start + 3];
        GDSettingsDialog.box(g, left, top, width, height, 0x3967a0);
        GDSettingsDialog.center(g, label, left + width / 2, top + height / 2);
    }
    

    void paint(Graphics g, int x, int y)
    {
        if (this.cards.isEmpty()) {
            return;
        }
        Font original = g.getFont();
        int color = g.getColor();
        { bool jthrown0; void jfinally0() {
            g.setFont(original);
            g.setColor(color);
        }
        try {
            int center = x + this.bounds[0] / 2;
            GDSettingsDialog.box(g, x, y, this.bounds[0], this.bounds[1], 0x14263e);
            g.setFont(Font.getFont_jstatic(Font.FACE_SYSTEM, Font.STYLE_BOLD, 32));
            GDSettingsDialog.center(g, this.labels[0], center, y + 66);
            for (int delta = -1; delta <= 1; delta++) {
                if (Math.abs(delta) >= this.cards.size()) {
                    continue;
                }
                GDCharacterSelector.Card card = jcast!(GDCharacterSelector.Card)(this.cards.get(Math.floorMod(this.focused_jfield + delta, this.cards.size())));
                int mid = center + delta * 258;
                int top = y + 128 + 28 * Math.abs(delta);
                int width = (delta == 0 ? 268 : 190);
                int height = (delta == 0 ? 362 : 304);
                GDSettingsDialog.box(g, mid - width / 2 - 3, top - 3, width + 6, height + 6, (delta == 0 ? 0xe9c064 : 0x344869));
                GDSettingsDialog.box(g, mid - width / 2, top, width, height, 0x223957);
                if (cast(int) card.images.length > 0) {
                    GDWorldImage image = card.images[cast(int) ((jrem((System.currentTimeMillis() / 120L), cast(long) (cast(int) card.images.length))))];
                    int size = (delta == 0 ? 128 : 92);
                    int imageWidth = image.getSource().getWidth();
                    int imageHeight = image.getSource().getHeight();
                    int largest = Math.max(1, Math.max(imageWidth, imageHeight));
                    int w = jdiv(imageWidth * size, largest);
                    int h = jdiv(imageHeight * size, largest);
                    image.draw(g, mid - w / 2, top + 20 + (size - h) / 2, 0, w, h);
                }
                g.setFont(Font.getFont_jstatic(Font.FACE_SYSTEM, Font.STYLE_BOLD, 21));
                GDSettingsDialog.center(g, card.name, mid, top + height - 176);
                g.setFont(Font.getFont_jstatic(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 15));
                GDSettingsDialog.center(g, card.description, mid, top + height - 148);
                for (int i = 0; i < cast(int) card.stats.length; i++) {
                    int row = top + height - 112 + 27 * i;
                    int start = mid - width / 2 + 82;
                    GDSettingsDialog.center(g, this.labels[i + 1], mid - width / 2 + 44, row);
                    GDSettingsDialog.box(g, start, row - 5, width - 100, 10, 0x14263e);
                    GDSettingsDialog.box(g, start, row - 5, (width - 100) * card.stats[i] / 100, 10, 0x50d6bc);
                }
                if (card.locked || jstring_equals(this.selected_jfield, card.id)) {
                    GDSettingsDialog.center(g, (card.locked ? jstr(this.labels[6]) ~ " " ~ jstr(card.price) : this.labels[5]), mid, top + height - 24);
                }
            }
            g.setFont(Font.getFont_jstatic(Font.FACE_SYSTEM, Font.STYLE_BOLD, 23));
            GDCharacterSelector.button(g, this.bounds, 0, x, y, "<");
            GDCharacterSelector.button(g, this.bounds, 1, x, y, ">");
            GDCharacterSelector.button(g, this.bounds, 2, x, y, ((jcast!(GDCharacterSelector.Card)(this.cards.get(this.focused_jfield))).locked ? this.labels[6] : this.labels[4]));
        } catch (Throwable jthrowable0) { jthrown0 = true; jfinally0(); throw jthrowable0; } finally { if (!jthrown0) { jfinally0(); } } }
    }

    static final class Card : JObjectBase
    {
        string id; alias id_jfield = id;
        string name; alias name_jfield = name;
        string description; alias description_jfield = description;
        string animation; alias animation_jfield = animation;
        int[] stats; alias stats_jfield = stats;
        GDWorldImage[] images; alias images_jfield = images;
        bool locked; alias locked_jfield = locked;
        int price; alias price_jfield = price;

    // Java field initializers and instance initializer blocks run after the super constructor
    private void jfields_Card()
    {
        this.stats = new int[](3);
        this.images = jnewArray!(GDWorldImage[])(0);
    }
        

        this(string id, string name, string description, string animation)
        {
            this.jfields_Card();
            this.id = id;
            this.name = name;
            this.description = description;
            this.animation = animation;
        }
    }
}

