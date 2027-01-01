# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDQuestUI
extends JObject

const jinterfaces_GDQuestUI = " "
const jclassname_GDQuestUI = "org.allbinary.game.canvas.GDQuestUI"
var items_pGDQuestUI = null
var enabled = false

func jfields_GDQuestUI():
    self.items_pGDQuestUI = LinkedHashMap.new().jinit_LinkedHashMap_0()
    return self

func jinit_GDQuestUI_0():
    super.jinit_JObject_0()
    self.jfields_GDQuestUI()
    return self

func panel_5(type, title, inventory, w, h):
    self.enabled = true
    return Panel_.new().jinit_Panel__6(self, type, title, inventory, w, h)

func reset_0():
    self.items_pGDQuestUI.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.enabled = false

func quantity_4(data, inventory, id, count):
    if ((not self.items_pGDQuestUI.containsKey_1(id))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN137234 = Item.new().jinit_Item_2(id, false)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.items_pGDQuestUI.put_2(id, jcN137234)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var total = Math.max_2(0, count)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN137342 = self.items_pGDQuestUI.get_1(id)
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN137342.count = total
    if jexc_pending[0] and JThrowable.pending != null: return
    data.variables.set_3(data.scene, (J.jstrs((J.jstrs((J.jstrs((J.jstrs("Inventories.") + J.jstrs(inventory))) + J.jstrs("."))) + J.jstrs(id))) + J.jstrs(".Count")), total)
    if jexc_pending[0] and JThrowable.pending != null: return

func process_2(data, instruction):
    if J.s_equals_1("InventoryUI::DefineItem", instruction):
        var jcN137688 = data.p_1(1)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN137671 = data.text_1(jcN137688)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN137743 = data.p_1(2)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN137726 = data.text_1(jcN137743)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN137798 = data.p_1(5)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN137781 = data.text_1(jcN137798)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN137768 = J.s_equals_1("Consumable", jcN137781)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN137713 = Item.new().jinit_Item_2(jcN137726, jcN137768)
        if jexc_pending[0] and JThrowable.pending != null: return false
        self.items_pGDQuestUI.put_2(jcN137671, jcN137713)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return true
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1("Inventories::SetItemCount", instruction):
        var jcN137912 = data.p_1(3)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN137895 = data.text_1(jcN137912)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN137954 = data.p_1(4)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN137937 = data.text_1(jcN137954)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN137982 = data.n_1(2)
        if jexc_pending[0] and JThrowable.pending != null: return false
        quantity_4(data, jcN137895, jcN137937, J.jd2i(jcN137982))
        if jexc_pending[0] and JThrowable.pending != null: return false
        return true
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN138031 = J.s_equals_1("InventoryUI::AddItems", instruction)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((jcN138031 or J.s_equals_1("Inventories::RemoveItem", instruction))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN138118 = data.p_1(2)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var id = data.text_1(jcN138118)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN138180 = self.items_pGDQuestUI.containsKey_1(id)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var current = (self.items_pGDQuestUI.get_1(id).count if jcN138180 else 0)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN138305 = data.p_1(1)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN138288 = data.text_1(jcN138305)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN138356 = J.s_endsWith_1(instruction, "RemoveItem")
        if jexc_pending[0] and JThrowable.pending != null: return false
        quantity_4(data, jcN138288, id, (((int(current + ((J.jint(-1) if jcN138356 else J.jd2i(data.n_1(3))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return false
        return true
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1("Inventories::SetIsItemEquipped", instruction):
        var jcN138522 = data.p_1(2)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN138505 = data.text_1(jcN138522)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var item = self.items_pGDQuestUI.get_1(jcN138505)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (item == null):
            return false
        var jcN138636 = data.p_1(3)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN138623 = J.s_equalsIgnoreCase_1("yes", jcN138636)
        if jexc_pending[0] and JThrowable.pending != null: return false
        item.equipped = jcN138623
        if jexc_pending[0] and JThrowable.pending != null: return false
        return true
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN138694 = data.p_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return false
    data.collect_2(jcN138694, data.selection)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var accepted = false
    var jcN138802 = J.s_lastIndexOf_1(instruction, "::")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var operation = J.s_substring_1(instruction, (((int(jcN138802 + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return false
    for layer in J.jiterable(data.selection):
        if not J.jsame(layer.questPanel, Panel_.jget_EMPTY()):
            accepted = (accepted or layer.questPanel.process_3(data, layer, operation))
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return accepted
class Task extends JObject:
    const jinterfaces_Task = " "
    const jclassname_Task = "org.allbinary.game.canvas.Task"
    var title = null
    var target = 0
    var reward = 0
    var progress = 0
    var claimed = false
    
    func jfields_Task():
        return self
    
    func jinit_Task_3(title, target, reward):
        super.jinit_JObject_0()
        self.jfields_Task()
        self.title = title
        self.target = Math.max_2(1, target)
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.reward = reward
        return self
class Item extends JObject:
    const jinterfaces_Item = " "
    const jclassname_Item = "org.allbinary.game.canvas.Item"
    var name = null
    var consumable = false
    var count = 0
    var equipped = false
    
    func jfields_Item():
        return self
    
    func jinit_Item_2(name, consumable):
        super.jinit_JObject_0()
        self.jfields_Item()
        self.name = name
        self.consumable = consumable
        return self
class Panel_ extends JObject:
    const jinterfaces_Panel_ = " "
    const jclassname_Panel_ = "org.allbinary.game.canvas.Panel"
    var ui_pPanel_ = null
    var type_pPanel_ = null
    var title_pPanel_ = null
    var inventory_pPanel_ = null
    var width_pPanel_ = 0
    var height_pPanel_ = 0
    var tasks_pPanel_ = null
    var opened_pPanel_ = false
    var interactive_pPanel_ = true
    var closed_pPanel_ = J.jint(-1)
    var used_pPanel_ = J.jint(-1)
    var claimed_pPanel_ = J.jint(-1)
    var sampled_pPanel_ = J.jint(-1)
    var banner_pPanel_ = ""
    var until_pPanel_ = 0
    var previousScale_pPanel_ = 1.0
    var markerX_pPanel_ = 0
    var markerY_pPanel_ = 0
    var pointing_pPanel_ = false
    static var EMPTY = null
    static func jget_EMPTY():
        jclinit_Panel_()
        return EMPTY
    static func jset_EMPTY(value):
        jclinit_Panel_()
        EMPTY = value
        return value
    
    static var jclinitstate_Panel_ = false
    static func jclinit_Panel_():
        if jclinitstate_Panel_:
            return
        jclinitstate_Panel_ = true
        EMPTY = Panel_.new().jinit_Panel__6(GDQuestUI.new().jinit_GDQuestUI_0(), "", "", "", 0, 0)
    
    func jfields_Panel_():
        self.tasks_pPanel_ = LinkedHashMap.new().jinit_LinkedHashMap_0()
        return self
    
    func jinit_Panel__6(ui, type, title, inventory, width, height):
        jclinit_Panel_()
        super.jinit_JObject_0()
        self.jfields_Panel_()
        self.ui_pPanel_ = ui
        self.type_pPanel_ = type
        self.title_pPanel_ = title
        self.inventory_pPanel_ = inventory
        self.width_pPanel_ = width
        self.height_pPanel_ = height
        return self
    
    func show_2(state, open):
        if (self.opened_pPanel_ == open):
            return
        if J.s_equals_1("PauseDialog", self.type_pPanel_):
            if open:
                self.previousScale_pPanel_ = state.timeScale
            state.timeScale = (float(0) if open else self.previousScale_pPanel_)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.opened_pPanel_ = open
        if (not open):
            var jcN130190 = state.frameIndex_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            self.closed_pPanel_ = jcN130190
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    
    func input_2(data, layer):
        var state = data.state
        var frame = state.frameIndex_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        if (frame == self.sampled_pPanel_):
            return
        self.sampled_pPanel_ = frame
        if (((self.opened_pPanel_ and state.justPressed_1("Escape")) and (not J.s_equals_1("PauseDialog", self.type_pPanel_)))) and not (jexc_pending[0] and JThrowable.pending != null):
            show_2(state, false)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if (((not self.opened_pPanel_) and (not J.s_equals_1("InventoryBar", self.type_pPanel_)))) and not (jexc_pending[0] and JThrowable.pending != null):
            return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if J.s_equals_1("MissionsDialog", self.type_pPanel_):
            var row = 0
            for task in J.jiterable(self.tasks_pPanel_.values_0()):
                if ((((not task.claimed) and (task.progress >= task.target)) and (state.titleHit_2(layer, [self.width_pPanel_, self.height_pPanel_, 12, (((int(54 + (((int(row * 44) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(self.width_pPanel_ - 24) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 40]) == 0))) and not (jexc_pending[0] and JThrowable.pending != null):
                    self.claimed_pPanel_ = frame
                    task.claimed = true
                    data.variables.set_3(layer.gdObject, "ClaimedAmount", task.reward)
                    if jexc_pending[0] and JThrowable.pending != null: return
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                row = J.jint(row + 1)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif J.s_equals_1("PauseDialog", self.type_pPanel_):
            if ((state.titleHit_2(layer, [self.width_pPanel_, self.height_pPanel_, 0, 50, self.width_pPanel_, (((int(self.height_pPanel_ - 50) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) == 0)) and not (jexc_pending[0] and JThrowable.pending != null):
                show_2(state, false)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
        elif self.interactive_pPanel_:
            var slot = 0
            for key in J.jiterable(self.ui_pPanel_.items_pGDQuestUI.keySet_0()):
                var item = self.ui_pPanel_.items_pGDQuestUI.get_1(key)
                if jexc_pending[0] and JThrowable.pending != null: return
                if (item.count < 1):
                    continue
                var bar = J.s_equals_1("InventoryBar", self.type_pPanel_)
                if jexc_pending[0] and JThrowable.pending != null: return
                var x = ((((int(slot * 84) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if bar else 12)
                var y = (8 if bar else (((int(54 + (((int(slot * 44) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                var w = (80 if bar else (((int(self.width_pPanel_ - 24) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if ((item.consumable and ((state.justPressed_1((J.jstrs("Num") + J.jstr(((((int(slot + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))) or (state.titleHit_2(layer, [self.width_pPanel_, self.height_pPanel_, x, y, w, (88 if bar else 40)]) == 0))))) and not (jexc_pending[0] and JThrowable.pending != null):
                    self.ui_pPanel_.quantity_4(data, self.inventory_pPanel_, key, (((int(item.count - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    self.used_pPanel_ = frame
                    break
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                slot = J.jint(slot + 1)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    
    func process_3(data, layer, op):
        var state = data.state
        input_2(data, layer)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jsw0 = op
        var jfall0 = false
        var mission = null
        var task = null
        var targets = null
        while true:
            if jfall0 or jsw0 == "IsOpen":
                jfall0 = true
                return self.opened_pPanel_
            if jfall0 or jsw0 == "WasClosed":
                jfall0 = true
                return (self.closed_pPanel_ == state.frameIndex_0())
            if jfall0 or jsw0 == "WasItemUsed":
                jfall0 = true
                return (self.used_pPanel_ == state.frameIndex_0())
            if jfall0 or jsw0 == "WasRewardClaimed":
                jfall0 = true
                return (self.claimed_pPanel_ == state.frameIndex_0())
            if jfall0 or jsw0 == "Toggle":
                jfall0 = true
                show_2(state, (not self.opened_pPanel_))
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall0 or jsw0 == "Open":
                jfall0 = true
                show_2(state, true)
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall0 or jsw0 == "Close":
                jfall0 = true
                show_2(state, false)
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall0 or jsw0 == "SetInteractive":
                jfall0 = true
                var jcN132699 = data.p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN132686 = J.s_equalsIgnoreCase_1("yes", jcN132699)
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.interactive_pPanel_ = jcN132686
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall0 or jsw0 == "StartMission":
                jfall0 = true
                var jcN132788 = data.p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN132771 = data.text_1(jcN132788)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN132835 = data.p_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN132818 = data.text_1(jcN132835)
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.banner_pPanel_ = (J.jstrs((J.jstrs(jcN132771) + J.jstrs("  -  "))) + J.jstrs(jcN132818))
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN132885 = System.currentTimeMillis_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.until_pPanel_ = (jcN132885 + 4000)
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall0 or jsw0 == "CompleteMission":
                jfall0 = true
                self.banner_pPanel_ = "Mission complete!"
                var jcN132973 = System.currentTimeMillis_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.until_pPanel_ = (jcN132973 + 4000)
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall0 or jsw0 == "AddMission":
                jfall0 = true
            if jfall0 or jsw0 == "AddObjective":
                jfall0 = true
                mission = J.s_equals_1(op, "AddMission")
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN133121 = data.p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN133104 = data.text_1(jcN133121)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN133176 = data.p_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN133159 = data.text_1(jcN133176)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN133204 = data.n_1((4 if mission else 3))
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN133146 = Task.new().jinit_Task_3(jcN133159, J.jd2i(jcN133204), (J.jd2i(data.n_1(5)) if mission else 0))
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.tasks_pPanel_.put_2(jcN133104, jcN133146)
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall0 or jsw0 == "AddObjectiveProgress":
                jfall0 = true
            if jfall0 or jsw0 == "CompleteObjective":
                jfall0 = true
            if jfall0 or jsw0 == "SetMissionProgress":
                jfall0 = true
            if jfall0 or jsw0 == "AddMissionProgress":
                jfall0 = true
                var jcN133413 = data.p_1(1)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN133396 = data.text_1(jcN133413)
                if jexc_pending[0] and JThrowable.pending != null: return false
                task = self.tasks_pPanel_.get_1(jcN133396)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if (task == null):
                    return false
                if J.s_equals_1(op, "CompleteObjective"):
                    task.progress = task.target
                elif J.s_equals_1(op, "SetMissionProgress"):
                    var jcN133637 = data.n_1(2)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    task.progress = J.jd2i(jcN133637)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                else:
                    var jrN133555 = task.progress
                    var jcN133574 = data.n_1(2)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    task.progress = (((int(jrN133555 + J.jd2i(jcN133574)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall0 or jsw0 == "PointToObject":
                jfall0 = true
                targets = ArrayList.new().jinit_ArrayList_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN133817 = data.p_1(2)
                if jexc_pending[0] and JThrowable.pending != null: return false
                data.collect_2(jcN133817, targets)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN133873 = targets.isEmpty_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.pointing_pPanel_ = (not jcN133873)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if self.pointing_pPanel_:
                    var jcN133943 = targets.get_1(0)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN133929 = jcN133943.gdObject.CenterX_0()
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    self.markerX_pPanel_ = jcN133929
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN134006 = targets.get_1(0)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN133992 = jcN134006.gdObject.Y_0()
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    self.markerY_pPanel_ = (((int(jcN133992 - 16) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                break
            if jfall0 or jsw0 == "ClearTarget":
                jfall0 = true
                self.pointing_pPanel_ = false
                break
            if jfall0 or not (jsw0 in ["IsOpen", "WasClosed", "WasItemUsed", "WasRewardClaimed", "Toggle", "Open", "Close", "SetInteractive", "StartMission", "CompleteMission", "AddMission", "AddObjective", "AddObjectiveProgress", "CompleteObjective", "SetMissionProgress", "AddMissionProgress", "PointToObject", "ClearTarget"]):
                jfall0 = true
                return false
            break
        if jexc_pending[0] and JThrowable.pending != null: return false
        return true
    
    func paint_3(graphics, x, y):
        if ((J.s_endsWith_1(self.type_pPanel_, "Dialog") and (not self.opened_pPanel_))) and not (jexc_pending[0] and JThrowable.pending != null):
            return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var oldFont = graphics.getFont_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var oldColor = graphics.getColor_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jjrN134385 = 0
        var jrvN134385 = null
        while true:
            var jcN134482 = JFont.getFont_3(JFont.jget_FACE_SYSTEM(), JFont.jget_STYLE_BOLD(), 16)
            if jexc_pending[0] and JThrowable.pending != null: break
            graphics.setFont_1(jcN134482)
            if jexc_pending[0] and JThrowable.pending != null: break
            if J.s_equals_1(self.type_pPanel_, "ObjectiveMarker"):
                if self.pointing_pPanel_:
                    GDSettingsDialog.center_4(graphics, "V", self.markerX_pPanel_, self.markerY_pPanel_)
                    if jexc_pending[0] and JThrowable.pending != null: break
                if jexc_pending[0] and JThrowable.pending != null: break
                jjrN134385 = 1
                break
            if jexc_pending[0] and JThrowable.pending != null: break
            if J.s_equals_1(self.type_pPanel_, "MissionBanner"):
                if ((System.currentTimeMillis_0() < self.until_pPanel_)) and not (jexc_pending[0] and JThrowable.pending != null):
                    GDSettingsDialog.box_6(graphics, x, y, self.width_pPanel_, 46, 0x263e5b)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    GDSettingsDialog.center_4(graphics, self.banner_pPanel_, (((int(x + J.jdiv(self.width_pPanel_, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + 23) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: break
                elif jexc_pending[0] and JThrowable.pending != null: break
                if jexc_pending[0] and JThrowable.pending != null: break
                jjrN134385 = 1
                break
            if jexc_pending[0] and JThrowable.pending != null: break
            GDSettingsDialog.box_6(graphics, x, y, self.width_pPanel_, self.height_pPanel_, 0x162840)
            if jexc_pending[0] and JThrowable.pending != null: break
            GDSettingsDialog.center_4(graphics, self.title_pPanel_, (((int(x + J.jdiv(self.width_pPanel_, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + 18) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: break
            if J.s_equals_1(self.type_pPanel_, "PauseDialog"):
                GDSettingsDialog.center_4(graphics, "Resume", (((int(x + J.jdiv(self.width_pPanel_, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + J.jdiv(self.height_pPanel_, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: break
            elif J.s_startsWith_1(self.type_pPanel_, "Inventory"):
                var slot = 0
                for item in J.jiterable(self.ui_pPanel_.items_pGDQuestUI.values_0()):
                    if (item.count < 1):
                        continue
                    var bar = J.s_equals_1(self.type_pPanel_, "InventoryBar")
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var left = ((((int((((int(x + (((int(slot * 84) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if bar else (((int(x + 12) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    var top = ((((int(y + 10) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if bar else (((int((((int(y + 54) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + (((int(slot * 44) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    var w = (80 if bar else (((int(self.width_pPanel_ - 24) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    GDSettingsDialog.box_6(graphics, left, top, w, (86 if bar else 40), (0x236e72 if item.equipped else 0x34516c))
                    if jexc_pending[0] and JThrowable.pending != null: break
                    GDSettingsDialog.center_4(graphics, item.name, (((int(left + J.jdiv(w, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(top + ((26 if bar else 20))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: break
                    if bar:
                        GDSettingsDialog.center_4(graphics, (J.jstrs("x") + J.jstr(item.count)), (((int(left + J.jdiv(w, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(top + 60) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if jexc_pending[0] and JThrowable.pending != null: break
                    if jexc_pending[0] and JThrowable.pending != null: break
                    slot = J.jint(slot + 1)
                if jexc_pending[0] and JThrowable.pending != null: break
            else:
                var row = 0
                for task in J.jiterable(self.tasks_pPanel_.values_0()):
                    var progress = (J.jstrs((J.jstr(Math.min_2(task.progress, task.target)) + J.jstrs(" / "))) + J.jstr(task.target))
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var done = (task.progress >= task.target)
                    var claim = (((not task.claimed) and done) and (task.reward > 0))
                    GDSettingsDialog.text_5(graphics, (J.jstrs((J.jstrs(task.title) + J.jstrs("   "))) + J.jstr((((J.jstrs("Claim ") + J.jstr(task.reward)) if claim else progress)))), (((int(x + 15) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + (((((int(74 + (((int(44 * row) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if self.opened_pPanel_ else (((int(45 + (((int(25 * row) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (0x8ce6aa if done else 0xe4edf4))
                    if jexc_pending[0] and JThrowable.pending != null: break
                    row = J.jint(row + 1)
                if jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
            break
        if true:
            var jfxN134388 = JThrowable.take() if jexc_pending[0] else null
            graphics.setFont_1(oldFont)
            if jexc_pending[0] and JThrowable.pending != null: return
            graphics.setColor_1(oldColor)
            if jexc_pending[0] and JThrowable.pending != null: return
            if jfxN134388 != null: JThrowable.jraise(jfxN134388)
        if jexc_pending[0] and JThrowable.pending != null: return
        if jjrN134385 != 0: return

