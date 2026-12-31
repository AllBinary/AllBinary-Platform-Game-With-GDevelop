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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;;objectsGroupsAsString=,Enemy,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;Layout name=Phase1
(defclass GD0SpecialAnimationImageResources (SpecialAnimation)
  ((f_imageCopyUtil :initform nil)
   (f_imageScaleUtil :initform nil)
   (f_imageCache :initform nil)
   (f_gdResources :initform nil)
   (f_platformAssetManager :initform nil)
   (f_animationInterfaceFactoryInterfaceFactory :initform nil)
   (f_EnemyImageArrayList :initform nil)
   (f_Invader1Rectangle :initform nil)
   (f_Invader1ImageArray :initform nil)
   (f_Invader1ResourceArray :initform nil)
   (f_Invader2Rectangle :initform nil)
   (f_Invader2ImageArray :initform nil)
   (f_Invader2ResourceArray :initform nil)
   (f_Invader3Rectangle :initform nil)
   (f_Invader3ImageArray :initform nil)
   (f_Invader3ResourceArray :initform nil)
   (f_ShipRectangle :initform nil)
   (f_ShipImageArray :initform nil)
   (f_ShipResourceArray :initform nil)
   (f_BackgroundRectangle :initform nil)
   (f_BackgroundImageArray :initform nil)
   (f_BackgroundResourceArray :initform nil)
   (f_BulletRectangle :initform nil)
   (f_BulletImageArray :initform nil)
   (f_BulletResourceArray :initform nil)
   (f_LeftRectangle :initform nil)
   (f_LeftImageArray :initform nil)
   (f_LeftResourceArray :initform nil)
   (f_RightRectangle :initform nil)
   (f_RightImageArray :initform nil)
   (f_RightResourceArray :initform nil)
   (f_FireRectangle :initform nil)
   (f_FireImageArray :initform nil)
   (f_FireResourceArray :initform nil)
   (f_ScoreTEXTRectangle :initform nil)
   (f_ScoreNUMRectangle :initform nil)
   (f_UFORectangle :initform nil)
   (f_UFOImageArray :initform nil)
   (f_UFOResourceArray :initform nil)
   (f_BombRectangle :initform nil)
   (f_BombImageArray :initform nil)
   (f_BombResourceArray :initform nil)
   (f_CountRectangle :initform nil)
   (f_BombTextNUMRectangle :initform nil)
   (f_BaseRectangle :initform nil)
   (f_BaseImageArray :initform nil)
   (f_BaseResourceArray :initform nil)))

