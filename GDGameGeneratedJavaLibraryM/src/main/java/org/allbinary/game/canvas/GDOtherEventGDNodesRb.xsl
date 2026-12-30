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
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/><xsl:call-template name="fragment31"/><xsl:call-template name="fragment32"/><xsl:call-template name="fragment33"/><xsl:call-template name="fragment34"/><xsl:call-template name="fragment35"/><xsl:call-template name="fragment36"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment37"/><xsl:call-template name="fragment38"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment39"/><xsl:call-template name="fragment40"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas.node.builtin

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/layout/GDNode"

module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin

#selectedNodeIdSet=1
class GD0BuiltIn0GDNodes
    attr_accessor :logUtil, :commonStrings, :nullUtil, :arrayUtil, :smallIntegerSingletonFactory, :gameTickDisplayInfoSingleton, :gameGlobalsFactory, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :gdObjectsFactory, :globals, :imageResources, :NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>, :NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>, :NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>, :NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>, :NODE_17722, :NODE_17773, :NODE_17801, :NODE_17831, :NODE_17910, :NODE_18211, :NODE_18241, :NODE_18301, :NODE_18551, :NODE_18610, :NODE_18701, :NODE_18711, :NODE_18770, :NODE_18890, :NODE_18970, :NODE_19072, :NODE_19652, :NODE_19743, :NODE_19810, :NODE_19883, :NODE_20030, :NODE_20121, :NODE_20144, :NODE_20354, :NODE_20432, :NODE_20520, :NODE_20543, :NODE_20603, :NODE_20722, :NODE_20744, :NODE_20991, :NODE_21014, :NODE_21072, :NODE_21142, :NODE_21172, :NODE_21241
    #BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node17091"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> = "Event - nodeId=N82627 - </xsl:text><xsl:value-of select="$node17091"/><xsl:text> position=1 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
        end
        

        def initialize()
            super(</xsl:text><xsl:value-of select="$node17091"/><xsl:text>)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode
        end
        

        # throws Exception
        def process()
            GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            return true
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node17114"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> = "Event - nodeId=N82650 - </xsl:text><xsl:value-of select="$node17114"/><xsl:text> position=2 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(</xsl:text><xsl:value-of select="$node17114"/><xsl:text>)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode
        end
        

        # throws Exception
        def process()
            GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_17688].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_17831].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_17956].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18127].process()
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>].processIndex(index3)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_17688].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_17831].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_17956].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18127].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_17688].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_17831].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_17956].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18127].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_17688].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_17831].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_17956].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18127].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>].processReleased()
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_17688].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_17831].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_17956].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18127].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17461"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> = "Event - nodeId=N82997 - </xsl:text><xsl:value-of select="$node17461"/><xsl:text> position=4 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="
        end
        

        def initialize()
            super(</xsl:text><xsl:value-of select="$node17461"/><xsl:text>)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode
        end
        

        # throws Exception
        def process()
            GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            gdGameLayerList = @globals.RightGDGameLayerList
            self.processList(gdGameLayerList)
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            return self.process()
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            gdGameLayerList = @globals.RightGDGameLayerList
            self.processList(gdGameLayerList)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processList(gdGameLayerList)
            _RightGDGameLayer = nil
            index = 0
            while index &lt; gdGameLayerList.size()
                initialSize = gdGameLayerList.size()
                _RightGDGameLayer = gdGameLayerList.get(index)
                @gameGlobals.tempGameLayerArray[11] = _RightGDGameLayer
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>].processGD(@gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size()
                    index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                end
                index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            end
        end
        java_overload :processList, 1, -&gt; { [::Org::Allbinary::Util::BasicArrayList] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Util::BasicArrayList)) end
    end
    #BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17551"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> = "Event - nodeId=N83087 - </xsl:text><xsl:value-of select="$node17551"/><xsl:text> position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="
        end
        

        def initialize()
            super(</xsl:text><xsl:value-of select="$node17551"/><xsl:text>)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode
        end
        

        # throws Exception
        def process()
            GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            gdGameLayerList = @globals.ShipGDGameLayerList
            self.processList(gdGameLayerList)
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            return self.process()
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            gdGameLayerList = @globals.ShipGDGameLayerList
            self.processList(gdGameLayerList)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processList(gdGameLayerList)
            _ShipGDGameLayer = nil
            index = 0
            while index &lt; gdGameLayerList.size()
                initialSize = gdGameLayerList.size()
                _ShipGDGameLayer = gdGameLayerList.get(index)
                @gameGlobals.tempGameLayerArray[7] = _ShipGDGameLayer
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>].processGD(@gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size()
                    index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                end
                index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            end
        end
        java_overload :processList, 1, -&gt; { [::Org::Allbinary::Util::BasicArrayList] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Util::BasicArrayList)) end
    end
    #BuiltinCommonInstructions::ForEach - //nodeId=17722 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD17722GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_17722

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD17722GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_17722 = "Event - nodeId=N83258 - 17722 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable="
        end
        

        def initialize()
            super(17722)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD17722GDNode
        end
        

        # throws Exception
        def process()
            GD17722GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            gdGameLayerList = @globals.BackgroundGDGameLayerList
            self.processList(gdGameLayerList)
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD17722GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            return self.process()
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD17722GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            gdGameLayerList = @globals.BackgroundGDGameLayerList
            self.processList(gdGameLayerList)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processList(gdGameLayerList)
            _BackgroundGDGameLayer = nil
            index = 0
            while index &lt; gdGameLayerList.size()
                initialSize = gdGameLayerList.size()
                _BackgroundGDGameLayer = gdGameLayerList.get(index)
                @gameGlobals.tempGameLayerArray[8] = _BackgroundGDGameLayer
                @gameGlobals.nodeArray[@gameGlobals.NODE_17727].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_17748].processGD(@gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size()
                    index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                end
                index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            end
        end
        java_overload :processList, 1, -&gt; { [::Org::Allbinary::Util::BasicArrayList] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Util::BasicArrayList)) end
    end
    #BuiltinCommonInstructions::ForEach - //nodeId=17773 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD17773GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_17773

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD17773GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_17773 = "Event - nodeId=N83309 - 17773 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable="
        end
        

        def initialize()
            super(17773)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD17773GDNode
        end
        

        # throws Exception
        def process()
            GD17773GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            gdGameLayerList = @globals.BaseGDGameLayerList
            self.processList(gdGameLayerList)
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD17773GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            return self.process()
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD17773GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            gdGameLayerList = @globals.BaseGDGameLayerList
            self.processList(gdGameLayerList)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processList(gdGameLayerList)
            _BaseGDGameLayer = nil
            index = 0
            while index &lt; gdGameLayerList.size()
                initialSize = gdGameLayerList.size()
                _BaseGDGameLayer = gdGameLayerList.get(index)
                @gameGlobals.tempGameLayerArray[19] = _BaseGDGameLayer
                @gameGlobals.nodeArray[@gameGlobals.NODE_17778].processGD(@gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size()
                    index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                end
                index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            end
        end
        java_overload :processList, 1, -&gt; { [::Org::Allbinary::Util::BasicArrayList] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Util::BasicArrayList)) end
    end
    #BuiltinCommonInstructions::Comment - //nodeId=17801 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD17801GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD17801GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
        end
        

        def initialize()
            super(17801)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD17801GDNode
        end
    end
    #BuiltinCommonInstructions::Standard - //nodeId=17831 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD17831GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_17831

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD17831GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_17831 = "Event - nodeId=N83367 - 17831 position=12 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(17831)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD17831GDNode
        end
        

        # throws Exception
        def process()
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            GD17831GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_17859].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_17910].process()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD17831GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>].processIndex(index3)
            @gameGlobals.nodeArray[@gameGlobals.NODE_17859].processIndex(index3)
            @gameGlobals.nodeArray[@gameGlobals.NODE_17910].processIndex(index3)
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD17831GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
            @gameGlobals.nodeArray[@gameGlobals.NODE_17859].processMotion(motionGestureEvent, lastMotionGestureInput)
            @gameGlobals.nodeArray[@gameGlobals.NODE_17910].processMotion(motionGestureEvent, lastMotionGestureInput)
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD17831GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>].processGD(gameLayerArray)
            @gameGlobals.nodeArray[@gameGlobals.NODE_17859].processGD(gameLayerArray)
            @gameGlobals.nodeArray[@gameGlobals.NODE_17910].processGD(gameLayerArray)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD17831GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>].processReleased()
            @gameGlobals.nodeArray[@gameGlobals.NODE_17859].processReleased()
            @gameGlobals.nodeArray[@gameGlobals.NODE_17910].processReleased()
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::ForEach - //nodeId=17910 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD17910GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_17910

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD17910GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_17910 = "Event - nodeId=N83446 - 17910 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable="
        end
        

        def initialize()
            super(17910)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD17910GDNode
        end
        

        # throws Exception
        def process()
            GD17910GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            gdGameLayerList = @globals.BaseGDGameLayerList
            self.processList(gdGameLayerList)
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD17910GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            return self.process()
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD17910GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            gdGameLayerList = @globals.BaseGDGameLayerList
            self.processList(gdGameLayerList)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processList(gdGameLayerList)
            _BaseGDGameLayer = nil
            index = 0
            while index &lt; gdGameLayerList.size()
                initialSize = gdGameLayerList.size()
                _BaseGDGameLayer = gdGameLayerList.get(index)
                @gameGlobals.tempGameLayerArray[19] = _BaseGDGameLayer
                @gameGlobals.nodeArray[@gameGlobals.NODE_17915].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_17933].processGD(@gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size()
                    index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                end
                index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            end
        end
        java_overload :processList, 1, -&gt; { [::Org::Allbinary::Util::BasicArrayList] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Util::BasicArrayList)) end
    end
    #BuiltinCommonInstructions::Comment - //nodeId=18211 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD18211GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD18211GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
        end
        

        def initialize()
            super(18211)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD18211GDNode
        end
    end
    #BuiltinCommonInstructions::Standard - //nodeId=18241 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD18241GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_18241

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD18241GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_18241 = "Event - nodeId=N83777 - 18241 position=5 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(18241)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD18241GDNode
        end
        

        # throws Exception
        def process()
            GD18241GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18246].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18264].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18282].process()
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD18241GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18246].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18264].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18282].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD18241GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>            if @gameGlobals.nodeArray[@gameGlobals.NODE_18246].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18264].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18282].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD18241GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18246].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18264].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18282].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD18241GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18246].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18264].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18282].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=18301 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD18301GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_18301

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD18301GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_18301 = "Event - nodeId=N83837 - 18301 position=6 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(18301)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD18301GDNode
        end
        

        # throws Exception
        def process()
            GD18301GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18306].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18324].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18338].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18350].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18362].process()
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD18301GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18306].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18324].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18338].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18350].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18362].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD18301GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18306].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18324].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18338].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18350].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18362].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD18301GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18306].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18324].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18338].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18350].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18362].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD18301GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18306].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18324].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18338].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18350].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18362].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::ForEach - //nodeId=18551 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD18551GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_18551

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD18551GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_18551 = "Event - nodeId=N84087 - 18551 position=2 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="
        end
        

        def initialize()
            super(18551)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD18551GDNode
        end
        

        # throws Exception
        def process()
            GD18551GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            gdGameLayerList = @globals.Invader2GDGameLayerList
            self.processList(gdGameLayerList)
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD18551GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            return self.process()
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD18551GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            gdGameLayerList = @globals.Invader2GDGameLayerList
            self.processList(gdGameLayerList)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processList(gdGameLayerList)
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>            _Invader2GDGameLayer = nil
            index = 0
            while index &lt; gdGameLayerList.size()
                initialSize = gdGameLayerList.size()
                _Invader2GDGameLayer = gdGameLayerList.get(index)
                @gameGlobals.tempGameLayerArray[5] = _Invader2GDGameLayer
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18574].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18592].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18610].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18701].processGD(@gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size()
                    index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                end
                index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            end
        end
        java_overload :processList, 1, -&gt; { [::Org::Allbinary::Util::BasicArrayList] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Util::BasicArrayList)) end
    end
    #BuiltinCommonInstructions::Standard - //nodeId=18610 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD18610GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_18610

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD18610GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_18610 = "Event - nodeId=N84146 - 18610 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(18610)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD18610GDNode
        end
        

        # throws Exception
        def process()
            GD18610GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            @gameGlobals.nodeArray[@gameGlobals.NODE_18615].process()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD18610GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            @gameGlobals.nodeArray[@gameGlobals.NODE_18615].processIndex(index3)
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD18610GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            @gameGlobals.nodeArray[@gameGlobals.NODE_18615].processMotion(motionGestureEvent, lastMotionGestureInput)
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD18610GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            @gameGlobals.nodeArray[@gameGlobals.NODE_18615].processGD(gameLayerArray)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD18610GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            @gameGlobals.nodeArray[@gameGlobals.NODE_18615].processReleased()
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=18701 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD18701GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_18701

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD18701GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_18701 = "Event - nodeId=N84237 - 18701 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(18701)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD18701GDNode
        end
        

        # throws Exception
        def process()
            GD18701GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD18701GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD18701GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD18701GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD18701GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::ForEach - //nodeId=18711 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD18711GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_18711

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD18711GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_18711 = "Event - nodeId=N84247 - 18711 position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="
        end
        

        def initialize()
            super(18711)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD18711GDNode
        end
        

        # throws Exception
        def process()
            GD18711GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            gdGameLayerList = @globals.Invader3GDGameLayerList
            self.processList(gdGameLayerList)
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD18711GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            return self.process()
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD18711GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            gdGameLayerList = @globals.Invader3GDGameLayerList
            self.processList(gdGameLayerList)
            return true
        end
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processList(gdGameLayerList)
            _Invader3GDGameLayer = nil
            index = 0
            while index &lt; gdGameLayerList.size()
                initialSize = gdGameLayerList.size()
                _Invader3GDGameLayer = gdGameLayerList.get(index)
                @gameGlobals.tempGameLayerArray[6] = _Invader3GDGameLayer
                @gameGlobals.nodeArray[@gameGlobals.NODE_18716].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18734].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18752].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18770].processGD(@gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size()
                    index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                end
                index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            end
        end
        java_overload :processList, 1, -&gt; { [::Org::Allbinary::Util::BasicArrayList] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Util::BasicArrayList)) end
    end
    #BuiltinCommonInstructions::Standard - //nodeId=18770 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD18770GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_18770

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD18770GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_18770 = "Event - nodeId=N84306 - 18770 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(18770)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD18770GDNode
        end
        

        # throws Exception
        def process()
            GD18770GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            @gameGlobals.nodeArray[@gameGlobals.NODE_18775].process()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD18770GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            @gameGlobals.nodeArray[@gameGlobals.NODE_18775].processIndex(index3)
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD18770GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            @gameGlobals.nodeArray[@gameGlobals.NODE_18775].processMotion(motionGestureEvent, lastMotionGestureInput)
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD18770GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            @gameGlobals.nodeArray[@gameGlobals.NODE_18775].processGD(gameLayerArray)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD18770GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            @gameGlobals.nodeArray[@gameGlobals.NODE_18775].processReleased()
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=18890 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD18890GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_18890

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD18890GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_18890 = "Event - nodeId=N84426 - 18890 position=4 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(18890)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD18890GDNode
        end
        

        # throws Exception
        def process()
            GD18890GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            @gameGlobals.nodeArray[@gameGlobals.NODE_18895].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_18909].process()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD18890GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            @gameGlobals.nodeArray[@gameGlobals.NODE_18895].processIndex(index3)
            @gameGlobals.nodeArray[@gameGlobals.NODE_18909].processIndex(index3)
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD18890GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            @gameGlobals.nodeArray[@gameGlobals.NODE_18895].processMotion(motionGestureEvent, lastMotionGestureInput)
            @gameGlobals.nodeArray[@gameGlobals.NODE_18909].processMotion(motionGestureEvent, lastMotionGestureInput)
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD18890GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            @gameGlobals.nodeArray[@gameGlobals.NODE_18895].processGD(gameLayerArray)
            @gameGlobals.nodeArray[@gameGlobals.NODE_18909].processGD(gameLayerArray)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD18890GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            @gameGlobals.nodeArray[@gameGlobals.NODE_18895].processReleased()
            @gameGlobals.nodeArray[@gameGlobals.NODE_18909].processReleased()
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=18970 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD18970GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_18970

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD18970GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_18970 = "Event - nodeId=N84506 - 18970 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(18970)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD18970GDNode
        end
        

        # throws Exception
        def process()
            GD18970GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18975].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18993].process()
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>                @gameGlobals.nodeArray[@gameGlobals.NODE_19011].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19029].process()
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD18970GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18975].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18993].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19011].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19029].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD18970GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18975].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18993].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19011].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19029].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD18970GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18975].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18993].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19011].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19029].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD18970GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18975].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18993].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19011].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19029].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=19072 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD19072GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_19072

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD19072GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_19072 = "Event - nodeId=N84608 - 19072 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(19072)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD19072GDNode
        end
        

        # throws Exception
        def process()
            GD19072GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19077].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19095].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19113].process()
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD19072GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19077].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19095].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19113].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD19072GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19077].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19095].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19113].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD19072GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19077].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19095].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19113].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD19072GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19077].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19095].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19113].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=19652 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD19652GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_19652

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD19652GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_19652 = "Event - nodeId=N85188 - 19652 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(19652)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD19652GDNode
        end
        

        # throws Exception
        def process()
            GD19652GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD19652GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD19652GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19657].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19676].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>        

        # throws Exception
        def processGD(gameLayerArray)
            GD19652GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19657].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19676].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD19652GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19657].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19676].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=19743 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD19743GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_19743

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD19743GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_19743 = "Event - nodeId=N85279 - 19743 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(19743)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD19743GDNode
        end
        

        # throws Exception
        def process()
            GD19743GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19748].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>].process()
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD19743GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19748].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD19743GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19748].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD19743GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19748].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD19743GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19748].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=19810 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD19810GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_19810

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD19810GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_19810 = "Event - nodeId=N85346 - 19810 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(19810)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD19810GDNode
        end
        

        # throws Exception
        def process()
            GD19810GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19815].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19833].processCreate()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19855].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19833].processEnd()
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD19810GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19815].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19833].processCreate()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19855].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19833].processEnd()
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD19810GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19815].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19833].processCreate()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19855].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19833].processEnd()
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD19810GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19815].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19833].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19855].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19833].processEnd()
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD19810GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19815].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19855].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19833].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Group - //nodeId=19883 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD19883GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_19883

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD19883GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_19883 = "Event - nodeId=N85419 - 19883 position=16 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
        end
        

        def initialize()
            super(19883)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD19883GDNode
        end
        

        # throws Exception
        def process()
            GD19883GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD19883GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD19883GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD19883GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD19883GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            return true
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=20030 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD20030GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_20030

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD20030GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_20030 = "Event - nodeId=N85566 - 20030 position=19 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(20030)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD20030GDNode
        end
        

        # throws Exception
        def process()
            GD20030GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD20030GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD20030GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20035].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20049].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD20030GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20035].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20049].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD20030GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20035].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20049].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Group - //nodeId=20121 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD20121GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_20121

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD20121GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_20121 = "Event - nodeId=N85657 - 20121 position=20 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
        end
        

        def initialize()
            super(20121)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD20121GDNode
        end
        

        # throws Exception
        def process()
            GD20121GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD20121GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD20121GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD20121GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD20121GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            return true
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=20144 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD20144GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_20144

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD20144GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_20144 = "Event - nodeId=N85680 - 20144 position=21 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(20144)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD20144GDNode
        end
        

        # throws Exception
        def process()
            GD20144GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20149].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20168].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20182].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20196].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20232].processGD(@gameGlobals.tempGameLayerArray)
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD20144GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20149].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20168].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20182].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20196].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20232].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD20144GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20149].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20168].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20182].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20196].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20232].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD20144GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20149].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20168].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20182].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20196].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20232].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD20144GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20149].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20168].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20182].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20196].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20232].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=20354 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD20354GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_20354

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD20354GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_20354 = "Event - nodeId=N85890 - 20354 position=23 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(20354)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD20354GDNode
        end
        

        # throws Exception
        def process()
            GD20354GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20359].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20378].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20392].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20406].processGD(@gameGlobals.tempGameLayerArray)
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD20354GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20359].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20378].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20392].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20406].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD20354GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20359].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20378].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20392].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20406].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD20354GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20359].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20378].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20392].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20406].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD20354GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20359].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20378].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20392].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20406].processReleased()
                return true
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::ForEach - //nodeId=20432 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD20432GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_20432

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD20432GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_20432 = "Event - nodeId=N85968 - 20432 position=24 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable="
        end
        

        def initialize()
            super(20432)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD20432GDNode
        end
        

        # throws Exception
        def process()
            GD20432GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            gdGameLayerList = @globals.BulletGDGameLayerList
            self.processList(gdGameLayerList)
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD20432GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            return self.process()
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD20432GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            gdGameLayerList = @globals.BulletGDGameLayerList
            self.processList(gdGameLayerList)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processList(gdGameLayerList)
            _BulletGDGameLayer = nil
            index = 0
            while index &lt; gdGameLayerList.size()
                initialSize = gdGameLayerList.size()
                _BulletGDGameLayer = gdGameLayerList.get(index)
                @gameGlobals.tempGameLayerArray[9] = _BulletGDGameLayer
                @gameGlobals.nodeArray[@gameGlobals.NODE_20437].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20455].processGD(@gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size()
                    index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                end
                index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            end
        end
        java_overload :processList, 1, -&gt; { [::Org::Allbinary::Util::BasicArrayList] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Util::BasicArrayList)) end
    end
    #BuiltinCommonInstructions::ForEach - //nodeId=20520 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD20520GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_20520

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD20520GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_20520 = "Event - nodeId=N86056 - 20520 position=26 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable="
        end
        

        def initialize()
            super(20520)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD20520GDNode
        end
        

        # throws Exception
        def process()
            GD20520GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            gdGameLayerList = @globals.BombGDGameLayerList
            self.processList(gdGameLayerList)
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD20520GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            return self.process()
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD20520GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            gdGameLayerList = @globals.BombGDGameLayerList
            self.processList(gdGameLayerList)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processList(gdGameLayerList)
            _BombGDGameLayer = nil
            index = 0
            while index &lt; gdGameLayerList.size()
                initialSize = gdGameLayerList.size()
                _BombGDGameLayer = gdGameLayerList.get(index)
                @gameGlobals.tempGameLayerArray[16] = _BombGDGameLayer
                @gameGlobals.nodeArray[@gameGlobals.NODE_20525].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20543].processGD(@gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size()
                    index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                end
                index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            end
        end
        java_overload :processList, 1, -&gt; { [::Org::Allbinary::Util::BasicArrayList] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Util::BasicArrayList)) end
    end
    #BuiltinCommonInstructions::Standard - //nodeId=20543 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD20543GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_20543

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD20543GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_20543 = "Event - nodeId=N86079 - 20543 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(20543)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD20543GDNode
        end
        

        # throws Exception
        def process()
            GD20543GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20548].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20566].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20580].process()
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD20543GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20548].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20566].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20580].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD20543GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20548].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20566].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20580].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD20543GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20548].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20566].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20580].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD20543GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20548].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20566].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20580].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=20603 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD20603GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_20603

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD20603GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_20603 = "Event - nodeId=N86139 - 20603 position=27 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(20603)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD20603GDNode
        end
        

        # throws Exception
        def process()
            GD20603GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20608].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20627].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20641].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20655].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20673].processGD(@gameGlobals.tempGameLayerArray)
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD20603GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20608].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20627].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20641].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20655].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20673].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD20603GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20608].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20627].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20641].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20655].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20673].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD20603GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20608].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20627].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20641].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20655].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20673].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD20603GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20608].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20627].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20641].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20655].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20673].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=20722 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD20722GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_20722

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD20722GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_20722 = "Event - nodeId=N86258 - 20722 position=29 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(20722)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD20722GDNode
        end
        

        # throws Exception
        def process()
            GD20722GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20727].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20744].process()
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD20722GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20727].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20744].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD20722GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20727].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20744].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD20722GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20727].processGD(gameLayerArray)
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>                @gameGlobals.nodeArray[@gameGlobals.NODE_20744].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD20722GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20727].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20744].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=20744 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD20744GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_20744

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD20744GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_20744 = "Event - nodeId=N86280 - 20744 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(20744)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD20744GDNode
        end
        

        # throws Exception
        def process()
            GD20744GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20749].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20767].processCreate()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20789].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20767].processEnd()
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD20744GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20749].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20767].processCreate()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20789].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20767].processEnd()
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD20744GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20749].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20767].processCreate()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20789].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20767].processEnd()
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD20744GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20749].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20767].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20789].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20767].processEnd()
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD20744GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20749].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20789].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20767].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Group - //nodeId=20991 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD20991GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_20991

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD20991GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_20991 = "Event - nodeId=N86527 - 20991 position=32 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
        end
        

        def initialize()
            super(20991)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD20991GDNode
        end
        

        # throws Exception
        def process()
            GD20991GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD20991GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD20991GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD20991GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD20991GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            return true
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=21014 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD21014GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_21014

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD21014GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_21014 = "Event - nodeId=N86550 - 21014 position=33 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(21014)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD21014GDNode
        end
        

        # throws Exception
        def process()
            GD21014GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_21019].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_21037].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>].process()
            end
            return true
        end
        java_overload :process, 0
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>        

        # throws Exception
        def processIndex(index3)
            GD21014GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_21019].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_21037].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD21014GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_21019].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_21037].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD21014GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_21019].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_21037].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD21014GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_21019].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_21037].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Group - //nodeId=21072 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD21072GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_21072

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD21072GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_21072 = "Event - nodeId=N86608 - 21072 position=34 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
        end
        

        def initialize()
            super(21072)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD21072GDNode
        end
        

        # throws Exception
        def process()
            GD21072GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD21072GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD21072GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD21072GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD21072GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            return true
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Comment - //nodeId=21142 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD21142GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD21142GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
        end
        

        def initialize()
            super(21142)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD21142GDNode
        end
    end
    #BuiltinCommonInstructions::Standard - //nodeId=21172 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD21172GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_21172

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD21172GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_21172 = "Event - nodeId=N86708 - 21172 position=38 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(21172)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD21172GDNode
        end
        

        # throws Exception
        def process()
            GD21172GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            @gameGlobals.nodeArray[@gameGlobals.NODE_21177].process()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD21172GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            @gameGlobals.nodeArray[@gameGlobals.NODE_21177].processIndex(index3)
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD21172GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            @gameGlobals.nodeArray[@gameGlobals.NODE_21177].processMotion(motionGestureEvent, lastMotionGestureInput)
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD21172GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            @gameGlobals.nodeArray[@gameGlobals.NODE_21177].processGD(gameLayerArray)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>        

        # throws Exception
        def processReleased()
            GD21172GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            @gameGlobals.nodeArray[@gameGlobals.NODE_21177].processReleased()
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Group - //nodeId=21241 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD21241GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_21241

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD21241GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_21241 = "Event - nodeId=N86777 - 21241 position=39 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=true"
        end
        

        def initialize()
            super(21241)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes_GD21241GDNode
        end
    end

    def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
        @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
        @arrayUtil = ::Org::Allbinary::Util::ArrayUtil.getInstance()
        @smallIntegerSingletonFactory = ::Org::Allbinary::Logic::MathPackage::SmallIntegerSingletonFactory.getInstance()
        @gameTickDisplayInfoSingleton = ::Org::Allbinary::Graphics::Displayable::GameTickDisplayInfoSingleton.getInstance()
        @gameGlobalsFactory = ::Org::Allbinary::Canvas::GameGlobalsFactory.getInstance()
        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
        @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
        @gdObjectsFactory = ::Org::Allbinary::Game::Canvas::GD0GDObjectsFactory.getInstance()
        @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
        @imageResources = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationImageResources.getInstance()
        @NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> = GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> = GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> = GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> = GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_17722 = GD17722GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_17773 = GD17773GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_17801 = GD17801GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_17831 = GD17831GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_17910 = GD17910GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_18211 = GD18211GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_18241 = GD18241GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_18301 = GD18301GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_18551 = GD18551GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_18610 = GD18610GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_18701 = GD18701GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_18711 = GD18711GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_18770 = GD18770GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_18890 = GD18890GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_18970 = GD18970GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_19072 = GD19072GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_19652 = GD19652GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_19743 = GD19743GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_19810 = GD19810GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_19883 = GD19883GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_20030 = GD20030GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_20121 = GD20121GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_20144 = GD20144GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_20354 = GD20354GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_20432 = GD20432GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_20520 = GD20520GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_20543 = GD20543GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_20603 = GD20603GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_20722 = GD20722GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_20744 = GD20744GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_20991 = GD20991GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_21014 = GD21014GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_21072 = GD21072GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_21142 = GD21142GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_21172 = GD21172GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_21241 = GD21241GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
    end
    

    def self.getInstance()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD0BuiltIn0GDNodes.new()
        end
        return @@instance
    end
    

    def initialize()
        jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn0GDNodes
    end

    def self.instance()
        GD0BuiltIn0GDNodes.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD0BuiltIn0GDNodes.java_static_fields unless @java_static_fields_started
        @@instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@instance = ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GD0BuiltIn0GDNodes.java_static_fields
            return GD0BuiltIn0GDNodes.const_get(name, false) if GD0BuiltIn0GDNodes.const_defined?(name, false)
            return nil
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONArray, "org/json/me/JSONArray" unless const_defined?(:JSONArray, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
module ::Org; module Allbinary; module Canvas; autoload :GameGlobalsFactory, "org/allbinary/canvas/GameGlobalsFactory" unless const_defined?(:GameGlobalsFactory, false); end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD0LayoutUtil, "org/allbinary/game/canvas/GD0LayoutUtil" unless const_defined?(:GD0LayoutUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD0GDObjectsFactory, "org/allbinary/game/canvas/GD0GDObjectsFactory" unless const_defined?(:GD0GDObjectsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD0SpecialAnimationGlobals, "org/allbinary/game/canvas/GD0SpecialAnimationGlobals" unless const_defined?(:GD0SpecialAnimationGlobals, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD0SpecialAnimationImageResources, "org/allbinary/game/canvas/GD0SpecialAnimationImageResources" unless const_defined?(:GD0SpecialAnimationImageResources, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDExtensionGDNodes, "org/allbinary/game/canvas/GDExtensionGDNodes" unless const_defined?(:GDExtensionGDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :GDStructure, "org/allbinary/game/configuration/persistance/GDStructure" unless const_defined?(:GDStructure, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :CollidableCompositeLayer, "org/allbinary/game/layer/CollidableCompositeLayer" unless const_defined?(:CollidableCompositeLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDStrings, "org/allbinary/game/layout/GDStrings" unless const_defined?(:GDStrings, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObjectStrings, "org/allbinary/game/layout/GDObjectStrings" unless const_defined?(:GDObjectStrings, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Rand; autoload :MyRandomFactory, "org/allbinary/game/rand/MyRandomFactory" unless const_defined?(:MyRandomFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :MotionGestureInput, "org/allbinary/input/motion/gesture/MotionGestureInput" unless const_defined?(:MotionGestureInput, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :MotionGestureEvent, "org/allbinary/input/motion/gesture/observer/MotionGestureEvent" unless const_defined?(:MotionGestureEvent, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :SmallIntegerSingletonFactory, "org/allbinary/logic/math/SmallIntegerSingletonFactory" unless const_defined?(:SmallIntegerSingletonFactory, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Io; module FilePackage; autoload :FileSystem, "org/allbinary/logic/io/file/FileSystem" unless const_defined?(:FileSystem, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :TimeDelayHelper, "org/allbinary/time/TimeDelayHelper" unless const_defined?(:TimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false); end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end

begin
    GD0BuiltIn0GDNodes.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text># Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas.node.builtin

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/layout/GDNode"

module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin

#selectedNodeIdSet=7
class GD0BuiltIn1GDNodes
    attr_accessor :logUtil, :commonStrings, :nullUtil, :arrayUtil, :smallIntegerSingletonFactory, :gameTickDisplayInfoSingleton, :gameGlobalsFactory, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :gdObjectsFactory, :globals, :imageResources, :NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>, :NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>, :NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>, :NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>, :NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>, :NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>, :NODE_17658, :NODE_17688, :NODE_17859, :NODE_17956, :NODE_17979, :NODE_18127, :NODE_18188, :NODE_18375, :NODE_18397, :NODE_18456, :NODE_18935, :NODE_18965, :NODE_19029, :NODE_19136, :NODE_19166, :NODE_19206, :NODE_19236, :NODE_19296, :NODE_19356, :NODE_19416, :NODE_19476, :NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>, :NODE_19559, :NODE_19676, :NODE_19719, :NODE_19786, :NODE_19906, :NODE_19925, :NODE_19968, :NODE_19987, :NODE_20049, :NODE_20258, :NODE_20455, :NODE_20497, :NODE_20699, :NODE_20805, :NODE_20828, :NODE_20877, :NODE_21095, :NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>, :NODE_21267
    #BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17356"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
        end
        

        def initialize()
            super(</xsl:text><xsl:value-of select="$node17356"/><xsl:text>)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode
        end
    end
    #BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17386"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
        end
        

        def initialize()
            super(</xsl:text><xsl:value-of select="$node17386"/><xsl:text>)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode
        end
    end
    #BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17416"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> = "Event - nodeId=N82952 - </xsl:text><xsl:value-of select="$node17416"/><xsl:text> position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="
        end
        

        def initialize()
            super(</xsl:text><xsl:value-of select="$node17416"/><xsl:text>)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode
        end
        

        # throws Exception
        def process()
            GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            gdGameLayerList = @globals.LeftGDGameLayerList
            self.processList(gdGameLayerList)
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            return self.process()
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            gdGameLayerList = @globals.LeftGDGameLayerList
            self.processList(gdGameLayerList)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processList(gdGameLayerList)
            _LeftGDGameLayer = nil
            index = 0
            while index &lt; gdGameLayerList.size()
                initialSize = gdGameLayerList.size()
                _LeftGDGameLayer = gdGameLayerList.get(index)
                @gameGlobals.tempGameLayerArray[10] = _LeftGDGameLayer
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>].processGD(@gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size()
                    index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                end
                index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            end
        end
        java_overload :processList, 1, -&gt; { [::Org::Allbinary::Util::BasicArrayList] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Util::BasicArrayList)) end
    end
    #BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17506"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> = "Event - nodeId=N83042 - </xsl:text><xsl:value-of select="$node17506"/><xsl:text> position=5 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="
        end
        

        def initialize()
            super(</xsl:text><xsl:value-of select="$node17506"/><xsl:text>)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode
        end
        

        # throws Exception
        def process()
            GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            gdGameLayerList = @globals.FireGDGameLayerList
            self.processList(gdGameLayerList)
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>            return self.process()
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            gdGameLayerList = @globals.FireGDGameLayerList
            self.processList(gdGameLayerList)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processList(gdGameLayerList)
            _FireGDGameLayer = nil
            index = 0
            while index &lt; gdGameLayerList.size()
                initialSize = gdGameLayerList.size()
                _FireGDGameLayer = gdGameLayerList.get(index)
                @gameGlobals.tempGameLayerArray[12] = _FireGDGameLayer
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>].processGD(@gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size()
                    index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                end
                index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            end
        end
        java_overload :processList, 1, -&gt; { [::Org::Allbinary::Util::BasicArrayList] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Util::BasicArrayList)) end
    end
    #BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17596"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
        end
        

        def initialize()
            super(</xsl:text><xsl:value-of select="$node17596"/><xsl:text>)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode
        end
    end
    #BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node17626"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> = "Event - nodeId=N83162 - </xsl:text><xsl:value-of select="$node17626"/><xsl:text> position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true"
        end
        

        def initialize()
            super(</xsl:text><xsl:value-of select="$node17626"/><xsl:text>)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode
        end
    end
    #BuiltinCommonInstructions::Comment - //nodeId=17658 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD17658GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD17658GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
        end
        

        def initialize()
            super(17658)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD17658GDNode
        end
    end
    #BuiltinCommonInstructions::Standard - //nodeId=17688 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD17688GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_17688

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD17688GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_17688 = "Event - nodeId=N83224 - 17688 position=10 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true"
        end
        

        def initialize()
            super(17688)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD17688GDNode
        end
    end
    #BuiltinCommonInstructions::ForEach - //nodeId=17859 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD17859GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_17859

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD17859GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_17859 = "Event - nodeId=N83395 - 17859 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable="
        end
        

        def initialize()
            super(17859)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD17859GDNode
        end
        

        # throws Exception
        def process()
            GD17859GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            gdGameLayerList = @globals.BackgroundGDGameLayerList
            self.processList(gdGameLayerList)
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD17859GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            return self.process()
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD17859GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            gdGameLayerList = @globals.BackgroundGDGameLayerList
            self.processList(gdGameLayerList)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processList(gdGameLayerList)
            _BackgroundGDGameLayer = nil
            index = 0
            while index &lt; gdGameLayerList.size()
                initialSize = gdGameLayerList.size()
                _BackgroundGDGameLayer = gdGameLayerList.get(index)
                @gameGlobals.tempGameLayerArray[8] = _BackgroundGDGameLayer
                @gameGlobals.nodeArray[@gameGlobals.NODE_17864].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_17885].processGD(@gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size()
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>                    index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                end
                index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            end
        end
        java_overload :processList, 1, -&gt; { [::Org::Allbinary::Util::BasicArrayList] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Util::BasicArrayList)) end
    end
    #BuiltinCommonInstructions::Standard - //nodeId=17956 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD17956GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_17956

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD17956GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_17956 = "Event - nodeId=N83492 - 17956 position=13 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(17956)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD17956GDNode
        end
        

        # throws Exception
        def process()
            GD17956GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_17961].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_17979].process()
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD17956GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_17961].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_17979].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD17956GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_17961].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_17979].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD17956GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_17961].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_17979].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD17956GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_17961].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_17979].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::While - //nodeId=17979 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD17979GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :gdStrings, :EVENT_AS_STRING_17979, :iterationTotal

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD17979GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @gdStrings = ::Org::Allbinary::Game::Layout::GDStrings.getInstance()
            @EVENT_AS_STRING_17979 = "Event - nodeId=N83515 - 17979 position=1 totalRecursions=2 type=BuiltinCommonInstructions::While disable="
            @iterationTotal = 0 unless instance_variable_defined?(:@iterationTotal)
        end
        

        def initialize()
            super(17979)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD17979GDNode
        end
        

        # throws Exception
        def process()
            GD17979GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            @iterationTotal = 0
            while @gameGlobals.nodeArray[@gameGlobals.NODE_17981].process()
                @iterationTotal = ((jw = (@iterationTotal + 1)) &gt;= -9223372036854775808 &amp;&amp; jw &lt;= 9223372036854775807 ? jw : ((jw + 9223372036854775808) &amp; 18446744073709551615) - 9223372036854775808)
                if (@iterationTotal).remainder(10000) == 0
                    @logUtil.putF((@EVENT_AS_STRING_17979).java_text + (@gdStrings.LONG_RUNNING_WHILE_LOOP).java_text + (@iterationTotal).to_s, self, @commonStrings.PROCESS)
                end
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processCreate()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18027].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18045].processCreate()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18067].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18085].processCreate()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18107].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processEnd()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18045].processEnd()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18085].processEnd()
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD17979GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            @iterationTotal = 0
            while @gameGlobals.nodeArray[@gameGlobals.NODE_17981].processIndex(index3)
                @iterationTotal = ((jw = (@iterationTotal + 1)) &gt;= -9223372036854775808 &amp;&amp; jw &lt;= 9223372036854775807 ? jw : ((jw + 9223372036854775808) &amp; 18446744073709551615) - 9223372036854775808)
                if (@iterationTotal).remainder(10000) == 0
                    @logUtil.putF((@EVENT_AS_STRING_17979).java_text + (@gdStrings.LONG_RUNNING_WHILE_LOOP).java_text + (@iterationTotal).to_s, self, @commonStrings.PROCESS)
                end
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processCreate()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18027].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18045].processCreate()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18067].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18085].processCreate()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18107].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processEnd()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18045].processEnd()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18085].processEnd()
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD17979GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            @iterationTotal = 0
            while @gameGlobals.nodeArray[@gameGlobals.NODE_17981].processMotion(motionGestureEvent, lastMotionGestureInput)
                @iterationTotal = ((jw = (@iterationTotal + 1)) &gt;= -9223372036854775808 &amp;&amp; jw &lt;= 9223372036854775807 ? jw : ((jw + 9223372036854775808) &amp; 18446744073709551615) - 9223372036854775808)
                if (@iterationTotal).remainder(10000) == 0
                    @logUtil.putF((@EVENT_AS_STRING_17979).java_text + (@gdStrings.LONG_RUNNING_WHILE_LOOP).java_text + (@iterationTotal).to_s, self, @commonStrings.PROCESS)
                end
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processCreate()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18027].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18045].processCreate()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18067].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18085].processCreate()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18107].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processEnd()
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>                @gameGlobals.nodeArray[@gameGlobals.NODE_18045].processEnd()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18085].processEnd()
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD17979GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            @iterationTotal = 0
            while @gameGlobals.nodeArray[@gameGlobals.NODE_17981].processGD(gameLayerArray)
                @iterationTotal = ((jw = (@iterationTotal + 1)) &gt;= -9223372036854775808 &amp;&amp; jw &lt;= 9223372036854775807 ? jw : ((jw + 9223372036854775808) &amp; 18446744073709551615) - 9223372036854775808)
                if (@iterationTotal).remainder(10000) == 0
                    @logUtil.putF((@EVENT_AS_STRING_17979).java_text + (@gdStrings.LONG_RUNNING_WHILE_LOOP).java_text + (@iterationTotal).to_s, self, @commonStrings.PROCESS)
                end
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18027].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18045].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18067].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18085].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18107].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processEnd()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18045].processEnd()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18085].processEnd()
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
    end
    #BuiltinCommonInstructions::Standard - //nodeId=18127 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD18127GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_18127

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD18127GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_18127 = "Event - nodeId=N83663 - 18127 position=14 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(18127)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD18127GDNode
        end
        

        # throws Exception
        def process()
            GD18127GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            @gameGlobals.nodeArray[@gameGlobals.NODE_18132].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_18150].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_18168].process()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD18127GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            @gameGlobals.nodeArray[@gameGlobals.NODE_18132].processIndex(index3)
            @gameGlobals.nodeArray[@gameGlobals.NODE_18150].processIndex(index3)
            @gameGlobals.nodeArray[@gameGlobals.NODE_18168].processIndex(index3)
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD18127GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            @gameGlobals.nodeArray[@gameGlobals.NODE_18132].processMotion(motionGestureEvent, lastMotionGestureInput)
            @gameGlobals.nodeArray[@gameGlobals.NODE_18150].processMotion(motionGestureEvent, lastMotionGestureInput)
            @gameGlobals.nodeArray[@gameGlobals.NODE_18168].processMotion(motionGestureEvent, lastMotionGestureInput)
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD18127GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            @gameGlobals.nodeArray[@gameGlobals.NODE_18132].processGD(gameLayerArray)
            @gameGlobals.nodeArray[@gameGlobals.NODE_18150].processGD(gameLayerArray)
            @gameGlobals.nodeArray[@gameGlobals.NODE_18168].processGD(gameLayerArray)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD18127GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            @gameGlobals.nodeArray[@gameGlobals.NODE_18132].processReleased()
            @gameGlobals.nodeArray[@gameGlobals.NODE_18150].processReleased()
            @gameGlobals.nodeArray[@gameGlobals.NODE_18168].processReleased()
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Group - //nodeId=18188 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD18188GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_18188

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD18188GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_18188 = "Event - nodeId=N83724 - 18188 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
        end
        

        def initialize()
            super(18188)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD18188GDNode
        end
        

        # throws Exception
        def process()
            GD18188GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD18188GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD18188GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD18188GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD18188GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            return true
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=18375 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD18375GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_18375
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>
        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD18375GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_18375 = "Event - nodeId=N83911 - 18375 position=7 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(18375)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD18375GDNode
        end
        

        # throws Exception
        def process()
            GD18375GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18380].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18397].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18551].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18711].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18890].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18965].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19166].process()
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD18375GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18380].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18397].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18551].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18711].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18890].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18965].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19166].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD18375GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18380].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18397].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18551].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18711].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18890].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18965].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19166].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD18375GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18380].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18397].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18551].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18711].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18890].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18965].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19166].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD18375GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18380].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18397].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18551].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18711].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18890].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_18965].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19166].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::ForEach - //nodeId=18397 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD18397GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_18397

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD18397GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_18397 = "Event - nodeId=N83933 - 18397 position=1 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="
        end
        

        def initialize()
            super(18397)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD18397GDNode
        end
        

        # throws Exception
        def process()
            GD18397GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            gdGameLayerList = @globals.Invader1GDGameLayerList
            self.processList(gdGameLayerList)
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD18397GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            return self.process()
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD18397GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            gdGameLayerList = @globals.Invader1GDGameLayerList
            self.processList(gdGameLayerList)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processList(gdGameLayerList)
            _Invader1GDGameLayer = nil
            index = 0
            while index &lt; gdGameLayerList.size()
                initialSize = gdGameLayerList.size()
                _Invader1GDGameLayer = gdGameLayerList.get(index)
                @gameGlobals.tempGameLayerArray[4] = _Invader1GDGameLayer
                @gameGlobals.nodeArray[@gameGlobals.NODE_18402].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18420].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18438].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_18456].processGD(@gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size()
                    index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                end
                index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            end
        end
        java_overload :processList, 1, -&gt; { [::Org::Allbinary::Util::BasicArrayList] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Util::BasicArrayList)) end
    end
    #BuiltinCommonInstructions::Standard - //nodeId=18456 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD18456GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_18456

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD18456GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_18456 = "Event - nodeId=N83992 - 18456 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(18456)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD18456GDNode
        end
        

        # throws Exception
        def process()
            GD18456GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            @gameGlobals.nodeArray[@gameGlobals.NODE_18461].process()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD18456GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            @gameGlobals.nodeArray[@gameGlobals.NODE_18461].processIndex(index3)
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD18456GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            @gameGlobals.nodeArray[@gameGlobals.NODE_18461].processMotion(motionGestureEvent, lastMotionGestureInput)
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD18456GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            @gameGlobals.nodeArray[@gameGlobals.NODE_18461].processGD(gameLayerArray)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD18456GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            @gameGlobals.nodeArray[@gameGlobals.NODE_18461].processReleased()
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Comment - //nodeId=18935 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD18935GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD18935GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
        end
        

        def initialize()
            super(18935)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD18935GDNode
        end
    end
    #BuiltinCommonInstructions::ForEach - //nodeId=18965 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD18965GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_18965

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD18965GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_18965 = "Event - nodeId=N84501 - 18965 position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="
        end
        

        def initialize()
            super(18965)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD18965GDNode
        end
        

        # throws Exception
        def process()
            GD18965GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            size3 = @globals.EnemyGDGameLayerListOfList.size()
            index3 = 0
            while index3 &lt; size3
                gdGameLayerList = @globals.EnemyGDGameLayerListOfList.get(index3)
                self.processList(gdGameLayerList)
                index3 += 1
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD18965GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            return self.process()
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD18965GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            size3 = @globals.EnemyGDGameLayerListOfList.size()
            index3 = 0
            while index3 &lt; size3
                gdGameLayerList = @globals.EnemyGDGameLayerListOfList.get(index3)
                self.processList(gdGameLayerList)
                index3 += 1
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processList(gdGameLayerList)
            _EnemyGDGameLayer = nil
            index = 0
            while index &lt; gdGameLayerList.size()
                initialSize = gdGameLayerList.size()
                _EnemyGDGameLayer = gdGameLayerList.get(index)
                @gameGlobals.tempGameLayerArray[0] = _EnemyGDGameLayer
                @gameGlobals.nodeArray[@gameGlobals.NODE_18970].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19072].processGD(@gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size()
                    index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                end
                index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            end
        end
        java_overload :processList, 1, -&gt; { [::Org::Allbinary::Util::BasicArrayList] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Util::BasicArrayList)) end
    end
    #BuiltinCommonInstructions::Standard - //nodeId=19029 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD19029GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_19029

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19029GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_19029 = "Event - nodeId=N84565 - 19029 position=1 totalRecursions=3 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(19029)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19029GDNode
        end
        

        # throws Exception
        def process()
            GD19029GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19034].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19052].process()
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD19029GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19034].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19052].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD19029GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19034].processMotion(motionGestureEvent, lastMotionGestureInput)
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>                @gameGlobals.nodeArray[@gameGlobals.NODE_19052].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD19029GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19034].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19052].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD19029GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19034].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19052].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Comment - //nodeId=19136 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD19136GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19136GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
        end
        

        def initialize()
            super(19136)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19136GDNode
        end
    end
    #BuiltinCommonInstructions::Standard - //nodeId=19166 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD19166GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_19166

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19166GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_19166 = "Event - nodeId=N84702 - 19166 position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(19166)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19166GDNode
        end
        

        # throws Exception
        def process()
            GD19166GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19171].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19190].processGD(@gameGlobals.tempGameLayerArray)
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD19166GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19171].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19190].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD19166GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19171].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19190].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD19166GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19171].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19190].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD19166GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19171].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19190].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Comment - //nodeId=19206 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD19206GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19206GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
        end
        

        def initialize()
            super(19206)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19206GDNode
        end
    end
    #BuiltinCommonInstructions::Standard - //nodeId=19236 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD19236GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_19236

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19236GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_19236 = "Event - nodeId=N84772 - 19236 position=9 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(19236)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19236GDNode
        end
        

        # throws Exception
        def process()
            GD19236GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19241].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19259].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19277].process()
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD19236GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19241].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19259].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19277].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD19236GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19241].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19259].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19277].processMotion(motionGestureEvent, lastMotionGestureInput)
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD19236GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19241].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19259].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19277].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD19236GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19241].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19259].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19277].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=19296 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD19296GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_19296

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19296GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_19296 = "Event - nodeId=N84832 - 19296 position=10 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(19296)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19296GDNode
        end
        

        # throws Exception
        def process()
            GD19296GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19301].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19319].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19337].process()
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD19296GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19301].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19319].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19337].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD19296GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19301].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19319].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19337].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD19296GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19301].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19319].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19337].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD19296GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19301].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19319].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19337].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=19356 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD19356GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_19356

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19356GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_19356 = "Event - nodeId=N84892 - 19356 position=11 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(19356)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19356GDNode
        end
        

        # throws Exception
        def process()
            GD19356GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19361].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19379].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19397].process()
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD19356GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19361].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19379].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19397].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD19356GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19361].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19379].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19397].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD19356GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19361].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19379].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19397].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>            GD19356GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19361].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19379].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19397].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=19416 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD19416GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_19416

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19416GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_19416 = "Event - nodeId=N84952 - 19416 position=12 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(19416)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19416GDNode
        end
        

        # throws Exception
        def process()
            GD19416GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19421].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19439].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19457].process()
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD19416GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19421].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19439].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19457].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD19416GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19421].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19439].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19457].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD19416GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19421].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19439].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19457].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD19416GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19421].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19439].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19457].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=19476 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD19476GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_19476

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19476GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_19476 = "Event - nodeId=N85012 - 19476 position=13 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(19476)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19476GDNode
        end
        

        # throws Exception
        def process()
            GD19476GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19481].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19499].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19517].process()
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD19476GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19481].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19499].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19517].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD19476GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19481].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19499].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19517].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD19476GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19481].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19499].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19517].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD19476GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19481].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19499].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19517].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node19536"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>            @EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> = "Event - nodeId=N85072 - </xsl:text><xsl:value-of select="$node19536"/><xsl:text> position=14 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
        end
        

        def initialize()
            super(</xsl:text><xsl:value-of select="$node19536"/><xsl:text>)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode
        end
        

        # throws Exception
        def process()
            GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            return true
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=19559 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD19559GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_19559

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19559GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_19559 = "Event - nodeId=N85095 - 19559 position=15 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(19559)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19559GDNode
        end
        

        # throws Exception
        def process()
            GD19559GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD19559GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD19559GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19564].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19578].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19592].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19606].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19620].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19634].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19652].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19719].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19786].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD19559GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19564].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19578].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19592].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19606].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19620].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19634].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19652].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19719].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19786].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD19559GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19564].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19578].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19592].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19606].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19620].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19634].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19652].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19719].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19786].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=19676 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD19676GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_19676

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19676GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_19676 = "Event - nodeId=N85212 - 19676 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(19676)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19676GDNode
        end
        

        # throws Exception
        def process()
            GD19676GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19681].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19699].process()
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD19676GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19681].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19699].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD19676GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19681].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19699].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD19676GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19681].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19699].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD19676GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19681].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19699].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=19719 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD19719GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_19719

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19719GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_19719 = "Event - nodeId=N85255 - 19719 position=2 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(19719)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19719GDNode
        end
        

        # throws Exception
        def process()
            GD19719GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD19719GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD19719GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19724].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19743].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD19719GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19724].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19743].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD19719GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19724].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19743].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=19786 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD19786GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_19786

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19786GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_19786 = "Event - nodeId=N85322 - 19786 position=3 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(19786)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19786GDNode
        end
        

        # throws Exception
        def process()
            GD19786GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD19786GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD19786GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19791].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19810].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD19786GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19791].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19810].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD19786GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19791].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19810].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=19906 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD19906GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_19906

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19906GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_19906 = "Event - nodeId=N85442 - 19906 position=17 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>        end
        

        def initialize()
            super(19906)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19906GDNode
        end
        

        # throws Exception
        def process()
            GD19906GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD19906GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD19906GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19911].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19925].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD19906GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19911].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19925].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD19906GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19911].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19925].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=19925 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD19925GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_19925

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19925GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_19925 = "Event - nodeId=N85461 - 19925 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(19925)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19925GDNode
        end
        

        # throws Exception
        def process()
            GD19925GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19930].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19948].process()
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD19925GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19930].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19948].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD19925GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19930].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19948].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD19925GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19930].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19948].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD19925GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19930].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_19948].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=19968 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD19968GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_19968

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19968GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_19968 = "Event - nodeId=N85504 - 19968 position=18 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(19968)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19968GDNode
        end
        

        # throws Exception
        def process()
            GD19968GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD19968GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD19968GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19973].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19987].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD19968GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19973].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_19987].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD19968GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19973].processReleased()
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>                @gameGlobals.nodeArray[@gameGlobals.NODE_19987].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=19987 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD19987GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_19987

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19987GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_19987 = "Event - nodeId=N85523 - 19987 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(19987)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD19987GDNode
        end
        

        # throws Exception
        def process()
            GD19987GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19992].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20010].process()
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD19987GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19992].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20010].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD19987GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19992].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20010].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD19987GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19992].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20010].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD19987GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19992].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20010].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=20049 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD20049GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_20049

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD20049GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_20049 = "Event - nodeId=N85585 - 20049 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(20049)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD20049GDNode
        end
        

        # throws Exception
        def process()
            GD20049GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20054].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20072].processCreate()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20094].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20072].processEnd()
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD20049GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20054].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20072].processCreate()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20094].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20072].processEnd()
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD20049GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20054].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20072].processCreate()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20094].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20072].processEnd()
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD20049GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20054].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20072].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20094].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20072].processEnd()
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD20049GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20054].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20094].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20072].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=20258 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD20258GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_20258

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD20258GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_20258 = "Event - nodeId=N85794 - 20258 position=22 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(20258)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD20258GDNode
        end
        

        # throws Exception
        def process()
            GD20258GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20263].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20282].processGD(@gameGlobals.tempGameLayerArray)
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>                @gameGlobals.nodeArray[@gameGlobals.NODE_20296].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20328].processGD(@gameGlobals.tempGameLayerArray)
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD20258GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20263].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20282].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20296].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20328].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD20258GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20263].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20282].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20296].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20328].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD20258GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20263].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20282].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20296].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20328].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD20258GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20263].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20282].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20296].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20328].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=20455 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD20455GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_20455

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD20455GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_20455 = "Event - nodeId=N85991 - 20455 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(20455)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD20455GDNode
        end
        

        # throws Exception
        def process()
            GD20455GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20460].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20478].process()
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD20455GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20460].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20478].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD20455GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20460].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20478].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD20455GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20460].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20478].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD20455GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20460].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20478].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Group - //nodeId=20497 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD20497GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_20497

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD20497GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_20497 = "Event - nodeId=N86033 - 20497 position=25 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
        end
        

        def initialize()
            super(20497)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD20497GDNode
        end
        

        # throws Exception
        def process()
            GD20497GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD20497GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD20497GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
