# Generated Code Do Not Modify
# package org.allbinary.game.configuration
class_name GDGameGameFeatures
extends JObject

const jinterfaces_GDGameGameFeatures = " InitInterface "
const jclassname_GDGameGameFeatures = "org.allbinary.game.configuration.GDGameGameFeatures"
var GRAPHICS_OPTIONS_pGDGameGameFeatures = "Graphics Options"

func jfields_GDGameGameFeatures():
    return self

func jinit_GDGameGameFeatures_0():
    super.jinit_JObject_0()
    self.jfields_GDGameGameFeatures()
    pass
    return self

func init_0():
    var sensorFeatureFactory = SensorFeatureFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var gameFeatureFactory = GameFeatureFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var gameConfigurationSingleton = GameConfigurationSingleton.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var gameConfigurationCentral = GameConfigurationCentral.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    gameConfigurationSingleton.add_1(gameConfigurationCentral.VIBRATION)
    if JThrowable.any_pending and JThrowable.pending != null: return
    gameConfigurationSingleton.add_1(gameConfigurationCentral.ORIENTATION)
    if JThrowable.any_pending and JThrowable.pending != null: return
    gameConfigurationSingleton.add_1(gameConfigurationCentral.SPEED)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var multipleList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    multipleList.add_1(gameFeatureFactory.SOUND)
    if JThrowable.any_pending and JThrowable.pending != null: return
    multipleList.add_1(gameFeatureFactory.SCREEN_SHAKE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    GameFeatureChoiceGroups.getMultipleInstance_0().add_2(self.GRAPHICS_OPTIONS_pGDGameGameFeatures, multipleList)
    if JThrowable.any_pending and JThrowable.pending != null: return

