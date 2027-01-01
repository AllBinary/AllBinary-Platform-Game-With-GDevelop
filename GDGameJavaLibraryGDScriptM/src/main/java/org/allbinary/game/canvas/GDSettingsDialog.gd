# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDSettingsDialog
extends JObject

const jinterfaces_GDSettingsDialog = " "
const jclassname_GDSettingsDialog = "org.allbinary.game.canvas.GDSettingsDialog"
var pause_pGDSettingsDialog = false
var freeze_pGDSettingsDialog = false
var save_pGDSettingsDialog = false
var closeOnEscape_pGDSettingsDialog = false
var title_pGDSettingsDialog = null
var storage_pGDSettingsDialog = null
var resetLabel_pGDSettingsDialog = null
var bounds_pGDSettingsDialog = null
var buttons_pGDSettingsDialog = null
var rows_pGDSettingsDialog = null
var categories_pGDSettingsDialog = null
var page_pGDSettingsDialog = 0
var selection_pGDSettingsDialog = 0
var first_pGDSettingsDialog = 0
var previousScale_pGDSettingsDialog = 1.0
var lastInput_pGDSettingsDialog = J.jint(-1)
var changed_pGDSettingsDialog = J.jint(-1)
var moved_pGDSettingsDialog = J.jint(-1)
var closed_pGDSettingsDialog = J.jint(-1)
var clicked_pGDSettingsDialog = ""
static var EMPTY = null
static func jget_EMPTY():
    jclinit_GDSettingsDialog()
    return EMPTY
static func jset_EMPTY(value):
    jclinit_GDSettingsDialog()
    EMPTY = value
    return value
static var SLIDER = 0
static func jget_SLIDER():
    jclinit_GDSettingsDialog()
    return SLIDER
static func jset_SLIDER(value):
    jclinit_GDSettingsDialog()
    SLIDER = value
    return value
static var TOGGLE = 1
static func jget_TOGGLE():
    jclinit_GDSettingsDialog()
    return TOGGLE
static func jset_TOGGLE(value):
    jclinit_GDSettingsDialog()
    TOGGLE = value
    return value
static var CHOICE = 2
static func jget_CHOICE():
    jclinit_GDSettingsDialog()
    return CHOICE
static func jset_CHOICE(value):
    jclinit_GDSettingsDialog()
    CHOICE = value
    return value

static var jclinitstate_GDSettingsDialog = false
static func jclinit_GDSettingsDialog():
    if jclinitstate_GDSettingsDialog:
        return
    jclinitstate_GDSettingsDialog = true
    EMPTY = GDSettingsDialog.new().jinit_GDSettingsDialog_9(false, false, false, false, "", "", "", J.jnewarray(0, 0), J.jnewarray(0, null))

func jfields_GDSettingsDialog():
    self.rows_pGDSettingsDialog = ArrayList.new().jinit_ArrayList_0()
    self.categories_pGDSettingsDialog = ArrayList.new().jinit_ArrayList_0()
    return self

func jinit_GDSettingsDialog_9(pause, freeze, save, closeOnEscape, title, storage, resetLabel, bounds, buttons):
    jclinit_GDSettingsDialog()
    super.jinit_JObject_0()
    self.jfields_GDSettingsDialog()
    self.pause_pGDSettingsDialog = pause
    self.freeze_pGDSettingsDialog = freeze
    self.save_pGDSettingsDialog = save
    self.closeOnEscape_pGDSettingsDialog = closeOnEscape
    self.title_pGDSettingsDialog = title
    self.storage_pGDSettingsDialog = storage
    self.resetLabel_pGDSettingsDialog = resetLabel
    self.bounds_pGDSettingsDialog = bounds
    self.buttons_pGDSettingsDialog = buttons
    return self

func add_4(state, item, caption, category):
    for row in J.jiterable(self.rows_pGDSettingsDialog):
        if J.d_equals_1(row.item.id, item.id):
            return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var shared = state.dialogs.register_3(state, self, item)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN124273 = Row.new().jinit_Row_3(shared, caption, category)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.rows_pGDSettingsDialog.add_1(jcN124273)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not self.categories_pGDSettingsDialog.contains_1(category))) and not (jexc_pending[0] and JThrowable.pending != null):
        self.categories_pGDSettingsDialog.add_1(category)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func slider_9(state, id, label, low, high, initial, step, suffix, group):
    var jcN124553 = Item.new().jinit_Item_8(GDSettingsDialog.SLIDER, id, low, high, step, initial, J.jnewarray(0, null), suffix)
    if jexc_pending[0] and JThrowable.pending != null: return
    add_4(state, jcN124553, label, group)
    if jexc_pending[0] and JThrowable.pending != null: return

