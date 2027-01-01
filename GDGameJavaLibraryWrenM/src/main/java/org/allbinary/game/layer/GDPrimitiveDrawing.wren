/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR
import "../../../../org/allbinary/animation/Animation" for Animation

class GDPrimitiveDrawing is Animation {
  javaClassName { "org.allbinary.game.layer.GDPrimitiveDrawing" }

  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  animationListArray { _animationListArray }
  animationListArray=(value) { _animationListArray = value }
  circularIndexUtil { _circularIndexUtil }
  circularIndexUtil=(value) { _circularIndexUtil = value }
  colorAnimationInUseList { _colorAnimationInUseList }
  colorAnimationInUseList=(value) { _colorAnimationInUseList = value }
  colorAnimationCacheList { _colorAnimationCacheList }
  colorAnimationCacheList=(value) { _colorAnimationCacheList = value }
  aRetangleFilledAnimationInUseList { _aRetangleFilledAnimationInUseList }
  aRetangleFilledAnimationInUseList=(value) { _aRetangleFilledAnimationInUseList = value }
  aRetangleFilledAnimationCacheList { _aRetangleFilledAnimationCacheList }
  aRetangleFilledAnimationCacheList=(value) { _aRetangleFilledAnimationCacheList = value }
  animationList { _animationList }
  animationList=(value) { _animationList = value }
  composite { _composite }
  composite=(value) { _composite = value }
  fill { _fill }
  fill=(value) { _fill = value }
  outline { _outline }
  outline=(value) { _outline = value }
  clearBetweenFrames { _clearBetweenFrames }
  clearBetweenFrames=(value) { _clearBetweenFrames = value }
  strokes { _strokes }
  strokes=(value) { _strokes = value }
  strokeIndex { _strokeIndex }
  strokeIndex=(value) { _strokeIndex = value }
  nextStroke { _nextStroke }
  nextStroke=(value) { _nextStroke = value }
  absolute { _absolute }
  absolute=(value) { _absolute = value }
  filled { _filled }
  filled=(value) { _filled = value }
  fillOpacity { _fillOpacity }
  fillOpacity=(value) { _fillOpacity = value }
  outlineSize { _outlineSize }
  outlineSize=(value) { _outlineSize = value }
  outlineOpacity { _outlineOpacity }
  outlineOpacity=(value) { _outlineOpacity = value }

  initZeroes_GDPrimitiveDrawing() {
    _logUtil = null
    _animationListArray = null
    _circularIndexUtil = null
    _colorAnimationInUseList = null
    _colorAnimationCacheList = null
    _aRetangleFilledAnimationInUseList = null
    _aRetangleFilledAnimationCacheList = null
    _animationList = null
    _composite = null
    _fill = 0
    _outline = 0
    _clearBetweenFrames = false
    _strokes = null
    _strokeIndex = 0
    _nextStroke = 0
    _absolute = false
    _filled = false
    _fillOpacity = 0
    _outlineSize = 0
    _outlineOpacity = 0
  }
  initFields_GDPrimitiveDrawing() {
        _logUtil = LogUtil.getInstance()
        _animationListArray = [BasicArrayListD.new(), BasicArrayListD.new(), BasicArrayListD.new(), BasicArrayListD.new(), BasicArrayListD.new(), BasicArrayListD.new(), BasicArrayListD.new(), BasicArrayListD.new(), BasicArrayListD.new()]
        _circularIndexUtil = CircularIndexUtil.createInstance(_animationListArray.count)
        _colorAnimationInUseList = BasicArrayListD.new()
        _colorAnimationCacheList = BasicArrayListD.new()
        _aRetangleFilledAnimationInUseList = BasicArrayListD.new()
        _aRetangleFilledAnimationCacheList = BasicArrayListD.new()
        _animationList = _animationListArray[JR.i32(_animationListArray.count - 1)]
        _composite = List.filled(0, 0)
        _fill = 0xffffff
        
        _clearBetweenFrames = true
        _strokes = ArrayList.new()
        
        
        
        _filled = true
        _fillOpacity = 255
        _outlineSize = 1
        _outlineOpacity = 255
  }

