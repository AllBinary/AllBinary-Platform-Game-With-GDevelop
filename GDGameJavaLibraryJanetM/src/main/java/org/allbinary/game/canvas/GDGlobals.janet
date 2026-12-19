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
(defn- GroupFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/identification/GroupFactory" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- ArrayUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/util/ArrayUtil" "jm_getInstance" args))

# Java class GDGlobals
(var jproto nil)
(var jnew_0 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDGlobals" :jname "org.allbinary.game.canvas.GDGlobals" :f_nullUtil nil :f_arrayUtil nil :f_groupFactory nil :f_commonStrings nil} jproto))
    (put this :f_nullUtil (NullUtil/jm_getInstance))
    (put this :f_arrayUtil (ArrayUtil/jm_getInstance))
    (put this :f_groupFactory (GroupFactory/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    this))


(set jproto @{:java-type "GDGlobals" :java-interfaces [] })


