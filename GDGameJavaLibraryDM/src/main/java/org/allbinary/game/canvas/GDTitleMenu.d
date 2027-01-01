// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDTitleMenu;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_canvas_GDInstructionState;

//Selection and hit areas for a sprite-backed GDevelop title menu.
final class GDTitleMenu : JObjectBase
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    private bool horizontal; alias horizontal_jfield = horizontal;
    private bool keyboard; alias keyboard_jfield = keyboard;
    private string[] names; alias names_jfield = names;
    private bool[] disabled; alias disabled_jfield = disabled;
    private int[] bounds; alias bounds_jfield = bounds;
    private int selected; alias selected_jfield = selected;
    private string clicked_jfield = "";
    private long lastFrame = cast(long) (-1); alias lastFrame_jfield = lastFrame;
    private bool focused; alias focused_jfield = focused;
    private bool initialized; alias initialized_jfield = initialized;
    private bool initialVisibility; alias initialVisibility_jfield = initialVisibility;
    private static __gshared GDTitleMenu jcell_EMPTY;
    static ref GDTitleMenu EMPTY() { jclinit(); return jcell_EMPTY; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_EMPTY = new GDTitleMenu(false, false, jnewArray!(string[])(0), jnewArray!(int[])(0));
}
    

    this(bool horizontal, bool keyboard, string[] names, int[] bounds)
    {
        this.horizontal = horizontal;
        this.keyboard = keyboard;
        this.names = names;
        this.disabled = jnewArray!(bool[])(cast(int) names.length);
        this.bounds = bounds;
    }
    

    string clicked()
    {
        return this.clicked_jfield;
    }
    

    private void move(int step)
    {
        for (int i = 0; i < cast(int) this.names.length; i++) {
            this.selected_jfield = jrem((this.selected_jfield + step + cast(int) this.names.length), cast(int) this.names.length);
            if (!this.disabled[this.selected_jfield]) {
                break;
            }
        }
    }
    

    void enable(string name, bool enabled)
    {
        for (int i = 0; i < cast(int) this.names.length; i++) {
            if (jstring_equals(this.names[i], name)) {
                this.disabled[i] = !enabled;
                if (!enabled && this.selected_jfield == i) {
                    this.move(1);
                }
            }
        }
    }
    

    void show(GDGameLayer layer, bool visible)
    {
        if (!this.initialized) {
            this.initialVisibility = visible;
            this.initialized = true;
        }
        layer.setVisible(visible);
        this.clicked_jfield = "";
        this.focused_jfield = false;
        this.selected_jfield = 0;
        if (cast(int) this.disabled.length > 0 && this.disabled[0]) {
            this.move(1);
        }
    }
    

    void reset(GDGameLayer layer)
    {
        this.lastFrame = cast(long) (-1);
        for (int i = 0; i < cast(int) this.disabled.length; i++) {
            this.disabled[i] = false;
        }
        this.show(layer, this.initialVisibility);
    }
    

    bool input(GDInstructionState state, GDGameLayer layer)
    {
        if (!layer.isVisible() || cast(int) this.names.length == 0) {
            return false;
        }
        if (this.lastFrame == state.frameIndex()) {
            return !jstring_isEmpty(this.clicked_jfield);
        }
        this.lastFrame = state.frameIndex();
        this.clicked_jfield = "";
        int hit = state.titleHit(layer, this.bounds);
        if (hit >= 0 && !this.disabled[hit]) {
            this.selected_jfield = hit;
            this.focused_jfield = true;
            this.clicked_jfield = this.names[hit];
        } else if (this.keyboard) {
            bool next = state.justPressed((this.horizontal ? "Right" : "Down")) || state.justPressed((this.horizontal ? "d" : "s"));
            bool previous = state.justPressed((this.horizontal ? "Left" : "Up")) || state.justPressed((this.horizontal ? "a" : "w"));
            if (next || previous) {
                this.move((next ? 1 : -1));
                this.focused_jfield = true;
            }
            if (!this.disabled[this.selected_jfield] && (state.justPressed("Return") || state.justPressed("Space"))) {
                this.clicked_jfield = this.names[this.selected_jfield];
            }
        }
        return !jstring_isEmpty(this.clicked_jfield);
    }
    

    void paint(Graphics graphics, int x, int y)
    {
        for (int i = 0; i < cast(int) this.names.length; i++) {
            int index = 2 + 4 * i;
            int left = x + this.bounds[index];
            int top = y + this.bounds[index + 1];
            int width = this.bounds[index + 2];
            int height = this.bounds[index + 3];
            if (this.disabled[i]) {
                graphics.setColor(0x393939);
                for (int row = 0; row < height; row += 3) {
                    graphics.fillRect(left, top + row, width, 1);
                }
            } else if (this.focused_jfield && i == this.selected_jfield) {
                graphics.setColor(0xffffff);
                graphics.drawRect(left - 2, top - 2, width + 3, height + 3);
            }
        }
    }
}

