// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR

// Screen-space speech bubble with a multiline label and optional name tag. 
class GDChatBubble is JObject {
  javaClassName { "org.allbinary.game.layer.GDChatBubble" }

    static NONE {
    if (__NONE_set == null) {
      __NONE_set = true
      __NONE = GDChatBubble.new("255;255;255", "")
    }
    return __NONE
  }
  static NONE=(value) {
    __NONE_set = true
    __NONE = value
  }
  background { _background }
  background=(value) { _background = value }
  tag { _tag }
  tag=(value) { _tag = value }
  message { _message }
  message=(value) { _message = value }
  title { _title }
  title=(value) { _title = value }
  lines { _lines }
  lines=(value) { _lines = value }
  x { _x }
  x=(value) { _x = value }
  y { _y }
  y=(value) { _y = value }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }
  style { _style }
  style=(value) { _style = value }
  nameStyle { _nameStyle }
  nameStyle=(value) { _nameStyle = value }
  nameLayers { _nameLayers }
  nameLayers=(value) { _nameLayers = value }
  pixels { _pixels }
  pixels=(value) { _pixels = value }
  heading { _heading }
  heading=(value) { _heading = value }

  initZeroes_GDChatBubble() {
    _background = 0
    _tag = 0
    _message = null
    _title = null
    _lines = null
    _x = 0
    _y = 0
    _width = 0
    _height = 0
    _style = null
    _nameStyle = null
    _nameLayers = null
    _pixels = null
    _heading = null
  }
  initFields_GDChatBubble() {
        
        
        _message = ""
        _title = ""
        _lines = List.filled(0, null)
        
        
        
        
        _style = GDRichText.new()
        _nameStyle = GDRichText.new()
        _nameLayers = List.filled(0, null)
        _pixels = List.filled(0, 0)
        _heading = List.filled(0, 0)
  }
    
    construct new(background, tag) {
    initZeroes_GDChatBubble()
        super()
        initFields_GDChatBubble()
        _background = GDRichText.rgb(background)
        _tag = (tag.isEmpty ? _background : GDRichText.rgb(tag))
    }
    

    update(x, y, message, title) {
        _x = x
        _y = y
        _title = title
        if (!JR.objectEquals(_message, message)) {
            _message = message
            _lines = JR.split(message, "\n", -1)
        }
    }
    

    nameLayer(layer) {
        if (((_nameLayers.count == 0) || (_nameLayers[0] != layer))) {
            _nameLayers = [layer]
        }
    }
    

    paint(graphics, layer) {
        _style.size = ((_lines.count > 4) ? 16 : 20)
        _style.color = 0
        var w = (100).max(JR.i32(layer.gdObject.width + 48))
        var h = (60).max(JR.i32(layer.gdObject.height + 36))
        var px = JR.i32(_x - 32)
        var py = JR.i32(JR.i32(_y - 24) - h)
        if (((w != _width) || (h != _height))) {
            _width = w
            _height = h
            _pixels = List.filled(JR.imul(w, (JR.i32(h + 24))), 0)
            if (true) {
                var row = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        row = JR.i32(row + 1)
                    }
                    jfirst = false
                    if (!((row < JR.i32(h + 24)))) break
                var radius = (0).max(JR.i32(10 - (row).min(JR.i32(JR.i32(h - 1) - row))))
                var inset = ((row < h) ? JR.i32(10 - JR.d2i((JR.i32(100 - JR.imul(radius, radius))).sqrt)) : 0)
                var start = ((row < h) ? inset : 32)
                var end = ((row < h) ? JR.i32(w - inset) : JR.i32(JR.i32(JR.i32(32 + h) + 24) - row))
                if (true) {
                    var col = start
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            col = JR.i32(col + 1)
                        }
                        jfirst = false
                        if (!((col < end))) break
                    _pixels[JR.i32(JR.imul(row, w) + col)] = JR.or(0xff000000, _background)
                    }
                }
                }
            }
        }
        graphics.drawRGB(_pixels, 0, w, px, py, w, JR.i32(h + 24), true)
        if (!_title.isEmpty) {
            var labelWidth = JR.i32(15 + JR.imul(JR.length(_title), 10))
            if ((_heading.count != JR.imul(labelWidth, 24))) {
                _heading = List.filled(JR.imul(labelWidth, 24), 0)
                if (true) {
                    var i = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            i = JR.i32(i + 1)
                        }
                        jfirst = false
                        if (!((i < _heading.count))) break
                    _heading[i] = JR.or(0xff000000, _tag)
                    }
                }
            }
            graphics.drawRGB(_heading, 0, labelWidth, JR.i32(px - 3), JR.i32(py - 15), labelWidth, 24, true)
            if ((_nameLayers.count != 0)) {
                _nameStyle.size = 15
                _nameStyle.color = 0xffffff
                _nameStyle.paint(graphics, _nameLayers[0], JR.i32(px + 4), JR.i32(py - 12))
            }
        }
        if (!_style.paint(graphics, layer, JR.i32(px + 24), JR.i32(py + 18))) {
            this.fallback(graphics)
        }
    }
    

    fallback(graphics) {
        var font = graphics.getFont()
        var row = font.getHeight()
        var longest = font.stringWidth(_title)
        for (line in JR.iterable(_lines)) {
            longest = (longest).max(font.stringWidth(line))
        }
        var left = JR.i32(_x - 32)
        var top = JR.i32(JR.i32(_y - 24) - _height)
        var previous = graphics.getColor()
        graphics.setColor(_background)
        graphics.fillRoundRect(left, top, JR.i32(longest + 48), JR.i32(JR.imul(row, _lines.count) + 36), 20, 20)
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < 25))) break
            graphics.drawLine(_x, JR.i32(_y - index), JR.i32(_x + index), JR.i32(_y - index))
            }
        }
        graphics.setColor(0)
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < _lines.count))) break
            graphics.drawString(_lines[index], JR.i32(left + 24), JR.i32(JR.i32(top + 18) + JR.imul(index, row)), JR.or(Graphics.LEFT, Graphics.TOP))
            }
        }
        if (!_title.isEmpty) {
            graphics.setColor(_tag)
            graphics.fillRoundRect(JR.i32(left - 3), JR.i32(top - JR.idiv(row, 2)), JR.i32(font.stringWidth(_title) + 16), JR.i32(row + 6), 10, 10)
            graphics.setColor(0xffffff)
            graphics.drawString(_title, JR.i32(left + 4), JR.i32(JR.i32(top - JR.idiv(row, 2)) + 3), JR.or(Graphics.LEFT, Graphics.TOP))
        }
        graphics.setColor(previous)
    }
}

import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "./GDRichText" for GDRichText

