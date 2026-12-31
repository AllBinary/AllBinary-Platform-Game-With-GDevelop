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
<xsl:when test="$GDNAME='BombLaserretro003'"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$GDNAME='Laserretro004'"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$GDNAME='Lowrandom'"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort07'"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort08'"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort10'"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$GDNAME='Twotone2'"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDSound</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.gd.resource

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDBombLaserretro003Sound (CompositeSound)
  ())

(defvar GDBombLaserretro003Sound.jcell_soundInterface :jnone)
(defun GDBombLaserretro003Sound.jstatic_soundInterface ()
  (when (eq GDBombLaserretro003Sound.jcell_soundInterface :jnone) (setf GDBombLaserretro003Sound.jcell_soundInterface (GDBombLaserretro003Sound.jnew_0)))
  GDBombLaserretro003Sound.jcell_soundInterface)
(defun (setf GDBombLaserretro003Sound.jstatic_soundInterface) (value) (setf GDBombLaserretro003Sound.jcell_soundInterface value))

    
(defun GDBombLaserretro003Sound.jnew_0 ()
  (let ((this (make-instance 'GDBombLaserretro003Sound)))
    (GDBombLaserretro003Sound.jinit_0 this)
    this))

(defun GDBombLaserretro003Sound.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "CompositeSound" 1 this "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav") nil)))
  this)

    
(defun GDBombLaserretro003Sound.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDBombLaserretro003Sound.jstatic_soundInterface)))))

    
(unless (fboundp 'jm_getDuration_0) (defgeneric jm_getDuration_0 (this)))
(defmethod jm_getDuration_0 ((this GDBombLaserretro003Sound))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn 0))))
(JR.inheritStatics "GDBombLaserretro003Sound" "CompositeSound")


(JR.classPackage "GDBombLaserretro003Sound" "org.allbinary.game.gd.resource")

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.gd.resource

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDLaserretro004Sound (CompositeSound)
  ())

(defvar GDLaserretro004Sound.jcell_soundInterface :jnone)
(defun GDLaserretro004Sound.jstatic_soundInterface ()
  (when (eq GDLaserretro004Sound.jcell_soundInterface :jnone) (setf GDLaserretro004Sound.jcell_soundInterface (GDLaserretro004Sound.jnew_0)))
  GDLaserretro004Sound.jcell_soundInterface)
(defun (setf GDLaserretro004Sound.jstatic_soundInterface) (value) (setf GDLaserretro004Sound.jcell_soundInterface value))

    
(defun GDLaserretro004Sound.jnew_0 ()
  (let ((this (make-instance 'GDLaserretro004Sound)))
    (GDLaserretro004Sound.jinit_0 this)
    this))

(defun GDLaserretro004Sound.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "CompositeSound" 1 this "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav") nil)))
  this)

    
(defun GDLaserretro004Sound.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDLaserretro004Sound.jstatic_soundInterface)))))

    
(unless (fboundp 'jm_getDuration_0) (defgeneric jm_getDuration_0 (this)))
(defmethod jm_getDuration_0 ((this GDLaserretro004Sound))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn 0))))
(JR.inheritStatics "GDLaserretro004Sound" "CompositeSound")


(JR.classPackage "GDLaserretro004Sound" "org.allbinary.game.gd.resource")

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.gd.resource

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDLowrandomSound (CompositeSound)
  ())

(defvar GDLowrandomSound.jcell_soundInterface :jnone)
(defun GDLowrandomSound.jstatic_soundInterface ()
  (when (eq GDLowrandomSound.jcell_soundInterface :jnone) (setf GDLowrandomSound.jcell_soundInterface (GDLowrandomSound.jnew_0)))
  GDLowrandomSound.jcell_soundInterface)
(defun (setf GDLowrandomSound.jstatic_soundInterface) (value) (setf GDLowrandomSound.jcell_soundInterface value))

    
(defun GDLowrandomSound.jnew_0 ()
  (let ((this (make-instance 'GDLowrandomSound)))
    (GDLowrandomSound.jinit_0 this)
    this))

(defun GDLowrandomSound.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "CompositeSound" 1 this "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav") nil)))
  this)

    
(defun GDLowrandomSound.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDLowrandomSound.jstatic_soundInterface)))))

    
(unless (fboundp 'jm_getDuration_0) (defgeneric jm_getDuration_0 (this)))
(defmethod jm_getDuration_0 ((this GDLowrandomSound))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn 0))))
(JR.inheritStatics "GDLowrandomSound" "CompositeSound")


(JR.classPackage "GDLowrandomSound" "org.allbinary.game.gd.resource")

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.gd.resource

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDRetroExplosionShort07Sound (CompositeSound)
  ())

(defvar GDRetroExplosionShort07Sound.jcell_soundInterface :jnone)
(defun GDRetroExplosionShort07Sound.jstatic_soundInterface ()
  (when (eq GDRetroExplosionShort07Sound.jcell_soundInterface :jnone) (setf GDRetroExplosionShort07Sound.jcell_soundInterface (GDRetroExplosionShort07Sound.jnew_0)))
  GDRetroExplosionShort07Sound.jcell_soundInterface)
