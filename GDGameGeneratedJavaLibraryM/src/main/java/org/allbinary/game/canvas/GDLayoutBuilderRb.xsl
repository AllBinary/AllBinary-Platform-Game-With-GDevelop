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
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutBuilder</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/special/SpecialAnimation"
require "org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener"

module ::Org; module Allbinary; module Game; module Canvas

#LayoutBuilder name=Phase1
class GD0SpecialAnimationBuilder &lt; ::Org::Allbinary::Animation::Special::SpecialAnimation
    attr_accessor :nullUtil, :arrayUtil, :pointFactory, :basicColorUtil, :smallBasicColorCacheFactory, :gameTickDisplayInfoSingleton, :smallIntegerSingletonFactory, :gameGlobalsFactory, :objectStrings, :gdNodeStatsFactory, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :gdGlobalsObjectsFactory, :gdObjectsFactory
class MouseBaseMotionGestureEventListener &lt; ::Org::Allbinary::Input::Motion::Gesture::Observer::GDMotionGestureEventListener
            attr_accessor :gameGlobalsFactory, :globals

            def jfields_org_allbinary_game_canvas_GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener
                @gameGlobalsFactory = ::Org::Allbinary::Canvas::GameGlobalsFactory.getInstance()
                @globals = GD0SpecialAnimationGlobals.getInstance()
            end

            def initialize
                super()
                jfields_org_allbinary_game_canvas_GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener
            end
            

            def onMotionGestureEvent(motionGestureEvent)
                begin
                    if !(@initialized)
                        return
                    end
                    @gameGlobalsFactory.point = motionGestureEvent.getCurrentPoint()
                    @globals.motionEventListOfList[@globals.inUseMotionEventListIndex].add(motionGestureEvent)
                rescue StandardError =&gt; e
                    logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
                    commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
                    logUtil.put(commonStrings.EXCEPTION, self, commonStrings.PROCESS, e)
                end
            end
            java_overload :onMotionGestureEvent, 1, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) end
            

            def onScrolledMotionGestureEvent(motionGestureEvent)
                @globals.scrollingMotionEventListOfList[@globals.inUseScrollingMotionEventListIndex].add(motionGestureEvent)
            end
            java_overload :onScrolledMotionGestureEvent, 1, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) end
        end

    def jfields_org_allbinary_game_canvas_GD0SpecialAnimationBuilder
        @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
        @arrayUtil = ::Org::Allbinary::Util::ArrayUtil.getInstance()
        @pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
        @basicColorUtil = ::Org::Allbinary::Graphics::Color::BasicColorUtil.getInstance()
        @smallBasicColorCacheFactory = ::Org::Allbinary::Graphics::Color::SmallBasicColorCacheFactory.getInstance()
        @gameTickDisplayInfoSingleton = ::Org::Allbinary::Graphics::Displayable::GameTickDisplayInfoSingleton.getInstance()
        @smallIntegerSingletonFactory = ::Org::Allbinary::Logic::MathPackage::SmallIntegerSingletonFactory.getInstance()
        @gameGlobalsFactory = ::Org::Allbinary::Canvas::GameGlobalsFactory.getInstance()
        @objectStrings = ::Org::Allbinary::Game::Layout::GDObjectStrings.getInstance()
        @gdNodeStatsFactory = ::Org::Allbinary::Game::Layout::GDNodeStatsFactory.getInstance()
        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        @gameGlobals = GDGameGlobals.getInstance()
        @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
        @globals = GD0SpecialAnimationGlobals.getInstance()
        @gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance()
        @gdObjectsFactory = GD0GDObjectsFactory.getInstance()
    end
    

    def createSpecialAnimationImageResources()
        begin
            return GD0SpecialAnimationImageResources.getInstanceOrCreate()
        rescue StandardError =&gt; e
            @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + "GD0SpecialAnimationImageResources", self, @commonStrings.CONSTRUCTOR, e)
        end
        return nil
    end
    java_overload :createSpecialAnimationImageResources, 0
    

    def createSpecialAnimationTouchImageResources()
        begin
            return GD0SpecialAnimationTouchImageResources.getInstanceOrCreate()
        rescue StandardError =&gt; e
            @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + "GD0SpecialAnimationTouchImageResources", self, @commonStrings.CONSTRUCTOR, e)
        end
        return nil
    end
    java_overload :createSpecialAnimationTouchImageResources, 0
    

    def createSpecialAnimationGDResources()
        begin
            return GD0SpecialAnimationGDResources.getInstanceOrCreate()
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.CONSTRUCTOR, e)
        end
        return nil
    end
    java_overload :createSpecialAnimationGDResources, 0
    

    def createGlobalSpecialAnimationImageResources()
        begin
            return GDGlobalSpecialAnimationImageResources.getInstanceOrCreate()
        rescue StandardError =&gt; e
            @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + "GDGlobalSpecialAnimationImageResources", self, @commonStrings.CONSTRUCTOR, e)
        end
        return nil
    end
    java_overload :createGlobalSpecialAnimationImageResources, 0
    

    def createGlobalsSpecialAnimationGDResources()
        begin
            return GDGlobalsGDResources.getInstanceOrCreate()
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.CONSTRUCTOR, e)
        end
        return nil
    end
    java_overload :createGlobalsSpecialAnimationGDResources, 0
    

    def initialize()
        super(::Org::Allbinary::Animation::AnimationBehavior.getInstance())
        jfields_org_allbinary_game_canvas_GD0SpecialAnimationBuilder
        scale = GD0LayoutUtil.getInstance().scale
        scaleLayout = 1
        scaleTouchButtons = 1.0
        @logUtil.putF(::Org::Allbinary::Logic::StringPackage::StringMaker.new().append(@commonStrings.START).append(":GD0SpecialAnimationBuilder scale: ").appendfloat(scale).to_s, self, @commonStrings.CONSTRUCTOR)
        # local class MouseBaseMotionGestureEventListener is defined in the class body
        @globals.eventListenerInterfaceLastPoint = MouseBaseMotionGestureEventListener.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @globals.lastPointGDNode = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
            include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
            define_method(:initialize) do |*java_arguments|
                super(*java_arguments)
                @touchMotionGestureFactory = ::Org::Allbinary::Input::Motion::Gesture::TouchMotionGestureFactory.getInstance()
                @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                @gameGlobals = GDGameGlobals.getInstance()
            end
            

            # throws Exception
            define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                return true
            end
            java_overload :processMotion, 2
        end.new(-14489)
        @globals.mouseButtonGDNode_19564 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
            include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
            define_method(:initialize) do |*java_arguments|
                super(*java_arguments)
                @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                @gameGlobals = GDGameGlobals.getInstance()
            end
            

            # throws Exception
            define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                return @gameGlobals.nodeArray[@gameGlobals.NODE_19564].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            java_overload :processMotion, 2
            

            # throws Exception
            define_method(:processReleased) do ||
                return @gameGlobals.nodeArray[@gameGlobals.NODE_19564].processReleased()
            end
            java_overload :processReleased, 0
        end.new(-19564)
        externalEventNodes = nil
        externalLayoutNodes = nil
        externalActionNodes = nil
        externalConditionNodes = nil
        externalOtherEventNodes = nil
        externalObjectEventNodes = nil
        actionNodes = nil
        conditionNodes = nil
        otherEventNodes = nil
        objectEventNodes = nil
        nodeArray = @gameGlobals.nodeArray
        size = nodeArray.length
        globalImageResources = self.createGlobalSpecialAnimationImageResources()
        imageResources = self.createSpecialAnimationImageResources()
        touchImageResources = self.createSpecialAnimationTouchImageResources()
        globalResources = self.createGlobalsSpecialAnimationGDResources()
        resources = self.createSpecialAnimationGDResources()
        externalEventNodes = GD0SpecialAnimationExternalEventGDNodes.getInstance()
        externalLayoutNodes = GD0SpecialAnimationExternalLayoutGDNodes.getInstance()
        externalActionNodes = GD0SpecialAnimationExternalActionGDNodes.getInstance()
        externalConditionNodes = GD0SpecialAnimationExternalConditionGDNodes.getInstance()
        externalOtherEventNodes = GD0SpecialAnimationExternalOtherEventGDNodes.getInstance()
        externalObjectEventNodes = GD0SpecialAnimationExternalObjectEventGDNodes.getInstance()
        actionNodes = GD0SpecialAnimationActionGDNodes.getInstance()
        conditionNodes = GD0SpecialAnimationConditionGDNodes.getInstance()
        otherEventNodes = GD0SpecialAnimationOtherEventGDNodes.getInstance()
        objectEventNodes = GD0SpecialAnimationObjectEventGDNodes.getInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        begin
            GD0Game0CreateInstance.getInstance().init(imageResources, resources)
            GD0Game1CreateInstance.getInstance().init(imageResources, resources)
            GD0Game2CreateInstance.getInstance().init(imageResources, resources)
            GD0Game3CreateInstance.getInstance().init(imageResources, resources)
            GD0Game4CreateInstance.getInstance().init(imageResources, resources)
            GD0Game5CreateInstance.getInstance().init(imageResources, resources)
            GD0Game6CreateInstance.getInstance().init(imageResources, resources)
            GD0Game7CreateInstance.getInstance().init(imageResources, resources)
            GD0Game8CreateInstance.getInstance().init(imageResources, resources)
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.CONSTRUCTOR, e)
        end
        self.build()
        @logUtil.putF(@commonStrings.END_, self, @commonStrings.CONSTRUCTOR)
    end
    

    def build()
        begin
            @logUtil.putF(@commonStrings.START, self, @commonStrings.PROCESS)
            scale = GD0LayoutUtil.getInstance().scale
            scaleLayout = 1
            scaleTouchButtons = 1.0
            tempGameLayerUtil = ::Org::Allbinary::Game::Layer::Special::TempGameLayerUtil.getInstance()
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>].process()
            nodeList19171 = ::Org::Allbinary::Util::BasicArrayListD.new()
            nodeList20149 = ::Org::Allbinary::Util::BasicArrayListD.new()
            nodeList20263 = ::Org::Allbinary::Util::BasicArrayListD.new()
            nodeList20359 = ::Org::Allbinary::Util::BasicArrayListD.new()
            nodeList20608 = ::Org::Allbinary::Util::BasicArrayListD.new()
            nodeList20882 = ::Org::Allbinary::Util::BasicArrayListD.new()
            @gameGlobals.nodeArray[@gameGlobals.NODE_19911].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_19973].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_20035].process()
            if @globals.anyKeyProcessorArray[0] == nil
                @globals.anyKeyProcessorArray[0] = ::Org::Allbinary::Game::Input::GameInputProcessor.getInstance()
            end
            ::Org::Allbinary::Game::Input::GameInputProcessorUtil.init(@globals.inputProcessorArray)
            ::Org::Allbinary::Game::Input::GameInputProcessorUtil.init(@globals.unmappedInputProcessorArray)
            @logUtil.putF("DepartScene - completed newCanvas is now false", self, @commonStrings.PROCESS)
            @gameGlobalsFactory.newCanvas = false
            @globals.eventListenerInterfaceLastPoint.initialized = true
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.PROCESS, e)
        end
        @logUtil.putF(@commonStrings.END_, self, @commonStrings.PROCESS)
    end
    java_overload :build, 0
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONArray, "org/json/me/JSONArray" unless const_defined?(:JSONArray, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Canvas; autoload :GameGlobalsFactory, "org/allbinary/canvas/GameGlobalsFactory" unless const_defined?(:GameGlobalsFactory, false); end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDExtensionGDNodes, "org/allbinary/game/canvas/GDExtensionGDNodes" unless const_defined?(:GDExtensionGDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :GameInputProcessorUtil, "org/allbinary/game/input/GameInputProcessorUtil" unless const_defined?(:GameInputProcessorUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :GameInputProcessor, "org/allbinary/game/input/GameInputProcessor" unless const_defined?(:GameInputProcessor, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Displayable; module Canvas; autoload :AllBinaryGameCanvas, "org/allbinary/game/displayable/canvas/AllBinaryGameCanvas" unless const_defined?(:AllBinaryGameCanvas, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNode, "org/allbinary/game/layout/GDNode" unless const_defined?(:GDNode, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :TempGameLayerUtil, "org/allbinary/game/layer/special/TempGameLayerUtil" unless const_defined?(:TempGameLayerUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; module Event; autoload :DisplayChangeEvent, "org/allbinary/graphics/displayable/event/DisplayChangeEvent" unless const_defined?(:DisplayChangeEvent, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; module Event; autoload :DisplayChangeEventHandler, "org/allbinary/graphics/displayable/event/DisplayChangeEventHandler" unless const_defined?(:DisplayChangeEventHandler, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; module Event; autoload :DisplayChangeEventListener, "org/allbinary/graphics/displayable/event/DisplayChangeEventListener" unless const_defined?(:DisplayChangeEventListener, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :CollidableCompositeLayer, "org/allbinary/game/layer/CollidableCompositeLayer" unless const_defined?(:CollidableCompositeLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :BaseGDNodeStats, "org/allbinary/game/layout/BaseGDNodeStats" unless const_defined?(:BaseGDNodeStats, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDInitialVariables, "org/allbinary/game/layout/GDInitialVariables" unless const_defined?(:GDInitialVariables, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNodeStatsFactory, "org/allbinary/game/layout/GDNodeStatsFactory" unless const_defined?(:GDNodeStatsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObjectStrings, "org/allbinary/game/layout/GDObjectStrings" unless const_defined?(:GDObjectStrings, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Rand; autoload :MyRandomFactory, "org/allbinary/game/rand/MyRandomFactory" unless const_defined?(:MyRandomFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :SmallBasicColorCacheFactory, "org/allbinary/graphics/color/SmallBasicColorCacheFactory" unless const_defined?(:SmallBasicColorCacheFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorUtil, "org/allbinary/graphics/color/BasicColorUtil" unless const_defined?(:BasicColorUtil, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :MyCanvas, "org/allbinary/graphics/displayable/MyCanvas" unless const_defined?(:MyCanvas, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :MotionGestureInput, "org/allbinary/input/motion/gesture/MotionGestureInput" unless const_defined?(:MotionGestureInput, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :TouchMotionGestureFactory, "org/allbinary/input/motion/gesture/TouchMotionGestureFactory" unless const_defined?(:TouchMotionGestureFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :BaseMotionGestureEventListener, "org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener" unless const_defined?(:BaseMotionGestureEventListener, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :MotionGestureEvent, "org/allbinary/input/motion/gesture/observer/MotionGestureEvent" unless const_defined?(:MotionGestureEvent, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Util; module Event; autoload :AllBinaryEventObject, "org/allbinary/logic/util/event/AllBinaryEventObject" unless const_defined?(:AllBinaryEventObject, false); end; end; end; end; end
module ::Org; module Allbinary; module ThreadPackage; autoload :NullRunnable, "org/allbinary/thread/NullRunnable" unless const_defined?(:NullRunnable, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; autoload :TsUtil, "org/allbinary/TsUtil" unless const_defined?(:TsUtil, false); end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false); end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :SmallIntegerSingletonFactory, "org/allbinary/logic/math/SmallIntegerSingletonFactory" unless const_defined?(:SmallIntegerSingletonFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end
autoload :GD0GDObjectsFactory, "org/allbinary/game/canvas/GD0GDObjectsFactory" unless const_defined?(:GD0GDObjectsFactory, false)
autoload :GD0Game0CreateInstance, "org/allbinary/game/canvas/GD0Game0CreateInstance" unless const_defined?(:GD0Game0CreateInstance, false)
autoload :GD0Game1CreateInstance, "org/allbinary/game/canvas/GD0Game1CreateInstance" unless const_defined?(:GD0Game1CreateInstance, false)
autoload :GD0Game2CreateInstance, "org/allbinary/game/canvas/GD0Game2CreateInstance" unless const_defined?(:GD0Game2CreateInstance, false)
autoload :GD0Game3CreateInstance, "org/allbinary/game/canvas/GD0Game3CreateInstance" unless const_defined?(:GD0Game3CreateInstance, false)
autoload :GD0Game4CreateInstance, "org/allbinary/game/canvas/GD0Game4CreateInstance" unless const_defined?(:GD0Game4CreateInstance, false)
autoload :GD0Game5CreateInstance, "org/allbinary/game/canvas/GD0Game5CreateInstance" unless const_defined?(:GD0Game5CreateInstance, false)
autoload :GD0Game6CreateInstance, "org/allbinary/game/canvas/GD0Game6CreateInstance" unless const_defined?(:GD0Game6CreateInstance, false)
autoload :GD0Game7CreateInstance, "org/allbinary/game/canvas/GD0Game7CreateInstance" unless const_defined?(:GD0Game7CreateInstance, false)
autoload :GD0Game8CreateInstance, "org/allbinary/game/canvas/GD0Game8CreateInstance" unless const_defined?(:GD0Game8CreateInstance, false)
autoload :GD0LayoutUtil, "org/allbinary/game/canvas/GD0LayoutUtil" unless const_defined?(:GD0LayoutUtil, false)
autoload :GD0SpecialAnimationActionGDNodes, "org/allbinary/game/canvas/GD0SpecialAnimationActionGDNodes" unless const_defined?(:GD0SpecialAnimationActionGDNodes, false)
autoload :GD0SpecialAnimationConditionGDNodes, "org/allbinary/game/canvas/GD0SpecialAnimationConditionGDNodes" unless const_defined?(:GD0SpecialAnimationConditionGDNodes, false)
autoload :GD0SpecialAnimationExternalActionGDNodes, "org/allbinary/game/canvas/GD0SpecialAnimationExternalActionGDNodes" unless const_defined?(:GD0SpecialAnimationExternalActionGDNodes, false)
autoload :GD0SpecialAnimationExternalConditionGDNodes, "org/allbinary/game/canvas/GD0SpecialAnimationExternalConditionGDNodes" unless const_defined?(:GD0SpecialAnimationExternalConditionGDNodes, false)
autoload :GD0SpecialAnimationExternalEventGDNodes, "org/allbinary/game/canvas/GD0SpecialAnimationExternalEventGDNodes" unless const_defined?(:GD0SpecialAnimationExternalEventGDNodes, false)
autoload :GD0SpecialAnimationExternalLayoutGDNodes, "org/allbinary/game/canvas/GD0SpecialAnimationExternalLayoutGDNodes" unless const_defined?(:GD0SpecialAnimationExternalLayoutGDNodes, false)
autoload :GD0SpecialAnimationExternalObjectEventGDNodes, "org/allbinary/game/canvas/GD0SpecialAnimationExternalObjectEventGDNodes" unless const_defined?(:GD0SpecialAnimationExternalObjectEventGDNodes, false)
autoload :GD0SpecialAnimationExternalOtherEventGDNodes, "org/allbinary/game/canvas/GD0SpecialAnimationExternalOtherEventGDNodes" unless const_defined?(:GD0SpecialAnimationExternalOtherEventGDNodes, false)
autoload :GD0SpecialAnimationGDResources, "org/allbinary/game/canvas/GD0SpecialAnimationGDResources" unless const_defined?(:GD0SpecialAnimationGDResources, false)
autoload :GD0SpecialAnimationGlobals, "org/allbinary/game/canvas/GD0SpecialAnimationGlobals" unless const_defined?(:GD0SpecialAnimationGlobals, false)
autoload :GD0SpecialAnimationImageResources, "org/allbinary/game/canvas/GD0SpecialAnimationImageResources" unless const_defined?(:GD0SpecialAnimationImageResources, false)
autoload :GD0SpecialAnimationObjectEventGDNodes, "org/allbinary/game/canvas/GD0SpecialAnimationObjectEventGDNodes" unless const_defined?(:GD0SpecialAnimationObjectEventGDNodes, false)
autoload :GD0SpecialAnimationOtherEventGDNodes, "org/allbinary/game/canvas/GD0SpecialAnimationOtherEventGDNodes" unless const_defined?(:GD0SpecialAnimationOtherEventGDNodes, false)
autoload :GD0SpecialAnimationTouchImageResources, "org/allbinary/game/canvas/GD0SpecialAnimationTouchImageResources" unless const_defined?(:GD0SpecialAnimationTouchImageResources, false)
autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false)
autoload :GDGlobalSpecialAnimationImageResources, "org/allbinary/game/canvas/GDGlobalSpecialAnimationImageResources" unless const_defined?(:GDGlobalSpecialAnimationImageResources, false)
autoload :GDGlobalsGDObjectsFactory, "org/allbinary/game/canvas/GDGlobalsGDObjectsFactory" unless const_defined?(:GDGlobalsGDObjectsFactory, false)
autoload :GDGlobalsGDResources, "org/allbinary/game/canvas/GDGlobalsGDResources" unless const_defined?(:GDGlobalsGDResources, false)

end; end; end; end

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/special/SpecialAnimation"
require "org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener"

module ::Org; module Allbinary; module Game; module Canvas

#LayoutBuilder name=Title
class GD1SpecialAnimationBuilder &lt; ::Org::Allbinary::Animation::Special::SpecialAnimation
    attr_accessor :nullUtil, :arrayUtil, :pointFactory, :basicColorUtil, :smallBasicColorCacheFactory, :gameTickDisplayInfoSingleton, :smallIntegerSingletonFactory, :gameGlobalsFactory, :objectStrings, :gdNodeStatsFactory, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :gdGlobalsObjectsFactory, :gdObjectsFactory
class MouseBaseMotionGestureEventListener &lt; ::Org::Allbinary::Input::Motion::Gesture::Observer::GDMotionGestureEventListener
            attr_accessor :gameGlobalsFactory, :globals

            def jfields_org_allbinary_game_canvas_GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener
                @gameGlobalsFactory = ::Org::Allbinary::Canvas::GameGlobalsFactory.getInstance()
                @globals = GD1SpecialAnimationGlobals.getInstance()
            end

            def initialize
                super()
                jfields_org_allbinary_game_canvas_GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener
            end
            

            def onMotionGestureEvent(motionGestureEvent)
                begin
                    if !(@initialized)
                        return
                    end
                    @gameGlobalsFactory.point = motionGestureEvent.getCurrentPoint()
                    @globals.motionEventListOfList[@globals.inUseMotionEventListIndex].add(motionGestureEvent)
                rescue StandardError =&gt; e
                    logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
                    commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
                    logUtil.put(commonStrings.EXCEPTION, self, commonStrings.PROCESS, e)
                end
            end
            java_overload :onMotionGestureEvent, 1, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) end
            

            def onScrolledMotionGestureEvent(motionGestureEvent)
                @globals.scrollingMotionEventListOfList[@globals.inUseScrollingMotionEventListIndex].add(motionGestureEvent)
            end
            java_overload :onScrolledMotionGestureEvent, 1, -&gt; { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) end
        end

    def jfields_org_allbinary_game_canvas_GD1SpecialAnimationBuilder
        @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
        @arrayUtil = ::Org::Allbinary::Util::ArrayUtil.getInstance()
        @pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
        @basicColorUtil = ::Org::Allbinary::Graphics::Color::BasicColorUtil.getInstance()
        @smallBasicColorCacheFactory = ::Org::Allbinary::Graphics::Color::SmallBasicColorCacheFactory.getInstance()
        @gameTickDisplayInfoSingleton = ::Org::Allbinary::Graphics::Displayable::GameTickDisplayInfoSingleton.getInstance()
        @smallIntegerSingletonFactory = ::Org::Allbinary::Logic::MathPackage::SmallIntegerSingletonFactory.getInstance()
        @gameGlobalsFactory = ::Org::Allbinary::Canvas::GameGlobalsFactory.getInstance()
        @objectStrings = ::Org::Allbinary::Game::Layout::GDObjectStrings.getInstance()
        @gdNodeStatsFactory = ::Org::Allbinary::Game::Layout::GDNodeStatsFactory.getInstance()
        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        @gameGlobals = GDGameGlobals.getInstance()
        @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
        @globals = GD1SpecialAnimationGlobals.getInstance()
        @gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance()
        @gdObjectsFactory = GD1GDObjectsFactory.getInstance()
    end
    

    def createSpecialAnimationImageResources()
        begin
            return GD1SpecialAnimationImageResources.getInstanceOrCreate()
        rescue StandardError =&gt; e
            @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + "GD1SpecialAnimationImageResources", self, @commonStrings.CONSTRUCTOR, e)
        end
        return nil
    end
    java_overload :createSpecialAnimationImageResources, 0
    

    def createSpecialAnimationTouchImageResources()
        begin
            return GD1SpecialAnimationTouchImageResources.getInstanceOrCreate()
        rescue StandardError =&gt; e
            @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + "GD1SpecialAnimationTouchImageResources", self, @commonStrings.CONSTRUCTOR, e)
        end
        return nil
    end
    java_overload :createSpecialAnimationTouchImageResources, 0
    

    def createSpecialAnimationGDResources()
        begin
            return GD1SpecialAnimationGDResources.getInstanceOrCreate()
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.CONSTRUCTOR, e)
        end
        return nil
    end
    java_overload :createSpecialAnimationGDResources, 0
    

    def createGlobalSpecialAnimationImageResources()
        begin
            return GDGlobalSpecialAnimationImageResources.getInstanceOrCreate()
        rescue StandardError =&gt; e
            @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + "GDGlobalSpecialAnimationImageResources", self, @commonStrings.CONSTRUCTOR, e)
        end
        return nil
    end
    java_overload :createGlobalSpecialAnimationImageResources, 0
    

    def createGlobalsSpecialAnimationGDResources()
        begin
            return GDGlobalsGDResources.getInstanceOrCreate()
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.CONSTRUCTOR, e)
        end
        return nil
    end
    java_overload :createGlobalsSpecialAnimationGDResources, 0
    

    def initialize()
        super(::Org::Allbinary::Animation::AnimationBehavior.getInstance())
        jfields_org_allbinary_game_canvas_GD1SpecialAnimationBuilder
        scale = GD1LayoutUtil.getInstance().scale
        scaleLayout = 1
        scaleTouchButtons = ::Org::Allbinary::Game::Layout::GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
        @logUtil.putF(::Org::Allbinary::Logic::StringPackage::StringMaker.new().append(@commonStrings.START).append(":GD1SpecialAnimationBuilder scale: ").appendfloat(scale).to_s, self, @commonStrings.CONSTRUCTOR)
        # local class MouseBaseMotionGestureEventListener is defined in the class body
        @globals.eventListenerInterfaceLastPoint = MouseBaseMotionGestureEventListener.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize) }
        @globals.lastPointGDNode = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
            include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
            define_method(:initialize) do |*java_arguments|
                super(*java_arguments)
                @touchMotionGestureFactory = ::Org::Allbinary::Input::Motion::Gesture::TouchMotionGestureFactory.getInstance()
                @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                @gameGlobals = GDGameGlobals.getInstance()
            end
            

            # throws Exception
            define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                return true
            end
            java_overload :processMotion, 2
        end.new(-21310)
        @globals.mouseButtonGDNode_22392 = Class.new(::Org::Allbinary::Game::Layout::GDNode.is_a?(Class) ? ::Org::Allbinary::Game::Layout::GDNode : Object) do
            include(::Org::Allbinary::Game::Layout::GDNode) unless ::Org::Allbinary::Game::Layout::GDNode.is_a?(Class)
            define_method(:initialize) do |*java_arguments|
                super(*java_arguments)
                @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                @gameGlobals = GDGameGlobals.getInstance()
            end
            

            # throws Exception
            define_method(:processMotion) do |motionGestureEvent, lastMotionGestureInput|
                return @gameGlobals.nodeArray[@gameGlobals.NODE_22392].processMotion(motionGestureEvent, lastMotionGestureInput)
            end
            java_overload :processMotion, 2
            

            # throws Exception
            define_method(:processReleased) do ||
                return @gameGlobals.nodeArray[@gameGlobals.NODE_22392].processReleased()
            end
            java_overload :processReleased, 0
        end.new(-22392)
        externalEventNodes = nil
        externalLayoutNodes = nil
        externalActionNodes = nil
        externalConditionNodes = nil
        externalOtherEventNodes = nil
        externalObjectEventNodes = nil
        actionNodes = nil
        conditionNodes = nil
        otherEventNodes = nil
        objectEventNodes = nil
        nodeArray = @gameGlobals.nodeArray
        size = nodeArray.length
        globalImageResources = self.createGlobalSpecialAnimationImageResources()
        imageResources = self.createSpecialAnimationImageResources()
        touchImageResources = self.createSpecialAnimationTouchImageResources()
        globalResources = self.createGlobalsSpecialAnimationGDResources()
        resources = self.createSpecialAnimationGDResources()
        externalEventNodes = GD1SpecialAnimationExternalEventGDNodes.getInstance()
        externalLayoutNodes = GD1SpecialAnimationExternalLayoutGDNodes.getInstance()
        externalActionNodes = GD1SpecialAnimationExternalActionGDNodes.getInstance()
        externalConditionNodes = GD1SpecialAnimationExternalConditionGDNodes.getInstance()
        externalOtherEventNodes = GD1SpecialAnimationExternalOtherEventGDNodes.getInstance()
        externalObjectEventNodes = GD1SpecialAnimationExternalObjectEventGDNodes.getInstance()
        actionNodes = GD1SpecialAnimationActionGDNodes.getInstance()
        conditionNodes = GD1SpecialAnimationConditionGDNodes.getInstance()
        otherEventNodes = GD1SpecialAnimationOtherEventGDNodes.getInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        objectEventNodes = GD1SpecialAnimationObjectEventGDNodes.getInstance()
        begin
            GD1Game0CreateInstance.getInstance().init(imageResources, resources)
            GD1Game1CreateInstance.getInstance().init(imageResources, resources)
            GD1Game2CreateInstance.getInstance().init(imageResources, resources)
            GD1Game3CreateInstance.getInstance().init(imageResources, resources)
            GD1Game4CreateInstance.getInstance().init(imageResources, resources)
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.CONSTRUCTOR, e)
        end
        self.build()
        @logUtil.putF(@commonStrings.END_, self, @commonStrings.CONSTRUCTOR)
    end
    

    def build()
        begin
            @logUtil.putF(@commonStrings.START, self, @commonStrings.PROCESS)
            scale = GD1LayoutUtil.getInstance().scale
            scaleLayout = 1
            scaleTouchButtons = ::Org::Allbinary::Game::Layout::GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
            tempGameLayerUtil = ::Org::Allbinary::Game::Layer::Special::TempGameLayerUtil.getInstance()
            @gameGlobals.nodeArray[@gameGlobals.NODE_22250].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_22429].process()
            if @globals.anyKeyProcessorArray[0] == nil
                @globals.anyKeyProcessorArray[0] = ::Org::Allbinary::Game::Input::GameInputProcessor.getInstance()
            end
            ::Org::Allbinary::Game::Input::GameInputProcessorUtil.init(@globals.inputProcessorArray)
            ::Org::Allbinary::Game::Input::GameInputProcessorUtil.init(@globals.unmappedInputProcessorArray)
            @logUtil.putF("DepartScene - completed newCanvas is now false", self, @commonStrings.PROCESS)
            @gameGlobalsFactory.newCanvas = false
            @globals.eventListenerInterfaceLastPoint.initialized = true
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.PROCESS, e)
        end
        @logUtil.putF(@commonStrings.END_, self, @commonStrings.PROCESS)
    end
    java_overload :build, 0
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONArray, "org/json/me/JSONArray" unless const_defined?(:JSONArray, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Canvas; autoload :GameGlobalsFactory, "org/allbinary/canvas/GameGlobalsFactory" unless const_defined?(:GameGlobalsFactory, false); end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDExtensionGDNodes, "org/allbinary/game/canvas/GDExtensionGDNodes" unless const_defined?(:GDExtensionGDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :GameInputProcessorUtil, "org/allbinary/game/input/GameInputProcessorUtil" unless const_defined?(:GameInputProcessorUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :GameInputProcessor, "org/allbinary/game/input/GameInputProcessor" unless const_defined?(:GameInputProcessor, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Displayable; module Canvas; autoload :AllBinaryGameCanvas, "org/allbinary/game/displayable/canvas/AllBinaryGameCanvas" unless const_defined?(:AllBinaryGameCanvas, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNode, "org/allbinary/game/layout/GDNode" unless const_defined?(:GDNode, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :TempGameLayerUtil, "org/allbinary/game/layer/special/TempGameLayerUtil" unless const_defined?(:TempGameLayerUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; module Event; autoload :DisplayChangeEvent, "org/allbinary/graphics/displayable/event/DisplayChangeEvent" unless const_defined?(:DisplayChangeEvent, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; module Event; autoload :DisplayChangeEventHandler, "org/allbinary/graphics/displayable/event/DisplayChangeEventHandler" unless const_defined?(:DisplayChangeEventHandler, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; module Event; autoload :DisplayChangeEventListener, "org/allbinary/graphics/displayable/event/DisplayChangeEventListener" unless const_defined?(:DisplayChangeEventListener, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :CollidableCompositeLayer, "org/allbinary/game/layer/CollidableCompositeLayer" unless const_defined?(:CollidableCompositeLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :BaseGDNodeStats, "org/allbinary/game/layout/BaseGDNodeStats" unless const_defined?(:BaseGDNodeStats, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDInitialVariables, "org/allbinary/game/layout/GDInitialVariables" unless const_defined?(:GDInitialVariables, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNodeStatsFactory, "org/allbinary/game/layout/GDNodeStatsFactory" unless const_defined?(:GDNodeStatsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObjectStrings, "org/allbinary/game/layout/GDObjectStrings" unless const_defined?(:GDObjectStrings, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Rand; autoload :MyRandomFactory, "org/allbinary/game/rand/MyRandomFactory" unless const_defined?(:MyRandomFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :SmallBasicColorCacheFactory, "org/allbinary/graphics/color/SmallBasicColorCacheFactory" unless const_defined?(:SmallBasicColorCacheFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorUtil, "org/allbinary/graphics/color/BasicColorUtil" unless const_defined?(:BasicColorUtil, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :MyCanvas, "org/allbinary/graphics/displayable/MyCanvas" unless const_defined?(:MyCanvas, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :MotionGestureInput, "org/allbinary/input/motion/gesture/MotionGestureInput" unless const_defined?(:MotionGestureInput, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :TouchMotionGestureFactory, "org/allbinary/input/motion/gesture/TouchMotionGestureFactory" unless const_defined?(:TouchMotionGestureFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :BaseMotionGestureEventListener, "org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener" unless const_defined?(:BaseMotionGestureEventListener, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :MotionGestureEvent, "org/allbinary/input/motion/gesture/observer/MotionGestureEvent" unless const_defined?(:MotionGestureEvent, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Util; module Event; autoload :AllBinaryEventObject, "org/allbinary/logic/util/event/AllBinaryEventObject" unless const_defined?(:AllBinaryEventObject, false); end; end; end; end; end
module ::Org; module Allbinary; module ThreadPackage; autoload :NullRunnable, "org/allbinary/thread/NullRunnable" unless const_defined?(:NullRunnable, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; autoload :TsUtil, "org/allbinary/TsUtil" unless const_defined?(:TsUtil, false); end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false); end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :SmallIntegerSingletonFactory, "org/allbinary/logic/math/SmallIntegerSingletonFactory" unless const_defined?(:SmallIntegerSingletonFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end
autoload :GD1GDObjectsFactory, "org/allbinary/game/canvas/GD1GDObjectsFactory" unless const_defined?(:GD1GDObjectsFactory, false)
autoload :GD1Game0CreateInstance, "org/allbinary/game/canvas/GD1Game0CreateInstance" unless const_defined?(:GD1Game0CreateInstance, false)
autoload :GD1Game1CreateInstance, "org/allbinary/game/canvas/GD1Game1CreateInstance" unless const_defined?(:GD1Game1CreateInstance, false)
autoload :GD1Game2CreateInstance, "org/allbinary/game/canvas/GD1Game2CreateInstance" unless const_defined?(:GD1Game2CreateInstance, false)
autoload :GD1Game3CreateInstance, "org/allbinary/game/canvas/GD1Game3CreateInstance" unless const_defined?(:GD1Game3CreateInstance, false)
autoload :GD1Game4CreateInstance, "org/allbinary/game/canvas/GD1Game4CreateInstance" unless const_defined?(:GD1Game4CreateInstance, false)
autoload :GD1LayoutUtil, "org/allbinary/game/canvas/GD1LayoutUtil" unless const_defined?(:GD1LayoutUtil, false)
autoload :GD1SpecialAnimationActionGDNodes, "org/allbinary/game/canvas/GD1SpecialAnimationActionGDNodes" unless const_defined?(:GD1SpecialAnimationActionGDNodes, false)
autoload :GD1SpecialAnimationConditionGDNodes, "org/allbinary/game/canvas/GD1SpecialAnimationConditionGDNodes" unless const_defined?(:GD1SpecialAnimationConditionGDNodes, false)
autoload :GD1SpecialAnimationExternalActionGDNodes, "org/allbinary/game/canvas/GD1SpecialAnimationExternalActionGDNodes" unless const_defined?(:GD1SpecialAnimationExternalActionGDNodes, false)
autoload :GD1SpecialAnimationExternalConditionGDNodes, "org/allbinary/game/canvas/GD1SpecialAnimationExternalConditionGDNodes" unless const_defined?(:GD1SpecialAnimationExternalConditionGDNodes, false)
autoload :GD1SpecialAnimationExternalEventGDNodes, "org/allbinary/game/canvas/GD1SpecialAnimationExternalEventGDNodes" unless const_defined?(:GD1SpecialAnimationExternalEventGDNodes, false)
autoload :GD1SpecialAnimationExternalLayoutGDNodes, "org/allbinary/game/canvas/GD1SpecialAnimationExternalLayoutGDNodes" unless const_defined?(:GD1SpecialAnimationExternalLayoutGDNodes, false)
autoload :GD1SpecialAnimationExternalObjectEventGDNodes, "org/allbinary/game/canvas/GD1SpecialAnimationExternalObjectEventGDNodes" unless const_defined?(:GD1SpecialAnimationExternalObjectEventGDNodes, false)
autoload :GD1SpecialAnimationExternalOtherEventGDNodes, "org/allbinary/game/canvas/GD1SpecialAnimationExternalOtherEventGDNodes" unless const_defined?(:GD1SpecialAnimationExternalOtherEventGDNodes, false)
autoload :GD1SpecialAnimationGDResources, "org/allbinary/game/canvas/GD1SpecialAnimationGDResources" unless const_defined?(:GD1SpecialAnimationGDResources, false)
autoload :GD1SpecialAnimationGlobals, "org/allbinary/game/canvas/GD1SpecialAnimationGlobals" unless const_defined?(:GD1SpecialAnimationGlobals, false)
autoload :GD1SpecialAnimationImageResources, "org/allbinary/game/canvas/GD1SpecialAnimationImageResources" unless const_defined?(:GD1SpecialAnimationImageResources, false)
autoload :GD1SpecialAnimationObjectEventGDNodes, "org/allbinary/game/canvas/GD1SpecialAnimationObjectEventGDNodes" unless const_defined?(:GD1SpecialAnimationObjectEventGDNodes, false)
autoload :GD1SpecialAnimationOtherEventGDNodes, "org/allbinary/game/canvas/GD1SpecialAnimationOtherEventGDNodes" unless const_defined?(:GD1SpecialAnimationOtherEventGDNodes, false)
autoload :GD1SpecialAnimationTouchImageResources, "org/allbinary/game/canvas/GD1SpecialAnimationTouchImageResources" unless const_defined?(:GD1SpecialAnimationTouchImageResources, false)
autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false)
autoload :GDGlobalSpecialAnimationImageResources, "org/allbinary/game/canvas/GDGlobalSpecialAnimationImageResources" unless const_defined?(:GDGlobalSpecialAnimationImageResources, false)
autoload :GDGlobalsGDObjectsFactory, "org/allbinary/game/canvas/GDGlobalsGDObjectsFactory" unless const_defined?(:GDGlobalsGDObjectsFactory, false)
autoload :GDGlobalsGDResources, "org/allbinary/game/canvas/GDGlobalsGDResources" unless const_defined?(:GDGlobalsGDResources, false)

end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
