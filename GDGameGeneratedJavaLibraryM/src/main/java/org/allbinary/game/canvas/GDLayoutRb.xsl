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
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayout</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#layoutName=Phase1
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/canvas/GDSpecialAnimation"

module ::Org; module Allbinary; module Game; module Canvas

#Layout name=Phase1
class GD0SpecialAnimation &lt; GDSpecialAnimation
    attr_accessor :nullUtil, :arrayUtil, :pointFactory, :rectangleCollisionUtil, :gameTickTimeDelayHelper, :gdNodeStatsFactory, :stringBuilder, :gdNodes, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :gdGlobalsSpecialAnimation, :globals, :builder, :touchMotionGestureFactory, :clear

    def jfields_org_allbinary_game_canvas_GD0SpecialAnimation
        @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
        @arrayUtil = ::Org::Allbinary::Util::ArrayUtil.getInstance()
        @pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
        @rectangleCollisionUtil = ::Org::Allbinary::MathPackage::RectangleCollisionUtil.getInstance()
        @gameTickTimeDelayHelper = ::Org::Allbinary::TimePackage::GameTickTimeDelayHelperFactory.getInstance()
        @gdNodeStatsFactory = ::Org::Allbinary::Game::Layout::GDNodeStatsFactory.getInstance()
        @stringBuilder = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        @gdNodes = ::Org::Allbinary::Game::Layout::GDNodeUtil.getInstance().getOrCreateInstance(0)
        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        @gameGlobals = GDGameGlobals.getInstance()
        @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
        @gdGlobalsSpecialAnimation = GDGlobalsSpecialAnimation.getInstance()
        @globals = nil unless instance_variable_defined?(:@globals)
        @builder = nil unless instance_variable_defined?(:@builder)
        @touchMotionGestureFactory = ::Org::Allbinary::Input::Motion::Gesture::TouchMotionGestureFactory.getInstance()
        @clear = false
    end
    

    # throws Exception
    def self.getInstance_j2(abCanvas, allBinaryGameLayerManager)
        abToGBUtil = ABToGBUtil.getInstance()
        abToGBUtil.abCanvas = abCanvas
        abToGBUtil.allBinaryGameLayerManager = allBinaryGameLayerManager
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD0SpecialAnimation.new()
        else
            myInstance = @@instance
            myInstance.reinitInstances()
        end
        return @@instance
    end
    

    def self.getInstance_j0()
        return @@instance
    end

    def self.getInstance(*java_overload_args)
        return getInstance_j2(*java_overload_args) if java_overload_args.length == 2
        return getInstance_j0(*java_overload_args) if java_overload_args.length == 0
        raise ArgumentError, "No method getInstance takes #{java_overload_args.length} arguments"
    end
    

    def initialize()
        super()
        jfields_org_allbinary_game_canvas_GD0SpecialAnimation
        @logUtil.putF(@commonStrings.START, self, @commonStrings.CONSTRUCTOR)
        scale = GD0LayoutUtil.getInstance().scale
        scaleLayout = 1
        scaleTouchButtons = 1.0
        @gdNodeStatsFactory.reset()
        @globals = GD0SpecialAnimationGlobals.getInstanceOrCreate()
        GD0GDObjectsFactory.getInstanceOrCreate()
        @builder = GD0SpecialAnimationBuilder.new()
        @gdNodeStatsFactory.log(@stringBuilder, self)
        @logUtil.putF(@commonStrings.END_, self, @commonStrings.CONSTRUCTOR)
    end
    

    # throws Exception
    def processMotionEvents()
        motionEventList = @globals.motionEventListOfList[@globals.processingMotionEventListIndex]
        motionEventSize = motionEventList.size()
        motionGestureEvent = nil
        motionGestureInput = nil
        pressedAlready = false
        index = 0
        while index &lt; motionEventSize
            motionGestureEvent = motionEventList.get(index)
            motionGestureInput = motionGestureEvent.getMotionGesture()
            if motionGestureInput == @touchMotionGestureFactory.PRESSED
                @globals.lastMotionGestureInput = motionGestureInput
                pressedAlready = true
            elsif motionGestureInput == @touchMotionGestureFactory.RELEASED
                if pressedAlready
                    motionEventSize = index
                    break
                end
                @globals.lastMotionGestureInput = motionGestureInput
            end
            @globals.lastPointGDNode.processMotion(motionGestureEvent, @globals.lastMotionGestureInput)
            @globals.mouseButtonGDNode_19564.processMotion(motionGestureEvent, @globals.lastMotionGestureInput)
            if motionGestureInput == @touchMotionGestureFactory.RELEASED
                @globals.mouseButtonGDNode_19564.processReleased()
            end
            index += 1
        end
        index = 0
        while index &lt; motionEventSize
            motionEventList.removeAt(0)
            index += 1
        end
        scrollingMotionEventList = @globals.scrollingMotionEventListOfList[@globals.processingMotionEventListIndex]
        motionEventSize = scrollingMotionEventList.size()
        pressedAlready = false
        index = 0
        while index &lt; motionEventSize
            motionGestureEvent = scrollingMotionEventList.get(index)
            motionGestureInput = motionGestureEvent.getMotionGesture()
            if motionGestureInput == @touchMotionGestureFactory.PRESSED
                @globals.lastMotionGestureInput = motionGestureInput
                pressedAlready = true
            elsif motionGestureInput == @touchMotionGestureFactory.RELEASED
                if pressedAlready
                    motionEventSize = index
                    break
                end
                @globals.lastScrollingMotionGestureInput = motionGestureInput
            end
            index += 1
        end
        index = 0
        while index &lt; motionEventSize
            scrollingMotionEventList.removeAt(0)
            index += 1
        end
    end
    java_overload :processMotionEvents, 0
    

    def process()
        begin
            @gdUtil.globalsGameTickTimeDelayHelper.loop()
            if @globals.processingMotionEventListIndex == 0
                @globals.processingMotionEventListIndex = 1
                @globals.inUseMotionEventListIndex = 0
            else
                @globals.processingMotionEventListIndex = 0
                @globals.inUseMotionEventListIndex = 1
            end
            if @globals.processingScrollingMotionEventListIndex == 0
                @globals.processingScrollingMotionEventListIndex = 1
                @globals.inUseScrollingMotionEventListIndex = 0
            else
                @globals.processingScrollingMotionEventListIndex = 0
                @globals.inUseScrollingMotionEventListIndex = 1
            end
            self.processMotionEvents()
            @gdNodes.process()
            @gdGlobalsSpecialAnimation.process(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_18188].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_18241].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_18301].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_18375].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_19236].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_19296].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_19356].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_19416].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_19476].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_19559].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_19883].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_19906].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_19968].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_20030].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_20121].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_20144].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_20258].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_20354].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_20432].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_20497].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_20520].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_20603].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_20699].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_20722].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_20805].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_20877].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_20991].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_21014].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_21072].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_21095].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_21172].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_21241].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_21267].process()
            size = 0
            if @globals.Invader1GDGameLayerList.objectArray != @nullUtil.NULL_OBJECT_ARRAY
                size = @globals.Invader1GDGameLayerList.size()
                gameLayer = nil
                index = 0
                while index &lt; size
                    gameLayer = (@globals.Invader1GDGameLayerList.get(index))
                    gameLayer.process(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index += 1
                end
            end
            if @globals.Invader2GDGameLayerList.objectArray != @nullUtil.NULL_OBJECT_ARRAY
                size = @globals.Invader2GDGameLayerList.size()
                gameLayer = nil
                index = 0
                while index &lt; size
                    gameLayer = (@globals.Invader2GDGameLayerList.get(index))
                    gameLayer.process(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                    index += 1
                end
            end
            if @globals.Invader3GDGameLayerList.objectArray != @nullUtil.NULL_OBJECT_ARRAY
                size = @globals.Invader3GDGameLayerList.size()
                gameLayer = nil
                index = 0
                while index &lt; size
                    gameLayer = (@globals.Invader3GDGameLayerList.get(index))
                    gameLayer.process(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index += 1
                end
            end
            if @globals.ShipGDGameLayerList.objectArray != @nullUtil.NULL_OBJECT_ARRAY
                size = @globals.ShipGDGameLayerList.size()
                gameLayer = nil
                index = 0
                while index &lt; size
                    gameLayer = (@globals.ShipGDGameLayerList.get(index))
                    gameLayer.process(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index += 1
                end
            end
            if @globals.BackgroundGDGameLayerList.objectArray != @nullUtil.NULL_OBJECT_ARRAY
                size = @globals.BackgroundGDGameLayerList.size()
                gameLayer = nil
                index = 0
                while index &lt; size
                    gameLayer = (@globals.BackgroundGDGameLayerList.get(index))
                    gameLayer.process(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index += 1
                end
            end
            if @globals.BulletGDGameLayerList.objectArray != @nullUtil.NULL_OBJECT_ARRAY
                removeList = ::Org::Allbinary::Util::BasicArrayListD.new()
                size = @globals.BulletGDGameLayerList.size()
                index = 0
                while index &lt; size
                    if @globals.destroyOutsideBehavior.process(@globals.BulletGDGameLayerList, index, @globals.graphics)
                        removeList.add(@globals.BulletGDGameLayerList.get(index))
                    end
                    index += 1
                end
                gdGameLayer = nil
                index = 0
                while index &lt; removeList.size()
                    gdGameLayer = removeList.get(index)
                    gdGameLayer.setDestroyed(true)
                    index += 1
                end
                size = @globals.BulletGDGameLayerList.size()
                gameLayer = nil
                index = 0
                while index &lt; size
                    gameLayer = (@globals.BulletGDGameLayerList.get(index))
                    gameLayer.process(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index += 1
                end
            end
            if @globals.LeftGDGameLayerList.objectArray != @nullUtil.NULL_OBJECT_ARRAY
                size = @globals.LeftGDGameLayerList.size()
                gameLayer = nil
                index = 0
                while index &lt; size
                    gameLayer = (@globals.LeftGDGameLayerList.get(index))
                    gameLayer.process(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index += 1
                end
            end
            if @globals.RightGDGameLayerList.objectArray != @nullUtil.NULL_OBJECT_ARRAY
                size = @globals.RightGDGameLayerList.size()
                gameLayer = nil
                index = 0
                while index &lt; size
                    gameLayer = (@globals.RightGDGameLayerList.get(index))
                    gameLayer.process(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index += 1
                end
            end
            if @globals.FireGDGameLayerList.objectArray != @nullUtil.NULL_OBJECT_ARRAY
                size = @globals.FireGDGameLayerList.size()
                gameLayer = nil
                index = 0
                while index &lt; size
                    gameLayer = (@globals.FireGDGameLayerList.get(index))
                    gameLayer.process(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index += 1
                end
            end
            if @globals.ScoreTEXTGDGameLayerList.objectArray != @nullUtil.NULL_OBJECT_ARRAY
                size = @globals.ScoreTEXTGDGameLayerList.size()
                gameLayer = nil
                index = 0
                while index &lt; size
                    gameLayer = (@globals.ScoreTEXTGDGameLayerList.get(index))
                    gameLayer.process(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index += 1
                end
            end
            if @globals.ScoreNUMGDGameLayerList.objectArray != @nullUtil.NULL_OBJECT_ARRAY
                size = @globals.ScoreNUMGDGameLayerList.size()
                gameLayer = nil
                index = 0
                while index &lt; size
                    gameLayer = (@globals.ScoreNUMGDGameLayerList.get(index))
                    gameLayer.process(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index += 1
                end
            end
            if @globals.UFOGDGameLayerList.objectArray != @nullUtil.NULL_OBJECT_ARRAY
                removeList = ::Org::Allbinary::Util::BasicArrayListD.new()
                size = @globals.UFOGDGameLayerList.size()
                index = 0
                while index &lt; size
                    if @globals.destroyOutsideBehavior.process(@globals.UFOGDGameLayerList, index, @globals.graphics)
                        removeList.add(@globals.UFOGDGameLayerList.get(index))
                    end
                    index += 1
                end
                gdGameLayer = nil
                index = 0
                while index &lt; removeList.size()
                    gdGameLayer = removeList.get(index)
                    gdGameLayer.setDestroyed(true)
                    index += 1
                end
                size = @globals.UFOGDGameLayerList.size()
                gameLayer = nil
                index = 0
                while index &lt; size
                    gameLayer = (@globals.UFOGDGameLayerList.get(index))
                    gameLayer.process(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index += 1
                end
            end
            if @globals.BombGDGameLayerList.objectArray != @nullUtil.NULL_OBJECT_ARRAY
                size = @globals.BombGDGameLayerList.size()
                gameLayer = nil
                index = 0
                while index &lt; size
                    gameLayer = (@globals.BombGDGameLayerList.get(index))
                    gameLayer.process(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index += 1
                end
            end
            if @globals.CountGDGameLayerList.objectArray != @nullUtil.NULL_OBJECT_ARRAY
                size = @globals.CountGDGameLayerList.size()
                gameLayer = nil
                index = 0
                while index &lt; size
                    gameLayer = (@globals.CountGDGameLayerList.get(index))
                    gameLayer.process(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index += 1
                end
            end
            if @globals.BombTextNUMGDGameLayerList.objectArray != @nullUtil.NULL_OBJECT_ARRAY
                size = @globals.BombTextNUMGDGameLayerList.size()
                gameLayer = nil
                index = 0
                while index &lt; size
                    gameLayer = (@globals.BombTextNUMGDGameLayerList.get(index))
                    gameLayer.process(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index += 1
                end
            end
            if @globals.BaseGDGameLayerList.objectArray != @nullUtil.NULL_OBJECT_ARRAY
                size = @globals.BaseGDGameLayerList.size()
                gameLayer = nil
                index = 0
                while index &lt; size
                    gameLayer = (@globals.BaseGDGameLayerList.get(index))
                    gameLayer.process(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index += 1
                end
            end
            @gdUtil.globalsGameTickTimeDelayHelper.lastStartTime = @gameTickTimeDelayHelper.startTime
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.PROCESS, e)
        end
    end
    java_overload :process, 0
    

    def paint(graphics, x, y)
        basicColorUtil = ::Org::Allbinary::Graphics::Color::BasicColorSetUtil.getInstance()
        basicColorUtil.setBasicColorP3(graphics, ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().RED, ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().RED.to_i)
        self.textObjectText5(x, y)
        self.textObjectText6(x, y)
        self.textObjectText7(x, y)
        self.textObjectText8(x, y)
    end
    java_overload :paint, 3, -&gt; { [::Javax::Microedition::Lcdui::Graphics, nil, nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) &amp;&amp; java_overload_args[1].is_a?(::Integer) &amp;&amp; java_overload_args[2].is_a?(::Integer) end
    

    def textObjectText5(x, y)
        _CountSize = @globals.CountRectangleList.size()
        if _CountSize != 0
            _CountGDGameLayer = @globals.CountGDGameLayerList.get(0)
            _CountGDobject = _CountGDGameLayer.gdObject
            _CountX = x + _CountGDobject.xP
            _CountY = y + _CountGDobject.yP
            _CountRectangle = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(_CountX, _CountY), _CountGDobject.Width(@globals.graphics), _CountGDobject.Height(@globals.graphics))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            @globals.CountRectangleList.add(_CountRectangle)
        end
    end
    java_overload :textObjectText5, 2, -&gt; { [nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) end
    

    def textObjectText6(x, y)
        _ScoreNUMSize = @globals.ScoreNUMRectangleList.size()
        if _ScoreNUMSize != 0
            _ScoreNUMGDGameLayer = @globals.ScoreNUMGDGameLayerList.get(0)
            _ScoreNUMGDobject = _ScoreNUMGDGameLayer.gdObject
            _ScoreNUMX = x + _ScoreNUMGDobject.xP
            _ScoreNUMY = y + _ScoreNUMGDobject.yP
            _ScoreNUMRectangle = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(_ScoreNUMX, _ScoreNUMY), _ScoreNUMGDobject.Width(@globals.graphics), _ScoreNUMGDobject.Height(@globals.graphics))
            @globals.ScoreNUMRectangleList.add(_ScoreNUMRectangle)
        end
    end
    java_overload :textObjectText6, 2, -&gt; { [nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) end
    

    def textObjectText7(x, y)
        _ScoreTEXTSize = @globals.ScoreTEXTRectangleList.size()
        if _ScoreTEXTSize != 0
            _ScoreTEXTGDGameLayer = @globals.ScoreTEXTGDGameLayerList.get(0)
            _ScoreTEXTGDobject = _ScoreTEXTGDGameLayer.gdObject
            _ScoreTEXTX = x + _ScoreTEXTGDobject.xP
            _ScoreTEXTY = y + _ScoreTEXTGDobject.yP
            _ScoreTEXTRectangle = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(_ScoreTEXTX, _ScoreTEXTY), _ScoreTEXTGDobject.Width(@globals.graphics), _ScoreTEXTGDobject.Height(@globals.graphics))
            @globals.ScoreTEXTRectangleList.add(_ScoreTEXTRectangle)
        end
    end
    java_overload :textObjectText7, 2, -&gt; { [nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) end
    

    def textObjectText8(x, y)
        _BombTextNUMSize = @globals.BombTextNUMRectangleList.size()
        if _BombTextNUMSize != 0
            _BombTextNUMGDGameLayer = @globals.BombTextNUMGDGameLayerList.get(0)
            _BombTextNUMGDobject = _BombTextNUMGDGameLayer.gdObject
            _BombTextNUMX = x + _BombTextNUMGDobject.xP
            _BombTextNUMY = y + _BombTextNUMGDobject.yP
            _BombTextNUMRectangle = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(_BombTextNUMX, _BombTextNUMY), _BombTextNUMGDobject.Width(@globals.graphics), _BombTextNUMGDobject.Height(@globals.graphics))
            @globals.BombTextNUMRectangleList.add(_BombTextNUMRectangle)
        end
    end
    java_overload :textObjectText8, 2, -&gt; { [nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) end
    

    def open()
        ::Org::Allbinary::Input::Motion::Gesture::Observer::BasicMotionGesturesHandler.getInstance().addListenerInterface(@globals.eventListenerInterfaceLastPoint)
        ::Org::Allbinary::Input::Motion::Gesture::Observer::MovedMotionGesturesHandler.getInstance().addListenerInterface(@globals.eventListenerInterfaceLastPoint)
        ::Org::Allbinary::Input::Motion::Gesture::Observer::ScrolledMotionGesturesHandler.getInstance().addListenerInterface(@globals.eventListenerInterfaceLastPoint)
        ::Org::Allbinary::Game::Layer::Form::GDFormInputProcessor.getInstance().open()
    end
    java_overload :open, 0
    

    def close()
        ::Org::Allbinary::Game::Layer::Form::GDFormInputProcessor.getInstance().close()
        ::Org::Allbinary::Input::Motion::Gesture::Observer::MovedMotionGesturesHandler.getInstance().removeListener(@globals.eventListenerInterfaceLastPoint)
        ::Org::Allbinary::Input::Motion::Gesture::Observer::BasicMotionGesturesHandler.getInstance().removeListener(@globals.eventListenerInterfaceLastPoint)
        ::Org::Allbinary::Input::Motion::Gesture::Observer::ScrolledMotionGesturesHandler.getInstance().removeListener(@globals.eventListenerInterfaceLastPoint)
        motionEventListOfList = @globals.motionEventListOfList
        size = motionEventListOfList.length
        index = 0
        while index &lt; size
            motionEventList = motionEventListOfList[index]
            motionEventList.clear()
            index += 1
        end
        @globals.lastMotionGestureInput = @touchMotionGestureFactory.NO_MOTION
    end
    java_overload :close, 0
    

    # throws Exception
    def reinitInstances()
        if !(@clear)
            return
        end
        @globals.reset()
        abToGBUtil = ABToGBUtil.getInstance()
        allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
        size = 0
        gameLayer = nil
        size = @globals.ShipGDInstanceGDGameLayerList.size()
        index = 0
        while index &lt; size
            gameLayer = @globals.ShipGDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
            index += 1
        end
        @globals.ShipGDGameLayerList.addAllList(@globals.ShipGDInstanceGDGameLayerList)
        size = @globals.BackgroundGDInstanceGDGameLayerList.size()
        index = 0
        while index &lt; size
            gameLayer = @globals.BackgroundGDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
            index += 1
        end
        @globals.BackgroundGDGameLayerList.addAllList(@globals.BackgroundGDInstanceGDGameLayerList)
        size = @globals.LeftGDInstanceGDGameLayerList.size()
        index = 0
        while index &lt; size
            gameLayer = @globals.LeftGDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
            index += 1
        end
        @globals.LeftGDGameLayerList.addAllList(@globals.LeftGDInstanceGDGameLayerList)
        size = @globals.RightGDInstanceGDGameLayerList.size()
        index = 0
        while index &lt; size
            gameLayer = @globals.RightGDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
            index += 1
        end
        @globals.RightGDGameLayerList.addAllList(@globals.RightGDInstanceGDGameLayerList)
        size = @globals.FireGDInstanceGDGameLayerList.size()
        index = 0
        while index &lt; size
            gameLayer = @globals.FireGDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
            index += 1
        end
        @globals.FireGDGameLayerList.addAllList(@globals.FireGDInstanceGDGameLayerList)
        size = @globals.ScoreTEXTGDInstanceGDGameLayerList.size()
        index = 0
        while index &lt; size
            gameLayer = @globals.ScoreTEXTGDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
            index += 1
        end
        @globals.ScoreTEXTGDGameLayerList.addAllList(@globals.ScoreTEXTGDInstanceGDGameLayerList)
        size = @globals.ScoreNUMGDInstanceGDGameLayerList.size()
        index = 0
        while index &lt; size
            gameLayer = @globals.ScoreNUMGDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
            index += 1
        end
        @globals.ScoreNUMGDGameLayerList.addAllList(@globals.ScoreNUMGDInstanceGDGameLayerList)
        size = @globals.CountGDInstanceGDGameLayerList.size()
        index = 0
        while index &lt; size
            gameLayer = @globals.CountGDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
            index += 1
        end
        @globals.CountGDGameLayerList.addAllList(@globals.CountGDInstanceGDGameLayerList)
        size = @globals.BombTextNUMGDInstanceGDGameLayerList.size()
        index = 0
        while index &lt; size
            gameLayer = @globals.BombTextNUMGDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
            index += 1
        end
        @globals.BombTextNUMGDGameLayerList.addAllList(@globals.BombTextNUMGDInstanceGDGameLayerList)
        @builder.build()
        @logUtil.putF("This layout should not be the highscore layout", self, @commonStrings.PROCESS)
        @globals.highscoreSubmissionComplete = false
        @clear = false
    end
    java_overload :reinitInstances, 0
    

    def reset()
        @clear = true
        ::Org::Allbinary::Game::Layer::Form::GDFormInputProcessor.getInstance().reset()
        @globals.Invader1GDGameLayerList.clear()
        @globals.Invader1CacheGDGameLayerList.clear()
        @globals.Invader2GDGameLayerList.clear()
        @globals.Invader2CacheGDGameLayerList.clear()
        @globals.Invader3GDGameLayerList.clear()
        @globals.Invader3CacheGDGameLayerList.clear()
        @globals.ShipGDGameLayerList.clear()
        @globals.ShipCacheGDGameLayerList.clear()
        @globals.BackgroundGDGameLayerList.clear()
        @globals.BackgroundCacheGDGameLayerList.clear()
        @globals.BulletGDGameLayerList.clear()
        @globals.BulletCacheGDGameLayerList.clear()
        @globals.LeftGDGameLayerList.clear()
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        @globals.LeftCacheGDGameLayerList.clear()
        @globals.RightGDGameLayerList.clear()
        @globals.RightCacheGDGameLayerList.clear()
        @globals.FireGDGameLayerList.clear()
        @globals.FireCacheGDGameLayerList.clear()
        @globals.ScoreTEXTGDGameLayerList.clear()
        @globals.ScoreTEXTRectangleList.clear()
        @globals.ScoreTEXTCacheGDGameLayerList.clear()
        @globals.ScoreNUMGDGameLayerList.clear()
        @globals.ScoreNUMRectangleList.clear()
        @globals.ScoreNUMCacheGDGameLayerList.clear()
        @globals.UFOGDGameLayerList.clear()
        @globals.UFOCacheGDGameLayerList.clear()
        @globals.BombGDGameLayerList.clear()
        @globals.BombCacheGDGameLayerList.clear()
        @globals.CountGDGameLayerList.clear()
        @globals.CountRectangleList.clear()
        @globals.CountCacheGDGameLayerList.clear()
        @globals.BombTextNUMGDGameLayerList.clear()
        @globals.BombTextNUMRectangleList.clear()
        @globals.BombTextNUMCacheGDGameLayerList.clear()
        @globals.BaseGDGameLayerList.clear()
        @globals.BaseCacheGDGameLayerList.clear()
        @gdNodes.clear()
    end
    java_overload :reset, 0
    

    def getGlobals()
        return @globals
    end
    java_overload :getGlobals, 0

    def self.instance()
        GD0SpecialAnimation.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD0SpecialAnimation.java_static_fields unless @java_static_fields_started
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
            GD0SpecialAnimation.java_static_fields
            return GD0SpecialAnimation.const_get(name, false) if GD0SpecialAnimation.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONArray, "org/json/me/JSONArray" unless const_defined?(:JSONArray, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
module ::Org; module Allbinary; module Animation; module Special; autoload :SpecialAnimation, "org/allbinary/animation/special/SpecialAnimation" unless const_defined?(:SpecialAnimation, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDExtensionGDNodes, "org/allbinary/game/canvas/GDExtensionGDNodes" unless const_defined?(:GDExtensionGDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; module Event; autoload :RawKeyEventHandler, "org/allbinary/game/input/event/RawKeyEventHandler" unless const_defined?(:RawKeyEventHandler, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Form; autoload :GDFormInputProcessor, "org/allbinary/game/layer/form/GDFormInputProcessor" unless const_defined?(:GDFormInputProcessor, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :BaseGDNodeStats, "org/allbinary/game/layout/BaseGDNodeStats" unless const_defined?(:BaseGDNodeStats, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNode, "org/allbinary/game/layout/GDNode" unless const_defined?(:GDNode, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNodes, "org/allbinary/game/layout/GDNodes" unless const_defined?(:GDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNodeUtil, "org/allbinary/game/layout/GDNodeUtil" unless const_defined?(:GDNodeUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :TempGameLayerUtil, "org/allbinary/game/layer/special/TempGameLayerUtil" unless const_defined?(:TempGameLayerUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNodeStatsFactory, "org/allbinary/game/layout/GDNodeStatsFactory" unless const_defined?(:GDNodeStatsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorFactory, "org/allbinary/graphics/color/BasicColorFactory" unless const_defined?(:BasicColorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorSetUtil, "org/allbinary/graphics/color/BasicColorSetUtil" unless const_defined?(:BasicColorSetUtil, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :MyCanvas, "org/allbinary/graphics/displayable/MyCanvas" unless const_defined?(:MyCanvas, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :MotionGestureInput, "org/allbinary/input/motion/gesture/MotionGestureInput" unless const_defined?(:MotionGestureInput, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :TouchMotionGestureFactory, "org/allbinary/input/motion/gesture/TouchMotionGestureFactory" unless const_defined?(:TouchMotionGestureFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :BasicMotionGesturesHandler, "org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler" unless const_defined?(:BasicMotionGesturesHandler, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :MotionGestureEvent, "org/allbinary/input/motion/gesture/observer/MotionGestureEvent" unless const_defined?(:MotionGestureEvent, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :MovedMotionGesturesHandler, "org/allbinary/input/motion/gesture/observer/MovedMotionGesturesHandler" unless const_defined?(:MovedMotionGesturesHandler, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :ScrolledMotionGesturesHandler, "org/allbinary/input/motion/gesture/observer/ScrolledMotionGesturesHandler" unless const_defined?(:ScrolledMotionGesturesHandler, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module MathPackage; autoload :RectangleCollisionUtil, "org/allbinary/math/RectangleCollisionUtil" unless const_defined?(:RectangleCollisionUtil, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :GameTickTimeDelayHelper, "org/allbinary/time/GameTickTimeDelayHelper" unless const_defined?(:GameTickTimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :GameTickTimeDelayHelperFactory, "org/allbinary/time/GameTickTimeDelayHelperFactory" unless const_defined?(:GameTickTimeDelayHelperFactory, false); end; end; end
module ::Org; module Allbinary; module Logic; module Io; module FilePackage; autoload :FileSystem, "org/allbinary/logic/io/file/FileSystem" unless const_defined?(:FileSystem, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; autoload :TsUtil, "org/allbinary/TsUtil" unless const_defined?(:TsUtil, false); end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>autoload :ABToGBUtil, "org/allbinary/game/canvas/ABToGBUtil" unless const_defined?(:ABToGBUtil, false)
autoload :GD0GDObjectsFactory, "org/allbinary/game/canvas/GD0GDObjectsFactory" unless const_defined?(:GD0GDObjectsFactory, false)
autoload :GD0LayoutUtil, "org/allbinary/game/canvas/GD0LayoutUtil" unless const_defined?(:GD0LayoutUtil, false)
autoload :GD0SpecialAnimationBuilder, "org/allbinary/game/canvas/GD0SpecialAnimationBuilder" unless const_defined?(:GD0SpecialAnimationBuilder, false)
autoload :GD0SpecialAnimationGlobals, "org/allbinary/game/canvas/GD0SpecialAnimationGlobals" unless const_defined?(:GD0SpecialAnimationGlobals, false)
autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false)
autoload :GDGlobalsSpecialAnimation, "org/allbinary/game/canvas/GDGlobalsSpecialAnimation" unless const_defined?(:GDGlobalsSpecialAnimation, false)
autoload :GDSceneGlobals, "org/allbinary/game/canvas/GDSceneGlobals" unless const_defined?(:GDSceneGlobals, false)

begin
    GD0SpecialAnimation.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>#layoutName=Title
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/canvas/GDSpecialAnimation"

module ::Org; module Allbinary; module Game; module Canvas

#Layout name=Title
class GD1SpecialAnimation &lt; GDSpecialAnimation
    attr_accessor :nullUtil, :arrayUtil, :pointFactory, :rectangleCollisionUtil, :gameTickTimeDelayHelper, :gdNodeStatsFactory, :stringBuilder, :gdNodes, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :gdGlobalsSpecialAnimation, :globals, :builder, :touchMotionGestureFactory, :clear

    def jfields_org_allbinary_game_canvas_GD1SpecialAnimation
        @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
        @arrayUtil = ::Org::Allbinary::Util::ArrayUtil.getInstance()
        @pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
        @rectangleCollisionUtil = ::Org::Allbinary::MathPackage::RectangleCollisionUtil.getInstance()
        @gameTickTimeDelayHelper = ::Org::Allbinary::TimePackage::GameTickTimeDelayHelperFactory.getInstance()
        @gdNodeStatsFactory = ::Org::Allbinary::Game::Layout::GDNodeStatsFactory.getInstance()
        @stringBuilder = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        @gdNodes = ::Org::Allbinary::Game::Layout::GDNodeUtil.getInstance().getOrCreateInstance(1)
        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        @gameGlobals = GDGameGlobals.getInstance()
        @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
        @gdGlobalsSpecialAnimation = GDGlobalsSpecialAnimation.getInstance()
        @globals = nil unless instance_variable_defined?(:@globals)
        @builder = nil unless instance_variable_defined?(:@builder)
        @touchMotionGestureFactory = ::Org::Allbinary::Input::Motion::Gesture::TouchMotionGestureFactory.getInstance()
        @clear = false
    end
    

    # throws Exception
    def self.getInstance_j2(abCanvas, allBinaryGameLayerManager)
        abToGBUtil = ABToGBUtil.getInstance()
        abToGBUtil.abCanvas = abCanvas
        abToGBUtil.allBinaryGameLayerManager = allBinaryGameLayerManager
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD1SpecialAnimation.new()
        else
            myInstance = @@instance
            myInstance.reinitInstances()
        end
        return @@instance
    end
    

    def self.getInstance_j0()
        return @@instance
    end

    def self.getInstance(*java_overload_args)
        return getInstance_j2(*java_overload_args) if java_overload_args.length == 2
        return getInstance_j0(*java_overload_args) if java_overload_args.length == 0
        raise ArgumentError, "No method getInstance takes #{java_overload_args.length} arguments"
    end
    

    def initialize()
        super()
        jfields_org_allbinary_game_canvas_GD1SpecialAnimation
        @logUtil.putF(@commonStrings.START, self, @commonStrings.CONSTRUCTOR)
        scale = GD1LayoutUtil.getInstance().scale
        scaleLayout = 1
        scaleTouchButtons = ::Org::Allbinary::Game::Layout::GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
        @gdNodeStatsFactory.reset()
        @globals = GD1SpecialAnimationGlobals.getInstanceOrCreate()
        GD1GDObjectsFactory.getInstanceOrCreate()
        @builder = GD1SpecialAnimationBuilder.new()
        @gdNodeStatsFactory.log(@stringBuilder, self)
        @logUtil.putF(@commonStrings.END_, self, @commonStrings.CONSTRUCTOR)
    end
    

    # throws Exception
    def processMotionEvents()
        motionEventList = @globals.motionEventListOfList[@globals.processingMotionEventListIndex]
        motionEventSize = motionEventList.size()
        motionGestureEvent = nil
        motionGestureInput = nil
        pressedAlready = false
        index = 0
        while index &lt; motionEventSize
            motionGestureEvent = motionEventList.get(index)
            motionGestureInput = motionGestureEvent.getMotionGesture()
            if motionGestureInput == @touchMotionGestureFactory.PRESSED
                @globals.lastMotionGestureInput = motionGestureInput
                pressedAlready = true
            elsif motionGestureInput == @touchMotionGestureFactory.RELEASED
                if pressedAlready
                    motionEventSize = index
                    break
                end
                @globals.lastMotionGestureInput = motionGestureInput
            end
            @globals.lastPointGDNode.processMotion(motionGestureEvent, @globals.lastMotionGestureInput)
            @globals.mouseButtonGDNode_22392.processMotion(motionGestureEvent, @globals.lastMotionGestureInput)
            if motionGestureInput == @touchMotionGestureFactory.RELEASED
                @globals.mouseButtonGDNode_22392.processReleased()
            end
            index += 1
        end
        index = 0
        while index &lt; motionEventSize
            motionEventList.removeAt(0)
            index += 1
        end
        scrollingMotionEventList = @globals.scrollingMotionEventListOfList[@globals.processingMotionEventListIndex]
        motionEventSize = scrollingMotionEventList.size()
        pressedAlready = false
        index = 0
        while index &lt; motionEventSize
            motionGestureEvent = scrollingMotionEventList.get(index)
            motionGestureInput = motionGestureEvent.getMotionGesture()
            if motionGestureInput == @touchMotionGestureFactory.PRESSED
                @globals.lastMotionGestureInput = motionGestureInput
                pressedAlready = true
            elsif motionGestureInput == @touchMotionGestureFactory.RELEASED
                if pressedAlready
                    motionEventSize = index
                    break
                end
                @globals.lastScrollingMotionGestureInput = motionGestureInput
            end
            index += 1
        end
        index = 0
        while index &lt; motionEventSize
            scrollingMotionEventList.removeAt(0)
            index += 1
        end
    end
    java_overload :processMotionEvents, 0
    

    def process()
        begin
            @gdUtil.globalsGameTickTimeDelayHelper.loop()
            if @globals.processingMotionEventListIndex == 0
                @globals.processingMotionEventListIndex = 1
                @globals.inUseMotionEventListIndex = 0
            else
                @globals.processingMotionEventListIndex = 0
                @globals.inUseMotionEventListIndex = 1
            end
            if @globals.processingScrollingMotionEventListIndex == 0
                @globals.processingScrollingMotionEventListIndex = 1
                @globals.inUseScrollingMotionEventListIndex = 0
            else
                @globals.processingScrollingMotionEventListIndex = 0
                @globals.inUseScrollingMotionEventListIndex = 1
            end
            self.processMotionEvents()
            @gdNodes.process()
            @gdGlobalsSpecialAnimation.process(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
            @gameGlobals.nodeArray[@gameGlobals.NODE_22250].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_22387].process()
            @gameGlobals.nodeArray[@gameGlobals.NODE_22424].process()
            size = 0
            if @globals.BackgroundGDGameLayerList.objectArray != @nullUtil.NULL_OBJECT_ARRAY
                size = @globals.BackgroundGDGameLayerList.size()
                gameLayer = nil
                index = 0
                while index &lt; size
                    gameLayer = (@globals.BackgroundGDGameLayerList.get(index))
                    gameLayer.process(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index += 1
                end
            end
            if @globals.TitleGDGameLayerList.objectArray != @nullUtil.NULL_OBJECT_ARRAY
                size = @globals.TitleGDGameLayerList.size()
                gameLayer = nil
                index = 0
                while index &lt; size
                    gameLayer = (@globals.TitleGDGameLayerList.get(index))
                    gameLayer.process(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index += 1
                end
            end
            if @globals.Instruction1GDGameLayerList.objectArray != @nullUtil.NULL_OBJECT_ARRAY
                size = @globals.Instruction1GDGameLayerList.size()
                gameLayer = nil
                index = 0
                while index &lt; size
                    gameLayer = (@globals.Instruction1GDGameLayerList.get(index))
                    gameLayer.process(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index += 1
                end
            end
            if @globals.Instruction2GDGameLayerList.objectArray != @nullUtil.NULL_OBJECT_ARRAY
                size = @globals.Instruction2GDGameLayerList.size()
                gameLayer = nil
                index = 0
                while index &lt; size
                    gameLayer = (@globals.Instruction2GDGameLayerList.get(index))
                    gameLayer.process(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index += 1
                end
            end
            if @globals.Instruction1bGDGameLayerList.objectArray != @nullUtil.NULL_OBJECT_ARRAY
                size = @globals.Instruction1bGDGameLayerList.size()
                gameLayer = nil
                index = 0
                while index &lt; size
                    gameLayer = (@globals.Instruction1bGDGameLayerList.get(index))
                    gameLayer.process(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(@gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    index += 1
                end
            end
            @gdUtil.globalsGameTickTimeDelayHelper.lastStartTime = @gameTickTimeDelayHelper.startTime
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.PROCESS, e)
        end
    end
    java_overload :process, 0
    

    def paint(graphics, x, y)
        basicColorUtil = ::Org::Allbinary::Graphics::Color::BasicColorSetUtil.getInstance()
        basicColorUtil.setBasicColorP3(graphics, ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().RED, ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().RED.to_i)
        self.textObjectText1(x, y)
        self.textObjectText2(x, y)
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        self.textObjectText4(x, y)
        self.textObjectText5(x, y)
    end
    java_overload :paint, 3, -&gt; { [::Javax::Microedition::Lcdui::Graphics, nil, nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) &amp;&amp; java_overload_args[1].is_a?(::Integer) &amp;&amp; java_overload_args[2].is_a?(::Integer) end
    

    def textObjectText1(x, y)
        _TitleSize = @globals.TitleRectangleList.size()
        if _TitleSize != 0
            _TitleGDGameLayer = @globals.TitleGDGameLayerList.get(0)
            _TitleGDobject = _TitleGDGameLayer.gdObject
            _TitleX = x + _TitleGDobject.xP
            _TitleY = y + _TitleGDobject.yP
            _TitleRectangle = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(_TitleX, _TitleY), _TitleGDobject.Width(@globals.graphics), _TitleGDobject.Height(@globals.graphics))
            @globals.TitleRectangleList.add(_TitleRectangle)
        end
    end
    java_overload :textObjectText1, 2, -&gt; { [nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) end
    

    def textObjectText2(x, y)
        _Instruction2Size = @globals.Instruction2RectangleList.size()
        if _Instruction2Size != 0
            _Instruction2GDGameLayer = @globals.Instruction2GDGameLayerList.get(0)
            _Instruction2GDobject = _Instruction2GDGameLayer.gdObject
            _Instruction2X = x + _Instruction2GDobject.xP
            _Instruction2Y = y + _Instruction2GDobject.yP
            _Instruction2Rectangle = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(_Instruction2X, _Instruction2Y), _Instruction2GDobject.Width(@globals.graphics), _Instruction2GDobject.Height(@globals.graphics))
            @globals.Instruction2RectangleList.add(_Instruction2Rectangle)
        end
    end
    java_overload :textObjectText2, 2, -&gt; { [nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) end
    

    def textObjectText4(x, y)
        _Instruction1Size = @globals.Instruction1RectangleList.size()
        if _Instruction1Size != 0
            _Instruction1GDGameLayer = @globals.Instruction1GDGameLayerList.get(0)
            _Instruction1GDobject = _Instruction1GDGameLayer.gdObject
            _Instruction1X = x + _Instruction1GDobject.xP
            _Instruction1Y = y + _Instruction1GDobject.yP
            _Instruction1Rectangle = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(_Instruction1X, _Instruction1Y), _Instruction1GDobject.Width(@globals.graphics), _Instruction1GDobject.Height(@globals.graphics))
            @globals.Instruction1RectangleList.add(_Instruction1Rectangle)
        end
    end
    java_overload :textObjectText4, 2, -&gt; { [nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) end
    

    def textObjectText5(x, y)
        _Instruction1bSize = @globals.Instruction1bRectangleList.size()
        if _Instruction1bSize != 0
            _Instruction1bGDGameLayer = @globals.Instruction1bGDGameLayerList.get(0)
            _Instruction1bGDobject = _Instruction1bGDGameLayer.gdObject
            _Instruction1bX = x + _Instruction1bGDobject.xP
            _Instruction1bY = y + _Instruction1bGDobject.yP
            _Instruction1bRectangle = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(_Instruction1bX, _Instruction1bY), _Instruction1bGDobject.Width(@globals.graphics), _Instruction1bGDobject.Height(@globals.graphics))
            @globals.Instruction1bRectangleList.add(_Instruction1bRectangle)
        end
    end
    java_overload :textObjectText5, 2, -&gt; { [nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) end
    

    def open()
        ::Org::Allbinary::Input::Motion::Gesture::Observer::BasicMotionGesturesHandler.getInstance().addListenerInterface(@globals.eventListenerInterfaceLastPoint)
        ::Org::Allbinary::Input::Motion::Gesture::Observer::MovedMotionGesturesHandler.getInstance().addListenerInterface(@globals.eventListenerInterfaceLastPoint)
        ::Org::Allbinary::Input::Motion::Gesture::Observer::ScrolledMotionGesturesHandler.getInstance().addListenerInterface(@globals.eventListenerInterfaceLastPoint)
        ::Org::Allbinary::Game::Layer::Form::GDFormInputProcessor.getInstance().open()
    end
    java_overload :open, 0
    

    def close()
        ::Org::Allbinary::Game::Layer::Form::GDFormInputProcessor.getInstance().close()
        ::Org::Allbinary::Input::Motion::Gesture::Observer::MovedMotionGesturesHandler.getInstance().removeListener(@globals.eventListenerInterfaceLastPoint)
        ::Org::Allbinary::Input::Motion::Gesture::Observer::BasicMotionGesturesHandler.getInstance().removeListener(@globals.eventListenerInterfaceLastPoint)
        ::Org::Allbinary::Input::Motion::Gesture::Observer::ScrolledMotionGesturesHandler.getInstance().removeListener(@globals.eventListenerInterfaceLastPoint)
        motionEventListOfList = @globals.motionEventListOfList
        size = motionEventListOfList.length
        index = 0
        while index &lt; size
            motionEventList = motionEventListOfList[index]
            motionEventList.clear()
            index += 1
        end
        @globals.lastMotionGestureInput = @touchMotionGestureFactory.NO_MOTION
    end
    java_overload :close, 0
    

    # throws Exception
    def reinitInstances()
        if !(@clear)
            return
        end
        @globals.reset()
        abToGBUtil = ABToGBUtil.getInstance()
        allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
        size = 0
        gameLayer = nil
        size = @globals.BackgroundGDInstanceGDGameLayerList.size()
        index = 0
        while index &lt; size
            gameLayer = @globals.BackgroundGDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
            index += 1
        end
        @globals.BackgroundGDGameLayerList.addAllList(@globals.BackgroundGDInstanceGDGameLayerList)
        size = @globals.TitleGDInstanceGDGameLayerList.size()
        index = 0
        while index &lt; size
            gameLayer = @globals.TitleGDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
            index += 1
        end
        @globals.TitleGDGameLayerList.addAllList(@globals.TitleGDInstanceGDGameLayerList)
        size = @globals.Instruction1GDInstanceGDGameLayerList.size()
        index = 0
        while index &lt; size
            gameLayer = @globals.Instruction1GDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
            index += 1
        end
        @globals.Instruction1GDGameLayerList.addAllList(@globals.Instruction1GDInstanceGDGameLayerList)
        size = @globals.Instruction2GDInstanceGDGameLayerList.size()
        index = 0
        while index &lt; size
            gameLayer = @globals.Instruction2GDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
            index += 1
        end
        @globals.Instruction2GDGameLayerList.addAllList(@globals.Instruction2GDInstanceGDGameLayerList)
        size = @globals.Instruction1bGDInstanceGDGameLayerList.size()
        index = 0
        while index &lt; size
            gameLayer = @globals.Instruction1bGDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
            index += 1
        end
        @globals.Instruction1bGDGameLayerList.addAllList(@globals.Instruction1bGDInstanceGDGameLayerList)
        @builder.build()
        @logUtil.putF("This layout should not be the highscore layout", self, @commonStrings.PROCESS)
        @globals.highscoreSubmissionComplete = false
        @clear = false
    end
    java_overload :reinitInstances, 0
    

    def reset()
        @clear = true
        ::Org::Allbinary::Game::Layer::Form::GDFormInputProcessor.getInstance().reset()
        @globals.BackgroundGDGameLayerList.clear()
        @globals.BackgroundCacheGDGameLayerList.clear()
        @globals.TitleGDGameLayerList.clear()
        @globals.TitleRectangleList.clear()
        @globals.TitleCacheGDGameLayerList.clear()
        @globals.Instruction1GDGameLayerList.clear()
        @globals.Instruction1RectangleList.clear()
        @globals.Instruction1CacheGDGameLayerList.clear()
        @globals.Instruction2GDGameLayerList.clear()
        @globals.Instruction2RectangleList.clear()
        @globals.Instruction2CacheGDGameLayerList.clear()
        @globals.Instruction1bGDGameLayerList.clear()
        @globals.Instruction1bRectangleList.clear()
        @globals.Instruction1bCacheGDGameLayerList.clear()
        @gdNodes.clear()
    end
    java_overload :reset, 0
    

    def getGlobals()
        return @globals
    end
    java_overload :getGlobals, 0

    def self.instance()
        GD1SpecialAnimation.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD1SpecialAnimation.java_static_fields unless @java_static_fields_started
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
            GD1SpecialAnimation.java_static_fields
            return GD1SpecialAnimation.const_get(name, false) if GD1SpecialAnimation.const_defined?(name, false)
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONArray, "org/json/me/JSONArray" unless const_defined?(:JSONArray, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
module ::Org; module Allbinary; module Animation; module Special; autoload :SpecialAnimation, "org/allbinary/animation/special/SpecialAnimation" unless const_defined?(:SpecialAnimation, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDExtensionGDNodes, "org/allbinary/game/canvas/GDExtensionGDNodes" unless const_defined?(:GDExtensionGDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; module Event; autoload :RawKeyEventHandler, "org/allbinary/game/input/event/RawKeyEventHandler" unless const_defined?(:RawKeyEventHandler, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Form; autoload :GDFormInputProcessor, "org/allbinary/game/layer/form/GDFormInputProcessor" unless const_defined?(:GDFormInputProcessor, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :BaseGDNodeStats, "org/allbinary/game/layout/BaseGDNodeStats" unless const_defined?(:BaseGDNodeStats, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNode, "org/allbinary/game/layout/GDNode" unless const_defined?(:GDNode, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNodes, "org/allbinary/game/layout/GDNodes" unless const_defined?(:GDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNodeUtil, "org/allbinary/game/layout/GDNodeUtil" unless const_defined?(:GDNodeUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :TempGameLayerUtil, "org/allbinary/game/layer/special/TempGameLayerUtil" unless const_defined?(:TempGameLayerUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNodeStatsFactory, "org/allbinary/game/layout/GDNodeStatsFactory" unless const_defined?(:GDNodeStatsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorFactory, "org/allbinary/graphics/color/BasicColorFactory" unless const_defined?(:BasicColorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorSetUtil, "org/allbinary/graphics/color/BasicColorSetUtil" unless const_defined?(:BasicColorSetUtil, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :MyCanvas, "org/allbinary/graphics/displayable/MyCanvas" unless const_defined?(:MyCanvas, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :MotionGestureInput, "org/allbinary/input/motion/gesture/MotionGestureInput" unless const_defined?(:MotionGestureInput, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :TouchMotionGestureFactory, "org/allbinary/input/motion/gesture/TouchMotionGestureFactory" unless const_defined?(:TouchMotionGestureFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :BasicMotionGesturesHandler, "org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler" unless const_defined?(:BasicMotionGesturesHandler, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :MotionGestureEvent, "org/allbinary/input/motion/gesture/observer/MotionGestureEvent" unless const_defined?(:MotionGestureEvent, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :MovedMotionGesturesHandler, "org/allbinary/input/motion/gesture/observer/MovedMotionGesturesHandler" unless const_defined?(:MovedMotionGesturesHandler, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :ScrolledMotionGesturesHandler, "org/allbinary/input/motion/gesture/observer/ScrolledMotionGesturesHandler" unless const_defined?(:ScrolledMotionGesturesHandler, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module MathPackage; autoload :RectangleCollisionUtil, "org/allbinary/math/RectangleCollisionUtil" unless const_defined?(:RectangleCollisionUtil, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :GameTickTimeDelayHelper, "org/allbinary/time/GameTickTimeDelayHelper" unless const_defined?(:GameTickTimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :GameTickTimeDelayHelperFactory, "org/allbinary/time/GameTickTimeDelayHelperFactory" unless const_defined?(:GameTickTimeDelayHelperFactory, false); end; end; end
module ::Org; module Allbinary; module Logic; module Io; module FilePackage; autoload :FileSystem, "org/allbinary/logic/io/file/FileSystem" unless const_defined?(:FileSystem, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; autoload :TsUtil, "org/allbinary/TsUtil" unless const_defined?(:TsUtil, false); end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
autoload :ABToGBUtil, "org/allbinary/game/canvas/ABToGBUtil" unless const_defined?(:ABToGBUtil, false)
autoload :GD1GDObjectsFactory, "org/allbinary/game/canvas/GD1GDObjectsFactory" unless const_defined?(:GD1GDObjectsFactory, false)
autoload :GD1LayoutUtil, "org/allbinary/game/canvas/GD1LayoutUtil" unless const_defined?(:GD1LayoutUtil, false)
autoload :GD1SpecialAnimationBuilder, "org/allbinary/game/canvas/GD1SpecialAnimationBuilder" unless const_defined?(:GD1SpecialAnimationBuilder, false)
autoload :GD1SpecialAnimationGlobals, "org/allbinary/game/canvas/GD1SpecialAnimationGlobals" unless const_defined?(:GD1SpecialAnimationGlobals, false)
autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false)
autoload :GDGlobalsSpecialAnimation, "org/allbinary/game/canvas/GDGlobalsSpecialAnimation" unless const_defined?(:GDGlobalsSpecialAnimation, false)
autoload :GDSceneGlobals, "org/allbinary/game/canvas/GDSceneGlobals" unless const_defined?(:GDSceneGlobals, false)

begin
    GD1SpecialAnimation.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
