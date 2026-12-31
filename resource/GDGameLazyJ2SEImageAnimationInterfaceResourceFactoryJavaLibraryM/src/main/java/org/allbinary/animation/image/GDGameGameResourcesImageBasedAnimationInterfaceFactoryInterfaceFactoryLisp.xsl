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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;;instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.animation.image

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory (BaseResourceAnimationInterfaceFactoryInterfaceFactory)
  ((f_stringUtil :initform nil)
   (f_pointFactory :initform nil)
   (f_specialAnimationResources :initform nil)
   (f_scale :initform 0.0f0)
   (f_halfScale :initform 0.0f0)
   (f_scaleTouchButtons :initform 0.0f0)
   (f_animationScale :initform 0)
   (f_NaN :initform 0)
   (f_angleIncrement :initform 0)
   (f_sequenceArray :initform nil)))

    
(defun GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)))
    (GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_0 this)
    this))

(defun GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "BaseResourceAnimationInterfaceFactoryInterfaceFactory" 4 this "Game Image Animations" (jm_createHashtable_0 (StdUtil.jm_getInstance_0)) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0))
    (setf (slot-value this 'f_specialAnimationResources) (GD0SpecialAnimationResources.jm_getInstance_0))
    (setf (slot-value this 'f_scale) (slot-value (GD0LayoutUtil.jm_getInstance_0) 'f_scale))
    (setf (slot-value this 'f_halfScale) (/ (JR.lexicalField this 'f_scale) 2.0f0))
    (setf (slot-value this 'f_scaleTouchButtons) 1.0f0)
    (setf (slot-value this 'f_animationScale) 1)
    (setf (slot-value this 'f_NaN) 0)
    (setf (slot-value this 'f_angleIncrement) 1)
    (setf (slot-value this 'f_sequenceArray) (vector (JR.i32 (- 1)))) nil)))
  this)

    
(unless (fboundp 'jm_init_1) (defgeneric jm_init_1 (this p1)))
(defmethod jm_init_1 ((this GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _level)
  (declare (ignorable this _level))
  (let ()
    (block jreturn
        (jm_init_2 this (ImageCacheFactory.jm_getInstance_0) _level))))

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _imageCache _level)
  (declare (ignorable this _imageCache _level))
  (let (_gameTickDisplayInfoSingleton)
  (declare (ignorable _gameTickDisplayInfoSingleton))
    (block jreturn
        (if (jm_isInitialized_0 this)
            (progn
            (return-from jreturn)))
        (handler-case (progn
            (setf _gameTickDisplayInfoSingleton (GameTickDisplayInfoSingleton.jm_getInstance_0))
            (jm_addInvader1SpriteAnimations_1 this _imageCache)
            (jm_addInvader2SpriteAnimations_1 this _imageCache)
            (jm_addInvader3SpriteAnimations_1 this _imageCache)
            (jm_addShipSpriteAnimations_1 this _imageCache)
            (jm_addBackgroundSpriteAnimations_1 this _imageCache)
            (jm_addBulletSpriteAnimations_1 this _imageCache)
            (jm_addLeftSpriteAnimations_1 this _imageCache)
            (jm_addRightSpriteAnimations_1 this _imageCache)
            (jm_addFireSpriteAnimations_1 this _imageCache)
            (jm_addScoreTEXTTextObjectAnimations_1 this _imageCache)
            (jm_addScoreNUMTextObjectAnimations_1 this _imageCache)
            (jm_addUFOSpriteAnimations_1 this _imageCache)
            (jm_addBombSpriteAnimations_1 this _imageCache)
            (jm_addCountTextObjectAnimations_1 this _imageCache)
            (jm_addBombTextNUMTextObjectAnimations_1 this _imageCache)
            (jm_addBaseSpriteAnimations_1 this _imageCache)
            (jm_init_1 (GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_3 (jm_getHashtable_0 this) (jm_getRectangleHashtable_0 this) (jm_getRectangleArrayOfArraysHashtable_0 this)) (JR.i32 (- 1)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))
        (JR.superCall (quote BaseResourceAnimationInterfaceFactoryInterfaceFactory) (function jm_init_1) this _level))))

    
(unless (fboundp 'jm_addInvader1SpriteAnimations_1) (defgeneric jm_addInvader1SpriteAnimations_1 (this p1)))
(defmethod jm_addInvader1SpriteAnimations_1 ((this GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _imageCache)
  (declare (ignorable this _imageCache))
  (let (_Invader1ImageArray _Invader1AnimationInterfaceFactoryInterfaceArray _Invader1ProceduralAnimationInterfaceFactoryInterfaceArray _Invader1LayerInfo)
  (declare (ignorable _Invader1ImageArray _Invader1AnimationInterfaceFactoryInterfaceArray _Invader1ProceduralAnimationInterfaceFactoryInterfaceArray _Invader1LayerInfo))
    (block jreturn
        (setf _Invader1ImageArray (jm_get_1 (jm_getHashtableP_0 _imageCache) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INVADER1_IMAGE_ARRAY_NAME)))
        (if (null _Invader1ImageArray)
            (progn
            (JR.throw (JR.newException "Exception" "Invader1ImageArray was null (This happens 1 time during the initial loading)")))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Invader1ImageArray found" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))))
        (setf _Invader1AnimationInterfaceFactoryInterfaceArray (vector (LazyImageRotationAnimationFactory.jnew_3 1 0 (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 (aref _Invader1ImageArray 0) (jm_getWidth_0 (aref _Invader1ImageArray 0)) (jm_getHeight_0 (aref _Invader1ImageArray 0)) (JR.lexicalField this 'f_angleIncrement) (IndexedAnimationBehaviorFactory.jnew_2 (JR.i32 (- 1)) 1000) t))))
        (setf _Invader1ProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray nil 0))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INVADER1_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _Invader1AnimationInterfaceFactoryInterfaceArray))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INVADER1_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _Invader1ProceduralAnimationInterfaceFactoryInterfaceArray))
        (setf _Invader1LayerInfo (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) 0 0) (jm_getHeight_0 (aref _Invader1ImageArray 0)) (jm_getHeight_0 (aref _Invader1ImageArray 0))))
        (jm_addRectangle_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INVADER1_RECTANGLE_NAME) _Invader1LayerInfo))))

    
(unless (fboundp 'jm_addInvader2SpriteAnimations_1) (defgeneric jm_addInvader2SpriteAnimations_1 (this p1)))
(defmethod jm_addInvader2SpriteAnimations_1 ((this GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _imageCache)
  (declare (ignorable this _imageCache))
  (let (_Invader2ImageArray _Invader2AnimationInterfaceFactoryInterfaceArray _Invader2ProceduralAnimationInterfaceFactoryInterfaceArray _Invader2LayerInfo _rectangleArrayOfArrays _hackScale _Invader21CollisionMask _index _index2)
  (declare (ignorable _Invader2ImageArray _Invader2AnimationInterfaceFactoryInterfaceArray _Invader2ProceduralAnimationInterfaceFactoryInterfaceArray _Invader2LayerInfo _rectangleArrayOfArrays _hackScale _Invader21CollisionMask _index _index2))
    (block jreturn
        (setf _Invader2ImageArray (jm_get_1 (jm_getHashtableP_0 _imageCache) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INVADER2_IMAGE_ARRAY_NAME)))
        (if (null _Invader2ImageArray)
            (progn
            (JR.throw (JR.newException "Exception" "Invader2ImageArray was null (This happens 1 time during the initial loading)")))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Invader2ImageArray found" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))))
        (setf _Invader2AnimationInterfaceFactoryInterfaceArray (vector (LazyImageRotationAnimationFactory.jnew_3 1 1 (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 (aref _Invader2ImageArray 0) (jm_getWidth_0 (aref _Invader2ImageArray 0)) (jm_getHeight_0 (aref _Invader2ImageArray 0)) (JR.lexicalField this 'f_angleIncrement) (IndexedAnimationBehaviorFactory.jnew_2 1 1000) t))))
        (setf _Invader2ProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray nil 0))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INVADER2_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _Invader2AnimationInterfaceFactoryInterfaceArray))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INVADER2_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _Invader2ProceduralAnimationInterfaceFactoryInterfaceArray))
        (setf _Invader2LayerInfo (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) 0 0) (jm_getHeight_0 (aref _Invader2ImageArray 0)) (jm_getHeight_0 (aref _Invader2ImageArray 0))))
        (jm_addRectangle_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INVADER2_RECTANGLE_NAME) _Invader2LayerInfo)
        (setf _rectangleArrayOfArrays (JR.newArray nil 1 360))
        (setf _hackScale (JR.lexicalField this 'f_scale))
        (setf _Invader21CollisionMask (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) (JR.i32 (* 0.0f0 _hackScale)) (JR.i32 (* 0.0f0 _hackScale))) (JR.i32 (* (coerce (JR.i32 (- 48 0)) 'single-float) _hackScale)) (JR.i32 (* (coerce (JR.i32 (- 48 0)) 'single-float) _hackScale))))
        (progn
            (setf _index2 0)
            (block jbreak (loop while (&lt; _index2 1) do
                (block jcontinue
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index 360) do
                    (block jcontinue
                (setf (aref (aref _rectangleArrayOfArrays _index2) _index) _Invader21CollisionMask))
                    (setf _index (JR.i32 (+ _index 1)))))))
                (setf _index2 (JR.i32 (+ _index2 1))))))
        (jm_addRectangleArrayOfArrays_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INVADER2_ANIMATION_NAME) _rectangleArrayOfArrays))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>
    
(unless (fboundp 'jm_addInvader3SpriteAnimations_1) (defgeneric jm_addInvader3SpriteAnimations_1 (this p1)))
(defmethod jm_addInvader3SpriteAnimations_1 ((this GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _imageCache)
  (declare (ignorable this _imageCache))
  (let (_Invader3ImageArray _Invader3AnimationInterfaceFactoryInterfaceArray _Invader3ProceduralAnimationInterfaceFactoryInterfaceArray _Invader3LayerInfo _rectangleArrayOfArrays _hackScale _Invader31CollisionMask _index _index2)
  (declare (ignorable _Invader3ImageArray _Invader3AnimationInterfaceFactoryInterfaceArray _Invader3ProceduralAnimationInterfaceFactoryInterfaceArray _Invader3LayerInfo _rectangleArrayOfArrays _hackScale _Invader31CollisionMask _index _index2))
    (block jreturn
        (setf _Invader3ImageArray (jm_get_1 (jm_getHashtableP_0 _imageCache) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INVADER3_IMAGE_ARRAY_NAME)))
        (if (null _Invader3ImageArray)
            (progn
            (JR.throw (JR.newException "Exception" "Invader3ImageArray was null (This happens 1 time during the initial loading)")))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Invader3ImageArray found" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))))
        (setf _Invader3AnimationInterfaceFactoryInterfaceArray (vector (LazyImageRotationAnimationFactory.jnew_3 1 2 (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 (aref _Invader3ImageArray 0) (jm_getWidth_0 (aref _Invader3ImageArray 0)) (jm_getHeight_0 (aref _Invader3ImageArray 0)) (JR.lexicalField this 'f_angleIncrement) (IndexedAnimationBehaviorFactory.jnew_2 1 1000) t))))
        (setf _Invader3ProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray nil 0))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INVADER3_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _Invader3AnimationInterfaceFactoryInterfaceArray))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INVADER3_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _Invader3ProceduralAnimationInterfaceFactoryInterfaceArray))
        (setf _Invader3LayerInfo (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) 0 0) (jm_getHeight_0 (aref _Invader3ImageArray 0)) (jm_getHeight_0 (aref _Invader3ImageArray 0))))
        (jm_addRectangle_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INVADER3_RECTANGLE_NAME) _Invader3LayerInfo)
        (setf _rectangleArrayOfArrays (JR.newArray nil 1 360))
        (setf _hackScale (JR.lexicalField this 'f_scale))
        (setf _Invader31CollisionMask (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) (JR.i32 (* 0.0f0 _hackScale)) (JR.i32 (* 0.0f0 _hackScale))) (JR.i32 (* (coerce (JR.i32 (- 48 0)) 'single-float) _hackScale)) (JR.i32 (* (coerce (JR.i32 (- 48 0)) 'single-float) _hackScale))))
        (progn
            (setf _index2 0)
            (block jbreak (loop while (&lt; _index2 1) do
                (block jcontinue
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index 360) do
                    (block jcontinue
                (setf (aref (aref _rectangleArrayOfArrays _index2) _index) _Invader31CollisionMask))
                    (setf _index (JR.i32 (+ _index 1)))))))
                (setf _index2 (JR.i32 (+ _index2 1))))))
        (jm_addRectangleArrayOfArrays_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INVADER3_ANIMATION_NAME) _rectangleArrayOfArrays))))

    
(unless (fboundp 'jm_addShipSpriteAnimations_1) (defgeneric jm_addShipSpriteAnimations_1 (this p1)))
(defmethod jm_addShipSpriteAnimations_1 ((this GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _imageCache)
  (declare (ignorable this _imageCache))
  (let (_ShipImageArray _ShipAnimationInterfaceFactoryInterfaceArray _ShipProceduralAnimationInterfaceFactoryInterfaceArray _ShipLayerInfo)
  (declare (ignorable _ShipImageArray _ShipAnimationInterfaceFactoryInterfaceArray _ShipProceduralAnimationInterfaceFactoryInterfaceArray _ShipLayerInfo))
    (block jreturn
        (setf _ShipImageArray (jm_get_1 (jm_getHashtableP_0 _imageCache) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_SHIP_IMAGE_ARRAY_NAME)))
        (if (null _ShipImageArray)
            (progn
            (JR.throw (JR.newException "Exception" "ShipImageArray was null (This happens 1 time during the initial loading)")))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "ShipImageArray found" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))))
        (setf _ShipAnimationInterfaceFactoryInterfaceArray (vector (LazyImageRotationAnimationFactory.jnew_3 1 3 (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 (aref _ShipImageArray 0) (jm_getWidth_0 (aref _ShipImageArray 0)) (jm_getHeight_0 (aref _ShipImageArray 0)) (JR.lexicalField this 'f_angleIncrement) (IndexedAnimationBehaviorFactory.jnew_2 1 1000) t))))
        (setf _ShipProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray nil 0))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_SHIP_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _ShipAnimationInterfaceFactoryInterfaceArray))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_SHIP_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _ShipProceduralAnimationInterfaceFactoryInterfaceArray))
        (setf _ShipLayerInfo (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) 0 0) (jm_getWidth_0 (aref _ShipImageArray 0)) (jm_getHeight_0 (aref _ShipImageArray 0))))
        (jm_addRectangle_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_SHIP_RECTANGLE_NAME) _ShipLayerInfo))))

    
(unless (fboundp 'jm_addBackgroundSpriteAnimations_1) (defgeneric jm_addBackgroundSpriteAnimations_1 (this p1)))
(defmethod jm_addBackgroundSpriteAnimations_1 ((this GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _imageCache)
  (declare (ignorable this _imageCache))
  (let (_BackgroundImageArray _scaleProperties1 _BackgroundAnimationInterfaceFactoryInterfaceArray _BackgroundProceduralAnimationInterfaceFactoryInterfaceArray _BackgroundLayerInfo _rectangleArrayOfArrays _autoScale _newX _newY _BackgroundRotationCollisionMask _index _index2)
  (declare (ignorable _BackgroundImageArray _scaleProperties1 _BackgroundAnimationInterfaceFactoryInterfaceArray _BackgroundProceduralAnimationInterfaceFactoryInterfaceArray _BackgroundLayerInfo _rectangleArrayOfArrays _autoScale _newX _newY _BackgroundRotationCollisionMask _index _index2))
    (block jreturn
        (setf _BackgroundImageArray (jm_get_1 (jm_getHashtableP_0 _imageCache) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BACKGROUND_IMAGE_ARRAY_NAME)))
        (if (null _BackgroundImageArray)
            (progn
            (JR.throw (JR.newException "Exception" "BackgroundImageArray was null (This happens 1 time during the initial loading)")))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "BackgroundImageArray found" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))))
        (setf _BackgroundAnimationInterfaceFactoryInterfaceArray (vector (let ((janon (make-instance 'JAnonymous_org_allbinary_animation_image_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf _scaleProperties) (declare (ignorable janonSelf _scaleProperties)) 
  (let (_scaleProperties1)
  (declare (ignorable _scaleProperties1))
    (block jreturn
                (setf _scaleProperties1 (ScaleProperties.jnew_0))
                (setf (slot-value _scaleProperties1 'f_shouldScale) (slot-value _scaleProperties 'f_shouldScale))
                (setf (slot-value _scaleProperties1 'f_scaleX) (/ (* (slot-value _scaleProperties 'f_scaleX) 116.0f0) 100.0f0))
                (setf (slot-value _scaleProperties1 'f_scaleY) (/ (* (slot-value _scaleProperties 'f_scaleY) 116.0f0) 100.0f0))
                (setf (slot-value _scaleProperties1 'f_scaleWidth) (JR.idiv (JR.i32 (* (slot-value _scaleProperties 'f_scaleWidth) 116)) 100))
                (setf (slot-value _scaleProperties1 'f_scaleHeight) (JR.idiv (JR.i32 (* (slot-value _scaleProperties 'f_scaleHeight) 116)) 100))
                (JR.superCall (quote LazyImageRotationAnimationFactory) (function jm_setInitialScale_1) janonSelf _scaleProperties1)))))) (JR.superInit "LazyImageRotationAnimationFactory" 3 janon 1 4 (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 (aref _BackgroundImageArray 0) (jm_getWidth_0 (aref _BackgroundImageArray 0)) (jm_getHeight_0 (aref _BackgroundImageArray 0)) (JR.lexicalField this 'f_angleIncrement) (IndexedAnimationBehaviorFactory.jnew_2 1 1000) t)) janon)))
        (setf _BackgroundProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray nil 0))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BACKGROUND_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _BackgroundAnimationInterfaceFactoryInterfaceArray))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BACKGROUND_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _BackgroundProceduralAnimationInterfaceFactoryInterfaceArray))
        (setf _BackgroundLayerInfo (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) 0 0) 1000 600))
        (jm_addRectangle_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BACKGROUND_RECTANGLE_NAME) _BackgroundLayerInfo)
        (setf _rectangleArrayOfArrays (JR.newArray nil 1 360))
        (setf _autoScale 1.0f0)
        (setf _newX (/ (- (* (coerce (jm_getWidth_0 _BackgroundLayerInfo) 'single-float) 1.44f0) (coerce (jm_getWidth_0 _BackgroundLayerInfo) 'single-float)) 2.0f0))
        (setf _newY (/ (- (* (coerce (jm_getHeight_0 _BackgroundLayerInfo) 'single-float) 1.44f0) (coerce (jm_getHeight_0 _BackgroundLayerInfo) 'single-float)) 2.0f0))
        (setf _BackgroundRotationCollisionMask (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) (JR.i32 (* (* _newX 3.0f0) _autoScale)) (JR.i32 (* (* _newY 3.0f0) _autoScale))) (JR.i32 (* (coerce (JR.i32 (* (jm_getWidth_0 _BackgroundLayerInfo) 3)) 'single-float) _autoScale)) (JR.i32 (* (coerce (JR.i32 (* (jm_getHeight_0 _BackgroundLayerInfo) 3)) 'single-float) _autoScale))))
        (progn
            (setf _index2 0)
            (block jbreak (loop while (&lt; _index2 1) do
                (block jcontinue
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index 360) do
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                    (block jcontinue
                (setf (aref (aref _rectangleArrayOfArrays _index2) _index) _BackgroundRotationCollisionMask))
                    (setf _index (JR.i32 (+ _index 1)))))))
                (setf _index2 (JR.i32 (+ _index2 1))))))
        (jm_addRectangleArrayOfArrays_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BACKGROUND_ANIMATION_NAME) _rectangleArrayOfArrays))))

    
