// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception

// CharacterSelector carousel. The selected item is distinct from the currently focused card. 
class GDCharacterSelector is JObject {
  javaClassName { "org.allbinary.game.canvas.GDCharacterSelector" }

    static EMPTY {
    if (__EMPTY_set == null) {
      __EMPTY_set = true
      __EMPTY = GDCharacterSelector.new(List.filled(0, null), List.filled(0, 0), List.filled(0, null))
    }
    return __EMPTY
  }
  static EMPTY=(value) {
    __EMPTY_set = true
    __EMPTY = value
  }
  cards { _cards }
  cards=(value) { _cards = value }
  labels { _labels }
  labels=(value) { _labels = value }
  bounds { _bounds }
  bounds=(value) { _bounds = value }
  animations { _animations }
  animations=(value) { _animations = value }
  focused { _focused }
  focused=(value) { _focused = value }
  selected { _selected }
  selected=(value) { _selected = value }
  lockedChoice { _lockedChoice }
  lockedChoice=(value) { _lockedChoice = value }
  selectedFrame { _selectedFrame }
  selectedFrame=(value) { _selectedFrame = value }
  lockedFrame { _lockedFrame }
  lockedFrame=(value) { _lockedFrame = value }
  inputFrame { _inputFrame }
  inputFrame=(value) { _inputFrame = value }

  initZeroes_GDCharacterSelector() {
    _cards = null
    _labels = null
    _bounds = null
    _animations = null
    _focused = 0
    _selected = null
    _lockedChoice = null
    _selectedFrame = 0
    _lockedFrame = 0
    _inputFrame = 0
  }
  initFields_GDCharacterSelector() {
        _cards = ArrayList.new()
        
        
        
        
        _selected = ""
        _lockedChoice = ""
        _selectedFrame = -1
        _lockedFrame = -1
        _inputFrame = -1
  }
    
    construct new(labels, bounds, animations) {
    initZeroes_GDCharacterSelector()
        super()
        initFields_GDCharacterSelector()
        _labels = labels
        _bounds = bounds
        _animations = animations
    }
    

    reset() {
        _cards.clear()
        _focused = 0
        _selected = ""
        _lockedChoice = ""
        _selectedFrame = -1
        _lockedFrame = -1
        _inputFrame = -1
    }
    

