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
<xsl:when test="$index=0 and $GD_EXTERNAL_LAYOUT_INDEX=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=0 and $GD_EXTERNAL_LAYOUT_INDEX=1"><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExternalLinkLayoutGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#externalLayouts - externalLayoutsGDNodes
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

#LayoutExternalEvent name=Phase1
class GD0Game0ExternalLinkLayoutGDNode
    attr_accessor :logUtil, :commonStrings, :stringUtil, :nullUtil, :arrayUtil, :gdUtil, :gameGlobals, :globals, :gdObjectsFactory

    def jfields_org_allbinary_game_canvas_GD0Game0ExternalLinkLayoutGDNode
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
        @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
        @arrayUtil = ::Org::Allbinary::Util::ArrayUtil.getInstance()
        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        @gameGlobals = GDGameGlobals.getInstance()
        @globals = GD0SpecialAnimationGlobals.getInstance()
        @gdObjectsFactory = GD0GDObjectsFactory.getInstance()
    end
    

    def self.getInstance()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD0Game0ExternalLinkLayoutGDNode.new()
        end
        return @@instance
    end
    

    def initialize()
        jfields_org_allbinary_game_canvas_GD0Game0ExternalLinkLayoutGDNode
    end
    

    def init(imageResources, resources)
        begin
            @logUtil.putF(@commonStrings.START, self, @commonStrings.CONSTRUCTOR)
            scale = GD0LayoutUtil.getInstance().scale
            scaleLayout = 1
            scaleTouchButtons = 1.0
            if @gameGlobals.nodeArray[@gameGlobals.NODE_106] != nil
                raise RuntimeError.new("106")
            end
            _NODE_106 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @imageResources = GD0SpecialAnimationImageResources.getInstance()
                    @resources = GD0SpecialAnimationGDResources.getInstance()
                    @EVENT_AS_STRING_106 = "Event - nodeId=N65642 - 106 position=1 totalRecursions=-1 type= disable="
                end
                

                # throws Exception
                define_method(:process) do ||
                    @logUtil.putF((@EVENT_AS_STRING_106).java_text + "LandscapeBases", self, @commonStrings.PROCESS)
                    GD0GameExternal0CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal1CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal2CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal3CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal4CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal5CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal6CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal7CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal8CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal9CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal10CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal11CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal12CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal13CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal14CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal15CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal16CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal17CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal18CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal19CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal20CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal21CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal22CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal23CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal24CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal25CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal26CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal27CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal28CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal29CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal30CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal31CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal32CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal33CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal34CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal35CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal36CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal37CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal38CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal39CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal40CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal41CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal42CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal43CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal44CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal45CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal46CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal47CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal48CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal49CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal50CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal51CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal52CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal53CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal54CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal55CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal56CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal57CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal58CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal59CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal60CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal61CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal62CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal63CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal64CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal65CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal66CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal67CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal68CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal69CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal70CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal71CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal72CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal73CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal74CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal75CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal76CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal77CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal78CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal79CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal80CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal81CreateInstance.getInstance().init(@imageResources, @resources)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                    GD0GameExternal82CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal83CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal84CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal85CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal86CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal87CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal88CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal89CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal90CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal91CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal92CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal93CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal94CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal95CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal96CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal97CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal98CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal99CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal100CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal101CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal102CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal103CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal104CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal105CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal106CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal107CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal108CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal109CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal110CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal111CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal112CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal113CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal114CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal115CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal116CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal117CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal118CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal119CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal120CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal121CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal122CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal123CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal124CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal125CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal126CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal127CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal128CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal129CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal130CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal131CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal132CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal133CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal134CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal135CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal136CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal137CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal138CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal139CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal140CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal141CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal142CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal143CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal144CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal145CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal146CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal147CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal148CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal149CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal150CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal151CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal152CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal153CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal154CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal155CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal156CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal157CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal158CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal159CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal160CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal161CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal162CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal163CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal164CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal165CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal166CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal167CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal168CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal169CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal170CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal171CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal172CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal173CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal174CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal175CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal176CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal177CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal178CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal179CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal180CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal181CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal182CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal183CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal184CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal185CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal186CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal187CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal188CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal189CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal190CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal191CreateInstance.getInstance().init(@imageResources, @resources)
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                    GD0GameExternal192CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal193CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal194CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal195CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal196CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal197CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal198CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal199CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal200CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal201CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal202CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal203CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal204CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal205CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal206CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal207CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal208CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal209CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal210CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal211CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal212CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal213CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal214CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal215CreateInstance.getInstance().init(@imageResources, @resources)
                    return true
                end
                java_overload :process, 0
            end.new(106)
            @gameGlobals.nodeArray[@gameGlobals.NODE_106] = _NODE_106
            @globals.LandscapeBasesGDNode = _NODE_106
            @logUtil.putF(@commonStrings.END_, self, @commonStrings.CONSTRUCTOR)
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.CONSTRUCTOR, e)
        end
    end

    def self.instance()
        GD0Game0ExternalLinkLayoutGDNode.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD0Game0ExternalLinkLayoutGDNode.java_static_fields unless @java_static_fields_started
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
            GD0Game0ExternalLinkLayoutGDNode.java_static_fields
            return GD0Game0ExternalLinkLayoutGDNode.const_get(name, false) if GD0Game0ExternalLinkLayoutGDNode.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONArray, "org/json/me/JSONArray" unless const_defined?(:JSONArray, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Animation; module Special; autoload :SpecialAnimation, "org/allbinary/animation/special/SpecialAnimation" unless const_defined?(:SpecialAnimation, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDExtensionGDNodes, "org/allbinary/game/canvas/GDExtensionGDNodes" unless const_defined?(:GDExtensionGDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :JSONPersistance, "org/allbinary/game/configuration/persistance/JSONPersistance" unless const_defined?(:JSONPersistance, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :BaseGDNodeStats, "org/allbinary/game/layout/BaseGDNodeStats" unless const_defined?(:BaseGDNodeStats, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNodeStatsFactory, "org/allbinary/game/layout/GDNodeStatsFactory" unless const_defined?(:GDNodeStatsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNode, "org/allbinary/game/layout/GDNode" unless const_defined?(:GDNode, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :TempGameLayerUtil, "org/allbinary/game/layer/special/TempGameLayerUtil" unless const_defined?(:TempGameLayerUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Rand; autoload :MyRandomFactory, "org/allbinary/game/rand/MyRandomFactory" unless const_defined?(:MyRandomFactory, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; autoload :TsUtil, "org/allbinary/TsUtil" unless const_defined?(:TsUtil, false); end; end
autoload :GD0GDObjectsFactory, "org/allbinary/game/canvas/GD0GDObjectsFactory" unless const_defined?(:GD0GDObjectsFactory, false)
autoload :GD0GameExternal0CreateInstance, "org/allbinary/game/canvas/GD0GameExternal0CreateInstance" unless const_defined?(:GD0GameExternal0CreateInstance, false)
autoload :GD0GameExternal100CreateInstance, "org/allbinary/game/canvas/GD0GameExternal100CreateInstance" unless const_defined?(:GD0GameExternal100CreateInstance, false)
autoload :GD0GameExternal101CreateInstance, "org/allbinary/game/canvas/GD0GameExternal101CreateInstance" unless const_defined?(:GD0GameExternal101CreateInstance, false)
autoload :GD0GameExternal102CreateInstance, "org/allbinary/game/canvas/GD0GameExternal102CreateInstance" unless const_defined?(:GD0GameExternal102CreateInstance, false)
autoload :GD0GameExternal103CreateInstance, "org/allbinary/game/canvas/GD0GameExternal103CreateInstance" unless const_defined?(:GD0GameExternal103CreateInstance, false)
autoload :GD0GameExternal104CreateInstance, "org/allbinary/game/canvas/GD0GameExternal104CreateInstance" unless const_defined?(:GD0GameExternal104CreateInstance, false)
autoload :GD0GameExternal105CreateInstance, "org/allbinary/game/canvas/GD0GameExternal105CreateInstance" unless const_defined?(:GD0GameExternal105CreateInstance, false)
autoload :GD0GameExternal106CreateInstance, "org/allbinary/game/canvas/GD0GameExternal106CreateInstance" unless const_defined?(:GD0GameExternal106CreateInstance, false)
autoload :GD0GameExternal107CreateInstance, "org/allbinary/game/canvas/GD0GameExternal107CreateInstance" unless const_defined?(:GD0GameExternal107CreateInstance, false)
autoload :GD0GameExternal108CreateInstance, "org/allbinary/game/canvas/GD0GameExternal108CreateInstance" unless const_defined?(:GD0GameExternal108CreateInstance, false)
autoload :GD0GameExternal109CreateInstance, "org/allbinary/game/canvas/GD0GameExternal109CreateInstance" unless const_defined?(:GD0GameExternal109CreateInstance, false)
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>autoload :GD0GameExternal10CreateInstance, "org/allbinary/game/canvas/GD0GameExternal10CreateInstance" unless const_defined?(:GD0GameExternal10CreateInstance, false)
autoload :GD0GameExternal110CreateInstance, "org/allbinary/game/canvas/GD0GameExternal110CreateInstance" unless const_defined?(:GD0GameExternal110CreateInstance, false)
autoload :GD0GameExternal111CreateInstance, "org/allbinary/game/canvas/GD0GameExternal111CreateInstance" unless const_defined?(:GD0GameExternal111CreateInstance, false)
autoload :GD0GameExternal112CreateInstance, "org/allbinary/game/canvas/GD0GameExternal112CreateInstance" unless const_defined?(:GD0GameExternal112CreateInstance, false)
autoload :GD0GameExternal113CreateInstance, "org/allbinary/game/canvas/GD0GameExternal113CreateInstance" unless const_defined?(:GD0GameExternal113CreateInstance, false)
autoload :GD0GameExternal114CreateInstance, "org/allbinary/game/canvas/GD0GameExternal114CreateInstance" unless const_defined?(:GD0GameExternal114CreateInstance, false)
autoload :GD0GameExternal115CreateInstance, "org/allbinary/game/canvas/GD0GameExternal115CreateInstance" unless const_defined?(:GD0GameExternal115CreateInstance, false)
autoload :GD0GameExternal116CreateInstance, "org/allbinary/game/canvas/GD0GameExternal116CreateInstance" unless const_defined?(:GD0GameExternal116CreateInstance, false)
autoload :GD0GameExternal117CreateInstance, "org/allbinary/game/canvas/GD0GameExternal117CreateInstance" unless const_defined?(:GD0GameExternal117CreateInstance, false)
autoload :GD0GameExternal118CreateInstance, "org/allbinary/game/canvas/GD0GameExternal118CreateInstance" unless const_defined?(:GD0GameExternal118CreateInstance, false)
autoload :GD0GameExternal119CreateInstance, "org/allbinary/game/canvas/GD0GameExternal119CreateInstance" unless const_defined?(:GD0GameExternal119CreateInstance, false)
autoload :GD0GameExternal11CreateInstance, "org/allbinary/game/canvas/GD0GameExternal11CreateInstance" unless const_defined?(:GD0GameExternal11CreateInstance, false)
autoload :GD0GameExternal120CreateInstance, "org/allbinary/game/canvas/GD0GameExternal120CreateInstance" unless const_defined?(:GD0GameExternal120CreateInstance, false)
autoload :GD0GameExternal121CreateInstance, "org/allbinary/game/canvas/GD0GameExternal121CreateInstance" unless const_defined?(:GD0GameExternal121CreateInstance, false)
autoload :GD0GameExternal122CreateInstance, "org/allbinary/game/canvas/GD0GameExternal122CreateInstance" unless const_defined?(:GD0GameExternal122CreateInstance, false)
autoload :GD0GameExternal123CreateInstance, "org/allbinary/game/canvas/GD0GameExternal123CreateInstance" unless const_defined?(:GD0GameExternal123CreateInstance, false)
autoload :GD0GameExternal124CreateInstance, "org/allbinary/game/canvas/GD0GameExternal124CreateInstance" unless const_defined?(:GD0GameExternal124CreateInstance, false)
autoload :GD0GameExternal125CreateInstance, "org/allbinary/game/canvas/GD0GameExternal125CreateInstance" unless const_defined?(:GD0GameExternal125CreateInstance, false)
autoload :GD0GameExternal126CreateInstance, "org/allbinary/game/canvas/GD0GameExternal126CreateInstance" unless const_defined?(:GD0GameExternal126CreateInstance, false)
autoload :GD0GameExternal127CreateInstance, "org/allbinary/game/canvas/GD0GameExternal127CreateInstance" unless const_defined?(:GD0GameExternal127CreateInstance, false)
autoload :GD0GameExternal128CreateInstance, "org/allbinary/game/canvas/GD0GameExternal128CreateInstance" unless const_defined?(:GD0GameExternal128CreateInstance, false)
autoload :GD0GameExternal129CreateInstance, "org/allbinary/game/canvas/GD0GameExternal129CreateInstance" unless const_defined?(:GD0GameExternal129CreateInstance, false)
autoload :GD0GameExternal12CreateInstance, "org/allbinary/game/canvas/GD0GameExternal12CreateInstance" unless const_defined?(:GD0GameExternal12CreateInstance, false)
autoload :GD0GameExternal130CreateInstance, "org/allbinary/game/canvas/GD0GameExternal130CreateInstance" unless const_defined?(:GD0GameExternal130CreateInstance, false)
autoload :GD0GameExternal131CreateInstance, "org/allbinary/game/canvas/GD0GameExternal131CreateInstance" unless const_defined?(:GD0GameExternal131CreateInstance, false)
autoload :GD0GameExternal132CreateInstance, "org/allbinary/game/canvas/GD0GameExternal132CreateInstance" unless const_defined?(:GD0GameExternal132CreateInstance, false)
autoload :GD0GameExternal133CreateInstance, "org/allbinary/game/canvas/GD0GameExternal133CreateInstance" unless const_defined?(:GD0GameExternal133CreateInstance, false)
autoload :GD0GameExternal134CreateInstance, "org/allbinary/game/canvas/GD0GameExternal134CreateInstance" unless const_defined?(:GD0GameExternal134CreateInstance, false)
autoload :GD0GameExternal135CreateInstance, "org/allbinary/game/canvas/GD0GameExternal135CreateInstance" unless const_defined?(:GD0GameExternal135CreateInstance, false)
autoload :GD0GameExternal136CreateInstance, "org/allbinary/game/canvas/GD0GameExternal136CreateInstance" unless const_defined?(:GD0GameExternal136CreateInstance, false)
autoload :GD0GameExternal137CreateInstance, "org/allbinary/game/canvas/GD0GameExternal137CreateInstance" unless const_defined?(:GD0GameExternal137CreateInstance, false)
autoload :GD0GameExternal138CreateInstance, "org/allbinary/game/canvas/GD0GameExternal138CreateInstance" unless const_defined?(:GD0GameExternal138CreateInstance, false)
autoload :GD0GameExternal139CreateInstance, "org/allbinary/game/canvas/GD0GameExternal139CreateInstance" unless const_defined?(:GD0GameExternal139CreateInstance, false)
autoload :GD0GameExternal13CreateInstance, "org/allbinary/game/canvas/GD0GameExternal13CreateInstance" unless const_defined?(:GD0GameExternal13CreateInstance, false)
autoload :GD0GameExternal140CreateInstance, "org/allbinary/game/canvas/GD0GameExternal140CreateInstance" unless const_defined?(:GD0GameExternal140CreateInstance, false)
autoload :GD0GameExternal141CreateInstance, "org/allbinary/game/canvas/GD0GameExternal141CreateInstance" unless const_defined?(:GD0GameExternal141CreateInstance, false)
autoload :GD0GameExternal142CreateInstance, "org/allbinary/game/canvas/GD0GameExternal142CreateInstance" unless const_defined?(:GD0GameExternal142CreateInstance, false)
autoload :GD0GameExternal143CreateInstance, "org/allbinary/game/canvas/GD0GameExternal143CreateInstance" unless const_defined?(:GD0GameExternal143CreateInstance, false)
autoload :GD0GameExternal144CreateInstance, "org/allbinary/game/canvas/GD0GameExternal144CreateInstance" unless const_defined?(:GD0GameExternal144CreateInstance, false)
autoload :GD0GameExternal145CreateInstance, "org/allbinary/game/canvas/GD0GameExternal145CreateInstance" unless const_defined?(:GD0GameExternal145CreateInstance, false)
autoload :GD0GameExternal146CreateInstance, "org/allbinary/game/canvas/GD0GameExternal146CreateInstance" unless const_defined?(:GD0GameExternal146CreateInstance, false)
autoload :GD0GameExternal147CreateInstance, "org/allbinary/game/canvas/GD0GameExternal147CreateInstance" unless const_defined?(:GD0GameExternal147CreateInstance, false)
autoload :GD0GameExternal148CreateInstance, "org/allbinary/game/canvas/GD0GameExternal148CreateInstance" unless const_defined?(:GD0GameExternal148CreateInstance, false)
autoload :GD0GameExternal149CreateInstance, "org/allbinary/game/canvas/GD0GameExternal149CreateInstance" unless const_defined?(:GD0GameExternal149CreateInstance, false)
autoload :GD0GameExternal14CreateInstance, "org/allbinary/game/canvas/GD0GameExternal14CreateInstance" unless const_defined?(:GD0GameExternal14CreateInstance, false)
autoload :GD0GameExternal150CreateInstance, "org/allbinary/game/canvas/GD0GameExternal150CreateInstance" unless const_defined?(:GD0GameExternal150CreateInstance, false)
autoload :GD0GameExternal151CreateInstance, "org/allbinary/game/canvas/GD0GameExternal151CreateInstance" unless const_defined?(:GD0GameExternal151CreateInstance, false)
autoload :GD0GameExternal152CreateInstance, "org/allbinary/game/canvas/GD0GameExternal152CreateInstance" unless const_defined?(:GD0GameExternal152CreateInstance, false)
autoload :GD0GameExternal153CreateInstance, "org/allbinary/game/canvas/GD0GameExternal153CreateInstance" unless const_defined?(:GD0GameExternal153CreateInstance, false)
autoload :GD0GameExternal154CreateInstance, "org/allbinary/game/canvas/GD0GameExternal154CreateInstance" unless const_defined?(:GD0GameExternal154CreateInstance, false)
autoload :GD0GameExternal155CreateInstance, "org/allbinary/game/canvas/GD0GameExternal155CreateInstance" unless const_defined?(:GD0GameExternal155CreateInstance, false)
autoload :GD0GameExternal156CreateInstance, "org/allbinary/game/canvas/GD0GameExternal156CreateInstance" unless const_defined?(:GD0GameExternal156CreateInstance, false)
autoload :GD0GameExternal157CreateInstance, "org/allbinary/game/canvas/GD0GameExternal157CreateInstance" unless const_defined?(:GD0GameExternal157CreateInstance, false)
autoload :GD0GameExternal158CreateInstance, "org/allbinary/game/canvas/GD0GameExternal158CreateInstance" unless const_defined?(:GD0GameExternal158CreateInstance, false)
autoload :GD0GameExternal159CreateInstance, "org/allbinary/game/canvas/GD0GameExternal159CreateInstance" unless const_defined?(:GD0GameExternal159CreateInstance, false)
autoload :GD0GameExternal15CreateInstance, "org/allbinary/game/canvas/GD0GameExternal15CreateInstance" unless const_defined?(:GD0GameExternal15CreateInstance, false)
autoload :GD0GameExternal160CreateInstance, "org/allbinary/game/canvas/GD0GameExternal160CreateInstance" unless const_defined?(:GD0GameExternal160CreateInstance, false)
autoload :GD0GameExternal161CreateInstance, "org/allbinary/game/canvas/GD0GameExternal161CreateInstance" unless const_defined?(:GD0GameExternal161CreateInstance, false)
autoload :GD0GameExternal162CreateInstance, "org/allbinary/game/canvas/GD0GameExternal162CreateInstance" unless const_defined?(:GD0GameExternal162CreateInstance, false)
autoload :GD0GameExternal163CreateInstance, "org/allbinary/game/canvas/GD0GameExternal163CreateInstance" unless const_defined?(:GD0GameExternal163CreateInstance, false)
autoload :GD0GameExternal164CreateInstance, "org/allbinary/game/canvas/GD0GameExternal164CreateInstance" unless const_defined?(:GD0GameExternal164CreateInstance, false)
autoload :GD0GameExternal165CreateInstance, "org/allbinary/game/canvas/GD0GameExternal165CreateInstance" unless const_defined?(:GD0GameExternal165CreateInstance, false)
autoload :GD0GameExternal166CreateInstance, "org/allbinary/game/canvas/GD0GameExternal166CreateInstance" unless const_defined?(:GD0GameExternal166CreateInstance, false)
autoload :GD0GameExternal167CreateInstance, "org/allbinary/game/canvas/GD0GameExternal167CreateInstance" unless const_defined?(:GD0GameExternal167CreateInstance, false)
autoload :GD0GameExternal168CreateInstance, "org/allbinary/game/canvas/GD0GameExternal168CreateInstance" unless const_defined?(:GD0GameExternal168CreateInstance, false)
autoload :GD0GameExternal169CreateInstance, "org/allbinary/game/canvas/GD0GameExternal169CreateInstance" unless const_defined?(:GD0GameExternal169CreateInstance, false)
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>autoload :GD0GameExternal16CreateInstance, "org/allbinary/game/canvas/GD0GameExternal16CreateInstance" unless const_defined?(:GD0GameExternal16CreateInstance, false)
autoload :GD0GameExternal170CreateInstance, "org/allbinary/game/canvas/GD0GameExternal170CreateInstance" unless const_defined?(:GD0GameExternal170CreateInstance, false)
autoload :GD0GameExternal171CreateInstance, "org/allbinary/game/canvas/GD0GameExternal171CreateInstance" unless const_defined?(:GD0GameExternal171CreateInstance, false)
autoload :GD0GameExternal172CreateInstance, "org/allbinary/game/canvas/GD0GameExternal172CreateInstance" unless const_defined?(:GD0GameExternal172CreateInstance, false)
autoload :GD0GameExternal173CreateInstance, "org/allbinary/game/canvas/GD0GameExternal173CreateInstance" unless const_defined?(:GD0GameExternal173CreateInstance, false)
autoload :GD0GameExternal174CreateInstance, "org/allbinary/game/canvas/GD0GameExternal174CreateInstance" unless const_defined?(:GD0GameExternal174CreateInstance, false)
autoload :GD0GameExternal175CreateInstance, "org/allbinary/game/canvas/GD0GameExternal175CreateInstance" unless const_defined?(:GD0GameExternal175CreateInstance, false)
autoload :GD0GameExternal176CreateInstance, "org/allbinary/game/canvas/GD0GameExternal176CreateInstance" unless const_defined?(:GD0GameExternal176CreateInstance, false)
autoload :GD0GameExternal177CreateInstance, "org/allbinary/game/canvas/GD0GameExternal177CreateInstance" unless const_defined?(:GD0GameExternal177CreateInstance, false)
autoload :GD0GameExternal178CreateInstance, "org/allbinary/game/canvas/GD0GameExternal178CreateInstance" unless const_defined?(:GD0GameExternal178CreateInstance, false)
autoload :GD0GameExternal179CreateInstance, "org/allbinary/game/canvas/GD0GameExternal179CreateInstance" unless const_defined?(:GD0GameExternal179CreateInstance, false)
autoload :GD0GameExternal17CreateInstance, "org/allbinary/game/canvas/GD0GameExternal17CreateInstance" unless const_defined?(:GD0GameExternal17CreateInstance, false)
autoload :GD0GameExternal180CreateInstance, "org/allbinary/game/canvas/GD0GameExternal180CreateInstance" unless const_defined?(:GD0GameExternal180CreateInstance, false)
autoload :GD0GameExternal181CreateInstance, "org/allbinary/game/canvas/GD0GameExternal181CreateInstance" unless const_defined?(:GD0GameExternal181CreateInstance, false)
autoload :GD0GameExternal182CreateInstance, "org/allbinary/game/canvas/GD0GameExternal182CreateInstance" unless const_defined?(:GD0GameExternal182CreateInstance, false)
autoload :GD0GameExternal183CreateInstance, "org/allbinary/game/canvas/GD0GameExternal183CreateInstance" unless const_defined?(:GD0GameExternal183CreateInstance, false)
autoload :GD0GameExternal184CreateInstance, "org/allbinary/game/canvas/GD0GameExternal184CreateInstance" unless const_defined?(:GD0GameExternal184CreateInstance, false)
autoload :GD0GameExternal185CreateInstance, "org/allbinary/game/canvas/GD0GameExternal185CreateInstance" unless const_defined?(:GD0GameExternal185CreateInstance, false)
autoload :GD0GameExternal186CreateInstance, "org/allbinary/game/canvas/GD0GameExternal186CreateInstance" unless const_defined?(:GD0GameExternal186CreateInstance, false)
autoload :GD0GameExternal187CreateInstance, "org/allbinary/game/canvas/GD0GameExternal187CreateInstance" unless const_defined?(:GD0GameExternal187CreateInstance, false)
autoload :GD0GameExternal188CreateInstance, "org/allbinary/game/canvas/GD0GameExternal188CreateInstance" unless const_defined?(:GD0GameExternal188CreateInstance, false)
autoload :GD0GameExternal189CreateInstance, "org/allbinary/game/canvas/GD0GameExternal189CreateInstance" unless const_defined?(:GD0GameExternal189CreateInstance, false)
autoload :GD0GameExternal18CreateInstance, "org/allbinary/game/canvas/GD0GameExternal18CreateInstance" unless const_defined?(:GD0GameExternal18CreateInstance, false)
autoload :GD0GameExternal190CreateInstance, "org/allbinary/game/canvas/GD0GameExternal190CreateInstance" unless const_defined?(:GD0GameExternal190CreateInstance, false)
autoload :GD0GameExternal191CreateInstance, "org/allbinary/game/canvas/GD0GameExternal191CreateInstance" unless const_defined?(:GD0GameExternal191CreateInstance, false)
autoload :GD0GameExternal192CreateInstance, "org/allbinary/game/canvas/GD0GameExternal192CreateInstance" unless const_defined?(:GD0GameExternal192CreateInstance, false)
autoload :GD0GameExternal193CreateInstance, "org/allbinary/game/canvas/GD0GameExternal193CreateInstance" unless const_defined?(:GD0GameExternal193CreateInstance, false)
autoload :GD0GameExternal194CreateInstance, "org/allbinary/game/canvas/GD0GameExternal194CreateInstance" unless const_defined?(:GD0GameExternal194CreateInstance, false)
autoload :GD0GameExternal195CreateInstance, "org/allbinary/game/canvas/GD0GameExternal195CreateInstance" unless const_defined?(:GD0GameExternal195CreateInstance, false)
autoload :GD0GameExternal196CreateInstance, "org/allbinary/game/canvas/GD0GameExternal196CreateInstance" unless const_defined?(:GD0GameExternal196CreateInstance, false)
autoload :GD0GameExternal197CreateInstance, "org/allbinary/game/canvas/GD0GameExternal197CreateInstance" unless const_defined?(:GD0GameExternal197CreateInstance, false)
autoload :GD0GameExternal198CreateInstance, "org/allbinary/game/canvas/GD0GameExternal198CreateInstance" unless const_defined?(:GD0GameExternal198CreateInstance, false)
autoload :GD0GameExternal199CreateInstance, "org/allbinary/game/canvas/GD0GameExternal199CreateInstance" unless const_defined?(:GD0GameExternal199CreateInstance, false)
autoload :GD0GameExternal19CreateInstance, "org/allbinary/game/canvas/GD0GameExternal19CreateInstance" unless const_defined?(:GD0GameExternal19CreateInstance, false)
autoload :GD0GameExternal1CreateInstance, "org/allbinary/game/canvas/GD0GameExternal1CreateInstance" unless const_defined?(:GD0GameExternal1CreateInstance, false)
autoload :GD0GameExternal200CreateInstance, "org/allbinary/game/canvas/GD0GameExternal200CreateInstance" unless const_defined?(:GD0GameExternal200CreateInstance, false)
autoload :GD0GameExternal201CreateInstance, "org/allbinary/game/canvas/GD0GameExternal201CreateInstance" unless const_defined?(:GD0GameExternal201CreateInstance, false)
autoload :GD0GameExternal202CreateInstance, "org/allbinary/game/canvas/GD0GameExternal202CreateInstance" unless const_defined?(:GD0GameExternal202CreateInstance, false)
autoload :GD0GameExternal203CreateInstance, "org/allbinary/game/canvas/GD0GameExternal203CreateInstance" unless const_defined?(:GD0GameExternal203CreateInstance, false)
autoload :GD0GameExternal204CreateInstance, "org/allbinary/game/canvas/GD0GameExternal204CreateInstance" unless const_defined?(:GD0GameExternal204CreateInstance, false)
autoload :GD0GameExternal205CreateInstance, "org/allbinary/game/canvas/GD0GameExternal205CreateInstance" unless const_defined?(:GD0GameExternal205CreateInstance, false)
autoload :GD0GameExternal206CreateInstance, "org/allbinary/game/canvas/GD0GameExternal206CreateInstance" unless const_defined?(:GD0GameExternal206CreateInstance, false)
autoload :GD0GameExternal207CreateInstance, "org/allbinary/game/canvas/GD0GameExternal207CreateInstance" unless const_defined?(:GD0GameExternal207CreateInstance, false)
autoload :GD0GameExternal208CreateInstance, "org/allbinary/game/canvas/GD0GameExternal208CreateInstance" unless const_defined?(:GD0GameExternal208CreateInstance, false)
autoload :GD0GameExternal209CreateInstance, "org/allbinary/game/canvas/GD0GameExternal209CreateInstance" unless const_defined?(:GD0GameExternal209CreateInstance, false)
autoload :GD0GameExternal20CreateInstance, "org/allbinary/game/canvas/GD0GameExternal20CreateInstance" unless const_defined?(:GD0GameExternal20CreateInstance, false)
autoload :GD0GameExternal210CreateInstance, "org/allbinary/game/canvas/GD0GameExternal210CreateInstance" unless const_defined?(:GD0GameExternal210CreateInstance, false)
autoload :GD0GameExternal211CreateInstance, "org/allbinary/game/canvas/GD0GameExternal211CreateInstance" unless const_defined?(:GD0GameExternal211CreateInstance, false)
autoload :GD0GameExternal212CreateInstance, "org/allbinary/game/canvas/GD0GameExternal212CreateInstance" unless const_defined?(:GD0GameExternal212CreateInstance, false)
autoload :GD0GameExternal213CreateInstance, "org/allbinary/game/canvas/GD0GameExternal213CreateInstance" unless const_defined?(:GD0GameExternal213CreateInstance, false)
autoload :GD0GameExternal214CreateInstance, "org/allbinary/game/canvas/GD0GameExternal214CreateInstance" unless const_defined?(:GD0GameExternal214CreateInstance, false)
autoload :GD0GameExternal215CreateInstance, "org/allbinary/game/canvas/GD0GameExternal215CreateInstance" unless const_defined?(:GD0GameExternal215CreateInstance, false)
autoload :GD0GameExternal21CreateInstance, "org/allbinary/game/canvas/GD0GameExternal21CreateInstance" unless const_defined?(:GD0GameExternal21CreateInstance, false)
autoload :GD0GameExternal22CreateInstance, "org/allbinary/game/canvas/GD0GameExternal22CreateInstance" unless const_defined?(:GD0GameExternal22CreateInstance, false)
autoload :GD0GameExternal23CreateInstance, "org/allbinary/game/canvas/GD0GameExternal23CreateInstance" unless const_defined?(:GD0GameExternal23CreateInstance, false)
autoload :GD0GameExternal24CreateInstance, "org/allbinary/game/canvas/GD0GameExternal24CreateInstance" unless const_defined?(:GD0GameExternal24CreateInstance, false)
autoload :GD0GameExternal25CreateInstance, "org/allbinary/game/canvas/GD0GameExternal25CreateInstance" unless const_defined?(:GD0GameExternal25CreateInstance, false)
autoload :GD0GameExternal26CreateInstance, "org/allbinary/game/canvas/GD0GameExternal26CreateInstance" unless const_defined?(:GD0GameExternal26CreateInstance, false)
autoload :GD0GameExternal27CreateInstance, "org/allbinary/game/canvas/GD0GameExternal27CreateInstance" unless const_defined?(:GD0GameExternal27CreateInstance, false)
autoload :GD0GameExternal28CreateInstance, "org/allbinary/game/canvas/GD0GameExternal28CreateInstance" unless const_defined?(:GD0GameExternal28CreateInstance, false)
autoload :GD0GameExternal29CreateInstance, "org/allbinary/game/canvas/GD0GameExternal29CreateInstance" unless const_defined?(:GD0GameExternal29CreateInstance, false)
autoload :GD0GameExternal2CreateInstance, "org/allbinary/game/canvas/GD0GameExternal2CreateInstance" unless const_defined?(:GD0GameExternal2CreateInstance, false)
autoload :GD0GameExternal30CreateInstance, "org/allbinary/game/canvas/GD0GameExternal30CreateInstance" unless const_defined?(:GD0GameExternal30CreateInstance, false)
autoload :GD0GameExternal31CreateInstance, "org/allbinary/game/canvas/GD0GameExternal31CreateInstance" unless const_defined?(:GD0GameExternal31CreateInstance, false)
autoload :GD0GameExternal32CreateInstance, "org/allbinary/game/canvas/GD0GameExternal32CreateInstance" unless const_defined?(:GD0GameExternal32CreateInstance, false)
autoload :GD0GameExternal33CreateInstance, "org/allbinary/game/canvas/GD0GameExternal33CreateInstance" unless const_defined?(:GD0GameExternal33CreateInstance, false)
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>autoload :GD0GameExternal34CreateInstance, "org/allbinary/game/canvas/GD0GameExternal34CreateInstance" unless const_defined?(:GD0GameExternal34CreateInstance, false)
autoload :GD0GameExternal35CreateInstance, "org/allbinary/game/canvas/GD0GameExternal35CreateInstance" unless const_defined?(:GD0GameExternal35CreateInstance, false)
autoload :GD0GameExternal36CreateInstance, "org/allbinary/game/canvas/GD0GameExternal36CreateInstance" unless const_defined?(:GD0GameExternal36CreateInstance, false)
autoload :GD0GameExternal37CreateInstance, "org/allbinary/game/canvas/GD0GameExternal37CreateInstance" unless const_defined?(:GD0GameExternal37CreateInstance, false)
autoload :GD0GameExternal38CreateInstance, "org/allbinary/game/canvas/GD0GameExternal38CreateInstance" unless const_defined?(:GD0GameExternal38CreateInstance, false)
autoload :GD0GameExternal39CreateInstance, "org/allbinary/game/canvas/GD0GameExternal39CreateInstance" unless const_defined?(:GD0GameExternal39CreateInstance, false)
autoload :GD0GameExternal3CreateInstance, "org/allbinary/game/canvas/GD0GameExternal3CreateInstance" unless const_defined?(:GD0GameExternal3CreateInstance, false)
autoload :GD0GameExternal40CreateInstance, "org/allbinary/game/canvas/GD0GameExternal40CreateInstance" unless const_defined?(:GD0GameExternal40CreateInstance, false)
autoload :GD0GameExternal41CreateInstance, "org/allbinary/game/canvas/GD0GameExternal41CreateInstance" unless const_defined?(:GD0GameExternal41CreateInstance, false)
autoload :GD0GameExternal42CreateInstance, "org/allbinary/game/canvas/GD0GameExternal42CreateInstance" unless const_defined?(:GD0GameExternal42CreateInstance, false)
autoload :GD0GameExternal43CreateInstance, "org/allbinary/game/canvas/GD0GameExternal43CreateInstance" unless const_defined?(:GD0GameExternal43CreateInstance, false)
autoload :GD0GameExternal44CreateInstance, "org/allbinary/game/canvas/GD0GameExternal44CreateInstance" unless const_defined?(:GD0GameExternal44CreateInstance, false)
autoload :GD0GameExternal45CreateInstance, "org/allbinary/game/canvas/GD0GameExternal45CreateInstance" unless const_defined?(:GD0GameExternal45CreateInstance, false)
autoload :GD0GameExternal46CreateInstance, "org/allbinary/game/canvas/GD0GameExternal46CreateInstance" unless const_defined?(:GD0GameExternal46CreateInstance, false)
autoload :GD0GameExternal47CreateInstance, "org/allbinary/game/canvas/GD0GameExternal47CreateInstance" unless const_defined?(:GD0GameExternal47CreateInstance, false)
autoload :GD0GameExternal48CreateInstance, "org/allbinary/game/canvas/GD0GameExternal48CreateInstance" unless const_defined?(:GD0GameExternal48CreateInstance, false)
autoload :GD0GameExternal49CreateInstance, "org/allbinary/game/canvas/GD0GameExternal49CreateInstance" unless const_defined?(:GD0GameExternal49CreateInstance, false)
autoload :GD0GameExternal4CreateInstance, "org/allbinary/game/canvas/GD0GameExternal4CreateInstance" unless const_defined?(:GD0GameExternal4CreateInstance, false)
autoload :GD0GameExternal50CreateInstance, "org/allbinary/game/canvas/GD0GameExternal50CreateInstance" unless const_defined?(:GD0GameExternal50CreateInstance, false)
autoload :GD0GameExternal51CreateInstance, "org/allbinary/game/canvas/GD0GameExternal51CreateInstance" unless const_defined?(:GD0GameExternal51CreateInstance, false)
autoload :GD0GameExternal52CreateInstance, "org/allbinary/game/canvas/GD0GameExternal52CreateInstance" unless const_defined?(:GD0GameExternal52CreateInstance, false)
autoload :GD0GameExternal53CreateInstance, "org/allbinary/game/canvas/GD0GameExternal53CreateInstance" unless const_defined?(:GD0GameExternal53CreateInstance, false)
autoload :GD0GameExternal54CreateInstance, "org/allbinary/game/canvas/GD0GameExternal54CreateInstance" unless const_defined?(:GD0GameExternal54CreateInstance, false)
autoload :GD0GameExternal55CreateInstance, "org/allbinary/game/canvas/GD0GameExternal55CreateInstance" unless const_defined?(:GD0GameExternal55CreateInstance, false)
autoload :GD0GameExternal56CreateInstance, "org/allbinary/game/canvas/GD0GameExternal56CreateInstance" unless const_defined?(:GD0GameExternal56CreateInstance, false)
autoload :GD0GameExternal57CreateInstance, "org/allbinary/game/canvas/GD0GameExternal57CreateInstance" unless const_defined?(:GD0GameExternal57CreateInstance, false)
autoload :GD0GameExternal58CreateInstance, "org/allbinary/game/canvas/GD0GameExternal58CreateInstance" unless const_defined?(:GD0GameExternal58CreateInstance, false)
autoload :GD0GameExternal59CreateInstance, "org/allbinary/game/canvas/GD0GameExternal59CreateInstance" unless const_defined?(:GD0GameExternal59CreateInstance, false)
autoload :GD0GameExternal5CreateInstance, "org/allbinary/game/canvas/GD0GameExternal5CreateInstance" unless const_defined?(:GD0GameExternal5CreateInstance, false)
autoload :GD0GameExternal60CreateInstance, "org/allbinary/game/canvas/GD0GameExternal60CreateInstance" unless const_defined?(:GD0GameExternal60CreateInstance, false)
autoload :GD0GameExternal61CreateInstance, "org/allbinary/game/canvas/GD0GameExternal61CreateInstance" unless const_defined?(:GD0GameExternal61CreateInstance, false)
autoload :GD0GameExternal62CreateInstance, "org/allbinary/game/canvas/GD0GameExternal62CreateInstance" unless const_defined?(:GD0GameExternal62CreateInstance, false)
autoload :GD0GameExternal63CreateInstance, "org/allbinary/game/canvas/GD0GameExternal63CreateInstance" unless const_defined?(:GD0GameExternal63CreateInstance, false)
autoload :GD0GameExternal64CreateInstance, "org/allbinary/game/canvas/GD0GameExternal64CreateInstance" unless const_defined?(:GD0GameExternal64CreateInstance, false)
autoload :GD0GameExternal65CreateInstance, "org/allbinary/game/canvas/GD0GameExternal65CreateInstance" unless const_defined?(:GD0GameExternal65CreateInstance, false)
autoload :GD0GameExternal66CreateInstance, "org/allbinary/game/canvas/GD0GameExternal66CreateInstance" unless const_defined?(:GD0GameExternal66CreateInstance, false)
autoload :GD0GameExternal67CreateInstance, "org/allbinary/game/canvas/GD0GameExternal67CreateInstance" unless const_defined?(:GD0GameExternal67CreateInstance, false)
autoload :GD0GameExternal68CreateInstance, "org/allbinary/game/canvas/GD0GameExternal68CreateInstance" unless const_defined?(:GD0GameExternal68CreateInstance, false)
autoload :GD0GameExternal69CreateInstance, "org/allbinary/game/canvas/GD0GameExternal69CreateInstance" unless const_defined?(:GD0GameExternal69CreateInstance, false)
autoload :GD0GameExternal6CreateInstance, "org/allbinary/game/canvas/GD0GameExternal6CreateInstance" unless const_defined?(:GD0GameExternal6CreateInstance, false)
autoload :GD0GameExternal70CreateInstance, "org/allbinary/game/canvas/GD0GameExternal70CreateInstance" unless const_defined?(:GD0GameExternal70CreateInstance, false)
autoload :GD0GameExternal71CreateInstance, "org/allbinary/game/canvas/GD0GameExternal71CreateInstance" unless const_defined?(:GD0GameExternal71CreateInstance, false)
autoload :GD0GameExternal72CreateInstance, "org/allbinary/game/canvas/GD0GameExternal72CreateInstance" unless const_defined?(:GD0GameExternal72CreateInstance, false)
autoload :GD0GameExternal73CreateInstance, "org/allbinary/game/canvas/GD0GameExternal73CreateInstance" unless const_defined?(:GD0GameExternal73CreateInstance, false)
autoload :GD0GameExternal74CreateInstance, "org/allbinary/game/canvas/GD0GameExternal74CreateInstance" unless const_defined?(:GD0GameExternal74CreateInstance, false)
autoload :GD0GameExternal75CreateInstance, "org/allbinary/game/canvas/GD0GameExternal75CreateInstance" unless const_defined?(:GD0GameExternal75CreateInstance, false)
autoload :GD0GameExternal76CreateInstance, "org/allbinary/game/canvas/GD0GameExternal76CreateInstance" unless const_defined?(:GD0GameExternal76CreateInstance, false)
autoload :GD0GameExternal77CreateInstance, "org/allbinary/game/canvas/GD0GameExternal77CreateInstance" unless const_defined?(:GD0GameExternal77CreateInstance, false)
autoload :GD0GameExternal78CreateInstance, "org/allbinary/game/canvas/GD0GameExternal78CreateInstance" unless const_defined?(:GD0GameExternal78CreateInstance, false)
autoload :GD0GameExternal79CreateInstance, "org/allbinary/game/canvas/GD0GameExternal79CreateInstance" unless const_defined?(:GD0GameExternal79CreateInstance, false)
autoload :GD0GameExternal7CreateInstance, "org/allbinary/game/canvas/GD0GameExternal7CreateInstance" unless const_defined?(:GD0GameExternal7CreateInstance, false)
autoload :GD0GameExternal80CreateInstance, "org/allbinary/game/canvas/GD0GameExternal80CreateInstance" unless const_defined?(:GD0GameExternal80CreateInstance, false)
autoload :GD0GameExternal81CreateInstance, "org/allbinary/game/canvas/GD0GameExternal81CreateInstance" unless const_defined?(:GD0GameExternal81CreateInstance, false)
autoload :GD0GameExternal82CreateInstance, "org/allbinary/game/canvas/GD0GameExternal82CreateInstance" unless const_defined?(:GD0GameExternal82CreateInstance, false)
autoload :GD0GameExternal83CreateInstance, "org/allbinary/game/canvas/GD0GameExternal83CreateInstance" unless const_defined?(:GD0GameExternal83CreateInstance, false)
autoload :GD0GameExternal84CreateInstance, "org/allbinary/game/canvas/GD0GameExternal84CreateInstance" unless const_defined?(:GD0GameExternal84CreateInstance, false)
autoload :GD0GameExternal85CreateInstance, "org/allbinary/game/canvas/GD0GameExternal85CreateInstance" unless const_defined?(:GD0GameExternal85CreateInstance, false)
autoload :GD0GameExternal86CreateInstance, "org/allbinary/game/canvas/GD0GameExternal86CreateInstance" unless const_defined?(:GD0GameExternal86CreateInstance, false)
autoload :GD0GameExternal87CreateInstance, "org/allbinary/game/canvas/GD0GameExternal87CreateInstance" unless const_defined?(:GD0GameExternal87CreateInstance, false)
autoload :GD0GameExternal88CreateInstance, "org/allbinary/game/canvas/GD0GameExternal88CreateInstance" unless const_defined?(:GD0GameExternal88CreateInstance, false)
autoload :GD0GameExternal89CreateInstance, "org/allbinary/game/canvas/GD0GameExternal89CreateInstance" unless const_defined?(:GD0GameExternal89CreateInstance, false)
autoload :GD0GameExternal8CreateInstance, "org/allbinary/game/canvas/GD0GameExternal8CreateInstance" unless const_defined?(:GD0GameExternal8CreateInstance, false)
autoload :GD0GameExternal90CreateInstance, "org/allbinary/game/canvas/GD0GameExternal90CreateInstance" unless const_defined?(:GD0GameExternal90CreateInstance, false)
autoload :GD0GameExternal91CreateInstance, "org/allbinary/game/canvas/GD0GameExternal91CreateInstance" unless const_defined?(:GD0GameExternal91CreateInstance, false)
autoload :GD0GameExternal92CreateInstance, "org/allbinary/game/canvas/GD0GameExternal92CreateInstance" unless const_defined?(:GD0GameExternal92CreateInstance, false)
autoload :GD0GameExternal93CreateInstance, "org/allbinary/game/canvas/GD0GameExternal93CreateInstance" unless const_defined?(:GD0GameExternal93CreateInstance, false)
autoload :GD0GameExternal94CreateInstance, "org/allbinary/game/canvas/GD0GameExternal94CreateInstance" unless const_defined?(:GD0GameExternal94CreateInstance, false)
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>autoload :GD0GameExternal95CreateInstance, "org/allbinary/game/canvas/GD0GameExternal95CreateInstance" unless const_defined?(:GD0GameExternal95CreateInstance, false)
autoload :GD0GameExternal96CreateInstance, "org/allbinary/game/canvas/GD0GameExternal96CreateInstance" unless const_defined?(:GD0GameExternal96CreateInstance, false)
autoload :GD0GameExternal97CreateInstance, "org/allbinary/game/canvas/GD0GameExternal97CreateInstance" unless const_defined?(:GD0GameExternal97CreateInstance, false)
autoload :GD0GameExternal98CreateInstance, "org/allbinary/game/canvas/GD0GameExternal98CreateInstance" unless const_defined?(:GD0GameExternal98CreateInstance, false)
autoload :GD0GameExternal99CreateInstance, "org/allbinary/game/canvas/GD0GameExternal99CreateInstance" unless const_defined?(:GD0GameExternal99CreateInstance, false)
autoload :GD0GameExternal9CreateInstance, "org/allbinary/game/canvas/GD0GameExternal9CreateInstance" unless const_defined?(:GD0GameExternal9CreateInstance, false)
autoload :GD0LayoutUtil, "org/allbinary/game/canvas/GD0LayoutUtil" unless const_defined?(:GD0LayoutUtil, false)
autoload :GD0SpecialAnimationGDResources, "org/allbinary/game/canvas/GD0SpecialAnimationGDResources" unless const_defined?(:GD0SpecialAnimationGDResources, false)
autoload :GD0SpecialAnimationGlobals, "org/allbinary/game/canvas/GD0SpecialAnimationGlobals" unless const_defined?(:GD0SpecialAnimationGlobals, false)
autoload :GD0SpecialAnimationImageResources, "org/allbinary/game/canvas/GD0SpecialAnimationImageResources" unless const_defined?(:GD0SpecialAnimationImageResources, false)
autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false)

begin
    GD0Game0ExternalLinkLayoutGDNode.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>#externalLayouts - externalLayoutsGDNodes
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

#LayoutExternalEvent name=Phase1
class GD0Game1ExternalLinkLayoutGDNode
    attr_accessor :logUtil, :commonStrings, :stringUtil, :nullUtil, :arrayUtil, :gdUtil, :gameGlobals, :globals, :gdObjectsFactory

    def jfields_org_allbinary_game_canvas_GD0Game1ExternalLinkLayoutGDNode
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
        @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
        @arrayUtil = ::Org::Allbinary::Util::ArrayUtil.getInstance()
        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        @gameGlobals = GDGameGlobals.getInstance()
        @globals = GD0SpecialAnimationGlobals.getInstance()
        @gdObjectsFactory = GD0GDObjectsFactory.getInstance()
    end
    

    def self.getInstance()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD0Game1ExternalLinkLayoutGDNode.new()
        end
        return @@instance
    end
    

    def initialize()
        jfields_org_allbinary_game_canvas_GD0Game1ExternalLinkLayoutGDNode
    end
    

    def init(imageResources, resources)
        begin
            @logUtil.putF(@commonStrings.START, self, @commonStrings.CONSTRUCTOR)
            scale = GD0LayoutUtil.getInstance().scale
            scaleLayout = 1
            scaleTouchButtons = 1.0
            if @gameGlobals.nodeArray[@gameGlobals.NODE_7074] != nil
                raise RuntimeError.new("7074")
            end
            _NODE_7074 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @imageResources = GD0SpecialAnimationImageResources.getInstance()
                    @resources = GD0SpecialAnimationGDResources.getInstance()
                    @EVENT_AS_STRING_7074 = "Event - nodeId=N72610 - 7074 position=2 totalRecursions=-1 type= disable="
                end
                

                # throws Exception
                define_method(:process) do ||
                    @logUtil.putF((@EVENT_AS_STRING_7074).java_text + "PortraitBases", self, @commonStrings.PROCESS)
                    GD0GameExternal0CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal1CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal2CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal3CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal4CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal5CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal6CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal7CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal8CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal9CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal10CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal11CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal12CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal13CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal14CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal15CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal16CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal17CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal18CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal19CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal20CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal21CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal22CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal23CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal24CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal25CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal26CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal27CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal28CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal29CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal30CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal31CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal32CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal33CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal34CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal35CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal36CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal37CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal38CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal39CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal40CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal41CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal42CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal43CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal44CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal45CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal46CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal47CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal48CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal49CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal50CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal51CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal52CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal53CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal54CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal55CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal56CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal57CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal58CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal59CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal60CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal61CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal62CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal63CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal64CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal65CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal66CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal67CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal68CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal69CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal70CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal71CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal72CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal73CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal74CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal75CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal76CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal77CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal78CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal79CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal80CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal81CreateInstance.getInstance().init(@imageResources, @resources)
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>                    GD0GameExternal82CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal83CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal84CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal85CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal86CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal87CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal88CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal89CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal90CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal91CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal92CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal93CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal94CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal95CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal96CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal97CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal98CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal99CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal100CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal101CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal102CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal103CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal104CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal105CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal106CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal107CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal108CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal109CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal110CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal111CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal112CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal113CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal114CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal115CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal116CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal117CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal118CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal119CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal120CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal121CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal122CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal123CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal124CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal125CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal126CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal127CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal128CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal129CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal130CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal131CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal132CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal133CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal134CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal135CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal136CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal137CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal138CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal139CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal140CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal141CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal142CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal143CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal144CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal145CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal146CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal147CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal148CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal149CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal150CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal151CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal152CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal153CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal154CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal155CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal156CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal157CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal158CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal159CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal160CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal161CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal162CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal163CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal164CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal165CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal166CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal167CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal168CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal169CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal170CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal171CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal172CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal173CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal174CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal175CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal176CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal177CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal178CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal179CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal180CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal181CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal182CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal183CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal184CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal185CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal186CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal187CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal188CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal189CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal190CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal191CreateInstance.getInstance().init(@imageResources, @resources)
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>                    GD0GameExternal192CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal193CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal194CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal195CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal196CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal197CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal198CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal199CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal200CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal201CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal202CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal203CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal204CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal205CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal206CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal207CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal208CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal209CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal210CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal211CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal212CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal213CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal214CreateInstance.getInstance().init(@imageResources, @resources)
                    GD0GameExternal215CreateInstance.getInstance().init(@imageResources, @resources)
                    return true
                end
                java_overload :process, 0
            end.new(7074)
            @gameGlobals.nodeArray[@gameGlobals.NODE_7074] = _NODE_7074
            @globals.PortraitBasesGDNode = _NODE_7074
            @logUtil.putF(@commonStrings.END_, self, @commonStrings.CONSTRUCTOR)
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.CONSTRUCTOR, e)
        end
    end

    def self.instance()
        GD0Game1ExternalLinkLayoutGDNode.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD0Game1ExternalLinkLayoutGDNode.java_static_fields unless @java_static_fields_started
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
            GD0Game1ExternalLinkLayoutGDNode.java_static_fields
            return GD0Game1ExternalLinkLayoutGDNode.const_get(name, false) if GD0Game1ExternalLinkLayoutGDNode.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONArray, "org/json/me/JSONArray" unless const_defined?(:JSONArray, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Animation; module Special; autoload :SpecialAnimation, "org/allbinary/animation/special/SpecialAnimation" unless const_defined?(:SpecialAnimation, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDExtensionGDNodes, "org/allbinary/game/canvas/GDExtensionGDNodes" unless const_defined?(:GDExtensionGDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :JSONPersistance, "org/allbinary/game/configuration/persistance/JSONPersistance" unless const_defined?(:JSONPersistance, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :BaseGDNodeStats, "org/allbinary/game/layout/BaseGDNodeStats" unless const_defined?(:BaseGDNodeStats, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNodeStatsFactory, "org/allbinary/game/layout/GDNodeStatsFactory" unless const_defined?(:GDNodeStatsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNode, "org/allbinary/game/layout/GDNode" unless const_defined?(:GDNode, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :TempGameLayerUtil, "org/allbinary/game/layer/special/TempGameLayerUtil" unless const_defined?(:TempGameLayerUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Rand; autoload :MyRandomFactory, "org/allbinary/game/rand/MyRandomFactory" unless const_defined?(:MyRandomFactory, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; autoload :TsUtil, "org/allbinary/TsUtil" unless const_defined?(:TsUtil, false); end; end
autoload :GD0GDObjectsFactory, "org/allbinary/game/canvas/GD0GDObjectsFactory" unless const_defined?(:GD0GDObjectsFactory, false)
autoload :GD0GameExternal0CreateInstance, "org/allbinary/game/canvas/GD0GameExternal0CreateInstance" unless const_defined?(:GD0GameExternal0CreateInstance, false)
autoload :GD0GameExternal100CreateInstance, "org/allbinary/game/canvas/GD0GameExternal100CreateInstance" unless const_defined?(:GD0GameExternal100CreateInstance, false)
autoload :GD0GameExternal101CreateInstance, "org/allbinary/game/canvas/GD0GameExternal101CreateInstance" unless const_defined?(:GD0GameExternal101CreateInstance, false)
autoload :GD0GameExternal102CreateInstance, "org/allbinary/game/canvas/GD0GameExternal102CreateInstance" unless const_defined?(:GD0GameExternal102CreateInstance, false)
autoload :GD0GameExternal103CreateInstance, "org/allbinary/game/canvas/GD0GameExternal103CreateInstance" unless const_defined?(:GD0GameExternal103CreateInstance, false)
autoload :GD0GameExternal104CreateInstance, "org/allbinary/game/canvas/GD0GameExternal104CreateInstance" unless const_defined?(:GD0GameExternal104CreateInstance, false)
autoload :GD0GameExternal105CreateInstance, "org/allbinary/game/canvas/GD0GameExternal105CreateInstance" unless const_defined?(:GD0GameExternal105CreateInstance, false)
autoload :GD0GameExternal106CreateInstance, "org/allbinary/game/canvas/GD0GameExternal106CreateInstance" unless const_defined?(:GD0GameExternal106CreateInstance, false)
autoload :GD0GameExternal107CreateInstance, "org/allbinary/game/canvas/GD0GameExternal107CreateInstance" unless const_defined?(:GD0GameExternal107CreateInstance, false)
autoload :GD0GameExternal108CreateInstance, "org/allbinary/game/canvas/GD0GameExternal108CreateInstance" unless const_defined?(:GD0GameExternal108CreateInstance, false)
autoload :GD0GameExternal109CreateInstance, "org/allbinary/game/canvas/GD0GameExternal109CreateInstance" unless const_defined?(:GD0GameExternal109CreateInstance, false)
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>autoload :GD0GameExternal10CreateInstance, "org/allbinary/game/canvas/GD0GameExternal10CreateInstance" unless const_defined?(:GD0GameExternal10CreateInstance, false)
autoload :GD0GameExternal110CreateInstance, "org/allbinary/game/canvas/GD0GameExternal110CreateInstance" unless const_defined?(:GD0GameExternal110CreateInstance, false)
autoload :GD0GameExternal111CreateInstance, "org/allbinary/game/canvas/GD0GameExternal111CreateInstance" unless const_defined?(:GD0GameExternal111CreateInstance, false)
autoload :GD0GameExternal112CreateInstance, "org/allbinary/game/canvas/GD0GameExternal112CreateInstance" unless const_defined?(:GD0GameExternal112CreateInstance, false)
autoload :GD0GameExternal113CreateInstance, "org/allbinary/game/canvas/GD0GameExternal113CreateInstance" unless const_defined?(:GD0GameExternal113CreateInstance, false)
autoload :GD0GameExternal114CreateInstance, "org/allbinary/game/canvas/GD0GameExternal114CreateInstance" unless const_defined?(:GD0GameExternal114CreateInstance, false)
autoload :GD0GameExternal115CreateInstance, "org/allbinary/game/canvas/GD0GameExternal115CreateInstance" unless const_defined?(:GD0GameExternal115CreateInstance, false)
autoload :GD0GameExternal116CreateInstance, "org/allbinary/game/canvas/GD0GameExternal116CreateInstance" unless const_defined?(:GD0GameExternal116CreateInstance, false)
autoload :GD0GameExternal117CreateInstance, "org/allbinary/game/canvas/GD0GameExternal117CreateInstance" unless const_defined?(:GD0GameExternal117CreateInstance, false)
autoload :GD0GameExternal118CreateInstance, "org/allbinary/game/canvas/GD0GameExternal118CreateInstance" unless const_defined?(:GD0GameExternal118CreateInstance, false)
autoload :GD0GameExternal119CreateInstance, "org/allbinary/game/canvas/GD0GameExternal119CreateInstance" unless const_defined?(:GD0GameExternal119CreateInstance, false)
autoload :GD0GameExternal11CreateInstance, "org/allbinary/game/canvas/GD0GameExternal11CreateInstance" unless const_defined?(:GD0GameExternal11CreateInstance, false)
autoload :GD0GameExternal120CreateInstance, "org/allbinary/game/canvas/GD0GameExternal120CreateInstance" unless const_defined?(:GD0GameExternal120CreateInstance, false)
autoload :GD0GameExternal121CreateInstance, "org/allbinary/game/canvas/GD0GameExternal121CreateInstance" unless const_defined?(:GD0GameExternal121CreateInstance, false)
autoload :GD0GameExternal122CreateInstance, "org/allbinary/game/canvas/GD0GameExternal122CreateInstance" unless const_defined?(:GD0GameExternal122CreateInstance, false)
autoload :GD0GameExternal123CreateInstance, "org/allbinary/game/canvas/GD0GameExternal123CreateInstance" unless const_defined?(:GD0GameExternal123CreateInstance, false)
autoload :GD0GameExternal124CreateInstance, "org/allbinary/game/canvas/GD0GameExternal124CreateInstance" unless const_defined?(:GD0GameExternal124CreateInstance, false)
autoload :GD0GameExternal125CreateInstance, "org/allbinary/game/canvas/GD0GameExternal125CreateInstance" unless const_defined?(:GD0GameExternal125CreateInstance, false)
autoload :GD0GameExternal126CreateInstance, "org/allbinary/game/canvas/GD0GameExternal126CreateInstance" unless const_defined?(:GD0GameExternal126CreateInstance, false)
autoload :GD0GameExternal127CreateInstance, "org/allbinary/game/canvas/GD0GameExternal127CreateInstance" unless const_defined?(:GD0GameExternal127CreateInstance, false)
autoload :GD0GameExternal128CreateInstance, "org/allbinary/game/canvas/GD0GameExternal128CreateInstance" unless const_defined?(:GD0GameExternal128CreateInstance, false)
autoload :GD0GameExternal129CreateInstance, "org/allbinary/game/canvas/GD0GameExternal129CreateInstance" unless const_defined?(:GD0GameExternal129CreateInstance, false)
autoload :GD0GameExternal12CreateInstance, "org/allbinary/game/canvas/GD0GameExternal12CreateInstance" unless const_defined?(:GD0GameExternal12CreateInstance, false)
autoload :GD0GameExternal130CreateInstance, "org/allbinary/game/canvas/GD0GameExternal130CreateInstance" unless const_defined?(:GD0GameExternal130CreateInstance, false)
autoload :GD0GameExternal131CreateInstance, "org/allbinary/game/canvas/GD0GameExternal131CreateInstance" unless const_defined?(:GD0GameExternal131CreateInstance, false)
autoload :GD0GameExternal132CreateInstance, "org/allbinary/game/canvas/GD0GameExternal132CreateInstance" unless const_defined?(:GD0GameExternal132CreateInstance, false)
autoload :GD0GameExternal133CreateInstance, "org/allbinary/game/canvas/GD0GameExternal133CreateInstance" unless const_defined?(:GD0GameExternal133CreateInstance, false)
autoload :GD0GameExternal134CreateInstance, "org/allbinary/game/canvas/GD0GameExternal134CreateInstance" unless const_defined?(:GD0GameExternal134CreateInstance, false)
autoload :GD0GameExternal135CreateInstance, "org/allbinary/game/canvas/GD0GameExternal135CreateInstance" unless const_defined?(:GD0GameExternal135CreateInstance, false)
autoload :GD0GameExternal136CreateInstance, "org/allbinary/game/canvas/GD0GameExternal136CreateInstance" unless const_defined?(:GD0GameExternal136CreateInstance, false)
autoload :GD0GameExternal137CreateInstance, "org/allbinary/game/canvas/GD0GameExternal137CreateInstance" unless const_defined?(:GD0GameExternal137CreateInstance, false)
autoload :GD0GameExternal138CreateInstance, "org/allbinary/game/canvas/GD0GameExternal138CreateInstance" unless const_defined?(:GD0GameExternal138CreateInstance, false)
autoload :GD0GameExternal139CreateInstance, "org/allbinary/game/canvas/GD0GameExternal139CreateInstance" unless const_defined?(:GD0GameExternal139CreateInstance, false)
autoload :GD0GameExternal13CreateInstance, "org/allbinary/game/canvas/GD0GameExternal13CreateInstance" unless const_defined?(:GD0GameExternal13CreateInstance, false)
autoload :GD0GameExternal140CreateInstance, "org/allbinary/game/canvas/GD0GameExternal140CreateInstance" unless const_defined?(:GD0GameExternal140CreateInstance, false)
autoload :GD0GameExternal141CreateInstance, "org/allbinary/game/canvas/GD0GameExternal141CreateInstance" unless const_defined?(:GD0GameExternal141CreateInstance, false)
autoload :GD0GameExternal142CreateInstance, "org/allbinary/game/canvas/GD0GameExternal142CreateInstance" unless const_defined?(:GD0GameExternal142CreateInstance, false)
autoload :GD0GameExternal143CreateInstance, "org/allbinary/game/canvas/GD0GameExternal143CreateInstance" unless const_defined?(:GD0GameExternal143CreateInstance, false)
autoload :GD0GameExternal144CreateInstance, "org/allbinary/game/canvas/GD0GameExternal144CreateInstance" unless const_defined?(:GD0GameExternal144CreateInstance, false)
autoload :GD0GameExternal145CreateInstance, "org/allbinary/game/canvas/GD0GameExternal145CreateInstance" unless const_defined?(:GD0GameExternal145CreateInstance, false)
autoload :GD0GameExternal146CreateInstance, "org/allbinary/game/canvas/GD0GameExternal146CreateInstance" unless const_defined?(:GD0GameExternal146CreateInstance, false)
autoload :GD0GameExternal147CreateInstance, "org/allbinary/game/canvas/GD0GameExternal147CreateInstance" unless const_defined?(:GD0GameExternal147CreateInstance, false)
autoload :GD0GameExternal148CreateInstance, "org/allbinary/game/canvas/GD0GameExternal148CreateInstance" unless const_defined?(:GD0GameExternal148CreateInstance, false)
autoload :GD0GameExternal149CreateInstance, "org/allbinary/game/canvas/GD0GameExternal149CreateInstance" unless const_defined?(:GD0GameExternal149CreateInstance, false)
autoload :GD0GameExternal14CreateInstance, "org/allbinary/game/canvas/GD0GameExternal14CreateInstance" unless const_defined?(:GD0GameExternal14CreateInstance, false)
autoload :GD0GameExternal150CreateInstance, "org/allbinary/game/canvas/GD0GameExternal150CreateInstance" unless const_defined?(:GD0GameExternal150CreateInstance, false)
autoload :GD0GameExternal151CreateInstance, "org/allbinary/game/canvas/GD0GameExternal151CreateInstance" unless const_defined?(:GD0GameExternal151CreateInstance, false)
autoload :GD0GameExternal152CreateInstance, "org/allbinary/game/canvas/GD0GameExternal152CreateInstance" unless const_defined?(:GD0GameExternal152CreateInstance, false)
autoload :GD0GameExternal153CreateInstance, "org/allbinary/game/canvas/GD0GameExternal153CreateInstance" unless const_defined?(:GD0GameExternal153CreateInstance, false)
autoload :GD0GameExternal154CreateInstance, "org/allbinary/game/canvas/GD0GameExternal154CreateInstance" unless const_defined?(:GD0GameExternal154CreateInstance, false)
autoload :GD0GameExternal155CreateInstance, "org/allbinary/game/canvas/GD0GameExternal155CreateInstance" unless const_defined?(:GD0GameExternal155CreateInstance, false)
autoload :GD0GameExternal156CreateInstance, "org/allbinary/game/canvas/GD0GameExternal156CreateInstance" unless const_defined?(:GD0GameExternal156CreateInstance, false)
autoload :GD0GameExternal157CreateInstance, "org/allbinary/game/canvas/GD0GameExternal157CreateInstance" unless const_defined?(:GD0GameExternal157CreateInstance, false)
autoload :GD0GameExternal158CreateInstance, "org/allbinary/game/canvas/GD0GameExternal158CreateInstance" unless const_defined?(:GD0GameExternal158CreateInstance, false)
autoload :GD0GameExternal159CreateInstance, "org/allbinary/game/canvas/GD0GameExternal159CreateInstance" unless const_defined?(:GD0GameExternal159CreateInstance, false)
autoload :GD0GameExternal15CreateInstance, "org/allbinary/game/canvas/GD0GameExternal15CreateInstance" unless const_defined?(:GD0GameExternal15CreateInstance, false)
autoload :GD0GameExternal160CreateInstance, "org/allbinary/game/canvas/GD0GameExternal160CreateInstance" unless const_defined?(:GD0GameExternal160CreateInstance, false)
autoload :GD0GameExternal161CreateInstance, "org/allbinary/game/canvas/GD0GameExternal161CreateInstance" unless const_defined?(:GD0GameExternal161CreateInstance, false)
autoload :GD0GameExternal162CreateInstance, "org/allbinary/game/canvas/GD0GameExternal162CreateInstance" unless const_defined?(:GD0GameExternal162CreateInstance, false)
autoload :GD0GameExternal163CreateInstance, "org/allbinary/game/canvas/GD0GameExternal163CreateInstance" unless const_defined?(:GD0GameExternal163CreateInstance, false)
autoload :GD0GameExternal164CreateInstance, "org/allbinary/game/canvas/GD0GameExternal164CreateInstance" unless const_defined?(:GD0GameExternal164CreateInstance, false)
autoload :GD0GameExternal165CreateInstance, "org/allbinary/game/canvas/GD0GameExternal165CreateInstance" unless const_defined?(:GD0GameExternal165CreateInstance, false)
autoload :GD0GameExternal166CreateInstance, "org/allbinary/game/canvas/GD0GameExternal166CreateInstance" unless const_defined?(:GD0GameExternal166CreateInstance, false)
autoload :GD0GameExternal167CreateInstance, "org/allbinary/game/canvas/GD0GameExternal167CreateInstance" unless const_defined?(:GD0GameExternal167CreateInstance, false)
autoload :GD0GameExternal168CreateInstance, "org/allbinary/game/canvas/GD0GameExternal168CreateInstance" unless const_defined?(:GD0GameExternal168CreateInstance, false)
autoload :GD0GameExternal169CreateInstance, "org/allbinary/game/canvas/GD0GameExternal169CreateInstance" unless const_defined?(:GD0GameExternal169CreateInstance, false)
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>autoload :GD0GameExternal16CreateInstance, "org/allbinary/game/canvas/GD0GameExternal16CreateInstance" unless const_defined?(:GD0GameExternal16CreateInstance, false)
autoload :GD0GameExternal170CreateInstance, "org/allbinary/game/canvas/GD0GameExternal170CreateInstance" unless const_defined?(:GD0GameExternal170CreateInstance, false)
autoload :GD0GameExternal171CreateInstance, "org/allbinary/game/canvas/GD0GameExternal171CreateInstance" unless const_defined?(:GD0GameExternal171CreateInstance, false)
autoload :GD0GameExternal172CreateInstance, "org/allbinary/game/canvas/GD0GameExternal172CreateInstance" unless const_defined?(:GD0GameExternal172CreateInstance, false)
autoload :GD0GameExternal173CreateInstance, "org/allbinary/game/canvas/GD0GameExternal173CreateInstance" unless const_defined?(:GD0GameExternal173CreateInstance, false)
autoload :GD0GameExternal174CreateInstance, "org/allbinary/game/canvas/GD0GameExternal174CreateInstance" unless const_defined?(:GD0GameExternal174CreateInstance, false)
autoload :GD0GameExternal175CreateInstance, "org/allbinary/game/canvas/GD0GameExternal175CreateInstance" unless const_defined?(:GD0GameExternal175CreateInstance, false)
autoload :GD0GameExternal176CreateInstance, "org/allbinary/game/canvas/GD0GameExternal176CreateInstance" unless const_defined?(:GD0GameExternal176CreateInstance, false)
autoload :GD0GameExternal177CreateInstance, "org/allbinary/game/canvas/GD0GameExternal177CreateInstance" unless const_defined?(:GD0GameExternal177CreateInstance, false)
autoload :GD0GameExternal178CreateInstance, "org/allbinary/game/canvas/GD0GameExternal178CreateInstance" unless const_defined?(:GD0GameExternal178CreateInstance, false)
autoload :GD0GameExternal179CreateInstance, "org/allbinary/game/canvas/GD0GameExternal179CreateInstance" unless const_defined?(:GD0GameExternal179CreateInstance, false)
autoload :GD0GameExternal17CreateInstance, "org/allbinary/game/canvas/GD0GameExternal17CreateInstance" unless const_defined?(:GD0GameExternal17CreateInstance, false)
autoload :GD0GameExternal180CreateInstance, "org/allbinary/game/canvas/GD0GameExternal180CreateInstance" unless const_defined?(:GD0GameExternal180CreateInstance, false)
autoload :GD0GameExternal181CreateInstance, "org/allbinary/game/canvas/GD0GameExternal181CreateInstance" unless const_defined?(:GD0GameExternal181CreateInstance, false)
autoload :GD0GameExternal182CreateInstance, "org/allbinary/game/canvas/GD0GameExternal182CreateInstance" unless const_defined?(:GD0GameExternal182CreateInstance, false)
autoload :GD0GameExternal183CreateInstance, "org/allbinary/game/canvas/GD0GameExternal183CreateInstance" unless const_defined?(:GD0GameExternal183CreateInstance, false)
autoload :GD0GameExternal184CreateInstance, "org/allbinary/game/canvas/GD0GameExternal184CreateInstance" unless const_defined?(:GD0GameExternal184CreateInstance, false)
autoload :GD0GameExternal185CreateInstance, "org/allbinary/game/canvas/GD0GameExternal185CreateInstance" unless const_defined?(:GD0GameExternal185CreateInstance, false)
autoload :GD0GameExternal186CreateInstance, "org/allbinary/game/canvas/GD0GameExternal186CreateInstance" unless const_defined?(:GD0GameExternal186CreateInstance, false)
autoload :GD0GameExternal187CreateInstance, "org/allbinary/game/canvas/GD0GameExternal187CreateInstance" unless const_defined?(:GD0GameExternal187CreateInstance, false)
autoload :GD0GameExternal188CreateInstance, "org/allbinary/game/canvas/GD0GameExternal188CreateInstance" unless const_defined?(:GD0GameExternal188CreateInstance, false)
autoload :GD0GameExternal189CreateInstance, "org/allbinary/game/canvas/GD0GameExternal189CreateInstance" unless const_defined?(:GD0GameExternal189CreateInstance, false)
autoload :GD0GameExternal18CreateInstance, "org/allbinary/game/canvas/GD0GameExternal18CreateInstance" unless const_defined?(:GD0GameExternal18CreateInstance, false)
autoload :GD0GameExternal190CreateInstance, "org/allbinary/game/canvas/GD0GameExternal190CreateInstance" unless const_defined?(:GD0GameExternal190CreateInstance, false)
autoload :GD0GameExternal191CreateInstance, "org/allbinary/game/canvas/GD0GameExternal191CreateInstance" unless const_defined?(:GD0GameExternal191CreateInstance, false)
autoload :GD0GameExternal192CreateInstance, "org/allbinary/game/canvas/GD0GameExternal192CreateInstance" unless const_defined?(:GD0GameExternal192CreateInstance, false)
autoload :GD0GameExternal193CreateInstance, "org/allbinary/game/canvas/GD0GameExternal193CreateInstance" unless const_defined?(:GD0GameExternal193CreateInstance, false)
autoload :GD0GameExternal194CreateInstance, "org/allbinary/game/canvas/GD0GameExternal194CreateInstance" unless const_defined?(:GD0GameExternal194CreateInstance, false)
autoload :GD0GameExternal195CreateInstance, "org/allbinary/game/canvas/GD0GameExternal195CreateInstance" unless const_defined?(:GD0GameExternal195CreateInstance, false)
autoload :GD0GameExternal196CreateInstance, "org/allbinary/game/canvas/GD0GameExternal196CreateInstance" unless const_defined?(:GD0GameExternal196CreateInstance, false)
autoload :GD0GameExternal197CreateInstance, "org/allbinary/game/canvas/GD0GameExternal197CreateInstance" unless const_defined?(:GD0GameExternal197CreateInstance, false)
autoload :GD0GameExternal198CreateInstance, "org/allbinary/game/canvas/GD0GameExternal198CreateInstance" unless const_defined?(:GD0GameExternal198CreateInstance, false)
autoload :GD0GameExternal199CreateInstance, "org/allbinary/game/canvas/GD0GameExternal199CreateInstance" unless const_defined?(:GD0GameExternal199CreateInstance, false)
autoload :GD0GameExternal19CreateInstance, "org/allbinary/game/canvas/GD0GameExternal19CreateInstance" unless const_defined?(:GD0GameExternal19CreateInstance, false)
autoload :GD0GameExternal1CreateInstance, "org/allbinary/game/canvas/GD0GameExternal1CreateInstance" unless const_defined?(:GD0GameExternal1CreateInstance, false)
autoload :GD0GameExternal200CreateInstance, "org/allbinary/game/canvas/GD0GameExternal200CreateInstance" unless const_defined?(:GD0GameExternal200CreateInstance, false)
autoload :GD0GameExternal201CreateInstance, "org/allbinary/game/canvas/GD0GameExternal201CreateInstance" unless const_defined?(:GD0GameExternal201CreateInstance, false)
autoload :GD0GameExternal202CreateInstance, "org/allbinary/game/canvas/GD0GameExternal202CreateInstance" unless const_defined?(:GD0GameExternal202CreateInstance, false)
autoload :GD0GameExternal203CreateInstance, "org/allbinary/game/canvas/GD0GameExternal203CreateInstance" unless const_defined?(:GD0GameExternal203CreateInstance, false)
autoload :GD0GameExternal204CreateInstance, "org/allbinary/game/canvas/GD0GameExternal204CreateInstance" unless const_defined?(:GD0GameExternal204CreateInstance, false)
autoload :GD0GameExternal205CreateInstance, "org/allbinary/game/canvas/GD0GameExternal205CreateInstance" unless const_defined?(:GD0GameExternal205CreateInstance, false)
autoload :GD0GameExternal206CreateInstance, "org/allbinary/game/canvas/GD0GameExternal206CreateInstance" unless const_defined?(:GD0GameExternal206CreateInstance, false)
autoload :GD0GameExternal207CreateInstance, "org/allbinary/game/canvas/GD0GameExternal207CreateInstance" unless const_defined?(:GD0GameExternal207CreateInstance, false)
autoload :GD0GameExternal208CreateInstance, "org/allbinary/game/canvas/GD0GameExternal208CreateInstance" unless const_defined?(:GD0GameExternal208CreateInstance, false)
autoload :GD0GameExternal209CreateInstance, "org/allbinary/game/canvas/GD0GameExternal209CreateInstance" unless const_defined?(:GD0GameExternal209CreateInstance, false)
autoload :GD0GameExternal20CreateInstance, "org/allbinary/game/canvas/GD0GameExternal20CreateInstance" unless const_defined?(:GD0GameExternal20CreateInstance, false)
autoload :GD0GameExternal210CreateInstance, "org/allbinary/game/canvas/GD0GameExternal210CreateInstance" unless const_defined?(:GD0GameExternal210CreateInstance, false)
autoload :GD0GameExternal211CreateInstance, "org/allbinary/game/canvas/GD0GameExternal211CreateInstance" unless const_defined?(:GD0GameExternal211CreateInstance, false)
autoload :GD0GameExternal212CreateInstance, "org/allbinary/game/canvas/GD0GameExternal212CreateInstance" unless const_defined?(:GD0GameExternal212CreateInstance, false)
autoload :GD0GameExternal213CreateInstance, "org/allbinary/game/canvas/GD0GameExternal213CreateInstance" unless const_defined?(:GD0GameExternal213CreateInstance, false)
autoload :GD0GameExternal214CreateInstance, "org/allbinary/game/canvas/GD0GameExternal214CreateInstance" unless const_defined?(:GD0GameExternal214CreateInstance, false)
autoload :GD0GameExternal215CreateInstance, "org/allbinary/game/canvas/GD0GameExternal215CreateInstance" unless const_defined?(:GD0GameExternal215CreateInstance, false)
autoload :GD0GameExternal21CreateInstance, "org/allbinary/game/canvas/GD0GameExternal21CreateInstance" unless const_defined?(:GD0GameExternal21CreateInstance, false)
autoload :GD0GameExternal22CreateInstance, "org/allbinary/game/canvas/GD0GameExternal22CreateInstance" unless const_defined?(:GD0GameExternal22CreateInstance, false)
autoload :GD0GameExternal23CreateInstance, "org/allbinary/game/canvas/GD0GameExternal23CreateInstance" unless const_defined?(:GD0GameExternal23CreateInstance, false)
autoload :GD0GameExternal24CreateInstance, "org/allbinary/game/canvas/GD0GameExternal24CreateInstance" unless const_defined?(:GD0GameExternal24CreateInstance, false)
autoload :GD0GameExternal25CreateInstance, "org/allbinary/game/canvas/GD0GameExternal25CreateInstance" unless const_defined?(:GD0GameExternal25CreateInstance, false)
autoload :GD0GameExternal26CreateInstance, "org/allbinary/game/canvas/GD0GameExternal26CreateInstance" unless const_defined?(:GD0GameExternal26CreateInstance, false)
autoload :GD0GameExternal27CreateInstance, "org/allbinary/game/canvas/GD0GameExternal27CreateInstance" unless const_defined?(:GD0GameExternal27CreateInstance, false)
autoload :GD0GameExternal28CreateInstance, "org/allbinary/game/canvas/GD0GameExternal28CreateInstance" unless const_defined?(:GD0GameExternal28CreateInstance, false)
autoload :GD0GameExternal29CreateInstance, "org/allbinary/game/canvas/GD0GameExternal29CreateInstance" unless const_defined?(:GD0GameExternal29CreateInstance, false)
autoload :GD0GameExternal2CreateInstance, "org/allbinary/game/canvas/GD0GameExternal2CreateInstance" unless const_defined?(:GD0GameExternal2CreateInstance, false)
autoload :GD0GameExternal30CreateInstance, "org/allbinary/game/canvas/GD0GameExternal30CreateInstance" unless const_defined?(:GD0GameExternal30CreateInstance, false)
autoload :GD0GameExternal31CreateInstance, "org/allbinary/game/canvas/GD0GameExternal31CreateInstance" unless const_defined?(:GD0GameExternal31CreateInstance, false)
autoload :GD0GameExternal32CreateInstance, "org/allbinary/game/canvas/GD0GameExternal32CreateInstance" unless const_defined?(:GD0GameExternal32CreateInstance, false)
autoload :GD0GameExternal33CreateInstance, "org/allbinary/game/canvas/GD0GameExternal33CreateInstance" unless const_defined?(:GD0GameExternal33CreateInstance, false)
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>autoload :GD0GameExternal34CreateInstance, "org/allbinary/game/canvas/GD0GameExternal34CreateInstance" unless const_defined?(:GD0GameExternal34CreateInstance, false)
autoload :GD0GameExternal35CreateInstance, "org/allbinary/game/canvas/GD0GameExternal35CreateInstance" unless const_defined?(:GD0GameExternal35CreateInstance, false)
autoload :GD0GameExternal36CreateInstance, "org/allbinary/game/canvas/GD0GameExternal36CreateInstance" unless const_defined?(:GD0GameExternal36CreateInstance, false)
autoload :GD0GameExternal37CreateInstance, "org/allbinary/game/canvas/GD0GameExternal37CreateInstance" unless const_defined?(:GD0GameExternal37CreateInstance, false)
autoload :GD0GameExternal38CreateInstance, "org/allbinary/game/canvas/GD0GameExternal38CreateInstance" unless const_defined?(:GD0GameExternal38CreateInstance, false)
autoload :GD0GameExternal39CreateInstance, "org/allbinary/game/canvas/GD0GameExternal39CreateInstance" unless const_defined?(:GD0GameExternal39CreateInstance, false)
autoload :GD0GameExternal3CreateInstance, "org/allbinary/game/canvas/GD0GameExternal3CreateInstance" unless const_defined?(:GD0GameExternal3CreateInstance, false)
autoload :GD0GameExternal40CreateInstance, "org/allbinary/game/canvas/GD0GameExternal40CreateInstance" unless const_defined?(:GD0GameExternal40CreateInstance, false)
autoload :GD0GameExternal41CreateInstance, "org/allbinary/game/canvas/GD0GameExternal41CreateInstance" unless const_defined?(:GD0GameExternal41CreateInstance, false)
autoload :GD0GameExternal42CreateInstance, "org/allbinary/game/canvas/GD0GameExternal42CreateInstance" unless const_defined?(:GD0GameExternal42CreateInstance, false)
autoload :GD0GameExternal43CreateInstance, "org/allbinary/game/canvas/GD0GameExternal43CreateInstance" unless const_defined?(:GD0GameExternal43CreateInstance, false)
autoload :GD0GameExternal44CreateInstance, "org/allbinary/game/canvas/GD0GameExternal44CreateInstance" unless const_defined?(:GD0GameExternal44CreateInstance, false)
autoload :GD0GameExternal45CreateInstance, "org/allbinary/game/canvas/GD0GameExternal45CreateInstance" unless const_defined?(:GD0GameExternal45CreateInstance, false)
autoload :GD0GameExternal46CreateInstance, "org/allbinary/game/canvas/GD0GameExternal46CreateInstance" unless const_defined?(:GD0GameExternal46CreateInstance, false)
autoload :GD0GameExternal47CreateInstance, "org/allbinary/game/canvas/GD0GameExternal47CreateInstance" unless const_defined?(:GD0GameExternal47CreateInstance, false)
autoload :GD0GameExternal48CreateInstance, "org/allbinary/game/canvas/GD0GameExternal48CreateInstance" unless const_defined?(:GD0GameExternal48CreateInstance, false)
autoload :GD0GameExternal49CreateInstance, "org/allbinary/game/canvas/GD0GameExternal49CreateInstance" unless const_defined?(:GD0GameExternal49CreateInstance, false)
autoload :GD0GameExternal4CreateInstance, "org/allbinary/game/canvas/GD0GameExternal4CreateInstance" unless const_defined?(:GD0GameExternal4CreateInstance, false)
autoload :GD0GameExternal50CreateInstance, "org/allbinary/game/canvas/GD0GameExternal50CreateInstance" unless const_defined?(:GD0GameExternal50CreateInstance, false)
autoload :GD0GameExternal51CreateInstance, "org/allbinary/game/canvas/GD0GameExternal51CreateInstance" unless const_defined?(:GD0GameExternal51CreateInstance, false)
autoload :GD0GameExternal52CreateInstance, "org/allbinary/game/canvas/GD0GameExternal52CreateInstance" unless const_defined?(:GD0GameExternal52CreateInstance, false)
autoload :GD0GameExternal53CreateInstance, "org/allbinary/game/canvas/GD0GameExternal53CreateInstance" unless const_defined?(:GD0GameExternal53CreateInstance, false)
autoload :GD0GameExternal54CreateInstance, "org/allbinary/game/canvas/GD0GameExternal54CreateInstance" unless const_defined?(:GD0GameExternal54CreateInstance, false)
autoload :GD0GameExternal55CreateInstance, "org/allbinary/game/canvas/GD0GameExternal55CreateInstance" unless const_defined?(:GD0GameExternal55CreateInstance, false)
autoload :GD0GameExternal56CreateInstance, "org/allbinary/game/canvas/GD0GameExternal56CreateInstance" unless const_defined?(:GD0GameExternal56CreateInstance, false)
autoload :GD0GameExternal57CreateInstance, "org/allbinary/game/canvas/GD0GameExternal57CreateInstance" unless const_defined?(:GD0GameExternal57CreateInstance, false)
autoload :GD0GameExternal58CreateInstance, "org/allbinary/game/canvas/GD0GameExternal58CreateInstance" unless const_defined?(:GD0GameExternal58CreateInstance, false)
autoload :GD0GameExternal59CreateInstance, "org/allbinary/game/canvas/GD0GameExternal59CreateInstance" unless const_defined?(:GD0GameExternal59CreateInstance, false)
autoload :GD0GameExternal5CreateInstance, "org/allbinary/game/canvas/GD0GameExternal5CreateInstance" unless const_defined?(:GD0GameExternal5CreateInstance, false)
autoload :GD0GameExternal60CreateInstance, "org/allbinary/game/canvas/GD0GameExternal60CreateInstance" unless const_defined?(:GD0GameExternal60CreateInstance, false)
autoload :GD0GameExternal61CreateInstance, "org/allbinary/game/canvas/GD0GameExternal61CreateInstance" unless const_defined?(:GD0GameExternal61CreateInstance, false)
autoload :GD0GameExternal62CreateInstance, "org/allbinary/game/canvas/GD0GameExternal62CreateInstance" unless const_defined?(:GD0GameExternal62CreateInstance, false)
autoload :GD0GameExternal63CreateInstance, "org/allbinary/game/canvas/GD0GameExternal63CreateInstance" unless const_defined?(:GD0GameExternal63CreateInstance, false)
autoload :GD0GameExternal64CreateInstance, "org/allbinary/game/canvas/GD0GameExternal64CreateInstance" unless const_defined?(:GD0GameExternal64CreateInstance, false)
autoload :GD0GameExternal65CreateInstance, "org/allbinary/game/canvas/GD0GameExternal65CreateInstance" unless const_defined?(:GD0GameExternal65CreateInstance, false)
autoload :GD0GameExternal66CreateInstance, "org/allbinary/game/canvas/GD0GameExternal66CreateInstance" unless const_defined?(:GD0GameExternal66CreateInstance, false)
autoload :GD0GameExternal67CreateInstance, "org/allbinary/game/canvas/GD0GameExternal67CreateInstance" unless const_defined?(:GD0GameExternal67CreateInstance, false)
autoload :GD0GameExternal68CreateInstance, "org/allbinary/game/canvas/GD0GameExternal68CreateInstance" unless const_defined?(:GD0GameExternal68CreateInstance, false)
autoload :GD0GameExternal69CreateInstance, "org/allbinary/game/canvas/GD0GameExternal69CreateInstance" unless const_defined?(:GD0GameExternal69CreateInstance, false)
autoload :GD0GameExternal6CreateInstance, "org/allbinary/game/canvas/GD0GameExternal6CreateInstance" unless const_defined?(:GD0GameExternal6CreateInstance, false)
autoload :GD0GameExternal70CreateInstance, "org/allbinary/game/canvas/GD0GameExternal70CreateInstance" unless const_defined?(:GD0GameExternal70CreateInstance, false)
autoload :GD0GameExternal71CreateInstance, "org/allbinary/game/canvas/GD0GameExternal71CreateInstance" unless const_defined?(:GD0GameExternal71CreateInstance, false)
autoload :GD0GameExternal72CreateInstance, "org/allbinary/game/canvas/GD0GameExternal72CreateInstance" unless const_defined?(:GD0GameExternal72CreateInstance, false)
autoload :GD0GameExternal73CreateInstance, "org/allbinary/game/canvas/GD0GameExternal73CreateInstance" unless const_defined?(:GD0GameExternal73CreateInstance, false)
autoload :GD0GameExternal74CreateInstance, "org/allbinary/game/canvas/GD0GameExternal74CreateInstance" unless const_defined?(:GD0GameExternal74CreateInstance, false)
autoload :GD0GameExternal75CreateInstance, "org/allbinary/game/canvas/GD0GameExternal75CreateInstance" unless const_defined?(:GD0GameExternal75CreateInstance, false)
autoload :GD0GameExternal76CreateInstance, "org/allbinary/game/canvas/GD0GameExternal76CreateInstance" unless const_defined?(:GD0GameExternal76CreateInstance, false)
autoload :GD0GameExternal77CreateInstance, "org/allbinary/game/canvas/GD0GameExternal77CreateInstance" unless const_defined?(:GD0GameExternal77CreateInstance, false)
autoload :GD0GameExternal78CreateInstance, "org/allbinary/game/canvas/GD0GameExternal78CreateInstance" unless const_defined?(:GD0GameExternal78CreateInstance, false)
autoload :GD0GameExternal79CreateInstance, "org/allbinary/game/canvas/GD0GameExternal79CreateInstance" unless const_defined?(:GD0GameExternal79CreateInstance, false)
autoload :GD0GameExternal7CreateInstance, "org/allbinary/game/canvas/GD0GameExternal7CreateInstance" unless const_defined?(:GD0GameExternal7CreateInstance, false)
autoload :GD0GameExternal80CreateInstance, "org/allbinary/game/canvas/GD0GameExternal80CreateInstance" unless const_defined?(:GD0GameExternal80CreateInstance, false)
autoload :GD0GameExternal81CreateInstance, "org/allbinary/game/canvas/GD0GameExternal81CreateInstance" unless const_defined?(:GD0GameExternal81CreateInstance, false)
autoload :GD0GameExternal82CreateInstance, "org/allbinary/game/canvas/GD0GameExternal82CreateInstance" unless const_defined?(:GD0GameExternal82CreateInstance, false)
autoload :GD0GameExternal83CreateInstance, "org/allbinary/game/canvas/GD0GameExternal83CreateInstance" unless const_defined?(:GD0GameExternal83CreateInstance, false)
autoload :GD0GameExternal84CreateInstance, "org/allbinary/game/canvas/GD0GameExternal84CreateInstance" unless const_defined?(:GD0GameExternal84CreateInstance, false)
autoload :GD0GameExternal85CreateInstance, "org/allbinary/game/canvas/GD0GameExternal85CreateInstance" unless const_defined?(:GD0GameExternal85CreateInstance, false)
autoload :GD0GameExternal86CreateInstance, "org/allbinary/game/canvas/GD0GameExternal86CreateInstance" unless const_defined?(:GD0GameExternal86CreateInstance, false)
autoload :GD0GameExternal87CreateInstance, "org/allbinary/game/canvas/GD0GameExternal87CreateInstance" unless const_defined?(:GD0GameExternal87CreateInstance, false)
autoload :GD0GameExternal88CreateInstance, "org/allbinary/game/canvas/GD0GameExternal88CreateInstance" unless const_defined?(:GD0GameExternal88CreateInstance, false)
autoload :GD0GameExternal89CreateInstance, "org/allbinary/game/canvas/GD0GameExternal89CreateInstance" unless const_defined?(:GD0GameExternal89CreateInstance, false)
autoload :GD0GameExternal8CreateInstance, "org/allbinary/game/canvas/GD0GameExternal8CreateInstance" unless const_defined?(:GD0GameExternal8CreateInstance, false)
autoload :GD0GameExternal90CreateInstance, "org/allbinary/game/canvas/GD0GameExternal90CreateInstance" unless const_defined?(:GD0GameExternal90CreateInstance, false)
autoload :GD0GameExternal91CreateInstance, "org/allbinary/game/canvas/GD0GameExternal91CreateInstance" unless const_defined?(:GD0GameExternal91CreateInstance, false)
autoload :GD0GameExternal92CreateInstance, "org/allbinary/game/canvas/GD0GameExternal92CreateInstance" unless const_defined?(:GD0GameExternal92CreateInstance, false)
autoload :GD0GameExternal93CreateInstance, "org/allbinary/game/canvas/GD0GameExternal93CreateInstance" unless const_defined?(:GD0GameExternal93CreateInstance, false)
autoload :GD0GameExternal94CreateInstance, "org/allbinary/game/canvas/GD0GameExternal94CreateInstance" unless const_defined?(:GD0GameExternal94CreateInstance, false)
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>autoload :GD0GameExternal95CreateInstance, "org/allbinary/game/canvas/GD0GameExternal95CreateInstance" unless const_defined?(:GD0GameExternal95CreateInstance, false)
autoload :GD0GameExternal96CreateInstance, "org/allbinary/game/canvas/GD0GameExternal96CreateInstance" unless const_defined?(:GD0GameExternal96CreateInstance, false)
autoload :GD0GameExternal97CreateInstance, "org/allbinary/game/canvas/GD0GameExternal97CreateInstance" unless const_defined?(:GD0GameExternal97CreateInstance, false)
autoload :GD0GameExternal98CreateInstance, "org/allbinary/game/canvas/GD0GameExternal98CreateInstance" unless const_defined?(:GD0GameExternal98CreateInstance, false)
autoload :GD0GameExternal99CreateInstance, "org/allbinary/game/canvas/GD0GameExternal99CreateInstance" unless const_defined?(:GD0GameExternal99CreateInstance, false)
autoload :GD0GameExternal9CreateInstance, "org/allbinary/game/canvas/GD0GameExternal9CreateInstance" unless const_defined?(:GD0GameExternal9CreateInstance, false)
autoload :GD0LayoutUtil, "org/allbinary/game/canvas/GD0LayoutUtil" unless const_defined?(:GD0LayoutUtil, false)
autoload :GD0SpecialAnimationGDResources, "org/allbinary/game/canvas/GD0SpecialAnimationGDResources" unless const_defined?(:GD0SpecialAnimationGDResources, false)
autoload :GD0SpecialAnimationGlobals, "org/allbinary/game/canvas/GD0SpecialAnimationGlobals" unless const_defined?(:GD0SpecialAnimationGlobals, false)
autoload :GD0SpecialAnimationImageResources, "org/allbinary/game/canvas/GD0SpecialAnimationImageResources" unless const_defined?(:GD0SpecialAnimationImageResources, false)
autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false)

begin
    GD0Game1ExternalLinkLayoutGDNode.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
