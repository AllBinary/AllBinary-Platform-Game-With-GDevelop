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
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class GDVariableNames
(var jproto nil)
(var jnew_0 nil)
(var jm_getVariableByName nil)
(var jm_setVariableByName nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDVariableNames" :jname "org.allbinary.game.canvas.GDVariableNames"} jproto))
    this))

    
(set jm_getVariableByName (fn jm_getVariableByName [this _name]
    (error (JR/newException "AbstractMethodError" "getVariableByName"))))
    
(set jm_setVariableByName (fn jm_setVariableByName [this _name _value]
    (error (JR/newException "AbstractMethodError" "setVariableByName"))))

(set jproto @{:java-type "GDVariableNames" :java-interfaces [] :jm_getVariableByName jm_getVariableByName :types_jm_getVariableByName_1 ["Any" "String" ]  :jm_getVariableByName_1 jm_getVariableByName :jm_setVariableByName jm_setVariableByName :types_jm_setVariableByName_2 ["Any" "String" "Any" ]  :jm_setVariableByName_2 jm_setVariableByName})


