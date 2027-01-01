// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception, IndexOutOfBoundsException

// Original dialog bounds and labels, shared settings by storage name. 
class GDSettingsDialog is JObject {
  javaClassName { "org.allbinary.game.canvas.GDSettingsDialog" }

    static EMPTY {
    if (__EMPTY_set == null) {
      __EMPTY_set = true
      __EMPTY = GDSettingsDialog.new(false, false, false, false, "", "", "", List.filled(0, 0), List.filled(0, null))
    }
    return __EMPTY
  }
  static EMPTY=(value) {
    __EMPTY_set = true
    __EMPTY = value
  }
    static SLIDER { 0 }
    static TOGGLE { 1 }
    static CHOICE { 2 }
  pause { _pause }
  pause=(value) { _pause = value }
  freeze { _freeze }
  freeze=(value) { _freeze = value }
  save { _save }
  save=(value) { _save = value }
  closeOnEscape { _closeOnEscape }
  closeOnEscape=(value) { _closeOnEscape = value }
  title { _title }
  title=(value) { _title = value }
  storage { _storage }
  storage=(value) { _storage = value }
  resetLabel { _resetLabel }
  resetLabel=(value) { _resetLabel = value }
  bounds { _bounds }
  bounds=(value) { _bounds = value }
  buttons { _buttons }
  buttons=(value) { _buttons = value }
  rows { _rows }
  rows=(value) { _rows = value }
  categories { _categories }
  categories=(value) { _categories = value }
  page { _page }
  page=(value) { _page = value }
  selection { _selection }
  selection=(value) { _selection = value }
  first { _first }
  first=(value) { _first = value }
  previousScale { _previousScale }
  previousScale=(value) { _previousScale = value }
  lastInput { _lastInput }
  lastInput=(value) { _lastInput = value }
  changed { _changed }
  changed=(value) { _changed = value }
  moved { _moved }
  moved=(value) { _moved = value }
  closed { _closed }
  closed=(value) { _closed = value }
  clicked { _clicked }
  clicked=(value) { _clicked = value }

  initZeroes_GDSettingsDialog() {
    _pause = false
    _freeze = false
    _save = false
    _closeOnEscape = false
    _title = null
    _storage = null
    _resetLabel = null
    _bounds = null
    _buttons = null
    _rows = null
    _categories = null
    _page = 0
    _selection = 0
    _first = 0
    _previousScale = 0.0
    _lastInput = 0
    _changed = 0
    _moved = 0
    _closed = 0
    _clicked = null
  }
  initFields_GDSettingsDialog() {
        
        
        
        
        
        
        
        
        
        _rows = ArrayList.new()
        _categories = ArrayList.new()
        
        
        
        _previousScale = 1
        _lastInput = -1
        _changed = -1
        _moved = -1
        _closed = -1
        _clicked = ""
  }
    
    construct new(pause, freeze, save, closeOnEscape, title, storage, resetLabel, bounds, buttons) {
    initZeroes_GDSettingsDialog()
        super()
        initFields_GDSettingsDialog()
        _pause = pause
        _freeze = freeze
        _save = save
        _closeOnEscape = closeOnEscape
        _title = title
        _storage = storage
        _resetLabel = resetLabel
        _bounds = bounds
        _buttons = buttons
    }
    

    add(state, item, caption, category) {
        for (row in JR.iterable(_rows)) {
            if (JR.objectEquals(row.item.id, item.id)) {
                return
            }
        }
        var shared = state.dialogs.register(state, this, item)
        _rows.add(GDSettingsDialog_Row.new(shared, caption, category))
        if (!_categories.contains(category)) {
            _categories.add(category)
        }
    }
    

    slider(state, id, label, low, high, initial, step, suffix, group) {
        this.add(state, GDSettingsDialog_Item.new(GDSettingsDialog.SLIDER, id, low, high, step, initial, List.filled(0, null), suffix), label, group)
    }
    