  construct new() {
    initZeroes_GDPrimitiveDrawing()
    super()
    initFields_GDPrimitiveDrawing()
  }
    

    static over(foreground, background) {
        var front = JR.ushr(foreground, 24)
        var back = JR.idiv(JR.imul((JR.ushr(background, 24)), (JR.i32(255 - front))), 255)
        if ((back == 0)) {
            return foreground
        }
        var alpha = JR.i32(front + back)
        var result = JR.shl(alpha, 24)
        if (true) {
            var shift = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    shift = JR.i32(shift + 8)
                }
                jfirst = false
                if (!((shift <= 16))) break
            var channel = JR.idiv((JR.i32(JR.imul((JR.and(JR.shr(foreground, shift), 255)), front) + JR.imul((JR.and(JR.shr(background, shift), 255)), back))), alpha)
            result = JR.or(result, JR.shl(channel, shift))
            }
        }
        return result
    }
    

    paintStrokes(graphics, list, start, x, y) {
        var end = start
        var left = Integer.MAX_VALUE
        var top = Integer.MAX_VALUE
        var right = Integer.MIN_VALUE
        var bottom = Integer.MIN_VALUE
        while (((end < list.size()) && (list.get(end) is GDPrimitiveDrawing_Stroke))) {
            var stroke = list.get(end)
            if (((((stroke.rectangle || (stroke.outlineAlpha < 255)) || (((stroke.opacity == 255) && _clearBetweenFrames))) || (stroke.thickness > 0)) || (stroke.fill < 0))) {
                break
            }
            var radius = (stroke.circle ? stroke.size : (((stroke.size + 1)) / 2))
            var bx = (stroke.circle ? stroke.x1 : stroke.x2)
            var by = (stroke.circle ? stroke.y1 : stroke.y2)
            left = (left).min(((x + (stroke.x1).min(bx)) - radius))
            right = (right).max((((x + (stroke.x1).max(bx)) + radius) + 1))
            top = (top).min(((y + (stroke.y1).min(by)) - radius))
            bottom = (bottom).max((((y + (stroke.y1).max(by)) + radius) + 1))
            end = JR.i32(end + 1)
        }
        if ((end <= JR.i32(start + 1))) {
            return start
        }
        left = (left).max(graphics.getClipX())
        top = (top).max(graphics.getClipY())
        right = (right).min(JR.i32(graphics.getClipX() + graphics.getClipWidth()))
        bottom = (bottom).min(JR.i32(graphics.getClipY() + graphics.getClipHeight()))
        var width = JR.i32(right - left)
        var height = JR.i32(bottom - top)
        if (((width <= 0) || (height <= 0))) {
            return end
        }
        if ((_composite.count < JR.imul(width, height))) {
            _composite = List.filled(JR.imul(width, height), 0)
        }
        Arrays.fill(_composite, 0, JR.imul(width, height), 0)
        if (true) {
            var i = start
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < end))) break
            var stroke = list.get(i)
            stroke.raster(_composite, left, top, width, height, x, y)
            }
        }
        graphics.drawRGB(_composite, 0, width, left, top, width, height, true)
        return end
    }
    

    drawBand(x, upper, lower) {
        if ((((x.count < 2) || (x.count != upper.count)) || (x.count != lower.count))) {
            return
        }
        _animationListArray[_circularIndexUtil.getIndex()].add(GDPrimitiveDrawing_Band.new(x, upper, lower, this))
    }
    

    clearShapes() {
        _animationListArray[_circularIndexUtil.getIndex()].clear()
        _strokeIndex = _nextStroke
    }
    

    rectangle(x, y, x2, y2) {
        this.draw(false, x, y, x2, y2, 1)
        _strokes.get(JR.i32(_strokeIndex - 2)).rectangle = true
    }
    

    color(changeFill, value) {
        if (changeFill) {
            _fill = value
        } else {
            _outline = value
        }
    }
    

    draw(circle, x, y, endX, endY, size) {
        while ((_strokes.size() <= _strokeIndex)) {
            _strokes.add(GDPrimitiveDrawing_Stroke.new())
        }
        var stroke = _strokes.get(_strokeIndex)
        _strokeIndex = JR.i32(_strokeIndex + 2)
        stroke.circle = circle
        stroke.rectangle = false
        stroke.outlineAlpha = _outlineOpacity
        stroke.x1 = x
        stroke.y1 = y
        stroke.x2 = endX
        stroke.y2 = endY
        stroke.size = (1).max(size)
        stroke.fill = (_filled ? _fill : -1)
        stroke.opacity = _fillOpacity
        stroke.outline = _outline
        stroke.thickness = _outlineSize
        _animationListArray[_circularIndexUtil.getIndex()].add(stroke)
    }
    

    nextFrame() {
        if (!_clearBetweenFrames) {
            _animationList = _animationListArray[_circularIndexUtil.getIndex()]
            return
        }
        _nextStroke = JR.xor(_nextStroke, 1)
        _strokeIndex = _nextStroke
        _animationList = _animationListArray[_circularIndexUtil.getIndex()]
        _circularIndexUtil.next()
        _animationListArray[_circularIndexUtil.getIndex()].clear()
        _colorAnimationCacheList.addAllList(_colorAnimationInUseList)
        _colorAnimationInUseList.clear()
        _aRetangleFilledAnimationCacheList.addAllList(_aRetangleFilledAnimationInUseList)
        _aRetangleFilledAnimationInUseList.clear()
    }
    

    addFillColor(basicColor) {
        if ((_colorAnimationCacheList.size() == 0)) {
            var colorAnimation = Animation.new()
            colorAnimation.setBasicColorP(basicColor)
            _animationListArray[_circularIndexUtil.getIndex()].add(colorAnimation)
            _colorAnimationInUseList.add(colorAnimation)
        } else {
            var colorAnimation = _colorAnimationCacheList.removeAt(JR.i32(_colorAnimationCacheList.size() - 1))
            colorAnimation.setBasicColorP(basicColor)
            _animationListArray[_circularIndexUtil.getIndex()].add(colorAnimation)
            _colorAnimationInUseList.add(colorAnimation)
        }
    }
    

    addFillRectangle(x, y, x2, y2) {
        if ((_aRetangleFilledAnimationCacheList.size() == 0)) {
            var rectangleFilledAnimation = ARectangleFilledAnimation.new()
            rectangleFilledAnimation.x = x
            rectangleFilledAnimation.y = y
            rectangleFilledAnimation.setWidth(JR.i32(x2 - x))
            rectangleFilledAnimation.setHeight(JR.i32(y2 - y))
            _animationListArray[_circularIndexUtil.getIndex()].add(rectangleFilledAnimation)
            _aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation)
        } else {
            var rectangleFilledAnimation = _aRetangleFilledAnimationCacheList.removeAt(JR.i32(_aRetangleFilledAnimationCacheList.size() - 1))
            rectangleFilledAnimation.x = x
            rectangleFilledAnimation.y = y
            rectangleFilledAnimation.setWidth(JR.i32(x2 - x))
            rectangleFilledAnimation.setHeight(JR.i32(y2 - y))
            _animationListArray[_circularIndexUtil.getIndex()].add(rectangleFilledAnimation)
            _aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation)
        }
    }
    

    paintXY(graphics, x, y) {
        var animationList = _animationList
        var size = animationList.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            if ((animationList.get(index) is GDPrimitiveDrawing_Stroke)) {
                var end = this.paintStrokes(graphics, animationList, index, x, y)
                if ((end > index)) {
                    index = JR.i32(end - 1)
                    continue
                }
            }
            (animationList.get(index)).paintXY(graphics, x, y)
            }
        }
    }
    

    paintThreedXYZ(graphics, x, y, z) {
        var animationList = _animationList
        var size = animationList.size()
        var animation = null
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            animation = animationList.get(index)
            animation.paintThreedXYZ(graphics, x, y, z)
            }
        }
    }
}

