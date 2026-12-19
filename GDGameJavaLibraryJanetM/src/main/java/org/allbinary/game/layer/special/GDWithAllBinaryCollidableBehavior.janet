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
# package org.allbinary.game.layer.special

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../org/allbinary/game/collision/CollidableBaseBehavior :as CollidableBaseBehavior)
(defn- ForcedLogUtil/jm_log [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" "jm_log" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- TempGameLayerUtil/jm_getInstance [& args] (JR/call jfile "./TempGameLayerUtil" "jm_getInstance" args))

# Java class GDWithAllBinaryCollidableBehavior
(var jproto nil)
(var jnew_2 nil)
(var jm_isCollision nil)
(var jm_collide nil)
(var jm_isCollisionInterface nil)
(var jm_collideInterface nil)
(var jm_toString_3 nil)

    
(set jnew_2 (fn jnew_2 [_collidableBehavior _collidable]
    (var this (JR/constructorTable @{:jclass "GDWithAllBinaryCollidableBehavior" :jname "org.allbinary.game.layer.special.GDWithAllBinaryCollidableBehavior" :f_conditionWIthGroupActions nil :f_IS_COLLISION nil} jproto))
        (JR/initReceiver this CollidableBaseBehavior/jproto CollidableBaseBehavior/jnew_1 _collidable)
    
    (put this :f_IS_COLLISION "isCollision")
        (set (this :f_conditionWIthGroupActions) _collidableBehavior)
    this))
    
(set jm_isCollision (fn jm_isCollision [this _ownerLayer _collisionLayer]
        (var _gdWithAllBinaryCollidableBehavior (JR/invoke _collisionLayer :jm_getCollidableInferface))
        (if (> (JR/invoke ((_gdWithAllBinaryCollidableBehavior :f_conditionWIthGroupActions) :f_groupWithActionsList) :jm_size) 0)
            (do
            (if (not= ((JR/invoke _ownerLayer :jm_getGroupInterface) 0) ((JR/invoke _collisionLayer :jm_getGroupInterface) 0))
                (do
                (if (not= _ownerLayer _collisionLayer)
                    (do
                    (break (JR/invokeFrom CollidableBaseBehavior/jproto this :jm_isCollision _ownerLayer _collisionLayer)))))))
            (do
            nil))
        (break false)))
    
(set jm_collide (fn jm_collide [this _ownerLayer _collisionLayer]
    (label jreturn
        (if (JR/invoke _collisionLayer :jm_isDestroyed)
            (do
            (return jreturn)))
        (if (JR/invoke _ownerLayer :jm_isDestroyed)
            (do
            (return jreturn)))
        (if (> (JR/invoke ((this :f_conditionWIthGroupActions) :f_groupWithActionsList) :jm_size) 0)
            (do
            (var _groupInterfaceArray (JR/invoke _collisionLayer :jm_getGroupInterface))
            (var _size (length _groupInterfaceArray))
            (var _indexOfGroup 0)
            (var _node nil)
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (set _indexOfGroup (JR/invoke ((this :f_conditionWIthGroupActions) :f_groupWithActionsList) :jm_indexOf (_groupInterfaceArray _index)))
                (if (>= _indexOfGroup 0)
                    (do
                    (set _node (JR/invoke ((this :f_conditionWIthGroupActions) :f_actionForGroupsList) :jm_get _indexOfGroup))
                    (var _tempGameLayerUtil (TempGameLayerUtil/jm_getInstance))
                    (JR/invoke _tempGameLayerUtil :jm_clear)
                    (set ((_tempGameLayerUtil :f_gameLayerArray) 0) _ownerLayer)
                    (set ((_tempGameLayerUtil :f_gameLayerArray) 1) _collisionLayer)
                    (JR/invoke _tempGameLayerUtil :jm_clear2))))
                    (do (set _index (JR/i32 (+ _index 1)))))))
            (do
            nil)))))
    
(set jm_isCollisionInterface (fn jm_isCollisionInterface [this _ownerLayer _collidableInterfaceCompositeInterface]
        (ForcedLogUtil/jm_log "No Longer Used" this)
        false))
    
(set jm_collideInterface (fn jm_collideInterface [this _ownerLayer _collidableInterfaceCompositeInterface]
        (ForcedLogUtil/jm_log "No Longer Used" this)))
    
(set jm_toString_3 (fn jm_toString_3 [this _ownerLayer _collisionLayer _stringBuilder]
        (var _stringUtil (StringUtil/jm_getInstance))
        (var _size (length (JR/invoke _ownerLayer :jm_getGroupInterface)))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (JR/invoke _stringBuilder :jm_append (JR/invoke _stringUtil :jm_toString ((JR/invoke _ownerLayer :jm_getGroupInterface) _index))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke _stringBuilder :jm_append " != ")
        (set _size (length (JR/invoke _collisionLayer :jm_getGroupInterface)))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (JR/invoke _stringBuilder :jm_append (JR/invoke _stringUtil :jm_toString ((JR/invoke _collisionLayer :jm_getGroupInterface) _index))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke _stringBuilder :jm_toString)))

(set jproto (table/setproto @{:java-type "GDWithAllBinaryCollidableBehavior" :java-interfaces [] :jm_isCollision jm_isCollision :types_jm_isCollision_2 ["Any" "CollidableCompositeLayer" "CollidableCompositeLayer" ]  :jm_isCollision_2 jm_isCollision :jm_collide jm_collide :types_jm_collide_2 ["Any" "CollidableCompositeLayer" "CollidableCompositeLayer" ]  :jm_collide_2 jm_collide :jm_isCollisionInterface jm_isCollisionInterface :types_jm_isCollisionInterface_2 ["Any" "CollidableCompositeLayer" "CollidableInterfaceCompositeInterface" ]  :jm_isCollisionInterface_2 jm_isCollisionInterface :jm_collideInterface jm_collideInterface :types_jm_collideInterface_2 ["Any" "CollidableCompositeLayer" "CollidableInterfaceCompositeInterface" ]  :jm_collideInterface_2 jm_collideInterface :jm_toString_3 jm_toString_3 :types_jm_toString_3 ["Any" "CollidableCompositeLayer" "CollidableCompositeLayer" "StringMaker" ] } CollidableBaseBehavior/jproto))