    toggle(state, id, label, on, group) {
        this.add(state, GDSettingsDialog_Item.new(GDSettingsDialog.TOGGLE, id, 0, 1, 1, (on ? 1 : 0), List.filled(0, null), ""), label, group)
    }
    

    choice(state, id, label, values, initial, group) {
        var options = JR.split(values, ",")
        this.add(state, GDSettingsDialog_Item.new(GDSettingsDialog.CHOICE, id, 0, JR.i32(options.count - 1), 1, initial, options, ""), label, group)
    }
    

    describe(id, text) {
        for (row in JR.iterable(_rows)) {
            if (JR.objectEquals(row.item.id, id)) {
                row.description = text
            }
        }
    }
    

    reset(layer) {
        _rows.clear()
        _categories.clear()
        _lastInput = -1
        _closed = -1
        _moved = -1
        _changed = -1
        _clicked = ""
        layer.setVisible(false)
    }
    

    open(state, layer) {
        if ((!layer.isVisible() && _freeze)) {
            _previousScale = state.timeScale
            state.timeScale = 0
        }
        if (!_pause) {
            state.dialogs.active = _storage
        }
        _page = 0
        _selection = 0
        _first = 0
        _lastInput = state.frameIndex()
        _closed = -1
        _clicked = ""
        layer.setVisible(true)
    }
    

    close(state, layer) {
        if (_freeze) {
            state.timeScale = _previousScale
        }
        _closed = state.frameIndex()
        layer.setVisible(false)
    }
    

    page() {
        return _page
    }
    

    rowCount() {
        return _rows.size()
    }
    

    wasClosed(frame) {
        return (_closed == frame)
    }
    

    moved(frame) {
        return (_moved == frame)
    }
    

    changed(frame) {
        return (_changed == frame)
    }
    

    clicked(name) {
        return (!name.isEmpty && JR.equalsIgnoreCase(_clicked, name))
    }
    

    count() {
        if (_pause) {
            return _buttons.count
        }
        if (_categories.isEmpty()) {
            return 0
        }
        var count = 0
        var category = _categories.get(_page)
        for (row in JR.iterable(_rows)) {
            if (JR.objectEquals(row.category, category)) {
                count = JR.i32(count + 1)
            }
        }
        return count
    }
    

    row(index) {
        var category = _categories.get(_page)
        var current = 0
        for (row in JR.iterable(_rows)) {
            if ((JR.objectEquals(row.category, category) && (Fn.new {
var jold = current
current = JR.i32(jold + 1)
return jold
}.call() == index))) {
                return row
            }
        }
        Fiber.abort(JR.exception("IndexOutOfBoundsException", "Settings row " + JR.str(index)))
    }
    

    capacity() {
        if (_pause) {
            return _buttons.count
        }
        return (1).max(JR.idiv((JR.i32(_bounds[22] + _bounds[2])), (JR.i32(_bounds[6] + _bounds[2]))))
    }
    

    top(index) {
        return JR.i32(_bounds[4] + JR.imul((JR.i32(index - _first)), (JR.i32(_bounds[6] + _bounds[2]))))
    }
    

    static contains(bounds, offset, x, y) {
        return ((((x >= bounds[offset]) && (y >= bounds[JR.i32(offset + 1)])) && (x < JR.i32(bounds[offset] + bounds[JR.i32(offset + 2)]))) && (y < JR.i32(bounds[JR.i32(offset + 1)] + bounds[JR.i32(offset + 3)])))
    }
    

    adjust(state, item, desired) {
        var previous = item.value
        item.assign(desired)
        if ((previous != item.value)) {
            _changed = state.frameIndex()
            state.dialogs.write(state, this, item)
        }
    }
    

    select(state, index) {
        if ((_selection != index)) {
            _moved = state.frameIndex()
        }
        _selection = index
        _first = (0).max((_first).min(index))
        if ((index >= JR.i32(_first + this.capacity()))) {
            _first = JR.i32(JR.i32(index - this.capacity()) + 1)
        }
    }
    

