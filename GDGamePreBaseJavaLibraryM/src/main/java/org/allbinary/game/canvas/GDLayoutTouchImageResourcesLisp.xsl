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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutTouchImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;;instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;Layout name=Phase1
(defclass GD0SpecialAnimationTouchImageResources (SpecialAnimation)
  ((f_imageCopyUtil :initform nil)
   (f_imageScaleUtil :initform nil)
   (f_imageCache :initform nil)
   (f_gdResources :initform nil)
   (f_animationInterfaceFactoryInterfaceFactory :initform nil)))

(defvar GD0SpecialAnimationTouchImageResources.jcell_instance :jnone)
(defun GD0SpecialAnimationTouchImageResources.jstatic_instance ()
  (when (eq GD0SpecialAnimationTouchImageResources.jcell_instance :jnone) (setf GD0SpecialAnimationTouchImageResources.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD0SpecialAnimationTouchImageResources.jcell_instance)
(defun (setf GD0SpecialAnimationTouchImageResources.jstatic_instance) (value) (setf GD0SpecialAnimationTouchImageResources.jcell_instance value))

    
(defun GD0SpecialAnimationTouchImageResources.jm_getInstanceOrCreate_0 ()
  (let ()
    (block jreturn
        (if (eq (GD0SpecialAnimationTouchImageResources.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD0SpecialAnimationTouchImageResources.jstatic_instance) (GD0SpecialAnimationTouchImageResources.jnew_0))))
        (return-from jreturn (GD0SpecialAnimationTouchImageResources.jstatic_instance)))))

    
(defun GD0SpecialAnimationTouchImageResources.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GD0SpecialAnimationTouchImageResources.jstatic_instance)))))

    
(defun GD0SpecialAnimationTouchImageResources.jnew_0 ()
  (let ((this (make-instance 'GD0SpecialAnimationTouchImageResources)))
    (GD0SpecialAnimationTouchImageResources.jinit_0 this)
    this))

(defun GD0SpecialAnimationTouchImageResources.jinit_0 (this)
  (declare (ignorable this))
  (let (_pointFactory _hashTable _scale _scaleLayout _scaleTouchButtons _size)
  (declare (ignorable _pointFactory _hashTable _scale _scaleLayout _scaleTouchButtons _size))
    (block jreturn
        (progn (JR.superInit "SpecialAnimation" 1 this (AnimationBehavior.jm_getInstance_0))
    (setf (slot-value this 'f_imageCopyUtil) (ImageCopyUtil.jm_getInstance_0))
    (setf (slot-value this 'f_imageScaleUtil) (ImageScaleUtil.jm_getInstance_0))
    (setf (slot-value this 'f_imageCache) (ImageCacheFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdResources) (GDResources.jm_getInstance_0))
    (setf (slot-value this 'f_animationInterfaceFactoryInterfaceFactory) (GD0SpecialAnimationResources.jm_getInstance_0)) nil)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf _pointFactory (PointFactory.jm_getInstance_0))
        (setf _hashTable (jm_getHashtableP_0 (JR.lexicalField this 'f_imageCache)))
        (setf _scale (slot-value (GD0LayoutUtil.jm_getInstance_0) 'f_scale))
        (setf _scaleLayout 1)
        (setf _scaleTouchButtons 1.0f0)
        (setf _size 0)))
  this)

    
(unless (fboundp 'jm_validateSprites_3) (defgeneric jm_validateSprites_3 (this p1 p2 p3)))
(defmethod jm_validateSprites_3 ((this GD0SpecialAnimationTouchImageResources) _name _resourceArray _imageArray)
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
(JR.inheritStatics "GD0SpecialAnimationTouchImageResources" "SpecialAnimation")


(JR.classPackage "GD0SpecialAnimationTouchImageResources" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>;;;;instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;Layout name=Title
(defclass GD1SpecialAnimationTouchImageResources (SpecialAnimation)
  ((f_imageCopyUtil :initform nil)
   (f_imageScaleUtil :initform nil)
   (f_imageCache :initform nil)
   (f_gdResources :initform nil)
   (f_animationInterfaceFactoryInterfaceFactory :initform nil)))

(defvar GD1SpecialAnimationTouchImageResources.jcell_instance :jnone)
(defun GD1SpecialAnimationTouchImageResources.jstatic_instance ()
  (when (eq GD1SpecialAnimationTouchImageResources.jcell_instance :jnone) (setf GD1SpecialAnimationTouchImageResources.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD1SpecialAnimationTouchImageResources.jcell_instance)
(defun (setf GD1SpecialAnimationTouchImageResources.jstatic_instance) (value) (setf GD1SpecialAnimationTouchImageResources.jcell_instance value))

    
(defun GD1SpecialAnimationTouchImageResources.jm_getInstanceOrCreate_0 ()
  (let ()
    (block jreturn
        (if (eq (GD1SpecialAnimationTouchImageResources.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD1SpecialAnimationTouchImageResources.jstatic_instance) (GD1SpecialAnimationTouchImageResources.jnew_0))))
        (return-from jreturn (GD1SpecialAnimationTouchImageResources.jstatic_instance)))))

    
(defun GD1SpecialAnimationTouchImageResources.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GD1SpecialAnimationTouchImageResources.jstatic_instance)))))

    
(defun GD1SpecialAnimationTouchImageResources.jnew_0 ()
  (let ((this (make-instance 'GD1SpecialAnimationTouchImageResources)))
    (GD1SpecialAnimationTouchImageResources.jinit_0 this)
    this))

(defun GD1SpecialAnimationTouchImageResources.jinit_0 (this)
  (declare (ignorable this))
  (let (_pointFactory _hashTable _scale _scaleLayout _scaleTouchButtons _size)
  (declare (ignorable _pointFactory _hashTable _scale _scaleLayout _scaleTouchButtons _size))
    (block jreturn
        (progn (JR.superInit "SpecialAnimation" 1 this (AnimationBehavior.jm_getInstance_0))
    (setf (slot-value this 'f_imageCopyUtil) (ImageCopyUtil.jm_getInstance_0))
    (setf (slot-value this 'f_imageScaleUtil) (ImageScaleUtil.jm_getInstance_0))
    (setf (slot-value this 'f_imageCache) (ImageCacheFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdResources) (GDResources.jm_getInstance_0))
    (setf (slot-value this 'f_animationInterfaceFactoryInterfaceFactory) (GD1SpecialAnimationResources.jm_getInstance_0)) nil)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf _pointFactory (PointFactory.jm_getInstance_0))
        (setf _hashTable (jm_getHashtableP_0 (JR.lexicalField this 'f_imageCache)))
        (setf _scale (slot-value (GD1LayoutUtil.jm_getInstance_0) 'f_scale))
        (setf _scaleLayout 1)
        (setf _scaleTouchButtons (jm_getGameScale_3 (GDConfig.jm_getInstance_0) 1.0f0 1.0f0 1.0f0))
        (setf _size 0)))
  this)

    
(unless (fboundp 'jm_validateSprites_3) (defgeneric jm_validateSprites_3 (this p1 p2 p3)))
(defmethod jm_validateSprites_3 ((this GD1SpecialAnimationTouchImageResources) _name _resourceArray _imageArray)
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
(JR.inheritStatics "GD1SpecialAnimationTouchImageResources" "SpecialAnimation")


(JR.classPackage "GD1SpecialAnimationTouchImageResources" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
