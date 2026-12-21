;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.extensions

(ns GDPlatformExtension)

(JR/register 'GDPlatformExtension 'GDBehaviorMetadata '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GDPlatformExtension/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :NAMESPACE_SEP nil)
    (JR/fset this :NAMESPACE_SEP "::")
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDPlatformExtension/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
        (GDBehaviorMetadata/jinit_10 this (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING) (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING) (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING) (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING) (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING) (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING) (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING) (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING) (JR/sget 'GDProjectBehavior "NULL_GDBEHAVIOR") (JR/sget 'GDProjectBehaviorsSharedData "NULL_GDBEHAVIORSHAREDDATA")) (jinitfields this))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDPlatformExtension)] (jinit_0 o) o))



