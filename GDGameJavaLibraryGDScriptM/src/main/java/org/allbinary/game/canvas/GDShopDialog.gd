# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDShopDialog
extends JObject

const jinterfaces_GDShopDialog = " "
const jclassname_GDShopDialog = "org.allbinary.game.canvas.GDShopDialog"
var items_pGDShopDialog = null
var groups_pGDShopDialog = null
var byId_pGDShopDialog = null
var equipped_pGDShopDialog = null
var balances_pGDShopDialog = null
var icons_pGDShopDialog = null
var bounds_pGDShopDialog = null
var title_pGDShopDialog = null
var counter_pGDShopDialog = false
var autoEquip_pGDShopDialog = false
var page_pGDShopDialog = 0
var offset_pGDShopDialog = 0
var amount_pGDShopDialog = 0
var last_pGDShopDialog = J.jint(-1)
var closed_pGDShopDialog = J.jint(-1)
var bought_pGDShopDialog = ""
var failure_pGDShopDialog = ""
static var EMPTY = null
static func jget_EMPTY():
    jclinit_GDShopDialog()
    return EMPTY
static func jset_EMPTY(value):
    jclinit_GDShopDialog()
    EMPTY = value
    return value

static var jclinitstate_GDShopDialog = false
static func jclinit_GDShopDialog():
    if jclinitstate_GDShopDialog:
        return
    jclinitstate_GDShopDialog = true
    EMPTY = GDShopDialog.new().jinit_GDShopDialog_4("", false, false, J.jnewarray(0, 0))

func jfields_GDShopDialog():
    self.items_pGDShopDialog = ArrayList.new().jinit_ArrayList_0()
    self.groups_pGDShopDialog = ArrayList.new().jinit_ArrayList_0()
    self.byId_pGDShopDialog = HashMap.new().jinit_HashMap_0()
    self.equipped_pGDShopDialog = HashMap.new().jinit_HashMap_0()
    self.balances_pGDShopDialog = HashMap.new().jinit_HashMap_0()
    self.icons_pGDShopDialog = HashMap.new().jinit_HashMap_0()
    return self

func jinit_GDShopDialog_4(title, counter, autoEquip, bounds):
    jclinit_GDShopDialog()
    super.jinit_JObject_0()
    self.jfields_GDShopDialog()
    self.title_pGDShopDialog = title
    self.counter_pGDShopDialog = counter
    self.autoEquip_pGDShopDialog = autoEquip
    self.bounds_pGDShopDialog = bounds
    return self

func icon_2(key, texture):
    self.icons_pGDShopDialog.put_2(key, texture)
    if jexc_pending[0] and JThrowable.pending != null: return

func money_1(currency):
    return self.balances_pGDShopDialog.getOrDefault_2(currency, 0)

func amount_0():
    return self.amount_pGDShopDialog

func count_0():
    return self.items_pGDShopDialog.size_0()

func level_1(id):
    var jcN121345 = self.byId_pGDShopDialog.containsKey_1(id)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (self.byId_pGDShopDialog.get_1(id).level if jcN121345 else 0)

func image_1(id):
    var jcN121478 = self.byId_pGDShopDialog.containsKey_1(id)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return (self.byId_pGDShopDialog.get_1(id).icon if jcN121478 else "")

func equipped_1(group):
    return self.equipped_pGDShopDialog.getOrDefault_2(group, "")

func failure_0():
    return self.failure_pGDShopDialog

func bought_0():
    return self.bought_pGDShopDialog

func closed_1(frame):
    return (self.closed_pGDShopDialog == frame)

func known_1(id):
    return self.byId_pGDShopDialog.containsKey_1(id)

func item_1(id):
    return self.byId_pGDShopDialog.get_1(id)

func money_2(currency, total):
    self.balances_pGDShopDialog.put_2(currency, Math.max_2(0, total))
    if jexc_pending[0] and JThrowable.pending != null: return

func amount_1(total):
    self.amount_pGDShopDialog = Math.max_2(0, total)
    if jexc_pending[0] and JThrowable.pending != null: return

