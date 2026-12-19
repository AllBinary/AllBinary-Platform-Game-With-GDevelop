# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" "jm_getInstance" args))
(import ../../../../../../org/allbinary/gdevelop/json/event/GDEvent :as GDEvent)
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))

# Java class GDCommentEvent
(var jproto nil)
(var jnew_2 nil)

    
(set jnew_2 (fn jnew_2 [_type _jsonObject]
    (var this (JR/constructorTable @{:jclass "GDCommentEvent" :jname "org.allbinary.gdevelop.json.event.builtin.GDCommentEvent" :f_r 0 :f_g 0 :f_b 0 :f_textR 0 :f_textG 0 :f_textB 0 :f_comment1 nil :f_comment2 nil} jproto))
        (JR/initReceiver this GDEvent/jproto GDEvent/jnew_2 _type _jsonObject)
    
    
    
    
    
    
    
    
        (var _gdProjectStrings (GDProjectStrings/jm_getInstance))
        (var _colorJSONObject (JR/invoke _jsonObject :jm_getJSONObject (_gdProjectStrings :f_COLOR)))
        (set (this :f_r) (JR/invoke _colorJSONObject :jm_getInt (_gdProjectStrings :f_R)))
        (set (this :f_g) (JR/invoke _colorJSONObject :jm_getInt (_gdProjectStrings :f_G)))
        (set (this :f_b) (JR/invoke _colorJSONObject :jm_getInt (_gdProjectStrings :f_B)))
        (set (this :f_textR) (JR/invoke _colorJSONObject :jm_getInt (_gdProjectStrings :f_TEXT_R)))
        (set (this :f_textG) (JR/invoke _colorJSONObject :jm_getInt (_gdProjectStrings :f_TEXT_G)))
        (set (this :f_textB) (JR/invoke _colorJSONObject :jm_getInt (_gdProjectStrings :f_TEXT_B)))
        (set (this :f_comment1) (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_COMMENT)))
        (if (JR/invoke _jsonObject :jm_has (_gdProjectStrings :f_COMMENT2))
            (do
            (set (this :f_comment2) (JR/invoke _jsonObject :jm_getString (_gdProjectStrings :f_COMMENT2))))
            (do
            (set (this :f_comment2) ((StringUtil/jm_getInstance) :f_NULL_STRING))))
    this))

(set jproto (table/setproto @{:java-type "GDCommentEvent" :java-interfaces [] } GDEvent/jproto))