</xsl:text>
</xsl:template>

<xsl:template name="fragment32">
<xsl:text>        

        # throws Exception
        def processGD(gameLayerArray)
            GD20497GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD20497GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            return true
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Group - //nodeId=20699 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD20699GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_20699

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD20699GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_20699 = "Event - nodeId=N86235 - 20699 position=28 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
        end
        

        def initialize()
            super(20699)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD20699GDNode
        end
        

        # throws Exception
        def process()
            GD20699GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD20699GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD20699GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD20699GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD20699GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            return true
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::ForEach - //nodeId=20805 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD20805GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_20805

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD20805GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_20805 = "Event - nodeId=N86341 - 20805 position=30 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable="
        end
        

        def initialize()
            super(20805)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD20805GDNode
        end
        

        # throws Exception
        def process()
            GD20805GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            gdGameLayerList = @globals.UFOGDGameLayerList
            self.processList(gdGameLayerList)
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD20805GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            return self.process()
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD20805GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            gdGameLayerList = @globals.UFOGDGameLayerList
            self.processList(gdGameLayerList)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processList(gdGameLayerList)
            _UFOGDGameLayer = nil
            index = 0
            while index &lt; gdGameLayerList.size()
                initialSize = gdGameLayerList.size()
                _UFOGDGameLayer = gdGameLayerList.get(index)
                @gameGlobals.tempGameLayerArray[15] = _UFOGDGameLayer
                @gameGlobals.nodeArray[@gameGlobals.NODE_20810].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20828].processGD(@gameGlobals.tempGameLayerArray)
                if initialSize &gt; gdGameLayerList.size()
                    index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                end
                index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
            end
        end
        java_overload :processList, 1, -&gt; { [::Org::Allbinary::Util::BasicArrayList] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Util::BasicArrayList)) end
    end
    #BuiltinCommonInstructions::Standard - //nodeId=20828 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD20828GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_20828

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD20828GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_20828 = "Event - nodeId=N86364 - 20828 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(20828)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD20828GDNode
        end
        

        # throws Exception
        def process()
            GD20828GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20833].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20847].process()
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD20828GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20833].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20847].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD20828GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20833].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20847].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
</xsl:text>
</xsl:template>

