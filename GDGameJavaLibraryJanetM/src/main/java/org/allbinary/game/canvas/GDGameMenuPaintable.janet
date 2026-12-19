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
(import ../../../../org/allbinary/game/paint/GameScrollMenuPaintable :as GameScrollMenuPaintable)
(defn- MainGameDemoStatePaintable/jnew_2 [& args] (JR/call jfile "../../../../org/allbinary/game/paint/MainGameDemoStatePaintable" "jnew_2" args))
(defn- OwnershipPaintable/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/paint/OwnershipPaintable" "jm_getInstance" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- GDGameHelpPaintable/jm_getInstance [& args] (JR/call jfile "./GDGameHelpPaintable" "jm_getInstance" args))

# Java class GDGameMenuPaintable
(var jproto nil)
(var jnew_1 nil)

    
(set jnew_1 (fn jnew_1 [_paintable]
    (var this (JR/constructorTable @{:jclass "GDGameMenuPaintable" :jname "org.allbinary.game.canvas.GDGameMenuPaintable"} jproto))
        (JR/initReceiver this GameScrollMenuPaintable/jproto GameScrollMenuPaintable/jnew_4 (MainGameDemoStatePaintable/jnew_2 (OwnershipPaintable/jm_getInstance) _paintable) (OwnershipPaintable/jm_getInstance) (GDGameHelpPaintable/jm_getInstance) ((BasicColorFactory/jm_getInstance) :f_YELLOW))
    this))

(set jproto (table/setproto @{:java-type "GDGameMenuPaintable" :java-interfaces [] } GameScrollMenuPaintable/jproto))