(defvar GD0SpecialAnimationImageResources.jcell_instance :jnone)
(defun GD0SpecialAnimationImageResources.jstatic_instance ()
  (when (eq GD0SpecialAnimationImageResources.jcell_instance :jnone) (setf GD0SpecialAnimationImageResources.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD0SpecialAnimationImageResources.jcell_instance)
(defun (setf GD0SpecialAnimationImageResources.jstatic_instance) (value) (setf GD0SpecialAnimationImageResources.jcell_instance value))

    
(defun GD0SpecialAnimationImageResources.jm_getInstanceOrCreate_0 ()
  (let ()
    (block jreturn
        (if (eq (GD0SpecialAnimationImageResources.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD0SpecialAnimationImageResources.jstatic_instance) (GD0SpecialAnimationImageResources.jnew_0))))
        (return-from jreturn (GD0SpecialAnimationImageResources.jstatic_instance)))))

    
(defun GD0SpecialAnimationImageResources.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GD0SpecialAnimationImageResources.jstatic_instance)))))

    
(unless (fboundp 'jm_getEnemyWidth_1) (defgeneric jm_getEnemyWidth_1 (this p1)))
(defmethod jm_getEnemyWidth_1 ((this GD0SpecialAnimationImageResources) _createIndex)
  (declare (ignorable this _createIndex))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getWidth_0 (aref (jm_get_1 (JR.lexicalField this 'f_EnemyImageArrayList) _createIndex) 0))))))

    
(unless (fboundp 'jm_getEnemyHeight_1) (defgeneric jm_getEnemyHeight_1 (this p1)))
(defmethod jm_getEnemyHeight_1 ((this GD0SpecialAnimationImageResources) _createIndex)
  (declare (ignorable this _createIndex))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getHeight_0 (aref (jm_get_1 (JR.lexicalField this 'f_EnemyImageArrayList) _createIndex) 0))))))

    
(unless (fboundp 'jm_Invader1Width_1) (defgeneric jm_Invader1Width_1 (this p1)))
(defmethod jm_Invader1Width_1 ((this GD0SpecialAnimationImageResources) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getWidth_0 (aref (JR.lexicalField this 'f_Invader1ImageArray) _index))))))

    
(unless (fboundp 'jm_Invader1Height_1) (defgeneric jm_Invader1Height_1 (this p1)))
(defmethod jm_Invader1Height_1 ((this GD0SpecialAnimationImageResources) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getHeight_0 (aref (JR.lexicalField this 'f_Invader1ImageArray) _index))))))

    
(unless (fboundp 'jm_Invader2Width_1) (defgeneric jm_Invader2Width_1 (this p1)))
(defmethod jm_Invader2Width_1 ((this GD0SpecialAnimationImageResources) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getWidth_0 (aref (JR.lexicalField this 'f_Invader2ImageArray) _index))))))

    
(unless (fboundp 'jm_Invader2Height_1) (defgeneric jm_Invader2Height_1 (this p1)))
(defmethod jm_Invader2Height_1 ((this GD0SpecialAnimationImageResources) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getHeight_0 (aref (JR.lexicalField this 'f_Invader2ImageArray) _index))))))

    
(unless (fboundp 'jm_Invader3Width_1) (defgeneric jm_Invader3Width_1 (this p1)))
(defmethod jm_Invader3Width_1 ((this GD0SpecialAnimationImageResources) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getWidth_0 (aref (JR.lexicalField this 'f_Invader3ImageArray) _index))))))

    
(unless (fboundp 'jm_Invader3Height_1) (defgeneric jm_Invader3Height_1 (this p1)))
(defmethod jm_Invader3Height_1 ((this GD0SpecialAnimationImageResources) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getHeight_0 (aref (JR.lexicalField this 'f_Invader3ImageArray) _index))))))

    
(unless (fboundp 'jm_ShipWidth_1) (defgeneric jm_ShipWidth_1 (this p1)))
(defmethod jm_ShipWidth_1 ((this GD0SpecialAnimationImageResources) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getWidth_0 (aref (JR.lexicalField this 'f_ShipImageArray) _index))))))

    
(unless (fboundp 'jm_ShipHeight_1) (defgeneric jm_ShipHeight_1 (this p1)))
(defmethod jm_ShipHeight_1 ((this GD0SpecialAnimationImageResources) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getHeight_0 (aref (JR.lexicalField this 'f_ShipImageArray) _index))))))

    
(unless (fboundp 'jm_BackgroundWidth_1) (defgeneric jm_BackgroundWidth_1 (this p1)))
(defmethod jm_BackgroundWidth_1 ((this GD0SpecialAnimationImageResources) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getWidth_0 (aref (JR.lexicalField this 'f_BackgroundImageArray) _index))))))

    
(unless (fboundp 'jm_BackgroundHeight_1) (defgeneric jm_BackgroundHeight_1 (this p1)))
(defmethod jm_BackgroundHeight_1 ((this GD0SpecialAnimationImageResources) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getHeight_0 (aref (JR.lexicalField this 'f_BackgroundImageArray) _index))))))

    
(unless (fboundp 'jm_BulletWidth_1) (defgeneric jm_BulletWidth_1 (this p1)))
(defmethod jm_BulletWidth_1 ((this GD0SpecialAnimationImageResources) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getWidth_0 (aref (JR.lexicalField this 'f_BulletImageArray) _index))))))

    
(unless (fboundp 'jm_BulletHeight_1) (defgeneric jm_BulletHeight_1 (this p1)))
(defmethod jm_BulletHeight_1 ((this GD0SpecialAnimationImageResources) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getHeight_0 (aref (JR.lexicalField this 'f_BulletImageArray) _index))))))

    
(unless (fboundp 'jm_LeftWidth_1) (defgeneric jm_LeftWidth_1 (this p1)))
(defmethod jm_LeftWidth_1 ((this GD0SpecialAnimationImageResources) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getWidth_0 (aref (JR.lexicalField this 'f_LeftImageArray) _index))))))

    
(unless (fboundp 'jm_LeftHeight_1) (defgeneric jm_LeftHeight_1 (this p1)))
(defmethod jm_LeftHeight_1 ((this GD0SpecialAnimationImageResources) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getHeight_0 (aref (JR.lexicalField this 'f_LeftImageArray) _index))))))

    
(unless (fboundp 'jm_RightWidth_1) (defgeneric jm_RightWidth_1 (this p1)))
(defmethod jm_RightWidth_1 ((this GD0SpecialAnimationImageResources) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getWidth_0 (aref (JR.lexicalField this 'f_RightImageArray) _index))))))

    
(unless (fboundp 'jm_RightHeight_1) (defgeneric jm_RightHeight_1 (this p1)))
(defmethod jm_RightHeight_1 ((this GD0SpecialAnimationImageResources) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getHeight_0 (aref (JR.lexicalField this 'f_RightImageArray) _index))))))

    
(unless (fboundp 'jm_FireWidth_1) (defgeneric jm_FireWidth_1 (this p1)))
(defmethod jm_FireWidth_1 ((this GD0SpecialAnimationImageResources) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getWidth_0 (aref (JR.lexicalField this 'f_FireImageArray) _index))))))

    
(unless (fboundp 'jm_FireHeight_1) (defgeneric jm_FireHeight_1 (this p1)))
(defmethod jm_FireHeight_1 ((this GD0SpecialAnimationImageResources) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getHeight_0 (aref (JR.lexicalField this 'f_FireImageArray) _index))))))

    
(unless (fboundp 'jm_UFOWidth_1) (defgeneric jm_UFOWidth_1 (this p1)))
(defmethod jm_UFOWidth_1 ((this GD0SpecialAnimationImageResources) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getWidth_0 (aref (JR.lexicalField this 'f_UFOImageArray) _index))))))

    
(unless (fboundp 'jm_UFOHeight_1) (defgeneric jm_UFOHeight_1 (this p1)))
(defmethod jm_UFOHeight_1 ((this GD0SpecialAnimationImageResources) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getHeight_0 (aref (JR.lexicalField this 'f_UFOImageArray) _index))))))

    
(unless (fboundp 'jm_BombWidth_1) (defgeneric jm_BombWidth_1 (this p1)))
(defmethod jm_BombWidth_1 ((this GD0SpecialAnimationImageResources) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getWidth_0 (aref (JR.lexicalField this 'f_BombImageArray) _index))))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>
    
(unless (fboundp 'jm_BombHeight_1) (defgeneric jm_BombHeight_1 (this p1)))
(defmethod jm_BombHeight_1 ((this GD0SpecialAnimationImageResources) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getHeight_0 (aref (JR.lexicalField this 'f_BombImageArray) _index))))))

    
(unless (fboundp 'jm_BaseWidth_1) (defgeneric jm_BaseWidth_1 (this p1)))
(defmethod jm_BaseWidth_1 ((this GD0SpecialAnimationImageResources) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getWidth_0 (aref (JR.lexicalField this 'f_BaseImageArray) _index))))))

    
(unless (fboundp 'jm_BaseHeight_1) (defgeneric jm_BaseHeight_1 (this p1)))
(defmethod jm_BaseHeight_1 ((this GD0SpecialAnimationImageResources) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getHeight_0 (aref (JR.lexicalField this 'f_BaseImageArray) _index))))))

    
(defun GD0SpecialAnimationImageResources.jnew_0 ()
  (let ((this (make-instance 'GD0SpecialAnimationImageResources)))
    (GD0SpecialAnimationImageResources.jinit_0 this)
    this))

(defun GD0SpecialAnimationImageResources.jinit_0 (this)
  (declare (ignorable this))
  (let (_pointFactory _hashTable _scale _scaleLayout _scaleTouchButtons _size _Invader1Image0 _Invader2Image0 _Invader3Image0 _ShipImage0 _BackgroundImage0 _BulletImage0 _LeftImage0 _RightImage0 _FireImage0 _UFOImage0 _BombImage0 _BaseImage0)
  (declare (ignorable _pointFactory _hashTable _scale _scaleLayout _scaleTouchButtons _size _Invader1Image0 _Invader2Image0 _Invader3Image0 _ShipImage0 _BackgroundImage0 _BulletImage0 _LeftImage0 _RightImage0 _FireImage0 _UFOImage0 _BombImage0 _BaseImage0))
    (block jreturn
        (progn (JR.superInit "SpecialAnimation" 1 this (AnimationBehavior.jm_getInstance_0))
    (setf (slot-value this 'f_imageCopyUtil) (ImageCopyUtil.jm_getInstance_0))
    (setf (slot-value this 'f_imageScaleUtil) (ImageScaleUtil.jm_getInstance_0))
    (setf (slot-value this 'f_imageCache) (ImageCacheFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdResources) (GDResources.jm_getInstance_0))
    (setf (slot-value this 'f_platformAssetManager) (PlatformAssetManager.jm_getInstance_0))
    (setf (slot-value this 'f_animationInterfaceFactoryInterfaceFactory) (GD0SpecialAnimationResources.jm_getInstance_0))
    (setf (slot-value this 'f_EnemyImageArrayList) (BasicArrayListD.jnew_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
     nil)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf _pointFactory (PointFactory.jm_getInstance_0))
        (setf _hashTable (jm_getHashtableP_0 (JR.lexicalField this 'f_imageCache)))
        (setf _scale (slot-value (GD0LayoutUtil.jm_getInstance_0) 'f_scale))
        (setf _scaleLayout 1)
        (setf _scaleTouchButtons 1.0f0)
        (setf _size 0)
        (setf (JR.lexicalField this 'f_Invader1ResourceArray) (vector (slot-value (JR.lexicalField this 'f_gdResources) 'f_A18_25_SPACE_SHIPS_05)))
        (setf _Invader1Image0 (jm_getWithKey_1 (JR.lexicalField this 'f_imageCache) (aref (JR.lexicalField this 'f_Invader1ResourceArray) 0)))
        (setf (JR.lexicalField this 'f_Invader1ImageArray) (vector _Invader1Image0))
        (jm_put_2 _hashTable (slot-value (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) 'f_INVADER1_IMAGE_ARRAY_NAME) (JR.lexicalField this 'f_Invader1ImageArray))
        (setf (JR.lexicalField this 'f_Invader1Rectangle) (Rectangle.jnew_3 (slot-value _pointFactory 'f_ZERO_ZERO) (jm_getWidth_0 (aref (JR.lexicalField this 'f_Invader1ImageArray) 0)) (jm_getHeight_0 (aref (JR.lexicalField this 'f_Invader1ImageArray) 0))))
        (setf (JR.lexicalField this 'f_Invader2ResourceArray) (vector (slot-value (JR.lexicalField this 'f_gdResources) 'f_A18_25_SPACE_SHIPS_29)))
        (setf _Invader2Image0 (jm_getWithKey_1 (JR.lexicalField this 'f_imageCache) (aref (JR.lexicalField this 'f_Invader2ResourceArray) 0)))
        (setf (JR.lexicalField this 'f_Invader2ImageArray) (vector _Invader2Image0))
        (jm_put_2 _hashTable (slot-value (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) 'f_INVADER2_IMAGE_ARRAY_NAME) (JR.lexicalField this 'f_Invader2ImageArray))
        (setf (JR.lexicalField this 'f_Invader2Rectangle) (Rectangle.jnew_3 (slot-value _pointFactory 'f_ZERO_ZERO) (jm_getWidth_0 (aref (JR.lexicalField this 'f_Invader2ImageArray) 0)) (jm_getHeight_0 (aref (JR.lexicalField this 'f_Invader2ImageArray) 0))))
        (setf (JR.lexicalField this 'f_Invader3ResourceArray) (vector (slot-value (JR.lexicalField this 'f_gdResources) 'f_A18_25_SPACE_SHIPS_44)))
        (setf _Invader3Image0 (jm_getWithKey_1 (JR.lexicalField this 'f_imageCache) (aref (JR.lexicalField this 'f_Invader3ResourceArray) 0)))
        (setf (JR.lexicalField this 'f_Invader3ImageArray) (vector _Invader3Image0))
        (jm_put_2 _hashTable (slot-value (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) 'f_INVADER3_IMAGE_ARRAY_NAME) (JR.lexicalField this 'f_Invader3ImageArray))
        (setf (JR.lexicalField this 'f_Invader3Rectangle) (Rectangle.jnew_3 (slot-value _pointFactory 'f_ZERO_ZERO) (jm_getWidth_0 (aref (JR.lexicalField this 'f_Invader3ImageArray) 0)) (jm_getHeight_0 (aref (JR.lexicalField this 'f_Invader3ImageArray) 0))))
        (setf (JR.lexicalField this 'f_ShipResourceArray) (vector (slot-value (JR.lexicalField this 'f_gdResources) 'f_PLAYER_18_25_SPACE_SHIPS_46)))
        (setf _ShipImage0 (jm_getWithKey_1 (JR.lexicalField this 'f_imageCache) (aref (JR.lexicalField this 'f_ShipResourceArray) 0)))
        (setf (JR.lexicalField this 'f_ShipImageArray) (vector _ShipImage0))
        (jm_put_2 _hashTable (slot-value (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) 'f_SHIP_IMAGE_ARRAY_NAME) (JR.lexicalField this 'f_ShipImageArray))
        (setf (JR.lexicalField this 'f_ShipRectangle) (Rectangle.jnew_3 (slot-value _pointFactory 'f_ZERO_ZERO) (jm_getWidth_0 (aref (JR.lexicalField this 'f_ShipImageArray) 0)) (jm_getHeight_0 (aref (JR.lexicalField this 'f_ShipImageArray) 0))))
        (setf (JR.lexicalField this 'f_BackgroundResourceArray) (vector (slot-value (JR.lexicalField this 'f_gdResources) 'f_BG_2)))
        (setf _BackgroundImage0 (jm_getWithKey_1 (JR.lexicalField this 'f_imageCache) (aref (JR.lexicalField this 'f_BackgroundResourceArray) 0)))
        (setf (JR.lexicalField this 'f_BackgroundImageArray) (vector _BackgroundImage0))
        (jm_put_2 _hashTable (slot-value (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) 'f_BACKGROUND_IMAGE_ARRAY_NAME) (JR.lexicalField this 'f_BackgroundImageArray))
        (setf (JR.lexicalField this 'f_BackgroundRectangle) (Rectangle.jnew_3 (slot-value _pointFactory 'f_ZERO_ZERO) (jm_getWidth_0 (aref (JR.lexicalField this 'f_BackgroundImageArray) 0)) (jm_getHeight_0 (aref (JR.lexicalField this 'f_BackgroundImageArray) 0))))
        (setf (JR.lexicalField this 'f_BulletResourceArray) (vector (slot-value (JR.lexicalField this 'f_gdResources) 'f_LASER)))
        (setf _BulletImage0 (jm_getWithKey_1 (JR.lexicalField this 'f_imageCache) (aref (JR.lexicalField this 'f_BulletResourceArray) 0)))
        (setf (JR.lexicalField this 'f_BulletImageArray) (vector _BulletImage0))
        (jm_put_2 _hashTable (slot-value (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) 'f_BULLET_IMAGE_ARRAY_NAME) (JR.lexicalField this 'f_BulletImageArray))
        (setf (JR.lexicalField this 'f_BulletRectangle) (Rectangle.jnew_3 (slot-value _pointFactory 'f_ZERO_ZERO) (jm_getWidth_0 (aref (JR.lexicalField this 'f_BulletImageArray) 0)) (jm_getHeight_0 (aref (JR.lexicalField this 'f_BulletImageArray) 0))))
        (setf (JR.lexicalField this 'f_LeftResourceArray) (vector (slot-value (JR.lexicalField this 'f_gdResources) 'f_LEFT)))
        (setf _LeftImage0 (jm_getWithKey_1 (JR.lexicalField this 'f_imageCache) (aref (JR.lexicalField this 'f_LeftResourceArray) 0)))
        (setf (JR.lexicalField this 'f_LeftImageArray) (vector _LeftImage0))
        (jm_put_2 _hashTable (slot-value (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) 'f_LEFT_IMAGE_ARRAY_NAME) (JR.lexicalField this 'f_LeftImageArray))
        (setf (JR.lexicalField this 'f_LeftRectangle) (Rectangle.jnew_3 (slot-value _pointFactory 'f_ZERO_ZERO) (jm_getWidth_0 (aref (JR.lexicalField this 'f_LeftImageArray) 0)) (jm_getHeight_0 (aref (JR.lexicalField this 'f_LeftImageArray) 0))))
        (setf (JR.lexicalField this 'f_RightResourceArray) (vector (slot-value (JR.lexicalField this 'f_gdResources) 'f_RIGHT)))
        (setf _RightImage0 (jm_getWithKey_1 (JR.lexicalField this 'f_imageCache) (aref (JR.lexicalField this 'f_RightResourceArray) 0)))
        (setf (JR.lexicalField this 'f_RightImageArray) (vector _RightImage0))
        (jm_put_2 _hashTable (slot-value (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) 'f_RIGHT_IMAGE_ARRAY_NAME) (JR.lexicalField this 'f_RightImageArray))
        (setf (JR.lexicalField this 'f_RightRectangle) (Rectangle.jnew_3 (slot-value _pointFactory 'f_ZERO_ZERO) (jm_getWidth_0 (aref (JR.lexicalField this 'f_RightImageArray) 0)) (jm_getHeight_0 (aref (JR.lexicalField this 'f_RightImageArray) 0))))
        (setf (JR.lexicalField this 'f_FireResourceArray) (vector (slot-value (JR.lexicalField this 'f_gdResources) 'f_FIRE)))
        (setf _FireImage0 (jm_getWithKey_1 (JR.lexicalField this 'f_imageCache) (aref (JR.lexicalField this 'f_FireResourceArray) 0)))
        (setf (JR.lexicalField this 'f_FireImageArray) (vector _FireImage0))
        (jm_put_2 _hashTable (slot-value (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) 'f_FIRE_IMAGE_ARRAY_NAME) (JR.lexicalField this 'f_FireImageArray))
        (setf (JR.lexicalField this 'f_FireRectangle) (Rectangle.jnew_3 (slot-value _pointFactory 'f_ZERO_ZERO) (jm_getWidth_0 (aref (JR.lexicalField this 'f_FireImageArray) 0)) (jm_getHeight_0 (aref (JR.lexicalField this 'f_FireImageArray) 0))))
        (setf (JR.lexicalField this 'f_ScoreTEXTRectangle) (Rectangle.jnew_3 (slot-value _pointFactory 'f_ZERO_ZERO) 0 0))
        (setf (JR.lexicalField this 'f_ScoreNUMRectangle) (Rectangle.jnew_3 (slot-value _pointFactory 'f_ZERO_ZERO) 0 0))
        (setf (JR.lexicalField this 'f_UFOResourceArray) (vector (slot-value (JR.lexicalField this 'f_gdResources) 'f_SPACESTATION_002)))
        (setf _UFOImage0 (jm_getWithKey_1 (JR.lexicalField this 'f_imageCache) (aref (JR.lexicalField this 'f_UFOResourceArray) 0)))
        (setf (JR.lexicalField this 'f_UFOImageArray) (vector _UFOImage0))
        (jm_put_2 _hashTable (slot-value (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) 'f_UFO_IMAGE_ARRAY_NAME) (JR.lexicalField this 'f_UFOImageArray))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        (setf (JR.lexicalField this 'f_UFORectangle) (Rectangle.jnew_3 (slot-value _pointFactory 'f_ZERO_ZERO) (jm_getWidth_0 (aref (JR.lexicalField this 'f_UFOImageArray) 0)) (jm_getHeight_0 (aref (JR.lexicalField this 'f_UFOImageArray) 0))))
        (setf (JR.lexicalField this 'f_BombResourceArray) (vector (slot-value (JR.lexicalField this 'f_gdResources) 'f_BOMB)))
        (setf _BombImage0 (jm_getWithKey_1 (JR.lexicalField this 'f_imageCache) (aref (JR.lexicalField this 'f_BombResourceArray) 0)))
        (setf (JR.lexicalField this 'f_BombImageArray) (vector _BombImage0))
        (jm_put_2 _hashTable (slot-value (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) 'f_BOMB_IMAGE_ARRAY_NAME) (JR.lexicalField this 'f_BombImageArray))
        (setf (JR.lexicalField this 'f_BombRectangle) (Rectangle.jnew_3 (slot-value _pointFactory 'f_ZERO_ZERO) (jm_getWidth_0 (aref (JR.lexicalField this 'f_BombImageArray) 0)) (jm_getHeight_0 (aref (JR.lexicalField this 'f_BombImageArray) 0))))
        (setf (JR.lexicalField this 'f_CountRectangle) (Rectangle.jnew_3 (slot-value _pointFactory 'f_ZERO_ZERO) 0 0))
        (setf (JR.lexicalField this 'f_BombTextNUMRectangle) (Rectangle.jnew_3 (slot-value _pointFactory 'f_ZERO_ZERO) 0 0))
        (setf (JR.lexicalField this 'f_BaseResourceArray) (vector (slot-value (JR.lexicalField this 'f_gdResources) 'f_BASE)))
        (setf _BaseImage0 (jm_getWithKey_1 (JR.lexicalField this 'f_imageCache) (aref (JR.lexicalField this 'f_BaseResourceArray) 0)))
        (setf (JR.lexicalField this 'f_BaseImageArray) (vector _BaseImage0))
        (jm_put_2 _hashTable (slot-value (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) 'f_BASE_IMAGE_ARRAY_NAME) (JR.lexicalField this 'f_BaseImageArray))
        (setf (JR.lexicalField this 'f_BaseRectangle) (Rectangle.jnew_3 (slot-value _pointFactory 'f_ZERO_ZERO) (jm_getWidth_0 (aref (JR.lexicalField this 'f_BaseImageArray) 0)) (jm_getHeight_0 (aref (JR.lexicalField this 'f_BaseImageArray) 0))))
        (jm_add_1 (JR.lexicalField this 'f_EnemyImageArrayList) (JR.lexicalField this 'f_Invader1ImageArray))
        (jm_add_1 (JR.lexicalField this 'f_EnemyImageArrayList) (JR.lexicalField this 'f_Invader2ImageArray))
        (jm_add_1 (JR.lexicalField this 'f_EnemyImageArrayList) (JR.lexicalField this 'f_Invader3ImageArray))))
  this)

    
(unless (fboundp 'jm_validateSprites_3) (defgeneric jm_validateSprites_3 (this p1 p2 p3)))
(defmethod jm_validateSprites_3 ((this GD0SpecialAnimationImageResources) _name _resourceArray _imageArray)
  (declare (ignorable this _name _resourceArray _imageArray))
  (let (_commonSeps _size _image _index)
  (declare (ignorable _commonSeps _size _image _index))
    (block jreturn
        (setf _commonSeps (CommonSeps.jm_getInstance_0))
        (setf _size (length _imageArray))
        (setf _image nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _size) do
                (block jcontinue
            (setf _image (aref _imageArray _index))
            (if (and (&gt; (jm_getWidth_0 _image) (jm_getHeight_0 _image)) (/= (rem (jm_getWidth_0 _image) (jm_getHeight_0 _image)) 0))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (StringMaker.jnew_0) _index) _name) (jm_getWidth_0 _image)) (slot-value _commonSeps 'f_COLON)) (jm_getHeight_0 _image))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) (JR.newException "Exception")))))
                (setf _index (JR.i32 (+ _index 1)))))))))
(JR.inheritStatics "GD0SpecialAnimationImageResources" "SpecialAnimation")


(JR.classPackage "GD0SpecialAnimationImageResources" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>;;;;objectsGroupsAsString=,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;Layout name=Title
(defclass GD1SpecialAnimationImageResources (SpecialAnimation)
  ((f_imageCopyUtil :initform nil)
   (f_imageScaleUtil :initform nil)
   (f_imageCache :initform nil)
   (f_gdResources :initform nil)
   (f_platformAssetManager :initform nil)
   (f_animationInterfaceFactoryInterfaceFactory :initform nil)
   (f_BackgroundRectangle :initform nil)
   (f_BackgroundImageArray :initform nil)
   (f_BackgroundResourceArray :initform nil)
   (f_TitleRectangle :initform nil)
   (f_Instruction1Rectangle :initform nil)
   (f_Instruction2Rectangle :initform nil)
   (f_Instruction1bRectangle :initform nil)))

(defvar GD1SpecialAnimationImageResources.jcell_instance :jnone)
(defun GD1SpecialAnimationImageResources.jstatic_instance ()
  (when (eq GD1SpecialAnimationImageResources.jcell_instance :jnone) (setf GD1SpecialAnimationImageResources.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD1SpecialAnimationImageResources.jcell_instance)
(defun (setf GD1SpecialAnimationImageResources.jstatic_instance) (value) (setf GD1SpecialAnimationImageResources.jcell_instance value))

    
(defun GD1SpecialAnimationImageResources.jm_getInstanceOrCreate_0 ()
  (let ()
    (block jreturn
        (if (eq (GD1SpecialAnimationImageResources.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD1SpecialAnimationImageResources.jstatic_instance) (GD1SpecialAnimationImageResources.jnew_0))))
        (return-from jreturn (GD1SpecialAnimationImageResources.jstatic_instance)))))

    
(defun GD1SpecialAnimationImageResources.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GD1SpecialAnimationImageResources.jstatic_instance)))))

    
(unless (fboundp 'jm_BackgroundWidth_1) (defgeneric jm_BackgroundWidth_1 (this p1)))
(defmethod jm_BackgroundWidth_1 ((this GD1SpecialAnimationImageResources) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getWidth_0 (aref (JR.lexicalField this 'f_BackgroundImageArray) _index))))))

    
(unless (fboundp 'jm_BackgroundHeight_1) (defgeneric jm_BackgroundHeight_1 (this p1)))
(defmethod jm_BackgroundHeight_1 ((this GD1SpecialAnimationImageResources) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getHeight_0 (aref (JR.lexicalField this 'f_BackgroundImageArray) _index))))))

    
(defun GD1SpecialAnimationImageResources.jnew_0 ()
  (let ((this (make-instance 'GD1SpecialAnimationImageResources)))
    (GD1SpecialAnimationImageResources.jinit_0 this)
    this))

(defun GD1SpecialAnimationImageResources.jinit_0 (this)
  (declare (ignorable this))
  (let (_pointFactory _hashTable _scale _scaleLayout _scaleTouchButtons _size _BackgroundImage0)
  (declare (ignorable _pointFactory _hashTable _scale _scaleLayout _scaleTouchButtons _size _BackgroundImage0))
    (block jreturn
        (progn (JR.superInit "SpecialAnimation" 1 this (AnimationBehavior.jm_getInstance_0))
    (setf (slot-value this 'f_imageCopyUtil) (ImageCopyUtil.jm_getInstance_0))
    (setf (slot-value this 'f_imageScaleUtil) (ImageScaleUtil.jm_getInstance_0))
    (setf (slot-value this 'f_imageCache) (ImageCacheFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdResources) (GDResources.jm_getInstance_0))
    (setf (slot-value this 'f_platformAssetManager) (PlatformAssetManager.jm_getInstance_0))
    (setf (slot-value this 'f_animationInterfaceFactoryInterfaceFactory) (GD1SpecialAnimationResources.jm_getInstance_0))
    
    
    
    
    
    
     nil)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf _pointFactory (PointFactory.jm_getInstance_0))
        (setf _hashTable (jm_getHashtableP_0 (JR.lexicalField this 'f_imageCache)))
        (setf _scale (slot-value (GD1LayoutUtil.jm_getInstance_0) 'f_scale))
        (setf _scaleLayout 1)
        (setf _scaleTouchButtons (jm_getGameScale_3 (GDConfig.jm_getInstance_0) 1.0f0 1.0f0 1.0f0))
        (setf _size 0)
        (setf (JR.lexicalField this 'f_BackgroundResourceArray) (vector (slot-value (JR.lexicalField this 'f_gdResources) 'f_BG_2)))
        (setf _BackgroundImage0 (jm_getWithKey_1 (JR.lexicalField this 'f_imageCache) (aref (JR.lexicalField this 'f_BackgroundResourceArray) 0)))
        (setf (JR.lexicalField this 'f_BackgroundImageArray) (vector _BackgroundImage0))
        (jm_put_2 _hashTable (slot-value (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) 'f_BACKGROUND_IMAGE_ARRAY_NAME) (JR.lexicalField this 'f_BackgroundImageArray))
        (setf (JR.lexicalField this 'f_BackgroundRectangle) (Rectangle.jnew_3 (slot-value _pointFactory 'f_ZERO_ZERO) (jm_getWidth_0 (aref (JR.lexicalField this 'f_BackgroundImageArray) 0)) (jm_getHeight_0 (aref (JR.lexicalField this 'f_BackgroundImageArray) 0))))
        (setf (JR.lexicalField this 'f_TitleRectangle) (Rectangle.jnew_3 (slot-value _pointFactory 'f_ZERO_ZERO) 0 0))
        (setf (JR.lexicalField this 'f_Instruction1Rectangle) (Rectangle.jnew_3 (slot-value _pointFactory 'f_ZERO_ZERO) 0 0))
        (setf (JR.lexicalField this 'f_Instruction2Rectangle) (Rectangle.jnew_3 (slot-value _pointFactory 'f_ZERO_ZERO) 0 0))
        (setf (JR.lexicalField this 'f_Instruction1bRectangle) (Rectangle.jnew_3 (slot-value _pointFactory 'f_ZERO_ZERO) 0 0))))
  this)

    
(unless (fboundp 'jm_validateSprites_3) (defgeneric jm_validateSprites_3 (this p1 p2 p3)))
(defmethod jm_validateSprites_3 ((this GD1SpecialAnimationImageResources) _name _resourceArray _imageArray)
  (declare (ignorable this _name _resourceArray _imageArray))
  (let (_commonSeps _size _image _index)
  (declare (ignorable _commonSeps _size _image _index))
    (block jreturn
        (setf _commonSeps (CommonSeps.jm_getInstance_0))
        (setf _size (length _imageArray))
        (setf _image nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _size) do
                (block jcontinue
            (setf _image (aref _imageArray _index))
            (if (and (&gt; (jm_getWidth_0 _image) (jm_getHeight_0 _image)) (/= (rem (jm_getWidth_0 _image) (jm_getHeight_0 _image)) 0))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (StringMaker.jnew_0) _index) _name) (jm_getWidth_0 _image)) (slot-value _commonSeps 'f_COLON)) (jm_getHeight_0 _image))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) (JR.newException "Exception")))))
                (setf _index (JR.i32 (+ _index 1)))))))))
(JR.inheritStatics "GD1SpecialAnimationImageResources" "SpecialAnimation")


(JR.classPackage "GD1SpecialAnimationImageResources" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
