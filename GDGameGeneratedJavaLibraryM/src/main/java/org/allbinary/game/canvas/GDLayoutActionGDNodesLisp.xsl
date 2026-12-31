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
<xsl:variable name="node17130" select="number(substring(generate-id($actions[1]),2)) - 65536"/>
<xsl:variable name="node17144" select="number(substring(generate-id($actions[2]),2)) - 65536"/>
<xsl:variable name="node17158" select="number(substring(generate-id($actions[3]),2)) - 65536"/>
<xsl:variable name="node17176" select="number(substring(generate-id($actions[4]),2)) - 65536"/>
<xsl:variable name="node17194" select="number(substring(generate-id($actions[5]),2)) - 65536"/>
<xsl:variable name="node17212" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="node17230" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:variable name="node17248" select="number(substring(generate-id($actions[8]),2)) - 65536"/>
<xsl:variable name="node17266" select="number(substring(generate-id($actions[9]),2)) - 65536"/>
<xsl:variable name="node17284" select="number(substring(generate-id($actions[10]),2)) - 65536"/>
<xsl:variable name="node17302" select="number(substring(generate-id($actions[11]),2)) - 65536"/>
<xsl:variable name="node17320" select="number(substring(generate-id($actions[12]),2)) - 65536"/>
<xsl:variable name="node17338" select="number(substring(generate-id($actions[13]),2)) - 65536"/>
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment7"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;;objectsGroupsAsString=,Enemy,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;LayoutAction name=Phase1
(defclass GD0SpecialAnimationActionGDNodes (SpecialAnimation)
  ((f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_abeClientInformation :initform nil)))

(defvar GD0SpecialAnimationActionGDNodes.jcell_instance :jnone)
(defun GD0SpecialAnimationActionGDNodes.jstatic_instance ()
  (when (eq GD0SpecialAnimationActionGDNodes.jcell_instance :jnone) (setf GD0SpecialAnimationActionGDNodes.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD0SpecialAnimationActionGDNodes.jcell_instance)
(defun (setf GD0SpecialAnimationActionGDNodes.jstatic_instance) (value) (setf GD0SpecialAnimationActionGDNodes.jcell_instance value))

    
(defun GD0SpecialAnimationActionGDNodes.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD0SpecialAnimationActionGDNodes.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD0SpecialAnimationActionGDNodes.jstatic_instance) (GD0SpecialAnimationActionGDNodes.jnew_0))))
        (return-from jreturn (GD0SpecialAnimationActionGDNodes.jstatic_instance)))))

    
