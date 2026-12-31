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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GameSoundsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;;game
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.media.audio

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;Layout name=Phase1
(defclass GD0GameSoundsFactory (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_soundList :initform nil)))

(defvar GD0GameSoundsFactory.jcell_instance :jnone)
(defun GD0GameSoundsFactory.jstatic_instance ()
  (when (eq GD0GameSoundsFactory.jcell_instance :jnone) (setf GD0GameSoundsFactory.jcell_instance (GD0GameSoundsFactory.jnew_0)))
  GD0GameSoundsFactory.jcell_instance)
(defun (setf GD0GameSoundsFactory.jstatic_instance) (value) (setf GD0GameSoundsFactory.jcell_instance value))

    
(defun GD0GameSoundsFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GD0GameSoundsFactory.jstatic_instance)))))

    
(defun GD0GameSoundsFactory.jnew_0 ()
  (let ((this (make-instance 'GD0GameSoundsFactory)))
    (GD0GameSoundsFactory.jinit_0 this)
    this))

(defun GD0GameSoundsFactory.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_soundList) (BasicArrayListD.jnew_0))
  (let ()
    (block jreturn
        (handler-case (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (jm_add_1 (JR.lexicalField this 'f_soundList) (GDLowrandomSound.jm_getInstance_0))
            (jm_add_1 (JR.lexicalField this 'f_soundList) (GDLaserretro004Sound.jm_getInstance_0))
            (jm_add_1 (JR.lexicalField this 'f_soundList) (GDBombLaserretro003Sound.jm_getInstance_0))
            (jm_add_1 (JR.lexicalField this 'f_soundList) (GDTwotone2Sound.jm_getInstance_0))
            (jm_add_1 (JR.lexicalField this 'f_soundList) (GDRetroExplosionShort07Sound.jm_getInstance_0))
            (jm_add_1 (JR.lexicalField this 'f_soundList) (GDRetroExplosionShort08Sound.jm_getInstance_0))
            (jm_add_1 (JR.lexicalField this 'f_soundList) (GDRetroExplosionShort10Sound.jm_getInstance_0))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))))
  this)


(JR.classPackage "GD0GameSoundsFactory" "org.allbinary.media.audio")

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
(defclass GD1GameSoundsFactory (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_soundList :initform nil)))

(defvar GD1GameSoundsFactory.jcell_instance :jnone)
(defun GD1GameSoundsFactory.jstatic_instance ()
  (when (eq GD1GameSoundsFactory.jcell_instance :jnone) (setf GD1GameSoundsFactory.jcell_instance (GD1GameSoundsFactory.jnew_0)))
  GD1GameSoundsFactory.jcell_instance)
(defun (setf GD1GameSoundsFactory.jstatic_instance) (value) (setf GD1GameSoundsFactory.jcell_instance value))

    
(defun GD1GameSoundsFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GD1GameSoundsFactory.jstatic_instance)))))

    
(defun GD1GameSoundsFactory.jnew_0 ()
  (let ((this (make-instance 'GD1GameSoundsFactory)))
    (GD1GameSoundsFactory.jinit_0 this)
    this))

(defun GD1GameSoundsFactory.jinit_0 (this)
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


(JR.classPackage "GD1GameSoundsFactory" "org.allbinary.media.audio")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
