#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.animation.image

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- OpenGLFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" "jm_getInstance" args))
(import ../../../../org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory :as BaseResourceAnimationInterfaceFactoryInterfaceFactory)
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- GraphicsFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/GraphicsFeatureFactory" "jm_getInstance" args))
(defn- ProgressCanvasFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" "jm_getInstance" args))
(defn- ImageCacheFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/image/ImageCacheFactory" "jm_getInstance" args))
(defn- StdUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/StdUtil" "jm_getInstance" args))
(import ../../../../java/lang/Integer :as Integer)

# Java class GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory
(var jproto nil)
(var jcell_DEFAULT_IMAGE_ANIMATIONS :jnone)
(var jstatic_DEFAULT_IMAGE_ANIMATIONS nil)
(var jsetstatic_DEFAULT_IMAGE_ANIMATIONS nil)
(var jnew_1 nil)
(var jm_init nil)
(var jm_initImageCache nil)
(var jm_isLoadingLevel nil)
(var jm_isFeature nil)
(var jm_addRectangles nil)

(set jstatic_DEFAULT_IMAGE_ANIMATIONS (fn jstatic_DEFAULT_IMAGE_ANIMATIONS []
  (when (= jcell_DEFAULT_IMAGE_ANIMATIONS :jnone) (set jcell_DEFAULT_IMAGE_ANIMATIONS "Image Animations"))
  jcell_DEFAULT_IMAGE_ANIMATIONS))
(set jsetstatic_DEFAULT_IMAGE_ANIMATIONS (fn jsetstatic_DEFAULT_IMAGE_ANIMATIONS [value] (set jcell_DEFAULT_IMAGE_ANIMATIONS value)))

    
(set jnew_1 (fn jnew_1 [_name]
    (var this (JR/constructorTable @{:jclass "GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory" :jname "org.allbinary.animation.image.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory"} jproto))
        (JR/initReceiver this BaseResourceAnimationInterfaceFactoryInterfaceFactory/jproto BaseResourceAnimationInterfaceFactoryInterfaceFactory/jnew_4 _name (JR/invoke (StdUtil/jm_getInstance) :jm_createHashtable) (JR/invoke (StdUtil/jm_getInstance) :jm_createHashtable) (JR/invoke (StdUtil/jm_getInstance) :jm_createHashtable))
    this))
    
(set jm_init (fn jm_init [this _level]
        (JR/invoke this :jm_initImageCache (ImageCacheFactory/jm_getInstance) _level)))
    
(set jm_initImageCache (fn jm_initImageCache [this _imageCache _level]
        (if (JR/invoke this :jm_isInitialized)
            (do
            (break)))
        (var _portion 120)
        (var _loadingString (string (JR/invoke this :jm_toString) " Loading: "))
        (var _index 0)
        (var _progressCanvas (ProgressCanvasFactory/jm_getInstance))
        (JR/invoke _progressCanvas :jm_addNormalPortion _portion (string _loadingString (JR/str (do (def jold _index) (set _index (JR/i32 (+ _index 1))) jold))))
        (JR/invoke this :jm_addRectangles)
        (JR/invoke _progressCanvas :jm_addNormalPortion _portion (string _loadingString (JR/str (do (def jold _index) (set _index (JR/i32 (+ _index 1))) jold))))
        (JR/invokeFrom BaseResourceAnimationInterfaceFactoryInterfaceFactory/jproto this :jm_init _level)))
    
(set jm_isLoadingLevel (fn jm_isLoadingLevel [this _level]
        (if (and (> _level 0) (< _level (JR/i32 (- (Integer/jstatic_MAX_VALUE) 100))))
            (do
            (break true))
            (do
            (break (JR/invokeFrom BaseResourceAnimationInterfaceFactoryInterfaceFactory/jproto this :jm_isLoadingLevel _level))))))
    
(set jm_isFeature (fn jm_isFeature [this]
        (var _features (Features/jm_getInstance))
        (if (and (and (JR/invoke _features :jm_isFeature ((GraphicsFeatureFactory/jm_getInstance) :f_IMAGE_GRAPHICS)) (JR/invoke _features :jm_isFeature ((GraphicsFeatureFactory/jm_getInstance) :f_IMAGE_TO_ARRAY_GRAPHICS))) (not (JR/invoke _features :jm_isDefault ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL))))
            (do
            (break true))
            (do
            (break false)))))
    
(set jm_addRectangles (fn jm_addRectangles [this]
    nil))

(set jproto (table/setproto @{:java-type "GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory" :java-interfaces [] :jm_init jm_init :jm_init_1 jm_init :jm_initImageCache jm_initImageCache :types_jm_initImageCache_2 ["Any" "ImageCache" "INT" ]  :jm_initImageCache_2 jm_initImageCache :jm_isLoadingLevel jm_isLoadingLevel :jm_isLoadingLevel_1 jm_isLoadingLevel :jm_isFeature jm_isFeature :jm_isFeature_0 jm_isFeature :jm_addRectangles jm_addRectangles :jm_addRectangles_0 jm_addRectangles} BaseResourceAnimationInterfaceFactoryInterfaceFactory/jproto))


