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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameSounds</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;;game
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.media.audio

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGameSounds (BaseSoundsFactory)
  ((f_soundInterfaceArray :initform nil)))

(defun GDGameSounds.jnew_0 ()
  (let ((this (make-instance 'GDGameSounds)))
    (GDGameSounds.jinit_0 this)
    this))

(defun GDGameSounds.jinit_0 (this)
  (JR.superInit "BaseSoundsFactory" 0 this)
    (setf (slot-value this 'f_soundInterfaceArray) (JR.newArray nil 0))
  this)

    
(unless (fboundp 'jm_init_0) (defgeneric jm_init_0 (this)))
(defmethod jm_init_0 ((this GDGameSounds))
  (declare (ignorable this))
  (let (_index _list _gd0GameMusicFactory _gd0GameSoundsFactory _gd1GameMusicFactory _gd1GameSoundsFactory _size _index2)
  (declare (ignorable _index _list _gd0GameMusicFactory _gd0GameSoundsFactory _gd1GameMusicFactory _gd1GameSoundsFactory _size _index2))
    (block jreturn
        (setf _index 0)
        (setf _list (BasicArrayListD.jnew_0))
        (jm_add_1 _list (SelectSound.jm_getInstance_0))
        (jm_add_1 _list (ErrorSound.jm_getInstance_0))
        (setf _gd0GameMusicFactory (GD0GameMusicFactory.jm_getInstance_0))
        (jm_addAllList_1 _list (slot-value _gd0GameMusicFactory 'f_soundList))
        (setf _gd0GameSoundsFactory (GD0GameSoundsFactory.jm_getInstance_0))
        (jm_addAllList_1 _list (slot-value _gd0GameSoundsFactory 'f_soundList))
        (setf _gd1GameMusicFactory (GD1GameMusicFactory.jm_getInstance_0))
        (jm_addAllList_1 _list (slot-value _gd1GameMusicFactory 'f_soundList))
        (setf _gd1GameSoundsFactory (GD1GameSoundsFactory.jm_getInstance_0))
        (jm_addAllList_1 _list (slot-value _gd1GameSoundsFactory 'f_soundList))
        (setf _size (jm_size_0 _list))
        (setf (JR.lexicalField this 'f_soundInterfaceArray) (JR.newArray nil _size))
        (progn
            (setf _index2 0)
            (block jbreak (loop while (&lt; _index2 _size) do
                (block jcontinue
            (setf (aref (JR.lexicalField this 'f_soundInterfaceArray) _index2) (jm_get_1 _list _index2)))
                (setf _index2 (JR.i32 (+ _index2 1)))))))))

    
(unless (fboundp 'jm_getSoundInterfaceArray_0) (defgeneric jm_getSoundInterfaceArray_0 (this)))
(defmethod jm_getSoundInterfaceArray_0 ((this GDGameSounds))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_soundInterfaceArray)))))
(JR.inheritStatics "GDGameSounds" "BaseSoundsFactory")


(JR.classPackage "GDGameSounds" "org.allbinary.media.audio")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