(defun GD0SpecialAnimationActionGDNodes.jnew_0 ()
  (let ((this (make-instance 'GD0SpecialAnimationActionGDNodes)))
    (GD0SpecialAnimationActionGDNodes.jinit_0 this)
    this))

(defun GD0SpecialAnimationActionGDNodes.jinit_0 (this)
  (declare (ignorable this))
  (let (_scale _scaleLayout _scaleTouchButtons _globalImageResources)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons _globalImageResources))
    (block jreturn
        (progn (JR.superInit "SpecialAnimation" 1 this (AnimationBehavior.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
    (setf (slot-value this 'f_abeClientInformation) (GDGameSoftwareInfo.jstatic_TEMP_HACK_CLIENT_INFORMATION)) nil)
        (handler-case (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (setf _scale (slot-value (GD0LayoutUtil.jm_getInstance_0) 'f_scale))
            (setf _scaleLayout 1)
            (setf _scaleTouchButtons 1.0f0)
            (setf _globalImageResources (GDGlobalSpecialAnimationImageResources.jm_getInstanceOrCreate_0))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17130"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17144"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17158"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17176"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17194"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17212"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17230"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17248"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17266"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17284"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17302"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17320"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17338"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17421"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17439"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17466"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17484"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17511"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17529"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17556"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17574"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17634))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "17634"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17634)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_17634))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17699))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "17699"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17699)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_17699))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17727))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "17727"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17727)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_17727))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17748))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "17748"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17748)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_17748))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17778))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "17778"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17778)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_17778))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17836"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17864))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "17864"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17864)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_17864))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17885))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "17885"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17885)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_17885))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17915))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "17915"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17915)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_17915))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17933))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "17933"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17933)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_17933))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node18005"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18027))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18027"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18027)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_18027))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18045))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18045"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18045)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_18045))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18067))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18067"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18067)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_18067))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18085))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18085"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18085)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_18085))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18107))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18107"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18107)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_18107))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18132))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18132"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18132)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_18132))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18150))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18150"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18150)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_18150))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18168))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18168"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18168)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_18168))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18264))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18264"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18264)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_18264))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18282))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18282"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18282)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_18282))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18324))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18324"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18324)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_18324))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18338))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18338"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18338)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_18338))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18350))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18350"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18350)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_18350))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18362))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18362"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18362)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_18362))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18402))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18402"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18402)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_18402))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18420))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18420"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18420)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_18420))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18438))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18438"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18438)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_18438))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18506))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18506"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18506)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_18506))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18528))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18528"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18528)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_18528))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node18556"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18574))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18574"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18574)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_18574))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18592))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                (progn
                (JR.throw (JR.newException "RuntimeException" "18592"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18592)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_18592))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18660))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18660"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18660)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_18660))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18682))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18682"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18682)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_18682))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18716))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18716"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18716)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_18716))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18734))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18734"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18734)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_18734))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18752))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18752"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18752)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_18752))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node18820"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18842))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18842"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18842)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_18842))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18860))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18860"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18860)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_18860))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18895))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18895"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18895)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_18895))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18909))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18909"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18909)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_18909))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18993))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18993"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18993)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_18993))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19011))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19011"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19011)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_19011))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19052))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19052"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19052)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_19052))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19095))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19095"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19095)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_19095))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19113))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19113"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19113)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_19113))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19190))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19190"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19190)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_19190))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19259))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19259"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19259)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_19259))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19277))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19277"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19277)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_19277))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19319))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19319"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19319)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_19319))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19337))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19337"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19337)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_19337))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19379))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19379"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19379)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_19379))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19397))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19397"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19397)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_19397))
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19439))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19439"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19439)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_19439))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19457))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19457"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19457)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_19457))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19499))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19499"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19499)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_19499))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19517))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19517"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19517)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_19517))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19578))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19578"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19578)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_19578))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19592))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19592"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19592)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_19592))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19606))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19606"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19606)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_19606))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19620))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19620"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19620)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_19620))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19634))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19634"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19634)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_19634))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19699))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19699"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19699)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_19699))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node19766"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19833))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19833"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19833)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_19833))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19855))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19855"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19855)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_19855))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19948))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19948"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19948)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_19948))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20010))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20010"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20010)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_20010))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20072))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20072"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20072)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_20072))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20094))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20094"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20094)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_20094))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20168))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20168"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20168)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_20168))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20182))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20182"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20182)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_20182))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20196))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20196"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20196)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_20196))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node20214"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20232))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20232"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20232)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_20232))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20282))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                (progn
                (JR.throw (JR.newException "RuntimeException" "20282"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20282)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_20282))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20296))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20296"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20296)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_20296))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node20310"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20328))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20328"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20328)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_20328))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20378))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20378"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20378)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_20378))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20392))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20392"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20392)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_20392))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20406))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20406"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20406)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_20406))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20437))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20437"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20437)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_20437))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20478))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20478"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20478)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_20478))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20525))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20525"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20525)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_20525))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20566))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20566"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20566)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_20566))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20580))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20580"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20580)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_20580))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20627))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20627"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20627)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_20627))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20641))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20641"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20641)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_20641))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20655))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20655"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20655)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_20655))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20673))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20673"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20673)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_20673))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20767))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20767"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20767)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_20767))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20789))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20789"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20789)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_20789))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20810))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20810"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20810)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_20810))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20847))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20847"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20847)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_20847))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20901))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20901"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20901)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_20901))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20915))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20915"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20915)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_20915))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20929))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20929"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20929)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_20929))
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20947))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20947"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20947)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_20947))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20965))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20965"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20965)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_20965))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21037))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "21037"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21037)) (slot-value (GD0Action1GDNodes.jm_getInstance_0) 'f_NODE_21037))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node21053"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21100))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "21100"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21100)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_21100))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21224))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "21224"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21224)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_21224))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21272))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "21272"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21272)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_21272))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21290))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "21290"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21290)) (slot-value (GD0Action0GDNodes.jm_getInstance_0) 'f_NODE_21290))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))))
  this)
