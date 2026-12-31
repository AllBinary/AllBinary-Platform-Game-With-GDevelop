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
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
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
<xsl:variable name="node17356" select="number(substring(generate-id($events[3]),2)) - 65536"/>
<xsl:variable name="node17386" select="number(substring(generate-id($events[4]),2)) - 65536"/>
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17596" select="number(substring(generate-id($events[9]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/><xsl:call-template name="fragment31"/><xsl:call-template name="fragment32"/><xsl:call-template name="fragment33"/><xsl:call-template name="fragment34"/><xsl:call-template name="fragment35"/><xsl:call-template name="fragment36"/><xsl:call-template name="fragment37"/><xsl:call-template name="fragment38"/><xsl:call-template name="fragment39"/><xsl:call-template name="fragment40"/><xsl:call-template name="fragment41"/><xsl:call-template name="fragment42"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment43"/><xsl:call-template name="fragment44"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment45"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas.node.builtin

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;selectedNodeIdSet=1
(defclass GD0BuiltIn0GDNodes (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_smallIntegerSingletonFactory :initform nil)
   (f_gameTickDisplayInfoSingleton :initform nil)
   (f_gameGlobalsFactory :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_gdObjectsFactory :initform nil)
   (f_globals :initform nil)
   (f_imageResources :initform nil)
   (f_NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> :initform nil)
   (f_NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> :initform nil)
   (f_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> :initform nil)
   (f_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> :initform nil)
   (f_NODE_17722 :initform nil)
   (f_NODE_17773 :initform nil)
   (f_NODE_17801 :initform nil)
   (f_NODE_17831 :initform nil)
   (f_NODE_17910 :initform nil)
   (f_NODE_18211 :initform nil)
   (f_NODE_18241 :initform nil)
   (f_NODE_18301 :initform nil)
   (f_NODE_18551 :initform nil)
   (f_NODE_18610 :initform nil)
   (f_NODE_18701 :initform nil)
   (f_NODE_18711 :initform nil)
   (f_NODE_18770 :initform nil)
   (f_NODE_18890 :initform nil)
   (f_NODE_18970 :initform nil)
   (f_NODE_19072 :initform nil)
   (f_NODE_19652 :initform nil)
   (f_NODE_19743 :initform nil)
   (f_NODE_19810 :initform nil)
   (f_NODE_19883 :initform nil)
   (f_NODE_20030 :initform nil)
   (f_NODE_20121 :initform nil)
   (f_NODE_20144 :initform nil)
   (f_NODE_20354 :initform nil)
   (f_NODE_20432 :initform nil)
   (f_NODE_20520 :initform nil)
   (f_NODE_20543 :initform nil)
   (f_NODE_20603 :initform nil)
   (f_NODE_20722 :initform nil)
   (f_NODE_20744 :initform nil)
   (f_NODE_20991 :initform nil)
   (f_NODE_21014 :initform nil)
   (f_NODE_21072 :initform nil)
   (f_NODE_21142 :initform nil)
   (f_NODE_21172 :initform nil)
   (f_NODE_21241 :initform nil)))

;BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node17091"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this </xsl:text><xsl:value-of select="$node17091"/><xsl:text>)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>) "Event - nodeId=N82627 - </xsl:text><xsl:value-of select="$node17091"/><xsl:text> position=1 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (return-from jreturn t))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node17114"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this </xsl:text><xsl:value-of select="$node17114"/><xsl:text>)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>) "Event - nodeId=N82650 - </xsl:text><xsl:value-of select="$node17114"/><xsl:text> position=2 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)))
                (progn
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17688)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17831)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17956)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18127)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17688)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17831)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17956)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18127)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>)) _motionGestureEvent _lastMotionGestureInput)
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17688)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17831)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17956)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18127)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17688)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17831)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17956)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18127)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17688)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17831)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17956)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18127)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode" "GDNode")


;BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17461"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this </xsl:text><xsl:value-of select="$node17461"/><xsl:text>)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>) "Event - nodeId=N82997 - </xsl:text><xsl:value-of select="$node17461"/><xsl:text> position=4 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode))
  (declare (ignorable this))
  (let (_gdGameLayerList)
  (declare (ignorable _gdGameLayerList))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_RightGDGameLayerList))
            (jm_processList_1 this _gdGameLayerList)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (return-from jreturn (jm_process_0 this)))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let (_gdGameLayerList)
  (declare (ignorable _gdGameLayerList))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_RightGDGameLayerList))
            (jm_processList_1 this _gdGameLayerList)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processList_1) (defgeneric jm_processList_1 (this p1)))
(defmethod jm_processList_1 ((this GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode) _gdGameLayerList)
  (declare (ignorable this _gdGameLayerList))
  (let (_RightGDGameLayer _index _initialSize)
  (declare (ignorable _RightGDGameLayer _index _initialSize))
    (block jreturn
            (setf _RightGDGameLayer nil)
            (setf _index 0)
            (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                    (block jcontinue
                (setf _initialSize (jm_size_0 _gdGameLayerList))
                (setf _RightGDGameLayer (jm_get_1 _gdGameLayerList _index))
                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 11) _RightGDGameLayer)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                    (progn
                    (setf _index (JR.i32 (- _index 1)))))
                (setf _index (JR.i32 (+ _index 1)))))))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode" "GDNode")


;BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17551"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this </xsl:text><xsl:value-of select="$node17551"/><xsl:text>)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>) "Event - nodeId=N83087 - </xsl:text><xsl:value-of select="$node17551"/><xsl:text> position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode))
  (declare (ignorable this))
  (let (_gdGameLayerList)
  (declare (ignorable _gdGameLayerList))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDGameLayerList))
            (jm_processList_1 this _gdGameLayerList)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (return-from jreturn (jm_process_0 this)))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let (_gdGameLayerList)
  (declare (ignorable _gdGameLayerList))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDGameLayerList))
            (jm_processList_1 this _gdGameLayerList)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processList_1) (defgeneric jm_processList_1 (this p1)))
(defmethod jm_processList_1 ((this GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode) _gdGameLayerList)
  (declare (ignorable this _gdGameLayerList))
  (let (_ShipGDGameLayer _index _initialSize)
  (declare (ignorable _ShipGDGameLayer _index _initialSize))
    (block jreturn
            (setf _ShipGDGameLayer nil)
            (setf _index 0)
            (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                    (block jcontinue
                (setf _initialSize (jm_size_0 _gdGameLayerList))
                (setf _ShipGDGameLayer (jm_get_1 _gdGameLayerList _index))
                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 7) _ShipGDGameLayer)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                    (progn
                    (setf _index (JR.i32 (- _index 1)))))
                (setf _index (JR.i32 (+ _index 1)))))))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode" "GDNode")


;BuiltinCommonInstructions::ForEach - //nodeId=17722 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD17722GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_17722 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD17722GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD17722GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD17722GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD17722GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 17722)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_17722) "Event - nodeId=N83258 - 17722 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD17722GDNode))
  (declare (ignorable this))
  (let (_gdGameLayerList)
  (declare (ignorable _gdGameLayerList))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDGameLayerList))
            (jm_processList_1 this _gdGameLayerList)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD17722GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (return-from jreturn (jm_process_0 this)))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD17722GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let (_gdGameLayerList)
  (declare (ignorable _gdGameLayerList))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDGameLayerList))
            (jm_processList_1 this _gdGameLayerList)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processList_1) (defgeneric jm_processList_1 (this p1)))
(defmethod jm_processList_1 ((this GD0BuiltIn0GDNodes_GD17722GDNode) _gdGameLayerList)
  (declare (ignorable this _gdGameLayerList))
  (let (_BackgroundGDGameLayer _index _initialSize)
  (declare (ignorable _BackgroundGDGameLayer _index _initialSize))
    (block jreturn
            (setf _BackgroundGDGameLayer nil)
            (setf _index 0)
            (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                    (block jcontinue
                (setf _initialSize (jm_size_0 _gdGameLayerList))
                (setf _BackgroundGDGameLayer (jm_get_1 _gdGameLayerList _index))
                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 8) _BackgroundGDGameLayer)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17727)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17748)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                    (progn
                    (setf _index (JR.i32 (- _index 1)))))
                (setf _index (JR.i32 (+ _index 1)))))))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD17722GDNode" "GDNode")


;BuiltinCommonInstructions::ForEach - //nodeId=17773 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD17773GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_17773 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD17773GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD17773GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD17773GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD17773GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 17773)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_17773) "Event - nodeId=N83309 - 17773 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD17773GDNode))
  (declare (ignorable this))
  (let (_gdGameLayerList)
  (declare (ignorable _gdGameLayerList))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BaseGDGameLayerList))
            (jm_processList_1 this _gdGameLayerList)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD17773GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (return-from jreturn (jm_process_0 this)))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD17773GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let (_gdGameLayerList)
  (declare (ignorable _gdGameLayerList))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BaseGDGameLayerList))
            (jm_processList_1 this _gdGameLayerList)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processList_1) (defgeneric jm_processList_1 (this p1)))
(defmethod jm_processList_1 ((this GD0BuiltIn0GDNodes_GD17773GDNode) _gdGameLayerList)
  (declare (ignorable this _gdGameLayerList))
  (let (_BaseGDGameLayer _index _initialSize)
  (declare (ignorable _BaseGDGameLayer _index _initialSize))
    (block jreturn
            (setf _BaseGDGameLayer nil)
            (setf _index 0)
            (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                    (block jcontinue
                (setf _initialSize (jm_size_0 _gdGameLayerList))
                (setf _BaseGDGameLayer (jm_get_1 _gdGameLayerList _index))
                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 19) _BaseGDGameLayer)
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17778)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                    (progn
                    (setf _index (JR.i32 (- _index 1)))))
                (setf _index (JR.i32 (+ _index 1)))))))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD17773GDNode" "GDNode")


