# 
# To change this template, choose Tools | Templates 
# and open the template in the editor.  
# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- NullRotationAnimationFactory/jm_getFactoryInstance [& args] (JR/call jfile "../../../../org/allbinary/animation/NullRotationAnimationFactory" "jm_getFactoryInstance" args))
(defn- GDConditionWithGroupActions/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/game/layer/special/GDConditionWithGroupActions" "jnew_0" args))
(defn- GDObject/jnew_4 [& args] (JR/call jfile "../../../../org/allbinary/game/layout/GDObject" "jnew_4" args))
(defn- RectangleFactory/jstatic_SINGLETON [& args] (JR/call jfile "../../../../org/allbinary/graphics/RectangleFactory" "jstatic_SINGLETON" args))
(defn- RectangleFactory/jstatic_ARRAY_OF_ARRAYS [& args] (JR/call jfile "../../../../org/allbinary/graphics/RectangleFactory" "jstatic_ARRAY_OF_ARRAYS" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- GDGameLayerFactory/jnew_10 [& args] (JR/call jfile "./GDGameLayerFactory" "jnew_10" args))
(defn- GDRotationBehaviorFactory/jm_getInstance [& args] (JR/call jfile "./GDRotationBehaviorFactory" "jm_getInstance" args))
(defn- AllBinaryGameLayerManager/jstatic_ID [& args] (JR/call jfile "./AllBinaryGameLayerManager" "jstatic_ID" args))

# Java class GDFlagLayerInterfaceFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jcell_NAME :jnone)
(var jstatic_NAME nil)
(var jsetstatic_NAME nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getNextInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jstatic_NAME (fn jstatic_NAME []
  (when (= jcell_NAME :jnone) (set jcell_NAME "GDFlagLayerInterfaceFactory"))
  jcell_NAME))
(set jsetstatic_NAME (fn jsetstatic_NAME [value] (set jcell_NAME value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDFlagLayerInterfaceFactory" :jname "org.allbinary.game.layer.GDFlagLayerInterfaceFactory" :f_logUtil nil :f_index 0} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_index 0)
    this))
    
(set jm_getNextInstance (fn jm_getNextInstance [this _hashtable _x _y _z]
        (var _gameLayerList (BasicArrayListD/jnew_0))
        (var _gameLayerDestroyedList (BasicArrayListD/jnew_0))
        (var _behaviorList (BasicArrayListD/jnew_0))
        (var _groupInterface @[])
        (var _animationInterfaceFactoryInterfaceArray @[(NullRotationAnimationFactory/jm_getFactoryInstance)])
        (var _proceduralAnimationInterfaceFactoryInterfaceArray @[(NullRotationAnimationFactory/jm_getFactoryInstance)])
        (var _layerInfo (RectangleFactory/jstatic_SINGLETON))
        (var _rectangleArrayOfArrays (RectangleFactory/jstatic_ARRAY_OF_ARRAYS))
        (var _gameLayerFactory (GDGameLayerFactory/jnew_10 _gameLayerList _gameLayerDestroyedList _groupInterface _behaviorList _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays (GDRotationBehaviorFactory/jm_getInstance) false))
        (var _gdObject (GDObject/jnew_4 0 0 (jstatic_NAME) ((StringUtil/jm_getInstance) :f_EMPTY_STRING)))
        (JR/invoke _gdObject :jm_set ((StringUtil/jm_getInstance) :f_EMPTY_STRING) _x _y _z)
        (var _layer (JR/invoke _gameLayerFactory :jm_create (JR/i32 (- 1)) (jstatic_NAME) _gdObject 0.0 0.0 (GDConditionWithGroupActions/jnew_0)))
        (JR/invoke _layer :jm_setAllBinaryGameLayerManager (JR/invoke _hashtable :jm_get (AllBinaryGameLayerManager/jstatic_ID)))
        _layer))

(set jproto @{:java-type "GDFlagLayerInterfaceFactory" :java-interfaces ["LayerInterfaceFactoryInterface" ] :jm_getNextInstance jm_getNextInstance :types_jm_getNextInstance_4 ["Any" "ABHashtable" "INT" "INT" "INT" ]  :jm_getNextInstance_4 jm_getNextInstance})


