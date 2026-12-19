# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.resource

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./GDResource :as GDResource)

# Java class GDBitmapFontResource
(var jproto nil)
(var jnew_2 nil)

    
(set jnew_2 (fn jnew_2 [_kind _jsonObject]
    (var this (JR/constructorTable @{:jclass "GDBitmapFontResource" :jname "org.allbinary.gdevelop.json.resource.GDBitmapFontResource"} jproto))
        (JR/initReceiver this GDResource/jproto GDResource/jnew_2 _kind _jsonObject)
    this))

(set jproto (table/setproto @{:java-type "GDBitmapFontResource" :java-interfaces [] } GDResource/jproto))