;BuiltinCommonInstructions::Comment - //nodeId=17801 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD17801GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD17801GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD17801GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD17801GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD17801GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 17801)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) nil)))
  this)
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD17801GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=17831 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD17831GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_17831 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD17831GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD17831GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD17831GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD17831GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 17831)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_17831) "Event - nodeId=N83367 - 17831 position=12 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD17831GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17859)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17910)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn0GDNodes_GD17831GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>)) _index3)
            (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17859)) _index3)
            (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17910)) _index3)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD17831GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>)) _motionGestureEvent _lastMotionGestureInput)
            (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17859)) _motionGestureEvent _lastMotionGestureInput)
            (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17910)) _motionGestureEvent _lastMotionGestureInput)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD17831GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>)) _gameLayerArray)
            (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17859)) _gameLayerArray)
            (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17910)) _gameLayerArray)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn0GDNodes_GD17831GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>)))
            (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17859)))
            (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17910)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD17831GDNode" "GDNode")


;BuiltinCommonInstructions::ForEach - //nodeId=17910 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD17910GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_17910 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD17910GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD17910GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD17910GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD17910GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 17910)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_17910) "Event - nodeId=N83446 - 17910 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD17910GDNode))
  (declare (ignorable this))
  (let (_gdGameLayerList)
  (declare (ignorable _gdGameLayerList))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BaseGDGameLayerList))
            (jm_processList_1 this _gdGameLayerList)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD17910GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (return-from jreturn (jm_process_0 this)))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD17910GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let (_gdGameLayerList)
  (declare (ignorable _gdGameLayerList))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BaseGDGameLayerList))
            (jm_processList_1 this _gdGameLayerList)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processList_1) (defgeneric jm_processList_1 (this p1)))
(defmethod jm_processList_1 ((this GD0BuiltIn0GDNodes_GD17910GDNode) _gdGameLayerList)
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>  (declare (ignorable this _gdGameLayerList))
  (let (_BaseGDGameLayer _index _initialSize)
  (declare (ignorable _BaseGDGameLayer _index _initialSize))
    (block jreturn
            (setf _BaseGDGameLayer nil)
            (setf _index 0)
            (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                    (block jcontinue
                (setf _initialSize (jm_size_0 _gdGameLayerList))
                (setf _BaseGDGameLayer (jm_get_1 _gdGameLayerList _index))
                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 19) _BaseGDGameLayer)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17915)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17933)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                    (progn
                    (setf _index (JR.i32 (- _index 1)))))
                (setf _index (JR.i32 (+ _index 1)))))))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD17910GDNode" "GDNode")


;BuiltinCommonInstructions::Comment - //nodeId=18211 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD18211GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD18211GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD18211GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD18211GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD18211GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 18211)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) nil)))
  this)
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD18211GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=18241 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD18241GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_18241 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD18241GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD18241GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD18241GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD18241GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 18241)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_18241) "Event - nodeId=N83777 - 18241 position=5 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD18241GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18246)))
                (progn
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18264)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18282)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn0GDNodes_GD18241GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18246)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18264)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18282)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD18241GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18246)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18264)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18282)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD18241GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18246)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18264)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18282)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn0GDNodes_GD18241GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18246)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18264)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18282)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD18241GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=18301 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD18301GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_18301 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD18301GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD18301GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD18301GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD18301GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 18301)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_18301) "Event - nodeId=N83837 - 18301 position=6 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD18301GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18306)))
                (progn
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18324)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18338)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18350)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18362)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn0GDNodes_GD18301GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18306)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18324)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18338)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18350)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18362)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD18301GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18306)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18324)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18338)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18350)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18362)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD18301GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18306)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18324)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18338)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18350)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18362)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn0GDNodes_GD18301GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18306)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18324)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18338)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18350)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18362)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD18301GDNode" "GDNode")


;BuiltinCommonInstructions::ForEach - //nodeId=18551 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD18551GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_18551 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD18551GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD18551GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD18551GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD18551GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 18551)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_18551) "Event - nodeId=N84087 - 18551 position=2 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD18551GDNode))
  (declare (ignorable this))
  (let (_gdGameLayerList)
  (declare (ignorable _gdGameLayerList))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_Invader2GDGameLayerList))
            (jm_processList_1 this _gdGameLayerList)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD18551GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (return-from jreturn (jm_process_0 this)))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD18551GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let (_gdGameLayerList)
  (declare (ignorable _gdGameLayerList))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_Invader2GDGameLayerList))
            (jm_processList_1 this _gdGameLayerList)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processList_1) (defgeneric jm_processList_1 (this p1)))
(defmethod jm_processList_1 ((this GD0BuiltIn0GDNodes_GD18551GDNode) _gdGameLayerList)
  (declare (ignorable this _gdGameLayerList))
  (let (_Invader2GDGameLayer _index _initialSize)
  (declare (ignorable _Invader2GDGameLayer _index _initialSize))
    (block jreturn
            (setf _Invader2GDGameLayer nil)
            (setf _index 0)
            (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                    (block jcontinue
                (setf _initialSize (jm_size_0 _gdGameLayerList))
                (setf _Invader2GDGameLayer (jm_get_1 _gdGameLayerList _index))
                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 5) _Invader2GDGameLayer)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18574)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18592)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18610)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18701)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                    (progn
                    (setf _index (JR.i32 (- _index 1)))))
                (setf _index (JR.i32 (+ _index 1)))))))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD18551GDNode" "GDNode")
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>

;BuiltinCommonInstructions::Standard - //nodeId=18610 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD18610GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_18610 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD18610GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD18610GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD18610GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD18610GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 18610)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_18610) "Event - nodeId=N84146 - 18610 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD18610GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18615)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn0GDNodes_GD18610GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18615)) _index3)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD18610GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18615)) _motionGestureEvent _lastMotionGestureInput)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD18610GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18615)) _gameLayerArray)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn0GDNodes_GD18610GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18615)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD18610GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=18701 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD18701GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_18701 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD18701GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD18701GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD18701GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD18701GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 18701)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_18701) "Event - nodeId=N84237 - 18701 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD18701GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn0GDNodes_GD18701GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD18701GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD18701GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn0GDNodes_GD18701GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD18701GDNode" "GDNode")


;BuiltinCommonInstructions::ForEach - //nodeId=18711 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD18711GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_18711 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD18711GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD18711GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD18711GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD18711GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 18711)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_18711) "Event - nodeId=N84247 - 18711 position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD18711GDNode))
  (declare (ignorable this))
  (let (_gdGameLayerList)
  (declare (ignorable _gdGameLayerList))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_Invader3GDGameLayerList))
            (jm_processList_1 this _gdGameLayerList)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD18711GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (return-from jreturn (jm_process_0 this)))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD18711GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let (_gdGameLayerList)
  (declare (ignorable _gdGameLayerList))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_Invader3GDGameLayerList))
            (jm_processList_1 this _gdGameLayerList)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processList_1) (defgeneric jm_processList_1 (this p1)))
(defmethod jm_processList_1 ((this GD0BuiltIn0GDNodes_GD18711GDNode) _gdGameLayerList)
  (declare (ignorable this _gdGameLayerList))
  (let (_Invader3GDGameLayer _index _initialSize)
  (declare (ignorable _Invader3GDGameLayer _index _initialSize))
    (block jreturn
            (setf _Invader3GDGameLayer nil)
            (setf _index 0)
            (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                    (block jcontinue
                (setf _initialSize (jm_size_0 _gdGameLayerList))
                (setf _Invader3GDGameLayer (jm_get_1 _gdGameLayerList _index))
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 6) _Invader3GDGameLayer)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18716)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18734)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18752)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18770)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                    (progn
                    (setf _index (JR.i32 (- _index 1)))))
                (setf _index (JR.i32 (+ _index 1)))))))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD18711GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=18770 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD18770GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_18770 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD18770GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD18770GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD18770GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD18770GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 18770)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_18770) "Event - nodeId=N84306 - 18770 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD18770GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18775)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn0GDNodes_GD18770GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18775)) _index3)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD18770GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18775)) _motionGestureEvent _lastMotionGestureInput)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD18770GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18775)) _gameLayerArray)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn0GDNodes_GD18770GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18775)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD18770GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=18890 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD18890GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_18890 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD18890GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD18890GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD18890GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD18890GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 18890)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_18890) "Event - nodeId=N84426 - 18890 position=4 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD18890GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18895)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18909)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn0GDNodes_GD18890GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18895)) _index3)
            (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18909)) _index3)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD18890GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18895)) _motionGestureEvent _lastMotionGestureInput)
            (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18909)) _motionGestureEvent _lastMotionGestureInput)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD18890GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18895)) _gameLayerArray)
            (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18909)) _gameLayerArray)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn0GDNodes_GD18890GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18895)))
            (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18909)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD18890GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=18970 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD18970GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_18970 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD18970GDNode.jnew_0 ()
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD18970GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD18970GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD18970GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 18970)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_18970) "Event - nodeId=N84506 - 18970 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD18970GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18975)))
                (progn
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18993)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19011)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19029)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn0GDNodes_GD18970GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18975)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18993)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19011)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19029)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD18970GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18975)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18993)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19011)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19029)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD18970GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18975)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18993)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19011)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19029)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn0GDNodes_GD18970GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18975)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18993)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19011)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19029)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD18970GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=19072 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD19072GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_19072 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD19072GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD19072GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD19072GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD19072GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 19072)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_19072) "Event - nodeId=N84608 - 19072 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD19072GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19077)))
                (progn
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19095)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19113)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn0GDNodes_GD19072GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19077)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19095)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19113)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD19072GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19077)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19095)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19113)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD19072GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19077)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19095)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19113)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn0GDNodes_GD19072GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19077)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19095)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19113)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD19072GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=19652 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD19652GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_19652 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD19652GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD19652GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD19652GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD19652GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 19652)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_19652) "Event - nodeId=N85188 - 19652 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD19652GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn0GDNodes_GD19652GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD19652GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19657)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19676)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD19652GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19657)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19676)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn0GDNodes_GD19652GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19657)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19676)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD19652GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=19743 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD19743GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_19743 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD19743GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD19743GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD19743GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD19743GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 19743)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_19743) "Event - nodeId=N85279 - 19743 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD19743GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19748)))
                (progn
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn0GDNodes_GD19743GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19748)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD19743GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19748)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD19743GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19748)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>)) _gameLayerArray)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn0GDNodes_GD19743GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19748)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD19743GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=19810 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD19810GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_19810 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD19810GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD19810GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD19810GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD19810GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 19810)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_19810) "Event - nodeId=N85346 - 19810 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD19810GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19815)))
                (progn
                (jm_processCreate_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19833)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19855)))
                (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19833)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn0GDNodes_GD19810GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19815)) _index3)
                (progn
                (jm_processCreate_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19833)))
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19855)) _index3)
                (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19833)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD19810GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19815)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processCreate_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19833)))
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19855)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19833)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD19810GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19815)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19833)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19855)) _gameLayerArray)
                (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19833)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn0GDNodes_GD19810GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19815)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19855)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19833)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD19810GDNode" "GDNode")


