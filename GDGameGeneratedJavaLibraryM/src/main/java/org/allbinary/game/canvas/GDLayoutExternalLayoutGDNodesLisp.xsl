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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalLayoutGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;LayoutExternalEvent name=Phase1
(defclass GD0SpecialAnimationExternalLayoutGDNodes (SpecialAnimation)
  ((f_globals :initform nil)
   (f_layoutNameList :initform nil)
   (f_layoutGDNodeList :initform nil)))

(defvar GD0SpecialAnimationExternalLayoutGDNodes.jcell_instance :jnone)
(defun GD0SpecialAnimationExternalLayoutGDNodes.jstatic_instance ()
  (when (eq GD0SpecialAnimationExternalLayoutGDNodes.jcell_instance :jnone) (setf GD0SpecialAnimationExternalLayoutGDNodes.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD0SpecialAnimationExternalLayoutGDNodes.jcell_instance)
(defun (setf GD0SpecialAnimationExternalLayoutGDNodes.jstatic_instance) (value) (setf GD0SpecialAnimationExternalLayoutGDNodes.jcell_instance value))

    
(defun GD0SpecialAnimationExternalLayoutGDNodes.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD0SpecialAnimationExternalLayoutGDNodes.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD0SpecialAnimationExternalLayoutGDNodes.jstatic_instance) (GD0SpecialAnimationExternalLayoutGDNodes.jnew_0))))
        (return-from jreturn (GD0SpecialAnimationExternalLayoutGDNodes.jstatic_instance)))))

    
(unless (fboundp 'jm_createSpecialAnimationImageResources_0) (defgeneric jm_createSpecialAnimationImageResources_0 (this)))
(defmethod jm_createSpecialAnimationImageResources_0 ((this GD0SpecialAnimationExternalLayoutGDNodes))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (handler-case (progn
            (return-from jreturn (GD0SpecialAnimationImageResources.jm_getInstanceOrCreate_0))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) "GD0SpecialAnimationImageResources") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_createSpecialAnimationGDResources_0) (defgeneric jm_createSpecialAnimationGDResources_0 (this)))
(defmethod jm_createSpecialAnimationGDResources_0 ((this GD0SpecialAnimationExternalLayoutGDNodes))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (handler-case (progn
            (return-from jreturn (GD0SpecialAnimationGDResources.jm_getInstanceOrCreate_0))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))
        (return-from jreturn nil))))

    
(defun GD0SpecialAnimationExternalLayoutGDNodes.jnew_0 ()
  (let ((this (make-instance 'GD0SpecialAnimationExternalLayoutGDNodes)))
    (GD0SpecialAnimationExternalLayoutGDNodes.jinit_0 this)
    this))

(defun GD0SpecialAnimationExternalLayoutGDNodes.jinit_0 (this)
  (declare (ignorable this))
  (let (_imageResources _resources)
  (declare (ignorable _imageResources _resources))
    (block jreturn
        (progn (JR.superInit "SpecialAnimation" 1 this (AnimationBehavior.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_layoutNameList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_layoutGDNodeList) (BasicArrayListD.jnew_0)) nil)
        (handler-case (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (setf _imageResources (jm_createSpecialAnimationImageResources_0 this))
            (setf _resources (jm_createSpecialAnimationGDResources_0 this))
            (jm_init_2 (GD0Game0ExternalLinkLayoutGDNode.jm_getInstance_0) _imageResources _resources)
            (jm_add_1 (JR.lexicalField this 'f_layoutNameList) "LandscapeBases")
            (jm_add_1 (JR.lexicalField this 'f_layoutGDNodeList) (slot-value (JR.lexicalField this 'f_globals) 'f_LandscapeBasesGDNode))
            (jm_init_2 (GD0Game1ExternalLinkLayoutGDNode.jm_getInstance_0) _imageResources _resources)
            (jm_add_1 (JR.lexicalField this 'f_layoutNameList) "PortraitBases")
            (jm_add_1 (JR.lexicalField this 'f_layoutGDNodeList) (slot-value (JR.lexicalField this 'f_globals) 'f_PortraitBasesGDNode))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))))
  this)
(JR.inheritStatics "GD0SpecialAnimationExternalLayoutGDNodes" "SpecialAnimation")


(JR.classPackage "GD0SpecialAnimationExternalLayoutGDNodes" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;LayoutExternalEvent name=Title
(defclass GD1SpecialAnimationExternalLayoutGDNodes (SpecialAnimation)
  ((f_globals :initform nil)
   (f_layoutNameList :initform nil)
   (f_layoutGDNodeList :initform nil)))

(defvar GD1SpecialAnimationExternalLayoutGDNodes.jcell_instance :jnone)
(defun GD1SpecialAnimationExternalLayoutGDNodes.jstatic_instance ()
  (when (eq GD1SpecialAnimationExternalLayoutGDNodes.jcell_instance :jnone) (setf GD1SpecialAnimationExternalLayoutGDNodes.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD1SpecialAnimationExternalLayoutGDNodes.jcell_instance)
(defun (setf GD1SpecialAnimationExternalLayoutGDNodes.jstatic_instance) (value) (setf GD1SpecialAnimationExternalLayoutGDNodes.jcell_instance value))

    
(defun GD1SpecialAnimationExternalLayoutGDNodes.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD1SpecialAnimationExternalLayoutGDNodes.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD1SpecialAnimationExternalLayoutGDNodes.jstatic_instance) (GD1SpecialAnimationExternalLayoutGDNodes.jnew_0))))
        (return-from jreturn (GD1SpecialAnimationExternalLayoutGDNodes.jstatic_instance)))))

    
(unless (fboundp 'jm_createSpecialAnimationImageResources_0) (defgeneric jm_createSpecialAnimationImageResources_0 (this)))
(defmethod jm_createSpecialAnimationImageResources_0 ((this GD1SpecialAnimationExternalLayoutGDNodes))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (handler-case (progn
            (return-from jreturn (GD1SpecialAnimationImageResources.jm_getInstanceOrCreate_0))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) "GD1SpecialAnimationImageResources") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_createSpecialAnimationGDResources_0) (defgeneric jm_createSpecialAnimationGDResources_0 (this)))
(defmethod jm_createSpecialAnimationGDResources_0 ((this GD1SpecialAnimationExternalLayoutGDNodes))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (handler-case (progn
            (return-from jreturn (GD1SpecialAnimationGDResources.jm_getInstanceOrCreate_0))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))
        (return-from jreturn nil))))

    
(defun GD1SpecialAnimationExternalLayoutGDNodes.jnew_0 ()
  (let ((this (make-instance 'GD1SpecialAnimationExternalLayoutGDNodes)))
    (GD1SpecialAnimationExternalLayoutGDNodes.jinit_0 this)
    this))

(defun GD1SpecialAnimationExternalLayoutGDNodes.jinit_0 (this)
  (declare (ignorable this))
  (let (_imageResources _resources)
  (declare (ignorable _imageResources _resources))
    (block jreturn
        (progn (JR.superInit "SpecialAnimation" 1 this (AnimationBehavior.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_layoutNameList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_layoutGDNodeList) (BasicArrayListD.jnew_0)) nil)
        (handler-case (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (setf _imageResources (jm_createSpecialAnimationImageResources_0 this))
            (setf _resources (jm_createSpecialAnimationGDResources_0 this))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))))
  this)
(JR.inheritStatics "GD1SpecialAnimationExternalLayoutGDNodes" "SpecialAnimation")


(JR.classPackage "GD1SpecialAnimationExternalLayoutGDNodes" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