    find(id) {
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < _cards.size()))) break
            if (JR.objectEquals(id, _cards.get(index).id)) {
                return index
            }
            }
        }
        return -1
    }
    

    add(state, card) {
        for (frames in JR.iterable(_animations)) {
            if (((frames.count > 1) && JR.objectEquals(frames[0], card.animation))) {
                card.images = List.filled(JR.i32(frames.count - 1), null)
                if (true) {
                    var i = 1
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            i = JR.i32(i + 1)
                        }
                        jfirst = false
                        if (!((i < frames.count))) break
                    card.images[JR.i32(i - 1)] = state.worldImage(frames[i])[0]
                    }
                }
                break
            }
        }
        var index = this.find(card.id)
        if ((index < 0)) {
            _cards.add(card)
        } else {
            _cards.set(index, card)
        }
    }
    

    confirm(card, frame) {
        if (card.locked) {
            _lockedChoice = card.id
            _lockedFrame = frame
        } else {
            _selected = card.id
            _selectedFrame = frame
        }
    }
    

    input(state, layer) {
        var frame = state.frameIndex()
        if ((((_inputFrame == frame) || _cards.isEmpty()) || !layer.isVisible())) {
            return
        }
        _inputFrame = frame
        var hit = state.titleHit(layer, _bounds)
        if ((((hit == 0) || state.justPressed("Left")) || state.justPressed("a"))) {
            _focused = JR.irem((JR.i32(JR.i32(_focused + _cards.size()) - 1)), _cards.size())
        } else if ((((hit == 1) || state.justPressed("Right")) || state.justPressed("d"))) {
            _focused = JR.irem((JR.i32(_focused + 1)), _cards.size())
        }
        if (((((hit == 2) || state.justPressed("Return")) || state.justPressed("Space")) || state.justPressed("NumpadReturn"))) {
            this.confirm(_cards.get(_focused), frame)
        }
    }
    

    process(data, layer, operation) {
        var frame = data.state.frameIndex()
        if ((JR.objectEquals("WasItemSelected", operation) || JR.objectEquals("WasLockedItemChosen", operation))) {
            this.input(data.state, layer)
            return (JR.objectEquals("WasItemSelected", operation) ? (_selectedFrame == frame) : (_lockedFrame == frame))
        }
        var id = data.text(data.p(1))
        if (JR.objectEquals("AddItem", operation)) {
            this.add(data.state, GDCharacterSelector_Card.new(id, data.text(data.p(2)), data.text(data.p(3)), data.text(data.p(4))))
            return true
        }
        var index = this.find(id)
        if ((index < 0)) {
            return false
        }
        var card = _cards.get(index)
        var jswitch0 = operation
        if (jswitch0 == "SetItemStats") {
                if (true) {
                    var i = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            i = JR.i32(i + 1)
                        }
                        jfirst = false
                        if (!((i < card.stats.count))) break
                    card.stats[i] = (0).max((100).min(JR.i32(JR.round(data.n(JR.i32(i + 2))))))
                    }
                }
                
        } else if (jswitch0 == "LockItem") {
                card.locked = (JR.equalsIgnoreCase("yes", data.p(2)) || JR.equalsIgnoreCase("true", data.p(2)))
                card.price = JR.d2i(data.n(3))
                
        } else if (jswitch0 == "SelectItem") {
                _selected = id
                _focused = index
                
        } else if (jswitch0 == "FocusItem") {
                _focused = index
                
        } else if (jswitch0 == "ChooseItem") {
                this.confirm(card, frame)
                
        } else if (jswitch0 == "IsItemLocked") {
                return card.locked
        } else {
                return false
        }
        return true
    }
    

    selected() {
        return _selected
    }
    

    lockedChoice() {
        return _lockedChoice
    }
    

    focused() {
        return (_cards.isEmpty() ? "" : _cards.get(_focused).id)
    }
    

    static button(g, bounds, index, x, y, label) {
        var start = JR.i32(2 + JR.imul(index, 4))
        var left = JR.i32(x + bounds[start])
        var top = JR.i32(y + bounds[JR.i32(start + 1)])
        var width = bounds[JR.i32(start + 2)]
        var height = bounds[JR.i32(start + 3)]
        GDSettingsDialog.box(g, left, top, width, height, 0x3967a0)
        GDSettingsDialog.center(g, label, JR.i32(left + JR.idiv(width, 2)), JR.i32(top + JR.idiv(height, 2)))
    }
    

    paint(g, x, y) {
        if (_cards.isEmpty()) {
            return
        }
        var original = g.getFont()
        var color = g.getColor()
        var jerror0 = Fiber.new {
            var center = JR.i32(x + JR.idiv(_bounds[0], 2))
            GDSettingsDialog.box(g, x, y, _bounds[0], _bounds[1], 0x14263e)
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 32))
            GDSettingsDialog.center(g, _labels[0], center, JR.i32(y + 66))
            if (true) {
                var delta = -1
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        delta = JR.i32(delta + 1)
                    }
                    jfirst = false
                    if (!((delta <= 1))) break
                if ((JR.i32((delta).abs) >= _cards.size())) {
                    continue
                }
                var card = _cards.get(JR.floorMod(JR.i32(_focused + delta), _cards.size()))
                var mid = JR.i32(center + JR.imul(delta, 258))
                var top = JR.i32(JR.i32(y + 128) + JR.imul(28, JR.i32((delta).abs)))
                var width = ((delta == 0) ? 268 : 190)
                var height = ((delta == 0) ? 362 : 304)
                GDSettingsDialog.box(g, JR.i32(JR.i32(mid - JR.idiv(width, 2)) - 3), JR.i32(top - 3), JR.i32(width + 6), JR.i32(height + 6), ((delta == 0) ? 0xe9c064 : 0x344869))
                GDSettingsDialog.box(g, JR.i32(mid - JR.idiv(width, 2)), top, width, height, 0x223957)
                if ((card.images.count > 0)) {
                    var image = card.images[JR.i32((JR.lrem((JR.ldiv(JR.currentTimeMillis(), 120)), card.images.count)))]
                    var size = ((delta == 0) ? 128 : 92)
                    var imageWidth = image.getSource().getWidth()
                    var imageHeight = image.getSource().getHeight()
                    var largest = (1).max((imageWidth).max(imageHeight))
                    var w = JR.idiv(JR.imul(imageWidth, size), largest)
                    var h = JR.idiv(JR.imul(imageHeight, size), largest)
                    image.draw(g, JR.i32(mid - JR.idiv(w, 2)), JR.i32(JR.i32(top + 20) + JR.idiv((JR.i32(size - h)), 2)), 0, w, h)
                }
                g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 21))
                GDSettingsDialog.center(g, card.name, mid, JR.i32(JR.i32(top + height) - 176))
                g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 15))
                GDSettingsDialog.center(g, card.description, mid, JR.i32(JR.i32(top + height) - 148))
                if (true) {
                    var i = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            i = JR.i32(i + 1)
                        }
                        jfirst = false
                        if (!((i < card.stats.count))) break
                    var row = JR.i32(JR.i32(JR.i32(top + height) - 112) + JR.imul(27, i))
                    var start = JR.i32(JR.i32(mid - JR.idiv(width, 2)) + 82)
                    GDSettingsDialog.center(g, _labels[JR.i32(i + 1)], JR.i32(JR.i32(mid - JR.idiv(width, 2)) + 44), row)
                    GDSettingsDialog.box(g, start, JR.i32(row - 5), JR.i32(width - 100), 10, 0x14263e)
                    GDSettingsDialog.box(g, start, JR.i32(row - 5), (((JR.i32(width - 100)) * card.stats[i]) / 100), 10, 0x50d6bc)
                    }
                }
                if ((card.locked || JR.objectEquals(_selected, card.id))) {
                    GDSettingsDialog.center(g, (card.locked ? JR.str(JR.str(_labels[6]) + " ") + JR.str(card.price) : _labels[5]), mid, JR.i32(JR.i32(top + height) - 24))
                }
                }
            }
            g.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 23))
            GDCharacterSelector.button(g, _bounds, 0, x, y, "<")
            GDCharacterSelector.button(g, _bounds, 1, x, y, ">")
            GDCharacterSelector.button(g, _bounds, 2, x, y, (_cards.get(_focused).locked ? _labels[6] : _labels[4]))
        }.try()
        if (true) {
            g.setFont(original)
            g.setColor(color)
        }
        if (jerror0 != null) Fiber.abort(jerror0)
    }
}

