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

(ns GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory)

(JR/register 'GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory 'GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

    
(defn jinit_0 [this]
  (let []
        (GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jinit_1 this "Early OpenGL Image Animations") (jinitfields this))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory)] (jinit_0 o) o))

    
(defn jm_init_1 [this p_level]
  (let [ l_level p_level]
        (JR/invoke-super 'GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory this :jm_initImageCache_2 (JR/scall 'OpenGLImageCacheFactory :jm_getInstance_0) l_level)))
(JR/signature 'GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_init_1 "I" 'jm_init_1)

    
(defn jm_isFeature_0 [this]
  (let [ l_features (volatile! nil)]
        (vreset! l_features (JR/scall 'Features :jm_getInstance_0))
        (if (and (and (JR/invoke @l_features :jm_isFeature_1 (JR/fget (JR/scall 'GraphicsFeatureFactory :jm_getInstance_0) :IMAGE_GRAPHICS)) (JR/invoke @l_features :jm_isFeature_1 (JR/fget (JR/scall 'GraphicsFeatureFactory :jm_getInstance_0) :IMAGE_TO_ARRAY_GRAPHICS))) (JR/invoke @l_features :jm_isDefault_1 (JR/fget (JR/scall 'OpenGLFeatureFactory :jm_getInstance_0) :OPENGL)))
            (do
            true)
            (do
            false))))



