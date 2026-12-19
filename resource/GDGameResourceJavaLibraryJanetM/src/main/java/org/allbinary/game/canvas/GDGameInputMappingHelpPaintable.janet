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
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDGameGameInputMappingFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/gd/input/GDGameGameInputMappingFactory" "jm_getInstance" args))
(import ../../../../org/allbinary/game/paint/help/InputMappingHelpPaintable :as InputMappingHelpPaintable)
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))

# Java class GDGameInputMappingHelpPaintable
(var jproto nil)
(var jcell_SINGLETON :jnone)
(var jstatic_SINGLETON nil)
(var jsetstatic_SINGLETON nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_paintXY nil)
(var jm_paintThreedXYZ nil)
(var jm_nextFrame nil)

(set jstatic_SINGLETON (fn jstatic_SINGLETON []
  (when (= jcell_SINGLETON :jnone) (set jcell_SINGLETON (jnew_0)))
  jcell_SINGLETON))
(set jsetstatic_SINGLETON (fn jsetstatic_SINGLETON [value] (set jcell_SINGLETON value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_SINGLETON)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDGameInputMappingHelpPaintable" :jname "org.allbinary.game.canvas.GDGameInputMappingHelpPaintable"} jproto))
        (JR/initReceiver this InputMappingHelpPaintable/jproto InputMappingHelpPaintable/jnew_3 (JR/invoke (GDGameGameInputMappingFactory/jm_getInstance) :jm_get) ((BasicColorFactory/jm_getInstance) :f_BLACK) ((BasicColorFactory/jm_getInstance) :f_YELLOW))
    this))
    
(set jm_paintXY (fn jm_paintXY [this _graphics _x _y]
    nil))
    
(set jm_paintThreedXYZ (fn jm_paintThreedXYZ [this _graphics _x _y _z]
    nil))
    
(set jm_nextFrame (fn jm_nextFrame [this]
    nil))

(set jproto (table/setproto @{:java-type "GDGameInputMappingHelpPaintable" :java-interfaces ["AnimationInterface" ] :jm_paintXY jm_paintXY :types_jm_paintXY_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paintXY_3 jm_paintXY :jm_paintThreedXYZ jm_paintThreedXYZ :types_jm_paintThreedXYZ_4 ["Any" "Graphics" "INT" "INT" "INT" ]  :jm_paintThreedXYZ_4 jm_paintThreedXYZ :jm_nextFrame jm_nextFrame :jm_nextFrame_0 jm_nextFrame} InputMappingHelpPaintable/jproto))