import "../../../../java/util/ArrayList" for ArrayList
import "../../../../java/util/Arrays" for Arrays
import "../../../../org/allbinary/animation/vector/ARectangleFilledAnimation" for ARectangleFilledAnimation
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../org/allbinary/util/CircularIndexUtil" for CircularIndexUtil
import "../../../../java/lang/Integer" for Integer

class GDPrimitiveDrawing_Stroke is Animation {
  javaClassName { "org.allbinary.game.layer.GDPrimitiveDrawing_Stroke" }

  x1 { _x1 }
  x1=(value) { _x1 = value }
  y1 { _y1 }
  y1=(value) { _y1 = value }
  x2 { _x2 }
  x2=(value) { _x2 = value }
  y2 { _y2 }
  y2=(value) { _y2 = value }
  size { _size }
  size=(value) { _size = value }
  fill { _fill }
  fill=(value) { _fill = value }
  outline { _outline }
  outline=(value) { _outline = value }
  thickness { _thickness }
  thickness=(value) { _thickness = value }
  opacity { _opacity }
  opacity=(value) { _opacity = value }
  circle { _circle }
  circle=(value) { _circle = value }
  rectangle { _rectangle }
  rectangle=(value) { _rectangle = value }
  outlineAlpha { _outlineAlpha }
  outlineAlpha=(value) { _outlineAlpha = value }
  pixels { _pixels }
  pixels=(value) { _pixels = value }

