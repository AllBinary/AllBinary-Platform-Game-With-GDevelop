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
<xsl:variable name="node17091" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;;objectsGroupsAsString=,Enemy,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;LayoutOtherEvent name=Phase1
(defclass GD0SpecialAnimationOtherEventGDNodes (SpecialAnimation)
  ((f_stringUtil :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_gameTickDisplayInfoSingleton :initform nil)
   (f_smallIntegerSingletonFactory :initform nil)
   (f_objectStrings :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_gdObjectsFactory :initform nil)
   (f_imageResources :initform nil)
   (f_resources :initform nil)))

(defvar GD0SpecialAnimationOtherEventGDNodes.jcell_instance :jnone)
(defun GD0SpecialAnimationOtherEventGDNodes.jstatic_instance ()
  (when (eq GD0SpecialAnimationOtherEventGDNodes.jcell_instance :jnone) (setf GD0SpecialAnimationOtherEventGDNodes.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD0SpecialAnimationOtherEventGDNodes.jcell_instance)
(defun (setf GD0SpecialAnimationOtherEventGDNodes.jstatic_instance) (value) (setf GD0SpecialAnimationOtherEventGDNodes.jcell_instance value))

    
(defun GD0SpecialAnimationOtherEventGDNodes.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD0SpecialAnimationOtherEventGDNodes.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD0SpecialAnimationOtherEventGDNodes.jstatic_instance) (GD0SpecialAnimationOtherEventGDNodes.jnew_0))))
        (return-from jreturn (GD0SpecialAnimationOtherEventGDNodes.jstatic_instance)))))

    
(defun GD0SpecialAnimationOtherEventGDNodes.jnew_0 ()
  (let ((this (make-instance 'GD0SpecialAnimationOtherEventGDNodes)))
    (GD0SpecialAnimationOtherEventGDNodes.jinit_0 this)
    this))

(defun GD0SpecialAnimationOtherEventGDNodes.jinit_0 (this)
  (declare (ignorable this))
  (let (_scale _scaleLayout _scaleTouchButtons)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons))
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
    (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD0GDObjectsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_imageResources) (GD0SpecialAnimationImageResources.jm_getInstance_0))
    (setf (slot-value this 'f_resources) (GD0SpecialAnimationGDResources.jm_getInstance_0)) nil)
        (handler-case (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (setf _scale (slot-value (GD0LayoutUtil.jm_getInstance_0) 'f_scale))
            (setf _scaleLayout 1)
            (setf _scaleTouchButtons 1.0f0)
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17091"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17114"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17416"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17461"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17506"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17551"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17626"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17688))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "17688"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17688)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_17688))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17722))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "17722"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17722)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_17722))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17773))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "17773"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17773)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_17773))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17831))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "17831"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17831)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_17831))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17859))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "17859"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17859)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_17859))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17910))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "17910"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17910)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_17910))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17956))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "17956"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17956)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_17956))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17979))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "17979"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17979)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_17979))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18127))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18127"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18127)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_18127))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18188))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18188"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18188)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_18188))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18241))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18241"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18241)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_18241))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18301))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18301"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18301)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_18301))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18375))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18375"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18375)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_18375))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18397))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18397"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18397)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_18397))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18456))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18456"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18456)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_18456))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18551))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18551"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18551)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_18551))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18610))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18610"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18610)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_18610))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18701))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18701"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18701)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_18701))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18711))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18711"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18711)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_18711))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18770))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18770"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18770)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_18770))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18890))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18890"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18890)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_18890))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18965))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18965"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18965)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_18965))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18970))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18970"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18970)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_18970))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19029))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19029"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19029)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_19029))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19072))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19072"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19072)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_19072))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19166))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19166"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19166)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_19166))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19236))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19236"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19236)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_19236))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19296))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19296"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19296)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_19296))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19356))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19356"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19356)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_19356))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19416))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19416"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19416)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_19416))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19476))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19476"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19476)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_19476))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node19536"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19559))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19559"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19559)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_19559))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19652))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19652"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19652)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_19652))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19676))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19676"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19676)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_19676))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19719))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19719"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19719)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_19719))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19743))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19743"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19743)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_19743))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19786))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19786"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19786)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_19786))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19810))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19810"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19810)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_19810))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19883))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19883"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19883)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_19883))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19906))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19906"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19906)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_19906))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19925))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19925"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19925)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_19925))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19968))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19968"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19968)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_19968))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19987))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19987"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19987)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_19987))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20030))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20030"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20030)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_20030))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20049))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20049"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20049)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_20049))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20121))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20121"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20121)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_20121))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20144))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20144"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20144)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_20144))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20258))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20258"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20258)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_20258))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20354))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20354"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20354)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_20354))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20432))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20432"))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20432)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_20432))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20455))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20455"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20455)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_20455))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20497))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20497"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20497)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_20497))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20520))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20520"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20520)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_20520))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20543))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20543"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20543)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_20543))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20603))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20603"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20603)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_20603))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20699))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20699"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20699)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_20699))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20722))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20722"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20722)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_20722))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20744))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20744"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20744)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_20744))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20805))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20805"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20805)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_20805))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20828))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20828"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20828)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_20828))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20877))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20877"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20877)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_20877))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20991))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20991"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20991)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_20991))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21014))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "21014"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21014)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_21014))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21072))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "21072"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21072)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_21072))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21095))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "21095"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21095)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_21095))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node21119"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21172))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "21172"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21172)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_21172))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21241))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "21241"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21241)) (slot-value (GD0BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_21241))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21267))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "21267"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21267)) (slot-value (GD0BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_21267))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))))
  this)
