# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDTitleMenu
extends JObject

const jinterfaces_GDTitleMenu = " "
const jclassname_GDTitleMenu = "org.allbinary.game.canvas.GDTitleMenu"
var horizontal_pGDTitleMenu = false
var keyboard_pGDTitleMenu = false
var names_pGDTitleMenu = null
var disabled_pGDTitleMenu = null
var bounds_pGDTitleMenu = null
var selected_pGDTitleMenu = 0
var clicked_pGDTitleMenu = ""
var lastFrame_pGDTitleMenu = J.jint(-1)
var focused_pGDTitleMenu = false
var initialized_pGDTitleMenu = false
var initialVisibility_pGDTitleMenu = false
static var EMPTY = null
static func jget_EMPTY():
    jclinit_GDTitleMenu()
    return EMPTY
static func jset_EMPTY(value):
    jclinit_GDTitleMenu()
    EMPTY = value
    return value

static var jclinitstate_GDTitleMenu = false
static func jclinit_GDTitleMenu():
    if jclinitstate_GDTitleMenu:
        return
    jclinitstate_GDTitleMenu = true
    EMPTY = GDTitleMenu.new().jinit_GDTitleMenu_4(false, false, J.jnewarray(0, null), J.jnewarray(0, 0))

func jfields_GDTitleMenu():
    return self

func jinit_GDTitleMenu_4(horizontal, keyboard, names, bounds):
    jclinit_GDTitleMenu()
    super.jinit_JObject_0()
    self.jfields_GDTitleMenu()
    self.horizontal_pGDTitleMenu = horizontal
    self.keyboard_pGDTitleMenu = keyboard
    self.names_pGDTitleMenu = names
    self.disabled_pGDTitleMenu = J.jnewarray(J.jlen(names), false)
    self.bounds_pGDTitleMenu = bounds
    return self

func clicked_0():
    return self.clicked_pGDTitleMenu

func move_1(step):
    if true:
        var i = 0
        while ((i < J.jlen(self.names_pGDTitleMenu))):
            var jcN115547 = J.jrem(((((int((((int(self.selected_pGDTitleMenu + step) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jlen(self.names_pGDTitleMenu)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), J.jlen(self.names_pGDTitleMenu))
            if jexc_pending[0] and JThrowable.pending != null: return
            self.selected_pGDTitleMenu = jcN115547
            if jexc_pending[0] and JThrowable.pending != null: return
            if (not self.disabled_pGDTitleMenu[self.selected_pGDTitleMenu]):
                break
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func enable_2(name, enabled):
    if true:
        var i = 0
        while ((i < J.jlen(self.names_pGDTitleMenu))):
            if J.s_equals_1(self.names_pGDTitleMenu[i], name):
                self.disabled_pGDTitleMenu[i] = (not enabled)
                if ((not enabled) and (self.selected_pGDTitleMenu == i)):
                    move_1(1)
                    if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func show_2(layer, visible):
    if (not self.initialized_pGDTitleMenu):
        self.initialVisibility_pGDTitleMenu = visible
        self.initialized_pGDTitleMenu = true
    layer.setVisible_1(visible)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.clicked_pGDTitleMenu = ""
    self.focused_pGDTitleMenu = false
    self.selected_pGDTitleMenu = 0
    if ((J.jlen(self.disabled_pGDTitleMenu) > 0) and self.disabled_pGDTitleMenu[0]):
        move_1(1)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func reset_1(layer):
    self.lastFrame_pGDTitleMenu = J.jint(-1)
    if true:
        var i = 0
        while ((i < J.jlen(self.disabled_pGDTitleMenu))):
            self.disabled_pGDTitleMenu[i] = false
            i = J.jint(i + 1)
    show_2(layer, self.initialVisibility_pGDTitleMenu)
    if jexc_pending[0] and JThrowable.pending != null: return

func input_2(state, layer):
    if (((not layer.isVisible_0()) or (J.jlen(self.names_pGDTitleMenu) == 0))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((self.lastFrame_pGDTitleMenu == state.frameIndex_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return (not J.s_isEmpty_0(self.clicked_pGDTitleMenu))
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN116851 = state.frameIndex_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    self.lastFrame_pGDTitleMenu = jcN116851
    if jexc_pending[0] and JThrowable.pending != null: return false
    self.clicked_pGDTitleMenu = ""
    var hit = state.titleHit_2(layer, self.bounds_pGDTitleMenu)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((hit >= 0) and (not self.disabled_pGDTitleMenu[hit])):
        self.selected_pGDTitleMenu = hit
        self.focused_pGDTitleMenu = true
        self.clicked_pGDTitleMenu = self.names_pGDTitleMenu[hit]
    elif self.keyboard_pGDTitleMenu:
        var jcN117055 = state.justPressed_1(("Right" if self.horizontal_pGDTitleMenu else "Down"))
        if jexc_pending[0] and JThrowable.pending != null: return false
        var next = (jcN117055 or state.justPressed_1(("d" if self.horizontal_pGDTitleMenu else "s")))
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN117174 = state.justPressed_1(("Left" if self.horizontal_pGDTitleMenu else "Up"))
        if jexc_pending[0] and JThrowable.pending != null: return false
        var previous = (jcN117174 or state.justPressed_1(("a" if self.horizontal_pGDTitleMenu else "w")))
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (next or previous):
            move_1((1 if next else J.jint(-1)))
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.focused_pGDTitleMenu = true
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (((not self.disabled_pGDTitleMenu[self.selected_pGDTitleMenu]) and ((state.justPressed_1("Return") or state.justPressed_1("Space"))))) and not (jexc_pending[0] and JThrowable.pending != null):
            self.clicked_pGDTitleMenu = self.names_pGDTitleMenu[self.selected_pGDTitleMenu]
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (not J.s_isEmpty_0(self.clicked_pGDTitleMenu))

func paint_3(graphics, x, y):
    if true:
        var i = 0
        while ((i < J.jlen(self.names_pGDTitleMenu))):
            var index = (((int(2 + (((int(4 * i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            var left = (((int(x + self.bounds_pGDTitleMenu[index]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            var top = (((int(y + self.bounds_pGDTitleMenu[(((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            var width = self.bounds_pGDTitleMenu[(((int(index + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
            var height = self.bounds_pGDTitleMenu[(((int(index + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
            if self.disabled_pGDTitleMenu[i]:
                graphics.setColor_1(0x393939)
                if jexc_pending[0] and JThrowable.pending != null: return
                if true:
                    var row = 0
                    while ((row < height)):
                        graphics.fillRect_4(left, (((int(top + row) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), width, 1)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        row = (((int(row + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif (self.focused_pGDTitleMenu and (i == self.selected_pGDTitleMenu)):
                graphics.setColor_1(0xffffff)
                if jexc_pending[0] and JThrowable.pending != null: return
                graphics.drawRect_4((((int(left - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(top - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(width + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(height + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

