// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception

// Shared state of the objective, inventory and pause panels in a scene. 
class GDQuestUI is JObject {
  javaClassName { "org.allbinary.game.canvas.GDQuestUI" }
  static Panel { GDQuestUI_Panel }

  items { _items }
  items=(value) { _items = value }
  enabled { _enabled }
  enabled=(value) { _enabled = value }

  initZeroes_GDQuestUI() {
    _items = null
    _enabled = false
  }
  initFields_GDQuestUI() {
        _items = LinkedHashMap.new()
        
  }

  construct new() {
    initZeroes_GDQuestUI()
    super()
    initFields_GDQuestUI()
  }
    

    panel(type, title, inventory, w, h) {
        _enabled = true
        return GDQuestUI_Panel.new(this, type, title, inventory, w, h)
    }
    

    reset() {
        _items.clear()
        _enabled = false
    }
    

    quantity(data, inventory, id, count) {
        if (!_items.containsKey(id)) {
            _items.put(id, GDQuestUI_Item.new(id, false))
        }
        var total = (0).max(count)
        _items.get(id).count = total
        data.variables.set(data.scene, JR.str(JR.str(JR.str("Inventories." + JR.str(inventory)) + ".") + JR.str(id)) + ".Count", total)
    }
    

    process(data, instruction) {
        if (JR.objectEquals("InventoryUI::DefineItem", instruction)) {
            _items.put(data.text(data.p(1)), GDQuestUI_Item.new(data.text(data.p(2)), JR.objectEquals("Consumable", data.text(data.p(5)))))
            return true
        }
        if (JR.objectEquals("Inventories::SetItemCount", instruction)) {
            this.quantity(data, data.text(data.p(3)), data.text(data.p(4)), JR.d2i(data.n(2)))
            return true
        }
        if ((JR.objectEquals("InventoryUI::AddItems", instruction) || JR.objectEquals("Inventories::RemoveItem", instruction))) {
            var id = data.text(data.p(2))
            var current = (_items.containsKey(id) ? _items.get(id).count : 0)
            this.quantity(data, data.text(data.p(1)), id, JR.i32(current + ((instruction.endsWith("RemoveItem") ? -1 : JR.d2i(data.n(3))))))
            return true
        }
        if (JR.objectEquals("Inventories::SetIsItemEquipped", instruction)) {
            var item = _items.get(data.text(data.p(2)))
            if ((item == null)) {
                return false
            }
            item.equipped = JR.equalsIgnoreCase("yes", data.p(3))
            return true
        }
        data.collect(data.p(0), data.selection)
        var accepted = false
        var operation = JR.substring(instruction, JR.i32(JR.lastIndexOf(instruction, "::") + 2))
        for (layer in JR.iterable(data.selection)) {
            if ((layer.questPanel != GDQuestUI_Panel.EMPTY)) {
                accepted = JR.or(accepted, layer.questPanel.process(data, layer, operation))
            }
        }
        return accepted
    }
}

import "../../../../java/util/ArrayList" for ArrayList
import "../../../../java/util/LinkedHashMap" for LinkedHashMap
import "../../../../javax/microedition/lcdui/Font" for Font
import "./GDSettingsDialog" for GDSettingsDialog

class GDQuestUI_Task is JObject {
  javaClassName { "org.allbinary.game.canvas.GDQuestUI_Task" }

  title { _title }
  title=(value) { _title = value }
  target { _target }
  target=(value) { _target = value }
  reward { _reward }
  reward=(value) { _reward = value }
  progress { _progress }
  progress=(value) { _progress = value }
  claimed { _claimed }
  claimed=(value) { _claimed = value }

  initZeroes_GDQuestUI_Task() {
    _title = null
    _target = 0
    _reward = 0
    _progress = 0
    _claimed = false
  }
  initFields_GDQuestUI_Task() {
            
            
            
            
            
  }
        
        construct new(title, target, reward) {
    initZeroes_GDQuestUI_Task()
        super()
        initFields_GDQuestUI_Task()
            _title = title
            _target = (1).max(target)
            _reward = reward
        }
}

