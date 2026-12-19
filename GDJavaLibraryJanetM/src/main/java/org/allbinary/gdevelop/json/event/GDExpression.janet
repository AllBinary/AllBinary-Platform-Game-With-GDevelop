# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class GDExpression
(var jproto nil)
(var jnew_1 nil)
(var jm_toString nil)

    
(set jnew_1 (fn jnew_1 [_plainString]
    (var this (JR/constructorTable @{:jclass "GDExpression" :jname "org.allbinary.gdevelop.json.event.GDExpression" :f_plainString nil} jproto))
    
        (set (this :f_plainString) _plainString)
    this))
    
(set jm_toString (fn jm_toString [this]
        (this :f_plainString)))

(set jproto @{:java-type "GDExpression" :java-interfaces [] :jm_toString jm_toString :jm_toString_0 jm_toString})


