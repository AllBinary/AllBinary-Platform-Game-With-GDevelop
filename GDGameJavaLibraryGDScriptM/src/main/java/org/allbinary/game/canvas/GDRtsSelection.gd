# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDRtsSelection
extends JObject

const jinterfaces_GDRtsSelection = " "
const jclassname_GDRtsSelection = "org.allbinary.game.canvas.GDRtsSelection"
var selected_pGDRtsSelection = null
var preview_pGDRtsSelection = null
var startX_pGDRtsSelection = 0
var startY_pGDRtsSelection = 0
var dragging_pGDRtsSelection = false
var additive_pGDRtsSelection = false
var subtractive_pGDRtsSelection = false

func jfields_GDRtsSelection():
    self.selected_pGDRtsSelection = HashSet.new().jinit_HashSet_0()
    self.preview_pGDRtsSelection = HashSet.new().jinit_HashSet_0()
    return self

func jinit_GDRtsSelection_0():
    super.jinit_JObject_0()
    self.jfields_GDRtsSelection()
    return self

func reset_0():
    self.selected_pGDRtsSelection.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.preview_pGDRtsSelection.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.dragging_pGDRtsSelection = false

func contains_2(unit, pending):
    return ((self.preview_pGDRtsSelection if pending else self.selected_pGDRtsSelection)).contains_1(unit)

func update_9(state, units, painter, x, y, button, add, subtract, color):
    var jcN115230 = painter.control_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN115230.beginFrame_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var pressed = state.pointerDown_1(button)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (pressed and (not self.dragging_pGDRtsSelection)):
        self.dragging_pGDRtsSelection = true
        self.startX_pGDRtsSelection = x
        self.startY_pGDRtsSelection = y
        var jcN115440 = state.held_1(add)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.additive_pGDRtsSelection = jcN115440
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN115487 = state.held_1(subtract)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.subtractive_pGDRtsSelection = jcN115487
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((not self.additive_pGDRtsSelection) and (not self.subtractive_pGDRtsSelection)):
            self.selected_pGDRtsSelection.clear_0()
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if (not self.dragging_pGDRtsSelection):
        return
    var left = Math.min_2(self.startX_pGDRtsSelection, x)
    if jexc_pending[0] and JThrowable.pending != null: return
    var right = Math.max_2(self.startX_pGDRtsSelection, x)
    if jexc_pending[0] and JThrowable.pending != null: return
    var top = Math.min_2(self.startY_pGDRtsSelection, y)
    if jexc_pending[0] and JThrowable.pending != null: return
    var bottom = Math.max_2(self.startY_pGDRtsSelection, y)
    if jexc_pending[0] and JThrowable.pending != null: return
    var box = ((left != right) and (top != bottom))
    if (pressed and box):
        var jcN116008 = painter.control_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        jcN116008.rectangle_5(left, top, right, bottom, color)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.preview_pGDRtsSelection.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    for unit in J.jiterable(units):
        if unit.isDestroyed_0():
            self.selected_pGDRtsSelection.remove_1(unit)
            if jexc_pending[0] and JThrowable.pending != null: return
            continue
        if jexc_pending[0] and JThrowable.pending != null: return
        var anyType = unit.gdObject
        var jcN116239 = anyType.CenterX_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var centerX = (((int(jcN116239 - unit.spriteOriginX_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN116306 = anyType.CenterY_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var centerY = (((int(jcN116306 - unit.spriteOriginY_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
        var contains = (((((centerX >= left) and (centerX <= right)) and (centerY >= top)) and (centerY <= bottom)) if box else unit.pathContains_2(x, y))
        if jexc_pending[0] and JThrowable.pending != null: return
        if contains:
            self.preview_pGDRtsSelection.add_1(unit)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if (not pressed):
        if self.subtractive_pGDRtsSelection:
            self.selected_pGDRtsSelection.removeAll_1(self.preview_pGDRtsSelection)
            if jexc_pending[0] and JThrowable.pending != null: return
        else:
            self.selected_pGDRtsSelection.addAll_1(self.preview_pGDRtsSelection)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        self.preview_pGDRtsSelection.clear_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.dragging_pGDRtsSelection = false
    if jexc_pending[0] and JThrowable.pending != null: return

