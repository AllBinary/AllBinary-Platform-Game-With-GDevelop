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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutObjectEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;;objectsGroupsAsString=,Enemy,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;LayoutObjectEvent name=Phase1
(defclass GD0SpecialAnimationObjectEventGDNodes (SpecialAnimation)
  ((f_stringUtil :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_gameTickDisplayInfoSingleton :initform nil)
   (f_smallIntegerSingletonFactory :initform nil)
   (f_objectStrings :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_globals :initform nil)))

(defvar GD0SpecialAnimationObjectEventGDNodes.jcell_instance :jnone)
(defun GD0SpecialAnimationObjectEventGDNodes.jstatic_instance ()
  (when (eq GD0SpecialAnimationObjectEventGDNodes.jcell_instance :jnone) (setf GD0SpecialAnimationObjectEventGDNodes.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD0SpecialAnimationObjectEventGDNodes.jcell_instance)
(defun (setf GD0SpecialAnimationObjectEventGDNodes.jstatic_instance) (value) (setf GD0SpecialAnimationObjectEventGDNodes.jcell_instance value))

    
(defun GD0SpecialAnimationObjectEventGDNodes.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD0SpecialAnimationObjectEventGDNodes.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD0SpecialAnimationObjectEventGDNodes.jstatic_instance) (GD0SpecialAnimationObjectEventGDNodes.jnew_0))))
        (return-from jreturn (GD0SpecialAnimationObjectEventGDNodes.jstatic_instance)))))

    
(defun GD0SpecialAnimationObjectEventGDNodes.jnew_0 ()
  (let ((this (make-instance 'GD0SpecialAnimationObjectEventGDNodes)))
    (GD0SpecialAnimationObjectEventGDNodes.jinit_0 this)
    this))

(defun GD0SpecialAnimationObjectEventGDNodes.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "SpecialAnimation" 1 this (AnimationBehavior.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickDisplayInfoSingleton) (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_smallIntegerSingletonFactory) (SmallIntegerSingletonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_objectStrings) (GDObjectStrings.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) nil)
        (handler-case (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))))
  this)
(JR.inheritStatics "GD0SpecialAnimationObjectEventGDNodes" "SpecialAnimation")


(JR.classPackage "GD0SpecialAnimationObjectEventGDNodes" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>;;;;objectsGroupsAsString=,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;LayoutObjectEvent name=Title
(defclass GD1SpecialAnimationObjectEventGDNodes (SpecialAnimation)
  ((f_stringUtil :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_gameTickDisplayInfoSingleton :initform nil)
   (f_smallIntegerSingletonFactory :initform nil)
   (f_objectStrings :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_globals :initform nil)))

(defvar GD1SpecialAnimationObjectEventGDNodes.jcell_instance :jnone)
(defun GD1SpecialAnimationObjectEventGDNodes.jstatic_instance ()
  (when (eq GD1SpecialAnimationObjectEventGDNodes.jcell_instance :jnone) (setf GD1SpecialAnimationObjectEventGDNodes.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD1SpecialAnimationObjectEventGDNodes.jcell_instance)
(defun (setf GD1SpecialAnimationObjectEventGDNodes.jstatic_instance) (value) (setf GD1SpecialAnimationObjectEventGDNodes.jcell_instance value))

    
(defun GD1SpecialAnimationObjectEventGDNodes.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD1SpecialAnimationObjectEventGDNodes.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD1SpecialAnimationObjectEventGDNodes.jstatic_instance) (GD1SpecialAnimationObjectEventGDNodes.jnew_0))))
        (return-from jreturn (GD1SpecialAnimationObjectEventGDNodes.jstatic_instance)))))

    
(defun GD1SpecialAnimationObjectEventGDNodes.jnew_0 ()
  (let ((this (make-instance 'GD1SpecialAnimationObjectEventGDNodes)))
    (GD1SpecialAnimationObjectEventGDNodes.jinit_0 this)
    this))

(defun GD1SpecialAnimationObjectEventGDNodes.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "SpecialAnimation" 1 this (AnimationBehavior.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickDisplayInfoSingleton) (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_smallIntegerSingletonFactory) (SmallIntegerSingletonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_objectStrings) (GDObjectStrings.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0)) nil)
        (handler-case (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))))
  this)
(JR.inheritStatics "GD1SpecialAnimationObjectEventGDNodes" "SpecialAnimation")


(JR.classPackage "GD1SpecialAnimationObjectEventGDNodes" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