;BuiltinCommonInstructions::Group - //nodeId=19883 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD19883GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_19883 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD19883GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD19883GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD19883GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD19883GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 19883)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_19883) "Event - nodeId=N85419 - 19883 position=16 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD19883GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn0GDNodes_GD19883GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD19883GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD19883GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn0GDNodes_GD19883GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (return-from jreturn t))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD19883GDNode" "GDNode")
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>

;BuiltinCommonInstructions::Standard - //nodeId=20030 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD20030GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_20030 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD20030GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD20030GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD20030GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD20030GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 20030)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_20030) "Event - nodeId=N85566 - 20030 position=19 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD20030GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn0GDNodes_GD20030GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD20030GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20035)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20049)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD20030GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20035)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20049)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn0GDNodes_GD20030GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20035)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20049)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD20030GDNode" "GDNode")


;BuiltinCommonInstructions::Group - //nodeId=20121 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD20121GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_20121 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD20121GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD20121GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD20121GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD20121GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 20121)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_20121) "Event - nodeId=N85657 - 20121 position=20 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD20121GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn0GDNodes_GD20121GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD20121GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD20121GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn0GDNodes_GD20121GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (return-from jreturn t))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD20121GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=20144 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD20144GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_20144 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD20144GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD20144GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD20144GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD20144GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 20144)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_20144) "Event - nodeId=N85680 - 20144 position=21 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD20144GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20149)))
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20168)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20182)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20196)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20232)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn0GDNodes_GD20144GDNode) _index3)
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20149)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20168)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20182)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20196)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20232)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD20144GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20149)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20168)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20182)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20196)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20232)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD20144GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20149)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20168)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20182)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20196)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20232)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn0GDNodes_GD20144GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20149)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20168)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20182)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20196)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20232)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD20144GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=20354 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD20354GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_20354 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD20354GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD20354GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD20354GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD20354GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 20354)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_20354) "Event - nodeId=N85890 - 20354 position=23 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD20354GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20359)))
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20378)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20392)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20406)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn0GDNodes_GD20354GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20359)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20378)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20392)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20406)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD20354GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20359)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20378)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20392)) _motionGestureEvent _lastMotionGestureInput)
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20406)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD20354GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20359)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20378)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20392)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20406)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn0GDNodes_GD20354GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20359)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20378)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20392)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20406)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD20354GDNode" "GDNode")


;BuiltinCommonInstructions::ForEach - //nodeId=20432 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD20432GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_20432 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD20432GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD20432GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD20432GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD20432GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 20432)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_20432) "Event - nodeId=N85968 - 20432 position=24 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD20432GDNode))
  (declare (ignorable this))
  (let (_gdGameLayerList)
  (declare (ignorable _gdGameLayerList))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BulletGDGameLayerList))
            (jm_processList_1 this _gdGameLayerList)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD20432GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (return-from jreturn (jm_process_0 this)))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD20432GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let (_gdGameLayerList)
  (declare (ignorable _gdGameLayerList))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BulletGDGameLayerList))
            (jm_processList_1 this _gdGameLayerList)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processList_1) (defgeneric jm_processList_1 (this p1)))
(defmethod jm_processList_1 ((this GD0BuiltIn0GDNodes_GD20432GDNode) _gdGameLayerList)
  (declare (ignorable this _gdGameLayerList))
  (let (_BulletGDGameLayer _index _initialSize)
  (declare (ignorable _BulletGDGameLayer _index _initialSize))
    (block jreturn
            (setf _BulletGDGameLayer nil)
            (setf _index 0)
            (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                    (block jcontinue
                (setf _initialSize (jm_size_0 _gdGameLayerList))
                (setf _BulletGDGameLayer (jm_get_1 _gdGameLayerList _index))
                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 9) _BulletGDGameLayer)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20437)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20455)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                    (progn
                    (setf _index (JR.i32 (- _index 1)))))
                (setf _index (JR.i32 (+ _index 1)))))))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD20432GDNode" "GDNode")


;BuiltinCommonInstructions::ForEach - //nodeId=20520 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD20520GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_20520 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD20520GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD20520GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD20520GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD20520GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 20520)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_20520) "Event - nodeId=N86056 - 20520 position=26 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD20520GDNode))
  (declare (ignorable this))
  (let (_gdGameLayerList)
  (declare (ignorable _gdGameLayerList))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BombGDGameLayerList))
            (jm_processList_1 this _gdGameLayerList)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD20520GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (return-from jreturn (jm_process_0 this)))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD20520GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let (_gdGameLayerList)
  (declare (ignorable _gdGameLayerList))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BombGDGameLayerList))
            (jm_processList_1 this _gdGameLayerList)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processList_1) (defgeneric jm_processList_1 (this p1)))
(defmethod jm_processList_1 ((this GD0BuiltIn0GDNodes_GD20520GDNode) _gdGameLayerList)
  (declare (ignorable this _gdGameLayerList))
  (let (_BombGDGameLayer _index _initialSize)
  (declare (ignorable _BombGDGameLayer _index _initialSize))
    (block jreturn
            (setf _BombGDGameLayer nil)
            (setf _index 0)
            (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                    (block jcontinue
                (setf _initialSize (jm_size_0 _gdGameLayerList))
                (setf _BombGDGameLayer (jm_get_1 _gdGameLayerList _index))
                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 16) _BombGDGameLayer)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20525)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20543)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                    (progn
                    (setf _index (JR.i32 (- _index 1)))))
                (setf _index (JR.i32 (+ _index 1)))))))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD20520GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=20543 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD20543GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_20543 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD20543GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD20543GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD20543GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD20543GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 20543)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_20543) "Event - nodeId=N86079 - 20543 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD20543GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20548)))
                (progn
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20566)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20580)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn0GDNodes_GD20543GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20548)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20566)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20580)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD20543GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20548)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20566)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20580)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD20543GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20548)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20566)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20580)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn0GDNodes_GD20543GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20548)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20566)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20580)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD20543GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=20603 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD20603GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_20603 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD20603GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD20603GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD20603GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD20603GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 20603)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_20603) "Event - nodeId=N86139 - 20603 position=27 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD20603GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20608)))
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20627)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20641)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20655)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20673)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn0GDNodes_GD20603GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20608)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20627)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20641)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20655)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20673)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD20603GDNode) _motionGestureEvent _lastMotionGestureInput)
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20608)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20627)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20641)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20655)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20673)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD20603GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20608)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20627)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20641)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20655)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20673)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn0GDNodes_GD20603GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20608)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20627)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20641)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20655)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20673)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD20603GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=20722 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD20722GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_20722 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD20722GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD20722GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD20722GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD20722GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 20722)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_20722) "Event - nodeId=N86258 - 20722 position=29 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD20722GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20727)))
                (progn
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20744)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn0GDNodes_GD20722GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20727)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20744)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD20722GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20727)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20744)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD20722GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20727)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20744)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn0GDNodes_GD20722GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20727)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20744)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD20722GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=20744 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD20744GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_20744 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD20744GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD20744GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD20744GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD20744GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 20744)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_20744) "Event - nodeId=N86280 - 20744 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD20744GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20749)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>                (progn
                (jm_processCreate_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20767)))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20789)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20767)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn0GDNodes_GD20744GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20749)) _index3)
                (progn
                (jm_processCreate_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20767)))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20789)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20767)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD20744GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20749)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processCreate_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20767)))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20789)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20767)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD20744GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20749)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20767)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20789)) _gameLayerArray)
                (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20767)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn0GDNodes_GD20744GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20749)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20789)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20767)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD20744GDNode" "GDNode")


;BuiltinCommonInstructions::Group - //nodeId=20991 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD20991GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_20991 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD20991GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD20991GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD20991GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD20991GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 20991)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_20991) "Event - nodeId=N86527 - 20991 position=32 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD20991GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn0GDNodes_GD20991GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD20991GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD20991GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn0GDNodes_GD20991GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (return-from jreturn t))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD20991GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=21014 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD21014GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_21014 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD21014GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD21014GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD21014GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD21014GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 21014)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_21014) "Event - nodeId=N86550 - 21014 position=33 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD21014GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21019)))
                (progn
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21037)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn0GDNodes_GD21014GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21019)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21037)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD21014GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21019)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21037)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD21014GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21019)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21037)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn0GDNodes_GD21014GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21019)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21037)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD21014GDNode" "GDNode")