(JR.inheritStatics "GD0SpecialAnimationOtherEventGDNodes" "SpecialAnimation")


(JR.classPackage "GD0SpecialAnimationOtherEventGDNodes" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>;;;;objectsGroupsAsString=,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;LayoutOtherEvent name=Title
(defclass GD1SpecialAnimationOtherEventGDNodes (SpecialAnimation)
  ((f_stringUtil :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_gameTickDisplayInfoSingleton :initform nil)
   (f_smallIntegerSingletonFactory :initform nil)
   (f_objectStrings :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_gdObjectsFactory :initform nil)
   (f_imageResources :initform nil)
   (f_resources :initform nil)))

(defvar GD1SpecialAnimationOtherEventGDNodes.jcell_instance :jnone)
(defun GD1SpecialAnimationOtherEventGDNodes.jstatic_instance ()
  (when (eq GD1SpecialAnimationOtherEventGDNodes.jcell_instance :jnone) (setf GD1SpecialAnimationOtherEventGDNodes.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD1SpecialAnimationOtherEventGDNodes.jcell_instance)
(defun (setf GD1SpecialAnimationOtherEventGDNodes.jstatic_instance) (value) (setf GD1SpecialAnimationOtherEventGDNodes.jcell_instance value))

    
(defun GD1SpecialAnimationOtherEventGDNodes.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD1SpecialAnimationOtherEventGDNodes.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD1SpecialAnimationOtherEventGDNodes.jstatic_instance) (GD1SpecialAnimationOtherEventGDNodes.jnew_0))))
        (return-from jreturn (GD1SpecialAnimationOtherEventGDNodes.jstatic_instance)))))

    
(defun GD1SpecialAnimationOtherEventGDNodes.jnew_0 ()
  (let ((this (make-instance 'GD1SpecialAnimationOtherEventGDNodes)))
    (GD1SpecialAnimationOtherEventGDNodes.jinit_0 this)
    this))

(defun GD1SpecialAnimationOtherEventGDNodes.jinit_0 (this)
  (declare (ignorable this))
  (let (_scale _scaleLayout _scaleTouchButtons)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons))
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
    (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD1GDObjectsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_imageResources) (GD1SpecialAnimationImageResources.jm_getInstance_0))
    (setf (slot-value this 'f_resources) (GD1SpecialAnimationGDResources.jm_getInstance_0)) nil)
        (handler-case (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (setf _scale (slot-value (GD1LayoutUtil.jm_getInstance_0) 'f_scale))
            (setf _scaleLayout 1)
            (setf _scaleTouchButtons (jm_getGameScale_3 (GDConfig.jm_getInstance_0) 1.0f0 1.0f0 1.0f0))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22250))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "22250"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22250)) (slot-value (GD1BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_22250))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22387))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "22387"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22387)) (slot-value (GD1BuiltIn1GDNodes.jm_getInstance_0) 'f_NODE_22387))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22424))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "22424"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22424)) (slot-value (GD1BuiltIn0GDNodes.jm_getInstance_0) 'f_NODE_22424))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))))
  this)
(JR.inheritStatics "GD1SpecialAnimationOtherEventGDNodes" "SpecialAnimation")


(JR.classPackage "GD1SpecialAnimationOtherEventGDNodes" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
