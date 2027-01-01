// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception

// An in-memory inventory and dialog for game tokens, with no payment or network API. 
class GDShopDialog is JObject {
  javaClassName { "org.allbinary.game.canvas.GDShopDialog" }

    static EMPTY {
    if (__EMPTY_set == null) {
      __EMPTY_set = true
      __EMPTY = GDShopDialog.new("", false, false, List.filled(0, 0))
    }
    return __EMPTY
  }
  static EMPTY=(value) {
    __EMPTY_set = true
    __EMPTY = value
  }
  items { _items }
  items=(value) { _items = value }
  groups { _groups }
  groups=(value) { _groups = value }
  byId { _byId }
  byId=(value) { _byId = value }
  equipped { _equipped }
  equipped=(value) { _equipped = value }
  balances { _balances }
  balances=(value) { _balances = value }
  icons { _icons }
  icons=(value) { _icons = value }
  bounds { _bounds }
  bounds=(value) { _bounds = value }
  title { _title }
  title=(value) { _title = value }
  counter { _counter }
  counter=(value) { _counter = value }
  autoEquip { _autoEquip }
  autoEquip=(value) { _autoEquip = value }
  page { _page }
  page=(value) { _page = value }
  offset { _offset }
  offset=(value) { _offset = value }
  amount { _amount }
  amount=(value) { _amount = value }
  last { _last }
  last=(value) { _last = value }
  closed { _closed }
  closed=(value) { _closed = value }
  bought { _bought }
  bought=(value) { _bought = value }
  failure { _failure }
  failure=(value) { _failure = value }

  initZeroes_GDShopDialog() {
    _items = null
    _groups = null
    _byId = null
    _equipped = null
    _balances = null
    _icons = null
    _bounds = null
    _title = null
    _counter = false
    _autoEquip = false
    _page = 0
    _offset = 0
    _amount = 0
    _last = 0
    _closed = 0
    _bought = null
    _failure = null
  }
  initFields_GDShopDialog() {
        _items = ArrayList.new()
        _groups = ArrayList.new()
        _byId = HashMap.new()
        _equipped = HashMap.new()
        _balances = HashMap.new()
        _icons = HashMap.new()
        
        
        
        
        
        
        
        _last = -1
        _closed = -1
        _bought = ""
        _failure = ""
  }
    
    construct new(title, counter, autoEquip, bounds) {
    initZeroes_GDShopDialog()
        super()
        initFields_GDShopDialog()
        _title = title
        _counter = counter
        _autoEquip = autoEquip
        _bounds = bounds
    }
    

    icon(key, texture) {
        _icons.put(key, texture)
    }
    

    money(currency) {
        return _balances.getOrDefault(currency, 0)
    }
    

    amount() {
        return _amount
    }
    

    count() {
        return _items.size()
    }
    

    level(id) {
        return (_byId.containsKey(id) ? _byId.get(id).level : 0)
    }
    

    image(id) {
        return (_byId.containsKey(id) ? _byId.get(id).icon : "")
    }
    

    equipped(group) {
        return _equipped.getOrDefault(group, "")
    }
    

    failure() {
        return _failure
    }
    

    bought() {
        return _bought
    }
    

    closed(frame) {
        return (_closed == frame)
    }
    

    known(id) {
        return _byId.containsKey(id)
    }
    

    item(id) {
        return _byId.get(id)
    }
    

    money(currency, total) {
        _balances.put(currency, (0).max(total))
    }
    

    amount(total) {
        _amount = (0).max(total)
    }
    

    reset(layer) {
        _items.clear()
        _groups.clear()
        _byId.clear()
        _equipped.clear()
        _balances.clear()
        _amount = 0
        _closed = -1
        _last = -1
        _bought = ""
        _failure = ""
        layer.setVisible(_counter)
    }
    

    add(id, title, description, price, icon, category) {
        if ((id.isEmpty || _byId.containsKey(id))) {
            return
        }
        var item = GDShopDialog_Item.new(id, title, description, price, icon, category)
        _items.add(item)
        _byId.put(id, item)
        if (!_groups.contains(category)) {
            _groups.add(category)
        }
    }
    

    equip(item) {
        if ((item.equip && (item.level > 0))) {
            _equipped.put(item.category, item.id)
        }
    }
    

    save() {
        var data = JSONObject.new()
        for (item in JR.iterable(_items)) {
            if ((item.level <= 0)) {
                continue
            }
            var state = JSONObject.new()
            state.put("level", item.level)
            state.put("equipped", JR.objectEquals(item.id, this.equipped(item.category)))
            data.put(item.id, state)
        }
        return JR.objectString(data)
    }
    