(unless (fboundp 'jm_addBulletSpriteAnimations_1) (defgeneric jm_addBulletSpriteAnimations_1 (this p1)))
(defmethod jm_addBulletSpriteAnimations_1 ((this GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _imageCache)
  (declare (ignorable this _imageCache))
  (let (_BulletImageArray _BulletAnimationInterfaceFactoryInterfaceArray _BulletProceduralAnimationInterfaceFactoryInterfaceArray _BulletLayerInfo _rectangleArrayOfArrays _hackScale _Bullet1CollisionMask _index _index2)
  (declare (ignorable _BulletImageArray _BulletAnimationInterfaceFactoryInterfaceArray _BulletProceduralAnimationInterfaceFactoryInterfaceArray _BulletLayerInfo _rectangleArrayOfArrays _hackScale _Bullet1CollisionMask _index _index2))
    (block jreturn
        (setf _BulletImageArray (jm_get_1 (jm_getHashtableP_0 _imageCache) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BULLET_IMAGE_ARRAY_NAME)))
        (if (null _BulletImageArray)
            (progn
            (JR.throw (JR.newException "Exception" "BulletImageArray was null (This happens 1 time during the initial loading)")))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "BulletImageArray found" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))))
        (setf _BulletAnimationInterfaceFactoryInterfaceArray (vector (LazyImageRotationAnimationFactory.jnew_3 1 5 (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 (aref _BulletImageArray 0) (jm_getWidth_0 (aref _BulletImageArray 0)) (jm_getHeight_0 (aref _BulletImageArray 0)) (JR.lexicalField this 'f_angleIncrement) (IndexedAnimationBehaviorFactory.jnew_2 1 1000) t))))
        (setf _BulletProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray nil 0))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BULLET_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _BulletAnimationInterfaceFactoryInterfaceArray))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BULLET_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _BulletProceduralAnimationInterfaceFactoryInterfaceArray))
        (setf _BulletLayerInfo (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) 0 0) (jm_getHeight_0 (aref _BulletImageArray 0)) (jm_getHeight_0 (aref _BulletImageArray 0))))
        (jm_addRectangle_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BULLET_RECTANGLE_NAME) _BulletLayerInfo)
        (setf _rectangleArrayOfArrays (JR.newArray nil 1 360))
        (setf _hackScale (JR.lexicalField this 'f_scale))
        (setf _Bullet1CollisionMask (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) (JR.i32 (* 0.0f0 _hackScale)) (JR.i32 (* 0.0f0 _hackScale))) (JR.i32 (* (coerce (JR.i32 (- 8 0)) 'single-float) _hackScale)) (JR.i32 (* (coerce (JR.i32 (- 8 0)) 'single-float) _hackScale))))
        (progn
            (setf _index2 0)
            (block jbreak (loop while (&lt; _index2 1) do
                (block jcontinue
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index 360) do
                    (block jcontinue
                (setf (aref (aref _rectangleArrayOfArrays _index2) _index) _Bullet1CollisionMask))
                    (setf _index (JR.i32 (+ _index 1)))))))
                (setf _index2 (JR.i32 (+ _index2 1))))))
        (jm_addRectangleArrayOfArrays_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BULLET_ANIMATION_NAME) _rectangleArrayOfArrays))))

    
(unless (fboundp 'jm_addLeftSpriteAnimations_1) (defgeneric jm_addLeftSpriteAnimations_1 (this p1)))
(defmethod jm_addLeftSpriteAnimations_1 ((this GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _imageCache)
  (declare (ignorable this _imageCache))
  (let (_LeftImageArray _LeftAnimationInterfaceFactoryInterfaceArray _LeftProceduralAnimationInterfaceFactoryInterfaceArray _LeftLayerInfo _rectangleArrayOfArrays _autoScale _newX _newY _LeftRotationCollisionMask _index _index2)
  (declare (ignorable _LeftImageArray _LeftAnimationInterfaceFactoryInterfaceArray _LeftProceduralAnimationInterfaceFactoryInterfaceArray _LeftLayerInfo _rectangleArrayOfArrays _autoScale _newX _newY _LeftRotationCollisionMask _index _index2))
    (block jreturn
        (setf _LeftImageArray (jm_get_1 (jm_getHashtableP_0 _imageCache) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_LEFT_IMAGE_ARRAY_NAME)))
        (if (null _LeftImageArray)
            (progn
            (JR.throw (JR.newException "Exception" "LeftImageArray was null (This happens 1 time during the initial loading)")))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "LeftImageArray found" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))))
        (setf _LeftAnimationInterfaceFactoryInterfaceArray (vector (LazyImageRotationAnimationFactory.jnew_3 1 6 (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 (aref _LeftImageArray 0) (jm_getWidth_0 (aref _LeftImageArray 0)) (jm_getHeight_0 (aref _LeftImageArray 0)) (JR.lexicalField this 'f_angleIncrement) (IndexedAnimationBehaviorFactory.jnew_2 1 1000) t))))
        (setf _LeftProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray nil 0))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_LEFT_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _LeftAnimationInterfaceFactoryInterfaceArray))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_LEFT_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _LeftProceduralAnimationInterfaceFactoryInterfaceArray))
        (setf _LeftLayerInfo (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) 0 0) 128 128))
        (jm_addRectangle_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_LEFT_RECTANGLE_NAME) _LeftLayerInfo)
        (setf _rectangleArrayOfArrays (JR.newArray nil 1 360))
        (setf _autoScale 1.0f0)
        (setf _newX (/ (- (* (coerce (jm_getWidth_0 _LeftLayerInfo) 'single-float) 1.44f0) (coerce (jm_getWidth_0 _LeftLayerInfo) 'single-float)) 2.0f0))
        (setf _newY (/ (- (* (coerce (jm_getHeight_0 _LeftLayerInfo) 'single-float) 1.44f0) (coerce (jm_getHeight_0 _LeftLayerInfo) 'single-float)) 2.0f0))
        (setf _LeftRotationCollisionMask (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) (JR.i32 (* (* _newX 3.0f0) _autoScale)) (JR.i32 (* (* _newY 3.0f0) _autoScale))) (JR.i32 (* (coerce (JR.i32 (* (jm_getWidth_0 _LeftLayerInfo) 3)) 'single-float) _autoScale)) (JR.i32 (* (coerce (JR.i32 (* (jm_getHeight_0 _LeftLayerInfo) 3)) 'single-float) _autoScale))))
        (progn
            (setf _index2 0)
            (block jbreak (loop while (&lt; _index2 1) do
                (block jcontinue
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index 360) do
                    (block jcontinue
                (setf (aref (aref _rectangleArrayOfArrays _index2) _index) _LeftRotationCollisionMask))
                    (setf _index (JR.i32 (+ _index 1)))))))
                (setf _index2 (JR.i32 (+ _index2 1))))))
        (jm_addRectangleArrayOfArrays_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_LEFT_ANIMATION_NAME) _rectangleArrayOfArrays))))

    
