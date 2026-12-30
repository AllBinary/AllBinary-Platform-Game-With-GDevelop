-- Generated Code Do Not Modify
-- package org.allbinary.animation.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_level : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.call this "initImageCache_2" #[(<- JR.callStatic "ImageCacheFactory" "getInstance_0" #[]), l_level])
    pure JV.null


def m_initImageCache_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageCache : JV := (JR.arg jargs 0)
    let mut l_level : JV := (JR.asI (JR.arg jargs 1))
    if JR.truth (<- JR.callInherited this "GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory" "isInitialized_0" #[]) then
        return JV.null
    let mut l_portion : JV := (JR.asI (JV.int 120))
    let mut l_loadingString : JV := (<- JR.concat (<- JR.callInherited this "GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory" "toString_0" #[]) (JV.str " Loading: "))
    let mut l_index : JV := (JR.asI (JV.int 0))
    let mut l_progressCanvas : JV := (<- JR.callStatic "ProgressCanvasFactory" "getInstance_0" #[])
    let jtemp4 : JV := l_index
    l_index := (JR.inc jtemp4)
    let _ := (<- JR.call l_progressCanvas "addNormalPortion_2" #[l_portion, (<- JR.concat l_loadingString jtemp4)])
    let _ := (<- JR.call this "addRectangles_0" #[])
    let jtemp5 : JV := l_index
    l_index := (JR.inc jtemp5)
    let _ := (<- JR.call l_progressCanvas "addNormalPortion_2" #[l_portion, (<- JR.concat l_loadingString jtemp5)])
    let _ := (<- JR.callSuper "BaseResourceAnimationInterfaceFactoryInterfaceFactory" this "init_1" #[l_level])
    pure JV.null


def m_isLoadingLevel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_level : JV := (JR.asI (JR.arg jargs 0))
    if JR.truth (<- JR.cand (<- JR.gt l_level (JV.int 0)) (do pure (<- JR.lt l_level (<- JR.sub (<- JR.getStatic "Integer" "MAX_VALUE") (JV.int 100))))) then
        return (JV.bool true)
    else
        return (<- JR.callSuper "BaseResourceAnimationInterfaceFactoryInterfaceFactory" this "isLoadingLevel_1" #[l_level])
    pure JV.null


def m_isFeature_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_features : JV := (<- JR.callStatic "Features" "getInstance_0" #[])
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.call l_features "isFeature_1" #[(<- JR.getField (<- JR.callStatic "GraphicsFeatureFactory" "getInstance_0" #[]) "IMAGE_GRAPHICS")]) (do pure (<- JR.call l_features "isFeature_1" #[(<- JR.getField (<- JR.callStatic "GraphicsFeatureFactory" "getInstance_0" #[]) "IMAGE_TO_ARRAY_GRAPHICS")]))) (do pure (JR.not (<- JR.call l_features "isDefault_1" #[(<- JR.getField (<- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[]) "OPENGL")])))) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_addRectangles_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "BaseResourceAnimationInterfaceFactoryInterfaceFactory" this #[l_name, (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashtable_0" #[]), (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashtable_0" #[]), (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashtable_0" #[])]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory",
    javaName := "org.allbinary.animation.image.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory",
    super := "BaseResourceAnimationInterfaceFactoryInterfaceFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("DEFAULT_IMAGE_ANIMATIONS", (JV.str "Image Animations"))],
    methods := #[
        ("init_1", #["int"], false, m_init_1), 
        ("initImageCache_2", #["ImageCache", "int"], false, m_initImageCache_2), 
        ("isLoadingLevel_1", #["int"], false, m_isLoadingLevel_1), 
        ("isFeature_0", #[], false, m_isFeature_0), 
        ("addRectangles_0", #[], false, m_addRectangles_0), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory


