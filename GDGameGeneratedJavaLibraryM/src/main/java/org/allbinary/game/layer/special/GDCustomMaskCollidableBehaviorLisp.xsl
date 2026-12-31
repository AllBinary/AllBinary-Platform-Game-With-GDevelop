<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomMaskCollidableBehavior</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer.special

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDCustomMaskCollidableBehavior (CollidableBaseBehavior)
  ((f_stringUtil :initform nil)
   (f_rectangleCollisionUtil :initform nil)
   (f_conditionWIthGroupActions :initform nil)
   (f_COLLISION_MASK_COLOR :initform nil)
   (f_basicColorUtil :initform nil)))

    
(defun GDCustomMaskCollidableBehavior.jnew_2 (_collidableBehavior _collidable)
  (declare (ignorable _collidableBehavior _collidable))
  (let ((this (make-instance 'GDCustomMaskCollidableBehavior)))
    (GDCustomMaskCollidableBehavior.jinit_2 this _collidableBehavior _collidable)
    this))

(defun GDCustomMaskCollidableBehavior.jinit_2 (this _collidableBehavior _collidable)
  (declare (ignorable this _collidableBehavior _collidable))
  (let ()
    (block jreturn
        (progn (JR.superInit "CollidableBaseBehavior" 1 this _collidable)
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_rectangleCollisionUtil) (RectangleCollisionUtil.jm_getInstance_0))
    
    (setf (slot-value this 'f_COLLISION_MASK_COLOR) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_YELLOW))
    (setf (slot-value this 'f_basicColorUtil) (BasicColorSetUtil.jm_getInstance_0)) nil)
        (setf (JR.lexicalField this 'f_conditionWIthGroupActions) _collidableBehavior)))
  this)

    
(unless (fboundp 'jm_update_0) (defgeneric jm_update_0 (this)))
(defmethod jm_update_0 ((this GDCustomMaskCollidableBehavior))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_isCollision_2) (defgeneric jm_isCollision_2 (this p1 p2)))
(defmethod jm_isCollision_2 ((this GDCustomMaskCollidableBehavior) _ownerLayer _collisionLayer)
  (declare (ignorable this _ownerLayer _collisionLayer))
  (when (and _ownerLayer (next-method-p) (find-class 'CollidableCompositeLayer nil) (not (typep _ownerLayer 'CollidableCompositeLayer))) (return-from jm_isCollision_2 (call-next-method)))
  (when (and _collisionLayer (next-method-p) (find-class 'CollidableCompositeLayer nil) (not (typep _collisionLayer 'CollidableCompositeLayer))) (return-from jm_isCollision_2 (call-next-method)))
  (let (_gameGlobals _customGameLayer _collisionMaskCustomGameLayer2 _frame _ownerMaskRectangle _ownerMaskPoint _ownerViewPosition _ownerViewX _ownerViewY _viewPosition _viewX _viewY _frame2 _maskRectangle _maskPoint)
  (declare (ignorable _gameGlobals _customGameLayer _collisionMaskCustomGameLayer2 _frame _ownerMaskRectangle _ownerMaskPoint _ownerViewPosition _ownerViewX _ownerViewY _viewPosition _viewX _viewY _frame2 _maskRectangle _maskPoint))
    (block jreturn
        (if (eq _ownerLayer _collisionLayer)
            (progn
            (return-from jreturn nil)))
        (setf _gameGlobals (GDGameGlobals.jm_getInstance_0))
        (setf _customGameLayer _collisionLayer)
        (setf _collisionMaskCustomGameLayer2 _ownerLayer)
        (setf _frame (jm_getFrame_0 (jm_getIndexedAnimationInterface_0 _collisionMaskCustomGameLayer2)))
        (setf _ownerMaskRectangle (aref (aref (slot-value _collisionMaskCustomGameLayer2 'f_rectangleArrayOfArrays) (slot-value (slot-value _collisionMaskCustomGameLayer2 'f_gdObject) 'f_animation)) _frame))
        (setf _ownerMaskPoint (jm_getPoint_0 _ownerMaskRectangle))
        (setf _ownerViewPosition (jm_getViewPosition_0 _ownerLayer))
        (setf _ownerViewX (jm_getX_0 _ownerViewPosition))
        (setf _ownerViewY (jm_getY_0 _ownerViewPosition))
        (setf _viewPosition (jm_getViewPosition_0 _customGameLayer))
        (setf _viewX (jm_getX_0 _viewPosition))
        (setf _viewY (jm_getY_0 _viewPosition))
        (if (jm_hasCollisionMask_0 _customGameLayer)
            (progn
            (setf _frame2 (jm_getFrame_0 (jm_getIndexedAnimationInterface_0 _customGameLayer)))
            (setf _maskRectangle (aref (aref (slot-value _customGameLayer 'f_rectangleArrayOfArrays) (slot-value (slot-value _customGameLayer 'f_gdObject) 'f_animation)) _frame2))
            (setf _maskPoint (jm_getPoint_0 _maskRectangle))
            (return-from jreturn (jm_isCollision_8 (JR.lexicalField this 'f_rectangleCollisionUtil) (JR.i32 (+ _ownerViewX (jm_getX_0 _ownerMaskPoint))) (JR.i32 (+ _ownerViewY (jm_getY_0 _ownerMaskPoint))) (JR.i32 (+ (JR.i32 (+ _ownerViewX (jm_getX_0 _ownerMaskPoint))) (jm_getWidth_0 _ownerMaskRectangle))) (JR.i32 (+ (JR.i32 (+ _ownerViewY (jm_getY_0 _ownerMaskPoint))) (jm_getHeight_0 _ownerMaskRectangle))) (JR.i32 (+ _viewX (jm_getX_0 _maskPoint))) (JR.i32 (+ _viewY (jm_getY_0 _maskPoint))) (JR.i32 (+ (JR.i32 (+ _viewX (jm_getX_0 _maskPoint))) (jm_getWidth_0 _maskRectangle))) (JR.i32 (+ (JR.i32 (+ _viewY (jm_getY_0 _maskPoint))) (jm_getHeight_0 _maskRectangle))))))
            (progn
            (return-from jreturn (jm_isCollision_8 (JR.lexicalField this 'f_rectangleCollisionUtil) (JR.i32 (+ _ownerViewX (jm_getX_0 _ownerMaskPoint))) (JR.i32 (+ _ownerViewY (jm_getY_0 _ownerMaskPoint))) (JR.i32 (+ (JR.i32 (+ _ownerViewX (jm_getX_0 _ownerMaskPoint))) (jm_getWidth_0 _ownerMaskRectangle))) (JR.i32 (+ (JR.i32 (+ _ownerViewY (jm_getY_0 _ownerMaskPoint))) (jm_getHeight_0 _ownerMaskRectangle))) _viewX _viewY (JR.i32 (+ _viewX (jm_getWidth_0 _customGameLayer))) (JR.i32 (+ _viewY (jm_getHeight_0 _customGameLayer))))))))))

    
(unless (fboundp 'jm_isCollision2_2) (defgeneric jm_isCollision2_2 (this p1 p2)))
(defmethod jm_isCollision2_2 ((this GDCustomMaskCollidableBehavior) _ownerLayer _collisionLayer)
  (declare (ignorable this _ownerLayer _collisionLayer))
  (let (_customGameLayer _collisionMackCustomGameLayer _frame _ownerMaskRectangle _ownerMaskPoint _ownerViewPosition _ownerViewX _ownerViewY _viewPosition _viewX _viewY _frame2 _maskRectangle _maskPoint)
  (declare (ignorable _customGameLayer _collisionMackCustomGameLayer _frame _ownerMaskRectangle _ownerMaskPoint _ownerViewPosition _ownerViewX _ownerViewY _viewPosition _viewX _viewY _frame2 _maskRectangle _maskPoint))
    (block jreturn
        (if (eq _ownerLayer _collisionLayer)
            (progn
            (return-from jreturn nil)))
        (setf _customGameLayer _collisionLayer)
        (if (&gt; (jm_size_0 (slot-value (slot-value (jm_getCollidableInferface_0 _customGameLayer) 'f_conditionWIthGroupActions) 'f_groupWithActionsList)) 0)
            (progn
            (if (not (eq (aref (jm_getGroupInterface_0 _ownerLayer) 0) (aref (jm_getGroupInterface_0 _collisionLayer) 0)))
                (progn
                (setf _collisionMackCustomGameLayer _ownerLayer)
                (setf _frame (jm_getFrame_0 (jm_getIndexedAnimationInterface_0 _collisionMackCustomGameLayer)))
                (setf _ownerMaskRectangle (aref (aref (slot-value _collisionMackCustomGameLayer 'f_rectangleArrayOfArrays) (slot-value (slot-value _collisionMackCustomGameLayer 'f_gdObject) 'f_animation)) _frame))
                (setf _ownerMaskPoint (jm_getPoint_0 _ownerMaskRectangle))
                (setf _ownerViewPosition (jm_getViewPosition_0 _ownerLayer))
                (setf _ownerViewX (jm_getX_0 _ownerViewPosition))
                (setf _ownerViewY (jm_getY_0 _ownerViewPosition))
                (setf _viewPosition (jm_getViewPosition_0 _customGameLayer))
                (setf _viewX (jm_getX_0 _viewPosition))
                (setf _viewY (jm_getY_0 _viewPosition))
                (if (jm_hasCollisionMask_0 _customGameLayer)
                    (progn
                    (setf _frame2 (jm_getFrame_0 (jm_getIndexedAnimationInterface_0 _customGameLayer)))
                    (setf _maskRectangle (aref (aref (slot-value _customGameLayer 'f_rectangleArrayOfArrays) (slot-value (slot-value _customGameLayer 'f_gdObject) 'f_animation)) _frame2))
                    (setf _maskPoint (jm_getPoint_0 _maskRectangle))
                    (return-from jreturn (jm_isCollision_8 (JR.lexicalField this 'f_rectangleCollisionUtil) (JR.i32 (+ _ownerViewX (jm_getX_0 _ownerMaskPoint))) (JR.i32 (+ _ownerViewY (jm_getY_0 _ownerMaskPoint))) (JR.i32 (+ (JR.i32 (+ _ownerViewX (jm_getX_0 _ownerMaskPoint))) (jm_getWidth_0 _ownerMaskRectangle))) (JR.i32 (+ (JR.i32 (+ _ownerViewY (jm_getY_0 _ownerMaskPoint))) (jm_getHeight_0 _ownerMaskRectangle))) (JR.i32 (+ _viewX (jm_getX_0 _maskPoint))) (JR.i32 (+ _viewY (jm_getY_0 _maskPoint))) (JR.i32 (+ (JR.i32 (+ _viewX (jm_getX_0 _maskPoint))) (jm_getWidth_0 _maskRectangle))) (JR.i32 (+ (JR.i32 (+ _viewY (jm_getY_0 _maskPoint))) (jm_getHeight_0 _maskRectangle))))))
                    (progn
                    (return-from jreturn (jm_isCollision_8 (JR.lexicalField this 'f_rectangleCollisionUtil) (JR.i32 (+ _ownerViewX (jm_getX_0 _ownerMaskPoint))) (JR.i32 (+ _ownerViewY (jm_getY_0 _ownerMaskPoint))) (JR.i32 (+ (JR.i32 (+ _ownerViewX (jm_getX_0 _ownerMaskPoint))) (jm_getWidth_0 _ownerMaskRectangle))) (JR.i32 (+ (JR.i32 (+ _ownerViewY (jm_getY_0 _ownerMaskPoint))) (jm_getHeight_0 _ownerMaskRectangle))) _viewX _viewY (JR.i32 (+ _viewX (jm_getWidth_0 _customGameLayer))) (JR.i32 (+ _viewY (jm_getHeight_0 _customGameLayer))))))))))
            (progn
            nil))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_collide_2) (defgeneric jm_collide_2 (this p1 p2)))
(defmethod jm_collide_2 ((this GDCustomMaskCollidableBehavior) _ownerLayer _collisionLayer)
  (declare (ignorable this _ownerLayer _collisionLayer))
  (when (and _ownerLayer (next-method-p) (find-class 'CollidableCompositeLayer nil) (not (typep _ownerLayer 'CollidableCompositeLayer))) (return-from jm_collide_2 (call-next-method)))
  (when (and _collisionLayer (next-method-p) (find-class 'CollidableCompositeLayer nil) (not (typep _collisionLayer 'CollidableCompositeLayer))) (return-from jm_collide_2 (call-next-method)))
  (let (_groupInterfaceArray _size _indexOfGroup _node _tempGameLayerUtil _index)
  (declare (ignorable _groupInterfaceArray _size _indexOfGroup _node _tempGameLayerUtil _index))
    (block jreturn
        (if (jm_isDestroyed_0 _collisionLayer)
            (progn
            (return-from jreturn)))
        (if (jm_isDestroyed_0 _ownerLayer)
            (progn
            (return-from jreturn)))
        (if (&gt; (jm_size_0 (slot-value (JR.lexicalField this 'f_conditionWIthGroupActions) 'f_groupWithActionsList)) 0)
            (progn
            (setf _groupInterfaceArray (jm_getGroupInterface_0 _collisionLayer))
            (setf _size (length _groupInterfaceArray))
            (setf _indexOfGroup 0)
            (setf _node nil)
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (setf _indexOfGroup (jm_indexOf_1 (slot-value (JR.lexicalField this 'f_conditionWIthGroupActions) 'f_groupWithActionsList) (aref _groupInterfaceArray _index)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                (if (&gt;= _indexOfGroup 0)
                    (progn
                    (setf _node (jm_get_1 (slot-value (JR.lexicalField this 'f_conditionWIthGroupActions) 'f_actionForGroupsList) _indexOfGroup))
                    (if t
                        (progn
                        (JR.throw (JR.newException "RuntimeException"))))
                    (setf _tempGameLayerUtil (TempGameLayerUtil.jm_getInstance_0))
                    (jm_clear_0 _tempGameLayerUtil)
                    (setf (aref (slot-value _tempGameLayerUtil 'f_gameLayerArray) 0) _ownerLayer)
                    (setf (aref (slot-value _tempGameLayerUtil 'f_gameLayerArray) 1) _collisionLayer)
                    (jm_clear2_0 _tempGameLayerUtil))))
                    (setf _index (JR.i32 (+ _index 1)))))))
            (progn
            nil)))))

    
(unless (fboundp 'jm_isCollisionInterface_2) (defgeneric jm_isCollisionInterface_2 (this p1 p2)))
(defmethod jm_isCollisionInterface_2 ((this GDCustomMaskCollidableBehavior) _ownerLayer _collidableInterfaceCompositeInterface)
  (declare (ignorable this _ownerLayer _collidableInterfaceCompositeInterface))
  (when (and _ownerLayer (next-method-p) (find-class 'CollidableCompositeLayer nil) (not (typep _ownerLayer 'CollidableCompositeLayer))) (return-from jm_isCollisionInterface_2 (call-next-method)))
  (let ()
    (block jreturn
        (ForcedLogUtil.jm_log_2 "No Longer Used" this)
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_collideInterface_2) (defgeneric jm_collideInterface_2 (this p1 p2)))
(defmethod jm_collideInterface_2 ((this GDCustomMaskCollidableBehavior) _ownerLayer _collidableInterfaceCompositeInterface)
  (declare (ignorable this _ownerLayer _collidableInterfaceCompositeInterface))
  (when (and _ownerLayer (next-method-p) (find-class 'CollidableCompositeLayer nil) (not (typep _ownerLayer 'CollidableCompositeLayer))) (return-from jm_collideInterface_2 (call-next-method)))
  (let ()
    (block jreturn
        (ForcedLogUtil.jm_log_2 "No Longer Used" this))))

    
(unless (fboundp 'jm_paint_2) (defgeneric jm_paint_2 (this p1 p2)))
(defmethod jm_paint_2 ((this GDCustomMaskCollidableBehavior) _ownerLayer _graphics)
  (declare (ignorable this _ownerLayer _graphics))
  (when (and _ownerLayer (next-method-p) (find-class 'CollidableCompositeLayer nil) (not (typep _ownerLayer 'CollidableCompositeLayer))) (return-from jm_paint_2 (call-next-method)))
  (when (and _graphics (next-method-p) (find-class 'Graphics nil) (not (typep _graphics 'Graphics))) (return-from jm_paint_2 (call-next-method)))
  (let (_customGameLayer _frame _ownerMaskRectangle _ownerMaskPoint _viewPosition _viewX _viewY)
  (declare (ignorable _customGameLayer _frame _ownerMaskRectangle _ownerMaskPoint _viewPosition _viewX _viewY))
    (block jreturn
        (handler-case (progn
            (setf _customGameLayer _ownerLayer)
            (setf _frame (jm_getFrame_0 (jm_getIndexedAnimationInterface_0 _customGameLayer)))
            (setf _ownerMaskRectangle (aref (aref (slot-value _customGameLayer 'f_rectangleArrayOfArrays) (slot-value (slot-value _customGameLayer 'f_gdObject) 'f_animation)) _frame))
            (setf _ownerMaskPoint (jm_getPoint_0 _ownerMaskRectangle))
            (setf _viewPosition (jm_getViewPosition_0 _ownerLayer))
            (setf _viewX (jm_getX_0 _viewPosition))
            (setf _viewY (jm_getY_0 _viewPosition))
            (jm_setBasicColorP_2 (JR.lexicalField this 'f_basicColorUtil) _graphics (JR.lexicalField this 'f_COLLISION_MASK_COLOR))
            (jm_drawRect_4 _graphics (JR.i32 (+ _viewX (jm_getX_0 _ownerMaskPoint))) (JR.i32 (+ _viewY (jm_getY_0 _ownerMaskPoint))) (jm_getWidth_0 _ownerMaskRectangle) (jm_getHeight_0 _ownerMaskRectangle))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) (jm_getName_0 _ownerLayer)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught))))))))

    
(unless (fboundp 'jm_toString_3) (defgeneric jm_toString_3 (this p1 p2 p3)))
(defmethod jm_toString_3 ((this GDCustomMaskCollidableBehavior) _ownerLayer _collisionLayer _stringBuilder)
  (declare (ignorable this _ownerLayer _collisionLayer _stringBuilder))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
        (setf _size (length (jm_getGroupInterface_0 _ownerLayer)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _size) do
                (block jcontinue
            (jm_append_1 _stringBuilder (jm_toString_1 (JR.lexicalField this 'f_stringUtil) (aref (jm_getGroupInterface_0 _ownerLayer) _index))))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_append_1 _stringBuilder " != ")
        (setf _size (length (jm_getGroupInterface_0 _collisionLayer)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _size) do
                (block jcontinue
            (jm_append_1 _stringBuilder (jm_toString_1 (JR.lexicalField this 'f_stringUtil) (aref (jm_getGroupInterface_0 _collisionLayer) _index))))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn (jm_toString_0 _stringBuilder)))))
(JR.inheritStatics "GDCustomMaskCollidableBehavior" "CollidableBaseBehavior")


(JR.classPackage "GDCustomMaskCollidableBehavior" "org.allbinary.game.layer.special")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