<xsl:template name="fragment33">
<xsl:text>        

        # throws Exception
        def processGD(gameLayerArray)
            GD20828GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20833].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20847].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD20828GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20833].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20847].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=20877 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD20877GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_20877

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD20877GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_20877 = "Event - nodeId=N86413 - 20877 position=31 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(20877)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD20877GDNode
        end
        

        # throws Exception
        def process()
            GD20877GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20882].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20901].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20915].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20929].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20947].processGD(@gameGlobals.tempGameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20965].processGD(@gameGlobals.tempGameLayerArray)
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD20877GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20882].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20901].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20915].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20929].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20947].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20965].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD20877GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20882].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20901].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20915].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20929].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20947].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20965].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD20877GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20882].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20901].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20915].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20929].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20947].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_20965].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD20877GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20882].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20901].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20915].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20929].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20947].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_20965].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=21095 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD21095GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_21095

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD21095GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_21095 = "Event - nodeId=N86631 - 21095 position=35 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(21095)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD21095GDNode
        end
        

        # throws Exception
        def process()
            GD21095GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            @gameGlobals.nodeArray[@gameGlobals.NODE_21100].process()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD21095GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            @gameGlobals.nodeArray[@gameGlobals.NODE_21100].processIndex(index3)
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD21095GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            @gameGlobals.nodeArray[@gameGlobals.NODE_21100].processMotion(motionGestureEvent, lastMotionGestureInput)
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD21095GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            @gameGlobals.nodeArray[@gameGlobals.NODE_21100].processGD(gameLayerArray)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
</xsl:text>
</xsl:template>

