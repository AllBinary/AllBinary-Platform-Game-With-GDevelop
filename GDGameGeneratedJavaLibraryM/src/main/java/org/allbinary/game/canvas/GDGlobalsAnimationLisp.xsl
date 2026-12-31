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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsAnimation</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;;objectsGroupsAsString=,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;Game name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
(defclass GDGlobalsSpecialAnimation (GDSpecialAnimation)
  ((f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_pointFactory :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)))

(defvar GDGlobalsSpecialAnimation.jcell_instance :jnone)
(defun GDGlobalsSpecialAnimation.jstatic_instance ()
  (when (eq GDGlobalsSpecialAnimation.jcell_instance :jnone) (setf GDGlobalsSpecialAnimation.jcell_instance (GDGlobalsSpecialAnimation.jnew_0)))
  GDGlobalsSpecialAnimation.jcell_instance)
(defun (setf GDGlobalsSpecialAnimation.jstatic_instance) (value) (setf GDGlobalsSpecialAnimation.jcell_instance value))

    
(defun GDGlobalsSpecialAnimation.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDGlobalsSpecialAnimation.jstatic_instance)))))

    
(defun GDGlobalsSpecialAnimation.jnew_0 ()
  (let ((this (make-instance 'GDGlobalsSpecialAnimation)))
    (GDGlobalsSpecialAnimation.jinit_0 this)
    this))

(defun GDGlobalsSpecialAnimation.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "GDSpecialAnimation" 0 this)
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
  (let ()
    (block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
  this)

    
(unless (fboundp 'jm_process_1) (defgeneric jm_process_1 (this p1)))
(defmethod jm_process_1 ((this GDGlobalsSpecialAnimation) _timeDelta)
  (declare (ignorable this _timeDelta))
  (let (_size)
  (declare (ignorable _size))
    (block jreturn
        (handler-case (progn
            (setf _size 0)) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught))))))))

    
(unless (fboundp 'jm_paint_3) (defgeneric jm_paint_3 (this p1 p2 p3)))
(defmethod jm_paint_3 ((this GDGlobalsSpecialAnimation) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (let (_basicColorUtil)
  (declare (ignorable _basicColorUtil))
    (block jreturn
        (setf _basicColorUtil (BasicColorSetUtil.jm_getInstance_0))
        (jm_setBasicColorP3_3 _basicColorUtil _graphics (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED) (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED))))))
(JR.inheritStatics "GDGlobalsSpecialAnimation" "GDSpecialAnimation")


(JR.classPackage "GDGlobalsSpecialAnimation" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