(unless (fboundp 'jm_addRightSpriteAnimations_1) (defgeneric jm_addRightSpriteAnimations_1 (this p1)))
(defmethod jm_addRightSpriteAnimations_1 ((this GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _imageCache)
  (declare (ignorable this _imageCache))
  (let (_RightImageArray _RightAnimationInterfaceFactoryInterfaceArray _RightProceduralAnimationInterfaceFactoryInterfaceArray _RightLayerInfo _rectangleArrayOfArrays _hackScale _Right1CollisionMask _index _index2)
  (declare (ignorable _RightImageArray _RightAnimationInterfaceFactoryInterfaceArray _RightProceduralAnimationInterfaceFactoryInterfaceArray _RightLayerInfo _rectangleArrayOfArrays _hackScale _Right1CollisionMask _index _index2))
    (block jreturn
        (setf _RightImageArray (jm_get_1 (jm_getHashtableP_0 _imageCache) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_RIGHT_IMAGE_ARRAY_NAME)))
        (if (null _RightImageArray)
            (progn
            (JR.throw (JR.newException "Exception" "RightImageArray was null (This happens 1 time during the initial loading)")))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "RightImageArray found" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))))
        (setf _RightAnimationInterfaceFactoryInterfaceArray (vector (LazyImageRotationAnimationFactory.jnew_3 1 7 (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 (aref _RightImageArray 0) (jm_getWidth_0 (aref _RightImageArray 0)) (jm_getHeight_0 (aref _RightImageArray 0)) (JR.lexicalField this 'f_angleIncrement) (IndexedAnimationBehaviorFactory.jnew_2 1 1000) t))))
        (setf _RightProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray nil 0))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_RIGHT_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _RightAnimationInterfaceFactoryInterfaceArray))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_RIGHT_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _RightProceduralAnimationInterfaceFactoryInterfaceArray))
        (setf _RightLayerInfo (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) 0 0) 128 128))
        (jm_addRectangle_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_RIGHT_RECTANGLE_NAME) _RightLayerInfo)
        (setf _rectangleArrayOfArrays (JR.newArray nil 1 360))
        (setf _hackScale (JR.lexicalField this 'f_scale))
        (setf _Right1CollisionMask (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) (JR.i32 (* 0.0f0 _hackScale)) (JR.i32 (* 0.0f0 _hackScale))) (JR.i32 (* (coerce (JR.i32 (- 512 0)) 'single-float) _hackScale)) (JR.i32 (* (coerce (JR.i32 (- 512 0)) 'single-float) _hackScale))))
        (progn
            (setf _index2 0)
            (block jbreak (loop while (&lt; _index2 1) do
                (block jcontinue
            (progn
                (setf _index 0)
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                (block jbreak (loop while (&lt; _index 360) do
                    (block jcontinue
                (setf (aref (aref _rectangleArrayOfArrays _index2) _index) _Right1CollisionMask))
                    (setf _index (JR.i32 (+ _index 1)))))))
                (setf _index2 (JR.i32 (+ _index2 1))))))
        (jm_addRectangleArrayOfArrays_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_RIGHT_ANIMATION_NAME) _rectangleArrayOfArrays))))

    
(unless (fboundp 'jm_addFireSpriteAnimations_1) (defgeneric jm_addFireSpriteAnimations_1 (this p1)))
(defmethod jm_addFireSpriteAnimations_1 ((this GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _imageCache)
  (declare (ignorable this _imageCache))
  (let (_FireImageArray _FireAnimationInterfaceFactoryInterfaceArray _FireProceduralAnimationInterfaceFactoryInterfaceArray _FireLayerInfo _rectangleArrayOfArrays _autoScale _newX _newY _FireRotationCollisionMask _index _index2)
  (declare (ignorable _FireImageArray _FireAnimationInterfaceFactoryInterfaceArray _FireProceduralAnimationInterfaceFactoryInterfaceArray _FireLayerInfo _rectangleArrayOfArrays _autoScale _newX _newY _FireRotationCollisionMask _index _index2))
    (block jreturn
        (setf _FireImageArray (jm_get_1 (jm_getHashtableP_0 _imageCache) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_FIRE_IMAGE_ARRAY_NAME)))
        (if (null _FireImageArray)
            (progn
            (JR.throw (JR.newException "Exception" "FireImageArray was null (This happens 1 time during the initial loading)")))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "FireImageArray found" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))))
        (setf _FireAnimationInterfaceFactoryInterfaceArray (vector (LazyImageRotationAnimationFactory.jnew_3 1 8 (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 (aref _FireImageArray 0) (jm_getWidth_0 (aref _FireImageArray 0)) (jm_getHeight_0 (aref _FireImageArray 0)) (JR.lexicalField this 'f_angleIncrement) (IndexedAnimationBehaviorFactory.jnew_2 1 1000) t))))
        (setf _FireProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray nil 0))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_FIRE_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _FireAnimationInterfaceFactoryInterfaceArray))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_FIRE_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _FireProceduralAnimationInterfaceFactoryInterfaceArray))
        (setf _FireLayerInfo (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) 0 0) 128 128))
        (jm_addRectangle_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_FIRE_RECTANGLE_NAME) _FireLayerInfo)
        (setf _rectangleArrayOfArrays (JR.newArray nil 1 360))
        (setf _autoScale 1.0f0)
        (setf _newX (/ (- (* (coerce (jm_getWidth_0 _FireLayerInfo) 'single-float) 1.44f0) (coerce (jm_getWidth_0 _FireLayerInfo) 'single-float)) 2.0f0))
        (setf _newY (/ (- (* (coerce (jm_getHeight_0 _FireLayerInfo) 'single-float) 1.44f0) (coerce (jm_getHeight_0 _FireLayerInfo) 'single-float)) 2.0f0))
        (setf _FireRotationCollisionMask (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) (JR.i32 (* (* _newX 3.0f0) _autoScale)) (JR.i32 (* (* _newY 3.0f0) _autoScale))) (JR.i32 (* (coerce (JR.i32 (* (jm_getWidth_0 _FireLayerInfo) 3)) 'single-float) _autoScale)) (JR.i32 (* (coerce (JR.i32 (* (jm_getHeight_0 _FireLayerInfo) 3)) 'single-float) _autoScale))))
        (progn
            (setf _index2 0)
            (block jbreak (loop while (&lt; _index2 1) do
                (block jcontinue
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index 360) do
                    (block jcontinue
                (setf (aref (aref _rectangleArrayOfArrays _index2) _index) _FireRotationCollisionMask))
                    (setf _index (JR.i32 (+ _index 1)))))))
                (setf _index2 (JR.i32 (+ _index2 1))))))
        (jm_addRectangleArrayOfArrays_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_FIRE_ANIMATION_NAME) _rectangleArrayOfArrays))))

    