(defun (setf GDRetroExplosionShort07Sound.jstatic_soundInterface) (value) (setf GDRetroExplosionShort07Sound.jcell_soundInterface value))

    
(defun GDRetroExplosionShort07Sound.jnew_0 ()
  (let ((this (make-instance 'GDRetroExplosionShort07Sound)))
    (GDRetroExplosionShort07Sound.jinit_0 this)
    this))

(defun GDRetroExplosionShort07Sound.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "CompositeSound" 1 this "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav") nil)))
  this)

    
(defun GDRetroExplosionShort07Sound.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDRetroExplosionShort07Sound.jstatic_soundInterface)))))

    
(unless (fboundp 'jm_getDuration_0) (defgeneric jm_getDuration_0 (this)))
(defmethod jm_getDuration_0 ((this GDRetroExplosionShort07Sound))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn 0))))
(JR.inheritStatics "GDRetroExplosionShort07Sound" "CompositeSound")


(JR.classPackage "GDRetroExplosionShort07Sound" "org.allbinary.game.gd.resource")

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.gd.resource

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDRetroExplosionShort08Sound (CompositeSound)
  ())

(defvar GDRetroExplosionShort08Sound.jcell_soundInterface :jnone)
(defun GDRetroExplosionShort08Sound.jstatic_soundInterface ()
  (when (eq GDRetroExplosionShort08Sound.jcell_soundInterface :jnone) (setf GDRetroExplosionShort08Sound.jcell_soundInterface (GDRetroExplosionShort08Sound.jnew_0)))
  GDRetroExplosionShort08Sound.jcell_soundInterface)
(defun (setf GDRetroExplosionShort08Sound.jstatic_soundInterface) (value) (setf GDRetroExplosionShort08Sound.jcell_soundInterface value))

    
(defun GDRetroExplosionShort08Sound.jnew_0 ()
  (let ((this (make-instance 'GDRetroExplosionShort08Sound)))
    (GDRetroExplosionShort08Sound.jinit_0 this)
    this))

(defun GDRetroExplosionShort08Sound.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "CompositeSound" 1 this "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav") nil)))
  this)

    
(defun GDRetroExplosionShort08Sound.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDRetroExplosionShort08Sound.jstatic_soundInterface)))))

    
(unless (fboundp 'jm_getDuration_0) (defgeneric jm_getDuration_0 (this)))
(defmethod jm_getDuration_0 ((this GDRetroExplosionShort08Sound))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn 0))))
(JR.inheritStatics "GDRetroExplosionShort08Sound" "CompositeSound")


(JR.classPackage "GDRetroExplosionShort08Sound" "org.allbinary.game.gd.resource")

</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.gd.resource

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDRetroExplosionShort10Sound (CompositeSound)
  ())

(defvar GDRetroExplosionShort10Sound.jcell_soundInterface :jnone)
(defun GDRetroExplosionShort10Sound.jstatic_soundInterface ()
  (when (eq GDRetroExplosionShort10Sound.jcell_soundInterface :jnone) (setf GDRetroExplosionShort10Sound.jcell_soundInterface (GDRetroExplosionShort10Sound.jnew_0)))
  GDRetroExplosionShort10Sound.jcell_soundInterface)
(defun (setf GDRetroExplosionShort10Sound.jstatic_soundInterface) (value) (setf GDRetroExplosionShort10Sound.jcell_soundInterface value))

    
(defun GDRetroExplosionShort10Sound.jnew_0 ()
  (let ((this (make-instance 'GDRetroExplosionShort10Sound)))
    (GDRetroExplosionShort10Sound.jinit_0 this)
    this))

(defun GDRetroExplosionShort10Sound.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "CompositeSound" 1 this "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav") nil)))
  this)

    
(defun GDRetroExplosionShort10Sound.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDRetroExplosionShort10Sound.jstatic_soundInterface)))))

    
(unless (fboundp 'jm_getDuration_0) (defgeneric jm_getDuration_0 (this)))
(defmethod jm_getDuration_0 ((this GDRetroExplosionShort10Sound))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn 0))))
(JR.inheritStatics "GDRetroExplosionShort10Sound" "CompositeSound")


(JR.classPackage "GDRetroExplosionShort10Sound" "org.allbinary.game.gd.resource")

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.gd.resource

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDTwotone2Sound (CompositeSound)
  ())

(defvar GDTwotone2Sound.jcell_soundInterface :jnone)
(defun GDTwotone2Sound.jstatic_soundInterface ()
  (when (eq GDTwotone2Sound.jcell_soundInterface :jnone) (setf GDTwotone2Sound.jcell_soundInterface (GDTwotone2Sound.jnew_0)))
  GDTwotone2Sound.jcell_soundInterface)
(defun (setf GDTwotone2Sound.jstatic_soundInterface) (value) (setf GDTwotone2Sound.jcell_soundInterface value))

    
(defun GDTwotone2Sound.jnew_0 ()
  (let ((this (make-instance 'GDTwotone2Sound)))
    (GDTwotone2Sound.jinit_0 this)
    this))

(defun GDTwotone2Sound.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "CompositeSound" 1 this "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav") nil)))
  this)

    
(defun GDTwotone2Sound.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDTwotone2Sound.jstatic_soundInterface)))))

    
(unless (fboundp 'jm_getDuration_0) (defgeneric jm_getDuration_0 (this)))
(defmethod jm_getDuration_0 ((this GDTwotone2Sound))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn 0))))
(JR.inheritStatics "GDTwotone2Sound" "CompositeSound")


(JR.classPackage "GDTwotone2Sound" "org.allbinary.game.gd.resource")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