;BuiltinCommonInstructions::Group - //nodeId=21072 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD21072GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_21072 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD21072GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD21072GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD21072GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD21072GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 21072)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_21072) "Event - nodeId=N86608 - 21072 position=34 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD21072GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn0GDNodes_GD21072GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD21072GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD21072GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn0GDNodes_GD21072GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (return-from jreturn t))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD21072GDNode" "GDNode")


;BuiltinCommonInstructions::Comment - //nodeId=21142 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD21142GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD21142GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD21142GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD21142GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD21142GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 21142)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) nil)))
  this)
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD21142GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=21172 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD21172GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_21172 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD21172GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD21172GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD21172GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD21172GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 21172)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_21172) "Event - nodeId=N86708 - 21172 position=38 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn0GDNodes_GD21172GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21177)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn0GDNodes_GD21172GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21177)) _index3)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn0GDNodes_GD21172GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21177)) _motionGestureEvent _lastMotionGestureInput)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn0GDNodes_GD21172GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21177)) _gameLayerArray)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn0GDNodes_GD21172GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21177)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD21172GDNode" "GDNode")


;BuiltinCommonInstructions::Group - //nodeId=21241 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn0GDNodes_GD21241GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_21241 :initform nil)))

        
(defun GD0BuiltIn0GDNodes_GD21241GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes_GD21241GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn0GDNodes_GD21241GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes_GD21241GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 21241)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_21241) "Event - nodeId=N86777 - 21241 position=39 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=true") nil)))
  this)
(JR.inheritStatics "GD0BuiltIn0GDNodes_GD21241GDNode" "GDNode")


(defvar GD0BuiltIn0GDNodes.jcell_instance :jnone)
(defun GD0BuiltIn0GDNodes.jstatic_instance ()
  (when (eq GD0BuiltIn0GDNodes.jcell_instance :jnone) (setf GD0BuiltIn0GDNodes.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD0BuiltIn0GDNodes.jcell_instance)
(defun (setf GD0BuiltIn0GDNodes.jstatic_instance) (value) (setf GD0BuiltIn0GDNodes.jcell_instance value))

    
(defun GD0BuiltIn0GDNodes.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD0BuiltIn0GDNodes.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD0BuiltIn0GDNodes.jstatic_instance) (GD0BuiltIn0GDNodes.jnew_0))))
        (return-from jreturn (GD0BuiltIn0GDNodes.jstatic_instance)))))

    
(defun GD0BuiltIn0GDNodes.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn0GDNodes)))
    (GD0BuiltIn0GDNodes.jinit_0 this)
    this))

(defun GD0BuiltIn0GDNodes.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_smallIntegerSingletonFactory) (SmallIntegerSingletonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickDisplayInfoSingleton) (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobalsFactory) (GameGlobalsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD0GDObjectsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_imageResources) (GD0SpecialAnimationImageResources.jm_getInstance_0))
    (setf (slot-value this 'f_NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_17722) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD17722GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_17773) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD17773GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_17801) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD17801GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_17831) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD17831GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_17910) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD17910GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_18211) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD18211GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_18241) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD18241GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_18301) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD18301GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_18551) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD18551GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_18610) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD18610GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_18701) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD18701GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_18711) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD18711GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_18770) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD18770GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_18890) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD18890GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_18970) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD18970GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_19072) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD19072GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_19652) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD19652GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_19743) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD19743GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_19810) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD19810GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_19883) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD19883GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_20030) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD20030GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_20121) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD20121GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_20144) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD20144GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_20354) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD20354GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_20432) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD20432GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_20520) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD20520GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_20543) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD20543GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_20603) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD20603GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_20722) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD20722GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_20744) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD20744GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_20991) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD20991GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_21014) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD21014GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_21072) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD21072GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_21142) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD21142GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_21172) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD21172GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_21241) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn0GDNodes_GD21241GDNode.jnew_0)))
  (let ()
    (block jreturn nil))
  this)


(JR.classPackage "GD0BuiltIn0GDNodes" "org.allbinary.game.canvas.node.builtin")

</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas.node.builtin

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;selectedNodeIdSet=7
(defclass GD0BuiltIn1GDNodes (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_smallIntegerSingletonFactory :initform nil)
   (f_gameTickDisplayInfoSingleton :initform nil)
   (f_gameGlobalsFactory :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_gdObjectsFactory :initform nil)
   (f_globals :initform nil)
   (f_imageResources :initform nil)
   (f_NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text> :initform nil)
   (f_NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text> :initform nil)
   (f_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> :initform nil)
   (f_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> :initform nil)
   (f_NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text> :initform nil)
   (f_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> :initform nil)
   (f_NODE_17658 :initform nil)
   (f_NODE_17688 :initform nil)
   (f_NODE_17859 :initform nil)
   (f_NODE_17956 :initform nil)
   (f_NODE_17979 :initform nil)
   (f_NODE_18127 :initform nil)
   (f_NODE_18188 :initform nil)
   (f_NODE_18375 :initform nil)
   (f_NODE_18397 :initform nil)
   (f_NODE_18456 :initform nil)
   (f_NODE_18935 :initform nil)
   (f_NODE_18965 :initform nil)
   (f_NODE_19029 :initform nil)
   (f_NODE_19136 :initform nil)
   (f_NODE_19166 :initform nil)
   (f_NODE_19206 :initform nil)
   (f_NODE_19236 :initform nil)
   (f_NODE_19296 :initform nil)
   (f_NODE_19356 :initform nil)
   (f_NODE_19416 :initform nil)
   (f_NODE_19476 :initform nil)
   (f_NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> :initform nil)
   (f_NODE_19559 :initform nil)
   (f_NODE_19676 :initform nil)
   (f_NODE_19719 :initform nil)
   (f_NODE_19786 :initform nil)
   (f_NODE_19906 :initform nil)
   (f_NODE_19925 :initform nil)
   (f_NODE_19968 :initform nil)
   (f_NODE_19987 :initform nil)
   (f_NODE_20049 :initform nil)
   (f_NODE_20258 :initform nil)
   (f_NODE_20455 :initform nil)
   (f_NODE_20497 :initform nil)
   (f_NODE_20699 :initform nil)
   (f_NODE_20805 :initform nil)
   (f_NODE_20828 :initform nil)
   (f_NODE_20877 :initform nil)
   (f_NODE_21095 :initform nil)
   (f_NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> :initform nil)
   (f_NODE_21267 :initform nil)))

;BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17356"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this </xsl:text><xsl:value-of select="$node17356"/><xsl:text>)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) nil)))
  this)
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode" "GDNode")


;BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17386"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this </xsl:text><xsl:value-of select="$node17386"/><xsl:text>)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) nil)))
  this)
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode" "GDNode")


;BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17416"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this </xsl:text><xsl:value-of select="$node17416"/><xsl:text>)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>) "Event - nodeId=N82952 - </xsl:text><xsl:value-of select="$node17416"/><xsl:text> position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode))
  (declare (ignorable this))
  (let (_gdGameLayerList)
  (declare (ignorable _gdGameLayerList))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_LeftGDGameLayerList))
            (jm_processList_1 this _gdGameLayerList)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (return-from jreturn (jm_process_0 this)))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let (_gdGameLayerList)
  (declare (ignorable _gdGameLayerList))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_LeftGDGameLayerList))
            (jm_processList_1 this _gdGameLayerList)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processList_1) (defgeneric jm_processList_1 (this p1)))
(defmethod jm_processList_1 ((this GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode) _gdGameLayerList)
  (declare (ignorable this _gdGameLayerList))
  (let (_LeftGDGameLayer _index _initialSize)
  (declare (ignorable _LeftGDGameLayer _index _initialSize))
    (block jreturn
            (setf _LeftGDGameLayer nil)
            (setf _index 0)
            (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                    (block jcontinue
                (setf _initialSize (jm_size_0 _gdGameLayerList))
                (setf _LeftGDGameLayer (jm_get_1 _gdGameLayerList _index))
                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 10) _LeftGDGameLayer)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>                    (progn
                    (setf _index (JR.i32 (- _index 1)))))
                (setf _index (JR.i32 (+ _index 1)))))))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode" "GDNode")


;BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17506"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this </xsl:text><xsl:value-of select="$node17506"/><xsl:text>)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>) "Event - nodeId=N83042 - </xsl:text><xsl:value-of select="$node17506"/><xsl:text> position=5 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode))
  (declare (ignorable this))
  (let (_gdGameLayerList)
  (declare (ignorable _gdGameLayerList))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_FireGDGameLayerList))
            (jm_processList_1 this _gdGameLayerList)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (return-from jreturn (jm_process_0 this)))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let (_gdGameLayerList)
  (declare (ignorable _gdGameLayerList))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_FireGDGameLayerList))
            (jm_processList_1 this _gdGameLayerList)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processList_1) (defgeneric jm_processList_1 (this p1)))
(defmethod jm_processList_1 ((this GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode) _gdGameLayerList)
  (declare (ignorable this _gdGameLayerList))
  (let (_FireGDGameLayer _index _initialSize)
  (declare (ignorable _FireGDGameLayer _index _initialSize))
    (block jreturn
            (setf _FireGDGameLayer nil)
            (setf _index 0)
            (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                    (block jcontinue
                (setf _initialSize (jm_size_0 _gdGameLayerList))
                (setf _FireGDGameLayer (jm_get_1 _gdGameLayerList _index))
                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 12) _FireGDGameLayer)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                    (progn
                    (setf _index (JR.i32 (- _index 1)))))
                (setf _index (JR.i32 (+ _index 1)))))))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode" "GDNode")


;BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17596"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this </xsl:text><xsl:value-of select="$node17596"/><xsl:text>)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) nil)))
  this)
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node17626"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this </xsl:text><xsl:value-of select="$node17626"/><xsl:text>)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>) "Event - nodeId=N83162 - </xsl:text><xsl:value-of select="$node17626"/><xsl:text> position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true") nil)))
  this)
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode" "GDNode")


;BuiltinCommonInstructions::Comment - //nodeId=17658 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD17658GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD17658GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD17658GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD17658GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD17658GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 17658)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) nil)))
  this)
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD17658GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=17688 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD17688GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_17688 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD17688GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD17688GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD17688GDNode.jinit_0 this)
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>    this))

(defun GD0BuiltIn1GDNodes_GD17688GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 17688)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_17688) "Event - nodeId=N83224 - 17688 position=10 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true") nil)))
  this)
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD17688GDNode" "GDNode")


;BuiltinCommonInstructions::ForEach - //nodeId=17859 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD17859GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_17859 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD17859GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD17859GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD17859GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD17859GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 17859)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_17859) "Event - nodeId=N83395 - 17859 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD17859GDNode))
  (declare (ignorable this))
  (let (_gdGameLayerList)
  (declare (ignorable _gdGameLayerList))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDGameLayerList))
            (jm_processList_1 this _gdGameLayerList)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD17859GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (return-from jreturn (jm_process_0 this)))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD17859GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let (_gdGameLayerList)
  (declare (ignorable _gdGameLayerList))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDGameLayerList))
            (jm_processList_1 this _gdGameLayerList)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processList_1) (defgeneric jm_processList_1 (this p1)))
(defmethod jm_processList_1 ((this GD0BuiltIn1GDNodes_GD17859GDNode) _gdGameLayerList)
  (declare (ignorable this _gdGameLayerList))
  (let (_BackgroundGDGameLayer _index _initialSize)
  (declare (ignorable _BackgroundGDGameLayer _index _initialSize))
    (block jreturn
            (setf _BackgroundGDGameLayer nil)
            (setf _index 0)
            (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                    (block jcontinue
                (setf _initialSize (jm_size_0 _gdGameLayerList))
                (setf _BackgroundGDGameLayer (jm_get_1 _gdGameLayerList _index))
                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 8) _BackgroundGDGameLayer)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17864)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17885)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                    (progn
                    (setf _index (JR.i32 (- _index 1)))))
                (setf _index (JR.i32 (+ _index 1)))))))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD17859GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=17956 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD17956GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_17956 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD17956GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD17956GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD17956GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD17956GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 17956)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_17956) "Event - nodeId=N83492 - 17956 position=13 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD17956GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17961)))
                (progn
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17979)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD17956GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17961)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17979)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD17956GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17961)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17979)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD17956GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17961)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17979)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD17956GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17961)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17979)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD17956GDNode" "GDNode")


;BuiltinCommonInstructions::While - //nodeId=17979 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD17979GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_gdStrings :initform nil)
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>   (f_EVENT_AS_STRING_17979 :initform nil)
   (f_iterationTotal :initform 0)))

        
(defun GD0BuiltIn1GDNodes_GD17979GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD17979GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD17979GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD17979GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 17979)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdStrings) (GDStrings.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_17979) "Event - nodeId=N83515 - 17979 position=1 totalRecursions=2 type=BuiltinCommonInstructions::While disable=")
         nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD17979GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (setf (JR.lexicalField this 'f_iterationTotal) 0)
            (block jbreak (loop while (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17981))) do
                    (block jcontinue
                (setf (JR.lexicalField this 'f_iterationTotal) (JR.i64 (+ (JR.lexicalField this 'f_iterationTotal) 1)))
                (if (= (rem (JR.lexicalField this 'f_iterationTotal) 10000) 0)
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.lexicalField this 'f_EVENT_AS_STRING_17979) (slot-value (JR.lexicalField this 'f_gdStrings) 'f_LONG_RUNNING_WHILE_LOOP)) (JR.str (JR.lexicalField this 'f_iterationTotal))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))))
                (jm_processCreate_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18027)))
                (jm_processCreate_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18045)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18067)))
                (jm_processCreate_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18085)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18107)))
                (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>)))
                (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18045)))
                (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18085))))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD17979GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (setf (JR.lexicalField this 'f_iterationTotal) 0)
            (block jbreak (loop while (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17981)) _index3) do
                    (block jcontinue
                (setf (JR.lexicalField this 'f_iterationTotal) (JR.i64 (+ (JR.lexicalField this 'f_iterationTotal) 1)))
                (if (= (rem (JR.lexicalField this 'f_iterationTotal) 10000) 0)
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.lexicalField this 'f_EVENT_AS_STRING_17979) (slot-value (JR.lexicalField this 'f_gdStrings) 'f_LONG_RUNNING_WHILE_LOOP)) (JR.str (JR.lexicalField this 'f_iterationTotal))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))))
                (jm_processCreate_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>)))
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18027)) _index3)
                (jm_processCreate_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18045)))
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18067)) _index3)
                (jm_processCreate_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18085)))
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18107)) _index3)
                (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>)))
                (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18045)))
                (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18085))))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD17979GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (setf (JR.lexicalField this 'f_iterationTotal) 0)
            (block jbreak (loop while (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17981)) _motionGestureEvent _lastMotionGestureInput) do
                    (block jcontinue
                (setf (JR.lexicalField this 'f_iterationTotal) (JR.i64 (+ (JR.lexicalField this 'f_iterationTotal) 1)))
                (if (= (rem (JR.lexicalField this 'f_iterationTotal) 10000) 0)
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.lexicalField this 'f_EVENT_AS_STRING_17979) (slot-value (JR.lexicalField this 'f_gdStrings) 'f_LONG_RUNNING_WHILE_LOOP)) (JR.str (JR.lexicalField this 'f_iterationTotal))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))))
                (jm_processCreate_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>)))
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18027)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processCreate_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18045)))
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18067)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processCreate_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18085)))
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18107)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>)))
                (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18045)))
                (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18085))))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD17979GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (setf (JR.lexicalField this 'f_iterationTotal) 0)
            (block jbreak (loop while (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17981)) _gameLayerArray) do
                    (block jcontinue
                (setf (JR.lexicalField this 'f_iterationTotal) (JR.i64 (+ (JR.lexicalField this 'f_iterationTotal) 1)))
                (if (= (rem (JR.lexicalField this 'f_iterationTotal) 10000) 0)
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.lexicalField this 'f_EVENT_AS_STRING_17979) (slot-value (JR.lexicalField this 'f_gdStrings) 'f_LONG_RUNNING_WHILE_LOOP)) (JR.str (JR.lexicalField this 'f_iterationTotal))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18027)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18045)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18067)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18085)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18107)) _gameLayerArray)
                (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>)))
                (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18045)))
                (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18085))))))
            (return-from jreturn t))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD17979GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=18127 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD18127GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_18127 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD18127GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD18127GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD18127GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD18127GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 18127)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_18127) "Event - nodeId=N83663 - 18127 position=14 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD18127GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18132)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18150)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18168)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD18127GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18132)) _index3)
            (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18150)) _index3)
            (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18168)) _index3)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD18127GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18132)) _motionGestureEvent _lastMotionGestureInput)
            (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18150)) _motionGestureEvent _lastMotionGestureInput)
            (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18168)) _motionGestureEvent _lastMotionGestureInput)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD18127GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18132)) _gameLayerArray)
            (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18150)) _gameLayerArray)
            (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18168)) _gameLayerArray)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD18127GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18132)))
            (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18150)))
            (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18168)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD18127GDNode" "GDNode")


;BuiltinCommonInstructions::Group - //nodeId=18188 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD18188GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_18188 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD18188GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD18188GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD18188GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD18188GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 18188)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_18188) "Event - nodeId=N83724 - 18188 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD18188GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD18188GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD18188GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD18188GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD18188GDNode))
  (declare (ignorable this))
  (let ()
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (return-from jreturn t))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD18188GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=18375 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD18375GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_18375 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD18375GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD18375GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD18375GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD18375GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 18375)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_18375) "Event - nodeId=N83911 - 18375 position=7 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD18375GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18380)))
                (progn
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18397)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18551)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18711)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18890)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18965)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19166)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD18375GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18380)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18397)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18551)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18711)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18890)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18965)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19166)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD18375GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18380)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18397)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18551)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18711)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18890)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18965)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19166)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD18375GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18380)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18397)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18551)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18711)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18890)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18965)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19166)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD18375GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18380)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18397)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18551)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18711)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18890)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18965)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19166)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD18375GDNode" "GDNode")


;BuiltinCommonInstructions::ForEach - //nodeId=18397 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD18397GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_18397 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD18397GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD18397GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD18397GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD18397GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 18397)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_18397) "Event - nodeId=N83933 - 18397 position=1 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD18397GDNode))
  (declare (ignorable this))
  (let (_gdGameLayerList)
  (declare (ignorable _gdGameLayerList))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_Invader1GDGameLayerList))
            (jm_processList_1 this _gdGameLayerList)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD18397GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (return-from jreturn (jm_process_0 this)))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD18397GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let (_gdGameLayerList)
  (declare (ignorable _gdGameLayerList))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_Invader1GDGameLayerList))
            (jm_processList_1 this _gdGameLayerList)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processList_1) (defgeneric jm_processList_1 (this p1)))
