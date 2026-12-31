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
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExtensionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;Current exclusion list (Used by RPG) - TextInputVirtualKeyboard, TouchScreen, PanelSpriteSlider, MirrorFillBarExtension, SpriteMultitouchJoystick'
(defclass GDExtensionGDNodes (SpecialAnimation)
  ((f_stringUtil :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdNodeStatsFactory :initform nil)))

(defvar GDExtensionGDNodes.jcell_instance :jnone)
(defun GDExtensionGDNodes.jstatic_instance ()
  (when (eq GDExtensionGDNodes.jcell_instance :jnone) (setf GDExtensionGDNodes.jcell_instance (GDExtensionGDNodes.jnew_0)))
  GDExtensionGDNodes.jcell_instance)
(defun (setf GDExtensionGDNodes.jstatic_instance) (value) (setf GDExtensionGDNodes.jcell_instance value))

    
(defun GDExtensionGDNodes.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDExtensionGDNodes.jstatic_instance)))))

    
(defun GDExtensionGDNodes.jnew_0 ()
  (let ((this (make-instance 'GDExtensionGDNodes)))
    (GDExtensionGDNodes.jinit_0 this)
    this))

(defun GDExtensionGDNodes.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "SpecialAnimation" 1 this (AnimationBehavior.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdNodeStatsFactory) (GDNodeStatsFactory.jm_getInstance_0)) nil)
        (handler-case (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))))
  this)

    
(unless (fboundp 'jm_mod_2) (defgeneric jm_mod_2 (this p1 p2)))
(defmethod jm_mod_2 ((this GDExtensionGDNodes) _value _mod)
  (declare (ignorable this _value _mod))
  (let ()
    (block jreturn
        (return-from jreturn (rem _value _mod)))))

    
(JR.defmethod jm_round_1 ((this GDExtensionGDNodes) _value)
  (JR.overload (list
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn _value)))) (list "I"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn _value)))) (list "J"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn (coerce (JR.round _value) 'single-float))))) (list "F"))) _value))

    
    
    
(unless (fboundp 'jm_GetArgumentAsNumber_1) (defgeneric jm_GetArgumentAsNumber_1 (this p1)))
(defmethod jm_GetArgumentAsNumber_1 ((this GDExtensionGDNodes) _value)
  (declare (ignorable this _value))
  (let ()
    (block jreturn
        (return-from jreturn _value))))
(JR.inheritStatics "GDExtensionGDNodes" "SpecialAnimation")


(JR.classPackage "GDExtensionGDNodes" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