(unless (fboundp 'jm_addScoreTEXTTextObjectAnimations_1) (defgeneric jm_addScoreTEXTTextObjectAnimations_1 (this p1)))
(defmethod jm_addScoreTEXTTextObjectAnimations_1 ((this GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _imageCache)
  (declare (ignorable this _imageCache))
  (let (_ScoreTEXTTextAnimationSize _ScoreTEXTAnimationInterfaceFactoryInterfaceArray _ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray _ScoreTEXTLayerInfo)
  (declare (ignorable _ScoreTEXTTextAnimationSize _ScoreTEXTAnimationInterfaceFactoryInterfaceArray _ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray _ScoreTEXTLayerInfo))
    (block jreturn
        (setf _ScoreTEXTTextAnimationSize (JR.idiv (JR.i32 (* 20 3)) 2))
        (setf _ScoreTEXTAnimationInterfaceFactoryInterfaceArray (vector (CustomTextAnimationFactory.jnew_3 "SCORE:" _ScoreTEXTTextAnimationSize (AnimationBehaviorFactory.jm_getInstance_0))))
        (setf _ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray nil 0))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_SCORETEXT_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _ScoreTEXTAnimationInterfaceFactoryInterfaceArray))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_SCORETEXT_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray))
        (setf _ScoreTEXTLayerInfo (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) 0 0) (JR.i32 (* _ScoreTEXTTextAnimationSize (JR.i32 (- 12 1)))) _ScoreTEXTTextAnimationSize))
        (jm_addRectangle_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_SCORETEXT_RECTANGLE_NAME) _ScoreTEXTLayerInfo))))

    
(unless (fboundp 'jm_addScoreNUMTextObjectAnimations_1) (defgeneric jm_addScoreNUMTextObjectAnimations_1 (this p1)))
(defmethod jm_addScoreNUMTextObjectAnimations_1 ((this GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _imageCache)
  (declare (ignorable this _imageCache))
  (let (_ScoreNUMTextAnimationSize _ScoreNUMAnimationInterfaceFactoryInterfaceArray _ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray _ScoreNUMLayerInfo)
  (declare (ignorable _ScoreNUMTextAnimationSize _ScoreNUMAnimationInterfaceFactoryInterfaceArray _ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray _ScoreNUMLayerInfo))
    (block jreturn
        (setf _ScoreNUMTextAnimationSize (JR.idiv (JR.i32 (* 20 3)) 2))
        (setf _ScoreNUMAnimationInterfaceFactoryInterfaceArray (vector (CustomTextAnimationFactory.jnew_3 "00000" _ScoreNUMTextAnimationSize (AnimationBehaviorFactory.jm_getInstance_0))))
        (setf _ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray nil 0))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_SCORENUM_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _ScoreNUMAnimationInterfaceFactoryInterfaceArray))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_SCORENUM_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray))
        (setf _ScoreNUMLayerInfo (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) 0 0) (JR.i32 (* _ScoreNUMTextAnimationSize (JR.i32 (- 12 1)))) _ScoreNUMTextAnimationSize))
        (jm_addRectangle_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_SCORENUM_RECTANGLE_NAME) _ScoreNUMLayerInfo))))

    
(unless (fboundp 'jm_addUFOSpriteAnimations_1) (defgeneric jm_addUFOSpriteAnimations_1 (this p1)))
(defmethod jm_addUFOSpriteAnimations_1 ((this GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _imageCache)
  (declare (ignorable this _imageCache))
  (let (_UFOImageArray _UFOAnimationInterfaceFactoryInterfaceArray _UFOProceduralAnimationInterfaceFactoryInterfaceArray _UFOLayerInfo _rectangleArrayOfArrays _hackScale _UFO1CollisionMask _index _index2)
  (declare (ignorable _UFOImageArray _UFOAnimationInterfaceFactoryInterfaceArray _UFOProceduralAnimationInterfaceFactoryInterfaceArray _UFOLayerInfo _rectangleArrayOfArrays _hackScale _UFO1CollisionMask _index _index2))
    (block jreturn
        (setf _UFOImageArray (jm_get_1 (jm_getHashtableP_0 _imageCache) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_UFO_IMAGE_ARRAY_NAME)))
        (if (null _UFOImageArray)
            (progn
            (JR.throw (JR.newException "Exception" "UFOImageArray was null (This happens 1 time during the initial loading)")))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "UFOImageArray found" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))))
        (setf _UFOAnimationInterfaceFactoryInterfaceArray (vector (LazyImageRotationAnimationFactory.jnew_3 1 11 (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 (aref _UFOImageArray 0) (jm_getWidth_0 (aref _UFOImageArray 0)) (jm_getHeight_0 (aref _UFOImageArray 0)) (JR.lexicalField this 'f_angleIncrement) (IndexedAnimationBehaviorFactory.jnew_2 1 1000) t))))
        (setf _UFOProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray nil 0))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_UFO_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _UFOAnimationInterfaceFactoryInterfaceArray))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_UFO_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _UFOProceduralAnimationInterfaceFactoryInterfaceArray))
        (setf _UFOLayerInfo (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) 0 0) (jm_getHeight_0 (aref _UFOImageArray 0)) (jm_getHeight_0 (aref _UFOImageArray 0))))
        (jm_addRectangle_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_UFO_RECTANGLE_NAME) _UFOLayerInfo)
        (setf _rectangleArrayOfArrays (JR.newArray nil 1 360))
        (setf _hackScale (JR.lexicalField this 'f_scale))
        (setf _UFO1CollisionMask (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) (JR.i32 (* 0.0f0 _hackScale)) (JR.i32 (* 0.0f0 _hackScale))) (JR.i32 (* (coerce (JR.i32 (- 64 0)) 'single-float) _hackScale)) (JR.i32 (* (coerce (JR.i32 (- 64 0)) 'single-float) _hackScale))))
        (progn
            (setf _index2 0)
            (block jbreak (loop while (&lt; _index2 1) do
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                (block jcontinue
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index 360) do
                    (block jcontinue
                (setf (aref (aref _rectangleArrayOfArrays _index2) _index) _UFO1CollisionMask))
                    (setf _index (JR.i32 (+ _index 1)))))))
                (setf _index2 (JR.i32 (+ _index2 1))))))
        (jm_addRectangleArrayOfArrays_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_UFO_ANIMATION_NAME) _rectangleArrayOfArrays))))

    
(unless (fboundp 'jm_addBombSpriteAnimations_1) (defgeneric jm_addBombSpriteAnimations_1 (this p1)))
(defmethod jm_addBombSpriteAnimations_1 ((this GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _imageCache)
  (declare (ignorable this _imageCache))
  (let (_BombImageArray _BombAnimationInterfaceFactoryInterfaceArray _BombProceduralAnimationInterfaceFactoryInterfaceArray _BombLayerInfo _rectangleArrayOfArrays _hackScale _Bomb1CollisionMask _index _index2)
  (declare (ignorable _BombImageArray _BombAnimationInterfaceFactoryInterfaceArray _BombProceduralAnimationInterfaceFactoryInterfaceArray _BombLayerInfo _rectangleArrayOfArrays _hackScale _Bomb1CollisionMask _index _index2))
    (block jreturn
        (setf _BombImageArray (jm_get_1 (jm_getHashtableP_0 _imageCache) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BOMB_IMAGE_ARRAY_NAME)))
        (if (null _BombImageArray)
            (progn
            (JR.throw (JR.newException "Exception" "BombImageArray was null (This happens 1 time during the initial loading)")))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "BombImageArray found" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))))
        (setf _BombAnimationInterfaceFactoryInterfaceArray (vector (LazyImageRotationAnimationFactory.jnew_3 1 12 (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 (aref _BombImageArray 0) (jm_getWidth_0 (aref _BombImageArray 0)) (jm_getHeight_0 (aref _BombImageArray 0)) (JR.lexicalField this 'f_angleIncrement) (IndexedAnimationBehaviorFactory.jnew_2 1 1000) t))))
        (setf _BombProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray nil 0))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BOMB_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _BombAnimationInterfaceFactoryInterfaceArray))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BOMB_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _BombProceduralAnimationInterfaceFactoryInterfaceArray))
        (setf _BombLayerInfo (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) 0 0) (jm_getHeight_0 (aref _BombImageArray 0)) (jm_getHeight_0 (aref _BombImageArray 0))))
        (jm_addRectangle_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BOMB_RECTANGLE_NAME) _BombLayerInfo)
        (setf _rectangleArrayOfArrays (JR.newArray nil 1 360))
        (setf _hackScale (JR.lexicalField this 'f_scale))
        (setf _Bomb1CollisionMask (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) (JR.i32 (* 0.0f0 _hackScale)) (JR.i32 (* 0.0f0 _hackScale))) (JR.i32 (* (coerce (JR.i32 (- 16 0)) 'single-float) _hackScale)) (JR.i32 (* (coerce (JR.i32 (- 16 0)) 'single-float) _hackScale))))
        (progn
            (setf _index2 0)
            (block jbreak (loop while (&lt; _index2 1) do
                (block jcontinue
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index 360) do
                    (block jcontinue
                (setf (aref (aref _rectangleArrayOfArrays _index2) _index) _Bomb1CollisionMask))
                    (setf _index (JR.i32 (+ _index 1)))))))
                (setf _index2 (JR.i32 (+ _index2 1))))))
        (jm_addRectangleArrayOfArrays_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BOMB_ANIMATION_NAME) _rectangleArrayOfArrays))))

    