  initZeroes_GDPrimitiveDrawing_Stroke() {
    _x1 = 0
    _y1 = 0
    _x2 = 0
    _y2 = 0
    _size = 0
    _fill = 0
    _outline = 0
    _thickness = 0
    _opacity = 0
    _circle = false
    _rectangle = false
    _outlineAlpha = 0
    _pixels = null
  }
  initFields_GDPrimitiveDrawing_Stroke() {
            
            
            
            
            
            
            
            
            
            
            
            
            _pixels = List.filled(0, 0)
  }

  construct new() {
    initZeroes_GDPrimitiveDrawing_Stroke()
    super()
    initFields_GDPrimitiveDrawing_Stroke()
  }
        

        paintWithOutline(graphics, ax, ay, bx, by) {
            var sizeRadius = (_rectangle ? 0 : ((_circle ? _size : (_size * 0.5))))
            var extent = JR.i32(JR.d2i((sizeRadius).ceil) + _thickness)
            var minX = (ax).min(bx)
            var minY = (ay).min(by)
            var maxX = (ax).max(bx)
            var maxY = (ay).max(by)
            var left = (graphics.getClipX()).max(JR.i32(minX - extent))
            var top = (graphics.getClipY()).max(JR.i32(minY - extent))
            var right = (JR.i32(graphics.getClipX() + graphics.getClipWidth())).min(JR.i32(JR.i32(maxX + extent) + 1))
            var bottom = (JR.i32(graphics.getClipY() + graphics.getClipHeight())).min(JR.i32(JR.i32(maxY + extent) + 1))
            var width = JR.i32(right - left)
            var height = JR.i32(bottom - top)
            if (((width <= 0) || (height <= 0))) {
                return
            }
            if ((_pixels.count < JR.imul(width, height))) {
                _pixels = List.filled(JR.imul(width, height), 0)
            }
            var inside = ((_fill < 0) ? 0 : JR.or((JR.shl(_opacity, 24)), (JR.and(_fill, 0xffffff))))
            var outside = ((_outline < 0) ? 0 : JR.or((JR.shl(_outlineAlpha, 24)), (JR.and(_outline, 0xffffff))))
            var dx = JR.i32(bx - ax)
            var dy = JR.i32(by - ay)
            var length = ((dx * dx) + (dy * dy))
            var edge = (sizeRadius + _thickness)
            var index = 0
            if (true) {
                var row = top
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        row = JR.i32(row + 1)
                    }
                    jfirst = false
                    if (!((row < bottom))) break
                if (true) {
                    var col = left
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            col = JR.i32(col + 1)
                        }
                        jfirst = false
                        if (!((col < right))) break
                    if (_rectangle) {
                        var distance = ((JR.i32(minX - col)).max(JR.i32(JR.i32(col - maxX) + 1))).max((JR.i32(minY - row)).max(JR.i32(JR.i32(row - maxY) + 1)))
                        _pixels[Fn.new {
var jold = index
index = JR.i32(jold + 1)
return jold
}.call()] = ((distance <= 0) ? inside : ((distance <= _thickness) ? outside : 0))
                    } else {
                        var s = ((length == 0) ? 0 : JR.dmin(1, JR.dmax(0, (((((JR.i32(col - ax)) * dx) + ((JR.i32(row - ay)) * dy))) / length))))
                        var x = (JR.i32(col - ax) - (s * dx))
                        var y = (JR.i32(row - ay) - (s * dy))
                        var square = ((x * x) + (y * y))
                        _pixels[Fn.new {
var jold = index
index = JR.i32(jold + 1)
return jold
}.call()] = ((square <= (sizeRadius * sizeRadius)) ? inside : ((square <= (edge * edge)) ? outside : 0))
                    }
                    }
                }
                }
            }
            graphics.drawRGB(_pixels, 0, width, left, top, width, height, true)
        }
        

        paintFill(graphics, ax, ay, bx, by) {
            if (((_opacity == 0) || (_fill < 0))) {
                return
            }
            var radius = (_circle ? _size : JR.idiv((JR.i32(_size + 1)), 2))
            var left = (graphics.getClipX()).max(JR.i32((ax).min(bx) - radius))
            var top = (graphics.getClipY()).max(JR.i32((ay).min(by) - radius))
            var right = (JR.i32(graphics.getClipX() + graphics.getClipWidth())).min(JR.i32(JR.i32((ax).max(bx) + radius) + 1))
            var bottom = (JR.i32(graphics.getClipY() + graphics.getClipHeight())).min(JR.i32(JR.i32((ay).max(by) + radius) + 1))
            var width = JR.i32(right - left)
            var height = JR.i32(bottom - top)
            if (((width <= 0) || (height <= 0))) {
                return
            }
            if ((_pixels.count < JR.imul(width, height))) {
                _pixels = List.filled(JR.imul(width, height), 0)
            }
            Arrays.fill(_pixels, 0, JR.imul(width, height), 0)
            this.raster(_pixels, left, top, width, height, JR.i32(ax - _x1), JR.i32(ay - _y1))
            graphics.drawRGB(_pixels, 0, width, left, top, width, height, true)
        }
        

        raster(buffer, minX, minY, width, height, originX, originY) {
            if (((_opacity == 0) || (_fill < 0))) {
                return
            }
            var ax = JR.i32(originX + _x1)
            var ay = JR.i32(originY + _y1)
            var bx = (_circle ? ax : JR.i32(originX + _x2))
            var by = (_circle ? ay : JR.i32(originY + _y2))
            var radius = (_circle ? _size : JR.idiv((JR.i32(_size + 1)), 2))
            var left = (minX).max(JR.i32((ax).min(bx) - radius))
            var top = (minY).max(JR.i32((ay).min(by) - radius))
            var right = (JR.i32(minX + width)).min(JR.i32(JR.i32((ax).max(bx) + radius) + 1))
            var bottom = (JR.i32(minY + height)).min(JR.i32(JR.i32((ay).max(by) + radius) + 1))
            var color = JR.or((JR.shl(_opacity, 24)), (JR.and(_fill, 0xffffff)))
            var dx = JR.i32(bx - ax)
            var dy = JR.i32(by - ay)
            var length = ((dx * dx) + (dy * dy))
            var extent = (_circle ? _size : (_size * 0.5))
            if (true) {
                var row = top
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        row = JR.i32(row + 1)
                    }
                    jfirst = false
                    if (!((row < bottom))) break
                var index = JR.i32(JR.i32(JR.imul((JR.i32(row - minY)), width) + left) - minX)
                if (true) {
                    var col = left
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            col = JR.i32(col + 1)
                        }
                        jfirst = false
                        if (!((col < right))) break
                    var t = ((length == 0) ? 0 : JR.dmax(0, JR.dmin(1, (((((JR.i32(col - ax)) * dx) + ((JR.i32(row - ay)) * dy))) / length))))
                    var x = (JR.i32(col - ax) - (t * dx))
                    var y = (JR.i32(row - ay) - (t * dy))
                    if ((((x * x) + (y * y)) <= (extent * extent))) {
                        buffer[index] = GDPrimitiveDrawing.over(color, buffer[index])
                    }
                    index = JR.i32(index + 1)
                    }
                }
                }
            }
        }
        

        paintXY(graphics, x, y) {
            var ax = JR.i32(x + _x1)
            var ay = JR.i32(y + _y1)
            if ((_rectangle || (_outlineAlpha < 255))) {
                this.paintWithOutline(graphics, ax, ay, (_circle ? ax : JR.i32(x + _x2)), (_circle ? ay : JR.i32(y + _y2)))
                return
            }
            if ((_opacity < 255)) {
                this.paintFill(graphics, ax, ay, (_circle ? ax : JR.i32(x + _x2)), (_circle ? ay : JR.i32(y + _y2)))
            }
            if (_circle) {
                if (((_fill >= 0) && (_opacity == 255))) {
                    graphics.setColor(JR.or(0xff000000, _fill))
                    graphics.fillArc(JR.i32(ax - _size), JR.i32(ay - _size), JR.imul(2, _size), JR.imul(2, _size), 0, 360)
                }
                if ((_outline >= 0)) {
                    graphics.setColor(JR.or(0xff000000, _outline))
                    if (true) {
                        var i = 0
                        var jfirst = true
                        while (true) {
                            if (!jfirst) {
                                i = JR.i32(i + 1)
                            }
                            jfirst = false
                            if (!((i < _thickness))) break
                        var radius = JR.i32(_size + i)
                        graphics.drawArc(JR.i32(ax - radius), JR.i32(ay - radius), JR.imul(2, radius), JR.imul(2, radius), 0, 360)
                        }
                    }
                }
                return
            }
            var bx = JR.i32(x + _x2)
            var by = JR.i32(y + _y2)
            var horizontal = (JR.i32((JR.i32(bx - ax)).abs) >= JR.i32((JR.i32(by - ay)).abs))
            var first = JR.i32(-(JR.idiv(_size, 2)))
            if (true) {
                var index = JR.i32(-_thickness)
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < JR.i32(_size + _thickness)))) break
                if ((((index >= 0) && (index < _size)) && (_opacity < 255))) {
                    continue
                }
                var color = (((index < 0) || (index >= _size)) ? _outline : _fill)
                if ((color < 0)) {
                    continue
                }
                graphics.setColor(JR.or(0xff000000, color))
                var dx = (horizontal ? 0 : JR.i32(first + index))
                var dy = (horizontal ? JR.i32(first + index) : 0)
                graphics.drawLine(JR.i32(ax + dx), JR.i32(ay + dy), JR.i32(bx + dx), JR.i32(by + dy))
                }
            }
        }
}