<xsl:template name="fragment34">
<xsl:text>            GD21095GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            @gameGlobals.nodeArray[@gameGlobals.NODE_21100].processReleased()
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node21119"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> = "Event - nodeId=N86655 - </xsl:text><xsl:value-of select="$node21119"/><xsl:text> position=36 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
        end
        

        def initialize()
            super(</xsl:text><xsl:value-of select="$node21119"/><xsl:text>)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode
        end
        

        # throws Exception
        def process()
            GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            return true
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=21267 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD21267GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_21267

        def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD21267GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_21267 = "Event - nodeId=N86803 - 21267 position=40 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(21267)
            jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes_GD21267GDNode
        end
        

        # throws Exception
        def process()
            GD21267GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            @gameGlobals.nodeArray[@gameGlobals.NODE_21272].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_21290].process()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD21267GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            @gameGlobals.nodeArray[@gameGlobals.NODE_21272].processIndex(index3)
            @gameGlobals.nodeArray[@gameGlobals.NODE_21290].processIndex(index3)
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD21267GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            @gameGlobals.nodeArray[@gameGlobals.NODE_21272].processMotion(motionGestureEvent, lastMotionGestureInput)
            @gameGlobals.nodeArray[@gameGlobals.NODE_21290].processMotion(motionGestureEvent, lastMotionGestureInput)
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD21267GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            @gameGlobals.nodeArray[@gameGlobals.NODE_21272].processGD(gameLayerArray)
            @gameGlobals.nodeArray[@gameGlobals.NODE_21290].processGD(gameLayerArray)
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD21267GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            @gameGlobals.nodeArray[@gameGlobals.NODE_21272].processReleased()
            @gameGlobals.nodeArray[@gameGlobals.NODE_21290].processReleased()
            return false
        end
        java_overload :processReleased, 0
    end

    def jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
        @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
        @arrayUtil = ::Org::Allbinary::Util::ArrayUtil.getInstance()
        @smallIntegerSingletonFactory = ::Org::Allbinary::Logic::MathPackage::SmallIntegerSingletonFactory.getInstance()
        @gameTickDisplayInfoSingleton = ::Org::Allbinary::Graphics::Displayable::GameTickDisplayInfoSingleton.getInstance()
        @gameGlobalsFactory = ::Org::Allbinary::Canvas::GameGlobalsFactory.getInstance()
        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
        @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
        @gdObjectsFactory = ::Org::Allbinary::Game::Canvas::GD0GDObjectsFactory.getInstance()
        @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
        @imageResources = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationImageResources.getInstance()
        @NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text> = GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text> = GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> = GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> = GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text> = GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> = GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
