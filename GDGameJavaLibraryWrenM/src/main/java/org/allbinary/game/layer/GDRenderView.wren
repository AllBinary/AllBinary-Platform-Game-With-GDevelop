// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception

// Render a camera snapshot into the bounds of an existing sprite at its own draw order. 
class GDRenderView is JObject {
  javaClassName { "org.allbinary.game.layer.GDRenderView" }

    static EMPTY {
    if (__EMPTY_set == null) {
      __EMPTY_set = true
      __EMPTY = GDRenderView.new()
    }
    return __EMPTY
  }
  static EMPTY=(value) {
    __EMPTY_set = true
    __EMPTY = value
  }
  layers { _layers }
  layers=(value) { _layers = value }
  left { _left }
  left=(value) { _left = value }
  top { _top }
  top=(value) { _top = value }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }
  excluded { _excluded }
  excluded=(value) { _excluded = value }
  projectPart { _projectPart }
  projectPart=(value) { _projectPart = value }

  initZeroes_GDRenderView() {
    _layers = null
    _left = 0
    _top = 0
    _width = 0
    _height = 0
    _excluded = null
    _projectPart = null
  }
  initFields_GDRenderView() {
        _layers = AllBinaryGameLayerManager.getNullInstance()
        
        
        
        
        _excluded = ""
        _projectPart = ""
  }

  construct new() {
    initZeroes_GDRenderView()
    super()
    initFields_GDRenderView()
  }
    

    showProject(part, width, height) {
        _width = width
        _height = height
        _projectPart = part
    }
    

    capture(layers, left, top, width, height, excluded) {
        _layers = layers
        _left = left
        _top = top
        _width = width
        _height = height
        _excluded = excluded
    }
    

    paint(graphics, x, y, width, height) {
        if ((JR.length(_projectPart) > 0)) {
            var color = graphics.getColor()
            GDProjectEditor.getInstance().paintPart(graphics, _projectPart, x, y, _width, _height)
            graphics.setColor(color)
            return true
        }
        if (((((_width <= 0) || (_height <= 0)) || (width <= 0)) || (height <= 0))) {
            return false
        }
        var clipX = graphics.getClipX()
        var clipY = graphics.getClipY()
        var clipW = graphics.getClipWidth()
        var clipH = graphics.getClipHeight()
        if (((((x >= JR.i32(clipX + clipW)) || (y >= JR.i32(clipY + clipH))) || (JR.i32(x + width) <= clipX)) || (JR.i32(y + height) <= clipY))) {
            return true
        }
        var projection = GDCameraProjection.getInstance()
        var saved = projection.clipViewport(graphics, x, y, width, height)
        var mapped = false
        var jerror0 = Fiber.new {
            mapped = projection.viewport(graphics, x, y, (width / _width), (height / _height))
            if (!mapped) {
                return JR.methodReturn(false)
            }
            if (true) {
                var i = JR.i32(_layers.getSize() - 1)
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i - 1)
                    }
                    jfirst = false
                    if (!((i >= 0))) break
                if (!((_layers.getLayerAt(i) is GDGameLayer))) {
                    continue
                }
                var item = _layers.getLayerAt(i)
                if ((((!item.isVisible() || item.isDestroyed()) || (item.renderView != GDRenderView.EMPTY)) || JR.objectEquals(_excluded, item.gdObject.name))) {
                    continue
                }
                item.paintView(graphics, _left, _top, true)
                }
            }
        }.try()
        if (true) {
            if (mapped) {
                projection.transform(graphics, 1.0)
            }
            projection.restoreViewport(graphics, saved, clipX, clipY, clipW, clipH)
        }
        if (jerror0 != null && !JR.isMethodReturn(jerror0)) Fiber.abort(jerror0)
        if (JR.isMethodReturn(jerror0)) return jerror0.value
        return true
    }
}

import "../../../../org/allbinary/game/canvas/GDProjectEditor" for GDProjectEditor
import "./AllBinaryGameLayerManager" for AllBinaryGameLayerManager
import "./GDCameraProjection" for GDCameraProjection
import "./GDGameLayer" for GDGameLayer