(unless (fboundp 'jm_addCountTextObjectAnimations_1) (defgeneric jm_addCountTextObjectAnimations_1 (this p1)))
(defmethod jm_addCountTextObjectAnimations_1 ((this GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _imageCache)
  (declare (ignorable this _imageCache))
  (let (_CountTextAnimationSize _CountAnimationInterfaceFactoryInterfaceArray _CountProceduralAnimationInterfaceFactoryInterfaceArray _CountLayerInfo)
  (declare (ignorable _CountTextAnimationSize _CountAnimationInterfaceFactoryInterfaceArray _CountProceduralAnimationInterfaceFactoryInterfaceArray _CountLayerInfo))
    (block jreturn
        (setf _CountTextAnimationSize (JR.idiv (JR.i32 (* 20 3)) 2))
        (setf _CountAnimationInterfaceFactoryInterfaceArray (vector (CustomTextAnimationFactory.jnew_3 "24" _CountTextAnimationSize (AnimationBehaviorFactory.jm_getInstance_0))))
        (setf _CountProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray nil 0))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_COUNT_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _CountAnimationInterfaceFactoryInterfaceArray))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_COUNT_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _CountProceduralAnimationInterfaceFactoryInterfaceArray))
        (setf _CountLayerInfo (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) 0 0) (JR.i32 (* _CountTextAnimationSize (JR.i32 (- 12 1)))) _CountTextAnimationSize))
        (jm_addRectangle_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_COUNT_RECTANGLE_NAME) _CountLayerInfo))))

    
(unless (fboundp 'jm_addBombTextNUMTextObjectAnimations_1) (defgeneric jm_addBombTextNUMTextObjectAnimations_1 (this p1)))
(defmethod jm_addBombTextNUMTextObjectAnimations_1 ((this GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _imageCache)
  (declare (ignorable this _imageCache))
  (let (_BombTextNUMTextAnimationSize _BombTextNUMAnimationInterfaceFactoryInterfaceArray _BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray _BombTextNUMLayerInfo)
  (declare (ignorable _BombTextNUMTextAnimationSize _BombTextNUMAnimationInterfaceFactoryInterfaceArray _BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray _BombTextNUMLayerInfo))
    (block jreturn
        (setf _BombTextNUMTextAnimationSize (JR.idiv (JR.i32 (* 20 3)) 2))
        (setf _BombTextNUMAnimationInterfaceFactoryInterfaceArray (vector (CustomTextAnimationFactory.jnew_3 "Text" _BombTextNUMTextAnimationSize (AnimationBehaviorFactory.jm_getInstance_0))))
        (setf _BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray nil 0))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BOMBTEXTNUM_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _BombTextNUMAnimationInterfaceFactoryInterfaceArray))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray))
        (setf _BombTextNUMLayerInfo (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) 0 0) (JR.i32 (* _BombTextNUMTextAnimationSize (JR.i32 (- 12 1)))) _BombTextNUMTextAnimationSize))
        (jm_addRectangle_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BOMBTEXTNUM_RECTANGLE_NAME) _BombTextNUMLayerInfo))))

    
(unless (fboundp 'jm_addBaseSpriteAnimations_1) (defgeneric jm_addBaseSpriteAnimations_1 (this p1)))
(defmethod jm_addBaseSpriteAnimations_1 ((this GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _imageCache)
  (declare (ignorable this _imageCache))
  (let (_BaseImageArray _BaseAnimationInterfaceFactoryInterfaceArray _BaseProceduralAnimationInterfaceFactoryInterfaceArray _BaseLayerInfo _rectangleArrayOfArrays _hackScale _Base1CollisionMask _index _index2)
  (declare (ignorable _BaseImageArray _BaseAnimationInterfaceFactoryInterfaceArray _BaseProceduralAnimationInterfaceFactoryInterfaceArray _BaseLayerInfo _rectangleArrayOfArrays _hackScale _Base1CollisionMask _index _index2))
    (block jreturn
        (setf _BaseImageArray (jm_get_1 (jm_getHashtableP_0 _imageCache) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BASE_IMAGE_ARRAY_NAME)))
        (if (null _BaseImageArray)
            (progn
            (JR.throw (JR.newException "Exception" "BaseImageArray was null (This happens 1 time during the initial loading)")))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "BaseImageArray found" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))))
        (setf _BaseAnimationInterfaceFactoryInterfaceArray (vector (LazyImageRotationAnimationFactory.jnew_3 1 15 (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 (aref _BaseImageArray 0) (jm_getWidth_0 (aref _BaseImageArray 0)) (jm_getHeight_0 (aref _BaseImageArray 0)) (JR.lexicalField this 'f_angleIncrement) (IndexedAnimationBehaviorFactory.jnew_2 1 1000) t))))
        (setf _BaseProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray nil 0))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BASE_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _BaseAnimationInterfaceFactoryInterfaceArray))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BASE_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _BaseProceduralAnimationInterfaceFactoryInterfaceArray))
        (setf _BaseLayerInfo (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) 0 0) (jm_getHeight_0 (aref _BaseImageArray 0)) (jm_getHeight_0 (aref _BaseImageArray 0))))
        (jm_addRectangle_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BASE_RECTANGLE_NAME) _BaseLayerInfo)
        (setf _rectangleArrayOfArrays (JR.newArray nil 1 360))
        (setf _hackScale (JR.lexicalField this 'f_scale))
        (setf _Base1CollisionMask (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) (JR.i32 (* 0.0f0 _hackScale)) (JR.i32 (* 0.0f0 _hackScale))) (JR.i32 (* (coerce (JR.i32 (- 5 0)) 'single-float) _hackScale)) (JR.i32 (* (coerce (JR.i32 (- 8 0)) 'single-float) _hackScale))))
        (progn
            (setf _index2 0)
            (block jbreak (loop while (&lt; _index2 1) do
                (block jcontinue
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index 360) do
                    (block jcontinue
                (setf (aref (aref _rectangleArrayOfArrays _index2) _index) _Base1CollisionMask))
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                    (setf _index (JR.i32 (+ _index 1)))))))
                (setf _index2 (JR.i32 (+ _index2 1))))))
        (jm_addRectangleArrayOfArrays_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BASE_ANIMATION_NAME) _rectangleArrayOfArrays))))

    
