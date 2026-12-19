# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))

# Java class GDPoint
(var jproto nil)
(var jnew_1 nil)

    
(set jnew_1 (fn jnew_1 [_jsonObject]
    (var this (JR/constructorTable @{:jclass "GDPoint" :jname "org.allbinary.gdevelop.extensions.builtin.sprite.GDPoint" :f_logUtil nil :f_name nil :f_automatic false :f_x 0 :f_y 0} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    
    
    
    
        (var _projectStrings (GDProjectStrings/jm_getInstance))
        (set (this :f_name) (JR/invoke _jsonObject :jm_getString (_projectStrings :f_NAME)))
        (var _automatic false)
        (if (JR/invoke _jsonObject :jm_has (_projectStrings :f_AUTOMATIC))
            (do
            (set _automatic (JR/invoke _jsonObject :jm_getBoolean (_projectStrings :f_AUTOMATIC)))))
        (set (this :f_automatic) _automatic)
        (set (this :f_x) (JR/invoke _jsonObject :jm_getInt (_projectStrings :f_X)))
        (set (this :f_y) (JR/invoke _jsonObject :jm_getInt (_projectStrings :f_Y)))
    this))

(set jproto @{:java-type "GDPoint" :java-interfaces [] })


