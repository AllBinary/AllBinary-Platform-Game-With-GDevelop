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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

#LayoutAction name=Phase1
class GD0SpecialAnimationActionGDNodes &lt; ::Org::Allbinary::Animation::Special::SpecialAnimation
    attr_accessor :gdUtil, :gameGlobals, :gdExtensionGDNodes, :abeClientInformation

    def jfields_org_allbinary_game_canvas_GD0SpecialAnimationActionGDNodes
        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        @gameGlobals = GDGameGlobals.getInstance()
        @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
        @abeClientInformation = GDGameSoftwareInfo::TEMP_HACK_CLIENT_INFORMATION
    end
    

    def self.getInstance()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD0SpecialAnimationActionGDNodes.new()
        end
        return @@instance
    end
    

    def initialize()
        super(::Org::Allbinary::Animation::AnimationBehavior.getInstance())
        jfields_org_allbinary_game_canvas_GD0SpecialAnimationActionGDNodes
        begin
            @logUtil.putF(@commonStrings.START, self, @commonStrings.CONSTRUCTOR)
            scale = GD0LayoutUtil.getInstance().scale
            scaleLayout = 1
            scaleTouchButtons = 1.0
            globalImageResources = GDGlobalSpecialAnimationImageResources.getInstanceOrCreate()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17130"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17144"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17158"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17176"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17194"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17212"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17230"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17248"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17266"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17284"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17302"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17320"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17338"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17421"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17439"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17466"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17484"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17511"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17529"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>] != nil
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17556"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17574"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_17634] != nil
                raise RuntimeError.new("17634")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_17634] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_17634
            if @gameGlobals.nodeArray[@gameGlobals.NODE_17699] != nil
                raise RuntimeError.new("17699")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_17699] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_17699
            if @gameGlobals.nodeArray[@gameGlobals.NODE_17727] != nil
                raise RuntimeError.new("17727")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_17727] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_17727
            if @gameGlobals.nodeArray[@gameGlobals.NODE_17748] != nil
                raise RuntimeError.new("17748")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_17748] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_17748
            if @gameGlobals.nodeArray[@gameGlobals.NODE_17778] != nil
                raise RuntimeError.new("17778")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_17778] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_17778
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17836"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_17864] != nil
                raise RuntimeError.new("17864")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_17864] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_17864
            if @gameGlobals.nodeArray[@gameGlobals.NODE_17885] != nil
                raise RuntimeError.new("17885")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_17885] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_17885
            if @gameGlobals.nodeArray[@gameGlobals.NODE_17915] != nil
                raise RuntimeError.new("17915")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_17915] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_17915
            if @gameGlobals.nodeArray[@gameGlobals.NODE_17933] != nil
                raise RuntimeError.new("17933")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_17933] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_17933
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node18005"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18027] != nil
                raise RuntimeError.new("18027")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18027] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_18027
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18045] != nil
                raise RuntimeError.new("18045")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18045] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_18045
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18067] != nil
                raise RuntimeError.new("18067")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18067] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_18067
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18085] != nil
                raise RuntimeError.new("18085")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18085] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_18085
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18107] != nil
                raise RuntimeError.new("18107")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18107] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_18107
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18132] != nil
                raise RuntimeError.new("18132")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18132] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_18132
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18150] != nil
                raise RuntimeError.new("18150")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18150] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_18150
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18168] != nil
                raise RuntimeError.new("18168")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18168] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_18168
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18264] != nil
                raise RuntimeError.new("18264")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18264] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_18264
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18282] != nil
                raise RuntimeError.new("18282")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18282] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_18282
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18324] != nil
                raise RuntimeError.new("18324")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18324] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_18324
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18338] != nil
                raise RuntimeError.new("18338")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18338] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_18338
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18350] != nil
                raise RuntimeError.new("18350")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18350] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_18350
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18362] != nil
                raise RuntimeError.new("18362")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18362] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_18362
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18402] != nil
                raise RuntimeError.new("18402")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18402] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_18402
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18420] != nil
                raise RuntimeError.new("18420")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18420] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_18420
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18438] != nil
                raise RuntimeError.new("18438")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18438] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_18438
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18506] != nil
                raise RuntimeError.new("18506")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18506] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_18506
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18528] != nil
                raise RuntimeError.new("18528")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18528] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_18528
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node18556"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18574] != nil
                raise RuntimeError.new("18574")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18574] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_18574
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18592] != nil
                raise RuntimeError.new("18592")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18592] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_18592
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18660] != nil
                raise RuntimeError.new("18660")
            end
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            @gameGlobals.nodeArray[@gameGlobals.NODE_18660] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_18660
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18682] != nil
                raise RuntimeError.new("18682")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18682] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_18682
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18716] != nil
                raise RuntimeError.new("18716")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18716] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_18716
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18734] != nil
                raise RuntimeError.new("18734")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18734] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_18734
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18752] != nil
                raise RuntimeError.new("18752")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18752] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_18752
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node18820"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18842] != nil
                raise RuntimeError.new("18842")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18842] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_18842
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18860] != nil
                raise RuntimeError.new("18860")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18860] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_18860
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18895] != nil
                raise RuntimeError.new("18895")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18895] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_18895
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18909] != nil
                raise RuntimeError.new("18909")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18909] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_18909
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18993] != nil
                raise RuntimeError.new("18993")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18993] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_18993
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19011] != nil
                raise RuntimeError.new("19011")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19011] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_19011
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19052] != nil
                raise RuntimeError.new("19052")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19052] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_19052
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19095] != nil
                raise RuntimeError.new("19095")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19095] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_19095
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19113] != nil
                raise RuntimeError.new("19113")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19113] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_19113
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19190] != nil
                raise RuntimeError.new("19190")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19190] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_19190
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19259] != nil
                raise RuntimeError.new("19259")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19259] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_19259
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19277] != nil
                raise RuntimeError.new("19277")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19277] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_19277
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19319] != nil
                raise RuntimeError.new("19319")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19319] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_19319
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19337] != nil
                raise RuntimeError.new("19337")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19337] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_19337
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19379] != nil
                raise RuntimeError.new("19379")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19379] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_19379
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19397] != nil
                raise RuntimeError.new("19397")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19397] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_19397
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19439] != nil
                raise RuntimeError.new("19439")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19439] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_19439
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19457] != nil
                raise RuntimeError.new("19457")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19457] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_19457
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19499] != nil
                raise RuntimeError.new("19499")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19499] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_19499
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19517] != nil
                raise RuntimeError.new("19517")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19517] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_19517
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19578] != nil
                raise RuntimeError.new("19578")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19578] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_19578
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19592] != nil
                raise RuntimeError.new("19592")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19592] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_19592
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19606] != nil
                raise RuntimeError.new("19606")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19606] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_19606
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19620] != nil
                raise RuntimeError.new("19620")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19620] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_19620
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19634] != nil
                raise RuntimeError.new("19634")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19634] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_19634
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19699] != nil
                raise RuntimeError.new("19699")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19699] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_19699
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node19766"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19833] != nil
                raise RuntimeError.new("19833")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19833] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_19833
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19855] != nil
                raise RuntimeError.new("19855")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19855] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_19855
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19948] != nil
                raise RuntimeError.new("19948")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19948] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_19948
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20010] != nil
                raise RuntimeError.new("20010")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20010] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_20010
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20072] != nil
                raise RuntimeError.new("20072")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20072] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_20072
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            if @gameGlobals.nodeArray[@gameGlobals.NODE_20094] != nil
                raise RuntimeError.new("20094")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20094] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_20094
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20168] != nil
                raise RuntimeError.new("20168")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20168] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_20168
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20182] != nil
                raise RuntimeError.new("20182")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20182] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_20182
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20196] != nil
                raise RuntimeError.new("20196")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20196] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_20196
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node20214"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20232] != nil
                raise RuntimeError.new("20232")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20232] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_20232
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20282] != nil
                raise RuntimeError.new("20282")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20282] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_20282
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20296] != nil
                raise RuntimeError.new("20296")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20296] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_20296
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node20310"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20328] != nil
                raise RuntimeError.new("20328")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20328] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_20328
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20378] != nil
                raise RuntimeError.new("20378")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20378] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_20378
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20392] != nil
                raise RuntimeError.new("20392")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20392] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_20392
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20406] != nil
                raise RuntimeError.new("20406")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20406] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_20406
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20437] != nil
                raise RuntimeError.new("20437")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20437] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_20437
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20478] != nil
                raise RuntimeError.new("20478")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20478] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_20478
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20525] != nil
                raise RuntimeError.new("20525")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20525] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_20525
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20566] != nil
                raise RuntimeError.new("20566")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20566] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_20566
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20580] != nil
                raise RuntimeError.new("20580")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20580] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_20580
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20627] != nil
                raise RuntimeError.new("20627")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20627] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_20627
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20641] != nil
                raise RuntimeError.new("20641")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20641] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_20641
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20655] != nil
                raise RuntimeError.new("20655")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20655] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_20655
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20673] != nil
                raise RuntimeError.new("20673")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20673] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_20673
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20767] != nil
                raise RuntimeError.new("20767")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20767] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_20767
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20789] != nil
                raise RuntimeError.new("20789")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20789] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_20789
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20810] != nil
                raise RuntimeError.new("20810")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20810] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_20810
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20847] != nil
                raise RuntimeError.new("20847")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20847] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_20847
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20901] != nil
                raise RuntimeError.new("20901")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20901] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_20901
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20915] != nil
                raise RuntimeError.new("20915")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20915] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_20915
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20929] != nil
                raise RuntimeError.new("20929")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20929] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_20929
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20947] != nil
                raise RuntimeError.new("20947")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20947] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_20947
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20965] != nil
                raise RuntimeError.new("20965")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20965] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_20965
            if @gameGlobals.nodeArray[@gameGlobals.NODE_21037] != nil
                raise RuntimeError.new("21037")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_21037] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action1GDNodes.getInstance().NODE_21037
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node21053"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>
            if @gameGlobals.nodeArray[@gameGlobals.NODE_21100] != nil
                raise RuntimeError.new("21100")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_21100] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_21100
            if @gameGlobals.nodeArray[@gameGlobals.NODE_21224] != nil
                raise RuntimeError.new("21224")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_21224] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_21224
            if @gameGlobals.nodeArray[@gameGlobals.NODE_21272] != nil
                raise RuntimeError.new("21272")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_21272] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_21272
            if @gameGlobals.nodeArray[@gameGlobals.NODE_21290] != nil
                raise RuntimeError.new("21290")
            end
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            @gameGlobals.nodeArray[@gameGlobals.NODE_21290] = ::Org::Allbinary::Game::Canvas::Node::Action::GD0Action0GDNodes.getInstance().NODE_21290
            @logUtil.putF(@commonStrings.END_, self, @commonStrings.CONSTRUCTOR)
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.CONSTRUCTOR, e)
        end
    end

    def self.instance()
        GD0SpecialAnimationActionGDNodes.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD0SpecialAnimationActionGDNodes.java_static_fields unless @java_static_fields_started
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
            GD0SpecialAnimationActionGDNodes.java_static_fields
            return GD0SpecialAnimationActionGDNodes.const_get(name, false) if GD0SpecialAnimationActionGDNodes.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Canvas, "javax/microedition/lcdui/Canvas" unless const_defined?(:Canvas, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONArray, "org/json/me/JSONArray" unless const_defined?(:JSONArray, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONTokener, "org/json/me/JSONTokener" unless const_defined?(:JSONTokener, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Canvas; autoload :GameGlobalsFactory, "org/allbinary/canvas/GameGlobalsFactory" unless const_defined?(:GameGlobalsFactory, false); end; end; end
module ::Org; module Allbinary; module Game; module Commands; autoload :GameCommandsFactory, "org/allbinary/game/commands/GameCommandsFactory" unless const_defined?(:GameCommandsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; autoload :GDGameCommandFactory, "org/allbinary/game/GDGameCommandFactory" unless const_defined?(:GDGameCommandFactory, false); end; end; end
module ::Org; module Allbinary; module Game; autoload :GameInfo, "org/allbinary/game/GameInfo" unless const_defined?(:GameInfo, false); end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDExtensionGDNodes, "org/allbinary/game/canvas/GDExtensionGDNodes" unless const_defined?(:GDExtensionGDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :GDStructure, "org/allbinary/game/configuration/persistance/GDStructure" unless const_defined?(:GDStructure, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :JSONPersistance, "org/allbinary/game/configuration/persistance/JSONPersistance" unless const_defined?(:JSONPersistance, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Displayable; module Canvas; autoload :AllBinaryGameCanvas, "org/allbinary/game/displayable/canvas/AllBinaryGameCanvas" unless const_defined?(:AllBinaryGameCanvas, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :GameInputProcessor, "org/allbinary/game/input/GameInputProcessor" unless const_defined?(:GameInputProcessor, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :InputFactory, "org/allbinary/game/input/InputFactory" unless const_defined?(:InputFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; module Event; autoload :GameKeyEvent, "org/allbinary/game/input/event/GameKeyEvent" unless const_defined?(:GameKeyEvent, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNode, "org/allbinary/game/layout/GDNode" unless const_defined?(:GDNode, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :TempGameLayerUtil, "org/allbinary/game/layer/special/TempGameLayerUtil" unless const_defined?(:TempGameLayerUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObjectFactory, "org/allbinary/game/layout/GDObjectFactory" unless const_defined?(:GDObjectFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayerFactory, "org/allbinary/game/layer/GDGameLayerFactory" unless const_defined?(:GDGameLayerFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Identification; autoload :GroupLayerManagerListener, "org/allbinary/game/layer/identification/GroupLayerManagerListener" unless const_defined?(:GroupLayerManagerListener, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :GDConditionWithGroupActions, "org/allbinary/game/layer/special/GDConditionWithGroupActions" unless const_defined?(:GDConditionWithGroupActions, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDPrimitiveDrawing, "org/allbinary/game/layer/GDPrimitiveDrawing" unless const_defined?(:GDPrimitiveDrawing, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDRectOnlyPrimitiveDrawing, "org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing" unless const_defined?(:GDRectOnlyPrimitiveDrawing, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDPrimitiveDrawingLinesOnly, "org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly" unless const_defined?(:GDPrimitiveDrawingLinesOnly, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDPrimitiveDrawingLinesOnlyAnimationFactory, "org/allbinary/game/layer/GDPrimitiveDrawingLinesOnlyAnimationFactory" unless const_defined?(:GDPrimitiveDrawingLinesOnlyAnimationFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDPrimitiveDrawingAnimationFactory, "org/allbinary/game/layer/GDPrimitiveDrawingAnimationFactory" unless const_defined?(:GDPrimitiveDrawingAnimationFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDRectOnlyPrimitiveDrawingAnimationFactory, "org/allbinary/game/layer/GDRectOnlyPrimitiveDrawingAnimationFactory" unless const_defined?(:GDRectOnlyPrimitiveDrawingAnimationFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Physics; module Velocity; autoload :DragVelocityBehavior, "org/allbinary/game/physics/velocity/DragVelocityBehavior" unless const_defined?(:DragVelocityBehavior, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Physics; module Velocity; autoload :NoDragVelocityBehavior, "org/allbinary/game/physics/velocity/NoDragVelocityBehavior" unless const_defined?(:NoDragVelocityBehavior, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Rand; autoload :MyRandomFactory, "org/allbinary/game/rand/MyRandomFactory" unless const_defined?(:MyRandomFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Score; autoload :BasicHighScoresFactory, "org/allbinary/game/score/BasicHighScoresFactory" unless const_defined?(:BasicHighScoresFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Score; autoload :HighScore, "org/allbinary/game/score/HighScore" unless const_defined?(:HighScore, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Score; autoload :HighScoreNamePersistanceSingleton, "org/allbinary/game/score/HighScoreNamePersistanceSingleton" unless const_defined?(:HighScoreNamePersistanceSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Score; autoload :HighScores, "org/allbinary/game/score/HighScores" unless const_defined?(:HighScores, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Score; autoload :HighScoresHelperBase, "org/allbinary/game/score/HighScoresHelperBase" unless const_defined?(:HighScoresHelperBase, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Score; autoload :HighScoresResultsListener, "org/allbinary/game/score/HighScoresResultsListener" unless const_defined?(:HighScoresResultsListener, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Score; module Displayable; autoload :HighScoreUtil, "org/allbinary/game/score/displayable/HighScoreUtil" unless const_defined?(:HighScoreUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>module ::Org; module Allbinary; module Graphics; module Canvas; module Transition; module Progress; autoload :ProgressCanvasFactory, "org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" unless const_defined?(:ProgressCanvasFactory, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :SmallBasicColorCacheFactory, "org/allbinary/graphics/color/SmallBasicColorCacheFactory" unless const_defined?(:SmallBasicColorCacheFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorUtil, "org/allbinary/graphics/color/BasicColorUtil" unless const_defined?(:BasicColorUtil, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :MyCanvas, "org/allbinary/graphics/displayable/MyCanvas" unless const_defined?(:MyCanvas, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; module Command; autoload :MyCommandsFactory, "org/allbinary/graphics/displayable/command/MyCommandsFactory" unless const_defined?(:MyCommandsFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Event; autoload :VirtualKeyboardEventHandler, "org/allbinary/input/event/VirtualKeyboardEventHandler" unless const_defined?(:VirtualKeyboardEventHandler, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :MotionGestureEvent, "org/allbinary/input/motion/gesture/observer/MotionGestureEvent" unless const_defined?(:MotionGestureEvent, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Layer; autoload :AllBinaryLayerManager, "org/allbinary/layer/AllBinaryLayerManager" unless const_defined?(:AllBinaryLayerManager, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module Logic; module Io; module FilePackage; autoload :FileSystem, "org/allbinary/logic/io/file/FileSystem" unless const_defined?(:FileSystem, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing; autoload :AbeClientInformationInterface, "org/allbinary/logic/system/security/licensing/AbeClientInformationInterface" unless const_defined?(:AbeClientInformationInterface, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :Sound, "org/allbinary/media/audio/Sound" unless const_defined?(:Sound, false); end; end; end; end
module ::Org; module Allbinary; module MathPackage; autoload :NoDecimalTrigTable, "org/allbinary/math/NoDecimalTrigTable" unless const_defined?(:NoDecimalTrigTable, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :GameTickTimeDelayHelper, "org/allbinary/time/GameTickTimeDelayHelper" unless const_defined?(:GameTickTimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :GameTickTimeDelayHelperFactory, "org/allbinary/time/GameTickTimeDelayHelperFactory" unless const_defined?(:GameTickTimeDelayHelperFactory, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :TimeDelayHelper, "org/allbinary/time/TimeDelayHelper" unless const_defined?(:TimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; autoload :TsUtil, "org/allbinary/TsUtil" unless const_defined?(:TsUtil, false); end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :PlayerComposite, "org/allbinary/media/audio/PlayerComposite" unless const_defined?(:PlayerComposite, false); end; end; end; end
module ::Org; module Allbinary; module ThreadPackage; autoload :SecondaryThreadPool, "org/allbinary/thread/SecondaryThreadPool" unless const_defined?(:SecondaryThreadPool, false); end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Behavior; autoload :GDBehaviorUtil, "org/allbinary/game/layer/behavior/GDBehaviorUtil" unless const_defined?(:GDBehaviorUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Behavior; autoload :PathFindingBehavior, "org/allbinary/game/layer/behavior/PathFindingBehavior" unless const_defined?(:PathFindingBehavior, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :CollidableDestroyableDamageableLayer, "org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" unless const_defined?(:CollidableDestroyableDamageableLayer, false); end; end; end; end; end
module ::Org; module Allbinary; module ThreadPackage; autoload :PathFindingThreadPool, "org/allbinary/thread/PathFindingThreadPool" unless const_defined?(:PathFindingThreadPool, false); end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :SmallIntegerSingletonFactory, "org/allbinary/logic/math/SmallIntegerSingletonFactory" unless const_defined?(:SmallIntegerSingletonFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action1GDNodes, "org/allbinary/game/canvas/node/action/GD0Action1GDNodes" unless const_defined?(:GD0Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD0Action0GDNodes, "org/allbinary/game/canvas/node/action/GD0Action0GDNodes" unless const_defined?(:GD0Action0GDNodes, false); end; end; end; end; end; end
autoload :GD0LayoutUtil, "org/allbinary/game/canvas/GD0LayoutUtil" unless const_defined?(:GD0LayoutUtil, false)
autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false)
autoload :GDGameSoftwareInfo, "org/allbinary/game/canvas/GDGameSoftwareInfo" unless const_defined?(:GDGameSoftwareInfo, false)
autoload :GDGlobalSpecialAnimationImageResources, "org/allbinary/game/canvas/GDGlobalSpecialAnimationImageResources" unless const_defined?(:GDGlobalSpecialAnimationImageResources, false)

begin
    GD0SpecialAnimationActionGDNodes.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/special/SpecialAnimation"

module ::Org; module Allbinary; module Game; module Canvas

#LayoutAction name=Title
class GD1SpecialAnimationActionGDNodes &lt; ::Org::Allbinary::Animation::Special::SpecialAnimation
    attr_accessor :gdUtil, :gameGlobals, :gdExtensionGDNodes, :abeClientInformation

    def jfields_org_allbinary_game_canvas_GD1SpecialAnimationActionGDNodes
        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        @gameGlobals = GDGameGlobals.getInstance()
        @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
        @abeClientInformation = GDGameSoftwareInfo::TEMP_HACK_CLIENT_INFORMATION
    end
    

    def self.getInstance()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD1SpecialAnimationActionGDNodes.new()
        end
        return @@instance
    end
    

    def initialize()
        super(::Org::Allbinary::Animation::AnimationBehavior.getInstance())
        jfields_org_allbinary_game_canvas_GD1SpecialAnimationActionGDNodes
        begin
            @logUtil.putF(@commonStrings.START, self, @commonStrings.CONSTRUCTOR)
            scale = GD1LayoutUtil.getInstance().scale
            scaleLayout = 1
            scaleTouchButtons = ::Org::Allbinary::Game::Layout::GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
            globalImageResources = GDGlobalSpecialAnimationImageResources.getInstanceOrCreate()
            if @gameGlobals.nodeArray[@gameGlobals.NODE_22266] != nil
                raise RuntimeError.new("22266")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_22266] = ::Org::Allbinary::Game::Canvas::Node::Action::GD1Action1GDNodes.getInstance().NODE_22266
            if @gameGlobals.nodeArray[@gameGlobals.NODE_22284] != nil
                raise RuntimeError.new("22284")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_22284] = ::Org::Allbinary::Game::Canvas::Node::Action::GD1Action0GDNodes.getInstance().NODE_22284
            if @gameGlobals.nodeArray[@gameGlobals.NODE_22302] != nil
                raise RuntimeError.new("22302")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_22302] = ::Org::Allbinary::Game::Canvas::Node::Action::GD1Action0GDNodes.getInstance().NODE_22302
            if @gameGlobals.nodeArray[@gameGlobals.NODE_22320] != nil
                raise RuntimeError.new("22320")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_22320] = ::Org::Allbinary::Game::Canvas::Node::Action::GD1Action0GDNodes.getInstance().NODE_22320
            if @gameGlobals.nodeArray[@gameGlobals.NODE_22338] != nil
                raise RuntimeError.new("22338")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_22338] = ::Org::Allbinary::Game::Canvas::Node::Action::GD1Action1GDNodes.getInstance().NODE_22338
            if @gameGlobals.nodeArray[@gameGlobals.NODE_22406] != nil
                raise RuntimeError.new("22406")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_22406] = ::Org::Allbinary::Game::Canvas::Node::Action::GD1Action1GDNodes.getInstance().NODE_22406
            if @gameGlobals.nodeArray[@gameGlobals.NODE_22440] != nil
                raise RuntimeError.new("22440")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_22440] = ::Org::Allbinary::Game::Canvas::Node::Action::GD1Action0GDNodes.getInstance().NODE_22440
            @logUtil.putF(@commonStrings.END_, self, @commonStrings.CONSTRUCTOR)
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.CONSTRUCTOR, e)
        end
    end

    def self.instance()
        GD1SpecialAnimationActionGDNodes.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD1SpecialAnimationActionGDNodes.java_static_fields unless @java_static_fields_started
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
            GD1SpecialAnimationActionGDNodes.java_static_fields
            return GD1SpecialAnimationActionGDNodes.const_get(name, false) if GD1SpecialAnimationActionGDNodes.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Canvas, "javax/microedition/lcdui/Canvas" unless const_defined?(:Canvas, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONArray, "org/json/me/JSONArray" unless const_defined?(:JSONArray, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONTokener, "org/json/me/JSONTokener" unless const_defined?(:JSONTokener, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Canvas; autoload :GameGlobalsFactory, "org/allbinary/canvas/GameGlobalsFactory" unless const_defined?(:GameGlobalsFactory, false); end; end; end
module ::Org; module Allbinary; module Game; module Commands; autoload :GameCommandsFactory, "org/allbinary/game/commands/GameCommandsFactory" unless const_defined?(:GameCommandsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; autoload :GDGameCommandFactory, "org/allbinary/game/GDGameCommandFactory" unless const_defined?(:GDGameCommandFactory, false); end; end; end
module ::Org; module Allbinary; module Game; autoload :GameInfo, "org/allbinary/game/GameInfo" unless const_defined?(:GameInfo, false); end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDExtensionGDNodes, "org/allbinary/game/canvas/GDExtensionGDNodes" unless const_defined?(:GDExtensionGDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :GDStructure, "org/allbinary/game/configuration/persistance/GDStructure" unless const_defined?(:GDStructure, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :JSONPersistance, "org/allbinary/game/configuration/persistance/JSONPersistance" unless const_defined?(:JSONPersistance, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Displayable; module Canvas; autoload :AllBinaryGameCanvas, "org/allbinary/game/displayable/canvas/AllBinaryGameCanvas" unless const_defined?(:AllBinaryGameCanvas, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :GameInputProcessor, "org/allbinary/game/input/GameInputProcessor" unless const_defined?(:GameInputProcessor, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :InputFactory, "org/allbinary/game/input/InputFactory" unless const_defined?(:InputFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; module Event; autoload :GameKeyEvent, "org/allbinary/game/input/event/GameKeyEvent" unless const_defined?(:GameKeyEvent, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNode, "org/allbinary/game/layout/GDNode" unless const_defined?(:GDNode, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :TempGameLayerUtil, "org/allbinary/game/layer/special/TempGameLayerUtil" unless const_defined?(:TempGameLayerUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObjectFactory, "org/allbinary/game/layout/GDObjectFactory" unless const_defined?(:GDObjectFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayerFactory, "org/allbinary/game/layer/GDGameLayerFactory" unless const_defined?(:GDGameLayerFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Identification; autoload :GroupLayerManagerListener, "org/allbinary/game/layer/identification/GroupLayerManagerListener" unless const_defined?(:GroupLayerManagerListener, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :GDConditionWithGroupActions, "org/allbinary/game/layer/special/GDConditionWithGroupActions" unless const_defined?(:GDConditionWithGroupActions, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDPrimitiveDrawing, "org/allbinary/game/layer/GDPrimitiveDrawing" unless const_defined?(:GDPrimitiveDrawing, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDRectOnlyPrimitiveDrawing, "org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing" unless const_defined?(:GDRectOnlyPrimitiveDrawing, false); end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>module ::Org; module Allbinary; module Game; module Layer; autoload :GDPrimitiveDrawingLinesOnly, "org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly" unless const_defined?(:GDPrimitiveDrawingLinesOnly, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDPrimitiveDrawingLinesOnlyAnimationFactory, "org/allbinary/game/layer/GDPrimitiveDrawingLinesOnlyAnimationFactory" unless const_defined?(:GDPrimitiveDrawingLinesOnlyAnimationFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDPrimitiveDrawingAnimationFactory, "org/allbinary/game/layer/GDPrimitiveDrawingAnimationFactory" unless const_defined?(:GDPrimitiveDrawingAnimationFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDRectOnlyPrimitiveDrawingAnimationFactory, "org/allbinary/game/layer/GDRectOnlyPrimitiveDrawingAnimationFactory" unless const_defined?(:GDRectOnlyPrimitiveDrawingAnimationFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Physics; module Velocity; autoload :DragVelocityBehavior, "org/allbinary/game/physics/velocity/DragVelocityBehavior" unless const_defined?(:DragVelocityBehavior, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Physics; module Velocity; autoload :NoDragVelocityBehavior, "org/allbinary/game/physics/velocity/NoDragVelocityBehavior" unless const_defined?(:NoDragVelocityBehavior, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Rand; autoload :MyRandomFactory, "org/allbinary/game/rand/MyRandomFactory" unless const_defined?(:MyRandomFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Score; autoload :BasicHighScoresFactory, "org/allbinary/game/score/BasicHighScoresFactory" unless const_defined?(:BasicHighScoresFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Score; autoload :HighScore, "org/allbinary/game/score/HighScore" unless const_defined?(:HighScore, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Score; autoload :HighScoreNamePersistanceSingleton, "org/allbinary/game/score/HighScoreNamePersistanceSingleton" unless const_defined?(:HighScoreNamePersistanceSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Score; autoload :HighScores, "org/allbinary/game/score/HighScores" unless const_defined?(:HighScores, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Score; autoload :HighScoresHelperBase, "org/allbinary/game/score/HighScoresHelperBase" unless const_defined?(:HighScoresHelperBase, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Score; autoload :HighScoresResultsListener, "org/allbinary/game/score/HighScoresResultsListener" unless const_defined?(:HighScoresResultsListener, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Score; module Displayable; autoload :HighScoreUtil, "org/allbinary/game/score/displayable/HighScoreUtil" unless const_defined?(:HighScoreUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Canvas; module Transition; module Progress; autoload :ProgressCanvasFactory, "org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" unless const_defined?(:ProgressCanvasFactory, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :SmallBasicColorCacheFactory, "org/allbinary/graphics/color/SmallBasicColorCacheFactory" unless const_defined?(:SmallBasicColorCacheFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorUtil, "org/allbinary/graphics/color/BasicColorUtil" unless const_defined?(:BasicColorUtil, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :MyCanvas, "org/allbinary/graphics/displayable/MyCanvas" unless const_defined?(:MyCanvas, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; module Command; autoload :MyCommandsFactory, "org/allbinary/graphics/displayable/command/MyCommandsFactory" unless const_defined?(:MyCommandsFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Event; autoload :VirtualKeyboardEventHandler, "org/allbinary/input/event/VirtualKeyboardEventHandler" unless const_defined?(:VirtualKeyboardEventHandler, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :MotionGestureEvent, "org/allbinary/input/motion/gesture/observer/MotionGestureEvent" unless const_defined?(:MotionGestureEvent, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Layer; autoload :AllBinaryLayerManager, "org/allbinary/layer/AllBinaryLayerManager" unless const_defined?(:AllBinaryLayerManager, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module Logic; module Io; module FilePackage; autoload :FileSystem, "org/allbinary/logic/io/file/FileSystem" unless const_defined?(:FileSystem, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing; autoload :AbeClientInformationInterface, "org/allbinary/logic/system/security/licensing/AbeClientInformationInterface" unless const_defined?(:AbeClientInformationInterface, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :Sound, "org/allbinary/media/audio/Sound" unless const_defined?(:Sound, false); end; end; end; end
module ::Org; module Allbinary; module MathPackage; autoload :NoDecimalTrigTable, "org/allbinary/math/NoDecimalTrigTable" unless const_defined?(:NoDecimalTrigTable, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :GameTickTimeDelayHelper, "org/allbinary/time/GameTickTimeDelayHelper" unless const_defined?(:GameTickTimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :GameTickTimeDelayHelperFactory, "org/allbinary/time/GameTickTimeDelayHelperFactory" unless const_defined?(:GameTickTimeDelayHelperFactory, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :TimeDelayHelper, "org/allbinary/time/TimeDelayHelper" unless const_defined?(:TimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; autoload :TsUtil, "org/allbinary/TsUtil" unless const_defined?(:TsUtil, false); end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :PlayerComposite, "org/allbinary/media/audio/PlayerComposite" unless const_defined?(:PlayerComposite, false); end; end; end; end
module ::Org; module Allbinary; module ThreadPackage; autoload :SecondaryThreadPool, "org/allbinary/thread/SecondaryThreadPool" unless const_defined?(:SecondaryThreadPool, false); end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Behavior; autoload :GDBehaviorUtil, "org/allbinary/game/layer/behavior/GDBehaviorUtil" unless const_defined?(:GDBehaviorUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Behavior; autoload :PathFindingBehavior, "org/allbinary/game/layer/behavior/PathFindingBehavior" unless const_defined?(:PathFindingBehavior, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :CollidableDestroyableDamageableLayer, "org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" unless const_defined?(:CollidableDestroyableDamageableLayer, false); end; end; end; end; end
module ::Org; module Allbinary; module ThreadPackage; autoload :PathFindingThreadPool, "org/allbinary/thread/PathFindingThreadPool" unless const_defined?(:PathFindingThreadPool, false); end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :SmallIntegerSingletonFactory, "org/allbinary/logic/math/SmallIntegerSingletonFactory" unless const_defined?(:SmallIntegerSingletonFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD1Action1GDNodes, "org/allbinary/game/canvas/node/action/GD1Action1GDNodes" unless const_defined?(:GD1Action1GDNodes, false); end; end; end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD1Action0GDNodes, "org/allbinary/game/canvas/node/action/GD1Action0GDNodes" unless const_defined?(:GD1Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD1Action0GDNodes, "org/allbinary/game/canvas/node/action/GD1Action0GDNodes" unless const_defined?(:GD1Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD1Action0GDNodes, "org/allbinary/game/canvas/node/action/GD1Action0GDNodes" unless const_defined?(:GD1Action0GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD1Action1GDNodes, "org/allbinary/game/canvas/node/action/GD1Action1GDNodes" unless const_defined?(:GD1Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD1Action1GDNodes, "org/allbinary/game/canvas/node/action/GD1Action1GDNodes" unless const_defined?(:GD1Action1GDNodes, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action; autoload :GD1Action0GDNodes, "org/allbinary/game/canvas/node/action/GD1Action0GDNodes" unless const_defined?(:GD1Action0GDNodes, false); end; end; end; end; end; end
autoload :GD1LayoutUtil, "org/allbinary/game/canvas/GD1LayoutUtil" unless const_defined?(:GD1LayoutUtil, false)
autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false)
autoload :GDGameSoftwareInfo, "org/allbinary/game/canvas/GDGameSoftwareInfo" unless const_defined?(:GDGameSoftwareInfo, false)
autoload :GDGlobalSpecialAnimationImageResources, "org/allbinary/game/canvas/GDGlobalSpecialAnimationImageResources" unless const_defined?(:GDGlobalSpecialAnimationImageResources, false)

begin
    GD1SpecialAnimationActionGDNodes.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