func toggle_5(state, id, label, on, group):
    var jcN124929 = Item.new().jinit_Item_8(GDSettingsDialog.TOGGLE, id, 0.0, 1.0, 1.0, float((1 if on else 0)), J.jnewarray(0, null), "")
    if jexc_pending[0] and JThrowable.pending != null: return
    add_4(state, jcN124929, label, group)
    if jexc_pending[0] and JThrowable.pending != null: return

func choice_6(state, id, label, values, initial, group):
    var options = J.s_split_1(values, ",")
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN125279 = Item.new().jinit_Item_8(GDSettingsDialog.CHOICE, id, 0.0, float((((int(J.jlen(options) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 1.0, float(initial), options, "")
    if jexc_pending[0] and JThrowable.pending != null: return
    add_4(state, jcN125279, label, group)
    if jexc_pending[0] and JThrowable.pending != null: return

func describe_2(id, text):
    for row in J.jiterable(self.rows_pGDSettingsDialog):
        if J.d_equals_1(row.item.id, id):
            row.description = text
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func reset_1(layer):
    self.rows_pGDSettingsDialog.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.categories_pGDSettingsDialog.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.lastInput_pGDSettingsDialog = J.jint(-1)
    self.closed_pGDSettingsDialog = J.jint(-1)
    self.moved_pGDSettingsDialog = J.jint(-1)
    self.changed_pGDSettingsDialog = J.jint(-1)
    self.clicked_pGDSettingsDialog = ""
    layer.setVisible_1(false)
    if jexc_pending[0] and JThrowable.pending != null: return

func open_2(state, layer):
    if (((not layer.isVisible_0()) and self.freeze_pGDSettingsDialog)) and not (jexc_pending[0] and JThrowable.pending != null):
        self.previousScale_pGDSettingsDialog = state.timeScale
        state.timeScale = 0.0
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if (not self.pause_pGDSettingsDialog):
        state.dialogs.active = self.storage_pGDSettingsDialog
    self.page_pGDSettingsDialog = 0
    self.selection_pGDSettingsDialog = 0
    self.first_pGDSettingsDialog = 0
    var jcN126309 = state.frameIndex_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.lastInput_pGDSettingsDialog = jcN126309
    if jexc_pending[0] and JThrowable.pending != null: return
    self.closed_pGDSettingsDialog = J.jint(-1)
    self.clicked_pGDSettingsDialog = ""
    layer.setVisible_1(true)
    if jexc_pending[0] and JThrowable.pending != null: return

func close_2(state, layer):
    if self.freeze_pGDSettingsDialog:
        state.timeScale = self.previousScale_pGDSettingsDialog
    var jcN126552 = state.frameIndex_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.closed_pGDSettingsDialog = jcN126552
    if jexc_pending[0] and JThrowable.pending != null: return
    layer.setVisible_1(false)
    if jexc_pending[0] and JThrowable.pending != null: return

func page_0():
    return self.page_pGDSettingsDialog

func rowCount_0():
    return self.rows_pGDSettingsDialog.size_0()

func wasClosed_1(frame):
    return (self.closed_pGDSettingsDialog == frame)

func moved_1(frame):
    return (self.moved_pGDSettingsDialog == frame)

func changed_1(frame):
    return (self.changed_pGDSettingsDialog == frame)

func clicked_1(name):
    var jcN127005 = J.s_isEmpty_0(name)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return ((not jcN127005) and J.s_equalsIgnoreCase_1(self.clicked_pGDSettingsDialog, name))

func count_0():
    if self.pause_pGDSettingsDialog:
        return J.jlen(self.buttons_pGDSettingsDialog)
    if self.categories_pGDSettingsDialog.isEmpty_0():
        return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var count = 0
    var category = self.categories_pGDSettingsDialog.get_1(self.page_pGDSettingsDialog)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    for row in J.jiterable(self.rows_pGDSettingsDialog):
        if J.s_equals_1(row.category, category):
            count = J.jint(count + 1)
        if jexc_pending[0] and JThrowable.pending != null: return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return count

func row_1(index):
    var category = self.categories_pGDSettingsDialog.get_1(self.page_pGDSettingsDialog)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var current = 0
    for row in J.jiterable(self.rows_pGDSettingsDialog):
        var jlz1 = J.s_equals_1(row.category, category)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jlz1:
            var jtemp3 = current
            current = J.jint(current + 1)
            jlz1 = (jtemp3 == index)
        if jlz1:
            return row
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    JThrowable.jraise(IndexOutOfBoundsException.new().jinit_IndexOutOfBoundsException_1((J.jstrs("Settings row ") + J.jstr(index))))
    return J.jnil()

func capacity_0():
    if self.pause_pGDSettingsDialog:
        return J.jlen(self.buttons_pGDSettingsDialog)
    var jcN127862 = J.jdiv(((((int(self.bounds_pGDSettingsDialog[22] + self.bounds_pGDSettingsDialog[2]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), ((((int(self.bounds_pGDSettingsDialog[6] + self.bounds_pGDSettingsDialog[2]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return Math.max_2(1, jcN127862)

func top_1(index):
    return (((int(self.bounds_pGDSettingsDialog[4] + (((int(((((int(index - self.first_pGDSettingsDialog) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * ((((int(self.bounds_pGDSettingsDialog[6] + self.bounds_pGDSettingsDialog[2]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

static func contains_4(bounds, offset, x, y):
    jclinit_GDSettingsDialog()
    return ((((x >= bounds[offset]) and (y >= bounds[(((int(offset + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])) and (x < (((int(bounds[offset] + bounds[(((int(offset + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) and (y < (((int(bounds[(((int(offset + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] + bounds[(((int(offset + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))

func adjust_3(state, item, desired):
    var previous = item.value
    item.assign_1(desired)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (previous != item.value):
        var jcN128634 = state.frameIndex_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.changed_pGDSettingsDialog = jcN128634
        if jexc_pending[0] and JThrowable.pending != null: return
        state.dialogs.write_3(state, self, item)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func select_2(state, index):
    if (self.selection_pGDSettingsDialog != index):
        var jcN128862 = state.frameIndex_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.moved_pGDSettingsDialog = jcN128862
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.selection_pGDSettingsDialog = index
    self.first_pGDSettingsDialog = Math.max_2(0, Math.min_2(self.first_pGDSettingsDialog, index))
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((index >= (((int(self.first_pGDSettingsDialog + capacity_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN129074 = capacity_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.first_pGDSettingsDialog = (((int((((int(index - jcN129074) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func input_2(state, layer):
    var frame = state.frameIndex_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if (self.lastInput_pGDSettingsDialog == frame):
        return
    self.lastInput_pGDSettingsDialog = frame
    self.clicked_pGDSettingsDialog = ""
    if ((not layer.isVisible_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var px = state.dialogCoordinate_2(layer, true)
    if jexc_pending[0] and JThrowable.pending != null: return
    var py = state.dialogCoordinate_2(layer, false)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((((self.closeOnEscape_pGDSettingsDialog and state.justPressed_1("Escape"))) or (((not self.pause_pGDSettingsDialog) and GDSettingsDialog.contains_4(self.bounds_pGDSettingsDialog, 11, px, py))))) and not (jexc_pending[0] and JThrowable.pending != null):
        close_2(state, layer)
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if (not self.pause_pGDSettingsDialog):
        if GDSettingsDialog.contains_4(self.bounds_pGDSettingsDialog, 15, px, py):
            for row in J.jiterable(self.rows_pGDSettingsDialog):
                adjust_3(state, row.item, row.item.initial)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            return
        if jexc_pending[0] and JThrowable.pending != null: return
        if (((((self.categories_pGDSettingsDialog.size_0() > 1) and (py >= self.bounds_pGDSettingsDialog[8])) and (py < (((int(self.bounds_pGDSettingsDialog[8] + self.bounds_pGDSettingsDialog[10]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) and (px >= self.bounds_pGDSettingsDialog[7]))) and not (jexc_pending[0] and JThrowable.pending != null):
            var requested = J.jdiv(((((int(px - self.bounds_pGDSettingsDialog[7]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), ((((int(self.bounds_pGDSettingsDialog[9] + self.bounds_pGDSettingsDialog[2]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
            if jexc_pending[0] and JThrowable.pending != null: return
            if (((requested < self.categories_pGDSettingsDialog.size_0()) and (requested != self.page_pGDSettingsDialog))) and not (jexc_pending[0] and JThrowable.pending != null):
                self.page_pGDSettingsDialog = requested
                self.first_pGDSettingsDialog = 0
                self.selection_pGDSettingsDialog = 0
                self.moved_pGDSettingsDialog = frame
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var count = count_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if (count == 0):
        return
    var jcN130391 = state.justPressed_1("Up")
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((jcN130391 or state.justPressed_1("w"))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN130466 = J.jrem(((((int((((int(self.selection_pGDSettingsDialog + count) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), count)
        if jexc_pending[0] and JThrowable.pending != null: return
        select_2(state, jcN130466)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN130529 = state.justPressed_1("Down")
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((jcN130529 or state.justPressed_1("s"))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN130604 = J.jrem(((((int(self.selection_pGDSettingsDialog + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), count)
        if jexc_pending[0] and JThrowable.pending != null: return
        select_2(state, jcN130604)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var left = self.bounds_pGDSettingsDialog[3]
    var width = self.bounds_pGDSettingsDialog[5]
    var hit = false
    if ((px >= left) and (px < (((int(left + width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
        if true:
            var i = self.first_pGDSettingsDialog
            while ((i < Math.min_2(count, (((int(self.first_pGDSettingsDialog + capacity_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN130867 = top_1(i)
                if jexc_pending[0] and JThrowable.pending != null: return
                if (((py >= jcN130867) and (py < (((int(top_1(i) + self.bounds_pGDSettingsDialog[6]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and not (jexc_pending[0] and JThrowable.pending != null):
                    select_2(state, i)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    hit = true
                    break
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                i = J.jint(i + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN131160 = state.justPressed_1("Return")
    if jexc_pending[0] and JThrowable.pending != null: return
    var confirm = (jcN131160 or state.justPressed_1("Space"))
    if jexc_pending[0] and JThrowable.pending != null: return
    if self.pause_pGDSettingsDialog:
        if (hit or confirm):
            self.clicked_pGDSettingsDialog = self.buttons_pGDSettingsDialog[self.selection_pGDSettingsDialog]
            close_2(state, layer)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN131378 = state.justPressed_1("Left")
    if jexc_pending[0] and JThrowable.pending != null: return
    var previous = (jcN131378 or state.justPressed_1("a"))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN131459 = state.justPressed_1("Right")
    if jexc_pending[0] and JThrowable.pending != null: return
    var next = (jcN131459 or state.justPressed_1("d"))
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((((not hit) and (not previous)) and (not next)) and (not confirm)):
        return
    var item = row_1(self.selection_pGDSettingsDialog).item
    if jexc_pending[0] and JThrowable.pending != null: return
    if (item.kind == GDSettingsDialog.TOGGLE):
        adjust_3(state, item, float((0 if (item.value >= 0.5) else 1)))
        if jexc_pending[0] and JThrowable.pending != null: return
    elif (item.kind == GDSettingsDialog.CHOICE):
        var step = (J.jint(-1) if (previous or (hit and (px < (((int(left + J.jdiv((((int(width * 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 5)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) else 1)
        var size = J.jlen(item.choices)
        if (size > 0):
            var jcN132469 = J.jrem(((((int((((int(J.jd2i(item.value) + size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + step) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), size)
            if jexc_pending[0] and JThrowable.pending != null: return
            adjust_3(state, item, float(jcN132469))
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    elif hit:
        var sliderLeft = (((int(left + J.jdiv(width, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        var fraction = (float(float(((((int(px - sliderLeft) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) / float(Math.max_2(1, (((int(J.jdiv(width, 2) - 100) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
        if jexc_pending[0] and JThrowable.pending != null: return
        adjust_3(state, item, (item.low + (((item.high - item.low)) * Math.max_2(0, Math.min_2(1, fraction)))))
        if jexc_pending[0] and JThrowable.pending != null: return
    elif (not confirm):
        adjust_3(state, item, (item.value + (((-item.step) if previous else item.step))))
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

static func box_6(g, left, top, w, h, color):
    jclinit_GDSettingsDialog()
    if ((w <= 0) or (h <= 0)):
        return
    g.setColor_1((J.jint(0xff000000) | color))
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((w < 12) or (h < 12)):
        g.fillRect_4(left, top, w, h)
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    g.fillRect_4(left, (((int(top + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), w, (((int(h - 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    g.fillRect_4((((int(left + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(top + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(w - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 2)
    if jexc_pending[0] and JThrowable.pending != null: return
    g.fillRect_4((((int(left + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(top + h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(w - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 2)
    if jexc_pending[0] and JThrowable.pending != null: return
    g.fillRect_4((((int(left + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(top + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(w - 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    g.fillRect_4((((int(left + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(top + h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(w - 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    g.fillRect_4((((int(left + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), top, (((int(w - 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    g.fillRect_4((((int(left + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(top + h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(w - 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 1)
    if jexc_pending[0] and JThrowable.pending != null: return

static func text_5(g, label, left, middle, color):
    jclinit_GDSettingsDialog()
    g.setColor_1((J.jint(0xff000000) | color))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN133738 = g.getFont_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN133731 = jcN133738.getHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    g.drawString_4(label, left, (((int(middle - J.jdiv(jcN133731, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (Graphics.jget_TOP() | Graphics.jget_LEFT()))
    if jexc_pending[0] and JThrowable.pending != null: return

static func center_4(g, label, x, middle):
    jclinit_GDSettingsDialog()
    var jcN133996 = g.getFont_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN133989 = jcN133996.stringWidth_1(label)
    if jexc_pending[0] and JThrowable.pending != null: return
    GDSettingsDialog.text_5(g, label, (((int(x - J.jdiv(jcN133989, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), middle, 0xffffff)
    if jexc_pending[0] and JThrowable.pending != null: return

func paint_3(graphics, x, y):
    var original = graphics.getFont_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var color = graphics.getColor_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var width = self.bounds_pGDSettingsDialog[0]
    var height = self.bounds_pGDSettingsDialog[1]
    var accent = (0x9959ba if self.pause_pGDSettingsDialog else 0x316eaf)
    while true:
        GDSettingsDialog.box_6(graphics, (((int(x + 16) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + 16) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(width - 32) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(height - 32) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0x172640)
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN134608 = JFont.getFont_3(JFont.jget_FACE_SYSTEM(), JFont.jget_STYLE_BOLD(), 30)
        if jexc_pending[0] and JThrowable.pending != null: break
        graphics.setFont_1(jcN134608)
        if jexc_pending[0] and JThrowable.pending != null: break
        GDSettingsDialog.center_4(graphics, self.title_pGDSettingsDialog, (((int(x + J.jdiv(width, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + 58) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN134775 = JFont.getFont_3(JFont.jget_FACE_SYSTEM(), JFont.jget_STYLE_BOLD(), 22)
        if jexc_pending[0] and JThrowable.pending != null: break
        graphics.setFont_1(jcN134775)
        if jexc_pending[0] and JThrowable.pending != null: break
        if (not self.pause_pGDSettingsDialog):
            GDSettingsDialog.box_6(graphics, (((int(x + self.bounds_pGDSettingsDialog[11]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + self.bounds_pGDSettingsDialog[12]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.bounds_pGDSettingsDialog[13], self.bounds_pGDSettingsDialog[14], 0x953a64)
            if jexc_pending[0] and JThrowable.pending != null: break
            GDSettingsDialog.center_4(graphics, "X", (((int((((int(x + self.bounds_pGDSettingsDialog[11]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jdiv(self.bounds_pGDSettingsDialog[13], 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(y + self.bounds_pGDSettingsDialog[12]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jdiv(self.bounds_pGDSettingsDialog[14], 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: break
            if ((self.categories_pGDSettingsDialog.size_0() > 1)) and not (jexc_pending[0] and JThrowable.pending != null):
                if true:
                    var i = 0
                    while ((i < self.categories_pGDSettingsDialog.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                        var left = (((int((((int(x + self.bounds_pGDSettingsDialog[7]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + (((int(i * ((((int(self.bounds_pGDSettingsDialog[9] + self.bounds_pGDSettingsDialog[2]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        GDSettingsDialog.box_6(graphics, left, (((int(y + self.bounds_pGDSettingsDialog[8]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.bounds_pGDSettingsDialog[9], self.bounds_pGDSettingsDialog[10], (accent if (i == self.page_pGDSettingsDialog) else 0x324763))
                        if jexc_pending[0] and JThrowable.pending != null: break
                        var jcN135507 = self.categories_pGDSettingsDialog.get_1(i)
                        if jexc_pending[0] and JThrowable.pending != null: break
                        GDSettingsDialog.center_4(graphics, jcN135507, (((int(left + J.jdiv(self.bounds_pGDSettingsDialog[9], 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(y + self.bounds_pGDSettingsDialog[8]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jdiv(self.bounds_pGDSettingsDialog[10], 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if jexc_pending[0] and JThrowable.pending != null: break
                        i = J.jint(i + 1)
                if jexc_pending[0] and JThrowable.pending != null: break
            elif jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
            GDSettingsDialog.box_6(graphics, (((int(x + self.bounds_pGDSettingsDialog[15]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + self.bounds_pGDSettingsDialog[16]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.bounds_pGDSettingsDialog[17], self.bounds_pGDSettingsDialog[18], 0x804666)
            if jexc_pending[0] and JThrowable.pending != null: break
            GDSettingsDialog.center_4(graphics, self.resetLabel_pGDSettingsDialog, (((int((((int(x + self.bounds_pGDSettingsDialog[15]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jdiv(self.bounds_pGDSettingsDialog[17], 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(y + self.bounds_pGDSettingsDialog[16]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jdiv(self.bounds_pGDSettingsDialog[18], 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: break
            var jcN136050 = count_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            if ((((jcN136050 > 0) and (not J.s_isEmpty_0(row_1(self.selection_pGDSettingsDialog).description))) and (width > 700))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN136156 = JFont.getFont_3(JFont.jget_FACE_SYSTEM(), JFont.jget_STYLE_PLAIN(), 18)
                if jexc_pending[0] and JThrowable.pending != null: break
                graphics.setFont_1(jcN136156)
                if jexc_pending[0] and JThrowable.pending != null: break
                var jcN136249 = row_1(self.selection_pGDSettingsDialog)
                if jexc_pending[0] and JThrowable.pending != null: break
                GDSettingsDialog.text_5(graphics, jcN136249.description, (((int((((int((((int(x + self.bounds_pGDSettingsDialog[15]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + self.bounds_pGDSettingsDialog[17]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 14) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(y + self.bounds_pGDSettingsDialog[16]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jdiv(self.bounds_pGDSettingsDialog[18], 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0xbbcde4)
                if jexc_pending[0] and JThrowable.pending != null: break
                var jcN136432 = JFont.getFont_3(JFont.jget_FACE_SYSTEM(), JFont.jget_STYLE_BOLD(), 22)
                if jexc_pending[0] and JThrowable.pending != null: break
                graphics.setFont_1(jcN136432)
                if jexc_pending[0] and JThrowable.pending != null: break
            elif jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        var left = (((int(x + self.bounds_pGDSettingsDialog[3]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        var w = self.bounds_pGDSettingsDialog[5]
        var h = self.bounds_pGDSettingsDialog[6]
        if true:
            var i = self.first_pGDSettingsDialog
            while ((i < Math.min_2(count_0(), (((int(self.first_pGDSettingsDialog + capacity_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and not (jexc_pending[0] and JThrowable.pending != null):
                var top = (((int(y + top_1(i)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if jexc_pending[0] and JThrowable.pending != null: break
                var middle = (((int(top + J.jdiv(h, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                GDSettingsDialog.box_6(graphics, left, top, w, h, (accent if (i == self.selection_pGDSettingsDialog) else 0x2a415e))
                if jexc_pending[0] and JThrowable.pending != null: break
                if self.pause_pGDSettingsDialog:
                    GDSettingsDialog.center_4(graphics, self.buttons_pGDSettingsDialog[i], (((int(left + J.jdiv(w, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), middle)
                    if jexc_pending[0] and JThrowable.pending != null: break
                else:
                    var row = row_1(i)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var item = row.item
                    GDSettingsDialog.text_5(graphics, row.caption, (((int(left + 16) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), middle, 0xffffff)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    if (item.kind == GDSettingsDialog.SLIDER):
                        var track = (((int(left + J.jdiv(w, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        var range = (((int(J.jdiv(w, 2) - 100) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        var jcN137680 = (float((float(range) * ((item.value - item.low)))) / Math.max_2(0.000001, (item.high - item.low)))
                        if jexc_pending[0] and JThrowable.pending != null: break
                        var fill = J.jd2i(Math.round_1(jcN137680))
                        if jexc_pending[0] and JThrowable.pending != null: break
                        GDSettingsDialog.box_6(graphics, track, (((int(middle - 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), range, 8, 0x101c2b)
                        if jexc_pending[0] and JThrowable.pending != null: break
                        if (fill > 0):
                            GDSettingsDialog.box_6(graphics, track, (((int(middle - 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), fill, 8, 0x88d9ed)
                            if jexc_pending[0] and JThrowable.pending != null: break
                        if jexc_pending[0] and JThrowable.pending != null: break
                        graphics.setColor_1(J.jint(0xffffffff))
                        if jexc_pending[0] and JThrowable.pending != null: break
                        graphics.fillArc_6((((int((((int(track + fill) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(middle - 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 16, 16, 0, 360)
                        if jexc_pending[0] and JThrowable.pending != null: break
                        var jcN138131 = item.label_0()
                        if jexc_pending[0] and JThrowable.pending != null: break
                        GDSettingsDialog.center_4(graphics, jcN138131, (((int((((int(left + w) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 51) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), middle)
                        if jexc_pending[0] and JThrowable.pending != null: break
                    elif (item.kind == GDSettingsDialog.TOGGLE):
                        GDSettingsDialog.box_6(graphics, (((int((((int(left + w) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 108) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(top + 14) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 90, (((int(h - 28) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (0x267958 if (item.value >= 0.5) else 0x536079))
                        if jexc_pending[0] and JThrowable.pending != null: break
                        var jcN137461 = item.label_0()
                        if jexc_pending[0] and JThrowable.pending != null: break
                        GDSettingsDialog.center_4(graphics, jcN137461, (((int((((int(left + w) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 63) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), middle)
                        if jexc_pending[0] and JThrowable.pending != null: break
                    else:
                        var jcN137218 = item.label_0()
                        if jexc_pending[0] and JThrowable.pending != null: break
                        GDSettingsDialog.center_4(graphics, (J.jstrs((J.jstrs("<  ") + J.jstr(jcN137218))) + J.jstrs("  >")), (((int(left + J.jdiv((((int(3 * w) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 4)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), middle)
                        if jexc_pending[0] and JThrowable.pending != null: break
                    if jexc_pending[0] and JThrowable.pending != null: break
                if jexc_pending[0] and JThrowable.pending != null: break
                i = J.jint(i + 1)
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if true:
        var jfxN134411 = JThrowable.take() if jexc_pending[0] else null
        graphics.setFont_1(original)
        if jexc_pending[0] and JThrowable.pending != null: return
        graphics.setColor_1(color)
        if jexc_pending[0] and JThrowable.pending != null: return
        if jfxN134411 != null: JThrowable.jraise(jfxN134411)
    if jexc_pending[0] and JThrowable.pending != null: return
class Values extends JObject:
    const jinterfaces_Values = " "
    const jclassname_Values = "org.allbinary.game.canvas.Values"
    var settings_pValues = null
    var active_pValues = ""
    var client_pValues = null
    
    func jfields_Values():
        self.settings_pValues = HashMap.new().jinit_HashMap_0()
        return self
    
    func jinit_Values_0():
        super.jinit_JObject_0()
        self.jfields_Values()
        return self
    
    func bind_1(client):
        self.client_pValues = client
    
    func clear_0():
        self.settings_pValues.clear_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.active_pValues = ""
    
    func register_3(state, dialog, item):
        self.active_pValues = dialog.storage_pGDSettingsDialog
        var key = (J.jstrs((J.jstrs(self.active_pValues) + J.jstrs("/"))) + J.jstr(item.id))
        if self.settings_pValues.containsKey_1(key):
            return self.settings_pValues.get_1(key)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if ((dialog.save_pGDSettingsDialog and (not J.s_isEmpty_0(self.active_pValues)))) and not (jexc_pending[0] and JThrowable.pending != null):
            var record = state.load_3(self.active_pValues, self.client_pValues, true)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if record.has_1(item.id):
                var entry = record.get_1(item.id)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var number = ((entry).get_1("value") if J.jinstanceof(entry, "JSONObject") else entry)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN120199 = J.d_toString_0(number)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN120182 = Double.parseDouble_1(jcN120199)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                item.assign_1(jcN120182)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        self.settings_pValues.put_2(key, item)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return item
    
    func write_3(state, dialog, item):
        self.active_pValues = dialog.storage_pGDSettingsDialog
        if ((dialog.save_pGDSettingsDialog and (not J.s_isEmpty_0(self.active_pValues)))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN120516 = state.load_3(self.active_pValues, self.client_pValues, false)
            if jexc_pending[0] and JThrowable.pending != null: return
            state.storeValue_5(self.active_pValues, jcN120516, item.id, item.value, self.client_pValues)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    
    func number_1(id):
        var key = (J.jstrs((J.jstrs(self.active_pValues) + J.jstrs("/"))) + J.jstrs(id))
        var jcN120794 = self.settings_pValues.containsKey_1(key)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        return (self.settings_pValues.get_1(key).value if jcN120794 else 0)
    
    func label_1(id):
        var key = (J.jstrs((J.jstrs(self.active_pValues) + J.jstrs("/"))) + J.jstrs(id))
        var jcN120994 = self.settings_pValues.containsKey_1(key)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return (self.settings_pValues.get_1(key).label_0() if jcN120994 else "")
class Item extends JObject:
    const jinterfaces_Item = " "
    const jclassname_Item = "org.allbinary.game.canvas.Item"
    var kind = 0
    var id = null
    var low = 0.0
    var high = 0.0
    var step = 0.0
    var initial = 0.0
    var choices = null
    var suffix = null
    var value = 0.0
    
    func jfields_Item():
        return self
    
    func jinit_Item_8(kind, id, low, high, step, initial, choices, suffix):
        super.jinit_JObject_0()
        self.jfields_Item()
        self.kind = kind
        self.id = id
        self.low = low
        self.high = Math.max_2(low, high)
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.step = (step if (step > 0.0) else float(1))
        self.initial = initial
        self.choices = choices
        self.suffix = suffix
        assign_1(initial)
        if jexc_pending[0] and JThrowable.pending != null: return self
        return self
    
    func assign_1(requested):
        var jcN121947 = (float(((requested - self.low))) / self.step)
        if jexc_pending[0] and JThrowable.pending != null: return
        var snapped = (self.low + (float(Math.round_1(jcN121947)) * self.step))
        if jexc_pending[0] and JThrowable.pending != null: return
        self.value = Math.max_2(self.low, Math.min_2(self.high, (float(float(Math.round_1((snapped * 1000000.0)))) / 1000000.0)))
        if jexc_pending[0] and JThrowable.pending != null: return
    
    func label_0():
        if (self.kind == GDSettingsDialog.jget_TOGGLE()):
            return ("On" if (self.value >= 0.5) else "Off")
        if ((self.kind == GDSettingsDialog.jget_CHOICE()) and (J.jlen(self.choices) > 0)):
            return J.s_trim_0(self.choices[J.jd2i(self.value)])
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return (J.jstr(((Long.toString_1(J.jd2l(self.value)) if (self.value == float(J.jd2l(self.value))) else Double.toString_1(self.value)))) + J.jstrs(self.suffix))
class Row extends JObject:
    const jinterfaces_Row = " "
    const jclassname_Row = "org.allbinary.game.canvas.Row"
    var item = null
    var caption = null
    var category = null
    var description = ""
    
    func jfields_Row():
        return self
    
    func jinit_Row_3(item, caption, category):
        super.jinit_JObject_0()
        self.jfields_Row()
        self.item = item
        self.caption = caption
        self.category = category
        return self