    load(saved) {
        if (saved.isEmpty) {
            return
        }
        var data = JSONObject.new(saved)
        for (item in JR.iterable(_items)) {
            if (!data.has(item.id)) {
                continue
            }
            var fields = data.getJSONObject(item.id)
            item.level = (0).max(fields.getInt("level"))
            if (fields.getBoolean("equipped")) {
                this.equip(item)
            }
        }
    }
    

    open(layer, frame) {
        _page = 0
        _offset = 0
        _bought = ""
        _failure = ""
        _last = frame
        _closed = -1
        layer.setVisible(true)
    }
    

    spendTokens(item) {
        if (item.locked) {
            _failure = "Locked"
            return
        }
        if (item.maxed()) {
            if (item.equip) {
                this.equip(item)
            } else {
                _failure = "MaxLevel"
            }
            return
        }
        var funds = this.money(item.currency)
        var price = item.price()
        if ((funds < price)) {
            _failure = "NotEnoughMoney"
            return
        }
        this.money(item.currency, JR.i32(funds - price))
        item.level = JR.i32(item.level + 1)
        if (_autoEquip) {
            this.equip(item)
        }
        _bought = item.id
    }
    

    current(item) {
        return (_groups.isEmpty() || JR.objectEquals(_groups.get(_page), item.category))
    }
    

    columns() {
        return (1).max(_bounds[2])
    }
    

    rowHeight() {
        return ((this.columns() > 1) ? (_bounds[8]).min(JR.idiv((JR.i32(_bounds[20] - _bounds[3])), 2)) : _bounds[8])
    }
    

    capacity() {
        return JR.imul(this.columns(), (1).max(JR.idiv((JR.i32(_bounds[20] + _bounds[3])), (JR.i32(this.rowHeight() + _bounds[3])))))
    }
    

    left(index) {
        return JR.i32(_bounds[5] + JR.imul(JR.irem(index, this.columns()), (JR.i32(_bounds[7] + _bounds[4]))))
    }
    

    top(index) {
        return JR.i32(_bounds[6] + JR.imul(JR.idiv(index, this.columns()), (JR.i32(this.rowHeight() + _bounds[3]))))
    }
    

    visibleCount() {
        var size = 0
        for (item in JR.iterable(_items)) {
            if (this.current(item)) {
                size = JR.i32(size + 1)
            }
        }
        return size
    }
    

    input(state, layer) {
        if ((_counter || (_last == state.frameIndex()))) {
            return
        }
        _last = state.frameIndex()
        _bought = ""
        _failure = ""
        if (!layer.isVisible()) {
            return
        }
        var x = state.dialogCoordinate(layer, true)
        var y = state.dialogCoordinate(layer, false)
        if ((state.justPressed("Escape") || (((((x >= _bounds[13]) && (x < JR.i32(_bounds[13] + _bounds[15]))) && (y >= _bounds[14])) && (y < JR.i32(_bounds[14] + _bounds[16])))))) {
            _closed = _last
            layer.setVisible(false)
            return
        }
        if (((((_groups.size() > 1) && (x >= _bounds[9])) && (y >= _bounds[10])) && (y < JR.i32(_bounds[10] + _bounds[12])))) {
            var tab = JR.idiv((JR.i32(x - _bounds[9])), (JR.i32(_bounds[11] + _bounds[4])))
            if ((tab < _groups.size())) {
                _page = tab
                _offset = 0
            }
            return
        }
        var size = this.visibleCount()
        if ((size > this.capacity())) {
            var edge = (((x >= JR.i32(_bounds[0] - 66)) && (x < _bounds[0])) && (y >= _bounds[6]))
            if ((state.justPressed("Up") || ((edge && (y < JR.idiv(_bounds[1], 2)))))) {
                _offset = (0).max(JR.i32(_offset - this.columns()))
                return
            }
            if ((state.justPressed("Down") || edge)) {
                if ((JR.i32(_offset + this.capacity()) < size)) {
                    _offset = JR.i32(_offset + this.columns())
                }
                return
            }
        }
        if (((x < 0) || (y < 0))) {
            return
        }
        var available = 0
        for (item in JR.iterable(_items)) {
            if (!this.current(item)) {
                continue
            }
            var index = JR.i32(Fn.new {
var jold = available
available = JR.i32(jold + 1)
return jold
}.call() - _offset)
            if ((index < 0)) {
                continue
            }
            if ((index >= this.capacity())) {
                break
            }
            var left = this.left(index)
            var top = this.top(index)
            if (((((x >= left) && (x < JR.i32(left + _bounds[7]))) && (y >= top)) && (y < JR.i32(top + this.rowHeight())))) {
                this.spendTokens(item)
                return
            }
        }
    }
    

