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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/special/SpecialAnimation"

module ::Org; module Allbinary; module Game; module Canvas

#LayoutOtherEvent name=Phase1
class GD0SpecialAnimationOtherEventGDNodes &lt; ::Org::Allbinary::Animation::Special::SpecialAnimation
    attr_accessor :stringUtil, :nullUtil, :arrayUtil, :gameTickDisplayInfoSingleton, :smallIntegerSingletonFactory, :objectStrings, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :gdObjectsFactory, :imageResources, :resources

    def jfields_org_allbinary_game_canvas_GD0SpecialAnimationOtherEventGDNodes
        @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
        @arrayUtil = ::Org::Allbinary::Util::ArrayUtil.getInstance()
        @gameTickDisplayInfoSingleton = ::Org::Allbinary::Graphics::Displayable::GameTickDisplayInfoSingleton.getInstance()
        @smallIntegerSingletonFactory = ::Org::Allbinary::Logic::MathPackage::SmallIntegerSingletonFactory.getInstance()
        @objectStrings = ::Org::Allbinary::Game::Layout::GDObjectStrings.getInstance()
        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        @gameGlobals = GDGameGlobals.getInstance()
        @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
        @globals = GD0SpecialAnimationGlobals.getInstance()
        @gdObjectsFactory = GD0GDObjectsFactory.getInstance()
        @imageResources = GD0SpecialAnimationImageResources.getInstance()
        @resources = GD0SpecialAnimationGDResources.getInstance()
    end
    

    def self.getInstance()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD0SpecialAnimationOtherEventGDNodes.new()
        end
        return @@instance
    end
    

    def initialize()
        super(::Org::Allbinary::Animation::AnimationBehavior.getInstance())
        jfields_org_allbinary_game_canvas_GD0SpecialAnimationOtherEventGDNodes
        begin
            @logUtil.putF(@commonStrings.START, self, @commonStrings.CONSTRUCTOR)
            scale = GD0LayoutUtil.getInstance().scale
            scaleLayout = 1
            scaleTouchButtons = 1.0
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17091"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17114"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17416"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17461"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17506"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17551"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17626"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_17688] != nil
                raise RuntimeError.new("17688")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_17688] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_17688
            if @gameGlobals.nodeArray[@gameGlobals.NODE_17722] != nil
                raise RuntimeError.new("17722")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_17722] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_17722
            if @gameGlobals.nodeArray[@gameGlobals.NODE_17773] != nil
                raise RuntimeError.new("17773")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_17773] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_17773
            if @gameGlobals.nodeArray[@gameGlobals.NODE_17831] != nil
                raise RuntimeError.new("17831")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_17831] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_17831
            if @gameGlobals.nodeArray[@gameGlobals.NODE_17859] != nil
                raise RuntimeError.new("17859")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_17859] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_17859
            if @gameGlobals.nodeArray[@gameGlobals.NODE_17910] != nil
                raise RuntimeError.new("17910")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_17910] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_17910
            if @gameGlobals.nodeArray[@gameGlobals.NODE_17956] != nil
                raise RuntimeError.new("17956")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_17956] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_17956
            if @gameGlobals.nodeArray[@gameGlobals.NODE_17979] != nil
                raise RuntimeError.new("17979")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_17979] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_17979
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18127] != nil
                raise RuntimeError.new("18127")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18127] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_18127
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18188] != nil
                raise RuntimeError.new("18188")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18188] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_18188
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18241] != nil
                raise RuntimeError.new("18241")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18241] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_18241
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18301] != nil
                raise RuntimeError.new("18301")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18301] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_18301
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18375] != nil
                raise RuntimeError.new("18375")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18375] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_18375
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18397] != nil
                raise RuntimeError.new("18397")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18397] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_18397
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18456] != nil
                raise RuntimeError.new("18456")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18456] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_18456
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18551] != nil
                raise RuntimeError.new("18551")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18551] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_18551
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18610] != nil
                raise RuntimeError.new("18610")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18610] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_18610
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18701] != nil
                raise RuntimeError.new("18701")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18701] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_18701
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            if @gameGlobals.nodeArray[@gameGlobals.NODE_18711] != nil
                raise RuntimeError.new("18711")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18711] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_18711
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18770] != nil
                raise RuntimeError.new("18770")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18770] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_18770
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18890] != nil
                raise RuntimeError.new("18890")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18890] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_18890
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18965] != nil
                raise RuntimeError.new("18965")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18965] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_18965
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18970] != nil
                raise RuntimeError.new("18970")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18970] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_18970
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19029] != nil
                raise RuntimeError.new("19029")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19029] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_19029
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19072] != nil
                raise RuntimeError.new("19072")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19072] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_19072
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19166] != nil
                raise RuntimeError.new("19166")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19166] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_19166
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19236] != nil
                raise RuntimeError.new("19236")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19236] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_19236
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19296] != nil
                raise RuntimeError.new("19296")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19296] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_19296
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19356] != nil
                raise RuntimeError.new("19356")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19356] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_19356
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19416] != nil
                raise RuntimeError.new("19416")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19416] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_19416
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19476] != nil
                raise RuntimeError.new("19476")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19476] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_19476
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node19536"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19559] != nil
                raise RuntimeError.new("19559")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19559] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_19559
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19652] != nil
                raise RuntimeError.new("19652")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19652] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_19652
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19676] != nil
                raise RuntimeError.new("19676")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19676] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_19676
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19719] != nil
                raise RuntimeError.new("19719")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19719] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_19719
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19743] != nil
                raise RuntimeError.new("19743")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19743] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_19743
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19786] != nil
                raise RuntimeError.new("19786")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19786] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_19786
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19810] != nil
                raise RuntimeError.new("19810")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19810] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_19810
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19883] != nil
                raise RuntimeError.new("19883")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19883] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_19883
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19906] != nil
                raise RuntimeError.new("19906")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19906] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_19906
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19925] != nil
                raise RuntimeError.new("19925")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19925] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_19925
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19968] != nil
                raise RuntimeError.new("19968")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19968] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_19968
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19987] != nil
                raise RuntimeError.new("19987")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19987] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_19987
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20030] != nil
                raise RuntimeError.new("20030")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20030] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_20030
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20049] != nil
                raise RuntimeError.new("20049")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20049] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_20049
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20121] != nil
                raise RuntimeError.new("20121")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20121] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_20121
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20144] != nil
                raise RuntimeError.new("20144")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20144] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_20144
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20258] != nil
                raise RuntimeError.new("20258")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20258] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_20258
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20354] != nil
                raise RuntimeError.new("20354")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20354] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_20354
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20432] != nil
                raise RuntimeError.new("20432")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20432] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_20432
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20455] != nil
                raise RuntimeError.new("20455")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20455] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_20455
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20497] != nil
                raise RuntimeError.new("20497")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20497] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_20497
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20520] != nil
                raise RuntimeError.new("20520")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20520] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_20520
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20543] != nil
                raise RuntimeError.new("20543")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20543] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_20543
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20603] != nil
                raise RuntimeError.new("20603")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20603] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_20603
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            if @gameGlobals.nodeArray[@gameGlobals.NODE_20699] != nil
                raise RuntimeError.new("20699")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20699] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_20699
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20722] != nil
                raise RuntimeError.new("20722")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20722] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_20722
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20744] != nil
                raise RuntimeError.new("20744")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20744] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_20744
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20805] != nil
                raise RuntimeError.new("20805")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20805] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_20805
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20828] != nil
                raise RuntimeError.new("20828")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20828] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_20828
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20877] != nil
                raise RuntimeError.new("20877")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20877] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_20877
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20991] != nil
                raise RuntimeError.new("20991")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20991] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_20991
            if @gameGlobals.nodeArray[@gameGlobals.NODE_21014] != nil
                raise RuntimeError.new("21014")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_21014] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_21014
            if @gameGlobals.nodeArray[@gameGlobals.NODE_21072] != nil
                raise RuntimeError.new("21072")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_21072] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_21072
            if @gameGlobals.nodeArray[@gameGlobals.NODE_21095] != nil
                raise RuntimeError.new("21095")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_21095] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_21095
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node21119"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_21172] != nil
                raise RuntimeError.new("21172")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_21172] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_21172
            if @gameGlobals.nodeArray[@gameGlobals.NODE_21241] != nil
                raise RuntimeError.new("21241")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_21241] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn0GDNodes.getInstance().NODE_21241
            if @gameGlobals.nodeArray[@gameGlobals.NODE_21267] != nil
                raise RuntimeError.new("21267")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_21267] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD0BuiltIn1GDNodes.getInstance().NODE_21267
            @logUtil.putF(@commonStrings.END_, self, @commonStrings.CONSTRUCTOR)
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.CONSTRUCTOR, e)
        end
    end

    def self.instance()
        GD0SpecialAnimationOtherEventGDNodes.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD0SpecialAnimationOtherEventGDNodes.java_static_fields unless @java_static_fields_started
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
            GD0SpecialAnimationOtherEventGDNodes.java_static_fields
            return GD0SpecialAnimationOtherEventGDNodes.const_get(name, false) if GD0SpecialAnimationOtherEventGDNodes.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONArray, "org/json/me/JSONArray" unless const_defined?(:JSONArray, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :JSONPersistance, "org/allbinary/game/configuration/persistance/JSONPersistance" unless const_defined?(:JSONPersistance, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDExtensionGDNodes, "org/allbinary/game/canvas/GDExtensionGDNodes" unless const_defined?(:GDExtensionGDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayerFactory, "org/allbinary/game/layer/GDGameLayerFactory" unless const_defined?(:GDGameLayerFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNode, "org/allbinary/game/layout/GDNode" unless const_defined?(:GDNode, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :TempGameLayerUtil, "org/allbinary/game/layer/special/TempGameLayerUtil" unless const_defined?(:TempGameLayerUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObjectStrings, "org/allbinary/game/layout/GDObjectStrings" unless const_defined?(:GDObjectStrings, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :CollidableCompositeLayer, "org/allbinary/game/layer/CollidableCompositeLayer" unless const_defined?(:CollidableCompositeLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Identification; autoload :GroupLayerManagerListener, "org/allbinary/game/layer/identification/GroupLayerManagerListener" unless const_defined?(:GroupLayerManagerListener, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Rand; autoload :MyRandomFactory, "org/allbinary/game/rand/MyRandomFactory" unless const_defined?(:MyRandomFactory, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :MotionGestureInput, "org/allbinary/input/motion/gesture/MotionGestureInput" unless const_defined?(:MotionGestureInput, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :MotionGestureEvent, "org/allbinary/input/motion/gesture/observer/MotionGestureEvent" unless const_defined?(:MotionGestureEvent, false); end; end; end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Io; module FilePackage; autoload :FileSystem, "org/allbinary/logic/io/file/FileSystem" unless const_defined?(:FileSystem, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false); end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :SmallIntegerSingletonFactory, "org/allbinary/logic/math/SmallIntegerSingletonFactory" unless const_defined?(:SmallIntegerSingletonFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" unless const_defined?(:GD0BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD0BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" unless const_defined?(:GD0BuiltIn1GDNodes, false); end; end; end; end; end; end
autoload :GD0GDObjectsFactory, "org/allbinary/game/canvas/GD0GDObjectsFactory" unless const_defined?(:GD0GDObjectsFactory, false)
autoload :GD0LayoutUtil, "org/allbinary/game/canvas/GD0LayoutUtil" unless const_defined?(:GD0LayoutUtil, false)
autoload :GD0SpecialAnimationGDResources, "org/allbinary/game/canvas/GD0SpecialAnimationGDResources" unless const_defined?(:GD0SpecialAnimationGDResources, false)
autoload :GD0SpecialAnimationGlobals, "org/allbinary/game/canvas/GD0SpecialAnimationGlobals" unless const_defined?(:GD0SpecialAnimationGlobals, false)
autoload :GD0SpecialAnimationImageResources, "org/allbinary/game/canvas/GD0SpecialAnimationImageResources" unless const_defined?(:GD0SpecialAnimationImageResources, false)
autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false)

begin
    GD0SpecialAnimationOtherEventGDNodes.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/special/SpecialAnimation"

module ::Org; module Allbinary; module Game; module Canvas

#LayoutOtherEvent name=Title
class GD1SpecialAnimationOtherEventGDNodes &lt; ::Org::Allbinary::Animation::Special::SpecialAnimation
    attr_accessor :stringUtil, :nullUtil, :arrayUtil, :gameTickDisplayInfoSingleton, :smallIntegerSingletonFactory, :objectStrings, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :gdObjectsFactory, :imageResources, :resources

    def jfields_org_allbinary_game_canvas_GD1SpecialAnimationOtherEventGDNodes
        @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
        @arrayUtil = ::Org::Allbinary::Util::ArrayUtil.getInstance()
        @gameTickDisplayInfoSingleton = ::Org::Allbinary::Graphics::Displayable::GameTickDisplayInfoSingleton.getInstance()
        @smallIntegerSingletonFactory = ::Org::Allbinary::Logic::MathPackage::SmallIntegerSingletonFactory.getInstance()
        @objectStrings = ::Org::Allbinary::Game::Layout::GDObjectStrings.getInstance()
        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        @gameGlobals = GDGameGlobals.getInstance()
        @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
        @globals = GD1SpecialAnimationGlobals.getInstance()
        @gdObjectsFactory = GD1GDObjectsFactory.getInstance()
        @imageResources = GD1SpecialAnimationImageResources.getInstance()
        @resources = GD1SpecialAnimationGDResources.getInstance()
    end
    

    def self.getInstance()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD1SpecialAnimationOtherEventGDNodes.new()
        end
        return @@instance
    end
    

    def initialize()
        super(::Org::Allbinary::Animation::AnimationBehavior.getInstance())
        jfields_org_allbinary_game_canvas_GD1SpecialAnimationOtherEventGDNodes
        begin
            @logUtil.putF(@commonStrings.START, self, @commonStrings.CONSTRUCTOR)
            scale = GD1LayoutUtil.getInstance().scale
            scaleLayout = 1
            scaleTouchButtons = ::Org::Allbinary::Game::Layout::GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_22250] != nil
                raise RuntimeError.new("22250")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_22250] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD1BuiltIn0GDNodes.getInstance().NODE_22250
            if @gameGlobals.nodeArray[@gameGlobals.NODE_22387] != nil
                raise RuntimeError.new("22387")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_22387] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD1BuiltIn1GDNodes.getInstance().NODE_22387
            if @gameGlobals.nodeArray[@gameGlobals.NODE_22424] != nil
                raise RuntimeError.new("22424")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_22424] = ::Org::Allbinary::Game::Canvas::Node::Builtin::GD1BuiltIn0GDNodes.getInstance().NODE_22424
            @logUtil.putF(@commonStrings.END_, self, @commonStrings.CONSTRUCTOR)
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.CONSTRUCTOR, e)
        end
    end

    def self.instance()
        GD1SpecialAnimationOtherEventGDNodes.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD1SpecialAnimationOtherEventGDNodes.java_static_fields unless @java_static_fields_started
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
            GD1SpecialAnimationOtherEventGDNodes.java_static_fields
            return GD1SpecialAnimationOtherEventGDNodes.const_get(name, false) if GD1SpecialAnimationOtherEventGDNodes.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONArray, "org/json/me/JSONArray" unless const_defined?(:JSONArray, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :JSONPersistance, "org/allbinary/game/configuration/persistance/JSONPersistance" unless const_defined?(:JSONPersistance, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDExtensionGDNodes, "org/allbinary/game/canvas/GDExtensionGDNodes" unless const_defined?(:GDExtensionGDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayerFactory, "org/allbinary/game/layer/GDGameLayerFactory" unless const_defined?(:GDGameLayerFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNode, "org/allbinary/game/layout/GDNode" unless const_defined?(:GDNode, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :TempGameLayerUtil, "org/allbinary/game/layer/special/TempGameLayerUtil" unless const_defined?(:TempGameLayerUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObjectStrings, "org/allbinary/game/layout/GDObjectStrings" unless const_defined?(:GDObjectStrings, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :CollidableCompositeLayer, "org/allbinary/game/layer/CollidableCompositeLayer" unless const_defined?(:CollidableCompositeLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Identification; autoload :GroupLayerManagerListener, "org/allbinary/game/layer/identification/GroupLayerManagerListener" unless const_defined?(:GroupLayerManagerListener, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Rand; autoload :MyRandomFactory, "org/allbinary/game/rand/MyRandomFactory" unless const_defined?(:MyRandomFactory, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :MotionGestureInput, "org/allbinary/input/motion/gesture/MotionGestureInput" unless const_defined?(:MotionGestureInput, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :MotionGestureEvent, "org/allbinary/input/motion/gesture/observer/MotionGestureEvent" unless const_defined?(:MotionGestureEvent, false); end; end; end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Io; module FilePackage; autoload :FileSystem, "org/allbinary/logic/io/file/FileSystem" unless const_defined?(:FileSystem, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false); end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :SmallIntegerSingletonFactory, "org/allbinary/logic/math/SmallIntegerSingletonFactory" unless const_defined?(:SmallIntegerSingletonFactory, false); end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD1BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD1BuiltIn0GDNodes" unless const_defined?(:GD1BuiltIn0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD1BuiltIn1GDNodes, "org/allbinary/game/canvas/node/builtin/GD1BuiltIn1GDNodes" unless const_defined?(:GD1BuiltIn1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Builtin; autoload :GD1BuiltIn0GDNodes, "org/allbinary/game/canvas/node/builtin/GD1BuiltIn0GDNodes" unless const_defined?(:GD1BuiltIn0GDNodes, false); end; end; end; end; end; end
autoload :GD1GDObjectsFactory, "org/allbinary/game/canvas/GD1GDObjectsFactory" unless const_defined?(:GD1GDObjectsFactory, false)
autoload :GD1LayoutUtil, "org/allbinary/game/canvas/GD1LayoutUtil" unless const_defined?(:GD1LayoutUtil, false)
autoload :GD1SpecialAnimationGDResources, "org/allbinary/game/canvas/GD1SpecialAnimationGDResources" unless const_defined?(:GD1SpecialAnimationGDResources, false)
autoload :GD1SpecialAnimationGlobals, "org/allbinary/game/canvas/GD1SpecialAnimationGlobals" unless const_defined?(:GD1SpecialAnimationGlobals, false)
autoload :GD1SpecialAnimationImageResources, "org/allbinary/game/canvas/GD1SpecialAnimationImageResources" unless const_defined?(:GD1SpecialAnimationImageResources, false)
autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false)

begin
    GD1SpecialAnimationOtherEventGDNodes.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
