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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GameMusicFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;;game
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.media.audio

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;Layout name=Phase1
(defclass GD0GameMusicFactory (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_soundList :initform nil)))

(defvar GD0GameMusicFactory.jcell_instance :jnone)
(defun GD0GameMusicFactory.jstatic_instance ()
  (when (eq GD0GameMusicFactory.jcell_instance :jnone) (setf GD0GameMusicFactory.jcell_instance (GD0GameMusicFactory.jnew_0)))
  GD0GameMusicFactory.jcell_instance)
(defun (setf GD0GameMusicFactory.jstatic_instance) (value) (setf GD0GameMusicFactory.jcell_instance value))

    
(defun GD0GameMusicFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GD0GameMusicFactory.jstatic_instance)))))

    
(defun GD0GameMusicFactory.jnew_0 ()
  (let ((this (make-instance 'GD0GameMusicFactory)))
    (GD0GameMusicFactory.jinit_0 this)
    this))

(defun GD0GameMusicFactory.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_soundList) (BasicArrayListD.jnew_0))
  (let ()
    (block jreturn
        (handler-case (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))))
  this)


(JR.classPackage "GD0GameMusicFactory" "org.allbinary.media.audio")

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>;;;;game
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.media.audio

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;Layout name=Title
(defclass GD1GameMusicFactory (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_soundList :initform nil)))

(defvar GD1GameMusicFactory.jcell_instance :jnone)
(defun GD1GameMusicFactory.jstatic_instance ()
  (when (eq GD1GameMusicFactory.jcell_instance :jnone) (setf GD1GameMusicFactory.jcell_instance (GD1GameMusicFactory.jnew_0)))
  GD1GameMusicFactory.jcell_instance)
(defun (setf GD1GameMusicFactory.jstatic_instance) (value) (setf GD1GameMusicFactory.jcell_instance value))

    
(defun GD1GameMusicFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GD1GameMusicFactory.jstatic_instance)))))

    
(defun GD1GameMusicFactory.jnew_0 ()
  (let ((this (make-instance 'GD1GameMusicFactory)))
    (GD1GameMusicFactory.jinit_0 this)
    this))

(defun GD1GameMusicFactory.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_soundList) (BasicArrayListD.jnew_0))
  (let ()
    (block jreturn
        (handler-case (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))))
  this)


(JR.classPackage "GD1GameMusicFactory" "org.allbinary.media.audio")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
