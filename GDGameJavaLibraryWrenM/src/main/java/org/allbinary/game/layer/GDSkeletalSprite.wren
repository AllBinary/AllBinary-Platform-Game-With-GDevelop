// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception, IllegalStateException

// A single optional animation binding per live layer. 
class GDSkeletalSprite is JObject {
  javaClassName { "org.allbinary.game.layer.GDSkeletalSprite" }

    static EMPTY {
    if (__EMPTY_set == null) {
      __EMPTY_set = true
      __EMPTY = GDSkeletalSprite.new()
    }
    return __EMPTY
  }
  static EMPTY=(value) {
    __EMPTY_set = true
    __EMPTY = value
  }
    static FACTORIES {
    if (__FACTORIES_set == null) {
      __FACTORIES_set = true
      __FACTORIES = HashMap.new()
    }
    return __FACTORIES
  }
  static FACTORIES=(value) {
    __FACTORIES_set = true
    __FACTORIES = value
  }
  fractionalMillis { _fractionalMillis }
  fractionalMillis=(value) { _fractionalMillis = value }
  horizontalAnchor { _horizontalAnchor }
  horizontalAnchor=(value) { _horizontalAnchor = value }
  verticalAnchor { _verticalAnchor }
  verticalAnchor=(value) { _verticalAnchor = value }

  initZeroes_GDSkeletalSprite() {
    _fractionalMillis = 0.0
    _horizontalAnchor = 0.0
    _verticalAnchor = 0.0
  }
  initFields_GDSkeletalSprite() {
        
        
        
  }

  construct new() {
    initZeroes_GDSkeletalSprite()
    super()
    initFields_GDSkeletalSprite()
  }
    

    offsetX(width) {
        return JR.roundf((width * _horizontalAnchor))
    }
    

    offsetY(height) {
        return JR.roundf((height * _verticalAnchor))
    }
    

    scaledMillis(elapsed, speed) {
        if (((elapsed <= 0) || (speed == 0))) {
            return 0
        }
        var scaled = (_fractionalMillis + (elapsed * (speed).abs))
        var whole = JR.d2l(scaled)
        _fractionalMillis = (scaled - whole)
        return whole
    }
    

    static register(key, factory) {
        GDSkeletalSprite.FACTORIES.put(key, factory)
    }
    

    static update(layer, key, millis) {
        if ((layer.skeleton == GDSkeletalSprite.EMPTY)) {
            var factory = GDSkeletalSprite.FACTORIES.get(key)
            if ((factory == null)) {
                Fiber.abort(JR.exception("IllegalStateException", "Missing skeletal sprite factory " + JR.str(key)))
            }
            var width = layer.gdObject.width
            var height = layer.gdObject.height
            if (((width <= 0) || (height <= 0))) {
                return
            }
            layer.skeleton = factory.create(width, height)
        }
        var clip = layer.gdObject.getAnimationFromIndex(layer.gdObject.animation)
        layer.skeleton.setMixDuration(layer.gdObject.animationMixingDuration)
        var pixels = layer.skeleton.advance(clip, (layer.animationPaused ? 0 : layer.skeleton.scaledMillis(millis, layer.gdObject.timeScale)))
        if ((pixels.count != 0)) {
            if ((layer.worldImage.count == 0)) {
                var first = Image.createRGBImage(pixels, layer.gdObject.width, layer.gdObject.height, true)
                layer.worldImage = [GDWorldImage.new(first)]
            }
            layer.worldImage[0].setFrame(pixels)
        }
    }
    

    setMixDuration(seconds) {
    }
    

    advance(clip, millis) {
        return List.filled(0, 0)
    }
}

import "../../../../java/util/HashMap" for HashMap
import "../../../../javax/microedition/lcdui/Image" for Image
import "./GDWorldImage" for GDWorldImage

class GDSkeletalSprite_Factory is JObject {
  javaClassName { "org.allbinary.game.layer.GDSkeletalSprite_Factory" }


  initZeroes_GDSkeletalSprite_Factory() {
  }
  initFields_GDSkeletalSprite_Factory() {
  }

  construct new() {
    initZeroes_GDSkeletalSprite_Factory()
    super()
    initFields_GDSkeletalSprite_Factory()
  }
        

        create(width, height) {
            return GDSkeletalSprite.EMPTY
        }
}

class GDSkeletalSprite_Texture is JObject {
  javaClassName { "org.allbinary.game.layer.GDSkeletalSprite_Texture" }

  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }
  pixels { _pixels }
  pixels=(value) { _pixels = value }

  initZeroes_GDSkeletalSprite_Texture() {
    _width = 0
    _height = 0
    _pixels = null
  }
  initFields_GDSkeletalSprite_Texture() {
            
            
            
  }
        
        construct new(asset) {
    initZeroes_GDSkeletalSprite_Texture()
        super()
        initFields_GDSkeletalSprite_Texture()
            var source = GDWorldImage.load(asset)
            _width = source.getWidth()
            _height = source.getHeight()
            _pixels = List.filled(JR.imul(_width, _height), 0)
            source.getRGB(_pixels, 0, _width, 0, 0, _width, _height)
        }
}

