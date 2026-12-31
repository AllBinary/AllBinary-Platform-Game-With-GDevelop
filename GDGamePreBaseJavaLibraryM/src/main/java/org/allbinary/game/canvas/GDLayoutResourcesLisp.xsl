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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;;instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;Layout name=Phase1
(defclass GD0SpecialAnimationResources (SpecialAnimation)
  ((f_INVADER1_IMAGE_ARRAY_NAME :initform nil)
   (f_INVADER1_ANIMATION_NAME :initform nil)
   (f_INVADER1_PROCEDURAL_ANIMATION_NAME :initform nil)
   (f_INVADER1_RECTANGLE_NAME :initform nil)
   (f_INVADER2_IMAGE_ARRAY_NAME :initform nil)
   (f_INVADER2_ANIMATION_NAME :initform nil)
   (f_INVADER2_PROCEDURAL_ANIMATION_NAME :initform nil)
   (f_INVADER2_RECTANGLE_NAME :initform nil)
   (f_INVADER3_IMAGE_ARRAY_NAME :initform nil)
   (f_INVADER3_ANIMATION_NAME :initform nil)
   (f_INVADER3_PROCEDURAL_ANIMATION_NAME :initform nil)
   (f_INVADER3_RECTANGLE_NAME :initform nil)
   (f_SHIP_IMAGE_ARRAY_NAME :initform nil)
   (f_SHIP_ANIMATION_NAME :initform nil)
   (f_SHIP_PROCEDURAL_ANIMATION_NAME :initform nil)
   (f_SHIP_RECTANGLE_NAME :initform nil)
   (f_BACKGROUND_IMAGE_ARRAY_NAME :initform nil)
   (f_BACKGROUND_ANIMATION_NAME :initform nil)
   (f_BACKGROUND_PROCEDURAL_ANIMATION_NAME :initform nil)
   (f_BACKGROUND_RECTANGLE_NAME :initform nil)
   (f_BULLET_IMAGE_ARRAY_NAME :initform nil)
   (f_BULLET_ANIMATION_NAME :initform nil)
   (f_BULLET_PROCEDURAL_ANIMATION_NAME :initform nil)
   (f_BULLET_RECTANGLE_NAME :initform nil)
   (f_LEFT_IMAGE_ARRAY_NAME :initform nil)
   (f_LEFT_ANIMATION_NAME :initform nil)
   (f_LEFT_PROCEDURAL_ANIMATION_NAME :initform nil)
   (f_LEFT_RECTANGLE_NAME :initform nil)
   (f_RIGHT_IMAGE_ARRAY_NAME :initform nil)
   (f_RIGHT_ANIMATION_NAME :initform nil)
   (f_RIGHT_PROCEDURAL_ANIMATION_NAME :initform nil)
   (f_RIGHT_RECTANGLE_NAME :initform nil)
   (f_FIRE_IMAGE_ARRAY_NAME :initform nil)
   (f_FIRE_ANIMATION_NAME :initform nil)
   (f_FIRE_PROCEDURAL_ANIMATION_NAME :initform nil)
   (f_FIRE_RECTANGLE_NAME :initform nil)
   (f_SCORETEXT_IMAGE_ARRAY_NAME :initform nil)
   (f_SCORETEXT_ANIMATION_NAME :initform nil)
   (f_SCORETEXT_PROCEDURAL_ANIMATION_NAME :initform nil)
   (f_SCORETEXT_RECTANGLE_NAME :initform nil)
   (f_SCORENUM_IMAGE_ARRAY_NAME :initform nil)
   (f_SCORENUM_ANIMATION_NAME :initform nil)
   (f_SCORENUM_PROCEDURAL_ANIMATION_NAME :initform nil)
   (f_SCORENUM_RECTANGLE_NAME :initform nil)
   (f_UFO_IMAGE_ARRAY_NAME :initform nil)
   (f_UFO_ANIMATION_NAME :initform nil)
   (f_UFO_PROCEDURAL_ANIMATION_NAME :initform nil)
   (f_UFO_RECTANGLE_NAME :initform nil)
   (f_BOMB_IMAGE_ARRAY_NAME :initform nil)
   (f_BOMB_ANIMATION_NAME :initform nil)
   (f_BOMB_PROCEDURAL_ANIMATION_NAME :initform nil)
   (f_BOMB_RECTANGLE_NAME :initform nil)
   (f_COUNT_IMAGE_ARRAY_NAME :initform nil)
   (f_COUNT_ANIMATION_NAME :initform nil)
   (f_COUNT_PROCEDURAL_ANIMATION_NAME :initform nil)
   (f_COUNT_RECTANGLE_NAME :initform nil)
   (f_BOMBTEXTNUM_IMAGE_ARRAY_NAME :initform nil)
   (f_BOMBTEXTNUM_ANIMATION_NAME :initform nil)
   (f_BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME :initform nil)
   (f_BOMBTEXTNUM_RECTANGLE_NAME :initform nil)
   (f_BASE_IMAGE_ARRAY_NAME :initform nil)
   (f_BASE_ANIMATION_NAME :initform nil)
   (f_BASE_PROCEDURAL_ANIMATION_NAME :initform nil)
   (f_BASE_RECTANGLE_NAME :initform nil)))