func reset_1(layer):
    self.items_pGDShopDialog.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.groups_pGDShopDialog.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.byId_pGDShopDialog.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.equipped_pGDShopDialog.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.balances_pGDShopDialog.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.amount_pGDShopDialog = 0
    self.closed_pGDShopDialog = J.jint(-1)
    self.last_pGDShopDialog = J.jint(-1)
    self.bought_pGDShopDialog = ""
    self.failure_pGDShopDialog = ""
    layer.setVisible_1(self.counter_pGDShopDialog)
    if jexc_pending[0] and JThrowable.pending != null: return

func add_6(id, title, description, price, icon, category):
    var jcN122581 = J.s_isEmpty_0(id)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((jcN122581 or self.byId_pGDShopDialog.containsKey_1(id))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var item = Item.new().jinit_Item_6(id, title, description, price, icon, category)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.items_pGDShopDialog.add_1(item)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.byId_pGDShopDialog.put_2(id, item)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not self.groups_pGDShopDialog.contains_1(category))) and not (jexc_pending[0] and JThrowable.pending != null):
        self.groups_pGDShopDialog.add_1(category)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func equip_1(item):
    if (item.equip and (item.level > 0)):
        self.equipped_pGDShopDialog.put_2(item.category, item.id)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func save_0():
    var data = JSONObject.new().jinit_JSONObject_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    for item in J.jiterable(self.items_pGDShopDialog):
        if (item.level <= 0):
            continue
        var state = JSONObject.new().jinit_JSONObject_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        state.put_2_String_int("level", item.level)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jrN123426 = item.id
        var jcN123444 = equipped_1(item.category)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN123419 = J.d_equals_1(jrN123426, jcN123444)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        state.put_2_String_boolean("equipped", jcN123419)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        data.put_2_String_BasicArrayList(item.id, state)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(data)

func load_1(saved):
    if J.s_isEmpty_0(saved):
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var data = JSONObject.new().jinit_JSONObject_1_String(saved)
    if jexc_pending[0] and JThrowable.pending != null: return
    for item in J.jiterable(self.items_pGDShopDialog):
        if ((not data.has_1(item.id))) and not (jexc_pending[0] and JThrowable.pending != null):
            continue
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var fields = data.getJSONObject_1(item.id)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN123886 = fields.getInt_1("level")
        if jexc_pending[0] and JThrowable.pending != null: return
        item.level = Math.max_2(0, jcN123886)
        if jexc_pending[0] and JThrowable.pending != null: return
        if fields.getBoolean_1("equipped"):
            equip_1(item)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func open_2(layer, frame):
    self.page_pGDShopDialog = 0
    self.offset_pGDShopDialog = 0
    self.bought_pGDShopDialog = ""
    self.failure_pGDShopDialog = ""
    self.last_pGDShopDialog = frame
    self.closed_pGDShopDialog = J.jint(-1)
    layer.setVisible_1(true)
    if jexc_pending[0] and JThrowable.pending != null: return

