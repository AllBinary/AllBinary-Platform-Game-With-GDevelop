<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:if test="layouts/objects[type='TileMap::TileMap']"><xsl:message terminate="yes">Janet collision requires non-tiled layouts</xsl:message></xsl:if><xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.layer.special

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDGameGlobals/jm_getInstance [&amp; args] (JR/call jfile "../../../../../org/allbinary/game/canvas/GDGameGlobals" "jm_getInstance" args))
(import ../../../../../org/allbinary/game/collision/CollidableBaseBehavior :as CollidableBaseBehavior)
(defn- BasicColorFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- BasicColorSetUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../org/allbinary/graphics/color/BasicColorSetUtil" "jm_getInstance" args))
(defn- ForcedLogUtil/jm_log [&amp; args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" "jm_log" args))
(defn- StringUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- RectangleCollisionUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../org/allbinary/math/RectangleCollisionUtil" "jm_getInstance" args))
(defn- TempGameLayerUtil/jm_getInstance [&amp; args] (JR/call jfile "./TempGameLayerUtil" "jm_getInstance" args))

# Java class GDCustomMaskCollidableBehavior
(var jproto nil)
(var jnew_2 nil)
(var jm_update nil)
(var jm_isCollision nil)
(var jm_isCollision2 nil)
(var jm_collide nil)
(var jm_isCollisionInterface nil)
(var jm_collideInterface nil)
(var jm_paint nil)
(var jm_toString_3 nil)

    
(set jnew_2 (fn jnew_2 [_collidableBehavior _collidable]
    (var this (JR/constructorTable @{:jclass "GDCustomMaskCollidableBehavior" :jname "org.allbinary.game.layer.special.GDCustomMaskCollidableBehavior" :f_stringUtil nil :f_rectangleCollisionUtil nil :f_conditionWIthGroupActions nil :f_COLLISION_MASK_COLOR nil :f_basicColorUtil nil} jproto))
        (JR/initReceiver this CollidableBaseBehavior/jproto CollidableBaseBehavior/jnew_1 _collidable)
    (put this :f_stringUtil (StringUtil/jm_getInstance))
    (put this :f_rectangleCollisionUtil (RectangleCollisionUtil/jm_getInstance))
    
    (put this :f_COLLISION_MASK_COLOR ((BasicColorFactory/jm_getInstance) :f_YELLOW))
    (put this :f_basicColorUtil (BasicColorSetUtil/jm_getInstance))
        (set (this :f_conditionWIthGroupActions) _collidableBehavior)
    this))
    
(set jm_update (fn jm_update [this]
        (error (JR/newException "RuntimeException" ((this :f_commonStrings) :f_NOT_IMPLEMENTED)))))
    
(set jm_isCollision (fn jm_isCollision [this _ownerLayer _collisionLayer]
        (if (= _ownerLayer _collisionLayer)
            (do
            (break false)))
        (var _gameGlobals (GDGameGlobals/jm_getInstance))
        (var _customGameLayer _collisionLayer)
        (var _collisionMaskCustomGameLayer2 _ownerLayer)
        (var _frame (JR/invoke (JR/invoke _collisionMaskCustomGameLayer2 :jm_getIndexedAnimationInterface) :jm_getFrame))
        (var _ownerMaskRectangle (((_collisionMaskCustomGameLayer2 :f_rectangleArrayOfArrays) ((_collisionMaskCustomGameLayer2 :f_gdObject) :f_animation)) _frame))
        (var _ownerMaskPoint (JR/invoke _ownerMaskRectangle :jm_getPoint))
        (var _ownerViewPosition (JR/invoke _ownerLayer :jm_getViewPosition))
        (var _ownerViewX (JR/invoke _ownerViewPosition :jm_getX))
        (var _ownerViewY (JR/invoke _ownerViewPosition :jm_getY))
        (var _viewPosition (JR/invoke _customGameLayer :jm_getViewPosition))
        (var _viewX (JR/invoke _viewPosition :jm_getX))
        (var _viewY (JR/invoke _viewPosition :jm_getY))
        (if (JR/invoke _customGameLayer :jm_hasCollisionMask)
            (do
            (var _frame2 (JR/invoke (JR/invoke _customGameLayer :jm_getIndexedAnimationInterface) :jm_getFrame))
            (var _maskRectangle (((_customGameLayer :f_rectangleArrayOfArrays) ((_customGameLayer :f_gdObject) :f_animation)) _frame2))
            (var _maskPoint (JR/invoke _maskRectangle :jm_getPoint))
            (break (JR/invoke (this :f_rectangleCollisionUtil) :jm_isCollision (JR/add _ownerViewX (JR/invoke _ownerMaskPoint :jm_getX) true) (JR/add _ownerViewY (JR/invoke _ownerMaskPoint :jm_getY) true) (JR/add (JR/add _ownerViewX (JR/invoke _ownerMaskPoint :jm_getX) true) (JR/invoke _ownerMaskRectangle :jm_getWidth) true) (JR/add (JR/add _ownerViewY (JR/invoke _ownerMaskPoint :jm_getY) true) (JR/invoke _ownerMaskRectangle :jm_getHeight) true) (JR/add _viewX (JR/invoke _maskPoint :jm_getX) true) (JR/add _viewY (JR/invoke _maskPoint :jm_getY) true) (JR/add (JR/add _viewX (JR/invoke _maskPoint :jm_getX) true) (JR/invoke _maskRectangle :jm_getWidth) true) (JR/add (JR/add _viewY (JR/invoke _maskPoint :jm_getY) true) (JR/invoke _maskRectangle :jm_getHeight) true))))
            (do
            (break (JR/invoke (this :f_rectangleCollisionUtil) :jm_isCollision (JR/add _ownerViewX (JR/invoke _ownerMaskPoint :jm_getX) true) (JR/add _ownerViewY (JR/invoke _ownerMaskPoint :jm_getY) true) (JR/add (JR/add _ownerViewX (JR/invoke _ownerMaskPoint :jm_getX) true) (JR/invoke _ownerMaskRectangle :jm_getWidth) true) (JR/add (JR/add _ownerViewY (JR/invoke _ownerMaskPoint :jm_getY) true) (JR/invoke _ownerMaskRectangle :jm_getHeight) true) _viewX _viewY (JR/add _viewX (JR/invoke _customGameLayer :jm_getWidth) true) (JR/add _viewY (JR/invoke _customGameLayer :jm_getHeight) true)))))))
    
(set jm_isCollision2 (fn jm_isCollision2 [this _ownerLayer _collisionLayer]
        (if (= _ownerLayer _collisionLayer)
            (do
            (break false)))
        (var _customGameLayer _collisionLayer)
        (if (&gt; (JR/invoke (((JR/invoke _customGameLayer :jm_getCollidableInferface) :f_conditionWIthGroupActions) :f_groupWithActionsList) :jm_size) 0)
            (do
            (if (not= ((JR/invoke _ownerLayer :jm_getGroupInterface) 0) ((JR/invoke _collisionLayer :jm_getGroupInterface) 0))
                (do
                (var _collisionMackCustomGameLayer _ownerLayer)
                (var _frame (JR/invoke (JR/invoke _collisionMackCustomGameLayer :jm_getIndexedAnimationInterface) :jm_getFrame))
                (var _ownerMaskRectangle (((_collisionMackCustomGameLayer :f_rectangleArrayOfArrays) ((_collisionMackCustomGameLayer :f_gdObject) :f_animation)) _frame))
                (var _ownerMaskPoint (JR/invoke _ownerMaskRectangle :jm_getPoint))
                (var _ownerViewPosition (JR/invoke _ownerLayer :jm_getViewPosition))
                (var _ownerViewX (JR/invoke _ownerViewPosition :jm_getX))
                (var _ownerViewY (JR/invoke _ownerViewPosition :jm_getY))
                (var _viewPosition (JR/invoke _customGameLayer :jm_getViewPosition))
                (var _viewX (JR/invoke _viewPosition :jm_getX))
                (var _viewY (JR/invoke _viewPosition :jm_getY))
                (if (JR/invoke _customGameLayer :jm_hasCollisionMask)
                    (do
                    (var _frame2 (JR/invoke (JR/invoke _customGameLayer :jm_getIndexedAnimationInterface) :jm_getFrame))
                    (var _maskRectangle (((_customGameLayer :f_rectangleArrayOfArrays) ((_customGameLayer :f_gdObject) :f_animation)) _frame2))
                    (var _maskPoint (JR/invoke _maskRectangle :jm_getPoint))
                    (break (JR/invoke (this :f_rectangleCollisionUtil) :jm_isCollision (JR/add _ownerViewX (JR/invoke _ownerMaskPoint :jm_getX) true) (JR/add _ownerViewY (JR/invoke _ownerMaskPoint :jm_getY) true) (JR/add (JR/add _ownerViewX (JR/invoke _ownerMaskPoint :jm_getX) true) (JR/invoke _ownerMaskRectangle :jm_getWidth) true) (JR/add (JR/add _ownerViewY (JR/invoke _ownerMaskPoint :jm_getY) true) (JR/invoke _ownerMaskRectangle :jm_getHeight) true) (JR/add _viewX (JR/invoke _maskPoint :jm_getX) true) (JR/add _viewY (JR/invoke _maskPoint :jm_getY) true) (JR/add (JR/add _viewX (JR/invoke _maskPoint :jm_getX) true) (JR/invoke _maskRectangle :jm_getWidth) true) (JR/add (JR/add _viewY (JR/invoke _maskPoint :jm_getY) true) (JR/invoke _maskRectangle :jm_getHeight) true))))
                    (do
                    (break (JR/invoke (this :f_rectangleCollisionUtil) :jm_isCollision (JR/add _ownerViewX (JR/invoke _ownerMaskPoint :jm_getX) true) (JR/add _ownerViewY (JR/invoke _ownerMaskPoint :jm_getY) true) (JR/add (JR/add _ownerViewX (JR/invoke _ownerMaskPoint :jm_getX) true) (JR/invoke _ownerMaskRectangle :jm_getWidth) true) (JR/add (JR/add _ownerViewY (JR/invoke _ownerMaskPoint :jm_getY) true) (JR/invoke _ownerMaskRectangle :jm_getHeight) true) _viewX _viewY (JR/add _viewX (JR/invoke _customGameLayer :jm_getWidth) true) (JR/add _viewY (JR/invoke _customGameLayer :jm_getHeight) true))))))))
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
        (if (&gt; (JR/invoke ((this :f_conditionWIthGroupActions) :f_groupWithActionsList) :jm_size) 0)
            (do
            (var _groupInterfaceArray (JR/invoke _collisionLayer :jm_getGroupInterface))
            (var _size (length _groupInterfaceArray))
            (var _indexOfGroup 0)
            (var _node nil)
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (set _indexOfGroup (JR/invoke ((this :f_conditionWIthGroupActions) :f_groupWithActionsList) :jm_indexOf (_groupInterfaceArray _index)))
                (if (&gt;= _indexOfGroup 0)
                    (do
                    (set _node (JR/invoke ((this :f_conditionWIthGroupActions) :f_actionForGroupsList) :jm_get _indexOfGroup))
                    (if true
                        (do
                        (error (JR/newException "RuntimeException"))))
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
    
(set jm_paint (fn jm_paint [this _ownerLayer _graphics]
        (try
            (do
            (var _customGameLayer _ownerLayer)
            (var _frame (JR/invoke (JR/invoke _customGameLayer :jm_getIndexedAnimationInterface) :jm_getFrame))
            (var _ownerMaskRectangle (((_customGameLayer :f_rectangleArrayOfArrays) ((_customGameLayer :f_gdObject) :f_animation)) _frame))
            (var _ownerMaskPoint (JR/invoke _ownerMaskRectangle :jm_getPoint))
            (var _viewPosition (JR/invoke _ownerLayer :jm_getViewPosition))
            (var _viewX (JR/invoke _viewPosition :jm_getX))
            (var _viewY (JR/invoke _viewPosition :jm_getY))
            (JR/invoke (this :f_basicColorUtil) :jm_setBasicColorP _graphics (this :f_COLLISION_MASK_COLOR))
            (JR/invoke _graphics :jm_drawRect (JR/add _viewX (JR/invoke _ownerMaskPoint :jm_getX) true) (JR/add _viewY (JR/invoke _ownerMaskPoint :jm_getY) true) (JR/invoke _ownerMaskRectangle :jm_getWidth) (JR/invoke _ownerMaskRectangle :jm_getHeight)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION)) (JR/invoke _ownerLayer :jm_getName)) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))))
    
(set jm_toString_3 (fn jm_toString_3 [this _ownerLayer _collisionLayer _stringBuilder]
        (var _size (length (JR/invoke _ownerLayer :jm_getGroupInterface)))
        (do
            (var _index 0)
            (while (&lt; _index _size)
                (do
            (JR/invoke _stringBuilder :jm_append (JR/invoke (this :f_stringUtil) :jm_toString ((JR/invoke _ownerLayer :jm_getGroupInterface) _index))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke _stringBuilder :jm_append " != ")
        (set _size (length (JR/invoke _collisionLayer :jm_getGroupInterface)))
        (do
            (var _index 0)
            (while (&lt; _index _size)
                (do
            (JR/invoke _stringBuilder :jm_append (JR/invoke (this :f_stringUtil) :jm_toString ((JR/invoke _collisionLayer :jm_getGroupInterface) _index))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke _stringBuilder :jm_toString)))

(set jproto (table/setproto @{:java-type "GDCustomMaskCollidableBehavior" :java-interfaces [] :jm_update jm_update :jm_update_0 jm_update :jm_isCollision jm_isCollision :types_jm_isCollision_2 ["Any" "CollidableCompositeLayer" "CollidableCompositeLayer" ]  :jm_isCollision_2 jm_isCollision :jm_isCollision2 jm_isCollision2 :types_jm_isCollision2_2 ["Any" "CollidableCompositeLayer" "CollidableCompositeLayer" ]  :jm_isCollision2_2 jm_isCollision2 :jm_collide jm_collide :types_jm_collide_2 ["Any" "CollidableCompositeLayer" "CollidableCompositeLayer" ]  :jm_collide_2 jm_collide :jm_isCollisionInterface jm_isCollisionInterface :types_jm_isCollisionInterface_2 ["Any" "CollidableCompositeLayer" "CollidableInterfaceCompositeInterface" ]  :jm_isCollisionInterface_2 jm_isCollisionInterface :jm_collideInterface jm_collideInterface :types_jm_collideInterface_2 ["Any" "CollidableCompositeLayer" "CollidableInterfaceCompositeInterface" ]  :jm_collideInterface_2 jm_collideInterface :jm_paint jm_paint :types_jm_paint_2 ["Any" "CollidableCompositeLayer" "Graphics" ]  :jm_paint_2 jm_paint :jm_toString_3 jm_toString_3 :types_jm_toString_3 ["Any" "CollidableCompositeLayer" "CollidableCompositeLayer" "StringMaker" ] } CollidableBaseBehavior/jproto))


</xsl:text>
</xsl:template>
</xsl:stylesheet>
