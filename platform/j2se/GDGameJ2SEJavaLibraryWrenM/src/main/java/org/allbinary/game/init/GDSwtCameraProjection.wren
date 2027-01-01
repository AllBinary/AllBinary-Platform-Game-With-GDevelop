// Generated Code Do Not Modify
// package org.allbinary.game.init

import "../../../../allbinary_java" for JObject, JException, JR
import "../../../../org/allbinary/game/layer/GDCameraProjection" for GDCameraProjection

class GDSwtCameraProjection is GDCameraProjection {
  javaClassName { "org.allbinary.game.init.GDSwtCameraProjection" }

  static instance { GDCameraProjection.instance }
  static instance=(v) { GDCameraProjection.instance = v }

  initZeroes_GDSwtCameraProjection() {
  }
  initFields_GDSwtCameraProjection() {
  }

  construct new() {
    initZeroes_GDSwtCameraProjection()
    super()
    initFields_GDSwtCameraProjection()
  }
    

    readFrame(graphics, pixels, width, height) {
        if (!((graphics is SwtDisplayGraphics))) {
            return false
        }
        var display = graphics
        if (!((display.getImage() is SwtMutableImage))) {
            return false
        }
        var image = display.getImage()
        if (((image.getWidth() < width) || (image.getHeight() < height))) {
            return false
        }
        var data = (image.getImage()).getImageData()
        if (!data.palette.isDirect) {
            return false
        }
        if (true) {
            var y = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    y = JR.i32(y + 1)
                }
                jfirst = false
                if (!((y < height))) break
            data.getPixels(0, y, width, pixels, JR.imul(y, width))
            }
        }
        var red = data.palette.redMask
        var green = data.palette.greenMask
        var blue = data.palette.blueMask
        if ((((red != 0xff0000) || (green != 0xff00)) || (blue != 0xff))) {
            var r = Integer.numberOfTrailingZeros(red)
            var g = Integer.numberOfTrailingZeros(green)
            var b = Integer.numberOfTrailingZeros(blue)
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < JR.imul(width, height)))) break
                var pixel = pixels[i]
                pixels[i] = JR.or(JR.or((JR.shl((JR.ushr((JR.and(pixel, red)), r)), 16)), (JR.shl((JR.ushr((JR.and(pixel, green)), g)), 8))), (JR.ushr((JR.and(pixel, blue)), b)))
                }
            }
        }
        return true
    }
    

    viewport(graphics, x, y, scaleX, scaleY) {
        if (!((graphics is SwtDisplayGraphics))) {
            return false
        }
        var transform = Transform.new(Display.getDefault())
        var jerror0 = Fiber.new {
            transform.setElements(scaleX, 0, 0, scaleY, x, y)
            (graphics).g.setTransform(transform)
        }.try()
        if (true) {
            transform.dispose()
        }
        if (jerror0 != null) Fiber.abort(jerror0)
        return true
    }
    

    supportsSliderRotation() {
        return true
    }
    

    rotateSlider(graphics, zoom, angle, centerX, centerY) {
        if (!((graphics is SwtDisplayGraphics))) {
            return
        }
        var matrix = Transform.new(Display.getDefault())
        var jerror1 = Fiber.new {
            var swt = graphics
            var util = GDUtil.getInstance()
            var scale = zoom
            matrix.setElements(scale, 0, 0, scale, ((util.SceneWindowWidth() * ((1 - scale))) / 2), ((util.SceneWindowHeight() * ((1 - scale))) / 2))
            matrix.translate(centerX, centerY)
            matrix.rotate(angle)
            matrix.translate(JR.i32(-centerX), JR.i32(-centerY))
            swt.g.setTransform(matrix)
        }.try()
        if (true) {
            matrix.dispose()
        }
        if (jerror1 != null) Fiber.abort(jerror1)
    }
    

    supportsWidthScale() {
        return true
    }
    

    scaleWidth(graphics, widthScale, originX) {
        if (!((graphics is SwtDisplayGraphics))) {
            return graphics
        }
        return GDSwtCameraProjection_WidthGraphics.new(graphics, widthScale, originX)
    }
    

    reflect(graphics, zoom, y, height) {
        if (!((graphics is SwtDisplayGraphics))) {
            return
        }
        var matrix = Transform.new(Display.getDefault())
        var jerror2 = Fiber.new {
            var util = GDUtil.getInstance()
            var scale = zoom
            matrix.setElements(scale, 0, 0, -scale, ((util.SceneWindowWidth() * ((1 - scale))) / 2), (((util.SceneWindowHeight() * ((1 - scale))) / 2) + ((JR.i32(JR.imul(2, y) + height)) * scale)))
            (graphics).g.setTransform(matrix)
        }.try()
        if (true) {
            matrix.dispose()
        }
        if (jerror2 != null) Fiber.abort(jerror2)
    }
    

    transform(graphics, zoom) {
        if (!((graphics is SwtDisplayGraphics))) {
            return
        }
        var matrix = Transform.new(Display.getDefault())
        var jerror3 = Fiber.new {
            var util = GDUtil.getInstance()
            var scale = zoom
            matrix.setElements(scale, 0, 0, scale, ((util.SceneWindowWidth() * ((1 - scale))) / 2), ((util.SceneWindowHeight() * ((1 - scale))) / 2))
            (graphics).g.setTransform(matrix)
        }.try()
        if (true) {
            matrix.dispose()
        }
        if (jerror3 != null) Fiber.abort(jerror3)
    }
}