class GDQuestUI_Item is JObject {
  javaClassName { "org.allbinary.game.canvas.GDQuestUI_Item" }

  name { _name }
  name=(value) { _name = value }
  consumable { _consumable }
  consumable=(value) { _consumable = value }
  count { _count }
  count=(value) { _count = value }
  equipped { _equipped }
  equipped=(value) { _equipped = value }

  initZeroes_GDQuestUI_Item() {
    _name = null
    _consumable = false
    _count = 0
    _equipped = false
  }
  initFields_GDQuestUI_Item() {
            
            
            
            
  }
        
        construct new(name, consumable) {
    initZeroes_GDQuestUI_Item()
        super()
        initFields_GDQuestUI_Item()
            _name = name
            _consumable = consumable
        }
}

class GDQuestUI_Panel is JObject {
  javaClassName { "org.allbinary.game.canvas.GDQuestUI_Panel" }

        static EMPTY {
    if (__EMPTY_set == null) {
      __EMPTY_set = true
      __EMPTY = GDQuestUI_Panel.new(GDQuestUI.new(), "", "", "", 0, 0)
    }
    return __EMPTY
  }
  static EMPTY=(value) {
    __EMPTY_set = true
    __EMPTY = value
  }
  ui { _ui }
  ui=(value) { _ui = value }
  type { _type }
  type=(value) { _type = value }
  title { _title }
  title=(value) { _title = value }
  inventory { _inventory }
  inventory=(value) { _inventory = value }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }
  tasks { _tasks }
  tasks=(value) { _tasks = value }
  opened { _opened }
  opened=(value) { _opened = value }
  interactive { _interactive }
  interactive=(value) { _interactive = value }
  closed { _closed }
  closed=(value) { _closed = value }
  used { _used }
  used=(value) { _used = value }
  claimed { _claimed }
  claimed=(value) { _claimed = value }
  sampled { _sampled }
  sampled=(value) { _sampled = value }
  banner { _banner }
  banner=(value) { _banner = value }
  until { _until }
  until=(value) { _until = value }
  previousScale { _previousScale }
  previousScale=(value) { _previousScale = value }
  markerX { _markerX }
  markerX=(value) { _markerX = value }
  markerY { _markerY }
  markerY=(value) { _markerY = value }
  pointing { _pointing }
  pointing=(value) { _pointing = value }

  initZeroes_GDQuestUI_Panel() {
    _ui = null
    _type = null
    _title = null
    _inventory = null
    _width = 0
    _height = 0
    _tasks = null
    _opened = false
    _interactive = false
    _closed = 0
    _used = 0
    _claimed = 0
    _sampled = 0
    _banner = null
    _until = 0
    _previousScale = 0.0
    _markerX = 0
    _markerY = 0
    _pointing = false
  }
  initFields_GDQuestUI_Panel() {
            
            
            
            
            
            
            _tasks = LinkedHashMap.new()
            
            _interactive = true
            _closed = -1
            _used = -1
            _claimed = -1
            _sampled = -1
            _banner = ""
            
            _previousScale = 1
            
            
            
  }
        
        construct new(ui, type, title, inventory, width, height) {
    initZeroes_GDQuestUI_Panel()
        super()
        initFields_GDQuestUI_Panel()
            _ui = ui
            _type = type
            _title = title
            _inventory = inventory
            _width = width
            _height = height
        }
        

        show(state, open) {
            if ((_opened == open)) {
                return
            }
            if (JR.objectEquals("PauseDialog", _type)) {
                if (open) {
                    _previousScale = state.timeScale
                }
                state.timeScale = (open ? 0 : _previousScale)
            }
            _opened = open
            if (!open) {
                _closed = state.frameIndex()
            }
        }
        

        input(data, layer) {
            var state = data.state
            var frame = state.frameIndex()
            if ((frame == _sampled)) {
                return
            }
            _sampled = frame
            if (((_opened && state.justPressed("Escape")) && !JR.objectEquals("PauseDialog", _type))) {
                this.show(state, false)
            }
            if ((!_opened && !JR.objectEquals("InventoryBar", _type))) {
                return
            }
            if (JR.objectEquals("MissionsDialog", _type)) {
                var row = 0
                for (task in JR.iterable(_tasks.values())) {
                    if (((!task.claimed && (task.progress >= task.target)) && (state.titleHit(layer, [_width, _height, 12, JR.i32(54 + JR.imul(row, 44)), JR.i32(_width - 24), 40]) == 0))) {
                        _claimed = frame
                        task.claimed = true
                        data.variables.set(layer.gdObject, "ClaimedAmount", task.reward)
                    }
                    row = JR.i32(row + 1)
                }
            } else if (JR.objectEquals("PauseDialog", _type)) {
                if ((state.titleHit(layer, [_width, _height, 0, 50, _width, JR.i32(_height - 50)]) == 0)) {
                    this.show(state, false)
                }
            } else if (_interactive) {
                var slot = 0
                for (key in JR.iterable(_ui.items.keySet())) {
                    var item = _ui.items.get(key)
                    if ((item.count < 1)) {
                        continue
                    }
                    var bar = JR.objectEquals("InventoryBar", _type)
                    var x = (bar ? JR.imul(slot, 84) : 12)
                    var y = (bar ? 8 : JR.i32(54 + JR.imul(slot, 44)))
                    var w = (bar ? 80 : JR.i32(_width - 24))
                    if ((item.consumable && ((state.justPressed("Num" + JR.str((JR.i32(slot + 1)))) || (state.titleHit(layer, [_width, _height, x, y, w, (bar ? 88 : 40)]) == 0))))) {
                        _ui.quantity(data, _inventory, key, (item.count - 1))
                        _used = frame
                        break
                    }
                    slot = JR.i32(slot + 1)
                }
            }
        }
        

        process(data, layer, op) {
            var state = data.state
            this.input(data, layer)
            if (true) {
            var mission = null
                    var task = null
                    var targets = null
                    var jswitch0 = op
            if (jswitch0 == "IsOpen") {
                    return _opened
            } else if (jswitch0 == "WasClosed") {
                    return (_closed == state.frameIndex())
            } else if (jswitch0 == "WasItemUsed") {
                    return (_used == state.frameIndex())
            } else if (jswitch0 == "WasRewardClaimed") {
                    return (_claimed == state.frameIndex())
            } else if (jswitch0 == "Toggle") {
                    this.show(state, !_opened)
                    
            } else if (jswitch0 == "Open") {
                    this.show(state, true)
                    
            } else if (jswitch0 == "Close") {
                    this.show(state, false)
                    
            } else if (jswitch0 == "SetInteractive") {
                    _interactive = JR.equalsIgnoreCase("yes", data.p(1))
                    
            } else if (jswitch0 == "StartMission") {
                    _banner = JR.str(JR.str(data.text(data.p(1))) + "  -  ") + JR.str(data.text(data.p(2)))
                    _until = JR.i64(JR.currentTimeMillis() + 4000)
                    
            } else if (jswitch0 == "CompleteMission") {
                    _banner = "Mission complete!"
                    _until = JR.i64(JR.currentTimeMillis() + 4000)
                    
            } else if (jswitch0 == "AddMission" || jswitch0 == "AddObjective") {
                    mission = JR.objectEquals(op, "AddMission")
                    _tasks.put(data.text(data.p(1)), GDQuestUI_Task.new(data.text(data.p(2)), JR.d2i(data.n((mission ? 4 : 3))), (mission ? JR.d2i(data.n(5)) : 0)))
                    
            } else if (jswitch0 == "AddObjectiveProgress" || jswitch0 == "CompleteObjective" || jswitch0 == "SetMissionProgress" || jswitch0 == "AddMissionProgress") {
                    task = _tasks.get(data.text(data.p(1)))
                    if ((task == null)) {
                        return false
                    }
                    if (JR.objectEquals(op, "CompleteObjective")) {
                        task.progress = task.target
                    } else if (JR.objectEquals(op, "SetMissionProgress")) {
                        task.progress = JR.d2i(data.n(2))
                    } else {
                        task.progress = (task.progress + JR.d2i(data.n(2)))
                    }
                    
            } else if (jswitch0 == "PointToObject") {
                    targets = ArrayList.new()
                    data.collect(data.p(2), targets)
                    _pointing = !targets.isEmpty()
                    if (_pointing) {
                        _markerX = targets.get(0).gdObject.CenterX()
                        _markerY = JR.i32(targets.get(0).gdObject.Y() - 16)
                    }
                    
            } else if (jswitch0 == "ClearTarget") {
                    _pointing = false
                    
            } else {
                    return false
            }
            }
            return true
        }
        

        paint(graphics, x, y) {
            if ((_type.endsWith("Dialog") && !_opened)) {
                return
            }
            var oldFont = graphics.getFont()
            var oldColor = graphics.getColor()
            var jerror0 = Fiber.new {
                graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 16))
                if (JR.objectEquals(_type, "ObjectiveMarker")) {
                    if (_pointing) {
                        GDSettingsDialog.center(graphics, "V", _markerX, _markerY)
                    }
                    return JR.methodReturn(null)
                }
                if (JR.objectEquals(_type, "MissionBanner")) {
                    if ((JR.currentTimeMillis() < _until)) {
                        GDSettingsDialog.box(graphics, x, y, _width, 46, 0x263e5b)
                        GDSettingsDialog.center(graphics, _banner, JR.i32(x + JR.idiv(_width, 2)), JR.i32(y + 23))
                    }
                    return JR.methodReturn(null)
                }
                GDSettingsDialog.box(graphics, x, y, _width, _height, 0x162840)
                GDSettingsDialog.center(graphics, _title, JR.i32(x + JR.idiv(_width, 2)), JR.i32(y + 18))
                if (JR.objectEquals(_type, "PauseDialog")) {
                    GDSettingsDialog.center(graphics, "Resume", JR.i32(x + JR.idiv(_width, 2)), JR.i32(y + JR.idiv(_height, 2)))
                } else if (_type.startsWith("Inventory")) {
                    var slot = 0
                    for (item in JR.iterable(_ui.items.values())) {
                        if ((item.count < 1)) {
                            continue
                        }
                        var bar = JR.objectEquals(_type, "InventoryBar")
                        var left = (bar ? JR.i32(JR.i32(x + JR.imul(slot, 84)) + 2) : JR.i32(x + 12))
                        var top = (bar ? JR.i32(y + 10) : JR.i32(JR.i32(y + 54) + JR.imul(slot, 44)))
                        var w = (bar ? 80 : JR.i32(_width - 24))
                        GDSettingsDialog.box(graphics, left, top, w, (bar ? 86 : 40), (item.equipped ? 0x236e72 : 0x34516c))
                        GDSettingsDialog.center(graphics, item.name, JR.i32(left + JR.idiv(w, 2)), JR.i32(top + ((bar ? 26 : 20))))
                        if (bar) {
                            GDSettingsDialog.center(graphics, "x" + JR.str(item.count), JR.i32(left + JR.idiv(w, 2)), JR.i32(top + 60))
                        }
                        slot = JR.i32(slot + 1)
                    }
                } else {
                    var row = 0
                    for (task in JR.iterable(_tasks.values())) {
                        var progress = JR.str(JR.str((task.progress).min(task.target)) + " / ") + JR.str(task.target)
                        var done = (task.progress >= task.target)
                        var claim = ((!task.claimed && done) && (task.reward > 0))
                        GDSettingsDialog.text(graphics, JR.str(JR.str(task.title) + "   ") + JR.str(((claim ? "Claim " + JR.str(task.reward) : progress))), JR.i32(x + 15), JR.i32(y + ((_opened ? JR.i32(74 + JR.imul(44, row)) : JR.i32(45 + JR.imul(25, row))))), (done ? 0x8ce6aa : 0xe4edf4))
                        row = JR.i32(row + 1)
                    }
                }
            }.try()
            if (true) {
                graphics.setFont(oldFont)
                graphics.setColor(oldColor)
            }
            if (jerror0 != null && !JR.isMethodReturn(jerror0)) Fiber.abort(jerror0)
            if (JR.isMethodReturn(jerror0)) return jerror0.value
        }
}

