# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.resource

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/gdevelop/json/GDProjectStrings" "jm_getInstance" args))
(import ./GDResource :as GDResource)

# Java class GDImageResource
(var jproto nil)
(var jnew_2 nil)

    
(set jnew_2 (fn jnew_2 [_kind _jsonObject]
    (var this (JR/constructorTable @{:jclass "GDImageResource" :jname "org.allbinary.gdevelop.json.resource.GDImageResource" :f_smooth false} jproto))
        (JR/initReceiver this GDResource/jproto GDResource/jnew_2 _kind _jsonObject)
    
        (var _gdProjectStrings (GDProjectStrings/jm_getInstance))
        (set (this :f_smooth) (JR/invoke _jsonObject :jm_optBoolean (_gdProjectStrings :f_SMOOTHED) false))
    this))

(set jproto (table/setproto @{:java-type "GDImageResource" :java-interfaces [] } GDResource/jproto))


