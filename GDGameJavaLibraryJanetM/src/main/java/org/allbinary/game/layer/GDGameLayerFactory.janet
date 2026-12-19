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
(defn- NullAnimationFactory/jm_getFactoryInstance [& args] (JR/call jfile "../../../../org/allbinary/animation/NullAnimationFactory" "jm_getFactoryInstance" args))
(defn- RemoteInfo/jstatic_REMOTE_INFO [& args] (JR/call jfile "../../../../org/allbinary/game/multiplayer/layer/RemoteInfo" "jstatic_REMOTE_INFO" args))
(defn- VelocityProperties/jnew_2 [& args] (JR/call jfile "../../../../org/allbinary/game/physics/velocity/VelocityProperties" "jnew_2" args))
(defn- PointFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- Rectangle/jnew_3 [& args] (JR/call jfile "../../../../org/allbinary/graphics/Rectangle" "jnew_3" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- ViewPosition/jm_getInstanceD [& args] (JR/call jfile "../../../../org/allbinary/view/ViewPosition" "jm_getInstanceD" args))
(defn- GDGameLayer/jnew_16 [& args] (JR/call jfile "./GDGameLayer" "jnew_16" args))

# Java class GDGameLayerFactory
(var jproto nil)
(var jnew_10 nil)
(var jm_create nil)

    
(set jnew_10 (fn jnew_10 [_gameLayerList _gameLayerDestroyedList _groupInterface _behaviorList _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _animationBehaviorFactory _resetAnimationBehavior]
    (var this (JR/constructorTable @{:jclass "GDGameLayerFactory" :jname "org.allbinary.game.layer.GDGameLayerFactory" :f_logUtil nil :f_behaviorList nil :f_groupInterface nil :f_animationInterfaceFactoryInterfaceArray nil :f_proceduralAnimationInterfaceFactoryInterfaceArray nil :f_layerInfo nil :f_rectangleArrayOfArrays nil :f_animationBehaviorFactory nil :f_gameLayerList nil :f_gameLayerDestroyedList nil :f_resetAnimationBehavior false} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    
    
    
    
    
    
    
    
    
    
        (set (this :f_groupInterface) _groupInterface)
        (set (this :f_behaviorList) _behaviorList)
        (set (this :f_animationInterfaceFactoryInterfaceArray) _animationInterfaceFactoryInterfaceArray)
        (set (this :f_proceduralAnimationInterfaceFactoryInterfaceArray) _proceduralAnimationInterfaceFactoryInterfaceArray)
        (set (this :f_layerInfo) _layerInfo)
        (set (this :f_rectangleArrayOfArrays) _rectangleArrayOfArrays)
        (set (this :f_animationBehaviorFactory) _animationBehaviorFactory)
        (set (this :f_gameLayerList) _gameLayerList)
        (set (this :f_gameLayerDestroyedList) _gameLayerDestroyedList)
        (set (this :f_resetAnimationBehavior) _resetAnimationBehavior)
    this))
    
(set jm_create (fn jm_create [this _layoutIndex _name _gdObject _scaleX _scaleY _collidableBehavior]
        (if (not (JR/startsWith _name (_gdObject :f_name)))
            (do
            (var _animationName (if (> (length (this :f_animationInterfaceFactoryInterfaceArray)) 0) (JR/toString ((this :f_animationInterfaceFactoryInterfaceArray) 0)) "empty"))
            (JR/invoke (this :f_logUtil) :jm_put (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append _name) :jm_append " GDObject name: ") :jm_append (_gdObject :f_name)) :jm_append " animationInterfaceFactoryInterfaceArray size: ") :jm_appendint (length (this :f_animationInterfaceFactoryInterfaceArray))) :jm_append " animationInterfaceFactoryInterfaceArray[0]: ") :jm_append _animationName) :jm_toString) this "create" (JR/newException "Exception"))))
        (var _rectangle (Rectangle/jnew_3 ((PointFactory/jm_getInstance) :f_ZERO_ZERO) (* (JR/invoke (this :f_layerInfo) :jm_getWidth) _scaleX) (* (JR/invoke (this :f_layerInfo) :jm_getHeight) _scaleY)))
        (JR/invoke _gdObject :jm_updateScale _scaleX _scaleY)
        (var _gameLayer (GDGameLayer/jnew_16 (JR/invoke (NullAnimationFactory/jm_getFactoryInstance) :jm_getInstance 0) (this :f_gameLayerList) (this :f_gameLayerDestroyedList) (this :f_behaviorList) (VelocityProperties/jnew_2 9600 9600) (RemoteInfo/jstatic_REMOTE_INFO) (this :f_groupInterface) _name (this :f_animationInterfaceFactoryInterfaceArray) (this :f_proceduralAnimationInterfaceFactoryInterfaceArray) _rectangle (this :f_rectangleArrayOfArrays) (ViewPosition/jm_getInstanceD) _gdObject (JR/invoke (this :f_animationBehaviorFactory) :jm_create) (this :f_resetAnimationBehavior)))
        _gameLayer))

(set jproto @{:java-type "GDGameLayerFactory" :java-interfaces [] :jm_create jm_create :types_jm_create_6 ["Any" "INT" "String" "GDObject" "FLOAT" "FLOAT" "GDConditionWithGroupActions" ]  :jm_create_6 jm_create})


