# Generated Code Do Not Modify
# package org.allbinary.game.init
class_name J2MEGDGameStaticInitializer
extends GDGameStaticInitializer

const jinterfaces_J2MEGDGameStaticInitializer = " "
const jclassname_J2MEGDGameStaticInitializer = "org.allbinary.game.init.J2MEGDGameStaticInitializer"
var platformGameInitialized_pJ2MEGDGameStaticInitializer = false

func jfields_J2MEGDGameStaticInitializer():
    return self

func jinit_J2MEGDGameStaticInitializer_2(resourceInitializationArray, portion):
    super.jinit_GDGameStaticInitializer_2(resourceInitializationArray, portion)
    self.jfields_J2MEGDGameStaticInitializer()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func initKey_1(portion):
    super.initKey_1(portion)
    if JThrowable.any_pending and JThrowable.pending != null: return

func init_3(abeClientInformation, commandListener, level):
    super.init_3(abeClientInformation, commandListener, level)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if isPlatformGameInitialized_0():
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    setPlatformGameInitialized_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    ProgressCanvasFactory.getInstance_0().addNormalPortion_2(50, "Game Options")
    if JThrowable.any_pending and JThrowable.pending != null: return
    GDGameGameFeatures.new().jinit_GDGameGameFeatures_0().init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func setPlatformGameInitialized_1(platformGameInitialized):
    self.platformGameInitialized_pJ2MEGDGameStaticInitializer = platformGameInitialized

func isPlatformGameInitialized_0():
    return self.platformGameInitialized_pJ2MEGDGameStaticInitializer

