# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# package org.microemu.app

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- BareMain/jm_main2 [& args] (JR/call jfile "./BareMain" "jm_main2" args))

# Java class NativeBareMain
(var jproto nil)
(var jnew_0 nil)
(var jm_main nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "NativeBareMain" :jname "org.microemu.app.NativeBareMain"} jproto))
    this))

    
(set jm_main (fn jm_main [_args]
        (BareMain/jm_main2 _args "GDGameDesktopMIDlet" "/gd_icon.ico" 1280 720 false false)))

(set jproto @{:java-type "NativeBareMain" :java-interfaces [] })