    glyph(g, key, x, y, size) {
        if (_icons.containsKey(key)) {
            _icons.get(key)[0].draw(g, x, y, 0, size, size)
        }
    }
    

    paintRow(g, item, left, top) {
        var w = _bounds[7]
        var h = this.rowHeight()
        GDSettingsDialog.box(g, left, top, w, h, (item.locked ? 0x503b54 : 0x283f5e))
        var state = (item.locked ? item.lockReason : (item.maxed() ? ((JR.objectEquals(item.id, this.equipped(item.category)) ? "Equipped" : (item.equip ? "Equip" : "Owned"))) : JR.str(JR.str(item.price()) + " ") + JR.str(item.currency)))
        if ((this.columns() == 1)) {
            this.glyph(g, item.icon, JR.i32(left + 14), JR.i32(top + JR.idiv((JR.i32(h - 54)), 2)), 54)
            GDSettingsDialog.text(g, JR.str(item.title) + JR.str((((item.max > 1) ? JR.str(JR.str("   " + JR.str(item.level)) + "/") + JR.str(item.max) : ""))), JR.i32(left + 86), JR.i32(top + JR.idiv(h, 3)), 0xffffff)
            GDSettingsDialog.text(g, item.description, JR.i32(left + 86), JR.i32(top + JR.idiv(JR.imul(2, h), 3)), 0x99c4ef)
            GDSettingsDialog.box(g, JR.i32(JR.i32(left + w) - 177), JR.i32(top + 16), 158, JR.i32(h - 32), (item.locked ? 0x7e4863 : 0x1b7260))
            GDSettingsDialog.center(g, state, JR.i32(JR.i32(left + w) - 98), JR.i32(top + JR.idiv(h, 2)))
        } else {
            var center = JR.i32(left + JR.idiv(w, 2))
            this.glyph(g, item.icon, JR.i32(center - 40), JR.i32(top + 22), 80)
            GDSettingsDialog.center(g, item.title, center, JR.i32(top + 122))
            GDSettingsDialog.box(g, JR.i32(left + 8), JR.i32(JR.i32(top + h) - 63), JR.i32(w - 16), 50, 0x1b7260)
            GDSettingsDialog.center(g, state, center, JR.i32(JR.i32(top + h) - 38))
        }
    }
    

