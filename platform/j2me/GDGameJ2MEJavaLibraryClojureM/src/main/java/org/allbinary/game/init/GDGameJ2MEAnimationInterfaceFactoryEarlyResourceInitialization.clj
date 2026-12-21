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
;; package org.allbinary.game.init

(ns GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization)

(JR/register 'GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization 'ResourceInitialization '[])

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
    (ResourceInitialization/jinit_0 this) (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization)] (jinit_0 o) o))

    
(defn jm_init_0 [this]
  (let [ l_featuredAnimationInterfaceFactoryInterfaceFactory (volatile! nil)]
        (vreset! l_featuredAnimationInterfaceFactoryInterfaceFactory (JR/scall 'FeaturedAnimationInterfaceFactoryInterfaceFactory :jm_getInstance_0))
        (JR/invoke @l_featuredAnimationInterfaceFactoryInterfaceFactory :jm_add_1 (GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jnew_1 (JR/sget 'GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory "DEFAULT_EARLY_IMAGE_ANIMATIONS")))
        (JR/invoke @l_featuredAnimationInterfaceFactoryInterfaceFactory :jm_add_1 (GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory/jnew_0))))