(defmethod jm_processList_1 ((this GD0BuiltIn1GDNodes_GD18397GDNode) _gdGameLayerList)
  (declare (ignorable this _gdGameLayerList))
  (let (_Invader1GDGameLayer _index _initialSize)
  (declare (ignorable _Invader1GDGameLayer _index _initialSize))
    (block jreturn
            (setf _Invader1GDGameLayer nil)
            (setf _index 0)
            (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                    (block jcontinue
                (setf _initialSize (jm_size_0 _gdGameLayerList))
                (setf _Invader1GDGameLayer (jm_get_1 _gdGameLayerList _index))
                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 4) _Invader1GDGameLayer)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18402)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18420)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18438)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18456)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                    (progn
                    (setf _index (JR.i32 (- _index 1)))))
                (setf _index (JR.i32 (+ _index 1)))))))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD18397GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=18456 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD18456GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_18456 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD18456GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD18456GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD18456GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD18456GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 18456)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_18456) "Event - nodeId=N83992 - 18456 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD18456GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18461)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD18456GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18461)) _index3)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD18456GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18461)) _motionGestureEvent _lastMotionGestureInput)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD18456GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18461)) _gameLayerArray)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD18456GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18461)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD18456GDNode" "GDNode")


;BuiltinCommonInstructions::Comment - //nodeId=18935 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD18935GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD18935GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD18935GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD18935GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD18935GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 18935)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) nil)))
  this)
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD18935GDNode" "GDNode")


;BuiltinCommonInstructions::ForEach - //nodeId=18965 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD18965GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_18965 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD18965GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD18965GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD18965GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD18965GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 18965)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_18965) "Event - nodeId=N84501 - 18965 position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD18965GDNode))
  (declare (ignorable this))
  (let (_size3 _gdGameLayerList _index3)
  (declare (ignorable _size3 _gdGameLayerList _index3))
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (setf _size3 (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_EnemyGDGameLayerListOfList)))
            (progn
                (setf _index3 0)
                (block jbreak (loop while (&lt; _index3 _size3) do
                    (block jcontinue
                (setf _gdGameLayerList (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_EnemyGDGameLayerListOfList) _index3))
                (jm_processList_1 this _gdGameLayerList))
                    (setf _index3 (JR.i32 (+ _index3 1))))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD18965GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (return-from jreturn (jm_process_0 this)))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD18965GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let (_size3 _gdGameLayerList _index3)
  (declare (ignorable _size3 _gdGameLayerList _index3))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (setf _size3 (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_EnemyGDGameLayerListOfList)))
            (progn
                (setf _index3 0)
                (block jbreak (loop while (&lt; _index3 _size3) do
                    (block jcontinue
                (setf _gdGameLayerList (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_EnemyGDGameLayerListOfList) _index3))
                (jm_processList_1 this _gdGameLayerList))
                    (setf _index3 (JR.i32 (+ _index3 1))))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processList_1) (defgeneric jm_processList_1 (this p1)))
(defmethod jm_processList_1 ((this GD0BuiltIn1GDNodes_GD18965GDNode) _gdGameLayerList)
  (declare (ignorable this _gdGameLayerList))
  (let (_EnemyGDGameLayer _index _initialSize)
  (declare (ignorable _EnemyGDGameLayer _index _initialSize))
    (block jreturn
            (setf _EnemyGDGameLayer nil)
            (setf _index 0)
            (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                    (block jcontinue
                (setf _initialSize (jm_size_0 _gdGameLayerList))
                (setf _EnemyGDGameLayer (jm_get_1 _gdGameLayerList _index))
                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 0) _EnemyGDGameLayer)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18970)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19072)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                    (progn
                    (setf _index (JR.i32 (- _index 1)))))
                (setf _index (JR.i32 (+ _index 1)))))))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD18965GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=19029 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD19029GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_19029 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD19029GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD19029GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD19029GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD19029GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 19029)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_19029) "Event - nodeId=N84565 - 19029 position=1 totalRecursions=3 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD19029GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19034)))
                (progn
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19052)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD19029GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19034)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19052)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD19029GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19034)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19052)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD19029GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19034)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19052)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD19029GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19034)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19052)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD19029GDNode" "GDNode")


;BuiltinCommonInstructions::Comment - //nodeId=19136 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD19136GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD19136GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD19136GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD19136GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD19136GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 19136)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) nil)))
  this)
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD19136GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=19166 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD19166GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_19166 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD19166GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD19166GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD19166GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD19166GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 19166)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_19166) "Event - nodeId=N84702 - 19166 position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD19166GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19171)))
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19190)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD19166GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19171)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19190)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD19166GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19171)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19190)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD19166GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19171)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19190)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD19166GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19171)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19190)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD19166GDNode" "GDNode")


;BuiltinCommonInstructions::Comment - //nodeId=19206 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD19206GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD19206GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD19206GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD19206GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD19206GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 19206)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) nil)))
  this)
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD19206GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=19236 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD19236GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_19236 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD19236GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD19236GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD19236GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD19236GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 19236)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_19236) "Event - nodeId=N84772 - 19236 position=9 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD19236GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19241)))
                (progn
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19259)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19277)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD19236GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19241)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19259)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19277)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD19236GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19241)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19259)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19277)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD19236GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19241)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19259)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19277)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD19236GDNode))
  (declare (ignorable this))
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19241)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19259)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19277)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD19236GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=19296 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD19296GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_19296 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD19296GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD19296GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD19296GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD19296GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 19296)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_19296) "Event - nodeId=N84832 - 19296 position=10 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD19296GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19301)))
                (progn
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19319)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19337)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD19296GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19301)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19319)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19337)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD19296GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19301)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19319)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19337)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD19296GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19301)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19319)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19337)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD19296GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19301)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19319)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19337)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD19296GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=19356 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD19356GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_19356 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD19356GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD19356GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD19356GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD19356GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 19356)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_19356) "Event - nodeId=N84892 - 19356 position=11 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD19356GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19361)))
                (progn
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19379)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19397)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD19356GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19361)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19379)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19397)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD19356GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19361)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19379)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19397)) _motionGestureEvent _lastMotionGestureInput)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD19356GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19361)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19379)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19397)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD19356GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19361)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19379)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19397)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD19356GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=19416 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD19416GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_19416 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD19416GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD19416GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD19416GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD19416GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 19416)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_19416) "Event - nodeId=N84952 - 19416 position=12 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD19416GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19421)))
                (progn
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19439)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19457)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD19416GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19421)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19439)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19457)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD19416GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19421)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19439)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19457)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD19416GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19421)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19439)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19457)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD19416GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19421)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19439)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19457)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD19416GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=19476 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD19476GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_19476 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD19476GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD19476GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD19476GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD19476GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 19476)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_19476) "Event - nodeId=N85012 - 19476 position=13 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD19476GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19481)))
                (progn
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19499)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19517)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD19476GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19481)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19499)) _index3)
</xsl:text>
</xsl:template>

<xsl:template name="fragment32">
<xsl:text>                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19517)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD19476GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19481)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19499)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19517)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD19476GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19481)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19499)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19517)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD19476GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19481)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19499)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19517)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD19476GDNode" "GDNode")


;BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node19536"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this </xsl:text><xsl:value-of select="$node19536"/><xsl:text>)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>) "Event - nodeId=N85072 - </xsl:text><xsl:value-of select="$node19536"/><xsl:text> position=14 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (return-from jreturn t))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=19559 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD19559GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_19559 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD19559GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD19559GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD19559GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD19559GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 19559)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_19559) "Event - nodeId=N85095 - 19559 position=15 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD19559GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD19559GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD19559GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19564)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19578)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19592)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19606)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19620)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19634)) _motionGestureEvent _lastMotionGestureInput)
</xsl:text>
</xsl:template>

<xsl:template name="fragment33">
<xsl:text>                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19652)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19719)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19786)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD19559GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19564)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19578)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19592)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19606)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19620)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19634)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19652)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19719)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19786)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD19559GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19564)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19578)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19592)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19606)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19620)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19634)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19652)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19719)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19786)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD19559GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=19676 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD19676GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_19676 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD19676GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD19676GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD19676GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD19676GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 19676)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_19676) "Event - nodeId=N85212 - 19676 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD19676GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19681)))
                (progn
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19699)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD19676GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19681)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19699)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD19676GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19681)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19699)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD19676GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19681)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19699)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD19676GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19681)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19699)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD19676GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=19719 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD19719GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_19719 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD19719GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD19719GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD19719GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD19719GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 19719)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
</xsl:text>
</xsl:template>

<xsl:template name="fragment34">
<xsl:text>        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_19719) "Event - nodeId=N85255 - 19719 position=2 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD19719GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD19719GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD19719GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19724)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19743)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD19719GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19724)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19743)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD19719GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19724)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19743)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD19719GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=19786 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD19786GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_19786 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD19786GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD19786GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD19786GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD19786GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 19786)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_19786) "Event - nodeId=N85322 - 19786 position=3 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD19786GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD19786GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD19786GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19791)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19810)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD19786GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19791)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19810)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD19786GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19791)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19810)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD19786GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=19906 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD19906GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_19906 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD19906GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD19906GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD19906GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD19906GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 19906)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_19906) "Event - nodeId=N85442 - 19906 position=17 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD19906GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD19906GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD19906GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19911)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19925)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
</xsl:text>
</xsl:template>

<xsl:template name="fragment35">
<xsl:text>(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD19906GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19911)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19925)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD19906GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19911)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19925)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD19906GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=19925 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD19925GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_19925 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD19925GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD19925GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD19925GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD19925GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 19925)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_19925) "Event - nodeId=N85461 - 19925 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD19925GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19930)))
                (progn
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19948)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD19925GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19930)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19948)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD19925GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19930)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19948)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD19925GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19930)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19948)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD19925GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19930)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19948)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD19925GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=19968 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD19968GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_19968 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD19968GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD19968GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD19968GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD19968GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 19968)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_19968) "Event - nodeId=N85504 - 19968 position=18 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD19968GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD19968GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD19968GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19973)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19987)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD19968GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19973)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19987)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD19968GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19973)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment36">
<xsl:text>                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19987)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD19968GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=19987 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD19987GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_19987 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD19987GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD19987GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD19987GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD19987GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 19987)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_19987) "Event - nodeId=N85523 - 19987 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD19987GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19992)))
                (progn
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20010)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD19987GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19992)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20010)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD19987GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19992)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20010)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD19987GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19992)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20010)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD19987GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19992)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20010)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD19987GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=20049 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD20049GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_20049 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD20049GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD20049GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD20049GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD20049GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 20049)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_20049) "Event - nodeId=N85585 - 20049 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD20049GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20054)))
                (progn
                (jm_processCreate_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20072)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20094)))
                (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20072)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD20049GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20054)) _index3)
                (progn
                (jm_processCreate_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20072)))
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20094)) _index3)
                (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20072)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD20049GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20054)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processCreate_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20072)))
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20094)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20072)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD20049GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20054)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20072)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
</xsl:text>
</xsl:template>

