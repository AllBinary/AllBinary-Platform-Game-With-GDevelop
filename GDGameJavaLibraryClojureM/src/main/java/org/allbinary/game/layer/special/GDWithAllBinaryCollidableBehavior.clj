;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;;   
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer.special

(ns GDWithAllBinaryCollidableBehavior)

(JR/register 'GDWithAllBinaryCollidableBehavior 'CollidableBaseBehavior '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :conditionWIthGroupActions nil)
  (JR/fdefault this :IS_COLLISION nil)
    (JR/fset this :IS_COLLISION "isCollision")
  this)

    
(defn jinit_2 [this p_collidableBehavior p_collidable]
  (let [ l_collidableBehavior p_collidableBehavior l_collidable p_collidable]
        (CollidableBaseBehavior/jinit_1 this l_collidable) (jinitfields this)
        (JR/fset this :conditionWIthGroupActions l_collidableBehavior))
  this)

(defn jnew_2 [p_collidableBehavior p_collidable ]
  (let [o (JR/alloc 'GDWithAllBinaryCollidableBehavior)] (jinit_2 o p_collidableBehavior p_collidable) o))

    
(defn jm_isCollision_2 [this p_ownerLayer p_collisionLayer]
  (let [ l_ownerLayer p_ownerLayer l_collisionLayer p_collisionLayer l_gdWithAllBinaryCollidableBehavior (volatile! nil)](JR/method
        (vreset! l_gdWithAllBinaryCollidableBehavior (JR/invoke l_collisionLayer :jm_getCollidableInferface_0))
        (if (> (JR/invoke (JR/fget (JR/fget @l_gdWithAllBinaryCollidableBehavior :conditionWIthGroupActions) :groupWithActionsList) :jm_size_0) 0)
            (do
            (if (not (JR/eq (JR/aget* (JR/invoke l_ownerLayer :jm_getGroupInterface_0) 0) (JR/aget* (JR/invoke l_collisionLayer :jm_getGroupInterface_0) 0)))
                (do
                (if (not (JR/eq l_ownerLayer l_collisionLayer))
                    (do
                    (JR/jreturn (JR/invoke-super 'CollidableBaseBehavior this :jm_isCollision_2 l_ownerLayer l_collisionLayer)))))))
            (do
            nil))
        false)))
(JR/signature 'GDWithAllBinaryCollidableBehavior :jm_isCollision_2 "Lorg/allbinary/game/layer/CollidableCompositeLayer;Lorg/allbinary/game/layer/CollidableCompositeLayer;" 'jm_isCollision_2)

    
(defn jm_collide_2 [this p_ownerLayer p_collisionLayer]
  (let [ l_ownerLayer p_ownerLayer l_collisionLayer p_collisionLayer l_groupInterfaceArray (volatile! nil) l_size (volatile! nil) l_indexOfGroup (volatile! nil) l_node (volatile! nil) l_tempGameLayerUtil (volatile! nil) l_index (volatile! nil)](JR/method
        (if (JR/invoke l_collisionLayer :jm_isDestroyed_0)
            (do
            (JR/jreturn)))
        (if (JR/invoke l_ownerLayer :jm_isDestroyed_0)
            (do
            (JR/jreturn)))
        (if (> (JR/invoke (JR/fget (JR/fget this :conditionWIthGroupActions) :groupWithActionsList) :jm_size_0) 0)
            (do
            (vreset! l_groupInterfaceArray (JR/invoke l_collisionLayer :jm_getGroupInterface_0))
            (vreset! l_size (JR/alen @l_groupInterfaceArray))
            (vreset! l_indexOfGroup 0)
            (vreset! l_node nil)
            (do (vreset! l_index 0)
                (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (vreset! l_indexOfGroup (JR/invoke (JR/fget (JR/fget this :conditionWIthGroupActions) :groupWithActionsList) :jm_indexOf_1 (JR/aget* @l_groupInterfaceArray @l_index)))
                (if (>= @l_indexOfGroup 0)
                    (do
                    (vreset! l_node (JR/invoke (JR/fget (JR/fget this :conditionWIthGroupActions) :actionForGroupsList) :jm_get_1 @l_indexOfGroup))
                    (vreset! l_tempGameLayerUtil (JR/scall 'TempGameLayerUtil :jm_getInstance_0))
                    (JR/invoke @l_tempGameLayerUtil :jm_clear_0)
                    (JR/aset* (JR/fget @l_tempGameLayerUtil :gameLayerArray) 0 l_ownerLayer)
                    (JR/aset* (JR/fget @l_tempGameLayerUtil :gameLayerArray) 1 l_collisionLayer)
                    (JR/invoke @l_tempGameLayerUtil :jm_clear2_0))))))
            (do
            nil)))))
(JR/signature 'GDWithAllBinaryCollidableBehavior :jm_collide_2 "Lorg/allbinary/game/layer/CollidableCompositeLayer;Lorg/allbinary/game/layer/CollidableCompositeLayer;" 'jm_collide_2)

    
(defn jm_isCollisionInterface_2 [this p_ownerLayer p_collidableInterfaceCompositeInterface]
  (let [ l_ownerLayer p_ownerLayer l_collidableInterfaceCompositeInterface p_collidableInterfaceCompositeInterface]
        (JR/scall 'ForcedLogUtil :jm_log_2 "No Longer Used" this)
        false))
(JR/signature 'GDWithAllBinaryCollidableBehavior :jm_isCollisionInterface_2 "Lorg/allbinary/game/layer/CollidableCompositeLayer;Lorg/allbinary/game/collision/CollidableInterfaceCompositeInterface;" 'jm_isCollisionInterface_2)

    
(defn jm_collideInterface_2 [this p_ownerLayer p_collidableInterfaceCompositeInterface]
  (let [ l_ownerLayer p_ownerLayer l_collidableInterfaceCompositeInterface p_collidableInterfaceCompositeInterface]
        (JR/scall 'ForcedLogUtil :jm_log_2 "No Longer Used" this)))
(JR/signature 'GDWithAllBinaryCollidableBehavior :jm_collideInterface_2 "Lorg/allbinary/game/layer/CollidableCompositeLayer;Lorg/allbinary/game/collision/CollidableInterfaceCompositeInterface;" 'jm_collideInterface_2)

    
(defn jm_toString_3 [this p_ownerLayer p_collisionLayer p_stringBuilder]
  (let [ l_ownerLayer p_ownerLayer l_collisionLayer p_collisionLayer l_stringBuilder p_stringBuilder l_stringUtil (volatile! nil) l_size (volatile! nil) l_index (volatile! nil)]
        (vreset! l_stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
        (vreset! l_size (JR/alen (JR/invoke l_ownerLayer :jm_getGroupInterface_0)))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (JR/invoke l_stringBuilder :jm_append_1 (JR/invoke @l_stringUtil :jm_toString_1 (JR/aget* (JR/invoke l_ownerLayer :jm_getGroupInterface_0) @l_index)))))
        (JR/invoke l_stringBuilder :jm_append_1 " != ")
        (vreset! l_size (JR/alen (JR/invoke l_collisionLayer :jm_getGroupInterface_0)))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (JR/invoke l_stringBuilder :jm_append_1 (JR/invoke @l_stringUtil :jm_toString_1 (JR/aget* (JR/invoke l_collisionLayer :jm_getGroupInterface_0) @l_index)))))
        (JR/to-string-of l_stringBuilder)))
(JR/signature 'GDWithAllBinaryCollidableBehavior :jm_toString_3 "Lorg/allbinary/game/layer/CollidableCompositeLayer;Lorg/allbinary/game/layer/CollidableCompositeLayer;Lorg/allbinary/logic/string/StringMaker;" 'jm_toString_3)