// A filled strip between two sampled curves sharing ascending horizontal coordinates. 
class GDPrimitiveDrawing_Band is Animation {
  javaClassName { "org.allbinary.game.layer.GDPrimitiveDrawing_Band" }

  x { _x }
  x=(value) { _x = value }
  upper { _upper }
  upper=(value) { _upper = value }
  lower { _lower }
  lower=(value) { _lower = value }
  fill { _fill }
  fill=(value) { _fill = value }
  outline { _outline }
  outline=(value) { _outline = value }
  thickness { _thickness }
  thickness=(value) { _thickness = value }

  initZeroes_GDPrimitiveDrawing_Band() {
    _x = null
    _upper = null
    _lower = null
    _fill = 0
    _outline = 0
    _thickness = 0
  }
  initFields_GDPrimitiveDrawing_Band() {
            
            
            
            
            
            
  }
        
        construct new(x, upper, lower, painter) {
    initZeroes_GDPrimitiveDrawing_Band()
        super()
        initFields_GDPrimitiveDrawing_Band()
            _x = x
            _upper = upper
            _lower = lower
            _fill = ((painter.filled && (painter.fillOpacity > 0)) ? painter.fill : -1)
            _outline = ((painter.outlineOpacity > 0) ? painter.outline : -1)
            _thickness = painter.outlineSize
        }
        