<xsl:template name="fragment37">
<xsl:text>                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20094)) _gameLayerArray)
                (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20072)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD20049GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20054)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20094)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20072)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD20049GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=20258 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD20258GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_20258 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD20258GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD20258GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD20258GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD20258GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 20258)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_20258) "Event - nodeId=N85794 - 20258 position=22 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD20258GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20263)))
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20282)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20296)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20328)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD20258GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20263)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20282)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20296)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20328)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD20258GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20263)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20282)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20296)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20328)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD20258GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20263)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20282)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20296)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20328)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD20258GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20263)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20282)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20296)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20328)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD20258GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=20455 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD20455GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_20455 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD20455GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD20455GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD20455GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD20455GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 20455)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
</xsl:text>
</xsl:template>

<xsl:template name="fragment38">
<xsl:text>        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_20455) "Event - nodeId=N85991 - 20455 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD20455GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20460)))
                (progn
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20478)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD20455GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20460)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20478)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD20455GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20460)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20478)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD20455GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20460)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20478)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD20455GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20460)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20478)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD20455GDNode" "GDNode")


;BuiltinCommonInstructions::Group - //nodeId=20497 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD20497GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_20497 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD20497GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD20497GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD20497GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD20497GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 20497)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_20497) "Event - nodeId=N86033 - 20497 position=25 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD20497GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD20497GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD20497GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD20497GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD20497GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (return-from jreturn t))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD20497GDNode" "GDNode")


;BuiltinCommonInstructions::Group - //nodeId=20699 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD20699GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_20699 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD20699GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD20699GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD20699GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD20699GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 20699)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_20699) "Event - nodeId=N86235 - 20699 position=28 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD20699GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD20699GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD20699GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD20699GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD20699GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (return-from jreturn t))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD20699GDNode" "GDNode")


;BuiltinCommonInstructions::ForEach - //nodeId=20805 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD20805GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
</xsl:text>
</xsl:template>

<xsl:template name="fragment39">
<xsl:text>   (f_EVENT_AS_STRING_20805 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD20805GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD20805GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD20805GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD20805GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 20805)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_20805) "Event - nodeId=N86341 - 20805 position=30 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD20805GDNode))
  (declare (ignorable this))
  (let (_gdGameLayerList)
  (declare (ignorable _gdGameLayerList))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_UFOGDGameLayerList))
            (jm_processList_1 this _gdGameLayerList)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD20805GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (return-from jreturn (jm_process_0 this)))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD20805GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let (_gdGameLayerList)
  (declare (ignorable _gdGameLayerList))
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_UFOGDGameLayerList))
            (jm_processList_1 this _gdGameLayerList)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processList_1) (defgeneric jm_processList_1 (this p1)))
(defmethod jm_processList_1 ((this GD0BuiltIn1GDNodes_GD20805GDNode) _gdGameLayerList)
  (declare (ignorable this _gdGameLayerList))
  (let (_UFOGDGameLayer _index _initialSize)
  (declare (ignorable _UFOGDGameLayer _index _initialSize))
    (block jreturn
            (setf _UFOGDGameLayer nil)
            (setf _index 0)
            (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                    (block jcontinue
                (setf _initialSize (jm_size_0 _gdGameLayerList))
                (setf _UFOGDGameLayer (jm_get_1 _gdGameLayerList _index))
                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 15) _UFOGDGameLayer)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20810)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20828)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                    (progn
                    (setf _index (JR.i32 (- _index 1)))))
                (setf _index (JR.i32 (+ _index 1)))))))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD20805GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=20828 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD20828GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_20828 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD20828GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD20828GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD20828GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD20828GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 20828)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_20828) "Event - nodeId=N86364 - 20828 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD20828GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20833)))
                (progn
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20847)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD20828GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20833)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20847)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD20828GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20833)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20847)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD20828GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20833)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20847)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD20828GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20833)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20847)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD20828GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=20877 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD20877GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_20877 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD20877GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD20877GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD20877GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD20877GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 20877)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_20877) "Event - nodeId=N86413 - 20877 position=31 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD20877GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
</xsl:text>
</xsl:template>

<xsl:template name="fragment40">
<xsl:text>            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20882)))
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20901)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20915)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20929)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20947)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20965)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD20877GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20882)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20901)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20915)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20929)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20947)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20965)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD20877GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20882)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20901)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20915)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20929)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20947)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20965)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD20877GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20882)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20901)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20915)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20929)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20947)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20965)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD20877GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20882)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20901)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20915)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20929)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20947)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20965)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD20877GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=21095 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD21095GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_21095 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD21095GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD21095GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD21095GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD21095GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 21095)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_21095) "Event - nodeId=N86631 - 21095 position=35 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD21095GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21100)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD21095GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21100)) _index3)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD21095GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21100)) _motionGestureEvent _lastMotionGestureInput)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD21095GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
</xsl:text>
</xsl:template>

<xsl:template name="fragment41">
<xsl:text>            (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21100)) _gameLayerArray)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD21095GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21100)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD21095GDNode" "GDNode")


;BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node21119"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this </xsl:text><xsl:value-of select="$node21119"/><xsl:text>)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>) "Event - nodeId=N86655 - </xsl:text><xsl:value-of select="$node21119"/><xsl:text> position=36 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (return-from jreturn t))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=21267 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD0BuiltIn1GDNodes_GD21267GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_21267 :initform nil)))

        
(defun GD0BuiltIn1GDNodes_GD21267GDNode.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes_GD21267GDNode)))
    (JR.rememberOuter this)
    (GD0BuiltIn1GDNodes_GD21267GDNode.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes_GD21267GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 21267)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_21267) "Event - nodeId=N86803 - 21267 position=40 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0BuiltIn1GDNodes_GD21267GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21272)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21290)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD0BuiltIn1GDNodes_GD21267GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21272)) _index3)
            (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21290)) _index3)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD0BuiltIn1GDNodes_GD21267GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21272)) _motionGestureEvent _lastMotionGestureInput)
            (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21290)) _motionGestureEvent _lastMotionGestureInput)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD0BuiltIn1GDNodes_GD21267GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21272)) _gameLayerArray)
            (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21290)) _gameLayerArray)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD0BuiltIn1GDNodes_GD21267GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21272)))
            (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21290)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0BuiltIn1GDNodes_GD21267GDNode" "GDNode")


(defvar GD0BuiltIn1GDNodes.jcell_instance :jnone)
(defun GD0BuiltIn1GDNodes.jstatic_instance ()
  (when (eq GD0BuiltIn1GDNodes.jcell_instance :jnone) (setf GD0BuiltIn1GDNodes.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD0BuiltIn1GDNodes.jcell_instance)
(defun (setf GD0BuiltIn1GDNodes.jstatic_instance) (value) (setf GD0BuiltIn1GDNodes.jcell_instance value))

    
(defun GD0BuiltIn1GDNodes.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD0BuiltIn1GDNodes.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD0BuiltIn1GDNodes.jstatic_instance) (GD0BuiltIn1GDNodes.jnew_0))))
        (return-from jreturn (GD0BuiltIn1GDNodes.jstatic_instance)))))

    
