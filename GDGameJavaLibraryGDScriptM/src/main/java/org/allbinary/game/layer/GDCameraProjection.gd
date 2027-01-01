# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDCameraProjection
extends JObject

const jinterfaces_GDCameraProjection = " "
const jclassname_GDCameraProjection = "org.allbinary.game.layer.GDCameraProjection"
static var instance = null
static func jget_instance():
    jclinit_GDCameraProjection()
    return instance
static func jset_instance(value):
    jclinit_GDCameraProjection()
    instance = value
    return value

static var jclinitstate_GDCameraProjection = false
static func jclinit_GDCameraProjection():
    if jclinitstate_GDCameraProjection:
        return
    jclinitstate_GDCameraProjection = true
    instance = GDCameraProjection.new().jinit_GDCameraProjection_0()

func jfields_GDCameraProjection():
    return self

func jinit_GDCameraProjection_0():
    jclinit_GDCameraProjection()
    super.jinit_JObject_0()
    self.jfields_GDCameraProjection()
    return self

static func getInstance_0():
    jclinit_GDCameraProjection()
    return GDCameraProjection.instance

static func install_1(projection):
    jclinit_GDCameraProjection()
    GDCameraProjection.instance = projection

func prepareSprite_1(animation):
    pass

func beginOpacity_2(graphics, fraction):
    return 1.0

func endOpacity_2(graphics, previous):
    pass

func textBackdrop_2(layer, resource):
    pass

func labelButtons_1(buttons):
    pass

func beginLighting_1(graphics):
    return graphics

func finishLighting_2(screen, scene):
    pass

func publishFrame_1(scene):
    pass

func readFrame_4(graphics, pixels, width, height):
    return false

func clipViewport_5(graphics, x, y, width, height):
    graphics.clipRect_4(x, y, width, height)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return 0

func restoreViewport_6(graphics, saved, x, y, width, height):
    graphics.setClip_4(x, y, width, height)
    if jexc_pending[0] and JThrowable.pending != null: return

func viewport_5(graphics, x, y, scaleX, scaleY):
    return false

func supportsSliderRotation_0():
    return false

func rotateSlider_5(graphics, zoom, angle, centerX, centerY):
    pass

func supportsWidthScale_0():
    return false

func scaleWidth_3(graphics, widthScale, originX):
    return graphics

func reflect_4(graphics, zoom, y, height):
    transform_2(graphics, zoom)
    if jexc_pending[0] and JThrowable.pending != null: return

func transform_2(graphics, zoom):
    pass

