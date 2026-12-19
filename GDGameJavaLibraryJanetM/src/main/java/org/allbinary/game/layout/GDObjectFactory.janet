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
# package org.allbinary.game.layout

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class GDObjectFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_get nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDObjectFactory" :jname "org.allbinary.game.layout.GDObjectFactory"} jproto))
    this))

    
(set jm_get (fn jm_get [this _width _height _name]
        (error (JR/newException "RuntimeException"))))

(set jproto @{:java-type "GDObjectFactory" :java-interfaces [] :jm_get jm_get :types_jm_get_3 ["Any" "INT" "INT" "String" ]  :jm_get_3 jm_get})