    input(state, layer) {
        var frame = state.frameIndex()
        if ((_lastInput == frame)) {
            return
        }
        _lastInput = frame
        _clicked = ""
        if (!layer.isVisible()) {
            return
        }
        var px = state.dialogCoordinate(layer, true)
        var py = state.dialogCoordinate(layer, false)
        if ((((_closeOnEscape && state.justPressed("Escape"))) || ((!_pause && GDSettingsDialog.contains(_bounds, 11, px, py))))) {
            this.close(state, layer)
            return
        }
        if (!_pause) {
            if (GDSettingsDialog.contains(_bounds, 15, px, py)) {
                for (row in JR.iterable(_rows)) {
                    this.adjust(state, row.item, row.item.initial)
                }
                return
            }
            if (((((_categories.size() > 1) && (py >= _bounds[8])) && (py < JR.i32(_bounds[8] + _bounds[10]))) && (px >= _bounds[7]))) {
                var requested = JR.idiv((JR.i32(px - _bounds[7])), (JR.i32(_bounds[9] + _bounds[2])))
                if (((requested < _categories.size()) && (requested != _page))) {
                    _page = requested
                    _first = 0
                    _selection = 0
                    _moved = frame
                }
                return
            }
        }
        var count = this.count()
        if ((count == 0)) {
            return
        }
        if ((state.justPressed("Up") || state.justPressed("w"))) {
            this.select(state, JR.irem((JR.i32(JR.i32(_selection + count) - 1)), count))
        }
        if ((state.justPressed("Down") || state.justPressed("s"))) {
            this.select(state, JR.irem((JR.i32(_selection + 1)), count))
        }
        var left = _bounds[3]
        var width = _bounds[5]
        var hit = false
        if (((px >= left) && (px < JR.i32(left + width)))) {
            if (true) {
                var i = _first
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < (count).min(JR.i32(_first + this.capacity()))))) break
                if (((py >= this.top(i)) && (py < JR.i32(this.top(i) + _bounds[6])))) {
                    this.select(state, i)
                    hit = true
                    break
                }
                }
            }
        }
        var confirm = (state.justPressed("Return") || state.justPressed("Space"))
        if (_pause) {
            if ((hit || confirm)) {
                _clicked = _buttons[_selection]
                this.close(state, layer)
            }
            return
        }
        var previous = (state.justPressed("Left") || state.justPressed("a"))
        var next = (state.justPressed("Right") || state.justPressed("d"))
        if ((((!hit && !previous) && !next) && !confirm)) {
            return
        }
        var item = this.row(_selection).item
        if ((item.kind == GDSettingsDialog.TOGGLE)) {
            this.adjust(state, item, ((item.value >= 0.5) ? 0 : 1))
        } else if ((item.kind == GDSettingsDialog.CHOICE)) {
            var step = ((previous || (hit && (px < JR.i32(left + JR.idiv(JR.imul(width, 3), 5))))) ? -1 : 1)
            var size = item.choices.count
            if ((size > 0)) {
                this.adjust(state, item, JR.irem((JR.i32(JR.i32(JR.toInt(item.value) + size) + step)), size))
            }
        } else if (hit) {
            var sliderLeft = JR.i32(left + JR.idiv(width, 2))
            var fraction = ((JR.i32(px - sliderLeft)) / (1).max(JR.i32(JR.idiv(width, 2) - 100)))
            this.adjust(state, item, (item.low + (((item.high - item.low)) * JR.dmax(0, JR.dmin(1, fraction)))))
        } else if (!confirm) {
            this.adjust(state, item, (item.value + ((previous ? -item.step : item.step))))
        }
    }
    

    static box(g, left, top, w, h, color) {
        if (((w <= 0) || (h <= 0))) {
            return
        }
        g.setColor(JR.or(0xff000000, color))
        if (((w < 12) || (h < 12))) {
            g.fillRect(left, top, w, h)
            return
        }
        g.fillRect(left, JR.i32(top + 4), w, JR.i32(h - 8))
        g.fillRect(JR.i32(left + 1), JR.i32(top + 2), JR.i32(w - 2), 2)
        g.fillRect(JR.i32(left + 1), JR.i32(JR.i32(top + h) - 4), JR.i32(w - 2), 2)
        g.fillRect(JR.i32(left + 2), JR.i32(top + 1), JR.i32(w - 4), 1)
        g.fillRect(JR.i32(left + 2), JR.i32(JR.i32(top + h) - 2), JR.i32(w - 4), 1)
        g.fillRect(JR.i32(left + 4), top, JR.i32(w - 8), 1)
        g.fillRect(JR.i32(left + 4), JR.i32(JR.i32(top + h) - 1), JR.i32(w - 8), 1)
    }
    

    static text(g, label, left, middle, color) {
        g.setColor(JR.or(0xff000000, color))
        g.drawString(label, left, JR.i32(middle - JR.idiv(g.getFont().getHeight(), 2)), JR.or(Graphics.TOP, Graphics.LEFT))
    }
    

    static center(g, label, x, middle) {
        GDSettingsDialog.text(g, label, JR.i32(x - JR.idiv(g.getFont().stringWidth(label), 2)), middle, 0xffffff)
    }
    

    paint(graphics, x, y) {
        var original = graphics.getFont()
        var color = graphics.getColor()
        var width = _bounds[0]
        var height = _bounds[1]
        var accent = (_pause ? 0x9959ba : 0x316eaf)
        var jerror0 = Fiber.new {
            GDSettingsDialog.box(graphics, JR.i32(x + 16), JR.i32(y + 16), JR.i32(width - 32), JR.i32(height - 32), 0x172640)
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 30))
            GDSettingsDialog.center(graphics, _title, JR.i32(x + JR.idiv(width, 2)), JR.i32(y + 58))
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22))
            if (!_pause) {
                GDSettingsDialog.box(graphics, JR.i32(x + _bounds[11]), JR.i32(y + _bounds[12]), _bounds[13], _bounds[14], 0x953a64)
                GDSettingsDialog.center(graphics, "X", JR.i32(JR.i32(x + _bounds[11]) + JR.idiv(_bounds[13], 2)), JR.i32(JR.i32(y + _bounds[12]) + JR.idiv(_bounds[14], 2)))
                if ((_categories.size() > 1)) {
                    if (true) {
                        var i = 0
                        var jfirst = true
                        while (true) {
                            if (!jfirst) {
                                i = JR.i32(i + 1)
                            }
                            jfirst = false
                            if (!((i < _categories.size()))) break
                        var left = JR.i32(JR.i32(x + _bounds[7]) + JR.imul(i, (JR.i32(_bounds[9] + _bounds[2]))))
                        GDSettingsDialog.box(graphics, left, JR.i32(y + _bounds[8]), _bounds[9], _bounds[10], ((i == _page) ? accent : 0x324763))
                        GDSettingsDialog.center(graphics, _categories.get(i), JR.i32(left + JR.idiv(_bounds[9], 2)), JR.i32(JR.i32(y + _bounds[8]) + JR.idiv(_bounds[10], 2)))
                        }
                    }
                }
                GDSettingsDialog.box(graphics, JR.i32(x + _bounds[15]), JR.i32(y + _bounds[16]), _bounds[17], _bounds[18], 0x804666)
                GDSettingsDialog.center(graphics, _resetLabel, JR.i32(JR.i32(x + _bounds[15]) + JR.idiv(_bounds[17], 2)), JR.i32(JR.i32(y + _bounds[16]) + JR.idiv(_bounds[18], 2)))
                if ((((this.count() > 0) && !this.row(_selection).description.isEmpty) && (width > 700))) {
                    graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 18))
                    GDSettingsDialog.text(graphics, this.row(_selection).description, JR.i32(JR.i32(JR.i32(x + _bounds[15]) + _bounds[17]) + 14), JR.i32(JR.i32(y + _bounds[16]) + JR.idiv(_bounds[18], 2)), 0xbbcde4)
                    graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22))
                }
            }
            var left = JR.i32(x + _bounds[3])
            var w = _bounds[5]
            var h = _bounds[6]
            if (true) {
                var i = _first
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < (this.count()).min(JR.i32(_first + this.capacity()))))) break
                var top = JR.i32(y + this.top(i))
                var middle = JR.i32(top + JR.idiv(h, 2))
                GDSettingsDialog.box(graphics, left, top, w, h, ((i == _selection) ? accent : 0x2a415e))
                if (_pause) {
                    GDSettingsDialog.center(graphics, _buttons[i], JR.i32(left + JR.idiv(w, 2)), middle)
                } else {
                    var row = this.row(i)
                    var item = row.item
                    GDSettingsDialog.text(graphics, row.caption, JR.i32(left + 16), middle, 0xffffff)
                    if ((item.kind == GDSettingsDialog.SLIDER)) {
                        var track = JR.i32(left + JR.idiv(w, 2))
                        var range = JR.i32(JR.idiv(w, 2) - 100)
                        var fill = JR.i32(JR.round(((range * ((item.value - item.low))) / JR.dmax(0.000001, (item.high - item.low)))))
                        GDSettingsDialog.box(graphics, track, JR.i32(middle - 4), range, 8, 0x101c2b)
                        if ((fill > 0)) {
                            GDSettingsDialog.box(graphics, track, JR.i32(middle - 4), fill, 8, 0x88d9ed)
                        }
                        graphics.setColor(0xffffffff)
                        graphics.fillArc(JR.i32(JR.i32(track + fill) - 8), JR.i32(middle - 8), 16, 16, 0, 360)
                        GDSettingsDialog.center(graphics, item.label(), JR.i32(JR.i32(left + w) - 51), middle)
                    } else if ((item.kind == GDSettingsDialog.TOGGLE)) {
                        GDSettingsDialog.box(graphics, JR.i32(JR.i32(left + w) - 108), JR.i32(top + 14), 90, JR.i32(h - 28), ((item.value >= 0.5) ? 0x267958 : 0x536079))
                        GDSettingsDialog.center(graphics, item.label(), JR.i32(JR.i32(left + w) - 63), middle)
                    } else {
                        GDSettingsDialog.center(graphics, JR.str("<  " + JR.str(item.label())) + "  >", JR.i32(left + JR.idiv(JR.imul(3, w), 4)), middle)
                    }
                }
                }
            }
        }.try()
        if (true) {
            graphics.setFont(original)
            graphics.setColor(color)
        }
        if (jerror0 != null) Fiber.abort(jerror0)
    }
}