</xsl:text>
</xsl:template>

<xsl:template name="fragment35">
<xsl:text>        @NODE_17658 = GD17658GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_17688 = GD17688GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_17859 = GD17859GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_17956 = GD17956GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_17979 = GD17979GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_18127 = GD18127GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_18188 = GD18188GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_18375 = GD18375GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_18397 = GD18397GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_18456 = GD18456GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_18935 = GD18935GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_18965 = GD18965GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_19029 = GD19029GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_19136 = GD19136GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_19166 = GD19166GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_19206 = GD19206GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_19236 = GD19236GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_19296 = GD19296GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_19356 = GD19356GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_19416 = GD19416GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_19476 = GD19476GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> = GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_19559 = GD19559GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_19676 = GD19676GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_19719 = GD19719GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_19786 = GD19786GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_19906 = GD19906GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_19925 = GD19925GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_19968 = GD19968GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_19987 = GD19987GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_20049 = GD20049GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_20258 = GD20258GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_20455 = GD20455GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_20497 = GD20497GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_20699 = GD20699GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_20805 = GD20805GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_20828 = GD20828GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_20877 = GD20877GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_21095 = GD21095GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> = GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_21267 = GD21267GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
    end
    

    def self.getInstance()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD0BuiltIn1GDNodes.new()
        end
        return @@instance
    end
    

    def initialize()
        jfields_org_allbinary_game_canvas_node_builtin_GD0BuiltIn1GDNodes
    end

    def self.instance()
        GD0BuiltIn1GDNodes.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD0BuiltIn1GDNodes.java_static_fields unless @java_static_fields_started
        @@instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@instance = ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GD0BuiltIn1GDNodes.java_static_fields
            return GD0BuiltIn1GDNodes.const_get(name, false) if GD0BuiltIn1GDNodes.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONArray, "org/json/me/JSONArray" unless const_defined?(:JSONArray, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
module ::Org; module Allbinary; module Canvas; autoload :GameGlobalsFactory, "org/allbinary/canvas/GameGlobalsFactory" unless const_defined?(:GameGlobalsFactory, false); end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD0LayoutUtil, "org/allbinary/game/canvas/GD0LayoutUtil" unless const_defined?(:GD0LayoutUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD0GDObjectsFactory, "org/allbinary/game/canvas/GD0GDObjectsFactory" unless const_defined?(:GD0GDObjectsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD0SpecialAnimationGlobals, "org/allbinary/game/canvas/GD0SpecialAnimationGlobals" unless const_defined?(:GD0SpecialAnimationGlobals, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD0SpecialAnimationImageResources, "org/allbinary/game/canvas/GD0SpecialAnimationImageResources" unless const_defined?(:GD0SpecialAnimationImageResources, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDExtensionGDNodes, "org/allbinary/game/canvas/GDExtensionGDNodes" unless const_defined?(:GDExtensionGDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :GDStructure, "org/allbinary/game/configuration/persistance/GDStructure" unless const_defined?(:GDStructure, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :CollidableCompositeLayer, "org/allbinary/game/layer/CollidableCompositeLayer" unless const_defined?(:CollidableCompositeLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment36">
<xsl:text>module ::Org; module Allbinary; module Game; module Layout; autoload :GDStrings, "org/allbinary/game/layout/GDStrings" unless const_defined?(:GDStrings, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObjectStrings, "org/allbinary/game/layout/GDObjectStrings" unless const_defined?(:GDObjectStrings, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Rand; autoload :MyRandomFactory, "org/allbinary/game/rand/MyRandomFactory" unless const_defined?(:MyRandomFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :MotionGestureInput, "org/allbinary/input/motion/gesture/MotionGestureInput" unless const_defined?(:MotionGestureInput, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :MotionGestureEvent, "org/allbinary/input/motion/gesture/observer/MotionGestureEvent" unless const_defined?(:MotionGestureEvent, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :SmallIntegerSingletonFactory, "org/allbinary/logic/math/SmallIntegerSingletonFactory" unless const_defined?(:SmallIntegerSingletonFactory, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Io; module FilePackage; autoload :FileSystem, "org/allbinary/logic/io/file/FileSystem" unless const_defined?(:FileSystem, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :TimeDelayHelper, "org/allbinary/time/TimeDelayHelper" unless const_defined?(:TimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false); end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end

begin
    GD0BuiltIn1GDNodes.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

</xsl:text>
</xsl:template>

<xsl:template name="fragment37">
<xsl:text># Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas.node.builtin

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/layout/GDNode"

module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin

#selectedNodeIdSet=4
class GD1BuiltIn0GDNodes
    attr_accessor :logUtil, :commonStrings, :nullUtil, :arrayUtil, :smallIntegerSingletonFactory, :gameTickDisplayInfoSingleton, :gameGlobalsFactory, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :gdObjectsFactory, :globals, :imageResources, :NODE_22250, :NODE_22424
    #BuiltinCommonInstructions::Standard - //nodeId=22250 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD22250GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_22250

        def jfields_org_allbinary_game_canvas_node_builtin_GD1BuiltIn0GDNodes_GD22250GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD1SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_22250 = "Event - nodeId=N87786 - 22250 position=1 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(22250)
            jfields_org_allbinary_game_canvas_node_builtin_GD1BuiltIn0GDNodes_GD22250GDNode
        end
        

        # throws Exception
        def process()
            GD22250GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_22255].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_22266].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_22284].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_22302].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_22320].process()
                @gameGlobals.nodeArray[@gameGlobals.NODE_22338].process()
            end
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD22250GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_22255].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_22266].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_22284].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_22302].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_22320].processIndex(index3)
                @gameGlobals.nodeArray[@gameGlobals.NODE_22338].processIndex(index3)
            end
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD22250GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_22255].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_22266].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_22284].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_22302].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_22320].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_22338].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD22250GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_22255].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_22266].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_22284].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_22302].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_22320].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_22338].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD22250GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_22255].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_22266].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_22284].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_22302].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_22320].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_22338].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end
    #BuiltinCommonInstructions::Standard - //nodeId=22424 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD22424GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_22424

        def jfields_org_allbinary_game_canvas_node_builtin_GD1BuiltIn0GDNodes_GD22424GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD1SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_22424 = "Event - nodeId=N87960 - 22424 position=4 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(22424)
            jfields_org_allbinary_game_canvas_node_builtin_GD1BuiltIn0GDNodes_GD22424GDNode
        end
        

        # throws Exception
        def process()
            GD22424GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD22424GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD22424GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_22429].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_22440].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD22424GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_22429].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_22440].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD22424GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_22429].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_22440].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end

    def jfields_org_allbinary_game_canvas_node_builtin_GD1BuiltIn0GDNodes
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
        @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment38">
