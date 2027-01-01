# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDSkeletalSprite
extends JObject

const jinterfaces_GDSkeletalSprite = " "
const jclassname_GDSkeletalSprite = "org.allbinary.game.layer.GDSkeletalSprite"
var fractionalMillis_pGDSkeletalSprite = 0.0
var horizontalAnchor = 0.0
var verticalAnchor = 0.0
static var EMPTY = null
static func jget_EMPTY():
    jclinit_GDSkeletalSprite()
    return EMPTY
static func jset_EMPTY(value):
    jclinit_GDSkeletalSprite()
    EMPTY = value
    return value
static var FACTORIES = null
static func jget_FACTORIES():
    jclinit_GDSkeletalSprite()
    return FACTORIES
static func jset_FACTORIES(value):
    jclinit_GDSkeletalSprite()
    FACTORIES = value
    return value

static var jclinitstate_GDSkeletalSprite = false
static func jclinit_GDSkeletalSprite():
    if jclinitstate_GDSkeletalSprite:
        return
    jclinitstate_GDSkeletalSprite = true
    EMPTY = GDSkeletalSprite.new().jinit_GDSkeletalSprite_0()
    FACTORIES = HashMap.new().jinit_HashMap_0()

func jfields_GDSkeletalSprite():
    return self

func jinit_GDSkeletalSprite_0():
    jclinit_GDSkeletalSprite()
    super.jinit_JObject_0()
    self.jfields_GDSkeletalSprite()
    return self

func offsetX_1(width):
    return Math.round_f(J.jtofloat(J.jtofloat(width) * self.horizontalAnchor))

func offsetY_1(height):
    return Math.round_f(J.jtofloat(J.jtofloat(height) * self.verticalAnchor))

func scaledMillis_2(elapsed, speed):
    if ((elapsed <= 0) or (speed == 0.0)):
        return 0
    var scaled = (self.fractionalMillis_pGDSkeletalSprite + (float(elapsed) * Math.abs_1(float(speed))))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var whole = J.jd2l(scaled)
    self.fractionalMillis_pGDSkeletalSprite = (scaled - float(whole))
    return whole

static func register_2(key, factory):
    jclinit_GDSkeletalSprite()
    GDSkeletalSprite.FACTORIES.put_2(key, factory)
    if jexc_pending[0] and JThrowable.pending != null: return

static func update_3(layer, key, millis):
    jclinit_GDSkeletalSprite()
    if J.jsame(layer.skeleton, GDSkeletalSprite.EMPTY):
        var factory = GDSkeletalSprite.FACTORIES.get_1(key)
        if jexc_pending[0] and JThrowable.pending != null: return
        if (factory == null):
            JThrowable.jraise(IllegalStateException.new().jinit_IllegalStateException_1((J.jstrs("Missing skeletal sprite factory ") + J.jstrs(key))))
            return
        if jexc_pending[0] and JThrowable.pending != null: return
        var width = layer.gdObject.width
        var height = layer.gdObject.height
        if ((width <= 0) or (height <= 0)):
            return
        var jcN115319 = factory.create_2(width, height)
        if jexc_pending[0] and JThrowable.pending != null: return
        layer.skeleton = jcN115319
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var clip = layer.gdObject.getAnimationFromIndex_1(layer.gdObject.animation)
    if jexc_pending[0] and JThrowable.pending != null: return
    layer.skeleton.setMixDuration_1(layer.gdObject.animationMixingDuration)
    if jexc_pending[0] and JThrowable.pending != null: return
    var pixels = layer.skeleton.advance_2(clip, (0 if layer.animationPaused else layer.skeleton.scaledMillis_2(millis, layer.gdObject.timeScale)))
    if jexc_pending[0] and JThrowable.pending != null: return
    if (J.jlen(pixels) != 0):
        if (J.jlen(layer.worldImage) == 0):
            var first = JImage.createRGBImage_4(pixels, layer.gdObject.width, layer.gdObject.height, true)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN115878 = GDWorldImage.new().jinit_GDWorldImage_1_Image(first)
            if jexc_pending[0] and JThrowable.pending != null: return
            layer.worldImage = [jcN115878]
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        layer.worldImage[0].setFrame_1(pixels)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func setMixDuration_1(seconds):
    pass

func advance_2(clip, millis):
    return J.jnewarray(0, 0)
class Factory extends JObject:
    const jinterfaces_Factory = " "
    const jclassname_Factory = "org.allbinary.game.layer.Factory"
    
    func jfields_Factory():
        return self
    
    func jinit_Factory_0():
        super.jinit_JObject_0()
        self.jfields_Factory()
        return self
    
    func create_2(width, height):
        return GDSkeletalSprite.jget_EMPTY()
class Texture_ extends JObject:
    const jinterfaces_Texture_ = " "
    const jclassname_Texture_ = "org.allbinary.game.layer.Texture"
    var width = 0
    var height = 0
    var pixels = null
    
    func jfields_Texture_():
        return self
    
    func jinit_Texture__1(asset):
        super.jinit_JObject_0()
        self.jfields_Texture_()
        var source = GDWorldImage.load_1(asset)
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN114559 = source.getWidth_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.width = jcN114559
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN114595 = source.getHeight_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.height = jcN114595
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.pixels = J.jnewarray((((int(self.width * self.height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        source.getRGB_7(self.pixels, 0, self.width, 0, 0, self.width, self.height)
        if jexc_pending[0] and JThrowable.pending != null: return self
        return self

