// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDRtsSelection;

import jall;
static import java_util_ArrayList;
static import java_util_HashSet;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_game_canvas_GDInstructionState;

//Tracks the drag preview independently of the committed selection.
final class GDRtsSelection : JObjectBase
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias HashSet = java_util_HashSet.HashSet;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    private HashSet selected; alias selected_jfield = selected;
    private HashSet preview; alias preview_jfield = preview;
    private int startX; alias startX_jfield = startX;
    private int startY; alias startY_jfield = startY;
    private bool dragging; alias dragging_jfield = dragging;
    private bool additive; alias additive_jfield = additive;
    private bool subtractive; alias subtractive_jfield = subtractive;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDRtsSelection()
{
    this.selected_jfield = new HashSet();
    this.preview = new HashSet();
}

this()
{
    this.jfields_GDRtsSelection();
}
    

    void reset()
    {
        this.selected_jfield.clear();
        this.preview.clear();
        this.dragging = false;
    }
    

    bool contains(GDGameLayer unit, bool pending)
    {
        return ((pending ? this.preview : this.selected_jfield)).contains(unit);
    }
    

    void update(GDInstructionState state, ArrayList units, GDGameLayer painter, int x, int y, string button, string add, string subtract, int color)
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
                this.selected_jfield.clear();
            }
        }
        if (!this.dragging) {
            return;
        }
        int left = Math.min(this.startX, x);
        int right = Math.max(this.startX, x);
        int top = Math.min(this.startY, y);
        int bottom = Math.max(this.startY, y);
        bool box = left != right && top != bottom;
        if (pressed && box) {
            painter.control().rectangle(left, top, right, bottom, color);
        }
        this.preview.clear();
        foreach (GDGameLayer unit; jiterableOf!(GDGameLayer)(units)) {
            if (unit.isDestroyed()) {
                this.selected_jfield.remove(unit);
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
                this.selected_jfield.removeAll(this.preview);
            } else {
                this.selected_jfield.addAll(this.preview);
            }
            this.preview.clear();
            this.dragging = false;
        }
    }
}