<xsl:text>        @arrayUtil = ::Org::Allbinary::Util::ArrayUtil.getInstance()
        @smallIntegerSingletonFactory = ::Org::Allbinary::Logic::MathPackage::SmallIntegerSingletonFactory.getInstance()
        @gameTickDisplayInfoSingleton = ::Org::Allbinary::Graphics::Displayable::GameTickDisplayInfoSingleton.getInstance()
        @gameGlobalsFactory = ::Org::Allbinary::Canvas::GameGlobalsFactory.getInstance()
        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
        @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
        @gdObjectsFactory = ::Org::Allbinary::Game::Canvas::GD1GDObjectsFactory.getInstance()
        @globals = ::Org::Allbinary::Game::Canvas::GD1SpecialAnimationGlobals.getInstance()
        @imageResources = ::Org::Allbinary::Game::Canvas::GD1SpecialAnimationImageResources.getInstance()
        @NODE_22250 = GD22250GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_22424 = GD22424GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
    end
    

    def self.getInstance()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD1BuiltIn0GDNodes.new()
        end
        return @@instance
    end
    

    def initialize()
        jfields_org_allbinary_game_canvas_node_builtin_GD1BuiltIn0GDNodes
    end

    def self.instance()
        GD1BuiltIn0GDNodes.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD1BuiltIn0GDNodes.java_static_fields unless @java_static_fields_started
        @@instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@instance = ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GD1BuiltIn0GDNodes.java_static_fields
            return GD1BuiltIn0GDNodes.const_get(name, false) if GD1BuiltIn0GDNodes.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONArray, "org/json/me/JSONArray" unless const_defined?(:JSONArray, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
module ::Org; module Allbinary; module Canvas; autoload :GameGlobalsFactory, "org/allbinary/canvas/GameGlobalsFactory" unless const_defined?(:GameGlobalsFactory, false); end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD1LayoutUtil, "org/allbinary/game/canvas/GD1LayoutUtil" unless const_defined?(:GD1LayoutUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD1GDObjectsFactory, "org/allbinary/game/canvas/GD1GDObjectsFactory" unless const_defined?(:GD1GDObjectsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD1SpecialAnimationGlobals, "org/allbinary/game/canvas/GD1SpecialAnimationGlobals" unless const_defined?(:GD1SpecialAnimationGlobals, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD1SpecialAnimationImageResources, "org/allbinary/game/canvas/GD1SpecialAnimationImageResources" unless const_defined?(:GD1SpecialAnimationImageResources, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDExtensionGDNodes, "org/allbinary/game/canvas/GDExtensionGDNodes" unless const_defined?(:GDExtensionGDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :GDStructure, "org/allbinary/game/configuration/persistance/GDStructure" unless const_defined?(:GDStructure, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :CollidableCompositeLayer, "org/allbinary/game/layer/CollidableCompositeLayer" unless const_defined?(:CollidableCompositeLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDStrings, "org/allbinary/game/layout/GDStrings" unless const_defined?(:GDStrings, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObjectStrings, "org/allbinary/game/layout/GDObjectStrings" unless const_defined?(:GDObjectStrings, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Rand; autoload :MyRandomFactory, "org/allbinary/game/rand/MyRandomFactory" unless const_defined?(:MyRandomFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :MotionGestureInput, "org/allbinary/input/motion/gesture/MotionGestureInput" unless const_defined?(:MotionGestureInput, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :MotionGestureEvent, "org/allbinary/input/motion/gesture/observer/MotionGestureEvent" unless const_defined?(:MotionGestureEvent, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :SmallIntegerSingletonFactory, "org/allbinary/logic/math/SmallIntegerSingletonFactory" unless const_defined?(:SmallIntegerSingletonFactory, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Io; module FilePackage; autoload :FileSystem, "org/allbinary/logic/io/file/FileSystem" unless const_defined?(:FileSystem, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :TimeDelayHelper, "org/allbinary/time/TimeDelayHelper" unless const_defined?(:TimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false); end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end

begin
    GD1BuiltIn0GDNodes.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

</xsl:text>
</xsl:template>

<xsl:template name="fragment39">
<xsl:text># Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas.node.builtin

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/layout/GDNode"

module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin

#selectedNodeIdSet=7
class GD1BuiltIn1GDNodes
    attr_accessor :logUtil, :commonStrings, :nullUtil, :arrayUtil, :smallIntegerSingletonFactory, :gameTickDisplayInfoSingleton, :gameGlobalsFactory, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :gdObjectsFactory, :globals, :imageResources, :NODE_22357, :NODE_22387
    #BuiltinCommonInstructions::Comment - //nodeId=22357 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD22357GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals

        def jfields_org_allbinary_game_canvas_node_builtin_GD1BuiltIn1GDNodes_GD22357GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD1SpecialAnimationGlobals.getInstance()
        end
        

        def initialize()
            super(22357)
            jfields_org_allbinary_game_canvas_node_builtin_GD1BuiltIn1GDNodes_GD22357GDNode
        end
    end
    #BuiltinCommonInstructions::Standard - //nodeId=22387 - //BuiltinCommonInstructions - //Event - //repeatExpression=
    class GD22387GDNode &lt; ::Org::Allbinary::Game::Layout::GDNode
        attr_accessor :nullUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :EVENT_AS_STRING_22387

        def jfields_org_allbinary_game_canvas_node_builtin_GD1BuiltIn1GDNodes_GD22387GDNode
            @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
            @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
            @globals = ::Org::Allbinary::Game::Canvas::GD1SpecialAnimationGlobals.getInstance()
            @EVENT_AS_STRING_22387 = "Event - nodeId=N87923 - 22387 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
        end
        

        def initialize()
            super(22387)
            jfields_org_allbinary_game_canvas_node_builtin_GD1BuiltIn1GDNodes_GD22387GDNode
        end
        

        # throws Exception
        def process()
            GD22387GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :process, 0
        

        # throws Exception
        def processIndex(index3)
            GD22387GDNode.superclass.java_super_method(:processStats, 0).bind(self).call()
            return true
        end
        java_overload :processIndex, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
        

        # throws Exception
        def processMotion(motionGestureEvent, lastMotionGestureInput)
            GD22387GDNode.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_22392].processMotion(motionGestureEvent, lastMotionGestureInput)
                @gameGlobals.nodeArray[@gameGlobals.NODE_22406].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            return true
        end
        java_overload :processMotion, 2, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent, ::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Input::Motion::Gesture::MotionGestureInput)) end
        

        # throws Exception
        def processGD(gameLayerArray)
            GD22387GDNode.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_22392].processGD(gameLayerArray)
                @gameGlobals.nodeArray[@gameGlobals.NODE_22406].processGD(gameLayerArray)
            end
            return true
        end
        java_overload :processGD, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
        

        # throws Exception
        def processReleased()
            GD22387GDNode.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_22392].processReleased()
                @gameGlobals.nodeArray[@gameGlobals.NODE_22406].processReleased()
                return true
            end
            return false
        end
        java_overload :processReleased, 0
    end

    def jfields_org_allbinary_game_canvas_node_builtin_GD1BuiltIn1GDNodes
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
        @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
        @arrayUtil = ::Org::Allbinary::Util::ArrayUtil.getInstance()
        @smallIntegerSingletonFactory = ::Org::Allbinary::Logic::MathPackage::SmallIntegerSingletonFactory.getInstance()
        @gameTickDisplayInfoSingleton = ::Org::Allbinary::Graphics::Displayable::GameTickDisplayInfoSingleton.getInstance()
        @gameGlobalsFactory = ::Org::Allbinary::Canvas::GameGlobalsFactory.getInstance()
        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
        @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
        @gdObjectsFactory = ::Org::Allbinary::Game::Canvas::GD1GDObjectsFactory.getInstance()
        @globals = ::Org::Allbinary::Game::Canvas::GD1SpecialAnimationGlobals.getInstance()
        @imageResources = ::Org::Allbinary::Game::Canvas::GD1SpecialAnimationImageResources.getInstance()
        @NODE_22357 = GD22357GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @NODE_22387 = GD22387GDNode.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
    end
    

    def self.getInstance()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD1BuiltIn1GDNodes.new()
        end
        return @@instance
    end
    

    def initialize()
        jfields_org_allbinary_game_canvas_node_builtin_GD1BuiltIn1GDNodes
    end

    def self.instance()
        GD1BuiltIn1GDNodes.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD1BuiltIn1GDNodes.java_static_fields unless @java_static_fields_started
        @@instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@instance = ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GD1BuiltIn1GDNodes.java_static_fields
            return GD1BuiltIn1GDNodes.const_get(name, false) if GD1BuiltIn1GDNodes.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONArray, "org/json/me/JSONArray" unless const_defined?(:JSONArray, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
module ::Org; module Allbinary; module Canvas; autoload :GameGlobalsFactory, "org/allbinary/canvas/GameGlobalsFactory" unless const_defined?(:GameGlobalsFactory, false); end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD1LayoutUtil, "org/allbinary/game/canvas/GD1LayoutUtil" unless const_defined?(:GD1LayoutUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD1GDObjectsFactory, "org/allbinary/game/canvas/GD1GDObjectsFactory" unless const_defined?(:GD1GDObjectsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD1SpecialAnimationGlobals, "org/allbinary/game/canvas/GD1SpecialAnimationGlobals" unless const_defined?(:GD1SpecialAnimationGlobals, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD1SpecialAnimationImageResources, "org/allbinary/game/canvas/GD1SpecialAnimationImageResources" unless const_defined?(:GD1SpecialAnimationImageResources, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDExtensionGDNodes, "org/allbinary/game/canvas/GDExtensionGDNodes" unless const_defined?(:GDExtensionGDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :GDStructure, "org/allbinary/game/configuration/persistance/GDStructure" unless const_defined?(:GDStructure, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :CollidableCompositeLayer, "org/allbinary/game/layer/CollidableCompositeLayer" unless const_defined?(:CollidableCompositeLayer, false); end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment40">
<xsl:text>module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDStrings, "org/allbinary/game/layout/GDStrings" unless const_defined?(:GDStrings, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObjectStrings, "org/allbinary/game/layout/GDObjectStrings" unless const_defined?(:GDObjectStrings, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Rand; autoload :MyRandomFactory, "org/allbinary/game/rand/MyRandomFactory" unless const_defined?(:MyRandomFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :MotionGestureInput, "org/allbinary/input/motion/gesture/MotionGestureInput" unless const_defined?(:MotionGestureInput, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :MotionGestureEvent, "org/allbinary/input/motion/gesture/observer/MotionGestureEvent" unless const_defined?(:MotionGestureEvent, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :SmallIntegerSingletonFactory, "org/allbinary/logic/math/SmallIntegerSingletonFactory" unless const_defined?(:SmallIntegerSingletonFactory, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Io; module FilePackage; autoload :FileSystem, "org/allbinary/logic/io/file/FileSystem" unless const_defined?(:FileSystem, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :TimeDelayHelper, "org/allbinary/time/TimeDelayHelper" unless const_defined?(:TimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false); end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end

begin
    GD1BuiltIn1GDNodes.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
