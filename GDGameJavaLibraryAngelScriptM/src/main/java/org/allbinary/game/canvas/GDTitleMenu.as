// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Selection and hit areas for a sprite-backed GDevelop title menu. 
class GDTitleMenu : JObjectBase
{
    bool horizontal_GDTitleMenu;
    bool keyboard_GDTitleMenu;
    string[]@ names_GDTitleMenu;
    bool[]@ disabled_GDTitleMenu;
    int[]@ bounds_GDTitleMenu;
    int selected_GDTitleMenu;
    string clicked_GDTitleMenu;
    int64 lastFrame_GDTitleMenu;
    bool focused_GDTitleMenu;
    bool initialized_GDTitleMenu;
    bool initialVisibility_GDTitleMenu;

    // Java field initializers run after the super constructor
    void jfields_GDTitleMenu()
    {
    
    
    
    
    
    
    this.clicked_GDTitleMenu = "";
    this.lastFrame_GDTitleMenu = int64(-1);
    
    
    
    }
    

    GDTitleMenu@ jinit_GDTitleMenu(bool horizontal, bool keyboard, string[]@ names, int[]@ bounds)
    {
        this.jfields_GDTitleMenu();
        this.horizontal_GDTitleMenu = horizontal;
        this.keyboard_GDTitleMenu = keyboard;
        @this.names_GDTitleMenu = names;
        @this.disabled_GDTitleMenu = array<bool>(int(names.length()));
        @this.bounds_GDTitleMenu = bounds;
        return this;
    }
    

    string clicked()
    {
        return this.clicked_GDTitleMenu;
    }
    

    void move(int step)
    {
        for (int i = 0; i < int(this.names_GDTitleMenu.length()); i++) {
            this.selected_GDTitleMenu = jrem(int(this.names_GDTitleMenu.length()), (this.selected_GDTitleMenu + step + int(this.names_GDTitleMenu.length())));
            if (!this.disabled_GDTitleMenu[this.selected_GDTitleMenu]) {
                break;
            }
        }
    }
    

    void enable(string name, bool enabled)
    {
        for (int i = 0; i < int(this.names_GDTitleMenu.length()); i++) {
            if ((this.names_GDTitleMenu[i] == name)) {
                this.disabled_GDTitleMenu[i] = !enabled;
                if (!enabled && this.selected_GDTitleMenu == i) {
                    this.move(1);
                }
            }
        }
    }
    

    void show(GDGameLayer@ layer, bool visible)
    {
        if (!this.initialized_GDTitleMenu) {
            this.initialVisibility_GDTitleMenu = visible;
            this.initialized_GDTitleMenu = true;
        }
        layer.setVisible(visible);
        this.clicked_GDTitleMenu = "";
        this.focused_GDTitleMenu = false;
        this.selected_GDTitleMenu = 0;
        if (int(this.disabled_GDTitleMenu.length()) > 0 && this.disabled_GDTitleMenu[0]) {
            this.move(1);
        }
    }
    

    void reset(GDGameLayer@ layer)
    {
        this.lastFrame_GDTitleMenu = int64(-1);
        for (int i = 0; i < int(this.disabled_GDTitleMenu.length()); i++) {
            this.disabled_GDTitleMenu[i] = false;
        }
        this.show(layer, this.initialVisibility_GDTitleMenu);
    }
    

    bool input(GDInstructionState@ state, GDGameLayer@ layer)
    {
        if (!layer.isVisible() || int(this.names_GDTitleMenu.length()) == 0) {
            return false;
        }
        if (this.lastFrame_GDTitleMenu == state.frameIndex()) {
            return !this.clicked_GDTitleMenu.isEmpty();
        }
        this.lastFrame_GDTitleMenu = state.frameIndex();
        this.clicked_GDTitleMenu = "";
        int hit = state.titleHit(layer, this.bounds_GDTitleMenu);
        if (hit >= 0 && !this.disabled_GDTitleMenu[hit]) {
            this.selected_GDTitleMenu = hit;
            this.focused_GDTitleMenu = true;
            this.clicked_GDTitleMenu = this.names_GDTitleMenu[hit];
        } else if (this.keyboard_GDTitleMenu) {
            bool next = state.justPressed((this.horizontal_GDTitleMenu ? "Right" : "Down")) || state.justPressed((this.horizontal_GDTitleMenu ? "d" : "s"));
            bool previous = state.justPressed((this.horizontal_GDTitleMenu ? "Left" : "Up")) || state.justPressed((this.horizontal_GDTitleMenu ? "a" : "w"));
            if (next || previous) {
                this.move((next ? 1 : -1));
                this.focused_GDTitleMenu = true;
            }
            if (!this.disabled_GDTitleMenu[this.selected_GDTitleMenu] && (state.justPressed("Return") || state.justPressed("Space"))) {
                this.clicked_GDTitleMenu = this.names_GDTitleMenu[this.selected_GDTitleMenu];
            }
        }
        return !this.clicked_GDTitleMenu.isEmpty();
    }
    

    void paint(Graphics@ graphics, int x, int y)
    {
        for (int i = 0; i < int(this.names_GDTitleMenu.length()); i++) {
            int index = 2 + 4 * i;
            int left = x + this.bounds_GDTitleMenu[index];
            int top = y + this.bounds_GDTitleMenu[index + 1];
            int width = this.bounds_GDTitleMenu[index + 2];
            int height = this.bounds_GDTitleMenu[index + 3];
            if (this.disabled_GDTitleMenu[i]) {
                graphics.setColor(int(0x393939));
                for (int row = 0; row < height; row += 3) {
                    graphics.fillRect(left, top + row, width, 1);
                }
            } else if (this.focused_GDTitleMenu && i == this.selected_GDTitleMenu) {
                graphics.setColor(int(0xffffff));
                graphics.drawRect(left - 2, top - 2, width + 3, height + 3);
            }
        }
    }
}

namespace GDTitleMenu
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_EMPTY = GDTitleMenu().jinit_GDTitleMenu(false, false, array<string>(0), array<int>(0));
    }

    GDTitleMenu@ jcell_EMPTY;
    GDTitleMenu@ get_EMPTY() property { jclinit(); return jcell_EMPTY; }
    void set_EMPTY(GDTitleMenu@ value) property { jclinit(); @jcell_EMPTY = value; }
}

