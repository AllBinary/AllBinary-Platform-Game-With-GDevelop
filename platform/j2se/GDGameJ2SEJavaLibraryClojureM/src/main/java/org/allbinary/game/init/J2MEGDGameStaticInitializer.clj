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

(ns J2MEGDGameStaticInitializer)

(JR/register 'J2MEGDGameStaticInitializer 'GDGameStaticInitializer '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

    
(defn jinit_2 [this p_resourceInitializationArray p_portion]
  (let [ l_resourceInitializationArray p_resourceInitializationArray l_portion p_portion]
        (GDGameStaticInitializer/jinit_2 this l_resourceInitializationArray l_portion) (jinitfields this))
  this)

(defn jnew_2 [p_resourceInitializationArray p_portion ]
  (let [o (JR/alloc 'J2MEGDGameStaticInitializer)] (jinit_2 o p_resourceInitializationArray p_portion) o))

    
(defn jm_initFeatureResources_0 [this]
  (let []
        (JR/invoke (JR/scall 'FeaturedAnimationInterfaceFactoryInterfaceFactory :jm_getInstance_0) :jm_add_1 (GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory/jnew_1 (JR/sget 'GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory "DEFAULT_IMAGE_ANIMATIONS")))))



