// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, IllegalArgumentException

// Text properties used by BBText and label-effect events. 
class GDRichText is JObject {
  javaClassName { "org.allbinary.game.layer.GDRichText" }

    static NONE {
    if (__NONE_set == null) {
      __NONE_set = true
      __NONE = GDRichText.new()
    }
    return __NONE
  }
  static NONE=(value) {
    __NONE_set = true
    __NONE = value
  }
    static renderer {
    if (__renderer_set == null) {
      __renderer_set = true
      __renderer = GDRichText_Renderer.new()
    }
    return __renderer
  }
  static renderer=(value) {
    __renderer_set = true
    __renderer = value
  }
  markup { _markup }
  markup=(value) { _markup = value }
  family { _family }
  family=(value) { _family = value }
  align { _align }
  align=(value) { _align = value }
  size { _size }
  size=(value) { _size = value }
  fontScale { _fontScale }
  fontScale=(value) { _fontScale = value }
  fontPixels { _fontPixels }
  fontPixels=(value) { _fontPixels = value }
  naturalWrap { _naturalWrap }
  naturalWrap=(value) { _naturalWrap = value }
  wrap { _wrap }
  wrap=(value) { _wrap = value }
  color { _color }
  color=(value) { _color = value }
  outline { _outline }
  outline=(value) { _outline = value }
  outlineWidth { _outlineWidth }
  outlineWidth=(value) { _outlineWidth = value }
  shadow { _shadow }
  shadow=(value) { _shadow = value }
  shadowColor { _shadowColor }
  shadowColor=(value) { _shadowColor = value }
  distance { _distance }
  distance=(value) { _distance = value }
  direction { _direction }
  direction=(value) { _direction = value }
  drawnLines { _drawnLines }
  drawnLines=(value) { _drawnLines = value }
  drawnStyles { _drawnStyles }
  drawnStyles=(value) { _drawnStyles = value }

  initZeroes_GDRichText() {
    _markup = false
    _family = null
    _align = null
    _size = 0
    _fontScale = 0.0
    _fontPixels = 0.0
    _naturalWrap = 0.0
    _wrap = 0
    _color = 0
    _outline = 0
    _outlineWidth = 0
    _shadow = false
    _shadowColor = 0
    _distance = 0
    _direction = 0.0
    _drawnLines = 0
    _drawnStyles = 0
  }
  initFields_GDRichText() {
        
        _family = "Arial"
        _align = "left"
        _size = 24
        _fontScale = 1
        _fontPixels = 24
        
        
        _color = 0xffffff
        
        
        
        
        
        
        
        
  }

  construct new() {
    initZeroes_GDRichText()
    super()
    initFields_GDRichText()
  }
    

    static install(renderer) {
        GDRichText.renderer = renderer
    }
    

    refreshDimensions() {
        _size = (1).max(JR.i32(JR.round((_fontPixels * _fontScale))))
        _wrap = (0).max(JR.i32(JR.round((_naturalWrap * _fontScale))))
    }
    

    configure(font, alignment, fontSize, color, width) {
        _markup = true
        _family = font
        _align = alignment
        _size = fontSize
        _fontPixels = fontSize
        _naturalWrap = width
        _color = color
        _wrap = width
    }
    

    configureOutlined(alignment, fontSize, color, width, strokeColor, strokeWidth) {
        this.configure(_family, alignment, fontSize, color, width)
        _markup = false
        _outline = GDRichText.rgb(strokeColor)
        _outlineWidth = strokeWidth
    }
    

    static rgb(value) {
        if (value.startsWith("#")) {
            return JR.parseInt(JR.substring(value, 1), 16)
        }
        var first = JR.indexOf(value, ";".bytes[0])
        var last = JR.lastIndexOf(value, ";".bytes[0])
        if (((first <= 0) || (first == last))) {
            Fiber.abort(JR.exception("IllegalArgumentException", value))
        }
        return JR.or(JR.or((JR.shl(JR.parseInt(JR.substring(value, 0, first), 10), 16)), (JR.shl(JR.parseInt(JR.substring(value, JR.i32(first + 1), last), 10), 8))), JR.parseInt(JR.substring(value, JR.i32(last + 1)), 10))
    }
    

    paint(graphics, layer, x, y) {
        return GDRichText.renderer.paint(this, graphics, layer, x, y)
    }
}


class GDRichText_Renderer is JObject {
  javaClassName { "org.allbinary.game.layer.GDRichText_Renderer" }


  initZeroes_GDRichText_Renderer() {
  }
  initFields_GDRichText_Renderer() {
  }

  construct new() {
    initZeroes_GDRichText_Renderer()
    super()
    initFields_GDRichText_Renderer()
  }
        

        paint(style, graphics, layer, x, y) {
            return false
        }
}