(JR.inheritStatics "GD0SpecialAnimationActionGDNodes" "SpecialAnimation")


(JR.classPackage "GD0SpecialAnimationActionGDNodes" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>;;;;objectsGroupsAsString=,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;LayoutAction name=Title
(defclass GD1SpecialAnimationActionGDNodes (SpecialAnimation)
  ((f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_abeClientInformation :initform nil)))

(defvar GD1SpecialAnimationActionGDNodes.jcell_instance :jnone)
(defun GD1SpecialAnimationActionGDNodes.jstatic_instance ()
  (when (eq GD1SpecialAnimationActionGDNodes.jcell_instance :jnone) (setf GD1SpecialAnimationActionGDNodes.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD1SpecialAnimationActionGDNodes.jcell_instance)
(defun (setf GD1SpecialAnimationActionGDNodes.jstatic_instance) (value) (setf GD1SpecialAnimationActionGDNodes.jcell_instance value))

    
(defun GD1SpecialAnimationActionGDNodes.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD1SpecialAnimationActionGDNodes.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD1SpecialAnimationActionGDNodes.jstatic_instance) (GD1SpecialAnimationActionGDNodes.jnew_0))))
        (return-from jreturn (GD1SpecialAnimationActionGDNodes.jstatic_instance)))))

    
(defun GD1SpecialAnimationActionGDNodes.jnew_0 ()
  (let ((this (make-instance 'GD1SpecialAnimationActionGDNodes)))
    (GD1SpecialAnimationActionGDNodes.jinit_0 this)
    this))

(defun GD1SpecialAnimationActionGDNodes.jinit_0 (this)
  (declare (ignorable this))
  (let (_scale _scaleLayout _scaleTouchButtons _globalImageResources)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons _globalImageResources))
    (block jreturn
        (progn (JR.superInit "SpecialAnimation" 1 this (AnimationBehavior.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
    (setf (slot-value this 'f_abeClientInformation) (GDGameSoftwareInfo.jstatic_TEMP_HACK_CLIENT_INFORMATION)) nil)
        (handler-case (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (setf _scale (slot-value (GD1LayoutUtil.jm_getInstance_0) 'f_scale))
            (setf _scaleLayout 1)
            (setf _scaleTouchButtons (jm_getGameScale_3 (GDConfig.jm_getInstance_0) 1.0f0 1.0f0 1.0f0))
            (setf _globalImageResources (GDGlobalSpecialAnimationImageResources.jm_getInstanceOrCreate_0))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22266))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "22266"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22266)) (slot-value (GD1Action1GDNodes.jm_getInstance_0) 'f_NODE_22266))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22284))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "22284"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22284)) (slot-value (GD1Action0GDNodes.jm_getInstance_0) 'f_NODE_22284))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22302))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "22302"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22302)) (slot-value (GD1Action0GDNodes.jm_getInstance_0) 'f_NODE_22302))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22320))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "22320"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22320)) (slot-value (GD1Action0GDNodes.jm_getInstance_0) 'f_NODE_22320))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22338))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "22338"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22338)) (slot-value (GD1Action1GDNodes.jm_getInstance_0) 'f_NODE_22338))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22406))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "22406"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22406)) (slot-value (GD1Action1GDNodes.jm_getInstance_0) 'f_NODE_22406))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22440))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "22440"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22440)) (slot-value (GD1Action0GDNodes.jm_getInstance_0) 'f_NODE_22440))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))))
  this)
(JR.inheritStatics "GD1SpecialAnimationActionGDNodes" "SpecialAnimation")


(JR.classPackage "GD1SpecialAnimationActionGDNodes" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
