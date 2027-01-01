// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception

class GDCameraProjection is JObject {
  javaClassName { "org.allbinary.game.layer.GDCameraProjection" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDCameraProjection.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initZeroes_GDCameraProjection() {
  }
  initFields_GDCameraProjection() {
  }

  construct new() {
    initZeroes_GDCameraProjection()
    super()
    initFields_GDCameraProjection()
  }
    

    static getInstance() {
        return GDCameraProjection.instance
    }
    

    static install(projection) {
        GDCameraProjection.instance = projection
    }
    

    prepareSprite(animation) {
    }
    

    beginOpacity(graphics, fraction) {
        return 1.0
    }
    

    endOpacity(graphics, previous) {
    }
    

    textBackdrop(layer, resource) {
    }
    

    labelButtons(buttons) {
    }
    

    beginLighting(graphics) {
        return graphics
    }
    

    finishLighting(screen, scene) {
    }
    

    publishFrame(scene) {
    }
    

    readFrame(graphics, pixels, width, height) {
        return false
    }
    

    clipViewport(graphics, x, y, width, height) {
        graphics.clipRect(x, y, width, height)
        return 0
    }
    

    restoreViewport(graphics, saved, x, y, width, height) {
        graphics.setClip(x, y, width, height)
    }
    

    viewport(graphics, x, y, scaleX, scaleY) {
        return false
    }
    

    supportsSliderRotation() {
        return false
    }
    

    rotateSlider(graphics, zoom, angle, centerX, centerY) {
    }
    

    supportsWidthScale() {
        return false
    }
    

    scaleWidth(graphics, widthScale, originX) {
        return graphics
    }
    

    reflect(graphics, zoom, y, height) {
        this.transform(graphics, zoom)
    }
    

    transform(graphics, zoom) {
    }
}


