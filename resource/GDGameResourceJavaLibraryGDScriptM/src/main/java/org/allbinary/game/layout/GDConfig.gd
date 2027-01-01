# Generated Code Do Not Modify
# package org.allbinary.game.layout
class_name GDConfig
extends JObject

const jinterfaces_GDConfig = " "
const jclassname_GDConfig = "org.allbinary.game.layout.GDConfig"
var fingerControls_pGDConfig = false
var exactText_pGDConfig = false
static var instance = null
static func jget_instance():
    jclinit_GDConfig()
    return instance
static func jset_instance(value):
    jclinit_GDConfig()
    instance = value
    return value

static var jclinitstate_GDConfig = false
static func jclinit_GDConfig():
    if jclinitstate_GDConfig:
        return
    jclinitstate_GDConfig = true
    instance = GDConfig.new().jinit_GDConfig_0()

func jfields_GDConfig():
    return self

func jinit_GDConfig_0():
    jclinit_GDConfig()
    super.jinit_JObject_0()
    self.jfields_GDConfig()
    return self

static func getInstance_0():
    jclinit_GDConfig()
    return GDConfig.instance

func getScale_0():
    if AndroidUtil.isAndroid_0():
        return 0.75
    else:
        return 1.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0

func getScale2_0():
    if AndroidUtil.isAndroid_0():
        return 0.75
    else:
        return 2.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0

func getInverseScale_0():
    if AndroidUtil.isAndroid_0():
        return 1.0
    else:
        return 0.75
    if jexc_pending[0] and JThrowable.pending != null: return 0.0

func getScaleHack_0():
    if ((SWTUtil.jget_isSWT() or AndroidUtil.isAndroid_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return 2
    elif jexc_pending[0] and JThrowable.pending != null: return 0
    else:
        return 3
    if jexc_pending[0] and JThrowable.pending != null: return 0

func getFontScale_1(fontSize):
    if AndroidUtil.isAndroid_0():
        return fontSize
    else:
        return J.jtofloat(fontSize / 2.0)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0

func getGameScale_3(androidScale, htmlScale, j2seScale):
    if AndroidUtil.isAndroid_0():
        return androidScale
    else:
        if J2MEUtil.isHTML_0():
            return htmlScale
        else:
            return j2seScale
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0

func setFingerControls_1(fingerControls):
    self.fingerControls_pGDConfig = fingerControls

func isFingerControls_0():
    return self.fingerControls_pGDConfig

func setExactText_1(exactText):
    self.exactText_pGDConfig = exactText

func getTextScale_1(layoutScale):
    return (1.0 if self.exactText_pGDConfig else getScaleThreed_1(layoutScale))

func getScaleThreed_1(layoutScale):
    var features = Features.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var openGLFeatureFactory = OpenGLFeatureFactory.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var isThreed = false
    var jcN72678 = features.isFeature_1(openGLFeatureFactory.OPENGL_2D_AND_3D)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if ((jcN72678 or features.isFeature_1(openGLFeatureFactory.OPENGL_3D))) and not (jexc_pending[0] and JThrowable.pending != null):
        isThreed = true
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if ((AndroidUtil.isAndroid_0() and isThreed)) and not (jexc_pending[0] and JThrowable.pending != null):
        return layoutScale
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    else:
        return 1.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0