import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
import "../../../../org/eclipse/swt/graphics/Transform" for Transform
import "../../../../org/microemu/device/swt/SwtMutableImage" for SwtMutableImage
import "../../../../org/eclipse/swt/widgets/Display" for Display
import "../../../../org/microemu/device/swt/SwtDisplayGraphics" for SwtDisplayGraphics
import "../../../../java/lang/Integer" for Integer

class GDSwtCameraProjection_WidthGraphics is SwtDisplayGraphics {
  javaClassName { "org.allbinary.game.init.GDSwtCameraProjection_WidthGraphics" }

  static CLASS_LOCK_OBJECT { SwtDisplayGraphics.CLASS_LOCK_OBJECT }
  static CLASS_LOCK_OBJECT=(v) { SwtDisplayGraphics.CLASS_LOCK_OBJECT = v }
  static COLOR_BUCKETS { SwtDisplayGraphics.COLOR_BUCKETS }
  static COLOR_BUCKETS=(v) { SwtDisplayGraphics.COLOR_BUCKETS = v }
  static COLORS_PER_BUCKET { SwtDisplayGraphics.COLORS_PER_BUCKET }
  static COLORS_PER_BUCKET=(v) { SwtDisplayGraphics.COLORS_PER_BUCKET = v }
  static colorKeys { SwtDisplayGraphics.colorKeys }
  static colorKeys=(v) { SwtDisplayGraphics.colorKeys = v }
  static colorFilters { SwtDisplayGraphics.colorFilters }
  static colorFilters=(v) { SwtDisplayGraphics.colorFilters = v }
  static colorValues { SwtDisplayGraphics.colorValues }
  static colorValues=(v) { SwtDisplayGraphics.colorValues = v }
  static nextColor { SwtDisplayGraphics.nextColor }
  static nextColor=(v) { SwtDisplayGraphics.nextColor = v }
  static SOLID { SwtDisplayGraphics.SOLID }
  static SOLID=(v) { SwtDisplayGraphics.SOLID = v }
  static DOTTED { SwtDisplayGraphics.DOTTED }
  static DOTTED=(v) { SwtDisplayGraphics.DOTTED = v }
  static LEFT { SwtDisplayGraphics.LEFT }
  static LEFT=(v) { SwtDisplayGraphics.LEFT = v }
  static RIGHT { SwtDisplayGraphics.RIGHT }
  static RIGHT=(v) { SwtDisplayGraphics.RIGHT = v }
  static TOP { SwtDisplayGraphics.TOP }
  static TOP=(v) { SwtDisplayGraphics.TOP = v }
  static BASELINE { SwtDisplayGraphics.BASELINE }
  static BASELINE=(v) { SwtDisplayGraphics.BASELINE = v }
  static BOTTOM { SwtDisplayGraphics.BOTTOM }
  static BOTTOM=(v) { SwtDisplayGraphics.BOTTOM = v }
  static HCENTER { SwtDisplayGraphics.HCENTER }
  static HCENTER=(v) { SwtDisplayGraphics.HCENTER = v }
  static VCENTER { SwtDisplayGraphics.VCENTER }
  static VCENTER=(v) { SwtDisplayGraphics.VCENTER = v }
  scale { _scale }
  scale=(value) { _scale = value }
  origin { _origin }
  origin=(value) { _origin = value }

  initZeroes_GDSwtCameraProjection_WidthGraphics() {
    _scale = 0.0
    _origin = 0
  }
  initFields_GDSwtCameraProjection_WidthGraphics() {
            
            
  }
        
        construct new(graphics, scale, origin) {
    initZeroes_GDSwtCameraProjection_WidthGraphics()
            super(graphics.g, graphics.getImage())
            initFields_GDSwtCameraProjection_WidthGraphics()
            _scale = scale
            _origin = origin
        }
        

        drawImage(image, x, y, anchor) {
            var sourceWidth = image.getWidth()
            var height = image.getHeight()
            var width = JR.roundf((sourceWidth * _scale))
            if ((width <= 0)) {
                return
            }
            var left = JR.i32(_origin + JR.roundf(((JR.i32(x - _origin)) * _scale)))
            var dx = (((JR.and(anchor, Graphics.RIGHT)) != 0) ? width : (((JR.and(anchor, Graphics.HCENTER)) != 0) ? JR.idiv(width, 2) : 0))
            var dy = (((JR.and(anchor, Graphics.BOTTOM)) != 0) ? height : (((JR.and(anchor, Graphics.VCENTER)) != 0) ? JR.idiv(height, 2) : 0))
            this.g.drawImage(image.getImage(), 0, 0, sourceWidth, height, JR.i32(left - dx), JR.i32(y - dy), width, height)
        }
}