(defvar GD0SpecialAnimationResources.jcell_instance :jnone)
(defun GD0SpecialAnimationResources.jstatic_instance ()
  (when (eq GD0SpecialAnimationResources.jcell_instance :jnone) (setf GD0SpecialAnimationResources.jcell_instance (GD0SpecialAnimationResources.jnew_0)))
  GD0SpecialAnimationResources.jcell_instance)
(defun (setf GD0SpecialAnimationResources.jstatic_instance) (value) (setf GD0SpecialAnimationResources.jcell_instance value))

    
(defun GD0SpecialAnimationResources.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GD0SpecialAnimationResources.jstatic_instance)))))

    
(defun GD0SpecialAnimationResources.jnew_0 ()
  (let ((this (make-instance 'GD0SpecialAnimationResources)))
    (GD0SpecialAnimationResources.jinit_0 this)
    this))

(defun GD0SpecialAnimationResources.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "SpecialAnimation" 1 this (AnimationBehavior.jm_getInstance_0))
    (setf (slot-value this 'f_INVADER1_IMAGE_ARRAY_NAME) "Invader1_image_array")
    (setf (slot-value this 'f_INVADER1_ANIMATION_NAME) "Invader1_animation")
    (setf (slot-value this 'f_INVADER1_PROCEDURAL_ANIMATION_NAME) "Invader1_procedural_animation")
    (setf (slot-value this 'f_INVADER1_RECTANGLE_NAME) "Invader1_rectangle")
    (setf (slot-value this 'f_INVADER2_IMAGE_ARRAY_NAME) "Invader2_image_array")
    (setf (slot-value this 'f_INVADER2_ANIMATION_NAME) "Invader2_animation")
    (setf (slot-value this 'f_INVADER2_PROCEDURAL_ANIMATION_NAME) "Invader2_procedural_animation")
    (setf (slot-value this 'f_INVADER2_RECTANGLE_NAME) "Invader2_rectangle")
    (setf (slot-value this 'f_INVADER3_IMAGE_ARRAY_NAME) "Invader3_image_array")
    (setf (slot-value this 'f_INVADER3_ANIMATION_NAME) "Invader3_animation")
    (setf (slot-value this 'f_INVADER3_PROCEDURAL_ANIMATION_NAME) "Invader3_procedural_animation")
    (setf (slot-value this 'f_INVADER3_RECTANGLE_NAME) "Invader3_rectangle")
    (setf (slot-value this 'f_SHIP_IMAGE_ARRAY_NAME) "Ship_image_array")
    (setf (slot-value this 'f_SHIP_ANIMATION_NAME) "Ship_animation")
    (setf (slot-value this 'f_SHIP_PROCEDURAL_ANIMATION_NAME) "Ship_procedural_animation")
    (setf (slot-value this 'f_SHIP_RECTANGLE_NAME) "Ship_rectangle")
    (setf (slot-value this 'f_BACKGROUND_IMAGE_ARRAY_NAME) "Background_image_array")
    (setf (slot-value this 'f_BACKGROUND_ANIMATION_NAME) "Background_animation")
    (setf (slot-value this 'f_BACKGROUND_PROCEDURAL_ANIMATION_NAME) "Background_procedural_animation")
    (setf (slot-value this 'f_BACKGROUND_RECTANGLE_NAME) "Background_rectangle")
    (setf (slot-value this 'f_BULLET_IMAGE_ARRAY_NAME) "Bullet_image_array")
    (setf (slot-value this 'f_BULLET_ANIMATION_NAME) "Bullet_animation")
    (setf (slot-value this 'f_BULLET_PROCEDURAL_ANIMATION_NAME) "Bullet_procedural_animation")
    (setf (slot-value this 'f_BULLET_RECTANGLE_NAME) "Bullet_rectangle")
    (setf (slot-value this 'f_LEFT_IMAGE_ARRAY_NAME) "Left_image_array")
    (setf (slot-value this 'f_LEFT_ANIMATION_NAME) "Left_animation")
    (setf (slot-value this 'f_LEFT_PROCEDURAL_ANIMATION_NAME) "Left_procedural_animation")
    (setf (slot-value this 'f_LEFT_RECTANGLE_NAME) "Left_rectangle")
    (setf (slot-value this 'f_RIGHT_IMAGE_ARRAY_NAME) "Right_image_array")
    (setf (slot-value this 'f_RIGHT_ANIMATION_NAME) "Right_animation")
    (setf (slot-value this 'f_RIGHT_PROCEDURAL_ANIMATION_NAME) "Right_procedural_animation")
    (setf (slot-value this 'f_RIGHT_RECTANGLE_NAME) "Right_rectangle")
    (setf (slot-value this 'f_FIRE_IMAGE_ARRAY_NAME) "Fire_image_array")
    (setf (slot-value this 'f_FIRE_ANIMATION_NAME) "Fire_animation")
    (setf (slot-value this 'f_FIRE_PROCEDURAL_ANIMATION_NAME) "Fire_procedural_animation")
    (setf (slot-value this 'f_FIRE_RECTANGLE_NAME) "Fire_rectangle")
    (setf (slot-value this 'f_SCORETEXT_IMAGE_ARRAY_NAME) "ScoreTEXT_image_array")
    (setf (slot-value this 'f_SCORETEXT_ANIMATION_NAME) "ScoreTEXT_animation")
    (setf (slot-value this 'f_SCORETEXT_PROCEDURAL_ANIMATION_NAME) "ScoreTEXT_procedural_animation")
    (setf (slot-value this 'f_SCORETEXT_RECTANGLE_NAME) "ScoreTEXT_rectangle")
    (setf (slot-value this 'f_SCORENUM_IMAGE_ARRAY_NAME) "ScoreNUM_image_array")
    (setf (slot-value this 'f_SCORENUM_ANIMATION_NAME) "ScoreNUM_animation")
    (setf (slot-value this 'f_SCORENUM_PROCEDURAL_ANIMATION_NAME) "ScoreNUM_procedural_animation")
    (setf (slot-value this 'f_SCORENUM_RECTANGLE_NAME) "ScoreNUM_rectangle")
    (setf (slot-value this 'f_UFO_IMAGE_ARRAY_NAME) "UFO_image_array")
    (setf (slot-value this 'f_UFO_ANIMATION_NAME) "UFO_animation")
    (setf (slot-value this 'f_UFO_PROCEDURAL_ANIMATION_NAME) "UFO_procedural_animation")
    (setf (slot-value this 'f_UFO_RECTANGLE_NAME) "UFO_rectangle")
    (setf (slot-value this 'f_BOMB_IMAGE_ARRAY_NAME) "Bomb_image_array")
    (setf (slot-value this 'f_BOMB_ANIMATION_NAME) "Bomb_animation")
    (setf (slot-value this 'f_BOMB_PROCEDURAL_ANIMATION_NAME) "Bomb_procedural_animation")
    (setf (slot-value this 'f_BOMB_RECTANGLE_NAME) "Bomb_rectangle")
    (setf (slot-value this 'f_COUNT_IMAGE_ARRAY_NAME) "Count_image_array")
    (setf (slot-value this 'f_COUNT_ANIMATION_NAME) "Count_animation")
    (setf (slot-value this 'f_COUNT_PROCEDURAL_ANIMATION_NAME) "Count_procedural_animation")
    (setf (slot-value this 'f_COUNT_RECTANGLE_NAME) "Count_rectangle")
    (setf (slot-value this 'f_BOMBTEXTNUM_IMAGE_ARRAY_NAME) "BombTextNUM_image_array")
    (setf (slot-value this 'f_BOMBTEXTNUM_ANIMATION_NAME) "BombTextNUM_animation")
    (setf (slot-value this 'f_BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME) "BombTextNUM_procedural_animation")
    (setf (slot-value this 'f_BOMBTEXTNUM_RECTANGLE_NAME) "BombTextNUM_rectangle")
    (setf (slot-value this 'f_BASE_IMAGE_ARRAY_NAME) "Base_image_array")
    (setf (slot-value this 'f_BASE_ANIMATION_NAME) "Base_animation")
    (setf (slot-value this 'f_BASE_PROCEDURAL_ANIMATION_NAME) "Base_procedural_animation")
    (setf (slot-value this 'f_BASE_RECTANGLE_NAME) "Base_rectangle") nil)))
  this)
(JR.inheritStatics "GD0SpecialAnimationResources" "SpecialAnimation")


(JR.classPackage "GD0SpecialAnimationResources" "org.allbinary.game.canvas")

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
(defclass GD1SpecialAnimationResources (SpecialAnimation)
  ((f_BACKGROUND_IMAGE_ARRAY_NAME :initform nil)
   (f_BACKGROUND_ANIMATION_NAME :initform nil)
   (f_BACKGROUND_PROCEDURAL_ANIMATION_NAME :initform nil)
   (f_BACKGROUND_RECTANGLE_NAME :initform nil)
   (f_TITLE_IMAGE_ARRAY_NAME :initform nil)
   (f_TITLE_ANIMATION_NAME :initform nil)
   (f_TITLE_PROCEDURAL_ANIMATION_NAME :initform nil)
   (f_TITLE_RECTANGLE_NAME :initform nil)
   (f_INSTRUCTION1_IMAGE_ARRAY_NAME :initform nil)
   (f_INSTRUCTION1_ANIMATION_NAME :initform nil)
   (f_INSTRUCTION1_PROCEDURAL_ANIMATION_NAME :initform nil)
   (f_INSTRUCTION1_RECTANGLE_NAME :initform nil)
   (f_INSTRUCTION2_IMAGE_ARRAY_NAME :initform nil)
   (f_INSTRUCTION2_ANIMATION_NAME :initform nil)
   (f_INSTRUCTION2_PROCEDURAL_ANIMATION_NAME :initform nil)
   (f_INSTRUCTION2_RECTANGLE_NAME :initform nil)
   (f_INSTRUCTION1B_IMAGE_ARRAY_NAME :initform nil)
   (f_INSTRUCTION1B_ANIMATION_NAME :initform nil)
   (f_INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME :initform nil)
   (f_INSTRUCTION1B_RECTANGLE_NAME :initform nil)))

(defvar GD1SpecialAnimationResources.jcell_instance :jnone)
(defun GD1SpecialAnimationResources.jstatic_instance ()
  (when (eq GD1SpecialAnimationResources.jcell_instance :jnone) (setf GD1SpecialAnimationResources.jcell_instance (GD1SpecialAnimationResources.jnew_0)))
  GD1SpecialAnimationResources.jcell_instance)
(defun (setf GD1SpecialAnimationResources.jstatic_instance) (value) (setf GD1SpecialAnimationResources.jcell_instance value))

    
(defun GD1SpecialAnimationResources.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GD1SpecialAnimationResources.jstatic_instance)))))

    
(defun GD1SpecialAnimationResources.jnew_0 ()
  (let ((this (make-instance 'GD1SpecialAnimationResources)))
    (GD1SpecialAnimationResources.jinit_0 this)
    this))

(defun GD1SpecialAnimationResources.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "SpecialAnimation" 1 this (AnimationBehavior.jm_getInstance_0))
    (setf (slot-value this 'f_BACKGROUND_IMAGE_ARRAY_NAME) "Background_image_array")
    (setf (slot-value this 'f_BACKGROUND_ANIMATION_NAME) "Background_animation")
    (setf (slot-value this 'f_BACKGROUND_PROCEDURAL_ANIMATION_NAME) "Background_procedural_animation")
    (setf (slot-value this 'f_BACKGROUND_RECTANGLE_NAME) "Background_rectangle")
    (setf (slot-value this 'f_TITLE_IMAGE_ARRAY_NAME) "Title_image_array")
    (setf (slot-value this 'f_TITLE_ANIMATION_NAME) "Title_animation")
    (setf (slot-value this 'f_TITLE_PROCEDURAL_ANIMATION_NAME) "Title_procedural_animation")
    (setf (slot-value this 'f_TITLE_RECTANGLE_NAME) "Title_rectangle")
    (setf (slot-value this 'f_INSTRUCTION1_IMAGE_ARRAY_NAME) "Instruction1_image_array")
    (setf (slot-value this 'f_INSTRUCTION1_ANIMATION_NAME) "Instruction1_animation")
    (setf (slot-value this 'f_INSTRUCTION1_PROCEDURAL_ANIMATION_NAME) "Instruction1_procedural_animation")
    (setf (slot-value this 'f_INSTRUCTION1_RECTANGLE_NAME) "Instruction1_rectangle")
    (setf (slot-value this 'f_INSTRUCTION2_IMAGE_ARRAY_NAME) "Instruction2_image_array")
    (setf (slot-value this 'f_INSTRUCTION2_ANIMATION_NAME) "Instruction2_animation")
    (setf (slot-value this 'f_INSTRUCTION2_PROCEDURAL_ANIMATION_NAME) "Instruction2_procedural_animation")
    (setf (slot-value this 'f_INSTRUCTION2_RECTANGLE_NAME) "Instruction2_rectangle")
    (setf (slot-value this 'f_INSTRUCTION1B_IMAGE_ARRAY_NAME) "Instruction1b_image_array")
    (setf (slot-value this 'f_INSTRUCTION1B_ANIMATION_NAME) "Instruction1b_animation")
    (setf (slot-value this 'f_INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME) "Instruction1b_procedural_animation")
    (setf (slot-value this 'f_INSTRUCTION1B_RECTANGLE_NAME) "Instruction1b_rectangle") nil)))
  this)
(JR.inheritStatics "GD1SpecialAnimationResources" "SpecialAnimation")


(JR.classPackage "GD1SpecialAnimationResources" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