        paintXY(graphics, left, top) {
            if ((_fill >= 0)) {
                graphics.setColor(JR.or(0xff000000, _fill))
                var min = JR.i32(graphics.getClipX() - left)
                var max = JR.i32(min + graphics.getClipWidth())
                if (true) {
                    var i = 1
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            i = JR.i32(i + 1)
                        }
                        jfirst = false
                        if (!((i < _x.count))) break
                    var start = _x[JR.i32(i - 1)]
                    var width = JR.i32(_x[i] - start)
                    var end = (max).min(_x[i])
                    if (true) {
                        var column = (min).max(start)
                        var jfirst = true
                        while (true) {
                            if (!jfirst) {
                                column = JR.i32(column + 1)
                            }
                            jfirst = false
                            if (!((column < end))) break
                        var fraction = ((JR.i32(column - start)) / width)
                        var a = JR.i32(_upper[JR.i32(i - 1)] + JR.i32(JR.round((fraction * (JR.i32(_upper[i] - _upper[JR.i32(i - 1)]))))))
                        var b = JR.i32(_lower[JR.i32(i - 1)] + JR.i32(JR.round((fraction * (JR.i32(_lower[i] - _lower[JR.i32(i - 1)]))))))
                        graphics.drawLine(JR.i32(left + column), JR.i32(top + a), JR.i32(left + column), JR.i32(top + b))
                        }
                    }
                    }
                }
            }
            if ((_outline < 0)) {
                return
            }
            graphics.setColor(JR.or(0xff000000, _outline))
            if (true) {
                var offset = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        offset = JR.i32(offset + 1)
                    }
                    jfirst = false
                    if (!((offset < _thickness))) break
                if (true) {
                    var i = 1
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            i = JR.i32(i + 1)
                        }
                        jfirst = false
                        if (!((i < _x.count))) break
                    graphics.drawLine(JR.i32(left + _x[JR.i32(i - 1)]), JR.i32(JR.i32(top + _upper[JR.i32(i - 1)]) - offset), JR.i32(left + _x[i]), JR.i32(JR.i32(top + _upper[i]) - offset))
                    graphics.drawLine(JR.i32(left + _x[JR.i32(i - 1)]), JR.i32(JR.i32(top + _lower[JR.i32(i - 1)]) + offset), JR.i32(left + _x[i]), JR.i32(JR.i32(top + _lower[i]) + offset))
                    }
                }
                var last = JR.i32(_x.count - 1)
                graphics.drawLine(JR.i32(JR.i32(left + _x[last]) + offset), JR.i32(top + _upper[last]), JR.i32(JR.i32(left + _x[last]) + offset), JR.i32(top + _lower[last]))
                }
            }
        }
}

