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
<xsl:text>#lang racket/base
;;instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/special/SpecialAnimation.rkt")
(lazy-require ["../../../../org/allbinary/animation/AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"))

;Layout name=Phase1
(define GD0SpecialAnimationResources%
  (class SpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0SpecialAnimationResources")
    (field [f_INVADER1_IMAGE_ARRAY_NAME JR.null])
    (field [f_INVADER1_ANIMATION_NAME JR.null])
    (field [f_INVADER1_PROCEDURAL_ANIMATION_NAME JR.null])
    (field [f_INVADER1_RECTANGLE_NAME JR.null])
    (field [f_INVADER2_IMAGE_ARRAY_NAME JR.null])
    (field [f_INVADER2_ANIMATION_NAME JR.null])
    (field [f_INVADER2_PROCEDURAL_ANIMATION_NAME JR.null])
    (field [f_INVADER2_RECTANGLE_NAME JR.null])
    (field [f_INVADER3_IMAGE_ARRAY_NAME JR.null])
    (field [f_INVADER3_ANIMATION_NAME JR.null])
    (field [f_INVADER3_PROCEDURAL_ANIMATION_NAME JR.null])
    (field [f_INVADER3_RECTANGLE_NAME JR.null])
    (field [f_SHIP_IMAGE_ARRAY_NAME JR.null])
    (field [f_SHIP_ANIMATION_NAME JR.null])
    (field [f_SHIP_PROCEDURAL_ANIMATION_NAME JR.null])
    (field [f_SHIP_RECTANGLE_NAME JR.null])
    (field [f_BACKGROUND_IMAGE_ARRAY_NAME JR.null])
    (field [f_BACKGROUND_ANIMATION_NAME JR.null])
    (field [f_BACKGROUND_PROCEDURAL_ANIMATION_NAME JR.null])
    (field [f_BACKGROUND_RECTANGLE_NAME JR.null])
    (field [f_BULLET_IMAGE_ARRAY_NAME JR.null])
    (field [f_BULLET_ANIMATION_NAME JR.null])
    (field [f_BULLET_PROCEDURAL_ANIMATION_NAME JR.null])
    (field [f_BULLET_RECTANGLE_NAME JR.null])
    (field [f_LEFT_IMAGE_ARRAY_NAME JR.null])
    (field [f_LEFT_ANIMATION_NAME JR.null])
    (field [f_LEFT_PROCEDURAL_ANIMATION_NAME JR.null])
    (field [f_LEFT_RECTANGLE_NAME JR.null])
    (field [f_RIGHT_IMAGE_ARRAY_NAME JR.null])
    (field [f_RIGHT_ANIMATION_NAME JR.null])
    (field [f_RIGHT_PROCEDURAL_ANIMATION_NAME JR.null])
    (field [f_RIGHT_RECTANGLE_NAME JR.null])
    (field [f_FIRE_IMAGE_ARRAY_NAME JR.null])
    (field [f_FIRE_ANIMATION_NAME JR.null])
    (field [f_FIRE_PROCEDURAL_ANIMATION_NAME JR.null])
    (field [f_FIRE_RECTANGLE_NAME JR.null])
    (field [f_SCORETEXT_IMAGE_ARRAY_NAME JR.null])
    (field [f_SCORETEXT_ANIMATION_NAME JR.null])
    (field [f_SCORETEXT_PROCEDURAL_ANIMATION_NAME JR.null])
    (field [f_SCORETEXT_RECTANGLE_NAME JR.null])
    (field [f_SCORENUM_IMAGE_ARRAY_NAME JR.null])
    (field [f_SCORENUM_ANIMATION_NAME JR.null])
    (field [f_SCORENUM_PROCEDURAL_ANIMATION_NAME JR.null])
    (field [f_SCORENUM_RECTANGLE_NAME JR.null])
    (field [f_UFO_IMAGE_ARRAY_NAME JR.null])
    (field [f_UFO_ANIMATION_NAME JR.null])
    (field [f_UFO_PROCEDURAL_ANIMATION_NAME JR.null])
    (field [f_UFO_RECTANGLE_NAME JR.null])
    (field [f_BOMB_IMAGE_ARRAY_NAME JR.null])
    (field [f_BOMB_ANIMATION_NAME JR.null])
    (field [f_BOMB_PROCEDURAL_ANIMATION_NAME JR.null])
    (field [f_BOMB_RECTANGLE_NAME JR.null])
    (field [f_COUNT_IMAGE_ARRAY_NAME JR.null])
    (field [f_COUNT_ANIMATION_NAME JR.null])
    (field [f_COUNT_PROCEDURAL_ANIMATION_NAME JR.null])
    (field [f_COUNT_RECTANGLE_NAME JR.null])
    (field [f_BOMBTEXTNUM_IMAGE_ARRAY_NAME JR.null])
    (field [f_BOMBTEXTNUM_ANIMATION_NAME JR.null])
    (field [f_BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME JR.null])
    (field [f_BOMBTEXTNUM_RECTANGLE_NAME JR.null])
    (field [f_BASE_IMAGE_ARRAY_NAME JR.null])
    (field [f_BASE_ANIMATION_NAME JR.null])
    (field [f_BASE_PROCEDURAL_ANIMATION_NAME JR.null])
    (field [f_BASE_RECTANGLE_NAME JR.null])))
