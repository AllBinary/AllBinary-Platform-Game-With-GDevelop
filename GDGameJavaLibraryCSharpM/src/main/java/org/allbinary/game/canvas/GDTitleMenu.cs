// Generated Code Do Not Modify

using System;
using System.Linq;
using Graphics = javax.microedition.lcdui.Graphics;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;

namespace org.allbinary.game.canvas;

// Selection and hit areas for a sprite-backed GDevelop title menu. 
public class GDTitleMenu
{
    public static readonly GDTitleMenu EMPTY = new GDTitleMenu(false, false, new string[0], new int[0]);
    private readonly bool horizontal;
    private readonly bool keyboard;
    private readonly string[] names;
    private readonly bool[] disabled;
    private readonly int[] bounds;
    private int selected = 0;
    private string clickedField = "";
    private long lastFrame = unchecked(((long) (-1)));
    private bool focused = false;
    private bool initialized = false;
    private bool initialVisibility = false;
    public GDTitleMenu(bool horizontal, bool keyboard, string[] names, int[] bounds)
    {
        this.horizontal = horizontal;
        this.keyboard = keyboard;
        this.names = names;
        this.disabled = new bool[names.Length];
        this.bounds = bounds;
    }

    public virtual string clicked()
    {
        return this.clickedField;
    }

    private void move(int step)
    {
        for (int i = 0; i < this.names.Length; i++) {
            this.selected = JavaOps.rem((this.selected + step + this.names.Length), this.names.Length);
            if (!this.disabled[this.selected]) {
                break;
            }
        }
    }

    public virtual void enable(string name, bool enabled)
    {
        for (int i = 0; i < this.names.Length; i++) {
            if (this.names[i].Equals(name)) {
                this.disabled[i] = !enabled;
                if (!enabled && this.selected == i) {
                    this.move(1);
                }
            }
        }
    }

    public virtual void show(GDGameLayer layer, bool visible)
    {
        if (!this.initialized) {
            this.initialVisibility = visible;
            this.initialized = true;
        }
        layer.setVisible(visible);
        this.clickedField = "";
        this.focused = false;
        this.selected = 0;
        if (this.disabled.Length > 0 && this.disabled[0]) {
            this.move(1);
        }
    }

    public virtual void reset(GDGameLayer layer)
    {
        this.lastFrame = unchecked(((long) (-1)));
        for (int i = 0; i < this.disabled.Length; i++) {
            this.disabled[i] = false;
        }
        this.show(layer, this.initialVisibility);
    }

    public virtual bool input(GDInstructionState state, GDGameLayer layer)
    {
        if (!layer.isVisible() || this.names.Length == 0) {
            return false;
        }
        if (this.lastFrame == state.frameIndex()) {
            return !(this.clickedField.Length == 0);
        }
        this.lastFrame = state.frameIndex();
        this.clickedField = "";
        int hit = state.titleHit(layer, this.bounds);
        if (hit >= 0 && !this.disabled[hit]) {
            this.selected = hit;
            this.focused = true;
            this.clickedField = this.names[hit];
        } else if (this.keyboard) {
            bool next = state.justPressed((this.horizontal ? "Right" : "Down")) || state.justPressed((this.horizontal ? "d" : "s"));
            bool previous = state.justPressed((this.horizontal ? "Left" : "Up")) || state.justPressed((this.horizontal ? "a" : "w"));
            if (next || previous) {
                this.move((next ? 1 : -1));
                this.focused = true;
            }
            if (!this.disabled[this.selected] && (state.justPressed("Return") || state.justPressed("Space"))) {
                this.clickedField = this.names[this.selected];
            }
        }
        return !(this.clickedField.Length == 0);
    }

    public virtual void paint(Graphics graphics, int x, int y)
    {
        for (int i = 0; i < this.names.Length; i++) {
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
            } else if (this.focused && i == this.selected) {
                graphics.setColor(0xffffff);
                graphics.drawRect(left - 2, top - 2, width + 3, height + 3);
            }
        }
    }

}

