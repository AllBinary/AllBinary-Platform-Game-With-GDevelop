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
  (JR/fdefault this :platformGameInitialized false)
  this)

    
(defn jinit_2 [this p_resourceInitializationArray p_portion]
  (let [ l_resourceInitializationArray p_resourceInitializationArray l_portion p_portion]
        (GDGameStaticInitializer/jinit_2 this l_resourceInitializationArray l_portion) (jinitfields this))
  this)

(defn jnew_2 [p_resourceInitializationArray p_portion ]
  (let [o (JR/alloc 'J2MEGDGameStaticInitializer)] (jinit_2 o p_resourceInitializationArray p_portion) o))

    
(defn jm_initKey_1 [this p_portion]
  (let [ l_portion p_portion]
        (JR/invoke-super 'GDGameStaticInitializer this :jm_initKey_1 l_portion)))
(JR/signature 'J2MEGDGameStaticInitializer :jm_initKey_1 "I" 'jm_initKey_1)

    
(defn jm_init_3 [this p_abeClientInformation p_commandListener p_level]
  (let [ l_abeClientInformation p_abeClientInformation l_commandListener p_commandListener l_level p_level](JR/method
        (JR/invoke-super 'GDGameStaticInitializer this :jm_init_3 l_abeClientInformation l_commandListener l_level)
        (if (JR/invoke this :jm_isPlatformGameInitialized_0)
            (do
            (JR/jreturn)))
        (JR/invoke this :jm_setPlatformGameInitialized_1 true)
        (JR/invoke (JR/scall 'ProgressCanvasFactory :jm_getInstance_0) :jm_addNormalPortion_2 50 "Game Options")
        (JR/invoke (GDGameGameFeatures/jnew_0) :jm_init_0))))
(JR/signature 'J2MEGDGameStaticInitializer :jm_init_3 "Lorg/allbinary/logic/system/security/licensing/AbeClientInformationInterface;Ljavax/microedition/lcdui/CommandListener;I" 'jm_init_3)

    
(defn jm_setPlatformGameInitialized_1 [this p_platformGameInitialized]
  (let [ l_platformGameInitialized p_platformGameInitialized]
        (JR/fset this :platformGameInitialized l_platformGameInitialized)))
(JR/signature 'J2MEGDGameStaticInitializer :jm_setPlatformGameInitialized_1 "Z" 'jm_setPlatformGameInitialized_1)

    
(defn jm_isPlatformGameInitialized_0 [this]
  (let []
        (JR/fget this :platformGameInitialized)))