(defun GD0BuiltIn1GDNodes.jnew_0 ()
  (let ((this (make-instance 'GD0BuiltIn1GDNodes)))
    (GD0BuiltIn1GDNodes.jinit_0 this)
    this))

(defun GD0BuiltIn1GDNodes.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
</xsl:text>
</xsl:template>

<xsl:template name="fragment42">
<xsl:text>    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_smallIntegerSingletonFactory) (SmallIntegerSingletonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickDisplayInfoSingleton) (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobalsFactory) (GameGlobalsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD0GDObjectsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_imageResources) (GD0SpecialAnimationImageResources.jm_getInstance_0))
    (setf (slot-value this 'f_NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_17658) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD17658GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_17688) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD17688GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_17859) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD17859GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_17956) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD17956GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_17979) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD17979GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_18127) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD18127GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_18188) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD18188GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_18375) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD18375GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_18397) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD18397GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_18456) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD18456GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_18935) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD18935GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_18965) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD18965GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_19029) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD19029GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_19136) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD19136GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_19166) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD19166GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_19206) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD19206GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_19236) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD19236GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_19296) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD19296GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_19356) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD19356GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_19416) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD19416GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_19476) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD19476GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_19559) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD19559GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_19676) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD19676GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_19719) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD19719GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_19786) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD19786GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_19906) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD19906GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_19925) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD19925GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_19968) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD19968GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_19987) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD19987GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_20049) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD20049GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_20258) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD20258GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_20455) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD20455GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_20497) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD20497GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_20699) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD20699GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_20805) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD20805GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_20828) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD20828GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_20877) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD20877GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_21095) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD21095GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_21267) (let ((*JR.enclosingInstance* this)) (GD0BuiltIn1GDNodes_GD21267GDNode.jnew_0)))
  (let ()
    (block jreturn nil))
  this)


(JR.classPackage "GD0BuiltIn1GDNodes" "org.allbinary.game.canvas.node.builtin")

</xsl:text>
</xsl:template>

<xsl:template name="fragment43">
<xsl:text>;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas.node.builtin

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;selectedNodeIdSet=4
(defclass GD1BuiltIn0GDNodes (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_smallIntegerSingletonFactory :initform nil)
   (f_gameTickDisplayInfoSingleton :initform nil)
   (f_gameGlobalsFactory :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_gdObjectsFactory :initform nil)
   (f_globals :initform nil)
   (f_imageResources :initform nil)
   (f_NODE_22250 :initform nil)
   (f_NODE_22424 :initform nil)))

;BuiltinCommonInstructions::Standard - //nodeId=22250 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD1BuiltIn0GDNodes_GD22250GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_22250 :initform nil)))

        
(defun GD1BuiltIn0GDNodes_GD22250GDNode.jnew_0 ()
  (let ((this (make-instance 'GD1BuiltIn0GDNodes_GD22250GDNode)))
    (JR.rememberOuter this)
    (GD1BuiltIn0GDNodes_GD22250GDNode.jinit_0 this)
    this))

(defun GD1BuiltIn0GDNodes_GD22250GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 22250)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_22250) "Event - nodeId=N87786 - 22250 position=1 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD1BuiltIn0GDNodes_GD22250GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22255)))
                (progn
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22266)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22284)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22302)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22320)))
                (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22338)))))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD1BuiltIn0GDNodes_GD22250GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (if (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22255)) _index3)
                (progn
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22266)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22284)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22302)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22320)) _index3)
                (jm_processIndex_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22338)) _index3)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD1BuiltIn0GDNodes_GD22250GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22255)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22266)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22284)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22302)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22320)) _motionGestureEvent _lastMotionGestureInput)
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22338)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD1BuiltIn0GDNodes_GD22250GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22255)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22266)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22284)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22302)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22320)) _gameLayerArray)
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22338)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD1BuiltIn0GDNodes_GD22250GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22255)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22266)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22284)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22302)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22320)))
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22338)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD1BuiltIn0GDNodes_GD22250GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=22424 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD1BuiltIn0GDNodes_GD22424GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_22424 :initform nil)))

        
(defun GD1BuiltIn0GDNodes_GD22424GDNode.jnew_0 ()
  (let ((this (make-instance 'GD1BuiltIn0GDNodes_GD22424GDNode)))
    (JR.rememberOuter this)
    (GD1BuiltIn0GDNodes_GD22424GDNode.jinit_0 this)
    this))

(defun GD1BuiltIn0GDNodes_GD22424GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 22424)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_22424) "Event - nodeId=N87960 - 22424 position=4 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=") nil)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment44">
<xsl:text>  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD1BuiltIn0GDNodes_GD22424GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD1BuiltIn0GDNodes_GD22424GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD1BuiltIn0GDNodes_GD22424GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22429)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22440)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD1BuiltIn0GDNodes_GD22424GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22429)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22440)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD1BuiltIn0GDNodes_GD22424GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22429)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22440)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD1BuiltIn0GDNodes_GD22424GDNode" "GDNode")


(defvar GD1BuiltIn0GDNodes.jcell_instance :jnone)
(defun GD1BuiltIn0GDNodes.jstatic_instance ()
  (when (eq GD1BuiltIn0GDNodes.jcell_instance :jnone) (setf GD1BuiltIn0GDNodes.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD1BuiltIn0GDNodes.jcell_instance)
(defun (setf GD1BuiltIn0GDNodes.jstatic_instance) (value) (setf GD1BuiltIn0GDNodes.jcell_instance value))

    
(defun GD1BuiltIn0GDNodes.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD1BuiltIn0GDNodes.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD1BuiltIn0GDNodes.jstatic_instance) (GD1BuiltIn0GDNodes.jnew_0))))
        (return-from jreturn (GD1BuiltIn0GDNodes.jstatic_instance)))))

    
(defun GD1BuiltIn0GDNodes.jnew_0 ()
  (let ((this (make-instance 'GD1BuiltIn0GDNodes)))
    (GD1BuiltIn0GDNodes.jinit_0 this)
    this))

(defun GD1BuiltIn0GDNodes.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_smallIntegerSingletonFactory) (SmallIntegerSingletonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickDisplayInfoSingleton) (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobalsFactory) (GameGlobalsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD1GDObjectsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_imageResources) (GD1SpecialAnimationImageResources.jm_getInstance_0))
    (setf (slot-value this 'f_NODE_22250) (let ((*JR.enclosingInstance* this)) (GD1BuiltIn0GDNodes_GD22250GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_22424) (let ((*JR.enclosingInstance* this)) (GD1BuiltIn0GDNodes_GD22424GDNode.jnew_0)))
  (let ()
    (block jreturn nil))
  this)


(JR.classPackage "GD1BuiltIn0GDNodes" "org.allbinary.game.canvas.node.builtin")

</xsl:text>
</xsl:template>

<xsl:template name="fragment45">
<xsl:text>;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas.node.builtin

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;selectedNodeIdSet=7
(defclass GD1BuiltIn1GDNodes (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_smallIntegerSingletonFactory :initform nil)
   (f_gameTickDisplayInfoSingleton :initform nil)
   (f_gameGlobalsFactory :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_gdObjectsFactory :initform nil)
   (f_globals :initform nil)
   (f_imageResources :initform nil)
   (f_NODE_22357 :initform nil)
   (f_NODE_22387 :initform nil)))

;BuiltinCommonInstructions::Comment - //nodeId=22357 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD1BuiltIn1GDNodes_GD22357GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)))

        
(defun GD1BuiltIn1GDNodes_GD22357GDNode.jnew_0 ()
  (let ((this (make-instance 'GD1BuiltIn1GDNodes_GD22357GDNode)))
    (JR.rememberOuter this)
    (GD1BuiltIn1GDNodes_GD22357GDNode.jinit_0 this)
    this))

(defun GD1BuiltIn1GDNodes_GD22357GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 22357)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0)) nil)))
  this)
(JR.inheritStatics "GD1BuiltIn1GDNodes_GD22357GDNode" "GDNode")


;BuiltinCommonInstructions::Standard - //nodeId=22387 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(defclass GD1BuiltIn1GDNodes_GD22387GDNode (GDNode)
  ((f_nullUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_EVENT_AS_STRING_22387 :initform nil)))

        
(defun GD1BuiltIn1GDNodes_GD22387GDNode.jnew_0 ()
  (let ((this (make-instance 'GD1BuiltIn1GDNodes_GD22387GDNode)))
    (JR.rememberOuter this)
    (GD1BuiltIn1GDNodes_GD22387GDNode.jinit_0 this)
    this))

(defun GD1BuiltIn1GDNodes_GD22387GDNode.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDNode" 1 this 22387)
        (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
        (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
        (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_EVENT_AS_STRING_22387) "Event - nodeId=N87923 - 22387 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=") nil)))
  this)

        
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD1BuiltIn1GDNodes_GD22387GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GD1BuiltIn1GDNodes_GD22387GDNode) _index3)
  (declare (ignorable this _index3))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processStats_0) this)
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GD1BuiltIn1GDNodes_GD22387GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processMotionStats_1) this _motionGestureEvent)
            (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22392)) _motionGestureEvent _lastMotionGestureInput)
                (progn
                (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22406)) _motionGestureEvent _lastMotionGestureInput)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GD1BuiltIn1GDNodes_GD22387GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processGDStats_1) this _gameLayerArray)
            (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22392)) _gameLayerArray)
                (progn
                (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22406)) _gameLayerArray)))
            (return-from jreturn t))))

        
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GD1BuiltIn1GDNodes_GD22387GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) this)
            (if (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22392)))
                (progn
                (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22406)))
                (return-from jreturn t)))
            (return-from jreturn nil))))
(JR.inheritStatics "GD1BuiltIn1GDNodes_GD22387GDNode" "GDNode")


(defvar GD1BuiltIn1GDNodes.jcell_instance :jnone)
(defun GD1BuiltIn1GDNodes.jstatic_instance ()
  (when (eq GD1BuiltIn1GDNodes.jcell_instance :jnone) (setf GD1BuiltIn1GDNodes.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD1BuiltIn1GDNodes.jcell_instance)
(defun (setf GD1BuiltIn1GDNodes.jstatic_instance) (value) (setf GD1BuiltIn1GDNodes.jcell_instance value))

    
(defun GD1BuiltIn1GDNodes.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD1BuiltIn1GDNodes.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD1BuiltIn1GDNodes.jstatic_instance) (GD1BuiltIn1GDNodes.jnew_0))))
        (return-from jreturn (GD1BuiltIn1GDNodes.jstatic_instance)))))

    
(defun GD1BuiltIn1GDNodes.jnew_0 ()
  (let ((this (make-instance 'GD1BuiltIn1GDNodes)))
    (GD1BuiltIn1GDNodes.jinit_0 this)
    this))

(defun GD1BuiltIn1GDNodes.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_smallIntegerSingletonFactory) (SmallIntegerSingletonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickDisplayInfoSingleton) (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobalsFactory) (GameGlobalsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD1GDObjectsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_imageResources) (GD1SpecialAnimationImageResources.jm_getInstance_0))
    (setf (slot-value this 'f_NODE_22357) (let ((*JR.enclosingInstance* this)) (GD1BuiltIn1GDNodes_GD22357GDNode.jnew_0)))
    (setf (slot-value this 'f_NODE_22387) (let ((*JR.enclosingInstance* this)) (GD1BuiltIn1GDNodes_GD22387GDNode.jnew_0)))
  (let ()
    (block jreturn nil))
  this)


(JR.classPackage "GD1BuiltIn1GDNodes" "org.allbinary.game.canvas.node.builtin")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
