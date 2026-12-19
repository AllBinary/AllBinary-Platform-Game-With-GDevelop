#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.game.gd.input

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GameKeyFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/GameKeyFactory" "jm_getInstance" args))
(defn- GameInputMapping/jnew_2 [& args] (JR/call jfile "../../../../../org/allbinary/game/input/mapping/GameInputMapping" "jnew_2" args))

# Java class GDGameGameInputMappingFactory
(var jproto nil)
(var jcell_SINGLETON :jnone)
(var jstatic_SINGLETON nil)
(var jsetstatic_SINGLETON nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_get nil)

(set jstatic_SINGLETON (fn jstatic_SINGLETON []
  (when (= jcell_SINGLETON :jnone) (set jcell_SINGLETON (jnew_0)))
  jcell_SINGLETON))
(set jsetstatic_SINGLETON (fn jsetstatic_SINGLETON [value] (set jcell_SINGLETON value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_SINGLETON)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDGameGameInputMappingFactory" :jname "org.allbinary.game.gd.input.GDGameGameInputMappingFactory" :f_gameInputMappingArray nil} jproto))
    (put this :f_gameInputMappingArray (array/new-filled 7 nil))
        (var _gameKeyFactory (GameKeyFactory/jm_getInstance))
        (set ((this :f_gameInputMappingArray) 0) (GameInputMapping/jnew_2 "Fire" (_gameKeyFactory :f_KEY_NUM1)))
        (set ((this :f_gameInputMappingArray) 1) (GameInputMapping/jnew_2 "Up" (_gameKeyFactory :f_UP)))
        (set ((this :f_gameInputMappingArray) 2) (GameInputMapping/jnew_2 "Left" (_gameKeyFactory :f_LEFT)))
        (set ((this :f_gameInputMappingArray) 3) (GameInputMapping/jnew_2 "Right" (_gameKeyFactory :f_RIGHT)))
        (set ((this :f_gameInputMappingArray) 4) (GameInputMapping/jnew_2 "Down" (_gameKeyFactory :f_DOWN)))
        (set ((this :f_gameInputMappingArray) 5) (GameInputMapping/jnew_2 "Zoom Out" (_gameKeyFactory :f_KEY_NUM3)))
        (set ((this :f_gameInputMappingArray) 6) (GameInputMapping/jnew_2 "Zoom In" (_gameKeyFactory :f_KEY_NUM0)))
    this))
    
(set jm_get (fn jm_get [this]
        (this :f_gameInputMappingArray)))

(set jproto @{:java-type "GDGameGameInputMappingFactory" :java-interfaces [] :jm_get jm_get :jm_get_0 jm_get})


