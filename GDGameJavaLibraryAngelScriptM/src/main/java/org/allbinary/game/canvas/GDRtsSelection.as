// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Tracks the drag preview independently of the committed selection. 
class GDRtsSelection : JObjectBase
{
    HashSet@ selected_GDRtsSelection;
    HashSet@ preview_GDRtsSelection;
    int startX_GDRtsSelection;
    int startY_GDRtsSelection;
    bool dragging_GDRtsSelection;
    bool additive_GDRtsSelection;
    bool subtractive_GDRtsSelection;

    // Java field initializers run after the super constructor
    void jfields_GDRtsSelection()
    {
    @this.selected_GDRtsSelection = HashSet().jinit_HashSet();
    @this.preview_GDRtsSelection = HashSet().jinit_HashSet();
    
    
    
    
    
    }

    GDRtsSelection@ jinit_GDRtsSelection()
    {
        this.jfields_GDRtsSelection();
        return this;
    }
    

    void reset()
    {
        this.selected_GDRtsSelection.clear();
        this.preview_GDRtsSelection.clear();
        this.dragging_GDRtsSelection = false;
    }
    

    bool contains(GDGameLayer@ unit, bool pending)
    {
        return ((pending ? this.preview_GDRtsSelection : this.selected_GDRtsSelection)).contains(unit);
    }
    

    void update(GDInstructionState@ state, ArrayList@ units, GDGameLayer@ painter, int x, int y, string button, string add, string subtract, int color)
    {
        painter.control().beginFrame();
        bool pressed = state.pointerDown(button);
        if (pressed && !this.dragging_GDRtsSelection) {
            this.dragging_GDRtsSelection = true;
            this.startX_GDRtsSelection = x;
            this.startY_GDRtsSelection = y;
            this.additive_GDRtsSelection = state.held(add);
            this.subtractive_GDRtsSelection = state.held(subtract);
            if (!this.additive_GDRtsSelection && !this.subtractive_GDRtsSelection) {
                this.selected_GDRtsSelection.clear();
            }
        }
        if (!this.dragging_GDRtsSelection) {
            return;
        }
        int left = Math::min(this.startX_GDRtsSelection, x);
        int right = Math::max(this.startX_GDRtsSelection, x);
        int top = Math::min(this.startY_GDRtsSelection, y);
        int bottom = Math::max(this.startY_GDRtsSelection, y);
        bool box = left != right && top != bottom;
        if (pressed && box) {
            painter.control().rectangle(left, top, right, bottom, color);
        }
        this.preview_GDRtsSelection.clear();
        { Iterator@ jeach0 = units.iterator(); while (jeach0.hasNext()) {
            GDGameLayer@ unit = cast<GDGameLayer>(jeach0.next());
            if (unit.isDestroyed()) {
                this.selected_GDRtsSelection.remove(unit);
                continue;
            }
            GDObject@ anyType = unit.gdObject;
            int centerX = anyType.CenterX() - unit.spriteOriginX();
            int centerY = anyType.CenterY() - unit.spriteOriginY();
            bool contains = (box ? centerX >= left && centerX <= right && centerY >= top && centerY <= bottom : unit.pathContains(x, y));
            if (contains) {
                this.preview_GDRtsSelection.add(unit);
            }
        } }
        if (!pressed) {
            if (this.subtractive_GDRtsSelection) {
                this.selected_GDRtsSelection.removeAll(this.preview_GDRtsSelection);
            } else {
                this.selected_GDRtsSelection.addAll(this.preview_GDRtsSelection);
            }
            this.preview_GDRtsSelection.clear();
            this.dragging_GDRtsSelection = false;
        }
    }
}