(unless (fboundp 'jm_isLoadingLevel_1) (defgeneric jm_isLoadingLevel_1 (this p1)))
(defmethod jm_isLoadingLevel_1 ((this GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _level)
  (declare (ignorable this _level))
  (let ()
    (block jreturn
        (if (= _level (jm_getLevel_0 (slot-value (ResourceLoadingLevelFactory.jm_getInstance_0) 'f_LOAD_GAME)))
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn (JR.superCall (quote BaseResourceAnimationInterfaceFactoryInterfaceFactory) (function jm_isLoadingLevel_1) this _level)))))))

    
(unless (fboundp 'jm_isFeature_0) (defgeneric jm_isFeature_0 (this)))
(defmethod jm_isFeature_0 ((this GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))
  (declare (ignorable this))
  (let (_features)
  (declare (ignorable _features))
    (block jreturn
        (setf _features (Features.jm_getInstance_0))
        (if (and (and (jm_isFeature_1 _features (slot-value (GraphicsFeatureFactory.jm_getInstance_0) 'f_IMAGE_GRAPHICS)) (jm_isFeature_1 _features (slot-value (GraphicsFeatureFactory.jm_getInstance_0) 'f_IMAGE_TO_ARRAY_GRAPHICS))) (not (jm_isDefault_1 _features (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL))))
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn nil))))))

    
(unless (fboundp 'jm_addRectangles_0) (defgeneric jm_addRectangles_0 (this)))
(defmethod jm_addRectangles_0 ((this GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "BaseResourceAnimationInterfaceFactoryInterfaceFactory")


(JR.classPackage "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "org.allbinary.animation.image")

(defclass JAnonymous_org_allbinary_animation_image_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1 (LazyImageRotationAnimationFactory) ((jcallbacks :initform #())))
(JR.defmethod jm_setInitialScale_1 ((this JAnonymous_org_allbinary_animation_image_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1) _scaleProperties) (funcall (aref (slot-value this 'jcallbacks) 0) this _scaleProperties))

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>;;;;instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.animation.image

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory (BaseResourceAnimationInterfaceFactoryInterfaceFactory)
  ((f_stringUtil :initform nil)
   (f_pointFactory :initform nil)
   (f_specialAnimationResources :initform nil)
   (f_scale :initform 0.0f0)
   (f_halfScale :initform 0.0f0)
   (f_scaleTouchButtons :initform 0.0f0)
   (f_animationScale :initform 0)
   (f_NaN :initform 0)
   (f_angleIncrement :initform 0)
   (f_sequenceArray :initform nil)))

    
(defun GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)))
    (GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_0 this)
    this))

(defun GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "BaseResourceAnimationInterfaceFactoryInterfaceFactory" 4 this "Game Image Animations" (jm_createHashtable_0 (StdUtil.jm_getInstance_0)) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0))
    (setf (slot-value this 'f_specialAnimationResources) (GD1SpecialAnimationResources.jm_getInstance_0))
    (setf (slot-value this 'f_scale) (slot-value (GD1LayoutUtil.jm_getInstance_0) 'f_scale))
    (setf (slot-value this 'f_halfScale) (/ (JR.lexicalField this 'f_scale) 2.0f0))
    (setf (slot-value this 'f_scaleTouchButtons) (jm_getGameScale_3 (GDConfig.jm_getInstance_0) 1.0f0 1.0f0 1.0f0))
    (setf (slot-value this 'f_animationScale) 1)
    (setf (slot-value this 'f_NaN) 0)
    (setf (slot-value this 'f_angleIncrement) 1)
    (setf (slot-value this 'f_sequenceArray) (vector (JR.i32 (- 1)))) nil)))
  this)

    
(unless (fboundp 'jm_init_1) (defgeneric jm_init_1 (this p1)))
(defmethod jm_init_1 ((this GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _level)
  (declare (ignorable this _level))
  (let ()
    (block jreturn
        (jm_init_2 this (ImageCacheFactory.jm_getInstance_0) _level))))

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _imageCache _level)
  (declare (ignorable this _imageCache _level))
  (let (_gameTickDisplayInfoSingleton)
  (declare (ignorable _gameTickDisplayInfoSingleton))
    (block jreturn
        (if (jm_isInitialized_0 this)
            (progn
            (return-from jreturn)))
        (handler-case (progn
            (setf _gameTickDisplayInfoSingleton (GameTickDisplayInfoSingleton.jm_getInstance_0))
            (jm_addBackgroundSpriteAnimations_1 this _imageCache)
            (jm_addTitleTextObjectAnimations_1 this _imageCache)
            (jm_addInstruction1TextObjectAnimations_1 this _imageCache)
            (jm_addInstruction2TextObjectAnimations_1 this _imageCache)
            (jm_addInstruction1bTextObjectAnimations_1 this _imageCache)
            (jm_init_1 (GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_3 (jm_getHashtable_0 this) (jm_getRectangleHashtable_0 this) (jm_getRectangleArrayOfArraysHashtable_0 this)) (JR.i32 (- 1)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))
        (JR.superCall (quote BaseResourceAnimationInterfaceFactoryInterfaceFactory) (function jm_init_1) this _level))))

    
(unless (fboundp 'jm_addBackgroundSpriteAnimations_1) (defgeneric jm_addBackgroundSpriteAnimations_1 (this p1)))
(defmethod jm_addBackgroundSpriteAnimations_1 ((this GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _imageCache)
  (declare (ignorable this _imageCache))
  (let (_BackgroundImageArray _scaleProperties1 _BackgroundAnimationInterfaceFactoryInterfaceArray _BackgroundProceduralAnimationInterfaceFactoryInterfaceArray _BackgroundLayerInfo _rectangleArrayOfArrays _hackScale _Background1CollisionMask _index _index2)
  (declare (ignorable _BackgroundImageArray _scaleProperties1 _BackgroundAnimationInterfaceFactoryInterfaceArray _BackgroundProceduralAnimationInterfaceFactoryInterfaceArray _BackgroundLayerInfo _rectangleArrayOfArrays _hackScale _Background1CollisionMask _index _index2))
    (block jreturn
        (setf _BackgroundImageArray (jm_get_1 (jm_getHashtableP_0 _imageCache) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BACKGROUND_IMAGE_ARRAY_NAME)))
        (if (null _BackgroundImageArray)
            (progn
            (JR.throw (JR.newException "Exception" "BackgroundImageArray was null (This happens 1 time during the initial loading)")))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "BackgroundImageArray found" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))))
        (setf _BackgroundAnimationInterfaceFactoryInterfaceArray (vector (let ((janon (make-instance 'JAnonymous_org_allbinary_animation_image_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf _scaleProperties) (declare (ignorable janonSelf _scaleProperties)) 
  (let (_scaleProperties1)
  (declare (ignorable _scaleProperties1))
    (block jreturn
                (setf _scaleProperties1 (ScaleProperties.jnew_0))
                (setf (slot-value _scaleProperties1 'f_shouldScale) (slot-value _scaleProperties 'f_shouldScale))
                (setf (slot-value _scaleProperties1 'f_scaleX) (/ (* (slot-value _scaleProperties 'f_scaleX) 116.0f0) 100.0f0))
                (setf (slot-value _scaleProperties1 'f_scaleY) (/ (* (slot-value _scaleProperties 'f_scaleY) 116.0f0) 100.0f0))
                (setf (slot-value _scaleProperties1 'f_scaleWidth) (JR.idiv (JR.i32 (* (slot-value _scaleProperties 'f_scaleWidth) 116)) 100))
                (setf (slot-value _scaleProperties1 'f_scaleHeight) (JR.idiv (JR.i32 (* (slot-value _scaleProperties 'f_scaleHeight) 116)) 100))
                (JR.superCall (quote LazyImageRotationAnimationFactory) (function jm_setInitialScale_1) janonSelf _scaleProperties1)))))) (JR.superInit "LazyImageRotationAnimationFactory" 3 janon 2 0 (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 (aref _BackgroundImageArray 0) (jm_getWidth_0 (aref _BackgroundImageArray 0)) (jm_getHeight_0 (aref _BackgroundImageArray 0)) (JR.lexicalField this 'f_angleIncrement) (IndexedAnimationBehaviorFactory.jnew_2 1 1000) t)) janon)))
        (setf _BackgroundProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray nil 0))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BACKGROUND_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _BackgroundAnimationInterfaceFactoryInterfaceArray))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BACKGROUND_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _BackgroundProceduralAnimationInterfaceFactoryInterfaceArray))
        (setf _BackgroundLayerInfo (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) 0 0) 1077 557))
        (jm_addRectangle_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BACKGROUND_RECTANGLE_NAME) _BackgroundLayerInfo)
        (setf _rectangleArrayOfArrays (JR.newArray nil 1 360))
        (setf _hackScale (JR.lexicalField this 'f_scale))
        (setf _Background1CollisionMask (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) (JR.i32 (* 0.0f0 _hackScale)) (JR.i32 (* 0.0f0 _hackScale))) (JR.i32 (* (coerce (JR.i32 (- 2250 0)) 'single-float) _hackScale)) (JR.i32 (* (coerce (JR.i32 (- 1500 0)) 'single-float) _hackScale))))
        (progn
            (setf _index2 0)
            (block jbreak (loop while (&lt; _index2 1) do
                (block jcontinue
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index 360) do
                    (block jcontinue
                (setf (aref (aref _rectangleArrayOfArrays _index2) _index) _Background1CollisionMask))
                    (setf _index (JR.i32 (+ _index 1)))))))
                (setf _index2 (JR.i32 (+ _index2 1))))))
        (jm_addRectangleArrayOfArrays_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BACKGROUND_ANIMATION_NAME) _rectangleArrayOfArrays))))

    
(unless (fboundp 'jm_addTitleTextObjectAnimations_1) (defgeneric jm_addTitleTextObjectAnimations_1 (this p1)))
(defmethod jm_addTitleTextObjectAnimations_1 ((this GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _imageCache)
  (declare (ignorable this _imageCache))
  (let (_TitleTextAnimationSize _TitleAnimationInterfaceFactoryInterfaceArray _TitleProceduralAnimationInterfaceFactoryInterfaceArray _TitleLayerInfo)
  (declare (ignorable _TitleTextAnimationSize _TitleAnimationInterfaceFactoryInterfaceArray _TitleProceduralAnimationInterfaceFactoryInterfaceArray _TitleLayerInfo))
    (block jreturn
        (setf _TitleTextAnimationSize (JR.idiv (JR.i32 (* 34 3)) 2))
        (setf _TitleAnimationInterfaceFactoryInterfaceArray (vector (CustomTextAnimationFactory.jnew_3 "Mini Space Invaders" _TitleTextAnimationSize (AnimationBehaviorFactory.jm_getInstance_0))))
        (setf _TitleProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray nil 0))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_TITLE_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _TitleAnimationInterfaceFactoryInterfaceArray))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_TITLE_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _TitleProceduralAnimationInterfaceFactoryInterfaceArray))
        (setf _TitleLayerInfo (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) 0 0) (JR.i32 (* _TitleTextAnimationSize (JR.i32 (- 12 1)))) _TitleTextAnimationSize))
        (jm_addRectangle_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_TITLE_RECTANGLE_NAME) _TitleLayerInfo))))

    
