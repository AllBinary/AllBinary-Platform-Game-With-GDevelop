// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using GDObject = org.allbinary.game.layout.GDObject;

namespace org.allbinary.game.canvas;

// Tracks the drag preview independently of the committed selection. 
public class GDRtsSelection
{
    private readonly HashSet<GDGameLayer> selected = new HashSet<GDGameLayer>();
    private readonly HashSet<GDGameLayer> preview = new HashSet<GDGameLayer>();
    private int startX = 0;
    private int startY = 0;
    private bool dragging = false;
    private bool additive = false;
    private bool subtractive = false;
    public virtual void reset()
    {
        this.selected.clear();
        this.preview.clear();
        this.dragging = false;
    }

    public virtual bool contains(GDGameLayer unit, bool pending)
    {
        return ((pending ? this.preview : this.selected)).contains(unit);
    }

    // throws Exception
    public virtual void update(GDInstructionState state, ArrayList<GDGameLayer> units, GDGameLayer painter, int x, int y, string button, string add, string subtract, int color)
    {
        painter.control().beginFrame();
        bool pressed = state.pointerDown(button);
        if (pressed && !this.dragging) {
            this.dragging = true;
            this.startX = x;
            this.startY = y;
            this.additive = state.held(add);
            this.subtractive = state.held(subtract);
            if (!this.additive && !this.subtractive) {
                this.selected.clear();
            }
        }
        if (!this.dragging) {
            return;
        }
        int left = Math.Min(this.startX, x);
        int right = Math.Max(this.startX, x);
        int top = Math.Min(this.startY, y);
        int bottom = Math.Max(this.startY, y);
        bool box = left != right && top != bottom;
        if (pressed && box) {
            painter.control().rectangle(left, top, right, bottom, color);
        }
        this.preview.clear();
        foreach (GDGameLayer unit in units) {
            if (unit.isDestroyed()) {
                this.selected.remove(unit);
                continue;
            }
            GDObject anyType = unit.gdObject;
            int centerX = anyType.CenterX() - unit.spriteOriginX();
            int centerY = anyType.CenterY() - unit.spriteOriginY();
            bool contains = (box ? centerX >= left && centerX <= right && centerY >= top && centerY <= bottom : unit.pathContains(x, y));
            if (contains) {
                this.preview.add(unit);
            }
        }
        if (!pressed) {
            if (this.subtractive) {
                this.selected.removeAll(this.preview);
            } else {
                this.selected.addAll(this.preview);
            }
            this.preview.clear();
            this.dragging = false;
        }
    }

}

