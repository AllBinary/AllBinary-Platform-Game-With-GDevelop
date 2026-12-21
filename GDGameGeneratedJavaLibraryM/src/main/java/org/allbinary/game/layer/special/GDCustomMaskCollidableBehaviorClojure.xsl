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

(ns GDCustomMaskCollidableBehavior)

(JR/register 'GDCustomMaskCollidableBehavior 'CollidableBaseBehavior '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :rectangleCollisionUtil nil)
  (JR/fdefault this :conditionWIthGroupActions nil)
  (JR/fdefault this :COLLISION_MASK_COLOR nil)
  (JR/fdefault this :basicColorUtil nil)
    (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
    (JR/fset this :rectangleCollisionUtil (JR/scall 'RectangleCollisionUtil :jm_getInstance_0))
    (JR/fset this :COLLISION_MASK_COLOR (JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :YELLOW))
    (JR/fset this :basicColorUtil (JR/scall 'BasicColorSetUtil :jm_getInstance_0))
  this)

    
(defn jinit_2 [this p_collidableBehavior p_collidable]
  (let [ l_collidableBehavior p_collidableBehavior l_collidable p_collidable]
        (CollidableBaseBehavior/jinit_1 this l_collidable) (jinitfields this)
        (JR/fset this :conditionWIthGroupActions l_collidableBehavior))
  this)

(defn jnew_2 [p_collidableBehavior p_collidable ]
  (let [o (JR/alloc 'GDCustomMaskCollidableBehavior)] (jinit_2 o p_collidableBehavior p_collidable) o))

    
(defn jm_update_0 [this]
  (let []
        (JR/jthrow (JR/jvm-new java.lang.RuntimeException (JR/fget (JR/fget this :commonStrings) :NOT_IMPLEMENTED)))))

    
;; Test X first. Resolving Y is only necessary for horizontal overlap.
(defn desktop-mask [layer]
  (let [frame (JR/invoke (JR/invoke layer :jm_getIndexedAnimationInterface_0) :jm_getFrame_0)
        animation (JR/fget (JR/fget layer :gdObject) :animation)]
    (JR/aget* (JR/aget* (JR/fget layer :rectangleArrayOfArrays) animation) frame)))

(defn jm_isCollision_2 [this owner other]
  (if (JR/eq owner other)
    false
    (let [a (desktop-mask owner)
          offset (JR/invoke a :jm_getPoint_0)
          pos (JR/invoke owner :jm_getViewPosition_0)
          other-pos (JR/invoke other :jm_getViewPosition_0)
          masked (JR/invoke other :jm_hasCollisionMask_0)
          b (if masked (desktop-mask other) other)
          relative (when masked (JR/invoke b :jm_getPoint_0))
          x (+ (JR/invoke pos :jm_getX_0) (JR/invoke offset :jm_getX_0))
          bx (+ (JR/invoke other-pos :jm_getX_0) (if masked (JR/invoke relative :jm_getX_0) 0))]
      (and (&lt; bx (+ x (JR/invoke a :jm_getWidth_0)))
           (&lt; x (+ bx (JR/invoke b :jm_getWidth_0)))
           (let [y (+ (JR/invoke pos :jm_getY_0) (JR/invoke offset :jm_getY_0))
                 by (+ (JR/invoke other-pos :jm_getY_0) (if masked (JR/invoke relative :jm_getY_0) 0))]
             (and (&lt; by (+ y (JR/invoke a :jm_getHeight_0)))
                  (&lt; y (+ by (JR/invoke b :jm_getHeight_0)))))))))

(JR/signature 'GDCustomMaskCollidableBehavior :jm_isCollision_2 "Lorg/allbinary/game/layer/CollidableCompositeLayer;Lorg/allbinary/game/layer/CollidableCompositeLayer;" 'jm_isCollision_2)

    
(defn jm_isCollision2_2 [this p_ownerLayer p_collisionLayer]
  (let [ l_ownerLayer p_ownerLayer l_collisionLayer p_collisionLayer l_customGameLayer (volatile! nil) l_collisionMackCustomGameLayer (volatile! nil) l_frame (volatile! nil) l_ownerMaskRectangle (volatile! nil) l_ownerMaskPoint (volatile! nil) l_ownerViewPosition (volatile! nil) l_ownerViewX (volatile! nil) l_ownerViewY (volatile! nil) l_viewPosition (volatile! nil) l_viewX (volatile! nil) l_viewY (volatile! nil) l_frame2 (volatile! nil) l_maskRectangle (volatile! nil) l_maskPoint (volatile! nil)](JR/method
        (if (JR/eq l_ownerLayer l_collisionLayer)
            (do
            (JR/jreturn false)))
        (vreset! l_customGameLayer l_collisionLayer)
        (if (&gt; (JR/invoke (JR/fget (JR/fget (JR/invoke @l_customGameLayer :jm_getCollidableInferface_0) :conditionWIthGroupActions) :groupWithActionsList) :jm_size_0) 0)
            (do
            (if (not (JR/eq (JR/aget* (JR/invoke l_ownerLayer :jm_getGroupInterface_0) 0) (JR/aget* (JR/invoke l_collisionLayer :jm_getGroupInterface_0) 0)))
                (do
                (vreset! l_collisionMackCustomGameLayer l_ownerLayer)
                (vreset! l_frame (JR/invoke (JR/invoke @l_collisionMackCustomGameLayer :jm_getIndexedAnimationInterface_0) :jm_getFrame_0))
                (vreset! l_ownerMaskRectangle (JR/aget* (JR/aget* (JR/fget @l_collisionMackCustomGameLayer :rectangleArrayOfArrays) (JR/fget (JR/fget @l_collisionMackCustomGameLayer :gdObject) :animation)) @l_frame))
                (vreset! l_ownerMaskPoint (JR/invoke @l_ownerMaskRectangle :jm_getPoint_0))
                (vreset! l_ownerViewPosition (JR/invoke l_ownerLayer :jm_getViewPosition_0))
                (vreset! l_ownerViewX (JR/invoke @l_ownerViewPosition :jm_getX_0))
                (vreset! l_ownerViewY (JR/invoke @l_ownerViewPosition :jm_getY_0))
                (vreset! l_viewPosition (JR/invoke @l_customGameLayer :jm_getViewPosition_0))
                (vreset! l_viewX (JR/invoke @l_viewPosition :jm_getX_0))
                (vreset! l_viewY (JR/invoke @l_viewPosition :jm_getY_0))
                (if (JR/invoke @l_customGameLayer :jm_hasCollisionMask_0)
                    (do
                    (vreset! l_frame2 (JR/invoke (JR/invoke @l_customGameLayer :jm_getIndexedAnimationInterface_0) :jm_getFrame_0))
                    (vreset! l_maskRectangle (JR/aget* (JR/aget* (JR/fget @l_customGameLayer :rectangleArrayOfArrays) (JR/fget (JR/fget @l_customGameLayer :gdObject) :animation)) @l_frame2))
                    (vreset! l_maskPoint (JR/invoke @l_maskRectangle :jm_getPoint_0))
                    (JR/jreturn (JR/invoke (JR/fget this :rectangleCollisionUtil) :jm_isCollision_8 (JR/add @l_ownerViewX (JR/invoke @l_ownerMaskPoint :jm_getX_0)) (JR/add @l_ownerViewY (JR/invoke @l_ownerMaskPoint :jm_getY_0)) (JR/add (JR/add @l_ownerViewX (JR/invoke @l_ownerMaskPoint :jm_getX_0)) (JR/invoke @l_ownerMaskRectangle :jm_getWidth_0)) (JR/add (JR/add @l_ownerViewY (JR/invoke @l_ownerMaskPoint :jm_getY_0)) (JR/invoke @l_ownerMaskRectangle :jm_getHeight_0)) (JR/add @l_viewX (JR/invoke @l_maskPoint :jm_getX_0)) (JR/add @l_viewY (JR/invoke @l_maskPoint :jm_getY_0)) (JR/add (JR/add @l_viewX (JR/invoke @l_maskPoint :jm_getX_0)) (JR/invoke @l_maskRectangle :jm_getWidth_0)) (JR/add (JR/add @l_viewY (JR/invoke @l_maskPoint :jm_getY_0)) (JR/invoke @l_maskRectangle :jm_getHeight_0)))))
                    (do
                    (JR/jreturn (JR/invoke (JR/fget this :rectangleCollisionUtil) :jm_isCollision_8 (JR/add @l_ownerViewX (JR/invoke @l_ownerMaskPoint :jm_getX_0)) (JR/add @l_ownerViewY (JR/invoke @l_ownerMaskPoint :jm_getY_0)) (JR/add (JR/add @l_ownerViewX (JR/invoke @l_ownerMaskPoint :jm_getX_0)) (JR/invoke @l_ownerMaskRectangle :jm_getWidth_0)) (JR/add (JR/add @l_ownerViewY (JR/invoke @l_ownerMaskPoint :jm_getY_0)) (JR/invoke @l_ownerMaskRectangle :jm_getHeight_0)) @l_viewX @l_viewY (JR/add @l_viewX (JR/invoke @l_customGameLayer :jm_getWidth_0)) (JR/add @l_viewY (JR/invoke @l_customGameLayer :jm_getHeight_0)))))))))
            (do
            nil))
        false)))
(JR/signature 'GDCustomMaskCollidableBehavior :jm_isCollision2_2 "Lorg/allbinary/game/layer/CollidableCompositeLayer;Lorg/allbinary/game/layer/CollidableCompositeLayer;" 'jm_isCollision2_2)

    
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
(JR/signature 'GDCustomMaskCollidableBehavior :jm_collide_2 "Lorg/allbinary/game/layer/CollidableCompositeLayer;Lorg/allbinary/game/layer/CollidableCompositeLayer;" 'jm_collide_2)

    
(defn jm_isCollisionInterface_2 [this p_ownerLayer p_collidableInterfaceCompositeInterface]
  (let [ l_ownerLayer p_ownerLayer l_collidableInterfaceCompositeInterface p_collidableInterfaceCompositeInterface]
        (JR/scall 'ForcedLogUtil :jm_log_2 "No Longer Used" this)
        false))
(JR/signature 'GDCustomMaskCollidableBehavior :jm_isCollisionInterface_2 "Lorg/allbinary/game/layer/CollidableCompositeLayer;Lorg/allbinary/game/collision/CollidableInterfaceCompositeInterface;" 'jm_isCollisionInterface_2)</xsl:text>
<xsl:text>

    
(defn jm_collideInterface_2 [this p_ownerLayer p_collidableInterfaceCompositeInterface]
  (let [ l_ownerLayer p_ownerLayer l_collidableInterfaceCompositeInterface p_collidableInterfaceCompositeInterface]
        (JR/scall 'ForcedLogUtil :jm_log_2 "No Longer Used" this)))
(JR/signature 'GDCustomMaskCollidableBehavior :jm_collideInterface_2 "Lorg/allbinary/game/layer/CollidableCompositeLayer;Lorg/allbinary/game/collision/CollidableInterfaceCompositeInterface;" 'jm_collideInterface_2)

    
(defn jm_paint_2 [this p_ownerLayer p_graphics]
  (let [ l_ownerLayer p_ownerLayer l_graphics p_graphics l_customGameLayer (volatile! nil) l_frame (volatile! nil) l_ownerMaskRectangle (volatile! nil) l_ownerMaskPoint (volatile! nil) l_viewPosition (volatile! nil) l_viewX (volatile! nil) l_viewY (volatile! nil) l_e (volatile! nil)]
        (try (do
            (vreset! l_customGameLayer l_ownerLayer)
            (vreset! l_frame (JR/invoke (JR/invoke @l_customGameLayer :jm_getIndexedAnimationInterface_0) :jm_getFrame_0))
            (vreset! l_ownerMaskRectangle (JR/aget* (JR/aget* (JR/fget @l_customGameLayer :rectangleArrayOfArrays) (JR/fget (JR/fget @l_customGameLayer :gdObject) :animation)) @l_frame))
            (vreset! l_ownerMaskPoint (JR/invoke @l_ownerMaskRectangle :jm_getPoint_0))
            (vreset! l_viewPosition (JR/invoke l_ownerLayer :jm_getViewPosition_0))
            (vreset! l_viewX (JR/invoke @l_viewPosition :jm_getX_0))
            (vreset! l_viewY (JR/invoke @l_viewPosition :jm_getY_0))
            (JR/invoke (JR/fget this :basicColorUtil) :jm_setBasicColorP_2 l_graphics (JR/fget this :COLLISION_MASK_COLOR))
            (JR/invoke l_graphics :jm_drawRect_4 (JR/add @l_viewX (JR/invoke @l_ownerMaskPoint :jm_getX_0)) (JR/add @l_viewY (JR/invoke @l_ownerMaskPoint :jm_getY_0)) (JR/invoke @l_ownerMaskRectangle :jm_getWidth_0) (JR/invoke @l_ownerMaskRectangle :jm_getHeight_0)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget this :commonStrings) :EXCEPTION)) (JR/s (JR/invoke l_ownerLayer :jm_getName_0))) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))))
(JR/signature 'GDCustomMaskCollidableBehavior :jm_paint_2 "Lorg/allbinary/game/layer/CollidableCompositeLayer;Ljavax/microedition/lcdui/Graphics;" 'jm_paint_2)

    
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
(JR/signature 'GDCustomMaskCollidableBehavior :jm_toString_3 "Lorg/allbinary/game/layer/CollidableCompositeLayer;Lorg/allbinary/game/layer/CollidableCompositeLayer;Lorg/allbinary/logic/string/StringMaker;" 'jm_toString_3)



</xsl:text>
</xsl:template>
</xsl:stylesheet>
