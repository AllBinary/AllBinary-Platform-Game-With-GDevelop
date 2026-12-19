# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../../org/allbinary/gdevelop/json/GDObject :as GDObject)
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" "jm_getInstance" args))

# Java class GDParticleSystemParticleEmitterObject
(var jproto nil)
(var jnew_2 nil)

    
(set jnew_2 (fn jnew_2 [_type _jsonObject]
    (var this (JR/constructorTable @{:jclass "GDParticleSystemParticleEmitterObject" :jname "org.allbinary.gdevelop.extensions.builtin.sprite.GDParticleSystemParticleEmitterObject"} jproto))
        (JR/initReceiver this GDObject/jproto GDObject/jnew_2 _type _jsonObject)
        (var _projectStrings (GDProjectStrings/jm_getInstance))
    this))

(set jproto (table/setproto @{:java-type "GDParticleSystemParticleEmitterObject" :java-interfaces [] } GDObject/jproto))