    static paintNotice(g, x, y, message) {
        var font = g.getFont()
        var color = g.getColor()
        var jerror0 = Fiber.new {
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 26))
            var w = JR.i32(g.getFont().stringWidth(message) + 22)
            GDSettingsDialog.box(g, JR.i32(x - JR.idiv(w, 2)), JR.i32(y - 20), w, 40, 0x18354e)
            GDSettingsDialog.center(g, message, x, y)
        }.try()
        if (true) {
            g.setFont(font)
            g.setColor(color)
        }
        if (jerror0 != null) Fiber.abort(jerror0)
    }
    

    paint(g, x, y) {
        var original = g.getFont()
        var color = g.getColor()
        var width = _bounds[0]
        var height = _bounds[1]
        var jerror1 = Fiber.new {
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22))
            if (_counter) {
                GDSettingsDialog.box(g, JR.i32(x + 5), JR.i32(y + 5), JR.i32(width - 10), JR.i32(height - 10), 0x162944)
                this.glyph(g, _title, JR.i32(x + 13), JR.i32(y + 7), 32)
                GDSettingsDialog.text(g, JR.str(_amount), JR.i32(x + 51), JR.i32(y + JR.idiv(height, 2)), 0xffffff)
                return JR.methodReturn(null)
            }
            GDSettingsDialog.box(g, JR.i32(x + 15), JR.i32(y + 15), JR.i32(width - 30), JR.i32(height - 30), 0x18263a)
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 30))
            GDSettingsDialog.text(g, _title, JR.i32(x + _bounds[5]), JR.i32(y + 64), 0xffffff)
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22))
            GDSettingsDialog.text(g, JR.str(JR.str("Coins " + JR.str(this.money("Coins"))) + "     Gems ") + JR.str(this.money("Gems")), JR.i32(x + JR.idiv(width, 2)), JR.i32(y + 64), 0xfadb77)
            GDSettingsDialog.box(g, JR.i32(x + _bounds[13]), JR.i32(y + _bounds[14]), _bounds[15], _bounds[16], 0x9b4564)
            GDSettingsDialog.center(g, "X", JR.i32(JR.i32(x + _bounds[13]) + JR.idiv(_bounds[15], 2)), JR.i32(JR.i32(y + _bounds[14]) + JR.idiv(_bounds[16], 2)))
            if ((_groups.size() > 1)) {
                if (true) {
                    var i = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            i = JR.i32(i + 1)
                        }
                        jfirst = false
                        if (!((i < _groups.size()))) break
                    var tab = JR.i32(JR.i32(x + _bounds[9]) + JR.imul(i, (JR.i32(_bounds[11] + _bounds[4]))))
                    GDSettingsDialog.box(g, tab, JR.i32(y + _bounds[10]), _bounds[11], _bounds[12], ((_page == i) ? 0x3574aa : 0x324763))
                    GDSettingsDialog.center(g, _groups.get(i), JR.i32(tab + JR.idiv(_bounds[11], 2)), JR.i32(JR.i32(y + _bounds[10]) + JR.idiv(_bounds[12], 2)))
                    }
                }
            }
            var available = 0
            for (item in JR.iterable(_items)) {
                if (!this.current(item)) {
                    continue
                }
                var index = JR.i32(Fn.new {
var jold = available
available = JR.i32(jold + 1)
return jold
}.call() - _offset)
                if ((index < 0)) {
                    continue
                }
                if ((index >= this.capacity())) {
                    break
                }
                this.paintRow(g, item, JR.i32(x + this.left(index)), JR.i32(y + this.top(index)))
            }
            var count = this.visibleCount()
            if ((count > this.capacity())) {
                var edge = JR.i32(JR.i32(x + width) - 61)
                GDSettingsDialog.box(g, edge, JR.i32(y + _bounds[6]), 39, 50, 0x316eaf)
                GDSettingsDialog.center(g, "^", JR.i32(edge + 20), JR.i32(JR.i32(y + _bounds[6]) + 25))
                GDSettingsDialog.box(g, edge, JR.i32(JR.i32(y + height) - 89), 39, 50, 0x316eaf)
                GDSettingsDialog.center(g, "v", JR.i32(edge + 20), JR.i32(JR.i32(y + height) - 64))
                GDSettingsDialog.text(g, JR.str(JR.str(JR.str(JR.str((JR.i32(_offset + 1))) + " - ") + JR.str((count).min(JR.i32(_offset + this.capacity())))) + " / ") + JR.str(count), JR.i32(x + _bounds[5]), JR.i32(y + 139), 0xb5deff)
            }
        }.try()
        if (true) {
            g.setFont(original)
            g.setColor(color)
        }
        if (jerror1 != null && !JR.isMethodReturn(jerror1)) Fiber.abort(jerror1)
        if (JR.isMethodReturn(jerror1)) return jerror1.value
    }
}

import "../../../../java/util/ArrayList" for ArrayList
import "../../../../java/util/HashMap" for HashMap
import "../../../../javax/microedition/lcdui/Font" for Font
import "../../../../org/json/me/JSONObject" for JSONObject
import "../../../../java/lang/Integer" for Integer
import "./GDSettingsDialog" for GDSettingsDialog

class GDShopDialog_Item is JObject {
  javaClassName { "org.allbinary.game.canvas.GDShopDialog_Item" }

  id { _id }
  id=(value) { _id = value }
  title { _title }
  title=(value) { _title = value }
  description { _description }
  description=(value) { _description = value }
  icon { _icon }
  icon=(value) { _icon = value }
  category { _category }
  category=(value) { _category = value }
  base { _base }
  base=(value) { _base = value }
  currency { _currency }
  currency=(value) { _currency = value }
  lockReason { _lockReason }
  lockReason=(value) { _lockReason = value }
  multiplier { _multiplier }
  multiplier=(value) { _multiplier = value }
  level { _level }
  level=(value) { _level = value }
  max { _max }
  max=(value) { _max = value }
  equip { _equip }
  equip=(value) { _equip = value }
  locked { _locked }
  locked=(value) { _locked = value }

  initZeroes_GDShopDialog_Item() {
    _id = null
    _title = null
    _description = null
    _icon = null
    _category = null
    _base = 0
    _currency = null
    _lockReason = null
    _multiplier = 0.0
    _level = 0
    _max = 0
    _equip = false
    _locked = false
  }
  initFields_GDShopDialog_Item() {
            
            
            
            
            
            
            _currency = "Coins"
            _lockReason = ""
            _multiplier = 1
            
            _max = 1
            
            
  }
        
        construct new(id, title, description, price, icon, category) {
    initZeroes_GDShopDialog_Item()
        super()
        initFields_GDShopDialog_Item()
            _id = id
            _title = title
            _description = description
            _base = (0).max(price)
            _icon = icon
            _category = category
        }
        

        price() {
            return JR.i32((Integer.MAX_VALUE).min(JR.round((_base * (_multiplier).pow(_level)))))
        }
        

        maxed() {
            return ((_max > 0) && (_level >= _max))
        }
}

