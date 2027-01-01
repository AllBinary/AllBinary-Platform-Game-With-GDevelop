# Generated Code Do Not Modify
# package org.allbinary.game.init
class_name GDSwtCameraProjection
extends GDCameraProjection

const jinterfaces_GDSwtCameraProjection = " "
const jclassname_GDSwtCameraProjection = "org.allbinary.game.init.GDSwtCameraProjection"

func jfields_GDSwtCameraProjection():
    return self

func jinit_GDSwtCameraProjection_0():
    super.jinit_GDCameraProjection_0()
    self.jfields_GDSwtCameraProjection()
    return self

func readFrame_4(graphics, pixels, width, height):
    if (not (J.jinstanceof(graphics, "SwtDisplayGraphics"))):
        return false
    var display = graphics
    if ((not (J.jinstanceof(display.getImage_0(), "SwtMutableImage")))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var image = display.getImage_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN95053 = image.getWidth_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (((jcN95053 < width) or (image.getHeight_0() < height))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN95155 = image.getImage_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var data = (jcN95155).getImageData_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (not data.palette.isDirect):
        return false
    if true:
        var y = 0
        while ((y < height)):
            data.getPixels_5_int_int_int_intArr_int(0, y, width, pixels, (((int(y * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return false
            y = J.jint(y + 1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var red = data.palette.redMask
    var green = data.palette.greenMask
    var blue = data.palette.blueMask
    if (((red != 0xff0000) or (green != 0xff00)) or (blue != 0xff)):
        var r = Integer.numberOfTrailingZeros_1(red)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var g = Integer.numberOfTrailingZeros_1(green)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var b = Integer.numberOfTrailingZeros_1(blue)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if true:
            var i = 0
            while ((i < (((int(width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
                var pixel = pixels[i]
                pixels[i] = (((J.jint((J.jushr(((pixel & red)), r)) << (16 & 31))) | (J.jint((J.jushr(((pixel & green)), g)) << (8 & 31)))) | (J.jushr(((pixel & blue)), b)))
                i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true
func readFrame_4_Graphics_intArr_int_int(graphics, pixels, width, height):
    return readFrame_4(graphics, pixels, width, height)

func viewport_5(graphics, x, y, scaleX, scaleY):
    if (not (J.jinstanceof(graphics, "SwtDisplayGraphics"))):
        return false
    var jcN96377 = EclipseDisplay.getDefault_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var transform = EclipseTransform.new().jinit_EclipseTransform_1(jcN96377)
    if jexc_pending[0] and JThrowable.pending != null: return false
    while true:
        transform.setElements_6(scaleX, 0.0, 0.0, scaleY, float(x), float(y))
        if jexc_pending[0] and JThrowable.pending != null: break
        (graphics).g.setTransform_1(transform)
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if true:
        var jfxN96414 = JThrowable.take() if jexc_pending[0] else null
        transform.dispose_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        if jfxN96414 != null: JThrowable.jraise(jfxN96414)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true
func viewport_5_Graphics_int_int_float_float(graphics, x, y, scaleX, scaleY):
    return viewport_5(graphics, x, y, scaleX, scaleY)

func supportsSliderRotation_0():
    return true

func rotateSlider_5(graphics, zoom, angle, centerX, centerY):
    if (not (J.jinstanceof(graphics, "SwtDisplayGraphics"))):
        return
    var jcN96838 = EclipseDisplay.getDefault_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var matrix = EclipseTransform.new().jinit_EclipseTransform_1(jcN96838)
    if jexc_pending[0] and JThrowable.pending != null: return
    while true:
        var swt = graphics
        var util = GDUtil.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        var scale = J.jtofloat(zoom)
        var jcN97109 = util.SceneWindowWidth_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN97160 = util.SceneWindowHeight_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        matrix.setElements_6(scale, 0.0, 0.0, scale, J.jtofloat(J.jtofloat(J.jtofloat(jcN97109) * (J.jtofloat(1.0 - scale))) / 2.0), J.jtofloat(J.jtofloat(J.jtofloat(jcN97160) * (J.jtofloat(1.0 - scale))) / 2.0))
        if jexc_pending[0] and JThrowable.pending != null: break
        matrix.translate_2(centerX, centerY)
        if jexc_pending[0] and JThrowable.pending != null: break
        matrix.rotate_1(float(angle))
        if jexc_pending[0] and JThrowable.pending != null: break
        matrix.translate_2(J.jint(-centerX), J.jint(-centerY))
        if jexc_pending[0] and JThrowable.pending != null: break
        swt.g.setTransform_1(matrix)
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if true:
        var jfxN96875 = JThrowable.take() if jexc_pending[0] else null
        matrix.dispose_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        if jfxN96875 != null: JThrowable.jraise(jfxN96875)
    if jexc_pending[0] and JThrowable.pending != null: return
func rotateSlider_5_Graphics_double_int_int_int(graphics, zoom, angle, centerX, centerY):
    return rotateSlider_5(graphics, zoom, angle, centerX, centerY)

func supportsWidthScale_0():
    return true

func scaleWidth_3(graphics, widthScale, originX):
    if (not (J.jinstanceof(graphics, "SwtDisplayGraphics"))):
        return graphics
    return WidthGraphics.new().jinit_WidthGraphics_3(graphics, widthScale, originX)
func scaleWidth_3_Graphics_float_int(graphics, widthScale, originX):
    return scaleWidth_3(graphics, widthScale, originX)

func reflect_4(graphics, zoom, y, height):
    if (not (J.jinstanceof(graphics, "SwtDisplayGraphics"))):
        return
    var jcN99022 = EclipseDisplay.getDefault_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var matrix = EclipseTransform.new().jinit_EclipseTransform_1(jcN99022)
    if jexc_pending[0] and JThrowable.pending != null: return
    while true:
        var util = GDUtil.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        var scale = J.jtofloat(zoom)
        var jcN99244 = util.SceneWindowWidth_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN99299 = util.SceneWindowHeight_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        matrix.setElements_6(scale, 0.0, 0.0, (-scale), J.jtofloat(J.jtofloat(J.jtofloat(jcN99244) * (J.jtofloat(1.0 - scale))) / 2.0), J.jtofloat(J.jtofloat(J.jtofloat(J.jtofloat(jcN99299) * (J.jtofloat(1.0 - scale))) / 2.0) + J.jtofloat(J.jtofloat(((((int((((int(2 * y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * scale)))
        if jexc_pending[0] and JThrowable.pending != null: break
        (graphics).g.setTransform_1(matrix)
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if true:
        var jfxN99059 = JThrowable.take() if jexc_pending[0] else null
        matrix.dispose_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        if jfxN99059 != null: JThrowable.jraise(jfxN99059)
    if jexc_pending[0] and JThrowable.pending != null: return
func reflect_4_Graphics_double_int_int(graphics, zoom, y, height):
    return reflect_4(graphics, zoom, y, height)

func transform_2(graphics, zoom):
    if (not (J.jinstanceof(graphics, "SwtDisplayGraphics"))):
        return
    var jcN99648 = EclipseDisplay.getDefault_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var matrix = EclipseTransform.new().jinit_EclipseTransform_1(jcN99648)
    if jexc_pending[0] and JThrowable.pending != null: return
    while true:
        var util = GDUtil.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        var scale = J.jtofloat(zoom)
        var jcN99865 = util.SceneWindowWidth_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN99916 = util.SceneWindowHeight_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        matrix.setElements_6(scale, 0.0, 0.0, scale, J.jtofloat(J.jtofloat(J.jtofloat(jcN99865) * (J.jtofloat(1.0 - scale))) / 2.0), J.jtofloat(J.jtofloat(J.jtofloat(jcN99916) * (J.jtofloat(1.0 - scale))) / 2.0))
        if jexc_pending[0] and JThrowable.pending != null: break
        (graphics).g.setTransform_1(matrix)
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if true:
        var jfxN99685 = JThrowable.take() if jexc_pending[0] else null
        matrix.dispose_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        if jfxN99685 != null: JThrowable.jraise(jfxN99685)
    if jexc_pending[0] and JThrowable.pending != null: return
func transform_2_Graphics_double(graphics, zoom):
    return transform_2(graphics, zoom)
class WidthGraphics extends SwtDisplayGraphics:
    const jinterfaces_WidthGraphics = " "
    const jclassname_WidthGraphics = "org.allbinary.game.init.WidthGraphics"
    var scale_pWidthGraphics = 0.0
    var origin_pWidthGraphics = 0
    
    func jfields_WidthGraphics():
        return self
    
    func jinit_WidthGraphics_3(graphics, scale, origin):
        var jrN97642 = graphics.g
        var jcN97658 = graphics.getImage_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        super.jinit_SwtDisplayGraphics_2(jrN97642, jcN97658)
        self.jfields_WidthGraphics()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.scale_pWidthGraphics = scale
        self.origin_pWidthGraphics = origin
        return self
    
    func drawImage_4(image, x, y, anchor):
        var sourceWidth = image.getWidth_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var height = image.getHeight_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var width = Math.round_f(J.jtofloat(J.jtofloat(sourceWidth) * self.scale_pWidthGraphics))
        if jexc_pending[0] and JThrowable.pending != null: return
        if (width <= 0):
            return
        var left = (((int(self.origin_pWidthGraphics + Math.round_f(J.jtofloat(J.jtofloat(((((int(x - self.origin_pWidthGraphics) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * self.scale_pWidthGraphics))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
        var dx = (width if (((anchor & Graphics.jget_RIGHT())) != 0) else (J.jdiv(width, 2) if (((anchor & Graphics.jget_HCENTER())) != 0) else 0))
        var dy = (height if (((anchor & Graphics.jget_BOTTOM())) != 0) else (J.jdiv(height, 2) if (((anchor & Graphics.jget_VCENTER())) != 0) else 0))
        var jcN98447 = image.getImage_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.g.drawImage_9(jcN98447, 0, 0, sourceWidth, height, (((int(left - dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y - dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), width, height)
        if jexc_pending[0] and JThrowable.pending != null: return
    func drawImage_4_Image_int_int_int(image, x, y, anchor):
        return drawImage_4(image, x, y, anchor)

