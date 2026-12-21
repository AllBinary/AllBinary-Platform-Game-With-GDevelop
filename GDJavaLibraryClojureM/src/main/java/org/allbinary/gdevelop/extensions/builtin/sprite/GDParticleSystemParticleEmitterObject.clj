;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.extensions.builtin.sprite

(ns GDParticleSystemParticleEmitterObject)

(JR/register 'GDParticleSystemParticleEmitterObject 'GDObject '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

    
(defn jinit_2 [this p_type p_jsonObject]
  (let [ l_type p_type l_jsonObject p_jsonObject l_projectStrings (volatile! nil)]
        (GDObject/jinit_2 this l_type l_jsonObject) (jinitfields this)
        (vreset! l_projectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0)))
  this)

(defn jnew_2 [p_type p_jsonObject ]
  (let [o (JR/alloc 'GDParticleSystemParticleEmitterObject)] (jinit_2 o p_type p_jsonObject) o))