import "../../../../java/util/ArrayList" for ArrayList
import "../../../../java/util/HashMap" for HashMap
import "../../../../javax/microedition/lcdui/Font" for Font
import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../org/json/me/JSONObject" for JSONObject

class GDSettingsDialog_Values is JObject {
  javaClassName { "org.allbinary.game.canvas.GDSettingsDialog_Values" }

  settings { _settings }
  settings=(value) { _settings = value }
  active { _active }
  active=(value) { _active = value }
  client { _client }
  client=(value) { _client = value }

  initZeroes_GDSettingsDialog_Values() {
    _settings = null
    _active = null
    _client = null
  }
  initFields_GDSettingsDialog_Values() {
            _settings = HashMap.new()
            _active = ""
            
  }

  construct new() {
    initZeroes_GDSettingsDialog_Values()
    super()
    initFields_GDSettingsDialog_Values()
  }
        

        bind(client) {
            _client = client
        }
        

        clear() {
            _settings.clear()
            _active = ""
        }
        

        register(state, dialog, item) {
            _active = dialog.storage
            var key = JR.str(JR.str(_active) + "/") + JR.str(item.id)
            if (_settings.containsKey(key)) {
                return _settings.get(key)
            }
            if ((dialog.save && !_active.isEmpty)) {
                var record = state.load(_active, _client, true)
                if (record.has(item.id)) {
                    var entry = record.get(item.id)
                    var number = ((entry is JSONObject) ? (entry).get("value") : entry)
                    item.assign(JR.parseDouble(JR.objectString(number)))
                }
            }
            _settings.put(key, item)
            return item
        }
        

