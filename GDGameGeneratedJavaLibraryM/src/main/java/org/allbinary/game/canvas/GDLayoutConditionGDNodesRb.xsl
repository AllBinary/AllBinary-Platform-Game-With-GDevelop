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
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutConditionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

#LayoutCondition name=Phase1
class GD0SpecialAnimationConditionGDNodes &lt; ::Org::Allbinary::Animation::Special::SpecialAnimation
    attr_accessor :nullUtil, :arrayUtil, :stringUtil, :EMPTY_STRING, :touchScreenFactory, :touchMotionGestureFactory, :rectangleCollisionUtil, :smallIntegerSingletonFactory, :groupLayerManagerListener, :gameGlobalsFactory, :gdNodes, :objectStrings, :gdNodeStatsFactory, :gameTickTimeDelayHelper, :gameTickDisplayInfoSingleton, :gdBehaviorUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :gdObjectsFactory, :imageResources, :resources

    def jfields_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes
        @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
        @arrayUtil = ::Org::Allbinary::Util::ArrayUtil.getInstance()
        @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        @EMPTY_STRING = @stringUtil.EMPTY_STRING
        @touchScreenFactory = ::Org::Allbinary::Input::Motion::Button::TouchScreenFactory.getInstance()
        @touchMotionGestureFactory = ::Org::Allbinary::Input::Motion::Gesture::TouchMotionGestureFactory.getInstance()
        @rectangleCollisionUtil = ::Org::Allbinary::MathPackage::RectangleCollisionUtil.getInstance()
        @smallIntegerSingletonFactory = ::Org::Allbinary::Logic::MathPackage::SmallIntegerSingletonFactory.getInstance()
        @groupLayerManagerListener = ::Org::Allbinary::Game::Layer::Identification::GroupLayerManagerListener.getInstance()
        @gameGlobalsFactory = ::Org::Allbinary::Canvas::GameGlobalsFactory.getInstance()
        @gdNodes = ::Org::Allbinary::Game::Layout::GDNodeUtil.getInstance().getOrCreateInstance(0)
        @objectStrings = ::Org::Allbinary::Game::Layout::GDObjectStrings.getInstance()
        @gdNodeStatsFactory = ::Org::Allbinary::Game::Layout::GDNodeStatsFactory.getInstance()
        @gameTickTimeDelayHelper = ::Org::Allbinary::TimePackage::GameTickTimeDelayHelperFactory.getInstance()
        @gameTickDisplayInfoSingleton = ::Org::Allbinary::Graphics::Displayable::GameTickDisplayInfoSingleton.getInstance()
        @gdBehaviorUtil = ::Org::Allbinary::Game::Layer::Behavior::GDBehaviorUtil.getInstance()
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
            @@instance = GD0SpecialAnimationConditionGDNodes.new()
        end
        return @@instance
    end
    

    def initialize()
        super(::Org::Allbinary::Animation::AnimationBehavior.getInstance())
        jfields_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes
        begin
            @logUtil.putF(@commonStrings.START, self, @commonStrings.CONSTRUCTOR)
            scale = GD0LayoutUtil.getInstance().scale
            scaleLayout = 1
            scaleTouchButtons = 1.0
            _NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gameGlobalsFactory = ::Org::Allbinary::Canvas::GameGlobalsFactory.getInstance()
                    @CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> = "Condition nodeId=N82655 - </xsl:text><xsl:value-of select="$node17119"/><xsl:text> type=DepartScene parameters=,"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    if @gameGlobalsFactory.newCanvas
                        @logUtil.putF(@CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>, self, @commonStrings.PROCESS)
                        return true
                    end
                    return false
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        return self.process()
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return true
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>] != nil
                raise RuntimeError.new("</xsl:text><xsl:value-of select="$node17119"/><xsl:text>")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>] = _NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>
            _NODE_17961 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_17961 = "Condition nodeId=N83497 - 17961 type=VarScene parameters=invader1Count,&lt;,9,: "
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    if @globals.invader1Count &lt; 9
                        self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                        return true
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return false
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        if @globals.invader1Count &lt; 9
                            return true
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_17961).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return false
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(17961)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_17961] != nil
                raise RuntimeError.new("17961")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_17961] = _NODE_17961
            _NODE_17981 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_17981 = "Condition nodeId=N83517 - 17981 type=VarScene parameters=invader1Count,&lt;,9,: "
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                    if @globals.invader1Count &lt; 9
                        self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                        return true
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return false
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        if @globals.invader1Count &lt; 9
                            return true
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_17981).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return false
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(17981)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_17981] != nil
                raise RuntimeError.new("17981")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_17981] = _NODE_17981
            _NODE_18246 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gameTickTimeDelayHelper = ::Org::Allbinary::TimePackage::GameTickTimeDelayHelperFactory.getInstance()
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_18246 = "Condition nodeId=N83782 - 18246 type=NumberVariable parameters=controlsTimeoutTime,=,-1,"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    result = false
                    if @gameGlobals.controlsTimeoutTime == -1
                        result = true
                    else
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return result
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processIndex) do |index|
                    self.class.superclass.java_super_method(:processIndexStats, 1).bind(self).call(index)
                    return self.process()
                end
                java_overload :processIndex, 1
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        return self.process()
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_18246).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return true
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(18246)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18246] != nil
                raise RuntimeError.new("18246")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18246] = _NODE_18246
            _NODE_18306 = -&gt;(java_outer_self) { Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gameTickTimeDelayHelper = ::Org::Allbinary::TimePackage::GameTickTimeDelayHelperFactory.getInstance()
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_18306 = "Condition nodeId=N83842 - 18306 type=NumberVariable parameters=controlsTimeoutTime,&lt;,gameTickTimeDelayHelper.startTime - 3000,"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    result = false
                    if @gameGlobals.controlsTimeoutTime &lt; @gameTickTimeDelayHelper.startTime - 3000
                        result = true
                    else
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return result
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processIndex) do |index|
                    self.class.superclass.java_super_method(:processIndexStats, 1).bind(self).call(index)
                    return self.process()
                end
                java_overload :processIndex, 1
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        return self.process()
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_18306).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return true
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(18306) }.call(self)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18306] != nil
                raise RuntimeError.new("18306")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18306] = _NODE_18306
            _NODE_18380 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gameTickTimeDelayHelper = ::Org::Allbinary::TimePackage::GameTickTimeDelayHelperFactory.getInstance()
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @resources = GD0SpecialAnimationGDResources.getInstance()
                    @EVENT_AS_STRING_18375 = "Event - nodeId=N83911 - 18375 position=7 type=BuiltinCommonInstructions::Standard disable="
                    @CONDITION_AS_STRING_18380 = "Condition nodeId=N83916 - 18380 type=Timer parameters=,this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),InvaderTimer,"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    @globals.InvaderTimerTimeDelayHelper.delay = ((((1000 * @gdUtil.Variable(@globals.delayNominator)).java_div(@gdUtil.GlobalVariable(@gameGlobals.defaultDenominator)))).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                    if @globals.InvaderTimerTimeDelayHelper.isTime(@gameTickTimeDelayHelper.startTime)
                        return true
                    else
                        return false
                    end
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        return self.process()
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_18380).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return true
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(18380)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18380] != nil
                raise RuntimeError.new("18380")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18380] = _NODE_18380
            _NODE_18461 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_18461 = "Condition nodeId=N83997 - 18461 type=BuiltinCommonInstructions::And parameters="
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    result = true
                    if !(@gameGlobals.nodeArray[@gameGlobals.NODE_18463].process())
                        result = false
                    end
                    if !(@gameGlobals.nodeArray[@gameGlobals.NODE_18481].process())
                        result = false
                    end
                    if result
                        self.processSub()
                    end
                    return result
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    result = true
                    if !(@gameGlobals.nodeArray[@gameGlobals.NODE_18463].processMotion(motionGestureEvent, lastMotionGestureInput))
                        result = false
                    end
                    if !(@gameGlobals.nodeArray[@gameGlobals.NODE_18481].processMotion(motionGestureEvent, lastMotionGestureInput))
                        result = false
                    end
                    if result
                        self.processMotionSub(motionGestureEvent, lastMotionGestureInput)
                    end
                    return result
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    result = true
                    if !(@gameGlobals.nodeArray[@gameGlobals.NODE_18463].processGD(gameLayerArray))
                        result = false
                    end
                    if !(@gameGlobals.nodeArray[@gameGlobals.NODE_18481].processGD(gameLayerArray))
                        result = false
                    end
                    if result
                        self.processArraySub(gameLayerArray)
                    end
                    return result
                end
                java_overload :processGD, 1
                

                # throws Exception
                define_method(:processSub) do ||
                    @gameGlobals.nodeArray[@gameGlobals.NODE_18506].processCreate()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_18528].process()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_18506].processEnd()
                end
                java_overload :processSub, 0
                

                # throws Exception
                define_method(:processMotionSub) do |motionGestureEvent, lastMotionGestureInput|
                    @gameGlobals.nodeArray[@gameGlobals.NODE_18506].processCreate()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_18528].processMotion(motionGestureEvent, lastMotionGestureInput)
                    @gameGlobals.nodeArray[@gameGlobals.NODE_18506].processEnd()
                end
                java_overload :processMotionSub, 2
                

                # throws Exception
                define_method(:processArraySub) do |gameLayerArray|
                    @gameGlobals.nodeArray[@gameGlobals.NODE_18506].processGD(@gameGlobals.tempGameLayerArray)
                    @gameGlobals.nodeArray[@gameGlobals.NODE_18528].processGD(gameLayerArray)
                    @gameGlobals.nodeArray[@gameGlobals.NODE_18506].processEnd()
                end
                java_overload :processArraySub, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(18461)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18461] != nil
                raise RuntimeError.new("18461")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18461] = _NODE_18461
            _NODE_18463 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_18463 = "Condition nodeId=N83999 - 18463 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    if @globals.bombCount &lt; @gdUtil.Variable(@globals.BOMB_MAX)
                        self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                        return true
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return false
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        _Invader1GDGameLayer = gameLayerArray[4]
                        _Invader1 = _Invader1GDGameLayer.gdObject
                        if @globals.bombCount &lt; @gdUtil.Variable(@globals.BOMB_MAX)
                            return true
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_18463).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return false
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(18463)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18463] != nil
                raise RuntimeError.new("18463")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18463] = _NODE_18463
            _NODE_18481 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_18481 = "Condition nodeId=N84017 - 18481 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    if @globals.randomValue &lt; @gdUtil.Variable(@globals.bombFrequency)
                        self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                        return true
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return false
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        _Invader1GDGameLayer = gameLayerArray[4]
                        _Invader1 = _Invader1GDGameLayer.gdObject
                        if @globals.randomValue &lt; @gdUtil.Variable(@globals.bombFrequency)
                            return true
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_18481).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return false
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(18481)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18481] != nil
                raise RuntimeError.new("18481")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18481] = _NODE_18481
            _NODE_18615 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_18615 = "Condition nodeId=N84151 - 18615 type=BuiltinCommonInstructions::And parameters="
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    result = true
                    if !(@gameGlobals.nodeArray[@gameGlobals.NODE_18617].process())
                        result = false
                    end
                    if !(@gameGlobals.nodeArray[@gameGlobals.NODE_18635].process())
                        result = false
                    end
                    if result
                        self.processSub()
                    end
                    return result
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    result = true
                    if !(@gameGlobals.nodeArray[@gameGlobals.NODE_18617].processMotion(motionGestureEvent, lastMotionGestureInput))
                        result = false
                    end
                    if !(@gameGlobals.nodeArray[@gameGlobals.NODE_18635].processMotion(motionGestureEvent, lastMotionGestureInput))
                        result = false
                    end
                    if result
                        self.processMotionSub(motionGestureEvent, lastMotionGestureInput)
                    end
                    return result
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    result = true
                    if !(@gameGlobals.nodeArray[@gameGlobals.NODE_18617].processGD(gameLayerArray))
                        result = false
                    end
                    if !(@gameGlobals.nodeArray[@gameGlobals.NODE_18635].processGD(gameLayerArray))
                        result = false
                    end
                    if result
                        self.processArraySub(gameLayerArray)
                    end
                    return result
                end
                java_overload :processGD, 1
                

                # throws Exception
                define_method(:processSub) do ||
                    @gameGlobals.nodeArray[@gameGlobals.NODE_18660].processCreate()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_18682].process()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_18660].processEnd()
                end
                java_overload :processSub, 0
                

                # throws Exception
                define_method(:processMotionSub) do |motionGestureEvent, lastMotionGestureInput|
                    @gameGlobals.nodeArray[@gameGlobals.NODE_18660].processCreate()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_18682].processMotion(motionGestureEvent, lastMotionGestureInput)
                    @gameGlobals.nodeArray[@gameGlobals.NODE_18660].processEnd()
                end
                java_overload :processMotionSub, 2
                

                # throws Exception
                define_method(:processArraySub) do |gameLayerArray|
                    @gameGlobals.nodeArray[@gameGlobals.NODE_18660].processGD(@gameGlobals.tempGameLayerArray)
                    @gameGlobals.nodeArray[@gameGlobals.NODE_18682].processGD(gameLayerArray)
                    @gameGlobals.nodeArray[@gameGlobals.NODE_18660].processEnd()
                end
                java_overload :processArraySub, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(18615)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18615] != nil
                raise RuntimeError.new("18615")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18615] = _NODE_18615
            _NODE_18617 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_18617 = "Condition nodeId=N84153 - 18617 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    if @globals.bombCount &lt; @gdUtil.Variable(@globals.BOMB_MAX)
                        self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                        return true
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return false
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        _Invader2GDGameLayer = gameLayerArray[5]
                        _Invader2 = _Invader2GDGameLayer.gdObject
                        if @globals.bombCount &lt; @gdUtil.Variable(@globals.BOMB_MAX)
                            return true
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_18617).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return false
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(18617)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18617] != nil
                raise RuntimeError.new("18617")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18617] = _NODE_18617
            _NODE_18635 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_18635 = "Condition nodeId=N84171 - 18635 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    if @globals.randomValue &lt; @gdUtil.Variable(@globals.bombFrequency)
                        self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                        return true
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return false
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        _Invader2GDGameLayer = gameLayerArray[5]
                        _Invader2 = _Invader2GDGameLayer.gdObject
                        if @globals.randomValue &lt; @gdUtil.Variable(@globals.bombFrequency)
                            return true
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_18635).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return false
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(18635)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18635] != nil
                raise RuntimeError.new("18635")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18635] = _NODE_18635
            _NODE_18775 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_18775 = "Condition nodeId=N84311 - 18775 type=BuiltinCommonInstructions::And parameters="
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    result = true
                    if !(@gameGlobals.nodeArray[@gameGlobals.NODE_18777].process())
                        result = false
                    end
                    if !(@gameGlobals.nodeArray[@gameGlobals.NODE_18795].process())
                        result = false
                    end
                    if result
                        self.processSub()
                    end
                    return result
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    result = true
                    if !(@gameGlobals.nodeArray[@gameGlobals.NODE_18777].processMotion(motionGestureEvent, lastMotionGestureInput))
                        result = false
                    end
                    if !(@gameGlobals.nodeArray[@gameGlobals.NODE_18795].processMotion(motionGestureEvent, lastMotionGestureInput))
                        result = false
                    end
                    if result
                        self.processMotionSub(motionGestureEvent, lastMotionGestureInput)
                    end
                    return result
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    result = true
                    if !(@gameGlobals.nodeArray[@gameGlobals.NODE_18777].processGD(gameLayerArray))
                        result = false
                    end
                    if !(@gameGlobals.nodeArray[@gameGlobals.NODE_18795].processGD(gameLayerArray))
                        result = false
                    end
                    if result
                        self.processArraySub(gameLayerArray)
                    end
                    return result
                end
                java_overload :processGD, 1
                

                # throws Exception
                define_method(:processSub) do ||
                    @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].processCreate()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_18842].process()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_18860].process()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].processEnd()
                end
                java_overload :processSub, 0
                

                # throws Exception
                define_method(:processMotionSub) do |motionGestureEvent, lastMotionGestureInput|
                    @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].processCreate()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_18842].processMotion(motionGestureEvent, lastMotionGestureInput)
                    @gameGlobals.nodeArray[@gameGlobals.NODE_18860].processMotion(motionGestureEvent, lastMotionGestureInput)
                    @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].processEnd()
                end
                java_overload :processMotionSub, 2
                

                # throws Exception
                define_method(:processArraySub) do |gameLayerArray|
                    @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].processGD(@gameGlobals.tempGameLayerArray)
                    @gameGlobals.nodeArray[@gameGlobals.NODE_18842].processGD(gameLayerArray)
                    @gameGlobals.nodeArray[@gameGlobals.NODE_18860].processGD(gameLayerArray)
                    @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].processEnd()
                end
                java_overload :processArraySub, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(18775)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18775] != nil
                raise RuntimeError.new("18775")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18775] = _NODE_18775
            _NODE_18777 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_18777 = "Condition nodeId=N84313 - 18777 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    if @globals.bombCount &lt; @gdUtil.Variable(@globals.BOMB_MAX)
                        self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                        return true
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return false
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        _Invader3GDGameLayer = gameLayerArray[6]
                        _Invader3 = _Invader3GDGameLayer.gdObject
                        if @globals.bombCount &lt; @gdUtil.Variable(@globals.BOMB_MAX)
                            return true
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_18777).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return false
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(18777)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18777] != nil
                raise RuntimeError.new("18777")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18777] = _NODE_18777
            _NODE_18795 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_18795 = "Condition nodeId=N84331 - 18795 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    if @globals.randomValue &lt; @gdUtil.Variable(@globals.bombFrequency)
                        self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                        return true
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return false
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        _Invader3GDGameLayer = gameLayerArray[6]
                        _Invader3 = _Invader3GDGameLayer.gdObject
                        if @globals.randomValue &lt; @gdUtil.Variable(@globals.bombFrequency)
                            return true
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_18795).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return false
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(18795)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18795] != nil
                raise RuntimeError.new("18795")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18795] = _NODE_18795
            _NODE_18975 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_18975 = "Condition nodeId=N84511 - 18975 type=PosX parameters=Enemy,&lt;,60,"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return false
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        _EnemyGDGameLayer = gameLayerArray[0]
                        _Enemy = _EnemyGDGameLayer.gdObject
                        if _EnemyGDGameLayer.getXP() &lt; 60
                            return true
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_18975).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return false
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(18975)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_18975] != nil
                raise RuntimeError.new("18975")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_18975] = _NODE_18975
            _NODE_19034 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_19034 = "Condition nodeId=N84570 - 19034 type=VarScene parameters=delayNominator,&amp;gt;,0.1,: "
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    if @globals.delayNominator &gt; 0.1
                        self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                        return true
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return false
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        _EnemyGDGameLayer = gameLayerArray[0]
                        _Enemy = _EnemyGDGameLayer.gdObject
                        if @globals.delayNominator &gt; 0.1
                            return true
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_19034).java_text, self, @commonStrings.PROCESS, e)
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>                    end
                    return false
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(19034)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19034] != nil
                raise RuntimeError.new("19034")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19034] = _NODE_19034
            _NODE_19077 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_19077 = "Condition nodeId=N84613 - 19077 type=PosX parameters=Enemy,&amp;gt;,this.gdUtil.SceneWindowWidth(),"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return false
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        _EnemyGDGameLayer = gameLayerArray[0]
                        _Enemy = _EnemyGDGameLayer.gdObject
                        if _EnemyGDGameLayer.getXP() &gt; @gdUtil.SceneWindowWidth()
                            return true
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_19077).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return false
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(19077)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19077] != nil
                raise RuntimeError.new("19077")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19077] = _NODE_19077
            _NODE_19171 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_19171 = "Condition nodeId=N84707 - 19171 type=CollisionNP parameters=Enemy,Base,,,"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    result = false
                    _EnemySize2 = @globals.EnemyGDGameLayerListOfList.size()
                    _EnemyIndex2 = 0
                    while _EnemyIndex2 &lt; _EnemySize2
                        gdGameLayerList2 = (@globals.EnemyGDGameLayerListOfList.get(_EnemyIndex2))
                        gdGameLayerList = @globals.BaseGDGameLayerList
                        index2 = 0
                        while index2 &lt; gdGameLayerList2.size()
                            initialSize2 = gdGameLayerList2.size()
                            gameLayer2 = gdGameLayerList2.get(index2)
                            index = 0
                            while index &lt; gdGameLayerList.size()
                                initialSize = gdGameLayerList.size()
                                gameLayer = gdGameLayerList.get(index)
                                if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)
                                    if gameLayer2.isDestroyed()
                                        @logUtil.putF((@CONDITION_AS_STRING_19171).java_text + " Collision not allowed is already destroyed", self, @commonStrings.PROCESS)
                                        return result
                                    end
                                    @gameGlobals.tempGameLayerArray[0] = gameLayer2
                                    @gameGlobals.tempGameLayerArray[1] = gameLayer
                                    @gameGlobals.tempGameLayerArray[0] = gameLayer2
                                    @gameGlobals.tempGameLayerArray[44] = gameLayer
                                    result = true
                                end
                                if initialSize &gt; gdGameLayerList.size()
                                    index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                                end
                                index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                            end
                            if initialSize2 &gt; gdGameLayerList2.size()
                                index2 = ((((index2 - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                            end
                            index2 = ((((index2 + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                        end
                        _EnemyIndex2 += 1
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return result
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processIndex) do |index3|
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    result = false
                    _EnemySize2 = @globals.EnemyGDGameLayerListOfList.size()
                    _EnemyIndex2 = 0
                    while _EnemyIndex2 &lt; _EnemySize2
                        gdGameLayerList2 = (@globals.EnemyGDGameLayerListOfList.get(_EnemyIndex2))
                        gdGameLayerList = @globals.BaseGDGameLayerList
                        gameLayer2 = gdGameLayerList2.get(index3)
                        index = 0
                        while index &lt; gdGameLayerList.size()
                            initialSize = gdGameLayerList.size()
                            gameLayer = gdGameLayerList.get(index)
                            if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)
                                if gameLayer2.isDestroyed()
                                    @logUtil.putF((@CONDITION_AS_STRING_19171).java_text + " Collision not allowed is already destroyed", self, @commonStrings.PROCESS)
                                    return result
                                end
                                @gameGlobals.tempGameLayerArray[0] = gameLayer2
                                @gameGlobals.tempGameLayerArray[1] = gameLayer
                                @gameGlobals.tempGameLayerArray[0] = gameLayer2
                                @gameGlobals.tempGameLayerArray[44] = gameLayer
                                result = true
                            end
                            if initialSize &gt; gdGameLayerList.size()
                                index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                            end
                            index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                        end
                        _EnemyIndex2 += 1
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return result
                end
                java_overload :processIndex, 1
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    result = false
                    begin
                        _BaseGDGameLayerList = @globals.BaseGDGameLayerList
                        if _BaseGDGameLayerList.size() == 0
                            return false
                        end
                        _BaseGDGameLayer25 = _BaseGDGameLayerList.get(0)
                        _Base25 = _BaseGDGameLayer25.gdObject
                        sizeG = @globals.EnemyGDGameLayerListOfList.size()
                        indexG = 0
                        while indexG &lt; sizeG
                            _EnemyGDGameLayerList = @globals.EnemyGDGameLayerListOfList.get(indexG)
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>                            if _EnemyGDGameLayerList.size() == 0
                                return false
                            end
                            _EnemyGDGameLayer = _EnemyGDGameLayerList.get(0)
                            _Enemy = _EnemyGDGameLayer.gdObject
                            if _BaseGDGameLayer25.getCollidableInferface().isCollision(_BaseGDGameLayer25, _EnemyGDGameLayer)
                                if _BaseGDGameLayer25.isDestroyed()
                                    @logUtil.putF((@CONDITION_AS_STRING_19171).java_text + " GD Collision not allowed is already destroyed", self, @commonStrings.PROCESS)
                                    return result
                                end
                                gameLayerArray[0] = _EnemyGDGameLayer
                                gameLayerArray[44] = _BaseGDGameLayer25
                                result = true
                            end
                            indexG += 1
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_19171).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return result
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(19171)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19171] != nil
                raise RuntimeError.new("19171")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19171] = _NODE_19171
            _NODE_19241 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_19241 = "Condition nodeId=N84777 - 19241 type=VarScene parameters=enemyCount,&lt;,3,: "
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    if @globals.enemyCount &lt; 3
                        self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                        return true
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return false
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        if @globals.enemyCount &lt; 3
                            return true
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_19241).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return false
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(19241)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19241] != nil
                raise RuntimeError.new("19241")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19241] = _NODE_19241
            _NODE_19301 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_19301 = "Condition nodeId=N84837 - 19301 type=VarScene parameters=enemyCount,&lt;,7,: "
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    if @globals.enemyCount &lt; 7
                        self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                        return true
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return false
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        if @globals.enemyCount &lt; 7
                            return true
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_19301).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return false
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(19301)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19301] != nil
                raise RuntimeError.new("19301")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19301] = _NODE_19301
            _NODE_19361 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_19361 = "Condition nodeId=N84897 - 19361 type=VarScene parameters=enemyCount,&lt;,12,: "
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    if @globals.enemyCount &lt; 12
                        self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                        return true
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return false
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        if @globals.enemyCount &lt; 12
                            return true
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_19361).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return false
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(19361)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19361] != nil
                raise RuntimeError.new("19361")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19361] = _NODE_19361
            _NODE_19421 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_19421 = "Condition nodeId=N84957 - 19421 type=VarScene parameters=enemyCount,&lt;,18,: "
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    if @globals.enemyCount &lt; 18
                        self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                        return true
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return false
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        if @globals.enemyCount &lt; 18
                            return true
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_19421).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return false
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(19421)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19421] != nil
                raise RuntimeError.new("19421")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19421] = _NODE_19421
            _NODE_19481 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_19481 = "Condition nodeId=N85017 - 19481 type=VarScene parameters=enemyCount,&lt;,23,: "
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    if @globals.enemyCount &lt; 23
                        self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                        return true
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return false
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        if @globals.enemyCount &lt; 23
                            return true
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_19481).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return false
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(19481)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19481] != nil
                raise RuntimeError.new("19481")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19481] = _NODE_19481
            _NODE_19564 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @touchMotionGestureFactory = ::Org::Allbinary::Input::Motion::Gesture::TouchMotionGestureFactory.getInstance()
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_19564 = "Condition nodeId=N85100 - 19564 type=SourisBouton parameters=,Left,"
                    @released = true
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_19578].process()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_19592].process()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_19606].process()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_19620].process()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_19634].process()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_19652].process()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_19719].process()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_19786].process()
                    return true
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    if motionGestureEvent.getMotionGesture() == @touchMotionGestureFactory.RELEASED
                        @released = true
                        return false
                    end
                    if motionGestureEvent.getMotionGesture() == @touchMotionGestureFactory.PRESSED
                        @released = false
                    end
                    if @released
                        return false
                    end
                    @gameGlobals.nodeArray[@gameGlobals.NODE_19578].processMotion(motionGestureEvent, lastMotionGestureInput)
                    @gameGlobals.nodeArray[@gameGlobals.NODE_19592].processMotion(motionGestureEvent, lastMotionGestureInput)
                    @gameGlobals.nodeArray[@gameGlobals.NODE_19606].processMotion(motionGestureEvent, lastMotionGestureInput)
                    @gameGlobals.nodeArray[@gameGlobals.NODE_19620].processMotion(motionGestureEvent, lastMotionGestureInput)
                    @gameGlobals.nodeArray[@gameGlobals.NODE_19634].processMotion(motionGestureEvent, lastMotionGestureInput)
                    @gameGlobals.nodeArray[@gameGlobals.NODE_19652].processMotion(motionGestureEvent, lastMotionGestureInput)
                    @gameGlobals.nodeArray[@gameGlobals.NODE_19719].processMotion(motionGestureEvent, lastMotionGestureInput)
                    @gameGlobals.nodeArray[@gameGlobals.NODE_19786].processMotion(motionGestureEvent, lastMotionGestureInput)
                    return true
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processReleased) do ||
                    self.processReleasedStats()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_19578].processReleased()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_19592].processReleased()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_19606].processReleased()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_19620].processReleased()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_19634].processReleased()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_19652].processReleased()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_19719].processReleased()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_19786].processReleased()
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>                    return true
                end
                java_overload :processReleased, 0
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    begin
                        return self.process()
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_19564).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return true
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(19564)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19564] != nil
                raise RuntimeError.new("19564")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19564] = _NODE_19564
            _NODE_19657 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @touchMotionGestureFactory = ::Org::Allbinary::Input::Motion::Gesture::TouchMotionGestureFactory.getInstance()
                    @rectangleCollisionUtil = ::Org::Allbinary::MathPackage::RectangleCollisionUtil.getInstance()
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_19657 = "Condition nodeId=N85193 - 19657 type=SourisSurObjet parameters=Left,,yes,,"
                    @runnable = Class.new(::Org::Allbinary::ThreadPackage::ABRunnable.is_a?(Class) ? ::Org::Allbinary::ThreadPackage::ABRunnable : Object) do
                    include(::Org::Allbinary::ThreadPackage::ABRunnable) unless ::Org::Allbinary::ThreadPackage::ABRunnable.is_a?(Class)
                    define_method(:initialize) do |*java_arguments|
                        super(*java_arguments)
                        @globals = GD0SpecialAnimationGlobals.getInstance()
                        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
                        @commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
                        @gdNodeStatsFactory = ::Org::Allbinary::Game::Layout::GDNodeStatsFactory.getInstance()
                        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                        @gameGlobals = GDGameGlobals.getInstance()
                    end
                    

                    define_method(:run) do ||
                        begin
                            @gdNodeStatsFactory.push(0, 19657)
                            @gameGlobals.nodeArray[@gameGlobals.NODE_19676].process()
                            @gdNodeStatsFactory.push(1, 19657)
                        rescue StandardError =&gt; e
                            @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + "Runnable", self, @commonStrings.RUN, e)
                        end
                    end
                    java_overload :run, 0
                end.new()
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    @currentRunnable = @runnable
                    return true
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    size = @globals.LeftGDGameLayerList.size()
                    gameLayer = nil
                    index = 0
                    while index &lt; size
                        gameLayer = @globals.LeftGDGameLayerList.get(index)
                        point = motionGestureEvent.getCurrentPoint()
                        if @rectangleCollisionUtil.isInside(gameLayer.getXP(), gameLayer.getYP() - 2, gameLayer.getX2(), gameLayer.getY2() + 2, point.getX(), point.getY())
                            if lastMotionGestureInput == @touchMotionGestureFactory.PRESSED
                                return self.process()
                            elsif lastMotionGestureInput == @touchMotionGestureFactory.RELEASED
                                self.processReleased()
                            end
                        else
                            self.processReleased()
                        end
                        index += 1
                    end
                    return false
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processReleased) do ||
                    self.class.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
                    if @currentRunnable != ::Org::Allbinary::ThreadPackage::NullRunnable.getInstance()
                        @currentRunnable = ::Org::Allbinary::ThreadPackage::NullRunnable.getInstance()
                        @gameGlobals.nodeArray[@gameGlobals.NODE_19676].processReleased()
                    else
                    end
                    return true
                end
                java_overload :processReleased, 0
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        return self.process()
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_19657).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return true
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(19657)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19657] != nil
                raise RuntimeError.new("19657")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19657] = _NODE_19657
            @gdNodes.runnableList.add(@gameGlobals.nodeArray[@gameGlobals.NODE_19657])
            _NODE_19681 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_19681 = "Condition nodeId=N85217 - 19681 type=PosX parameters=Ship,&amp;gt;,50,"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    size = @globals.ShipGDGameLayerList.size()
                    _ShipGDGameLayer = nil
                    _Ship = nil
                    index = 0
                    while index &lt; size
                        _ShipGDGameLayer = @globals.ShipGDGameLayerList.get(index)
                        _Ship = _ShipGDGameLayer.gdObject
                        if _ShipGDGameLayer.getXP() &gt; 50
                            return true
                        end
                        index += 1
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return false
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        if true
                            raise RuntimeError.new()
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_19681).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return false
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(19681)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19681] != nil
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>                raise RuntimeError.new("19681")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19681] = _NODE_19681
            _NODE_19724 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @touchMotionGestureFactory = ::Org::Allbinary::Input::Motion::Gesture::TouchMotionGestureFactory.getInstance()
                    @rectangleCollisionUtil = ::Org::Allbinary::MathPackage::RectangleCollisionUtil.getInstance()
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_19724 = "Condition nodeId=N85260 - 19724 type=SourisSurObjet parameters=Right,,yes,,"
                    @runnable = Class.new(::Org::Allbinary::ThreadPackage::ABRunnable.is_a?(Class) ? ::Org::Allbinary::ThreadPackage::ABRunnable : Object) do
                    include(::Org::Allbinary::ThreadPackage::ABRunnable) unless ::Org::Allbinary::ThreadPackage::ABRunnable.is_a?(Class)
                    define_method(:initialize) do |*java_arguments|
                        super(*java_arguments)
                        @globals = GD0SpecialAnimationGlobals.getInstance()
                        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
                        @commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
                        @gdNodeStatsFactory = ::Org::Allbinary::Game::Layout::GDNodeStatsFactory.getInstance()
                        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                        @gameGlobals = GDGameGlobals.getInstance()
                    end
                    

                    define_method(:run) do ||
                        begin
                            @gdNodeStatsFactory.push(0, 19724)
                            @gameGlobals.nodeArray[@gameGlobals.NODE_19743].process()
                            @gdNodeStatsFactory.push(1, 19724)
                        rescue StandardError =&gt; e
                            @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + "Runnable", self, @commonStrings.RUN, e)
                        end
                    end
                    java_overload :run, 0
                end.new()
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    @currentRunnable = @runnable
                    return true
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    size = @globals.RightGDGameLayerList.size()
                    gameLayer = nil
                    index = 0
                    while index &lt; size
                        gameLayer = @globals.RightGDGameLayerList.get(index)
                        point = motionGestureEvent.getCurrentPoint()
                        if @rectangleCollisionUtil.isInside(gameLayer.getXP(), gameLayer.getYP() - 2, gameLayer.getX2(), gameLayer.getY2() + 2, point.getX(), point.getY())
                            if lastMotionGestureInput == @touchMotionGestureFactory.PRESSED
                                return self.process()
                            elsif lastMotionGestureInput == @touchMotionGestureFactory.RELEASED
                                self.processReleased()
                            end
                        else
                            self.processReleased()
                        end
                        index += 1
                    end
                    return false
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processReleased) do ||
                    self.class.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
                    if @currentRunnable != ::Org::Allbinary::ThreadPackage::NullRunnable.getInstance()
                        @currentRunnable = ::Org::Allbinary::ThreadPackage::NullRunnable.getInstance()
                        @gameGlobals.nodeArray[@gameGlobals.NODE_19743].processReleased()
                    else
                    end
                    return true
                end
                java_overload :processReleased, 0
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        return self.process()
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_19724).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return true
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(19724)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19724] != nil
                raise RuntimeError.new("19724")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19724] = _NODE_19724
            @gdNodes.runnableList.add(@gameGlobals.nodeArray[@gameGlobals.NODE_19724])
            _NODE_19748 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_19748 = "Condition nodeId=N85284 - 19748 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth(),"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    size = @globals.ShipGDGameLayerList.size()
                    _ShipGDGameLayer = nil
                    _Ship = nil
                    index = 0
                    while index &lt; size
                        _ShipGDGameLayer = @globals.ShipGDGameLayerList.get(index)
                        _Ship = _ShipGDGameLayer.gdObject
                        if _ShipGDGameLayer.getXP() &lt; @gdUtil.SceneWindowWidth()
                            return true
                        end
                        index += 1
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return false
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        if true
                            raise RuntimeError.new()
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_19748).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return false
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(19748)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19748] != nil
                raise RuntimeError.new("19748")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19748] = _NODE_19748
            _NODE_19791 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @touchMotionGestureFactory = ::Org::Allbinary::Input::Motion::Gesture::TouchMotionGestureFactory.getInstance()
                    @rectangleCollisionUtil = ::Org::Allbinary::MathPackage::RectangleCollisionUtil.getInstance()
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_19791 = "Condition nodeId=N85327 - 19791 type=SourisSurObjet parameters=Fire,,yes,,"
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>                    @runnable = Class.new(::Org::Allbinary::ThreadPackage::ABRunnable.is_a?(Class) ? ::Org::Allbinary::ThreadPackage::ABRunnable : Object) do
                    include(::Org::Allbinary::ThreadPackage::ABRunnable) unless ::Org::Allbinary::ThreadPackage::ABRunnable.is_a?(Class)
                    define_method(:initialize) do |*java_arguments|
                        super(*java_arguments)
                        @globals = GD0SpecialAnimationGlobals.getInstance()
                        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
                        @commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
                        @gdNodeStatsFactory = ::Org::Allbinary::Game::Layout::GDNodeStatsFactory.getInstance()
                        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                        @gameGlobals = GDGameGlobals.getInstance()
                    end
                    

                    define_method(:run) do ||
                        begin
                            @gdNodeStatsFactory.push(0, 19791)
                            @gameGlobals.nodeArray[@gameGlobals.NODE_19810].process()
                            @gdNodeStatsFactory.push(1, 19791)
                        rescue StandardError =&gt; e
                            @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + "Runnable", self, @commonStrings.RUN, e)
                        end
                    end
                    java_overload :run, 0
                end.new()
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    @currentRunnable = @runnable
                    return true
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    size = @globals.FireGDGameLayerList.size()
                    gameLayer = nil
                    index = 0
                    while index &lt; size
                        gameLayer = @globals.FireGDGameLayerList.get(index)
                        point = motionGestureEvent.getCurrentPoint()
                        if @rectangleCollisionUtil.isInside(gameLayer.getXP(), gameLayer.getYP() - 2, gameLayer.getX2(), gameLayer.getY2() + 2, point.getX(), point.getY())
                            if lastMotionGestureInput == @touchMotionGestureFactory.PRESSED
                                return self.process()
                            elsif lastMotionGestureInput == @touchMotionGestureFactory.RELEASED
                                self.processReleased()
                            end
                        else
                            self.processReleased()
                        end
                        index += 1
                    end
                    return false
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processReleased) do ||
                    self.class.superclass.java_super_method(:processReleasedStats, 0).bind(self).call()
                    if @currentRunnable != ::Org::Allbinary::ThreadPackage::NullRunnable.getInstance()
                        @currentRunnable = ::Org::Allbinary::ThreadPackage::NullRunnable.getInstance()
                        @gameGlobals.nodeArray[@gameGlobals.NODE_19810].processReleased()
                    else
                    end
                    return true
                end
                java_overload :processReleased, 0
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        return self.process()
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_19791).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return true
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(19791)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19791] != nil
                raise RuntimeError.new("19791")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19791] = _NODE_19791
            @gdNodes.runnableList.add(@gameGlobals.nodeArray[@gameGlobals.NODE_19791])
            _NODE_19815 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @groupLayerManagerListener = ::Org::Allbinary::Game::Layer::Identification::GroupLayerManagerListener.getInstance()
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_19815 = "Condition nodeId=N85351 - 19815 type=NbObjet parameters=Bullet,&lt;,1,"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    result = self.processC()
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return result
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        return self.process()
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_19815).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return true
                end
                java_overload :processGD, 1
                

                # throws Exception
                define_method(:processC) do ||
                    size = @groupLayerManagerListener.getGroupSize(@globals.BulletGroupInterface)
                    if size &lt; 1
                        return true
                    else
                        return false
                    end
                end
                java_overload :processC, 0
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(19815)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19815] != nil
                raise RuntimeError.new("19815")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19815] = _NODE_19815
            _NODE_19911 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_19911 = "Condition nodeId=N85447 - 19911 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnleft_key),"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    @logUtil.putF(@CONDITION_AS_STRING_19911, self, @commonStrings.PROCESS)
                    @globals.inputProcessorArray[::Javax::Microedition::Lcdui::Canvas::LEFT] = Class.new(::Org::Allbinary::Game::Input::GDRGameInputProcessor.is_a?(Class) ? ::Org::Allbinary::Game::Input::GDRGameInputProcessor : Object) do
                        include(::Org::Allbinary::Game::Input::GDRGameInputProcessor) unless ::Org::Allbinary::Game::Input::GDRGameInputProcessor.is_a?(Class)
                        define_method(:initialize) do |*java_arguments|
                            super(*java_arguments)
                            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                            @gameGlobals = GDGameGlobals.getInstance()
                            @globals = GD0SpecialAnimationGlobals.getInstance()
                            @hasPressed = false
                        end
                        

                        # throws Exception
                        define_method(:processEvent) do |allbinaryLayerManager, gameKeyEvent|
                            @releasedGameInputProcessor.processEvent(allbinaryLayerManager, gameKeyEvent)
                            @gameGlobals.nodeArray[@gameGlobals.NODE_19925].process()
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>                        end
                        java_overload :processEvent, 2
                        

                        # throws Exception
                        define_method(:processReleasedEvent) do |allbinaryLayerManager, gameKeyEvent|
                            @gameGlobals.nodeArray[@gameGlobals.NODE_19925].processReleased()
                            @releasedGameInputProcessor.processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
                        end
                        java_overload :processReleasedEvent, 2
                    end.new()
                    size = ::Org::Allbinary::Game::Input::InputFactory.getInstance().MAX
                    index = 0
                    loop do
                        break unless index &lt; size
                        if index != ::Javax::Microedition::Lcdui::Canvas::LEFT
                            @globals.unmappedInputProcessorArray[index] = Class.new(::Org::Allbinary::Game::Input::GameInputProcessor.is_a?(Class) ? ::Org::Allbinary::Game::Input::GameInputProcessor : Object) do
                                include(::Org::Allbinary::Game::Input::GameInputProcessor) unless ::Org::Allbinary::Game::Input::GameInputProcessor.is_a?(Class)
                                define_method(:initialize) do |*java_arguments|
                                    super(*java_arguments)
                                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                                    @gameGlobals = GDGameGlobals.getInstance()
                                    @hasPressed = false
                                end
                                

                                # throws Exception
                                define_method(:processEvent) do |allbinaryLayerManager, gameKeyEvent|
                                end
                                java_overload :processEvent, 2
                                

                                # throws Exception
                                define_method(:processReleasedEvent) do |allbinaryLayerManager, gameKeyEvent|
                                end
                                java_overload :processReleasedEvent, 2
                                

                                # throws Exception
                                define_method(:process) do |allbinaryLayerManager, keyAsInteger|
                                end
                                java_overload :process, 2
                                

                                # throws Exception
                                define_method(:processReleased) do |allbinaryLayerManager, keyAsInteger|
                                end
                                java_overload :processReleased, 2
                            end.new()
                        end
                        index += 1
                    end
                    @gameGlobals.nodeArray[@gameGlobals.NODE_19911] = ::Org::Allbinary::Game::Layout::GDNode.new(19911)
                    return true
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        return self.process()
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_19911).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return true
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(19911)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19911] != nil
                raise RuntimeError.new("19911")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19911] = _NODE_19911
            _NODE_19930 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_19930 = "Condition nodeId=N85466 - 19930 type=PosX parameters=Ship,&amp;gt;,50,"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    size = @globals.ShipGDGameLayerList.size()
                    _ShipGDGameLayer = nil
                    _Ship = nil
                    index = 0
                    while index &lt; size
                        _ShipGDGameLayer = @globals.ShipGDGameLayerList.get(index)
                        _Ship = _ShipGDGameLayer.gdObject
                        if _ShipGDGameLayer.getXP() &gt; 50
                            return true
                        end
                        index += 1
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return false
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        if true
                            raise RuntimeError.new()
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_19930).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return false
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(19930)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19930] != nil
                raise RuntimeError.new("19930")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19930] = _NODE_19930
            _NODE_19973 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_19973 = "Condition nodeId=N85509 - 19973 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnright_key),"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    @logUtil.putF(@CONDITION_AS_STRING_19973, self, @commonStrings.PROCESS)
                    @globals.inputProcessorArray[::Javax::Microedition::Lcdui::Canvas::RIGHT] = Class.new(::Org::Allbinary::Game::Input::GDRGameInputProcessor.is_a?(Class) ? ::Org::Allbinary::Game::Input::GDRGameInputProcessor : Object) do
                        include(::Org::Allbinary::Game::Input::GDRGameInputProcessor) unless ::Org::Allbinary::Game::Input::GDRGameInputProcessor.is_a?(Class)
                        define_method(:initialize) do |*java_arguments|
                            super(*java_arguments)
                            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                            @gameGlobals = GDGameGlobals.getInstance()
                            @globals = GD0SpecialAnimationGlobals.getInstance()
                            @hasPressed = false
                        end
                        

                        # throws Exception
                        define_method(:processEvent) do |allbinaryLayerManager, gameKeyEvent|
                            @releasedGameInputProcessor.processEvent(allbinaryLayerManager, gameKeyEvent)
                            @gameGlobals.nodeArray[@gameGlobals.NODE_19987].process()
                        end
                        java_overload :processEvent, 2
                        

                        # throws Exception
                        define_method(:processReleasedEvent) do |allbinaryLayerManager, gameKeyEvent|
                            @gameGlobals.nodeArray[@gameGlobals.NODE_19987].processReleased()
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>                            @releasedGameInputProcessor.processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
                        end
                        java_overload :processReleasedEvent, 2
                    end.new()
                    size = ::Org::Allbinary::Game::Input::InputFactory.getInstance().MAX
                    index = 0
                    loop do
                        break unless index &lt; size
                        if index != ::Javax::Microedition::Lcdui::Canvas::RIGHT
                            @globals.unmappedInputProcessorArray[index] = Class.new(::Org::Allbinary::Game::Input::GameInputProcessor.is_a?(Class) ? ::Org::Allbinary::Game::Input::GameInputProcessor : Object) do
                                include(::Org::Allbinary::Game::Input::GameInputProcessor) unless ::Org::Allbinary::Game::Input::GameInputProcessor.is_a?(Class)
                                define_method(:initialize) do |*java_arguments|
                                    super(*java_arguments)
                                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                                    @gameGlobals = GDGameGlobals.getInstance()
                                    @hasPressed = false
                                end
                                

                                # throws Exception
                                define_method(:processEvent) do |allbinaryLayerManager, gameKeyEvent|
                                end
                                java_overload :processEvent, 2
                                

                                # throws Exception
                                define_method(:processReleasedEvent) do |allbinaryLayerManager, gameKeyEvent|
                                end
                                java_overload :processReleasedEvent, 2
                                

                                # throws Exception
                                define_method(:process) do |allbinaryLayerManager, keyAsInteger|
                                end
                                java_overload :process, 2
                                

                                # throws Exception
                                define_method(:processReleased) do |allbinaryLayerManager, keyAsInteger|
                                end
                                java_overload :processReleased, 2
                            end.new()
                        end
                        index += 1
                    end
                    @gameGlobals.nodeArray[@gameGlobals.NODE_19973] = ::Org::Allbinary::Game::Layout::GDNode.new(19973)
                    return true
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        return self.process()
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_19973).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return true
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(19973)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19973] != nil
                raise RuntimeError.new("19973")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19973] = _NODE_19973
            _NODE_19992 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_19992 = "Condition nodeId=N85528 - 19992 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth() - 50,"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    size = @globals.ShipGDGameLayerList.size()
                    _ShipGDGameLayer = nil
                    _Ship = nil
                    index = 0
                    while index &lt; size
                        _ShipGDGameLayer = @globals.ShipGDGameLayerList.get(index)
                        _Ship = _ShipGDGameLayer.gdObject
                        if _ShipGDGameLayer.getXP() &lt; @gdUtil.SceneWindowWidth() - 50
                            return true
                        end
                        index += 1
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return false
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        if true
                            raise RuntimeError.new()
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_19992).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return false
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(19992)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_19992] != nil
                raise RuntimeError.new("19992")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_19992] = _NODE_19992
            _NODE_20035 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_20035 = "Condition nodeId=N85571 - 20035 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_hold_num0_key),"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    @logUtil.putF(@CONDITION_AS_STRING_20035, self, @commonStrings.PROCESS)
                    @globals.inputProcessorArray[::Javax::Microedition::Lcdui::Canvas::KEY_NUM0] = Class.new(::Org::Allbinary::Game::Input::GDRGameInputProcessor.is_a?(Class) ? ::Org::Allbinary::Game::Input::GDRGameInputProcessor : Object) do
                        include(::Org::Allbinary::Game::Input::GDRGameInputProcessor) unless ::Org::Allbinary::Game::Input::GDRGameInputProcessor.is_a?(Class)
                        define_method(:initialize) do |*java_arguments|
                            super(*java_arguments)
                            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                            @gameGlobals = GDGameGlobals.getInstance()
                            @globals = GD0SpecialAnimationGlobals.getInstance()
                            @hasPressed = false
                        end
                        

                        # throws Exception
                        define_method(:processEvent) do |allbinaryLayerManager, gameKeyEvent|
                            @releasedGameInputProcessor.processEvent(allbinaryLayerManager, gameKeyEvent)
                            @gameGlobals.nodeArray[@gameGlobals.NODE_20049].process()
                        end
                        java_overload :processEvent, 2
                        

                        # throws Exception
                        define_method(:processReleasedEvent) do |allbinaryLayerManager, gameKeyEvent|
                            @gameGlobals.nodeArray[@gameGlobals.NODE_20049].processReleased()
                            @releasedGameInputProcessor.processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
                        end
                        java_overload :processReleasedEvent, 2
                    end.new()
                    size = ::Org::Allbinary::Game::Input::InputFactory.getInstance().MAX
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>                    index = 0
                    loop do
                        break unless index &lt; size
                        if index != ::Javax::Microedition::Lcdui::Canvas::KEY_NUM0
                            @globals.unmappedInputProcessorArray[index] = Class.new(::Org::Allbinary::Game::Input::GameInputProcessor.is_a?(Class) ? ::Org::Allbinary::Game::Input::GameInputProcessor : Object) do
                                include(::Org::Allbinary::Game::Input::GameInputProcessor) unless ::Org::Allbinary::Game::Input::GameInputProcessor.is_a?(Class)
                                define_method(:initialize) do |*java_arguments|
                                    super(*java_arguments)
                                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                                    @gameGlobals = GDGameGlobals.getInstance()
                                    @hasPressed = false
                                end
                                

                                # throws Exception
                                define_method(:processEvent) do |allbinaryLayerManager, gameKeyEvent|
                                end
                                java_overload :processEvent, 2
                                

                                # throws Exception
                                define_method(:processReleasedEvent) do |allbinaryLayerManager, gameKeyEvent|
                                end
                                java_overload :processReleasedEvent, 2
                                

                                # throws Exception
                                define_method(:process) do |allbinaryLayerManager, keyAsInteger|
                                end
                                java_overload :process, 2
                                

                                # throws Exception
                                define_method(:processReleased) do |allbinaryLayerManager, keyAsInteger|
                                end
                                java_overload :processReleased, 2
                            end.new()
                        end
                        index += 1
                    end
                    @gameGlobals.nodeArray[@gameGlobals.NODE_20035] = ::Org::Allbinary::Game::Layout::GDNode.new(20035)
                    return true
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        return self.process()
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_20035).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return true
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(20035)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20035] != nil
                raise RuntimeError.new("20035")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20035] = _NODE_20035
            _NODE_20054 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @groupLayerManagerListener = ::Org::Allbinary::Game::Layer::Identification::GroupLayerManagerListener.getInstance()
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_20054 = "Condition nodeId=N85590 - 20054 type=NbObjet parameters=Bullet,&lt;,1,"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    result = self.processC()
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return result
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        return self.process()
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_20054).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return true
                end
                java_overload :processGD, 1
                

                # throws Exception
                define_method(:processC) do ||
                    size = @groupLayerManagerListener.getGroupSize(@globals.BulletGroupInterface)
                    if size &lt; 1
                        return true
                    else
                        return false
                    end
                end
                java_overload :processC, 0
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(20054)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20054] != nil
                raise RuntimeError.new("20054")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20054] = _NODE_20054
            _NODE_20149 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_20149 = "Condition nodeId=N85685 - 20149 type=CollisionNP parameters=Bullet,Enemy,,,"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    result = false
                    gdGameLayerList2 = @globals.BulletGDGameLayerList
                    _EnemySize3 = @globals.EnemyGDGameLayerListOfList.size()
                    _EnemyIndex3 = 0
                    while _EnemyIndex3 &lt; _EnemySize3
                        gdGameLayerList = (@globals.EnemyGDGameLayerListOfList.get(_EnemyIndex3))
                        index2 = 0
                        while index2 &lt; gdGameLayerList2.size()
                            initialSize2 = gdGameLayerList2.size()
                            gameLayer2 = gdGameLayerList2.get(index2)
                            index = 0
                            while index &lt; gdGameLayerList.size()
                                initialSize = gdGameLayerList.size()
                                gameLayer = gdGameLayerList.get(index)
                                if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)
                                    if gameLayer2.isDestroyed()
                                        @logUtil.putF((@CONDITION_AS_STRING_20149).java_text + " Collision not allowed is already destroyed", self, @commonStrings.PROCESS)
                                        return result
                                    end
                                    @gameGlobals.tempGameLayerArray[0] = gameLayer2
                                    @gameGlobals.tempGameLayerArray[1] = gameLayer
                                    @gameGlobals.tempGameLayerArray[9] = gameLayer2
                                    @gameGlobals.tempGameLayerArray[25] = gameLayer
                                    result = true
                                end
                                if initialSize &gt; gdGameLayerList.size()
                                    index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                                end
                                index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                            end
                            if initialSize2 &gt; gdGameLayerList2.size()
                                index2 = ((((index2 - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                            end
                            index2 = ((((index2 + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                        end
                        _EnemyIndex3 += 1
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>                    return result
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processIndex) do |index3|
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    result = false
                    gdGameLayerList2 = @globals.BulletGDGameLayerList
                    _EnemySize3 = @globals.EnemyGDGameLayerListOfList.size()
                    _EnemyIndex3 = 0
                    while _EnemyIndex3 &lt; _EnemySize3
                        gdGameLayerList = (@globals.EnemyGDGameLayerListOfList.get(_EnemyIndex3))
                        gameLayer2 = gdGameLayerList2.get(index3)
                        index = 0
                        while index &lt; gdGameLayerList.size()
                            initialSize = gdGameLayerList.size()
                            gameLayer = gdGameLayerList.get(index)
                            if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)
                                if gameLayer2.isDestroyed()
                                    @logUtil.putF((@CONDITION_AS_STRING_20149).java_text + " Collision not allowed is already destroyed", self, @commonStrings.PROCESS)
                                    return result
                                end
                                @gameGlobals.tempGameLayerArray[0] = gameLayer2
                                @gameGlobals.tempGameLayerArray[1] = gameLayer
                                @gameGlobals.tempGameLayerArray[9] = gameLayer2
                                @gameGlobals.tempGameLayerArray[25] = gameLayer
                                result = true
                            end
                            if initialSize &gt; gdGameLayerList.size()
                                index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                            end
                            index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                        end
                        _EnemyIndex3 += 1
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return result
                end
                java_overload :processIndex, 1
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    result = false
                    begin
                        _BulletGDGameLayerList = @globals.BulletGDGameLayerList
                        if _BulletGDGameLayerList.size() == 0
                            return false
                        end
                        _BulletGDGameLayer = _BulletGDGameLayerList.get(0)
                        _Bullet = _BulletGDGameLayer.gdObject
                        sizeG25 = @globals.EnemyGDGameLayerListOfList.size()
                        indexG25 = 0
                        while indexG25 &lt; sizeG25
                            _EnemyGDGameLayerList25 = @globals.EnemyGDGameLayerListOfList.get(indexG25)
                            if _EnemyGDGameLayerList25.size() == 0
                                return false
                            end
                            _EnemyGDGameLayer25 = _EnemyGDGameLayerList25.get(0)
                            _Enemy25 = _EnemyGDGameLayer25.gdObject
                            if _EnemyGDGameLayer25.getCollidableInferface().isCollision(_EnemyGDGameLayer25, _BulletGDGameLayer)
                                if _EnemyGDGameLayer25.isDestroyed()
                                    @logUtil.putF((@CONDITION_AS_STRING_20149).java_text + " GD Collision not allowed is already destroyed", self, @commonStrings.PROCESS)
                                    return result
                                end
                                gameLayerArray[9] = _BulletGDGameLayer
                                gameLayerArray[25] = _EnemyGDGameLayer25
                                result = true
                            end
                            indexG25 += 1
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_20149).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return result
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(20149)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20149] != nil
                raise RuntimeError.new("20149")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20149] = _NODE_20149
            _NODE_20263 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_20263 = "Condition nodeId=N85799 - 20263 type=CollisionNP parameters=Bullet,Bomb,,,"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    result = false
                    gdGameLayerList2 = @globals.BulletGDGameLayerList
                    gdGameLayerList = @globals.BombGDGameLayerList
                    index2 = 0
                    while index2 &lt; gdGameLayerList2.size()
                        initialSize2 = gdGameLayerList2.size()
                        gameLayer2 = gdGameLayerList2.get(index2)
                        index = 0
                        while index &lt; gdGameLayerList.size()
                            initialSize = gdGameLayerList.size()
                            gameLayer = gdGameLayerList.get(index)
                            if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)
                                if gameLayer2.isDestroyed()
                                    @logUtil.putF((@CONDITION_AS_STRING_20263).java_text + " Collision not allowed is already destroyed", self, @commonStrings.PROCESS)
                                    return result
                                end
                                @gameGlobals.tempGameLayerArray[0] = gameLayer2
                                @gameGlobals.tempGameLayerArray[1] = gameLayer
                                @gameGlobals.tempGameLayerArray[9] = gameLayer2
                                @gameGlobals.tempGameLayerArray[41] = gameLayer
                                result = true
                            end
                            if initialSize &gt; gdGameLayerList.size()
                                index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                            end
                            index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                        end
                        if initialSize2 &gt; gdGameLayerList2.size()
                            index2 = ((((index2 - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                        end
                        index2 = ((((index2 + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return result
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processIndex) do |index3|
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    result = false
                    gdGameLayerList2 = @globals.BulletGDGameLayerList
                    gdGameLayerList = @globals.BombGDGameLayerList
                    gameLayer2 = gdGameLayerList2.get(index3)
                    index = 0
                    while index &lt; gdGameLayerList.size()
                        initialSize = gdGameLayerList.size()
                        gameLayer = gdGameLayerList.get(index)
                        if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)
                            if gameLayer2.isDestroyed()
                                @logUtil.putF((@CONDITION_AS_STRING_20263).java_text + " Collision not allowed is already destroyed", self, @commonStrings.PROCESS)
                                return result
                            end
                            @gameGlobals.tempGameLayerArray[0] = gameLayer2
                            @gameGlobals.tempGameLayerArray[1] = gameLayer
                            @gameGlobals.tempGameLayerArray[9] = gameLayer2
                            @gameGlobals.tempGameLayerArray[41] = gameLayer
                            result = true
                        end
                        if initialSize &gt; gdGameLayerList.size()
                            index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                        end
                        index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return result
                end
                java_overload :processIndex, 1
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    result = false
                    begin
                        _BulletGDGameLayerList = @globals.BulletGDGameLayerList
                        if _BulletGDGameLayerList.size() == 0
                            return false
                        end
                        _BulletGDGameLayer = _BulletGDGameLayerList.get(0)
                        _Bullet = _BulletGDGameLayer.gdObject
                        _BombGDGameLayerList = @globals.BombGDGameLayerList
                        if _BombGDGameLayerList.size() == 0
                            return false
                        end
                        _BombGDGameLayer25 = _BombGDGameLayerList.get(0)
                        _Bomb25 = _BombGDGameLayer25.gdObject
                        if _BombGDGameLayer25.getCollidableInferface().isCollision(_BombGDGameLayer25, _BulletGDGameLayer)
                            if _BombGDGameLayer25.isDestroyed()
                                @logUtil.putF((@CONDITION_AS_STRING_20263).java_text + " GD Collision not allowed is already destroyed", self, @commonStrings.PROCESS)
                                return result
                            end
                            gameLayerArray[9] = _BulletGDGameLayer
                            gameLayerArray[41] = _BombGDGameLayer25
                            result = true
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_20263).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return result
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(20263)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20263] != nil
                raise RuntimeError.new("20263")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20263] = _NODE_20263
            _NODE_20359 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_20359 = "Condition nodeId=N85895 - 20359 type=CollisionNP parameters=Bullet,Base,,,"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    result = false
                    gdGameLayerList2 = @globals.BulletGDGameLayerList
                    gdGameLayerList = @globals.BaseGDGameLayerList
                    index2 = 0
                    while index2 &lt; gdGameLayerList2.size()
                        initialSize2 = gdGameLayerList2.size()
                        gameLayer2 = gdGameLayerList2.get(index2)
                        index = 0
                        while index &lt; gdGameLayerList.size()
                            initialSize = gdGameLayerList.size()
                            gameLayer = gdGameLayerList.get(index)
                            if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)
                                if gameLayer2.isDestroyed()
                                    @logUtil.putF((@CONDITION_AS_STRING_20359).java_text + " Collision not allowed is already destroyed", self, @commonStrings.PROCESS)
                                    return result
                                end
                                @gameGlobals.tempGameLayerArray[0] = gameLayer2
                                @gameGlobals.tempGameLayerArray[1] = gameLayer
                                @gameGlobals.tempGameLayerArray[9] = gameLayer2
                                @gameGlobals.tempGameLayerArray[44] = gameLayer
                                result = true
                            end
                            if initialSize &gt; gdGameLayerList.size()
                                index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                            end
                            index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                        end
                        if initialSize2 &gt; gdGameLayerList2.size()
                            index2 = ((((index2 - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                        end
                        index2 = ((((index2 + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return result
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processIndex) do |index3|
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    result = false
                    gdGameLayerList2 = @globals.BulletGDGameLayerList
                    gdGameLayerList = @globals.BaseGDGameLayerList
                    gameLayer2 = gdGameLayerList2.get(index3)
                    index = 0
                    while index &lt; gdGameLayerList.size()
                        initialSize = gdGameLayerList.size()
                        gameLayer = gdGameLayerList.get(index)
                        if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)
                            if gameLayer2.isDestroyed()
                                @logUtil.putF((@CONDITION_AS_STRING_20359).java_text + " Collision not allowed is already destroyed", self, @commonStrings.PROCESS)
                                return result
                            end
                            @gameGlobals.tempGameLayerArray[0] = gameLayer2
                            @gameGlobals.tempGameLayerArray[1] = gameLayer
                            @gameGlobals.tempGameLayerArray[9] = gameLayer2
                            @gameGlobals.tempGameLayerArray[44] = gameLayer
                            result = true
                        end
                        if initialSize &gt; gdGameLayerList.size()
                            index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                        end
                        index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return result
                end
                java_overload :processIndex, 1
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    result = false
                    begin
                        _BulletGDGameLayerList = @globals.BulletGDGameLayerList
                        if _BulletGDGameLayerList.size() == 0
                            return false
                        end
                        _BulletGDGameLayer = _BulletGDGameLayerList.get(0)
                        _Bullet = _BulletGDGameLayer.gdObject
                        _BaseGDGameLayerList = @globals.BaseGDGameLayerList
                        if _BaseGDGameLayerList.size() == 0
                            return false
                        end
                        _BaseGDGameLayer25 = _BaseGDGameLayerList.get(0)
                        _Base25 = _BaseGDGameLayer25.gdObject
                        if _BaseGDGameLayer25.getCollidableInferface().isCollision(_BaseGDGameLayer25, _BulletGDGameLayer)
                            if _BaseGDGameLayer25.isDestroyed()
                                @logUtil.putF((@CONDITION_AS_STRING_20359).java_text + " GD Collision not allowed is already destroyed", self, @commonStrings.PROCESS)
                                return result
                            end
                            gameLayerArray[9] = _BulletGDGameLayer
                            gameLayerArray[44] = _BaseGDGameLayer25
                            result = true
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_20359).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return result
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(20359)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20359] != nil
                raise RuntimeError.new("20359")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20359] = _NODE_20359
            _NODE_20460 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_20460 = "Condition nodeId=N85996 - 20460 type=PosY parameters=Bullet,&lt;,-Bullet.Height(null),"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return false
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        _BulletGDGameLayer = gameLayerArray[9]
                        _Bullet = _BulletGDGameLayer.gdObject
                        if _BulletGDGameLayer.getYP() &lt; -_Bullet.Height(nil)
                            return true
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_20460).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return false
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(20460)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20460] != nil
                raise RuntimeError.new("20460")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20460] = _NODE_20460
            _NODE_20548 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_20548 = "Condition nodeId=N86084 - 20548 type=PosY parameters=Bomb,&amp;gt;,this.gdUtil.SceneWindowHeight(),"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return false
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        _BombGDGameLayer = gameLayerArray[16]
                        _Bomb = _BombGDGameLayer.gdObject
                        if _BombGDGameLayer.getYP() &gt; @gdUtil.SceneWindowHeight()
                            return true
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_20548).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return false
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(20548)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20548] != nil
                raise RuntimeError.new("20548")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20548] = _NODE_20548
            _NODE_20608 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_20608 = "Condition nodeId=N86144 - 20608 type=CollisionNP parameters=Bomb,Base,,,"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    result = false
                    gdGameLayerList2 = @globals.BombGDGameLayerList
                    gdGameLayerList = @globals.BaseGDGameLayerList
                    index2 = 0
                    while index2 &lt; gdGameLayerList2.size()
                        initialSize2 = gdGameLayerList2.size()
                        gameLayer2 = gdGameLayerList2.get(index2)
                        index = 0
                        while index &lt; gdGameLayerList.size()
                            initialSize = gdGameLayerList.size()
                            gameLayer = gdGameLayerList.get(index)
                            if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)
                                if gameLayer2.isDestroyed()
                                    @logUtil.putF((@CONDITION_AS_STRING_20608).java_text + " Collision not allowed is already destroyed", self, @commonStrings.PROCESS)
                                    return result
                                end
                                @gameGlobals.tempGameLayerArray[0] = gameLayer2
                                @gameGlobals.tempGameLayerArray[1] = gameLayer
                                @gameGlobals.tempGameLayerArray[16] = gameLayer2
                                @gameGlobals.tempGameLayerArray[44] = gameLayer
                                result = true
                            end
                            if initialSize &gt; gdGameLayerList.size()
                                index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                            end
                            index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                        end
                        if initialSize2 &gt; gdGameLayerList2.size()
                            index2 = ((((index2 - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                        end
                        index2 = ((((index2 + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return result
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processIndex) do |index3|
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    result = false
                    gdGameLayerList2 = @globals.BombGDGameLayerList
                    gdGameLayerList = @globals.BaseGDGameLayerList
                    gameLayer2 = gdGameLayerList2.get(index3)
                    index = 0
                    while index &lt; gdGameLayerList.size()
                        initialSize = gdGameLayerList.size()
                        gameLayer = gdGameLayerList.get(index)
                        if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)
                            if gameLayer2.isDestroyed()
                                @logUtil.putF((@CONDITION_AS_STRING_20608).java_text + " Collision not allowed is already destroyed", self, @commonStrings.PROCESS)
                                return result
                            end
                            @gameGlobals.tempGameLayerArray[0] = gameLayer2
                            @gameGlobals.tempGameLayerArray[1] = gameLayer
                            @gameGlobals.tempGameLayerArray[16] = gameLayer2
                            @gameGlobals.tempGameLayerArray[44] = gameLayer
                            result = true
                        end
                        if initialSize &gt; gdGameLayerList.size()
                            index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                        end
                        index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>                    return result
                end
                java_overload :processIndex, 1
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    result = false
                    begin
                        _BombGDGameLayerList = @globals.BombGDGameLayerList
                        if _BombGDGameLayerList.size() == 0
                            return false
                        end
                        _BombGDGameLayer = _BombGDGameLayerList.get(0)
                        _Bomb = _BombGDGameLayer.gdObject
                        _BaseGDGameLayerList = @globals.BaseGDGameLayerList
                        if _BaseGDGameLayerList.size() == 0
                            return false
                        end
                        _BaseGDGameLayer25 = _BaseGDGameLayerList.get(0)
                        _Base25 = _BaseGDGameLayer25.gdObject
                        if _BaseGDGameLayer25.getCollidableInferface().isCollision(_BaseGDGameLayer25, _BombGDGameLayer)
                            if _BaseGDGameLayer25.isDestroyed()
                                @logUtil.putF((@CONDITION_AS_STRING_20608).java_text + " GD Collision not allowed is already destroyed", self, @commonStrings.PROCESS)
                                return result
                            end
                            gameLayerArray[16] = _BombGDGameLayer
                            gameLayerArray[44] = _BaseGDGameLayer25
                            result = true
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_20608).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return result
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(20608)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20608] != nil
                raise RuntimeError.new("20608")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20608] = _NODE_20608
            _NODE_20727 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gameTickTimeDelayHelper = ::Org::Allbinary::TimePackage::GameTickTimeDelayHelperFactory.getInstance()
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @resources = GD0SpecialAnimationGDResources.getInstance()
                    @EVENT_AS_STRING_20722 = "Event - nodeId=N86258 - 20722 position=29 type=BuiltinCommonInstructions::Standard disable="
                    @CONDITION_AS_STRING_20727 = "Condition nodeId=N86263 - 20727 type=Timer parameters=,15,UFOTimer,"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    @globals.UFOTimerTimeDelayHelper.delay = (1000 * 15)
                    if @globals.UFOTimerTimeDelayHelper.isTime(@gameTickTimeDelayHelper.startTime)
                        return true
                    else
                        return false
                    end
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        return self.process()
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_20727).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return true
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(20727)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20727] != nil
                raise RuntimeError.new("20727")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20727] = _NODE_20727
            _NODE_20749 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @groupLayerManagerListener = ::Org::Allbinary::Game::Layer::Identification::GroupLayerManagerListener.getInstance()
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_20749 = "Condition nodeId=N86285 - 20749 type=NbObjet parameters=UFO,&lt;,1,"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    result = self.processC()
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return result
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        return self.process()
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_20749).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return true
                end
                java_overload :processGD, 1
                

                # throws Exception
                define_method(:processC) do ||
                    size = @groupLayerManagerListener.getGroupSize(@globals.UFOGroupInterface)
                    if size &lt; 1
                        return true
                    else
                        return false
                    end
                end
                java_overload :processC, 0
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(20749)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20749] != nil
                raise RuntimeError.new("20749")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20749] = _NODE_20749
            _NODE_20833 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @CONDITION_AS_STRING_20833 = "Condition nodeId=N86369 - 20833 type=SoundStopped parameters=,5,"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    return true
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        return self.process()
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_20833).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return true
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(20833)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20833] != nil
                raise RuntimeError.new("20833")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20833] = _NODE_20833
            _NODE_20882 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_20882 = "Condition nodeId=N86418 - 20882 type=CollisionNP parameters=UFO,Bullet,,,"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    result = false
                    gdGameLayerList2 = @globals.UFOGDGameLayerList
                    gdGameLayerList = @globals.BulletGDGameLayerList
                    index2 = 0
                    while index2 &lt; gdGameLayerList2.size()
                        initialSize2 = gdGameLayerList2.size()
                        gameLayer2 = gdGameLayerList2.get(index2)
                        index = 0
                        while index &lt; gdGameLayerList.size()
                            initialSize = gdGameLayerList.size()
                            gameLayer = gdGameLayerList.get(index)
                            if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)
                                if gameLayer2.isDestroyed()
                                    @logUtil.putF((@CONDITION_AS_STRING_20882).java_text + " Collision not allowed is already destroyed", self, @commonStrings.PROCESS)
                                    return result
                                end
                                @gameGlobals.tempGameLayerArray[0] = gameLayer2
                                @gameGlobals.tempGameLayerArray[1] = gameLayer
                                @gameGlobals.tempGameLayerArray[15] = gameLayer2
                                @gameGlobals.tempGameLayerArray[34] = gameLayer
                                result = true
                            end
                            if initialSize &gt; gdGameLayerList.size()
                                index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                            end
                            index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                        end
                        if initialSize2 &gt; gdGameLayerList2.size()
                            index2 = ((((index2 - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                        end
                        index2 = ((((index2 + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return result
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processIndex) do |index3|
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    result = false
                    gdGameLayerList2 = @globals.UFOGDGameLayerList
                    gdGameLayerList = @globals.BulletGDGameLayerList
                    gameLayer2 = gdGameLayerList2.get(index3)
                    index = 0
                    while index &lt; gdGameLayerList.size()
                        initialSize = gdGameLayerList.size()
                        gameLayer = gdGameLayerList.get(index)
                        if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)
                            if gameLayer2.isDestroyed()
                                @logUtil.putF((@CONDITION_AS_STRING_20882).java_text + " Collision not allowed is already destroyed", self, @commonStrings.PROCESS)
                                return result
                            end
                            @gameGlobals.tempGameLayerArray[0] = gameLayer2
                            @gameGlobals.tempGameLayerArray[1] = gameLayer
                            @gameGlobals.tempGameLayerArray[15] = gameLayer2
                            @gameGlobals.tempGameLayerArray[34] = gameLayer
                            result = true
                        end
                        if initialSize &gt; gdGameLayerList.size()
                            index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                        end
                        index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return result
                end
                java_overload :processIndex, 1
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    result = false
                    begin
                        _BulletGDGameLayerList = @globals.BulletGDGameLayerList
                        if _BulletGDGameLayerList.size() == 0
                            return false
                        end
                        _BulletGDGameLayer25 = _BulletGDGameLayerList.get(0)
                        _Bullet25 = _BulletGDGameLayer25.gdObject
                        _UFOGDGameLayerList = @globals.UFOGDGameLayerList
                        if _UFOGDGameLayerList.size() == 0
                            return false
                        end
                        _UFOGDGameLayer = _UFOGDGameLayerList.get(0)
                        _UFO = _UFOGDGameLayer.gdObject
                        if _BulletGDGameLayer25.getCollidableInferface().isCollision(_BulletGDGameLayer25, _UFOGDGameLayer)
                            if _BulletGDGameLayer25.isDestroyed()
                                @logUtil.putF((@CONDITION_AS_STRING_20882).java_text + " GD Collision not allowed is already destroyed", self, @commonStrings.PROCESS)
                                return result
                            end
                            gameLayerArray[15] = _UFOGDGameLayer
                            gameLayerArray[34] = _BulletGDGameLayer25
                            result = true
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_20882).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return result
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(20882)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_20882] != nil
                raise RuntimeError.new("20882")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_20882] = _NODE_20882
            _NODE_21019 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @groupLayerManagerListener = ::Org::Allbinary::Game::Layer::Identification::GroupLayerManagerListener.getInstance()
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_21019 = "Condition nodeId=N86555 - 21019 type=NbObjet parameters=Enemy,=,0,"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    result = self.processC()
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return result
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        return self.process()
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_21019).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return true
                end
                java_overload :processGD, 1
                

                # throws Exception
                define_method(:processC) do ||
                    size = @groupLayerManagerListener.getGroupSize(@globals.EnemyGroupInterface)
                    if size == 0
                        return true
                    else
                        return false
                    end
                end
                java_overload :processC, 0
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(21019)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_21019] != nil
                raise RuntimeError.new("21019")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_21019] = _NODE_21019
            _NODE_21177 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_21177 = "Condition nodeId=N86713 - 21177 type=BuiltinCommonInstructions::Or parameters="
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    result = false
                    if @gameGlobals.nodeArray[@gameGlobals.NODE_21179].process()
                        result = true
                    end
                    if result
                        self.processSub()
                        return result
                    end
                    if @gameGlobals.nodeArray[@gameGlobals.NODE_21198].process()
                        result = true
                    end
                    if result
                        self.processSub()
                        return result
                    end
                    return result
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    if @gameGlobals.nodeArray[@gameGlobals.NODE_21179].processMotion(motionGestureEvent, lastMotionGestureInput)
                        self.processMotionSub(motionGestureEvent, lastMotionGestureInput)
                        return true
                    end
                    if @gameGlobals.nodeArray[@gameGlobals.NODE_21198].processMotion(motionGestureEvent, lastMotionGestureInput)
                        self.processMotionSub(motionGestureEvent, lastMotionGestureInput)
                        return true
                    end
                    return false
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    if @gameGlobals.nodeArray[@gameGlobals.NODE_21179].processGD(gameLayerArray)
                        self.processArraySub(gameLayerArray)
                        return true
                    end
                    if @gameGlobals.nodeArray[@gameGlobals.NODE_21198].processGD(gameLayerArray)
                        self.processArraySub(gameLayerArray)
                        return true
                    end
                    return false
                end
                java_overload :processGD, 1
                

                # throws Exception
                define_method(:processSub) do ||
                    @gameGlobals.nodeArray[@gameGlobals.NODE_21224].process()
                end
                java_overload :processSub, 0
                

                # throws Exception
                define_method(:processMotionSub) do |motionGestureEvent, lastMotionGestureInput|
                    @gameGlobals.nodeArray[@gameGlobals.NODE_21224].processMotion(motionGestureEvent, lastMotionGestureInput)
                end
                java_overload :processMotionSub, 2
                

                # throws Exception
                define_method(:processArraySub) do |gameLayerArray|
                    @gameGlobals.nodeArray[@gameGlobals.NODE_21224].processGD(gameLayerArray)
                end
                java_overload :processArraySub, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(21177)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_21177] != nil
                raise RuntimeError.new("21177")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_21177] = _NODE_21177
            _NODE_21179 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_21179 = "Condition nodeId=N86715 - 21179 type=CollisionNP parameters=Ship,Enemy,,,"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    result = false
                    gdGameLayerList2 = @globals.ShipGDGameLayerList
                    _EnemySize3 = @globals.EnemyGDGameLayerListOfList.size()
                    _EnemyIndex3 = 0
                    while _EnemyIndex3 &lt; _EnemySize3
                        gdGameLayerList = (@globals.EnemyGDGameLayerListOfList.get(_EnemyIndex3))
                        index2 = 0
                        while index2 &lt; gdGameLayerList2.size()
                            initialSize2 = gdGameLayerList2.size()
                            gameLayer2 = gdGameLayerList2.get(index2)
                            index = 0
                            while index &lt; gdGameLayerList.size()
                                initialSize = gdGameLayerList.size()
                                gameLayer = gdGameLayerList.get(index)
                                if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)
                                    if gameLayer2.isDestroyed()
                                        @logUtil.putF((@CONDITION_AS_STRING_21179).java_text + " Collision not allowed is already destroyed", self, @commonStrings.PROCESS)
                                        return result
                                    end
                                    @gameGlobals.tempGameLayerArray[0] = gameLayer2
                                    @gameGlobals.tempGameLayerArray[1] = gameLayer
                                    @gameGlobals.tempGameLayerArray[7] = gameLayer2
                                    @gameGlobals.tempGameLayerArray[25] = gameLayer
                                    result = true
                                end
                                if initialSize &gt; gdGameLayerList.size()
                                    index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                                end
                                index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                            end
                            if initialSize2 &gt; gdGameLayerList2.size()
                                index2 = ((((index2 - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                            end
                            index2 = ((((index2 + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                        end
                        _EnemyIndex3 += 1
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return result
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processIndex) do |index3|
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    result = false
                    gdGameLayerList2 = @globals.ShipGDGameLayerList
                    _EnemySize3 = @globals.EnemyGDGameLayerListOfList.size()
                    _EnemyIndex3 = 0
                    while _EnemyIndex3 &lt; _EnemySize3
                        gdGameLayerList = (@globals.EnemyGDGameLayerListOfList.get(_EnemyIndex3))
                        gameLayer2 = gdGameLayerList2.get(index3)
                        index = 0
                        while index &lt; gdGameLayerList.size()
                            initialSize = gdGameLayerList.size()
                            gameLayer = gdGameLayerList.get(index)
                            if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>                                if gameLayer2.isDestroyed()
                                    @logUtil.putF((@CONDITION_AS_STRING_21179).java_text + " Collision not allowed is already destroyed", self, @commonStrings.PROCESS)
                                    return result
                                end
                                @gameGlobals.tempGameLayerArray[0] = gameLayer2
                                @gameGlobals.tempGameLayerArray[1] = gameLayer
                                @gameGlobals.tempGameLayerArray[7] = gameLayer2
                                @gameGlobals.tempGameLayerArray[25] = gameLayer
                                result = true
                            end
                            if initialSize &gt; gdGameLayerList.size()
                                index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                            end
                            index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                        end
                        _EnemyIndex3 += 1
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return result
                end
                java_overload :processIndex, 1
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    result = false
                    begin
                        _ShipGDGameLayerList = @globals.ShipGDGameLayerList
                        if _ShipGDGameLayerList.size() == 0
                            return false
                        end
                        _ShipGDGameLayer = _ShipGDGameLayerList.get(0)
                        _Ship = _ShipGDGameLayer.gdObject
                        sizeG25 = @globals.EnemyGDGameLayerListOfList.size()
                        indexG25 = 0
                        while indexG25 &lt; sizeG25
                            _EnemyGDGameLayerList25 = @globals.EnemyGDGameLayerListOfList.get(indexG25)
                            if _EnemyGDGameLayerList25.size() == 0
                                return false
                            end
                            _EnemyGDGameLayer25 = _EnemyGDGameLayerList25.get(0)
                            _Enemy25 = _EnemyGDGameLayer25.gdObject
                            if _EnemyGDGameLayer25.getCollidableInferface().isCollision(_EnemyGDGameLayer25, _ShipGDGameLayer)
                                if _EnemyGDGameLayer25.isDestroyed()
                                    @logUtil.putF((@CONDITION_AS_STRING_21179).java_text + " GD Collision not allowed is already destroyed", self, @commonStrings.PROCESS)
                                    return result
                                end
                                gameLayerArray[7] = _ShipGDGameLayer
                                gameLayerArray[25] = _EnemyGDGameLayer25
                                result = true
                            end
                            indexG25 += 1
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_21179).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return result
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(21179)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_21179] != nil
                raise RuntimeError.new("21179")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_21179] = _NODE_21179
            _NODE_21198 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD0SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_21198 = "Condition nodeId=N86734 - 21198 type=CollisionNP parameters=Ship,Bomb,,,"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    result = false
                    gdGameLayerList2 = @globals.ShipGDGameLayerList
                    gdGameLayerList = @globals.BombGDGameLayerList
                    index2 = 0
                    while index2 &lt; gdGameLayerList2.size()
                        initialSize2 = gdGameLayerList2.size()
                        gameLayer2 = gdGameLayerList2.get(index2)
                        index = 0
                        while index &lt; gdGameLayerList.size()
                            initialSize = gdGameLayerList.size()
                            gameLayer = gdGameLayerList.get(index)
                            if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)
                                if gameLayer2.isDestroyed()
                                    @logUtil.putF((@CONDITION_AS_STRING_21198).java_text + " Collision not allowed is already destroyed", self, @commonStrings.PROCESS)
                                    return result
                                end
                                @gameGlobals.tempGameLayerArray[0] = gameLayer2
                                @gameGlobals.tempGameLayerArray[1] = gameLayer
                                @gameGlobals.tempGameLayerArray[7] = gameLayer2
                                @gameGlobals.tempGameLayerArray[41] = gameLayer
                                result = true
                            end
                            if initialSize &gt; gdGameLayerList.size()
                                index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                            end
                            index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                        end
                        if initialSize2 &gt; gdGameLayerList2.size()
                            index2 = ((((index2 - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                        end
                        index2 = ((((index2 + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return result
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processIndex) do |index3|
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    result = false
                    gdGameLayerList2 = @globals.ShipGDGameLayerList
                    gdGameLayerList = @globals.BombGDGameLayerList
                    gameLayer2 = gdGameLayerList2.get(index3)
                    index = 0
                    while index &lt; gdGameLayerList.size()
                        initialSize = gdGameLayerList.size()
                        gameLayer = gdGameLayerList.get(index)
                        if gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)
                            if gameLayer2.isDestroyed()
                                @logUtil.putF((@CONDITION_AS_STRING_21198).java_text + " Collision not allowed is already destroyed", self, @commonStrings.PROCESS)
                                return result
                            end
                            @gameGlobals.tempGameLayerArray[0] = gameLayer2
                            @gameGlobals.tempGameLayerArray[1] = gameLayer
                            @gameGlobals.tempGameLayerArray[7] = gameLayer2
                            @gameGlobals.tempGameLayerArray[41] = gameLayer
                            result = true
                        end
                        if initialSize &gt; gdGameLayerList.size()
                            index = ((((index - 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                        end
                        index = ((((index + 1) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)
                    end
                    self.class.superclass.java_super_method(:processStatsE, 0).bind(self).call()
                    return result
                end
                java_overload :processIndex, 1
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    result = false
                    begin
                        _ShipGDGameLayerList = @globals.ShipGDGameLayerList
                        if _ShipGDGameLayerList.size() == 0
                            return false
                        end
                        _ShipGDGameLayer = _ShipGDGameLayerList.get(0)
                        _Ship = _ShipGDGameLayer.gdObject
                        _BombGDGameLayerList = @globals.BombGDGameLayerList
                        if _BombGDGameLayerList.size() == 0
                            return false
                        end
                        _BombGDGameLayer25 = _BombGDGameLayerList.get(0)
                        _Bomb25 = _BombGDGameLayer25.gdObject
                        if _BombGDGameLayer25.getCollidableInferface().isCollision(_BombGDGameLayer25, _ShipGDGameLayer)
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>                            if _BombGDGameLayer25.isDestroyed()
                                @logUtil.putF((@CONDITION_AS_STRING_21198).java_text + " GD Collision not allowed is already destroyed", self, @commonStrings.PROCESS)
                                return result
                            end
                            gameLayerArray[7] = _ShipGDGameLayer
                            gameLayerArray[41] = _BombGDGameLayer25
                            result = true
                        end
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_21198).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return result
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(21198)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_21198] != nil
                raise RuntimeError.new("21198")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_21198] = _NODE_21198
            @logUtil.putF(@commonStrings.END_, self, @commonStrings.CONSTRUCTOR)
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.CONSTRUCTOR, e)
        end
    end

    def self.instance()
        GD0SpecialAnimationConditionGDNodes.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD0SpecialAnimationConditionGDNodes.java_static_fields unless @java_static_fields_started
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
            GD0SpecialAnimationConditionGDNodes.java_static_fields
            return GD0SpecialAnimationConditionGDNodes.const_get(name, false) if GD0SpecialAnimationConditionGDNodes.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Canvas, "javax/microedition/lcdui/Canvas" unless const_defined?(:Canvas, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONArray, "org/json/me/JSONArray" unless const_defined?(:JSONArray, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Canvas; autoload :GameGlobalsFactory, "org/allbinary/canvas/GameGlobalsFactory" unless const_defined?(:GameGlobalsFactory, false); end; end; end
module ::Org; module Allbinary; module Game; module Displayable; module Canvas; autoload :AllBinaryGameCanvas, "org/allbinary/game/displayable/canvas/AllBinaryGameCanvas" unless const_defined?(:AllBinaryGameCanvas, false); end; end; end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDExtensionGDNodes, "org/allbinary/game/canvas/GDExtensionGDNodes" unless const_defined?(:GDExtensionGDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :Features, "org/allbinary/game/configuration/feature/Features" unless const_defined?(:Features, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :JSONPersistance, "org/allbinary/game/configuration/persistance/JSONPersistance" unless const_defined?(:JSONPersistance, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :GDRGameInputProcessor, "org/allbinary/game/input/GDRGameInputProcessor" unless const_defined?(:GDRGameInputProcessor, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Score; autoload :HighScore, "org/allbinary/game/score/HighScore" unless const_defined?(:HighScore, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Score; autoload :HighScores, "org/allbinary/game/score/HighScores" unless const_defined?(:HighScores, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :GameInputProcessor, "org/allbinary/game/input/GameInputProcessor" unless const_defined?(:GameInputProcessor, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :InputFactory, "org/allbinary/game/input/InputFactory" unless const_defined?(:InputFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; module Event; autoload :GameKeyEvent, "org/allbinary/game/input/event/GameKeyEvent" unless const_defined?(:GameKeyEvent, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDCustomGameLayer, "org/allbinary/game/layer/GDCustomGameLayer" unless const_defined?(:GDCustomGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayerFactory, "org/allbinary/game/layer/GDGameLayerFactory" unless const_defined?(:GDGameLayerFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNode, "org/allbinary/game/layout/GDNode" unless const_defined?(:GDNode, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNodes, "org/allbinary/game/layout/GDNodes" unless const_defined?(:GDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNodeUtil, "org/allbinary/game/layout/GDNodeUtil" unless const_defined?(:GDNodeUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :TempGameLayerUtil, "org/allbinary/game/layer/special/TempGameLayerUtil" unless const_defined?(:TempGameLayerUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :BaseGDNodeStats, "org/allbinary/game/layout/BaseGDNodeStats" unless const_defined?(:BaseGDNodeStats, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNodeStatsFactory, "org/allbinary/game/layout/GDNodeStatsFactory" unless const_defined?(:GDNodeStatsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :CollidableCompositeLayer, "org/allbinary/game/layer/CollidableCompositeLayer" unless const_defined?(:CollidableCompositeLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Identification; autoload :GroupLayerManagerListener, "org/allbinary/game/layer/identification/GroupLayerManagerListener" unless const_defined?(:GroupLayerManagerListener, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObjectStrings, "org/allbinary/game/layout/GDObjectStrings" unless const_defined?(:GDObjectStrings, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Rand; autoload :MyRandomFactory, "org/allbinary/game/rand/MyRandomFactory" unless const_defined?(:MyRandomFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; module Screen; autoload :DisplayPointScalar, "org/allbinary/graphics/displayable/screen/DisplayPointScalar" unless const_defined?(:DisplayPointScalar, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :MotionGestureInput, "org/allbinary/input/motion/gesture/MotionGestureInput" unless const_defined?(:MotionGestureInput, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :TouchMotionGestureFactory, "org/allbinary/input/motion/gesture/TouchMotionGestureFactory" unless const_defined?(:TouchMotionGestureFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :MotionGestureEvent, "org/allbinary/input/motion/gesture/observer/MotionGestureEvent" unless const_defined?(:MotionGestureEvent, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Layer; autoload :AllBinaryLayerManager, "org/allbinary/layer/AllBinaryLayerManager" unless const_defined?(:AllBinaryLayerManager, false); end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Button; autoload :TouchScreenFactory, "org/allbinary/input/motion/button/TouchScreenFactory" unless const_defined?(:TouchScreenFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module MathPackage; autoload :LayerDistanceUtil, "org/allbinary/math/LayerDistanceUtil" unless const_defined?(:LayerDistanceUtil, false); end; end; end
module ::Org; module Allbinary; module MathPackage; autoload :RectangleCollisionUtil, "org/allbinary/math/RectangleCollisionUtil" unless const_defined?(:RectangleCollisionUtil, false); end; end; end
module ::Org; module Allbinary; module ThreadPackage; autoload :NullRunnable, "org/allbinary/thread/NullRunnable" unless const_defined?(:NullRunnable, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :GameTickTimeDelayHelper, "org/allbinary/time/GameTickTimeDelayHelper" unless const_defined?(:GameTickTimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :GameTickTimeDelayHelperFactory, "org/allbinary/time/GameTickTimeDelayHelperFactory" unless const_defined?(:GameTickTimeDelayHelperFactory, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :TimeDelayHelper, "org/allbinary/time/TimeDelayHelper" unless const_defined?(:TimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; autoload :TsUtil, "org/allbinary/TsUtil" unless const_defined?(:TsUtil, false); end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false); end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Behavior; autoload :GDBehaviorUtil, "org/allbinary/game/layer/behavior/GDBehaviorUtil" unless const_defined?(:GDBehaviorUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Physics; module Velocity; autoload :VelocityProperties, "org/allbinary/game/physics/velocity/VelocityProperties" unless const_defined?(:VelocityProperties, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :SmallIntegerSingletonFactory, "org/allbinary/logic/math/SmallIntegerSingletonFactory" unless const_defined?(:SmallIntegerSingletonFactory, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module System; module Os; autoload :GenericOperatingSystem, "org/allbinary/logic/system/os/GenericOperatingSystem" unless const_defined?(:GenericOperatingSystem, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module System; module Os; autoload :OperatingSystemFactory, "org/allbinary/logic/system/os/OperatingSystemFactory" unless const_defined?(:OperatingSystemFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module ThreadPackage; autoload :ABRunnable, "org/allbinary/thread/ABRunnable" unless const_defined?(:ABRunnable, false); end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end
autoload :GD0GDObjectsFactory, "org/allbinary/game/canvas/GD0GDObjectsFactory" unless const_defined?(:GD0GDObjectsFactory, false)
autoload :GD0LayoutUtil, "org/allbinary/game/canvas/GD0LayoutUtil" unless const_defined?(:GD0LayoutUtil, false)
autoload :GD0SpecialAnimationGDResources, "org/allbinary/game/canvas/GD0SpecialAnimationGDResources" unless const_defined?(:GD0SpecialAnimationGDResources, false)
autoload :GD0SpecialAnimationGlobals, "org/allbinary/game/canvas/GD0SpecialAnimationGlobals" unless const_defined?(:GD0SpecialAnimationGlobals, false)
autoload :GD0SpecialAnimationImageResources, "org/allbinary/game/canvas/GD0SpecialAnimationImageResources" unless const_defined?(:GD0SpecialAnimationImageResources, false)
autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false)
require "java/lang/Runnable"

begin
    GD0SpecialAnimationConditionGDNodes.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/special/SpecialAnimation"

module ::Org; module Allbinary; module Game; module Canvas

#LayoutCondition name=Title
class GD1SpecialAnimationConditionGDNodes &lt; ::Org::Allbinary::Animation::Special::SpecialAnimation
    attr_accessor :nullUtil, :arrayUtil, :stringUtil, :EMPTY_STRING, :touchScreenFactory, :touchMotionGestureFactory, :rectangleCollisionUtil, :smallIntegerSingletonFactory, :groupLayerManagerListener, :gameGlobalsFactory, :gdNodes, :objectStrings, :gdNodeStatsFactory, :gameTickTimeDelayHelper, :gameTickDisplayInfoSingleton, :gdBehaviorUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :gdObjectsFactory, :imageResources, :resources

    def jfields_org_allbinary_game_canvas_GD1SpecialAnimationConditionGDNodes
        @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
        @arrayUtil = ::Org::Allbinary::Util::ArrayUtil.getInstance()
        @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        @EMPTY_STRING = @stringUtil.EMPTY_STRING
        @touchScreenFactory = ::Org::Allbinary::Input::Motion::Button::TouchScreenFactory.getInstance()
        @touchMotionGestureFactory = ::Org::Allbinary::Input::Motion::Gesture::TouchMotionGestureFactory.getInstance()
        @rectangleCollisionUtil = ::Org::Allbinary::MathPackage::RectangleCollisionUtil.getInstance()
        @smallIntegerSingletonFactory = ::Org::Allbinary::Logic::MathPackage::SmallIntegerSingletonFactory.getInstance()
        @groupLayerManagerListener = ::Org::Allbinary::Game::Layer::Identification::GroupLayerManagerListener.getInstance()
        @gameGlobalsFactory = ::Org::Allbinary::Canvas::GameGlobalsFactory.getInstance()
        @gdNodes = ::Org::Allbinary::Game::Layout::GDNodeUtil.getInstance().getOrCreateInstance(1)
        @objectStrings = ::Org::Allbinary::Game::Layout::GDObjectStrings.getInstance()
        @gdNodeStatsFactory = ::Org::Allbinary::Game::Layout::GDNodeStatsFactory.getInstance()
        @gameTickTimeDelayHelper = ::Org::Allbinary::TimePackage::GameTickTimeDelayHelperFactory.getInstance()
        @gameTickDisplayInfoSingleton = ::Org::Allbinary::Graphics::Displayable::GameTickDisplayInfoSingleton.getInstance()
        @gdBehaviorUtil = ::Org::Allbinary::Game::Layer::Behavior::GDBehaviorUtil.getInstance()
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
            @@instance = GD1SpecialAnimationConditionGDNodes.new()
        end
        return @@instance
    end
    

    def initialize()
        super(::Org::Allbinary::Animation::AnimationBehavior.getInstance())
        jfields_org_allbinary_game_canvas_GD1SpecialAnimationConditionGDNodes
        begin
            @logUtil.putF(@commonStrings.START, self, @commonStrings.CONSTRUCTOR)
            scale = GD1LayoutUtil.getInstance().scale
            scaleLayout = 1
            scaleTouchButtons = ::Org::Allbinary::Game::Layout::GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
            _NODE_22255 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gameGlobalsFactory = ::Org::Allbinary::Canvas::GameGlobalsFactory.getInstance()
                    @CONDITION_AS_STRING_22255 = "Condition nodeId=N87791 - 22255 type=DepartScene parameters=,"
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    if @gameGlobalsFactory.newCanvas
                        @logUtil.putF(@CONDITION_AS_STRING_22255, self, @commonStrings.PROCESS)
                        return true
                    end
                    return false
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        return self.process()
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_22255).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return true
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(22255)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_22255] != nil
                raise RuntimeError.new("22255")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_22255] = _NODE_22255
            _NODE_22392 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @touchMotionGestureFactory = ::Org::Allbinary::Input::Motion::Gesture::TouchMotionGestureFactory.getInstance()
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD1SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_22392 = "Condition nodeId=N87928 - 22392 type=SourisBouton parameters=,Left,"
                    @released = true
                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_22406].process()
                    return true
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    if motionGestureEvent.getMotionGesture() == @touchMotionGestureFactory.RELEASED
                        @released = true
                        return false
                    end
                    if motionGestureEvent.getMotionGesture() == @touchMotionGestureFactory.PRESSED
                        @released = false
                    end
                    if @released
                        return false
                    end
                    @gameGlobals.nodeArray[@gameGlobals.NODE_22406].processMotion(motionGestureEvent, lastMotionGestureInput)
                    return true
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processReleased) do ||
                    self.processReleasedStats()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_22406].processReleased()
                    return true
                end
                java_overload :processReleased, 0
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    begin
                        return self.process()
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_22392).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return true
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(22392)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_22392] != nil
                raise RuntimeError.new("22392")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_22392] = _NODE_22392
            _NODE_22429 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
                include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
                define_method(:initialize) do |*java_arguments|
                    super(*java_arguments)
                    @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                    @gameGlobals = GDGameGlobals.getInstance()
                    @globals = GD1SpecialAnimationGlobals.getInstance()
                    @CONDITION_AS_STRING_22429 = "Condition nodeId=N87965 - 22429 type=AnyKeyPressed parameters=,"
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>                end
                

                # throws Exception
                define_method(:process) do ||
                    self.class.superclass.java_super_method(:processStats, 0).bind(self).call()
                    @logUtil.putF(@CONDITION_AS_STRING_22429, self, @commonStrings.PROCESS)
                    @globals.anyKeyProcessorArray[0] = Class.new(::Org::Allbinary::Game::Input::GDRGameInputProcessor.is_a?(Class) ? ::Org::Allbinary::Game::Input::GDRGameInputProcessor : Object) do
                        include(::Org::Allbinary::Game::Input::GDRGameInputProcessor) unless ::Org::Allbinary::Game::Input::GDRGameInputProcessor.is_a?(Class)
                        define_method(:initialize) do |*java_arguments|
                            super(*java_arguments)
                            @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                            @gameGlobals = GDGameGlobals.getInstance()
                            @globals = GD1SpecialAnimationGlobals.getInstance()
                        end
                        

                        # throws Exception
                        define_method(:process) do |allbinaryLayerManager, keyAsInteger|
                            @releasedGameInputProcessor.process(allbinaryLayerManager, keyAsInteger)
                            @gameGlobals.nodeArray[@gameGlobals.NODE_22440].process()
                        end
                        java_overload :process, 2
                        

                        # throws Exception
                        define_method(:processReleased) do |allbinaryLayerManager, keyAsInteger|
                            @gameGlobals.nodeArray[@gameGlobals.NODE_22440].processReleased()
                            @releasedGameInputProcessor.processReleased(allbinaryLayerManager, keyAsInteger)
                        end
                        java_overload :processReleased, 2
                    end.new()
                    @gameGlobals.nodeArray[@gameGlobals.NODE_22429] = ::Org::Allbinary::Game::Layout::GDNode.new(22429)
                    return true
                end
                java_overload :process, 0
                

                # throws Exception
                define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                    self.class.superclass.java_super_method(:processMotionStats, 1).bind(self).call(motionGestureEvent)
                    return self.process()
                end
                java_overload :processMotion, 2
                

                # throws Exception
                define_method(:processGD) do |gameLayerArray|
                    self.class.superclass.java_super_method(:processGDStats, 1).bind(self).call(gameLayerArray)
                    begin
                        return self.process()
                    rescue StandardError =&gt; e
                        @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + (@CONDITION_AS_STRING_22429).java_text, self, @commonStrings.PROCESS, e)
                    end
                    return true
                end
                java_overload :processGD, 1
                

                define_method(:processGDGameLayer) do |gameLayer, x, y|
                    gdObject = gameLayer.gdObject
                    self.processGDObject(gdObject, x, y)
                end
                java_overload :processGDGameLayer, 3
                

                define_method(:processGDObject) do |gdObject, x, y|
                    raise RuntimeError.new()
                end
                java_overload :processGDObject, 3
            end.new(22429)
            if @gameGlobals.nodeArray[@gameGlobals.NODE_22429] != nil
                raise RuntimeError.new("22429")
            end
            @gameGlobals.nodeArray[@gameGlobals.NODE_22429] = _NODE_22429
            @logUtil.putF(@commonStrings.END_, self, @commonStrings.CONSTRUCTOR)
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.CONSTRUCTOR, e)
        end
    end

    def self.instance()
        GD1SpecialAnimationConditionGDNodes.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD1SpecialAnimationConditionGDNodes.java_static_fields unless @java_static_fields_started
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
            GD1SpecialAnimationConditionGDNodes.java_static_fields
            return GD1SpecialAnimationConditionGDNodes.const_get(name, false) if GD1SpecialAnimationConditionGDNodes.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Canvas, "javax/microedition/lcdui/Canvas" unless const_defined?(:Canvas, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONArray, "org/json/me/JSONArray" unless const_defined?(:JSONArray, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Canvas; autoload :GameGlobalsFactory, "org/allbinary/canvas/GameGlobalsFactory" unless const_defined?(:GameGlobalsFactory, false); end; end; end
module ::Org; module Allbinary; module Game; module Displayable; module Canvas; autoload :AllBinaryGameCanvas, "org/allbinary/game/displayable/canvas/AllBinaryGameCanvas" unless const_defined?(:AllBinaryGameCanvas, false); end; end; end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDExtensionGDNodes, "org/allbinary/game/canvas/GDExtensionGDNodes" unless const_defined?(:GDExtensionGDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :Features, "org/allbinary/game/configuration/feature/Features" unless const_defined?(:Features, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :JSONPersistance, "org/allbinary/game/configuration/persistance/JSONPersistance" unless const_defined?(:JSONPersistance, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :GDRGameInputProcessor, "org/allbinary/game/input/GDRGameInputProcessor" unless const_defined?(:GDRGameInputProcessor, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Score; autoload :HighScore, "org/allbinary/game/score/HighScore" unless const_defined?(:HighScore, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Score; autoload :HighScores, "org/allbinary/game/score/HighScores" unless const_defined?(:HighScores, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :GameInputProcessor, "org/allbinary/game/input/GameInputProcessor" unless const_defined?(:GameInputProcessor, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :InputFactory, "org/allbinary/game/input/InputFactory" unless const_defined?(:InputFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; module Event; autoload :GameKeyEvent, "org/allbinary/game/input/event/GameKeyEvent" unless const_defined?(:GameKeyEvent, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDCustomGameLayer, "org/allbinary/game/layer/GDCustomGameLayer" unless const_defined?(:GDCustomGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayerFactory, "org/allbinary/game/layer/GDGameLayerFactory" unless const_defined?(:GDGameLayerFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNode, "org/allbinary/game/layout/GDNode" unless const_defined?(:GDNode, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNodes, "org/allbinary/game/layout/GDNodes" unless const_defined?(:GDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNodeUtil, "org/allbinary/game/layout/GDNodeUtil" unless const_defined?(:GDNodeUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :TempGameLayerUtil, "org/allbinary/game/layer/special/TempGameLayerUtil" unless const_defined?(:TempGameLayerUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :BaseGDNodeStats, "org/allbinary/game/layout/BaseGDNodeStats" unless const_defined?(:BaseGDNodeStats, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNodeStatsFactory, "org/allbinary/game/layout/GDNodeStatsFactory" unless const_defined?(:GDNodeStatsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :CollidableCompositeLayer, "org/allbinary/game/layer/CollidableCompositeLayer" unless const_defined?(:CollidableCompositeLayer, false); end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>module ::Org; module Allbinary; module Game; module Layer; module Identification; autoload :GroupLayerManagerListener, "org/allbinary/game/layer/identification/GroupLayerManagerListener" unless const_defined?(:GroupLayerManagerListener, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObjectStrings, "org/allbinary/game/layout/GDObjectStrings" unless const_defined?(:GDObjectStrings, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Rand; autoload :MyRandomFactory, "org/allbinary/game/rand/MyRandomFactory" unless const_defined?(:MyRandomFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; module Screen; autoload :DisplayPointScalar, "org/allbinary/graphics/displayable/screen/DisplayPointScalar" unless const_defined?(:DisplayPointScalar, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :MotionGestureInput, "org/allbinary/input/motion/gesture/MotionGestureInput" unless const_defined?(:MotionGestureInput, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :TouchMotionGestureFactory, "org/allbinary/input/motion/gesture/TouchMotionGestureFactory" unless const_defined?(:TouchMotionGestureFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :MotionGestureEvent, "org/allbinary/input/motion/gesture/observer/MotionGestureEvent" unless const_defined?(:MotionGestureEvent, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Layer; autoload :AllBinaryLayerManager, "org/allbinary/layer/AllBinaryLayerManager" unless const_defined?(:AllBinaryLayerManager, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Button; autoload :TouchScreenFactory, "org/allbinary/input/motion/button/TouchScreenFactory" unless const_defined?(:TouchScreenFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module MathPackage; autoload :LayerDistanceUtil, "org/allbinary/math/LayerDistanceUtil" unless const_defined?(:LayerDistanceUtil, false); end; end; end
module ::Org; module Allbinary; module MathPackage; autoload :RectangleCollisionUtil, "org/allbinary/math/RectangleCollisionUtil" unless const_defined?(:RectangleCollisionUtil, false); end; end; end
module ::Org; module Allbinary; module ThreadPackage; autoload :NullRunnable, "org/allbinary/thread/NullRunnable" unless const_defined?(:NullRunnable, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :GameTickTimeDelayHelper, "org/allbinary/time/GameTickTimeDelayHelper" unless const_defined?(:GameTickTimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :GameTickTimeDelayHelperFactory, "org/allbinary/time/GameTickTimeDelayHelperFactory" unless const_defined?(:GameTickTimeDelayHelperFactory, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :TimeDelayHelper, "org/allbinary/time/TimeDelayHelper" unless const_defined?(:TimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; autoload :TsUtil, "org/allbinary/TsUtil" unless const_defined?(:TsUtil, false); end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false); end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Behavior; autoload :GDBehaviorUtil, "org/allbinary/game/layer/behavior/GDBehaviorUtil" unless const_defined?(:GDBehaviorUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Physics; module Velocity; autoload :VelocityProperties, "org/allbinary/game/physics/velocity/VelocityProperties" unless const_defined?(:VelocityProperties, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :SmallIntegerSingletonFactory, "org/allbinary/logic/math/SmallIntegerSingletonFactory" unless const_defined?(:SmallIntegerSingletonFactory, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module System; module Os; autoload :GenericOperatingSystem, "org/allbinary/logic/system/os/GenericOperatingSystem" unless const_defined?(:GenericOperatingSystem, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module System; module Os; autoload :OperatingSystemFactory, "org/allbinary/logic/system/os/OperatingSystemFactory" unless const_defined?(:OperatingSystemFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module ThreadPackage; autoload :ABRunnable, "org/allbinary/thread/ABRunnable" unless const_defined?(:ABRunnable, false); end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end
autoload :GD1GDObjectsFactory, "org/allbinary/game/canvas/GD1GDObjectsFactory" unless const_defined?(:GD1GDObjectsFactory, false)
autoload :GD1LayoutUtil, "org/allbinary/game/canvas/GD1LayoutUtil" unless const_defined?(:GD1LayoutUtil, false)
autoload :GD1SpecialAnimationGDResources, "org/allbinary/game/canvas/GD1SpecialAnimationGDResources" unless const_defined?(:GD1SpecialAnimationGDResources, false)
autoload :GD1SpecialAnimationGlobals, "org/allbinary/game/canvas/GD1SpecialAnimationGlobals" unless const_defined?(:GD1SpecialAnimationGlobals, false)
autoload :GD1SpecialAnimationImageResources, "org/allbinary/game/canvas/GD1SpecialAnimationImageResources" unless const_defined?(:GD1SpecialAnimationImageResources, false)
autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false)

begin
    GD1SpecialAnimationConditionGDNodes.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
