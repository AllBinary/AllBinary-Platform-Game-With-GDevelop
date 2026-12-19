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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- NullRotationAnimationFactory/jm_getFactoryInstance [& args] (JR/call jfile "../../../../org/allbinary/animation/NullRotationAnimationFactory" "jm_getFactoryInstance" args))
(defn- GroupFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/identification/GroupFactory" "jm_getInstance" args))
(defn- RectangleFactory/jstatic_SINGLETON [& args] (JR/call jfile "../../../../org/allbinary/graphics/RectangleFactory" "jstatic_SINGLETON" args))
(defn- RectangleFactory/jstatic_ARRAY_OF_ARRAYS [& args] (JR/call jfile "../../../../org/allbinary/graphics/RectangleFactory" "jstatic_ARRAY_OF_ARRAYS" args))
(defn- BasicArrayListUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListUtil" "jm_getInstance" args))
(import ./GDGameLayerFactory :as GDGameLayerFactory)
(defn- GDRotationBehaviorFactory/jm_getInstance [& args] (JR/call jfile "./GDRotationBehaviorFactory" "jm_getInstance" args))

# Java class NullGDGameLayerFactory
(var jproto nil)
(var jcell_NULL_GD_GAME_LAYER_FACTORY :jnone)
(var jstatic_NULL_GD_GAME_LAYER_FACTORY nil)
(var jsetstatic_NULL_GD_GAME_LAYER_FACTORY nil)
(var jnew_0 nil)
(var jm_create nil)

(set jstatic_NULL_GD_GAME_LAYER_FACTORY (fn jstatic_NULL_GD_GAME_LAYER_FACTORY []
  (when (= jcell_NULL_GD_GAME_LAYER_FACTORY :jnone) (set jcell_NULL_GD_GAME_LAYER_FACTORY (jnew_0)))
  jcell_NULL_GD_GAME_LAYER_FACTORY))
(set jsetstatic_NULL_GD_GAME_LAYER_FACTORY (fn jsetstatic_NULL_GD_GAME_LAYER_FACTORY [value] (set jcell_NULL_GD_GAME_LAYER_FACTORY value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "NullGDGameLayerFactory" :jname "org.allbinary.game.layer.NullGDGameLayerFactory"} jproto))
        (JR/initReceiver this GDGameLayerFactory/jproto GDGameLayerFactory/jnew_10 (JR/invoke (BasicArrayListUtil/jm_getInstance) :jm_getImmutableInstance) (JR/invoke (BasicArrayListUtil/jm_getInstance) :jm_getImmutableInstance) ((GroupFactory/jm_getInstance) :f_NULL_GROUP_ARRAY) (JR/invoke (BasicArrayListUtil/jm_getInstance) :jm_getImmutableInstance) @[(NullRotationAnimationFactory/jm_getFactoryInstance)] @[(NullRotationAnimationFactory/jm_getFactoryInstance)] (RectangleFactory/jstatic_SINGLETON) (RectangleFactory/jstatic_ARRAY_OF_ARRAYS) (GDRotationBehaviorFactory/jm_getInstance) false)
    this))
    
(set jm_create (fn jm_create [this _gdObject]
        (error (JR/newException "RuntimeException"))))

(set jproto (table/setproto @{:java-type "NullGDGameLayerFactory" :java-interfaces [] :jm_create jm_create :types_jm_create_1 ["Any" "GDObject" ]  :jm_create_1 jm_create} GDGameLayerFactory/jproto))