(define (GD0SpecialAnimationResources.jclassValue) GD0SpecialAnimationResources%)
(JR.registerType "GD0SpecialAnimationResources" GD0SpecialAnimationResources%)

(JR.registerClass! GD0SpecialAnimationResources% SpecialAnimation% #f)

(define GD0SpecialAnimationResources.jcell_instance 'jnone)
(define (GD0SpecialAnimationResources.jstatic_instance)
  (JR.clinitChain SpecialAnimation%)
  (when (eq? GD0SpecialAnimationResources.jcell_instance 'jnone) (set! GD0SpecialAnimationResources.jcell_instance (GD0SpecialAnimationResources.jnew_0)))
  GD0SpecialAnimationResources.jcell_instance)
(define (GD0SpecialAnimationResources.jsetstatic_instance value)
  (JR.clinitChain SpecialAnimation%) (set! GD0SpecialAnimationResources.jcell_instance value))

(define (GD0SpecialAnimationResources.jinit_0 this)
  (SpecialAnimation.jinit_1 this (AnimationBehavior.jm_getInstance_0))
    (set-field! f_INVADER1_IMAGE_ARRAY_NAME this "Invader1_image_array")
    (set-field! f_INVADER1_ANIMATION_NAME this "Invader1_animation")
    (set-field! f_INVADER1_PROCEDURAL_ANIMATION_NAME this "Invader1_procedural_animation")
    (set-field! f_INVADER1_RECTANGLE_NAME this "Invader1_rectangle")
    (set-field! f_INVADER2_IMAGE_ARRAY_NAME this "Invader2_image_array")
    (set-field! f_INVADER2_ANIMATION_NAME this "Invader2_animation")
    (set-field! f_INVADER2_PROCEDURAL_ANIMATION_NAME this "Invader2_procedural_animation")
    (set-field! f_INVADER2_RECTANGLE_NAME this "Invader2_rectangle")
    (set-field! f_INVADER3_IMAGE_ARRAY_NAME this "Invader3_image_array")
    (set-field! f_INVADER3_ANIMATION_NAME this "Invader3_animation")
    (set-field! f_INVADER3_PROCEDURAL_ANIMATION_NAME this "Invader3_procedural_animation")
    (set-field! f_INVADER3_RECTANGLE_NAME this "Invader3_rectangle")
    (set-field! f_SHIP_IMAGE_ARRAY_NAME this "Ship_image_array")
    (set-field! f_SHIP_ANIMATION_NAME this "Ship_animation")
    (set-field! f_SHIP_PROCEDURAL_ANIMATION_NAME this "Ship_procedural_animation")
    (set-field! f_SHIP_RECTANGLE_NAME this "Ship_rectangle")
    (set-field! f_BACKGROUND_IMAGE_ARRAY_NAME this "Background_image_array")
    (set-field! f_BACKGROUND_ANIMATION_NAME this "Background_animation")
    (set-field! f_BACKGROUND_PROCEDURAL_ANIMATION_NAME this "Background_procedural_animation")
    (set-field! f_BACKGROUND_RECTANGLE_NAME this "Background_rectangle")
    (set-field! f_BULLET_IMAGE_ARRAY_NAME this "Bullet_image_array")
    (set-field! f_BULLET_ANIMATION_NAME this "Bullet_animation")
    (set-field! f_BULLET_PROCEDURAL_ANIMATION_NAME this "Bullet_procedural_animation")
    (set-field! f_BULLET_RECTANGLE_NAME this "Bullet_rectangle")
    (set-field! f_LEFT_IMAGE_ARRAY_NAME this "Left_image_array")
    (set-field! f_LEFT_ANIMATION_NAME this "Left_animation")
    (set-field! f_LEFT_PROCEDURAL_ANIMATION_NAME this "Left_procedural_animation")
    (set-field! f_LEFT_RECTANGLE_NAME this "Left_rectangle")
    (set-field! f_RIGHT_IMAGE_ARRAY_NAME this "Right_image_array")
    (set-field! f_RIGHT_ANIMATION_NAME this "Right_animation")
    (set-field! f_RIGHT_PROCEDURAL_ANIMATION_NAME this "Right_procedural_animation")
    (set-field! f_RIGHT_RECTANGLE_NAME this "Right_rectangle")
    (set-field! f_FIRE_IMAGE_ARRAY_NAME this "Fire_image_array")
    (set-field! f_FIRE_ANIMATION_NAME this "Fire_animation")
    (set-field! f_FIRE_PROCEDURAL_ANIMATION_NAME this "Fire_procedural_animation")
    (set-field! f_FIRE_RECTANGLE_NAME this "Fire_rectangle")
    (set-field! f_SCORETEXT_IMAGE_ARRAY_NAME this "ScoreTEXT_image_array")
    (set-field! f_SCORETEXT_ANIMATION_NAME this "ScoreTEXT_animation")
    (set-field! f_SCORETEXT_PROCEDURAL_ANIMATION_NAME this "ScoreTEXT_procedural_animation")
    (set-field! f_SCORETEXT_RECTANGLE_NAME this "ScoreTEXT_rectangle")
    (set-field! f_SCORENUM_IMAGE_ARRAY_NAME this "ScoreNUM_image_array")
    (set-field! f_SCORENUM_ANIMATION_NAME this "ScoreNUM_animation")
    (set-field! f_SCORENUM_PROCEDURAL_ANIMATION_NAME this "ScoreNUM_procedural_animation")
    (set-field! f_SCORENUM_RECTANGLE_NAME this "ScoreNUM_rectangle")
    (set-field! f_UFO_IMAGE_ARRAY_NAME this "UFO_image_array")
    (set-field! f_UFO_ANIMATION_NAME this "UFO_animation")
    (set-field! f_UFO_PROCEDURAL_ANIMATION_NAME this "UFO_procedural_animation")
    (set-field! f_UFO_RECTANGLE_NAME this "UFO_rectangle")
    (set-field! f_BOMB_IMAGE_ARRAY_NAME this "Bomb_image_array")
    (set-field! f_BOMB_ANIMATION_NAME this "Bomb_animation")
    (set-field! f_BOMB_PROCEDURAL_ANIMATION_NAME this "Bomb_procedural_animation")
    (set-field! f_BOMB_RECTANGLE_NAME this "Bomb_rectangle")
    (set-field! f_COUNT_IMAGE_ARRAY_NAME this "Count_image_array")
    (set-field! f_COUNT_ANIMATION_NAME this "Count_animation")
    (set-field! f_COUNT_PROCEDURAL_ANIMATION_NAME this "Count_procedural_animation")
    (set-field! f_COUNT_RECTANGLE_NAME this "Count_rectangle")
    (set-field! f_BOMBTEXTNUM_IMAGE_ARRAY_NAME this "BombTextNUM_image_array")
    (set-field! f_BOMBTEXTNUM_ANIMATION_NAME this "BombTextNUM_animation")
    (set-field! f_BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME this "BombTextNUM_procedural_animation")
    (set-field! f_BOMBTEXTNUM_RECTANGLE_NAME this "BombTextNUM_rectangle")
    (set-field! f_BASE_IMAGE_ARRAY_NAME this "Base_image_array")
    (set-field! f_BASE_ANIMATION_NAME this "Base_animation")
    (set-field! f_BASE_PROCEDURAL_ANIMATION_NAME this "Base_procedural_animation")
    (set-field! f_BASE_RECTANGLE_NAME this "Base_rectangle")
    (let ()
      (let/ec jreturn
        (void))))
(define (GD0SpecialAnimationResources.jnew_0)
  (JR.clinitChain SpecialAnimation%)
  (define this (new GD0SpecialAnimationResources% [jclass "GD0SpecialAnimationResources"]))
  (GD0SpecialAnimationResources.jinit_0 this)
  this)

(define (GD0SpecialAnimationResources.jm_getInstance_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (jreturn (GD0SpecialAnimationResources.jstatic_instance)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#lang racket/base
;;instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/special/SpecialAnimation.rkt")
(lazy-require ["../../../../org/allbinary/animation/AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"))

;Layout name=Title
(define GD1SpecialAnimationResources%
  (class SpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1SpecialAnimationResources")
    (field [f_BACKGROUND_IMAGE_ARRAY_NAME JR.null])
    (field [f_BACKGROUND_ANIMATION_NAME JR.null])
    (field [f_BACKGROUND_PROCEDURAL_ANIMATION_NAME JR.null])
    (field [f_BACKGROUND_RECTANGLE_NAME JR.null])
    (field [f_TITLE_IMAGE_ARRAY_NAME JR.null])
    (field [f_TITLE_ANIMATION_NAME JR.null])
    (field [f_TITLE_PROCEDURAL_ANIMATION_NAME JR.null])
    (field [f_TITLE_RECTANGLE_NAME JR.null])
    (field [f_INSTRUCTION1_IMAGE_ARRAY_NAME JR.null])
    (field [f_INSTRUCTION1_ANIMATION_NAME JR.null])
    (field [f_INSTRUCTION1_PROCEDURAL_ANIMATION_NAME JR.null])
    (field [f_INSTRUCTION1_RECTANGLE_NAME JR.null])
    (field [f_INSTRUCTION2_IMAGE_ARRAY_NAME JR.null])
    (field [f_INSTRUCTION2_ANIMATION_NAME JR.null])
    (field [f_INSTRUCTION2_PROCEDURAL_ANIMATION_NAME JR.null])
    (field [f_INSTRUCTION2_RECTANGLE_NAME JR.null])
    (field [f_INSTRUCTION1B_IMAGE_ARRAY_NAME JR.null])
    (field [f_INSTRUCTION1B_ANIMATION_NAME JR.null])
    (field [f_INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME JR.null])
    (field [f_INSTRUCTION1B_RECTANGLE_NAME JR.null])))
(define (GD1SpecialAnimationResources.jclassValue) GD1SpecialAnimationResources%)
(JR.registerType "GD1SpecialAnimationResources" GD1SpecialAnimationResources%)

(JR.registerClass! GD1SpecialAnimationResources% SpecialAnimation% #f)

(define GD1SpecialAnimationResources.jcell_instance 'jnone)
(define (GD1SpecialAnimationResources.jstatic_instance)
  (JR.clinitChain SpecialAnimation%)
  (when (eq? GD1SpecialAnimationResources.jcell_instance 'jnone) (set! GD1SpecialAnimationResources.jcell_instance (GD1SpecialAnimationResources.jnew_0)))
  GD1SpecialAnimationResources.jcell_instance)
(define (GD1SpecialAnimationResources.jsetstatic_instance value)
  (JR.clinitChain SpecialAnimation%) (set! GD1SpecialAnimationResources.jcell_instance value))

(define (GD1SpecialAnimationResources.jinit_0 this)
  (SpecialAnimation.jinit_1 this (AnimationBehavior.jm_getInstance_0))
    (set-field! f_BACKGROUND_IMAGE_ARRAY_NAME this "Background_image_array")
    (set-field! f_BACKGROUND_ANIMATION_NAME this "Background_animation")
    (set-field! f_BACKGROUND_PROCEDURAL_ANIMATION_NAME this "Background_procedural_animation")
    (set-field! f_BACKGROUND_RECTANGLE_NAME this "Background_rectangle")
    (set-field! f_TITLE_IMAGE_ARRAY_NAME this "Title_image_array")
    (set-field! f_TITLE_ANIMATION_NAME this "Title_animation")
    (set-field! f_TITLE_PROCEDURAL_ANIMATION_NAME this "Title_procedural_animation")
    (set-field! f_TITLE_RECTANGLE_NAME this "Title_rectangle")
    (set-field! f_INSTRUCTION1_IMAGE_ARRAY_NAME this "Instruction1_image_array")
    (set-field! f_INSTRUCTION1_ANIMATION_NAME this "Instruction1_animation")
    (set-field! f_INSTRUCTION1_PROCEDURAL_ANIMATION_NAME this "Instruction1_procedural_animation")
    (set-field! f_INSTRUCTION1_RECTANGLE_NAME this "Instruction1_rectangle")
    (set-field! f_INSTRUCTION2_IMAGE_ARRAY_NAME this "Instruction2_image_array")
    (set-field! f_INSTRUCTION2_ANIMATION_NAME this "Instruction2_animation")
    (set-field! f_INSTRUCTION2_PROCEDURAL_ANIMATION_NAME this "Instruction2_procedural_animation")
    (set-field! f_INSTRUCTION2_RECTANGLE_NAME this "Instruction2_rectangle")
    (set-field! f_INSTRUCTION1B_IMAGE_ARRAY_NAME this "Instruction1b_image_array")
    (set-field! f_INSTRUCTION1B_ANIMATION_NAME this "Instruction1b_animation")
    (set-field! f_INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME this "Instruction1b_procedural_animation")
    (set-field! f_INSTRUCTION1B_RECTANGLE_NAME this "Instruction1b_rectangle")
    (let ()
      (let/ec jreturn
        (void))))
(define (GD1SpecialAnimationResources.jnew_0)
  (JR.clinitChain SpecialAnimation%)
  (define this (new GD1SpecialAnimationResources% [jclass "GD1SpecialAnimationResources"]))
  (GD1SpecialAnimationResources.jinit_0 this)
  this)

(define (GD1SpecialAnimationResources.jm_getInstance_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (jreturn (GD1SpecialAnimationResources.jstatic_instance)))))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
