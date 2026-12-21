<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:template match="/"><xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position()=$index+1]"/>
<xsl:variable name="instance" select="number($GD_CREATE_INSTANCE_INDEX)"/>
<xsl:variable name="external" select="number($GD_EXTERNAL_LAYOUT_INDEX)"/>
<xsl:text>;; Generated Code Do Not Modify
;; package org.allbinary.game.layer.special

(ns GDCustomCollidableBehavior)

(JR/register 'GDCustomCollidableBehavior 'CollidableBaseBehavior '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :conditionWIthGroupActions nil)
    (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
  this)

    
(defn jinit_2 [this p_collidableBehavior p_collidable]
  (let [ l_collidableBehavior p_collidableBehavior l_collidable p_collidable]
        (CollidableBaseBehavior/jinit_1 this l_collidable) (jinitfields this)
        (JR/fset this :conditionWIthGroupActions l_collidableBehavior))
  this)

(defn jnew_2 [p_collidableBehavior p_collidable ]
  (let [o (JR/alloc 'GDCustomCollidableBehavior)] (jinit_2 o p_collidableBehavior p_collidable) o))

    
(defn jm_isCollision_2 [this p_ownerLayer p_collisionLayer]
  (let [ l_ownerLayer p_ownerLayer l_collisionLayer p_collisionLayer l_collisionMaskCustomGameLayer (volatile! nil)]
        (vreset! l_collisionMaskCustomGameLayer l_collisionLayer)
        (JR/invoke-super 'CollidableBaseBehavior this :jm_isCollision_2 l_ownerLayer l_collisionLayer)))
(JR/signature 'GDCustomCollidableBehavior :jm_isCollision_2 "Lorg/allbinary/game/layer/CollidableCompositeLayer;Lorg/allbinary/game/layer/CollidableCompositeLayer;" 'jm_isCollision_2)

    
(defn jm_isCollision2_2 [this p_ownerLayer p_collisionLayer]
  (let [ l_ownerLayer p_ownerLayer l_collisionLayer p_collisionLayer](JR/method
        (if (&gt; (JR/invoke (JR/fget (JR/fget (JR/invoke l_collisionLayer :jm_getCollidableInferface_0) :conditionWIthGroupActions) :groupWithActionsList) :jm_size_0) 0)
            (do
            (if (not (JR/eq (JR/aget* (JR/invoke l_ownerLayer :jm_getGroupInterface_0) 0) (JR/aget* (JR/invoke l_collisionLayer :jm_getGroupInterface_0) 0)))
                (do
                (JR/jreturn (JR/invoke-super 'CollidableBaseBehavior this :jm_isCollision_2 l_ownerLayer l_collisionLayer)))))
            (do
            nil))
        false)))
(JR/signature 'GDCustomCollidableBehavior :jm_isCollision2_2 "Lorg/allbinary/game/layer/CollidableCompositeLayer;Lorg/allbinary/game/layer/CollidableCompositeLayer;" 'jm_isCollision2_2)

    
(defn jm_collide_2 [this p_ownerLayer p_collisionLayer]
  (let [ l_ownerLayer p_ownerLayer l_collisionLayer p_collisionLayer l_groupInterfaceArray (volatile! nil) l_size (volatile! nil) l_indexOfGroup (volatile! nil) l_node (volatile! nil) l_tempGameLayerUtil (volatile! nil) l_index (volatile! nil)](JR/method
        (if (JR/invoke l_collisionLayer :jm_isDestroyed_0)
            (do
            (JR/jreturn)))
        (if (JR/invoke l_ownerLayer :jm_isDestroyed_0)
            (do
            (JR/jreturn)))
        (if (&gt; (JR/invoke (JR/fget (JR/fget this :conditionWIthGroupActions) :groupWithActionsList) :jm_size_0) 0)
            (do
            (vreset! l_groupInterfaceArray (JR/invoke l_collisionLayer :jm_getGroupInterface_0))
            (vreset! l_size (JR/alen @l_groupInterfaceArray))
            (vreset! l_indexOfGroup 0)
            (vreset! l_node nil)
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (vreset! l_indexOfGroup (JR/invoke (JR/fget (JR/fget this :conditionWIthGroupActions) :groupWithActionsList) :jm_indexOf_1 (JR/aget* @l_groupInterfaceArray @l_index)))
                (if (&gt;= @l_indexOfGroup 0)
                    (do
                    (vreset! l_node (JR/invoke (JR/fget (JR/fget this :conditionWIthGroupActions) :actionForGroupsList) :jm_get_1 @l_indexOfGroup))
                    (if true
                        (do
                        (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))
                    (vreset! l_tempGameLayerUtil (JR/scall 'TempGameLayerUtil :jm_getInstance_0))
                    (JR/invoke @l_tempGameLayerUtil :jm_clear_0)
                    (JR/aset* (JR/fget @l_tempGameLayerUtil :gameLayerArray) 0 l_ownerLayer)
                    (JR/aset* (JR/fget @l_tempGameLayerUtil :gameLayerArray) 1 l_collisionLayer)
                    (JR/invoke @l_tempGameLayerUtil :jm_clear2_0))))))
            (do
            nil)))))
(JR/signature 'GDCustomCollidableBehavior :jm_collide_2 "Lorg/allbinary/game/layer/CollidableCompositeLayer;Lorg/allbinary/game/layer/CollidableCompositeLayer;" 'jm_collide_2)

    
(defn jm_isCollisionInterface_2 [this p_ownerLayer p_collidableInterfaceCompositeInterface]
  (let [ l_ownerLayer p_ownerLayer l_collidableInterfaceCompositeInterface p_collidableInterfaceCompositeInterface]
        (JR/scall 'ForcedLogUtil :jm_log_2 "No Longer Used" this)
        false))
(JR/signature 'GDCustomCollidableBehavior :jm_isCollisionInterface_2 "Lorg/allbinary/game/layer/CollidableCompositeLayer;Lorg/allbinary/game/collision/CollidableInterfaceCompositeInterface;" 'jm_isCollisionInterface_2)

    
(defn jm_collideInterface_2 [this p_ownerLayer p_collidableInterfaceCompositeInterface]
  (let [ l_ownerLayer p_ownerLayer l_collidableInterfaceCompositeInterface p_collidableInterfaceCompositeInterface]
        (JR/scall 'ForcedLogUtil :jm_log_2 "No Longer Used" this)))
(JR/signature 'GDCustomCollidableBehavior :jm_collideInterface_2 "Lorg/allbinary/game/layer/CollidableCompositeLayer;Lorg/allbinary/game/collision/CollidableInterfaceCompositeInterface;" 'jm_collideInterface_2)

    
(defn jm_toString_3 [this p_ownerLayer p_collisionLayer p_stringBuilder]
  (let [ l_ownerLayer p_ownerLayer l_collisionLayer p_collisionLayer l_stringBuilder p_stringBuilder l_size (volatile! nil) l_index (volatile! nil)]
        (vreset! l_size (JR/alen (JR/invoke l_ownerLayer :jm_getGroupInterface_0)))
        (do (vreset! l_index 0)
            (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (JR/invoke l_stringBuilder :jm_append_1 (JR/invoke (JR/fget this :stringUtil) :jm_toString_1 (JR/aget* (JR/invoke l_ownerLayer :jm_getGroupInterface_0) @l_index)))))
        (JR/invoke l_stringBuilder :jm_append_1 " != ")
        (vreset! l_size (JR/alen (JR/invoke l_collisionLayer :jm_getGroupInterface_0)))
        (do (vreset! l_index 0)
            (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (JR/invoke l_stringBuilder :jm_append_1 (JR/invoke (JR/fget this :stringUtil) :jm_toString_1 (JR/aget* (JR/invoke l_collisionLayer :jm_getGroupInterface_0) @l_index)))))
        (JR/to-string-of l_stringBuilder)))
(JR/signature 'GDCustomCollidableBehavior :jm_toString_3 "Lorg/allbinary/game/layer/CollidableCompositeLayer;Lorg/allbinary/game/layer/CollidableCompositeLayer;Lorg/allbinary/logic/string/StringMaker;" 'jm_toString_3)



</xsl:text>
</xsl:template>
</xsl:stylesheet>
