;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;;  
;; Generated Code Do Not Modify
;; package org.allbinary.animation.image

(ns GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)

(JR/register 'GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory 'BaseResourceAnimationInterfaceFactoryInterfaceFactory '[])

(def jsv_DEFAULT_EARLY_IMAGE_ANIMATIONS (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_DEFAULT_EARLY_IMAGE_ANIMATIONS [] (JR/ensure-init jclinit-state jclinit) @jsv_DEFAULT_EARLY_IMAGE_ANIMATIONS)
(defn jstatic_set_DEFAULT_EARLY_IMAGE_ANIMATIONS [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_DEFAULT_EARLY_IMAGE_ANIMATIONS v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_DEFAULT_EARLY_IMAGE_ANIMATIONS "Early Image Animations")
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

    
(defn jinit_1 [this p_name]
  (let [ l_name p_name]
        (BaseResourceAnimationInterfaceFactoryInterfaceFactory/jinit_4 this l_name (JR/invoke (JR/scall 'StdUtil :jm_getInstance_0) :jm_createHashtable_0) (JR/invoke (JR/scall 'StdUtil :jm_getInstance_0) :jm_createHashtable_0) (JR/invoke (JR/scall 'StdUtil :jm_getInstance_0) :jm_createHashtable_0)) (jinitfields this))
  this)

(defn jnew_1 [p_name ]
  (let [o (JR/alloc 'GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)] (jinit_1 o p_name) o))

    
(defn jm_init_1 [this p_level]
  (let [ l_level p_level]
        (JR/invoke this :jm_initImageCache_2 (JR/scall 'ImageCacheFactory :jm_getInstance_0) l_level)))
(JR/signature 'GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_init_1 "I" 'jm_init_1)

    
(defn jm_initImageCache_2 [this p_imageCache p_level]
  (let [ l_imageCache p_imageCache l_level p_level](JR/method
        (if (JR/invoke this :jm_isInitialized_0)
            (do
            (JR/jreturn)))
        (JR/invoke-super 'BaseResourceAnimationInterfaceFactoryInterfaceFactory this :jm_init_1 l_level))))
(JR/signature 'GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_initImageCache_2 "Lorg/allbinary/image/ImageCache;I" 'jm_initImageCache_2)

    
(defn jm_isFeature_0 [this]
  (let [ l_features (volatile! nil)]
        (vreset! l_features (JR/scall 'Features :jm_getInstance_0))
        (if (and (and (JR/invoke @l_features :jm_isFeature_1 (JR/fget (JR/scall 'GraphicsFeatureFactory :jm_getInstance_0) :IMAGE_GRAPHICS)) (JR/invoke @l_features :jm_isFeature_1 (JR/fget (JR/scall 'GraphicsFeatureFactory :jm_getInstance_0) :IMAGE_TO_ARRAY_GRAPHICS))) (not (JR/invoke @l_features :jm_isDefault_1 (JR/fget (JR/scall 'OpenGLFeatureFactory :jm_getInstance_0) :OPENGL))))
            (do
            true)
            (do
            false))))

    
(defn jm_isLoadingLevel_1 [this p_level]
  (let [ l_level p_level]
        (if (JR/eq l_level (JR/invoke (JR/fget (JR/scall 'ResourceLoadingLevelFactory :jm_getInstance_0) :LOAD_EARLY) :jm_getLevel_0))
            (do
            true)
            (do
            (JR/invoke-super 'BaseResourceAnimationInterfaceFactoryInterfaceFactory this :jm_isLoadingLevel_1 l_level)))))
(JR/signature 'GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_isLoadingLevel_1 "I" 'jm_isLoadingLevel_1)

    
(defn jm_addRectangles_0 [this]
  (let []
        nil))