func spendTokens_1(item):
    if item.locked:
        self.failure_pGDShopDialog = "Locked"
        return
    if item.maxed_0():
        if item.equip:
            equip_1(item)
            if jexc_pending[0] and JThrowable.pending != null: return
        else:
            self.failure_pGDShopDialog = "MaxLevel"
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var funds = money_1(item.currency)
    if jexc_pending[0] and JThrowable.pending != null: return
    var price = item.price_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if (funds < price):
        self.failure_pGDShopDialog = "NotEnoughMoney"
        return
    money_2(item.currency, (((int(funds - price) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    item.level = J.jint(item.level + 1)
    if self.autoEquip_pGDShopDialog:
        equip_1(item)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.bought_pGDShopDialog = item.id

func current_1(item):
    var jcN124874 = self.groups_pGDShopDialog.isEmpty_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (jcN124874 or J.d_equals_1(self.groups_pGDShopDialog.get_1(self.page_pGDShopDialog), item.category))

func columns_0():
    return Math.max_2(1, self.bounds_pGDShopDialog[2])

func rowHeight_0():
    var jcN125090 = columns_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (Math.min_2(self.bounds_pGDShopDialog[8], J.jdiv(((((int(self.bounds_pGDShopDialog[20] - self.bounds_pGDShopDialog[3]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)) if (jcN125090 > 1) else self.bounds_pGDShopDialog[8])

func capacity_0():
    var jcN125254 = columns_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN125344 = rowHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN125286 = J.jdiv(((((int(self.bounds_pGDShopDialog[20] + self.bounds_pGDShopDialog[3]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), ((((int(jcN125344 + self.bounds_pGDShopDialog[3]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int(jcN125254 * Math.max_2(1, jcN125286)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func left_1(index):
    var jcN125449 = columns_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int(self.bounds_pGDShopDialog[5] + (((int(J.jrem(index, jcN125449) * ((((int(self.bounds_pGDShopDialog[7] + self.bounds_pGDShopDialog[4]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func top_1(index):
    var jcN125602 = columns_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN125590 = J.jdiv(index, jcN125602)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((int(self.bounds_pGDShopDialog[6] + (((int(jcN125590 * ((((int(rowHeight_0() + self.bounds_pGDShopDialog[3]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func visibleCount_0():
    var size = 0
    for item in J.jiterable(self.items_pGDShopDialog):
        if current_1(item):
            size = J.jint(size + 1)
        if jexc_pending[0] and JThrowable.pending != null: return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return size

func input_2(state, layer):
    if ((self.counter_pGDShopDialog or (self.last_pGDShopDialog == state.frameIndex_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN125952 = state.frameIndex_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.last_pGDShopDialog = jcN125952
    if jexc_pending[0] and JThrowable.pending != null: return
    self.bought_pGDShopDialog = ""
    self.failure_pGDShopDialog = ""
    if ((not layer.isVisible_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var x = state.dialogCoordinate_2(layer, true)
    if jexc_pending[0] and JThrowable.pending != null: return
    var y = state.dialogCoordinate_2(layer, false)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((state.justPressed_1("Escape") or (((((x >= self.bounds_pGDShopDialog[13]) and (x < (((int(self.bounds_pGDShopDialog[13] + self.bounds_pGDShopDialog[15]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) and (y >= self.bounds_pGDShopDialog[14])) and (y < (((int(self.bounds_pGDShopDialog[14] + self.bounds_pGDShopDialog[16]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))))) and not (jexc_pending[0] and JThrowable.pending != null):
        self.closed_pGDShopDialog = self.last_pGDShopDialog
        layer.setVisible_1(false)
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((((self.groups_pGDShopDialog.size_0() > 1) and (x >= self.bounds_pGDShopDialog[9])) and (y >= self.bounds_pGDShopDialog[10])) and (y < (((int(self.bounds_pGDShopDialog[10] + self.bounds_pGDShopDialog[12]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and not (jexc_pending[0] and JThrowable.pending != null):
        var tab = J.jdiv(((((int(x - self.bounds_pGDShopDialog[9]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), ((((int(self.bounds_pGDShopDialog[11] + self.bounds_pGDShopDialog[4]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((tab < self.groups_pGDShopDialog.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            self.page_pGDShopDialog = tab
            self.offset_pGDShopDialog = 0
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var size = visibleCount_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((size > capacity_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        var edge = (((x >= (((int(self.bounds_pGDShopDialog[0] - 66) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) and (x < self.bounds_pGDShopDialog[0])) and (y >= self.bounds_pGDShopDialog[6]))
        if ((state.justPressed_1("Up") or ((edge and (y < J.jdiv(self.bounds_pGDShopDialog[1], 2)))))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN127226 = columns_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            self.offset_pGDShopDialog = Math.max_2(0, (((int(self.offset_pGDShopDialog - jcN127226) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((state.justPressed_1("Down") or edge)) and not (jexc_pending[0] and JThrowable.pending != null):
            if (((((int(self.offset_pGDShopDialog + capacity_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < size)) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN127358 = columns_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                self.offset_pGDShopDialog = (((int(self.offset_pGDShopDialog + jcN127358) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((x < 0) or (y < 0)):
        return
    var available = 0
    for item in J.jiterable(self.items_pGDShopDialog):
        if ((not current_1(item))) and not (jexc_pending[0] and JThrowable.pending != null):
            continue
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var jtemp4 = available
        available = J.jint(available + 1)
        var index = (((int(jtemp4 - self.offset_pGDShopDialog) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if (index < 0):
            continue
        if ((index >= capacity_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            break
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var left = left_1(index)
        if jexc_pending[0] and JThrowable.pending != null: return
        var top = top_1(index)
        if jexc_pending[0] and JThrowable.pending != null: return
        if (((((x >= left) and (x < (((int(left + self.bounds_pGDShopDialog[7]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) and (y >= top)) and (y < (((int(top + rowHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and not (jexc_pending[0] and JThrowable.pending != null):
            spendTokens_1(item)
            if jexc_pending[0] and JThrowable.pending != null: return
            return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func glyph_5(g, key, x, y, size):
    if self.icons_pGDShopDialog.containsKey_1(key):
        var jcN128091 = self.icons_pGDShopDialog.get_1(key)
        if jexc_pending[0] and JThrowable.pending != null: return
        jcN128091[0].draw_6(g, x, y, 0, size, size)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func paintRow_4(g, item, left, top):
    var w = self.bounds_pGDShopDialog[7]
    var h = rowHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    GDSettingsDialog.box_6(g, left, top, w, h, (0x503b54 if item.locked else 0x283f5e))
    if jexc_pending[0] and JThrowable.pending != null: return
    var state = (item.lockReason if item.locked else ((("Equipped" if J.d_equals_1(item.id, equipped_1(item.category)) else ("Equip" if item.equip else "Owned"))) if item.maxed_0() else (J.jstrs((J.jstr(item.price_0()) + J.jstrs(" "))) + J.jstrs(item.currency))))
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((columns_0() == 1)) and not (jexc_pending[0] and JThrowable.pending != null):
        glyph_5(g, item.icon, (((int(left + 14) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(top + J.jdiv(((((int(h - 54) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 54)
        if jexc_pending[0] and JThrowable.pending != null: return
        GDSettingsDialog.text_5(g, (J.jstrs(item.title) + J.jstr((((J.jstrs((J.jstrs((J.jstrs("   ") + J.jstr(item.level))) + J.jstrs("/"))) + J.jstr(item.max)) if (item.max > 1) else "")))), (((int(left + 86) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(top + J.jdiv(h, 3)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0xffffff)
        if jexc_pending[0] and JThrowable.pending != null: return
        GDSettingsDialog.text_5(g, item.description, (((int(left + 86) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(top + J.jdiv((((int(2 * h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 3)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0x99c4ef)
        if jexc_pending[0] and JThrowable.pending != null: return
        GDSettingsDialog.box_6(g, (((int((((int(left + w) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 177) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(top + 16) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 158, (((int(h - 32) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (0x7e4863 if item.locked else 0x1b7260))
        if jexc_pending[0] and JThrowable.pending != null: return
        GDSettingsDialog.center_4(g, state, (((int((((int(left + w) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 98) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(top + J.jdiv(h, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    else:
        var center = (((int(left + J.jdiv(w, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        glyph_5(g, item.icon, (((int(center - 40) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(top + 22) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 80)
        if jexc_pending[0] and JThrowable.pending != null: return
        GDSettingsDialog.center_4(g, item.title, center, (((int(top + 122) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        GDSettingsDialog.box_6(g, (((int(left + 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(top + h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 63) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(w - 16) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 50, 0x1b7260)
        if jexc_pending[0] and JThrowable.pending != null: return
        GDSettingsDialog.center_4(g, state, center, (((int((((int(top + h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 38) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

static func paintNotice_4(g, x, y, message):
    jclinit_GDShopDialog()
    var font = g.getFont_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var color = g.getColor_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    while true:
        var jcN130097 = JFont.getFont_3(JFont.jget_FACE_SYSTEM(), JFont.jget_STYLE_BOLD(), 26)
        if jexc_pending[0] and JThrowable.pending != null: break
        g.setFont_1(jcN130097)
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN130184 = g.getFont_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        var w = (((int(jcN130184.stringWidth_1(message) + 22) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: break
        GDSettingsDialog.box_6(g, (((int(x - J.jdiv(w, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y - 20) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), w, 40, 0x18354e)
        if jexc_pending[0] and JThrowable.pending != null: break
        GDSettingsDialog.center_4(g, message, x, y)
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if true:
        var jfxN130003 = JThrowable.take() if jexc_pending[0] else null
        g.setFont_1(font)
        if jexc_pending[0] and JThrowable.pending != null: return
        g.setColor_1(color)
        if jexc_pending[0] and JThrowable.pending != null: return
        if jfxN130003 != null: JThrowable.jraise(jfxN130003)
    if jexc_pending[0] and JThrowable.pending != null: return

func paint_3(g, x, y):
    var original = g.getFont_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var color = g.getColor_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var width = self.bounds_pGDShopDialog[0]
    var height = self.bounds_pGDShopDialog[1]
    var jjrN130695 = 0
    var jrvN130695 = null
    while true:
        var jcN130792 = JFont.getFont_3(JFont.jget_FACE_SYSTEM(), JFont.jget_STYLE_BOLD(), 22)
        if jexc_pending[0] and JThrowable.pending != null: break
        g.setFont_1(jcN130792)
        if jexc_pending[0] and JThrowable.pending != null: break
        if self.counter_pGDShopDialog:
            GDSettingsDialog.box_6(g, (((int(x + 5) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + 5) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(width - 10) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(height - 10) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0x162944)
            if jexc_pending[0] and JThrowable.pending != null: break
            glyph_5(g, self.title_pGDShopDialog, (((int(x + 13) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + 7) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 32)
            if jexc_pending[0] and JThrowable.pending != null: break
            var jcN131075 = Integer.toString_1(self.amount_pGDShopDialog)
            if jexc_pending[0] and JThrowable.pending != null: break
            GDSettingsDialog.text_5(g, jcN131075, (((int(x + 51) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + J.jdiv(height, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0xffffff)
            if jexc_pending[0] and JThrowable.pending != null: break
            jjrN130695 = 1
            break
        if jexc_pending[0] and JThrowable.pending != null: break
        GDSettingsDialog.box_6(g, (((int(x + 15) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + 15) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(width - 30) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(height - 30) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0x18263a)
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN131288 = JFont.getFont_3(JFont.jget_FACE_SYSTEM(), JFont.jget_STYLE_BOLD(), 30)
        if jexc_pending[0] and JThrowable.pending != null: break
        g.setFont_1(jcN131288)
        if jexc_pending[0] and JThrowable.pending != null: break
        GDSettingsDialog.text_5(g, self.title_pGDShopDialog, (((int(x + self.bounds_pGDShopDialog[5]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + 64) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0xffffff)
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN131461 = JFont.getFont_3(JFont.jget_FACE_SYSTEM(), JFont.jget_STYLE_BOLD(), 22)
        if jexc_pending[0] and JThrowable.pending != null: break
        g.setFont_1(jcN131461)
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN131563 = money_1("Coins")
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN131587 = money_1("Gems")
        if jexc_pending[0] and JThrowable.pending != null: break
        GDSettingsDialog.text_5(g, (J.jstrs((J.jstrs((J.jstrs("Coins ") + J.jstr(jcN131563))) + J.jstrs("     Gems "))) + J.jstr(jcN131587)), (((int(x + J.jdiv(width, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + 64) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0xfadb77)
        if jexc_pending[0] and JThrowable.pending != null: break
        GDSettingsDialog.box_6(g, (((int(x + self.bounds_pGDShopDialog[13]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + self.bounds_pGDShopDialog[14]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.bounds_pGDShopDialog[15], self.bounds_pGDShopDialog[16], 0x9b4564)
        if jexc_pending[0] and JThrowable.pending != null: break
        GDSettingsDialog.center_4(g, "X", (((int((((int(x + self.bounds_pGDShopDialog[13]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jdiv(self.bounds_pGDShopDialog[15], 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(y + self.bounds_pGDShopDialog[14]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jdiv(self.bounds_pGDShopDialog[16], 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: break
        if ((self.groups_pGDShopDialog.size_0() > 1)) and not (jexc_pending[0] and JThrowable.pending != null):
            if true:
                var i = 0
                while ((i < self.groups_pGDShopDialog.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                    var tab = (((int((((int(x + self.bounds_pGDShopDialog[9]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + (((int(i * ((((int(self.bounds_pGDShopDialog[11] + self.bounds_pGDShopDialog[4]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    GDSettingsDialog.box_6(g, tab, (((int(y + self.bounds_pGDShopDialog[10]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.bounds_pGDShopDialog[11], self.bounds_pGDShopDialog[12], (0x3574aa if (self.page_pGDShopDialog == i) else 0x324763))
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var jcN132306 = self.groups_pGDShopDialog.get_1(i)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    GDSettingsDialog.center_4(g, jcN132306, (((int(tab + J.jdiv(self.bounds_pGDShopDialog[11], 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(y + self.bounds_pGDShopDialog[10]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jdiv(self.bounds_pGDShopDialog[12], 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: break
                    i = J.jint(i + 1)
            if jexc_pending[0] and JThrowable.pending != null: break
        elif jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        var available = 0
        for item in J.jiterable(self.items_pGDShopDialog):
            if ((not current_1(item))) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
            var jtemp6 = available
            available = J.jint(available + 1)
            var index = (((int(jtemp6 - self.offset_pGDShopDialog) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if (index < 0):
                continue
            if ((index >= capacity_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                break
            elif jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
            var jcN132772 = left_1(index)
            if jexc_pending[0] and JThrowable.pending != null: break
            var jcN132807 = top_1(index)
            if jexc_pending[0] and JThrowable.pending != null: break
            paintRow_4(g, item, (((int(x + jcN132772) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + jcN132807) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        var count = visibleCount_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        if ((count > capacity_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var edge = (((int((((int(x + width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 61) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            GDSettingsDialog.box_6(g, edge, (((int(y + self.bounds_pGDShopDialog[6]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 39, 50, 0x316eaf)
            if jexc_pending[0] and JThrowable.pending != null: break
            GDSettingsDialog.center_4(g, "^", (((int(edge + 20) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(y + self.bounds_pGDShopDialog[6]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 25) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: break
            GDSettingsDialog.box_6(g, edge, (((int((((int(y + height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 89) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 39, 50, 0x316eaf)
            if jexc_pending[0] and JThrowable.pending != null: break
            GDSettingsDialog.center_4(g, "v", (((int(edge + 20) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(y + height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 64) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: break
            var jcN133462 = capacity_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            GDSettingsDialog.text_5(g, (J.jstrs((J.jstrs((J.jstrs((J.jstr(((((int(self.offset_pGDShopDialog + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + J.jstrs(" - "))) + J.jstr(Math.min_2(count, (((int(self.offset_pGDShopDialog + jcN133462) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))) + J.jstrs(" / "))) + J.jstr(count)), (((int(x + self.bounds_pGDShopDialog[5]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + 139) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0xb5deff)
            if jexc_pending[0] and JThrowable.pending != null: break
        elif jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if true:
        var jfxN130698 = JThrowable.take() if jexc_pending[0] else null
        g.setFont_1(original)
        if jexc_pending[0] and JThrowable.pending != null: return
        g.setColor_1(color)
        if jexc_pending[0] and JThrowable.pending != null: return
        if jfxN130698 != null: JThrowable.jraise(jfxN130698)
    if jexc_pending[0] and JThrowable.pending != null: return
    if jjrN130695 != 0: return
class Item extends JObject:
    const jinterfaces_Item = " "
    const jclassname_Item = "org.allbinary.game.canvas.Item"
    var id = null
    var title = null
    var description = null
    var icon = null
    var category = null
    var base = 0
    var currency = "Coins"
    var lockReason = ""
    var multiplier = 1.0
    var level = 0
    var max = 1
    var equip = false
    var locked = false
    
    func jfields_Item():
        return self
    
    func jinit_Item_6(id, title, description, price, icon, category):
        super.jinit_JObject_0()
        self.jfields_Item()
        self.id = id
        self.title = title
        self.description = description
        self.base = Math.max_2(0, price)
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.icon = icon
        self.category = category
        return self
    
    func price_0():
        return J.jd2i(Math.min_2(Integer.MAX_VALUE, Math.round_1((float(self.base) * Math.pow_2(self.multiplier, self.level)))))
    
    func maxed_0():
        return ((self.max > 0) and (self.level >= self.max))