        write(state, dialog, item) {
            _active = dialog.storage
            if ((dialog.save && !_active.isEmpty)) {
                state.storeValue(_active, state.load(_active, _client, false), item.id, item.value, _client)
            }
        }
        

        number(id) {
            var key = JR.str(JR.str(_active) + "/") + JR.str(id)
            return (_settings.containsKey(key) ? _settings.get(key).value : 0)
        }
        

        label(id) {
            var key = JR.str(JR.str(_active) + "/") + JR.str(id)
            return (_settings.containsKey(key) ? _settings.get(key).label() : "")
        }
}

class GDSettingsDialog_Item is JObject {
  javaClassName { "org.allbinary.game.canvas.GDSettingsDialog_Item" }

  kind { _kind }
  kind=(value) { _kind = value }
  id { _id }
  id=(value) { _id = value }
  low { _low }
  low=(value) { _low = value }
  high { _high }
  high=(value) { _high = value }
  step { _step }
  step=(value) { _step = value }
  initial { _initial }
  initial=(value) { _initial = value }
  choices { _choices }
  choices=(value) { _choices = value }
  suffix { _suffix }
  suffix=(value) { _suffix = value }
  value { _value }
  value=(value) { _value = value }

  initZeroes_GDSettingsDialog_Item() {
    _kind = 0
    _id = null
    _low = 0.0
    _high = 0.0
    _step = 0.0
    _initial = 0.0
    _choices = null
    _suffix = null
    _value = 0.0
  }
  initFields_GDSettingsDialog_Item() {
            
            
            
            
            
            
            
            
            
  }
        
