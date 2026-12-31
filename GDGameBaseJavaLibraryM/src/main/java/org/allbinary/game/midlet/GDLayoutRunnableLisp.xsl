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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutRunnable</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.midlet

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGamePhase1CanvasRunnable (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_demoGameMidlet :initform nil)
   (f_hashtable :initform nil)
   (f_startGameMidletEvent :initform nil)))

(JR.registerInterfaces (quote GDGamePhase1CanvasRunnable) (quote (Runnable )))

    
(defun GDGamePhase1CanvasRunnable.jnew_2 (_demoGameMidlet _hashtable)
  (declare (ignorable _demoGameMidlet _hashtable))
  (let ((this (make-instance 'GDGamePhase1CanvasRunnable)))
    (GDGamePhase1CanvasRunnable.jinit_2 this _demoGameMidlet _hashtable)
    this))

(defun GDGamePhase1CanvasRunnable.jinit_2 (this _demoGameMidlet _hashtable)
  (declare (ignorable this _demoGameMidlet _hashtable))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_demoGameMidlet) _demoGameMidlet)
        (setf (JR.lexicalField this 'f_hashtable) _hashtable)
        (setf (JR.lexicalField this 'f_startGameMidletEvent) (DemoGameMidletEvent.jnew_2 this (slot-value (DemoGameMidletStateFactory.jm_getInstance_0) 'f_START_GAME)))))
  this)

    
(unless (fboundp 'jm_run_0) (defgeneric jm_run_0 (this)))
(defmethod jm_run_0 ((this GDGamePhase1CanvasRunnable))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (handler-case (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START_RUNNABLE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (jm_commandAction_2 (JR.lexicalField this 'f_demoGameMidlet) (slot-value (MyCommandsFactory.jm_getInstance_0) 'f_SET_DISPLAYABLE) (ProgressCanvasFactory.jm_getInstance_0))
            (jm_stopGameCanvasRunnableInterface_0 (JR.lexicalField this 'f_demoGameMidlet))
            (jm_setGameCanvasRunnableInterface_1 (JR.lexicalField this 'f_demoGameMidlet) (jm_createGDGamePhase1CanvasRunnableInterface_0 (JR.lexicalField this 'f_demoGameMidlet)))
            (jm_setLoadStateHashtable_1 (jm_getGameCanvasRunnableInterface_0 (JR.lexicalField this 'f_demoGameMidlet)) (JR.lexicalField this 'f_hashtable))
            (jm_startGameCanvasRunnableInterface_0 (JR.lexicalField this 'f_demoGameMidlet))
            (jm_fireEvent_1 (DemoGameMidletEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_startGameMidletEvent))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END_RUNNABLE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) _e))) (t (error jcaught))))))))
(JR.inheritStatics "GDGamePhase1CanvasRunnable" "Runnable")


(JR.classPackage "GDGamePhase1CanvasRunnable" "org.allbinary.game.midlet")

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.midlet

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGameTitleCanvasRunnable (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_demoGameMidlet :initform nil)
   (f_hashtable :initform nil)
   (f_startGameMidletEvent :initform nil)))

(JR.registerInterfaces (quote GDGameTitleCanvasRunnable) (quote (Runnable )))

    
(defun GDGameTitleCanvasRunnable.jnew_2 (_demoGameMidlet _hashtable)
  (declare (ignorable _demoGameMidlet _hashtable))
  (let ((this (make-instance 'GDGameTitleCanvasRunnable)))
    (GDGameTitleCanvasRunnable.jinit_2 this _demoGameMidlet _hashtable)
    this))

(defun GDGameTitleCanvasRunnable.jinit_2 (this _demoGameMidlet _hashtable)
  (declare (ignorable this _demoGameMidlet _hashtable))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_demoGameMidlet) _demoGameMidlet)
        (setf (JR.lexicalField this 'f_hashtable) _hashtable)
        (setf (JR.lexicalField this 'f_startGameMidletEvent) (DemoGameMidletEvent.jnew_2 this (slot-value (DemoGameMidletStateFactory.jm_getInstance_0) 'f_START_GAME)))))
  this)

    
(unless (fboundp 'jm_run_0) (defgeneric jm_run_0 (this)))
(defmethod jm_run_0 ((this GDGameTitleCanvasRunnable))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (handler-case (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START_RUNNABLE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (jm_commandAction_2 (JR.lexicalField this 'f_demoGameMidlet) (slot-value (MyCommandsFactory.jm_getInstance_0) 'f_SET_DISPLAYABLE) (ProgressCanvasFactory.jm_getInstance_0))
            (jm_stopGameCanvasRunnableInterface_0 (JR.lexicalField this 'f_demoGameMidlet))
            (jm_setGameCanvasRunnableInterface_1 (JR.lexicalField this 'f_demoGameMidlet) (jm_createGDGameTitleCanvasRunnableInterface_0 (JR.lexicalField this 'f_demoGameMidlet)))
            (jm_setLoadStateHashtable_1 (jm_getGameCanvasRunnableInterface_0 (JR.lexicalField this 'f_demoGameMidlet)) (JR.lexicalField this 'f_hashtable))
            (jm_startGameCanvasRunnableInterface_0 (JR.lexicalField this 'f_demoGameMidlet))
            (jm_fireEvent_1 (DemoGameMidletEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_startGameMidletEvent))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END_RUNNABLE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) _e))) (t (error jcaught))))))))
(JR.inheritStatics "GDGameTitleCanvasRunnable" "Runnable")


(JR.classPackage "GDGameTitleCanvasRunnable" "org.allbinary.game.midlet")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
