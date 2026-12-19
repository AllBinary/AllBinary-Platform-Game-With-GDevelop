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
# package org.allbinary.game.combat.destroy

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(import ./DestroyableSimpleBehavior :as DestroyableSimpleBehavior)

# Java class GDDestroyableSimpleBehavior
(var jproto nil)
(var jnew_1 nil)
(var jm_setDestroyed nil)

    
(set jnew_1 (fn jnew_1 [_ownerLayer]
    (var this (JR/constructorTable @{:jclass "GDDestroyableSimpleBehavior" :jname "org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior" :f_logUtil nil} jproto))
        (JR/initReceiver this DestroyableSimpleBehavior/jproto DestroyableSimpleBehavior/jnew_1 _ownerLayer)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    this))
    
(set jm_setDestroyed (fn jm_setDestroyed [this _destroyed]
        (JR/invokeFrom DestroyableSimpleBehavior/jproto this :jm_setDestroyed _destroyed)))

(set jproto (table/setproto @{:java-type "GDDestroyableSimpleBehavior" :java-interfaces [] :jm_setDestroyed jm_setDestroyed :jm_setDestroyed_1 jm_setDestroyed} DestroyableSimpleBehavior/jproto))


