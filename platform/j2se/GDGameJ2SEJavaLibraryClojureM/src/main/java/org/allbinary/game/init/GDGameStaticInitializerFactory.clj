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

(ns GDGameStaticInitializerFactory)

(JR/register 'GDGameStaticInitializerFactory 'BasicBuildGameInitializerFactory '[])

(def jsv_STATIC (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_STATIC [] (JR/ensure-init jclinit-state jclinit) @jsv_STATIC)
(defn jstatic_set_STATIC [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_STATIC v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_STATIC (J2MEGDGameStaticInitializer/jnew_2 (JR/afrom "Object" 1 [(GDGameJ2MEEarlyResourceInitialization/jnew_0) (GDGameResourceInitialization/jnew_0) (GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization/jnew_0) (GDGameJ2MEAnimationInterfaceFactoryResourceInitialization/jnew_0)]) 15))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  (BasicBuildGameInitializerFactory/jinit_0 this)
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDGameStaticInitializerFactory)] (jinit_0 o) o))

    
(defn jm_getInstance_0 [this]
  (let []
        (GDGameStaticInitializerFactory/jstatic_STATIC)))