import "../../../../java/util/ArrayList" for ArrayList
import "../../../../javax/microedition/lcdui/Font" for Font
import "./GDSettingsDialog" for GDSettingsDialog

class GDCharacterSelector_Card is JObject {
  javaClassName { "org.allbinary.game.canvas.GDCharacterSelector_Card" }

  id { _id }
  id=(value) { _id = value }
  name { _name }
  name=(value) { _name = value }
  description { _description }
  description=(value) { _description = value }
  animation { _animation }
  animation=(value) { _animation = value }
  stats { _stats }
  stats=(value) { _stats = value }
  images { _images }
  images=(value) { _images = value }
  locked { _locked }
  locked=(value) { _locked = value }
  price { _price }
  price=(value) { _price = value }

  initZeroes_GDCharacterSelector_Card() {
    _id = null
    _name = null
    _description = null
    _animation = null
    _stats = null
    _images = null
    _locked = false
    _price = 0
  }
  initFields_GDCharacterSelector_Card() {
            
            
            
            
            _stats = List.filled(3, 0)
            _images = List.filled(0, null)
            
            
  }
        
        construct new(id, name, description, animation) {
    initZeroes_GDCharacterSelector_Card()
        super()
        initFields_GDCharacterSelector_Card()
            _id = id
            _name = name
            _description = description
            _animation = animation
        }
}