        construct new(kind, id, low, high, step, initial, choices, suffix) {
    initZeroes_GDSettingsDialog_Item()
        super()
        initFields_GDSettingsDialog_Item()
            _kind = kind
            _id = id
            _low = low
            _high = JR.dmax(low, high)
            _step = ((step > 0) ? step : 1)
            _initial = initial
            _choices = choices
            _suffix = suffix
            this.assign(initial)
        }
        

        assign(requested) {
            var snapped = (_low + (JR.round((((requested - _low)) / _step)) * _step))
            _value = JR.dmax(_low, JR.dmin(_high, (JR.round((snapped * 1000000.0)) / 1000000.0)))
        }
        

        label() {
            if ((_kind == GDSettingsDialog.TOGGLE)) {
                return ((_value >= 0.5) ? "On" : "Off")
            }
            if (((_kind == GDSettingsDialog.CHOICE) && (_choices.count > 0))) {
                return _choices[JR.d2i(_value)].trim()
            }
            return JR.str((((_value == JR.d2l(_value)) ? JR.lstr(JR.d2l(_value)) : JR.float(_value)))) + JR.str(_suffix)
        }
}

class GDSettingsDialog_Row is JObject {
  javaClassName { "org.allbinary.game.canvas.GDSettingsDialog_Row" }

  item { _item }
  item=(value) { _item = value }
  caption { _caption }
  caption=(value) { _caption = value }
  category { _category }
  category=(value) { _category = value }
  description { _description }
  description=(value) { _description = value }

  initZeroes_GDSettingsDialog_Row() {
    _item = null
    _caption = null
    _category = null
    _description = null
  }
  initFields_GDSettingsDialog_Row() {
            
            
            
            _description = ""
  }
        
        construct new(item, caption, category) {
    initZeroes_GDSettingsDialog_Row()
        super()
        initFields_GDSettingsDialog_Row()
            _item = item
            _caption = caption
            _category = category
        }
}

