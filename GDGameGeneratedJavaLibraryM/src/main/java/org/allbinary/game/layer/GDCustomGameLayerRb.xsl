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
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomGameLayer</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/layer/GDGameLayer"
require "org/allbinary/game/behavior/topview/TopViewCharacterInterface"

module ::Org; module Allbinary; module Game; module Layer

class GDCustomGameLayer &lt; GDGameLayer
    include ::Org::Allbinary::Game::Behavior::Topview::TopViewCharacterInterface
    attr_accessor :basicGeographicMapUtil, :gdBehaviorUtil, :gdUtil, :gameGlobals, :groupCommonFactory, :scale

    def jfields_org_allbinary_game_layer_GDCustomGameLayer
        @basicGeographicMapUtil = ::Org::Allbinary::Media::Graphics::Geography::Map::BasicGeographicMapUtil.getInstance()
        @gdBehaviorUtil = ::Org::Allbinary::Game::Layer::Behavior::GDBehaviorUtil.getInstance()
        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
        @groupCommonFactory = ::Org::Allbinary::Game::Identification::GroupCommonFactory.getInstance()
        @scale = 0.0 unless instance_variable_defined?(:@scale)
    end
    

    def initialize(layoutIndex, primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, gdObject, animationBehavior, resetAnimationBehavior)
        super(primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, ::Org::Allbinary::Game::Physics::Velocity::VelocityProperties.new(9600, 9600), remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, ::Org::Allbinary::View::ViewPosition.getInstanceD(), gdObject, animationBehavior, resetAnimationBehavior)
        jfields_org_allbinary_game_layer_GDCustomGameLayer
        features = ::Org::Allbinary::Game::Configuration::Feature::Features.getInstance()
        openGLFeatureFactory = ::Org::Allbinary::Graphics::Opengles::OpenGLFeatureFactory.getInstance()
        isThreed = false
        if features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)
            isThreed = true
        end
        if layoutIndex == 0
            self.handleLayout0()
            @scale = ::Org::Allbinary::Game::Layout::GDConfig.getInstance().getScaleThreed(::Org::Allbinary::Game::Canvas::GD0LayoutUtil.getInstance().scale)
        end
        if layoutIndex == 1
            self.handleLayout1()
            @scale = ::Org::Allbinary::Game::Layout::GDConfig.getInstance().getScaleThreed(::Org::Allbinary::Game::Canvas::GD1LayoutUtil.getInstance().scale)
        end
    end
    

    def onMeasure()
        textInterface = (@initIndexedAnimationInterfaceArrayP[0])
        @gdObject.width = (((textInterface.getWidth() / @scale)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
        @gdObject.height = textInterface.getFontHeight()
        self.setWidth(@gdObject.width)
        self.setHeight(@gdObject.height)
    end
    java_overload :onMeasure, 0
    

    def upp()
    end
    java_overload :upp, 0
    

    def leftp()
    end
    java_overload :leftp, 0
    

    def rightp()
    end
    java_overload :rightp, 0
    

    # throws Exception
    def reset()
    end
    java_overload :reset, 0
    

    def terrainMove(geographicMapInterfaceArray, geographicMapCellTypeArray, dx, dy)
    end
    java_overload :terrainMove, 4, -&gt; { [nil, nil, nil, nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) &amp;&amp; (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) &amp;&amp; (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) &amp;&amp; (java_overload_args[1].empty? || !(java_overload_args[1][0].is_a?(::Numeric) || java_overload_args[1][0].is_a?(::String) || java_overload_args[1][0] == true || java_overload_args[1][0] == false)))) &amp;&amp; java_overload_args[2].is_a?(::Integer) &amp;&amp; java_overload_args[3].is_a?(::Integer) end
    

    # throws Exception
    def terrainEvent(dx, dy, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition)
    end
    java_overload :terrainEvent, 5, -&gt; { [nil, nil, nil, nil, ::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPosition] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) &amp;&amp; (java_overload_args[2].nil? || (java_overload_args[2].is_a?(::Array) &amp;&amp; (java_overload_args[2].empty? || !(java_overload_args[2][0].is_a?(::Numeric) || java_overload_args[2][0].is_a?(::String) || java_overload_args[2][0] == true || java_overload_args[2][0] == false)))) &amp;&amp; (java_overload_args[3].nil? || (java_overload_args[3].is_a?(::Array) &amp;&amp; (java_overload_args[3].empty? || !(java_overload_args[3][0].is_a?(::Numeric) || java_overload_args[3][0].is_a?(::String) || java_overload_args[3][0] == true || java_overload_args[3][0] == false)))) &amp;&amp; (java_overload_args[4].nil? || java_overload_args[4].is_a?(::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPosition)) end
    

    def setValue(value)
        (self.getDimensionalBehavior().getAnimationBehavior()).setValue(value)
    end
    java_overload :setValue, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def Value()
        return (self.getDimensionalBehavior().getAnimationBehavior()).Value()
    end
    java_overload :Value, 0
    

    def handleLayout0()
    end
    java_overload :handleLayout0, 0
    

    def handleLayout1()
    end
    java_overload :handleLayout1, 0
end

module ::Javax; module Microedition; module Lcdui; autoload :Canvas, "javax/microedition/lcdui/Canvas" unless const_defined?(:Canvas, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; module Game; autoload :TiledLayer, "javax/microedition/lcdui/game/TiledLayer" unless const_defined?(:TiledLayer, false); end; end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end
module ::Org; module Allbinary; module Animation; autoload :Animation, "org/allbinary/animation/Animation" unless const_defined?(:Animation, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationInterfaceFactoryInterface, "org/allbinary/animation/AnimationInterfaceFactoryInterface" unless const_defined?(:AnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :IndexedAnimationInterface, "org/allbinary/animation/IndexedAnimationInterface" unless const_defined?(:IndexedAnimationInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :BasicAnimationInterfaceFactoryInterface, "org/allbinary/animation/BasicAnimationInterfaceFactoryInterface" unless const_defined?(:BasicAnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :ProceduralAnimationInterfaceFactoryInterface, "org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface" unless const_defined?(:ProceduralAnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; module Text; autoload :TextInterface, "org/allbinary/animation/text/TextInterface" unless const_defined?(:TextInterface, false); end; end; end; end
module ::Org; module Allbinary; module Direction; autoload :Direction, "org/allbinary/direction/Direction" unless const_defined?(:Direction, false); end; end; end
module ::Org; module Allbinary; module Direction; autoload :DirectionFactory, "org/allbinary/direction/DirectionFactory" unless const_defined?(:DirectionFactory, false); end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false); end; end; end; end
module ::Org; module Allbinary; module Game; autoload :GameTypeFactory, "org/allbinary/game/GameTypeFactory" unless const_defined?(:GameTypeFactory, false); end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :Features, "org/allbinary/game/configuration/feature/Features" unless const_defined?(:Features, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :InputFeatureFactory, "org/allbinary/game/configuration/feature/InputFeatureFactory" unless const_defined?(:InputFeatureFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Identification; autoload :Group, "org/allbinary/game/identification/Group" unless const_defined?(:Group, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Identification; autoload :GroupCommonFactory, "org/allbinary/game/identification/GroupCommonFactory" unless const_defined?(:GroupCommonFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Form; autoload :GDSliderAnimationBehavior, "org/allbinary/game/layer/form/GDSliderAnimationBehavior" unless const_defined?(:GDSliderAnimationBehavior, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Form; autoload :GDTextInputAnimationBehavior, "org/allbinary/game/layer/form/GDTextInputAnimationBehavior" unless const_defined?(:GDTextInputAnimationBehavior, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Behavior; autoload :GDBehaviorUtil, "org/allbinary/game/layer/behavior/GDBehaviorUtil" unless const_defined?(:GDBehaviorUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :GameInputProcessor, "org/allbinary/game/input/GameInputProcessor" unless const_defined?(:GameInputProcessor, false); end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>module ::Org; module Allbinary; module Game; module Input; autoload :GameInputProcessorUtil, "org/allbinary/game/input/GameInputProcessorUtil" unless const_defined?(:GameInputProcessorUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :GameKeyEventSourceInterface, "org/allbinary/game/input/GameKeyEventSourceInterface" unless const_defined?(:GameKeyEventSourceInterface, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :InputFactory, "org/allbinary/game/input/InputFactory" unless const_defined?(:InputFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :PlayerGameInput, "org/allbinary/game/input/PlayerGameInput" unless const_defined?(:PlayerGameInput, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; module Event; autoload :GameKeyEvent, "org/allbinary/game/input/event/GameKeyEvent" unless const_defined?(:GameKeyEvent, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Input; module Event; autoload :GameKeyEventHandler, "org/allbinary/game/input/event/GameKeyEventHandler" unless const_defined?(:GameKeyEventHandler, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :Special1GameInputProcessor, "org/allbinary/game/layer/special/Special1GameInputProcessor" unless const_defined?(:Special1GameInputProcessor, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :Special2GameInputProcessor, "org/allbinary/game/layer/special/Special2GameInputProcessor" unless const_defined?(:Special2GameInputProcessor, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :SpecialFireGameInputProcessor, "org/allbinary/game/layer/special/SpecialFireGameInputProcessor" unless const_defined?(:SpecialFireGameInputProcessor, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :SpecialLeftGameInputProcessor, "org/allbinary/game/layer/special/SpecialLeftGameInputProcessor" unless const_defined?(:SpecialLeftGameInputProcessor, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :SpecialRightGameInputProcessor, "org/allbinary/game/layer/special/SpecialRightGameInputProcessor" unless const_defined?(:SpecialRightGameInputProcessor, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :SpecialUpGameInputProcessor, "org/allbinary/game/layer/special/SpecialUpGameInputProcessor" unless const_defined?(:SpecialUpGameInputProcessor, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :TempMapMovementBehavior, "org/allbinary/game/layer/special/TempMapMovementBehavior" unless const_defined?(:TempMapMovementBehavior, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :TempMovementBehaviorFactory, "org/allbinary/game/layer/special/TempMovementBehaviorFactory" unless const_defined?(:TempMovementBehaviorFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNode, "org/allbinary/game/layout/GDNode" unless const_defined?(:GDNode, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :TempGameLayerUtil, "org/allbinary/game/layer/special/TempGameLayerUtil" unless const_defined?(:TempGameLayerUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Multiplayer; module Layer; autoload :RemoteInfo, "org/allbinary/game/multiplayer/layer/RemoteInfo" unless const_defined?(:RemoteInfo, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Physics; module Acceleration; autoload :BasicAccelerationProperties, "org/allbinary/game/physics/acceleration/BasicAccelerationProperties" unless const_defined?(:BasicAccelerationProperties, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Physics; module Velocity; autoload :VelocityProperties, "org/allbinary/game/physics/velocity/VelocityProperties" unless const_defined?(:VelocityProperties, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module View; autoload :StaticTileLayerIntoPositionViewPosition, "org/allbinary/game/view/StaticTileLayerIntoPositionViewPosition" unless const_defined?(:StaticTileLayerIntoPositionViewPosition, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorFactory, "org/allbinary/graphics/color/BasicColorFactory" unless const_defined?(:BasicColorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Opengles; autoload :OpenGLFeatureFactory, "org/allbinary/graphics/opengles/OpenGLFeatureFactory" unless const_defined?(:OpenGLFeatureFactory, false); end; end; end; end
module ::Org; module Allbinary; module Layer; autoload :AllBinaryLayer, "org/allbinary/layer/AllBinaryLayer" unless const_defined?(:AllBinaryLayer, false); end; end; end
module ::Org; module Allbinary; module Layer; autoload :AllBinaryLayerManager, "org/allbinary/layer/AllBinaryLayerManager" unless const_defined?(:AllBinaryLayerManager, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :BasicGeographicMap, "org/allbinary/media/graphics/geography/map/BasicGeographicMap" unless const_defined?(:BasicGeographicMap, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :BasicGeographicMapUtil, "org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil" unless const_defined?(:BasicGeographicMapUtil, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :GeographicMapCellPosition, "org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" unless const_defined?(:GeographicMapCellPosition, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :GeographicMapCellType, "org/allbinary/media/graphics/geography/map/GeographicMapCellType" unless const_defined?(:GeographicMapCellType, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :GeographicMapCompositeInterface, "org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface" unless const_defined?(:GeographicMapCompositeInterface, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :GeographicMapEventHandler, "org/allbinary/media/graphics/geography/map/GeographicMapEventHandler" unless const_defined?(:GeographicMapEventHandler, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :SimpleGeographicMapCellPositionFactory, "org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" unless const_defined?(:SimpleGeographicMapCellPositionFactory, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module View; autoload :ViewPosition, "org/allbinary/view/ViewPosition" unless const_defined?(:ViewPosition, false); end; end; end
module ::Org; module Allbinary; module View; autoload :ViewPositionBase, "org/allbinary/view/ViewPositionBase" unless const_defined?(:ViewPositionBase, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ABHashtable, "org/allbinary/util/ABHashtable" unless const_defined?(:ABHashtable, false); end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD0LayoutUtil, "org/allbinary/game/canvas/GD0LayoutUtil" unless const_defined?(:GD0LayoutUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD1LayoutUtil, "org/allbinary/game/canvas/GD1LayoutUtil" unless const_defined?(:GD1LayoutUtil, false); end; end; end; end
autoload :GDAnimationBehaviorBase, "org/allbinary/game/layer/GDAnimationBehaviorBase" unless const_defined?(:GDAnimationBehaviorBase, false)
module ::Org; module Allbinary; module Game; module Behavior; module Topview; autoload :TopViewCharacterInterface, "org/allbinary/game/behavior/topview/TopViewCharacterInterface" unless const_defined?(:TopViewCharacterInterface, false); end; end; end; end; end

end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