(unless (fboundp 'jm_addInstruction1TextObjectAnimations_1) (defgeneric jm_addInstruction1TextObjectAnimations_1 (this p1)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>(defmethod jm_addInstruction1TextObjectAnimations_1 ((this GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _imageCache)
  (declare (ignorable this _imageCache))
  (let (_Instruction1TextAnimationSize _Instruction1AnimationInterfaceFactoryInterfaceArray _Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray _Instruction1LayerInfo)
  (declare (ignorable _Instruction1TextAnimationSize _Instruction1AnimationInterfaceFactoryInterfaceArray _Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray _Instruction1LayerInfo))
    (block jreturn
        (setf _Instruction1TextAnimationSize (JR.idiv (JR.i32 (* 20 3)) 2))
        (setf _Instruction1AnimationInterfaceFactoryInterfaceArray (vector (CustomTextAnimationFactory.jnew_3 "Desktop - Left, Right to move base, Ctrl or Space to Fire. " _Instruction1TextAnimationSize (AnimationBehaviorFactory.jm_getInstance_0))))
        (setf _Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray nil 0))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INSTRUCTION1_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _Instruction1AnimationInterfaceFactoryInterfaceArray))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INSTRUCTION1_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray))
        (setf _Instruction1LayerInfo (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) 0 0) (JR.i32 (* _Instruction1TextAnimationSize (JR.i32 (- 12 1)))) _Instruction1TextAnimationSize))
        (jm_addRectangle_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INSTRUCTION1_RECTANGLE_NAME) _Instruction1LayerInfo))))

    
(unless (fboundp 'jm_addInstruction2TextObjectAnimations_1) (defgeneric jm_addInstruction2TextObjectAnimations_1 (this p1)))
(defmethod jm_addInstruction2TextObjectAnimations_1 ((this GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _imageCache)
  (declare (ignorable this _imageCache))
  (let (_Instruction2TextAnimationSize _Instruction2AnimationInterfaceFactoryInterfaceArray _Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray _Instruction2LayerInfo)
  (declare (ignorable _Instruction2TextAnimationSize _Instruction2AnimationInterfaceFactoryInterfaceArray _Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray _Instruction2LayerInfo))
    (block jreturn
        (setf _Instruction2TextAnimationSize (JR.idiv (JR.i32 (* 28 3)) 2))
        (setf _Instruction2AnimationInterfaceFactoryInterfaceArray (vector (CustomTextAnimationFactory.jnew_3 "Touch or press any key to start." _Instruction2TextAnimationSize (AnimationBehaviorFactory.jm_getInstance_0))))
        (setf _Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray nil 0))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INSTRUCTION2_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _Instruction2AnimationInterfaceFactoryInterfaceArray))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INSTRUCTION2_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray))
        (setf _Instruction2LayerInfo (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) 0 0) (JR.i32 (* _Instruction2TextAnimationSize (JR.i32 (- 12 1)))) _Instruction2TextAnimationSize))
        (jm_addRectangle_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INSTRUCTION2_RECTANGLE_NAME) _Instruction2LayerInfo))))

    
(unless (fboundp 'jm_addInstruction1bTextObjectAnimations_1) (defgeneric jm_addInstruction1bTextObjectAnimations_1 (this p1)))
(defmethod jm_addInstruction1bTextObjectAnimations_1 ((this GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _imageCache)
  (declare (ignorable this _imageCache))
  (let (_Instruction1bTextAnimationSize _Instruction1bAnimationInterfaceFactoryInterfaceArray _Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray _Instruction1bLayerInfo)
  (declare (ignorable _Instruction1bTextAnimationSize _Instruction1bAnimationInterfaceFactoryInterfaceArray _Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray _Instruction1bLayerInfo))
    (block jreturn
        (setf _Instruction1bTextAnimationSize (JR.idiv (JR.i32 (* 20 3)) 2))
        (setf _Instruction1bAnimationInterfaceFactoryInterfaceArray (vector (CustomTextAnimationFactory.jnew_3 "Mobile - Use touch controls" _Instruction1bTextAnimationSize (AnimationBehaviorFactory.jm_getInstance_0))))
        (setf _Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray nil 0))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INSTRUCTION1B_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _Instruction1bAnimationInterfaceFactoryInterfaceArray))
        (jm_add_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray))
        (setf _Instruction1bLayerInfo (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) 0 0) (JR.i32 (* _Instruction1bTextAnimationSize (JR.i32 (- 12 1)))) _Instruction1bTextAnimationSize))
        (jm_addRectangle_2 this (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INSTRUCTION1B_RECTANGLE_NAME) _Instruction1bLayerInfo))))

    
(unless (fboundp 'jm_isLoadingLevel_1) (defgeneric jm_isLoadingLevel_1 (this p1)))
(defmethod jm_isLoadingLevel_1 ((this GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _level)
  (declare (ignorable this _level))
  (let ()
    (block jreturn
        (if (= _level (jm_getLevel_0 (slot-value (ResourceLoadingLevelFactory.jm_getInstance_0) 'f_LOAD_GAME)))
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn (JR.superCall (quote BaseResourceAnimationInterfaceFactoryInterfaceFactory) (function jm_isLoadingLevel_1) this _level)))))))

    
(unless (fboundp 'jm_isFeature_0) (defgeneric jm_isFeature_0 (this)))
(defmethod jm_isFeature_0 ((this GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))
  (declare (ignorable this))
  (let (_features)
  (declare (ignorable _features))
    (block jreturn
        (setf _features (Features.jm_getInstance_0))
        (if (and (and (jm_isFeature_1 _features (slot-value (GraphicsFeatureFactory.jm_getInstance_0) 'f_IMAGE_GRAPHICS)) (jm_isFeature_1 _features (slot-value (GraphicsFeatureFactory.jm_getInstance_0) 'f_IMAGE_TO_ARRAY_GRAPHICS))) (not (jm_isDefault_1 _features (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL))))
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn nil))))))

    
(unless (fboundp 'jm_addRectangles_0) (defgeneric jm_addRectangles_0 (this)))
(defmethod jm_addRectangles_0 ((this GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "BaseResourceAnimationInterfaceFactoryInterfaceFactory")


(JR.classPackage "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "org.allbinary.animation.image")

(defclass JAnonymous_org_allbinary_animation_image_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1 (LazyImageRotationAnimationFactory) ((jcallbacks :initform #())))
(JR.defmethod jm_setInitialScale_1 ((this JAnonymous_org_allbinary_animation_image_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1) _scaleProperties) (funcall (aref (slot-value this 'jcallbacks) 0) this _scaleProperties))

</xsl:text>
</xsl:template>
</xsl:stylesheet>
