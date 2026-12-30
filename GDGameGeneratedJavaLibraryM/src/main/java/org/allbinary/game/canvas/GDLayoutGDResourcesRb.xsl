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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

#LayoutGDResources name=Phase1
class GD0SpecialAnimationGDResources &lt; ::Org::Allbinary::Animation::Special::SpecialAnimation
    attr_accessor :pointFactory, :basicColorUtil, :smallBasicColorCacheFactory, :globals, :specialAnimationResources, :animationInterfaceFactoryInterfaceFactory, :EnemyGDGameLayerFactoryList, :Invader1AnimationInterfaceFactoryInterfaceArray, :Invader1ProceduralAnimationInterfaceFactoryInterfaceArray, :Invader1LayerInfo, :Invader1RectangleArrayOfArrays, :Invader2AnimationInterfaceFactoryInterfaceArray, :Invader2ProceduralAnimationInterfaceFactoryInterfaceArray, :Invader2LayerInfo, :Invader2RectangleArrayOfArrays, :Invader3AnimationInterfaceFactoryInterfaceArray, :Invader3ProceduralAnimationInterfaceFactoryInterfaceArray, :Invader3LayerInfo, :Invader3RectangleArrayOfArrays, :ShipAnimationInterfaceFactoryInterfaceArray, :ShipProceduralAnimationInterfaceFactoryInterfaceArray, :ShipLayerInfo, :ShipRectangleArrayOfArrays, :BackgroundAnimationInterfaceFactoryInterfaceArray, :BackgroundProceduralAnimationInterfaceFactoryInterfaceArray, :BackgroundLayerInfo, :BackgroundRectangleArrayOfArrays, :BulletAnimationInterfaceFactoryInterfaceArray, :BulletProceduralAnimationInterfaceFactoryInterfaceArray, :BulletLayerInfo, :BulletRectangleArrayOfArrays, :LeftAnimationInterfaceFactoryInterfaceArray, :LeftProceduralAnimationInterfaceFactoryInterfaceArray, :LeftLayerInfo, :LeftRectangleArrayOfArrays, :RightAnimationInterfaceFactoryInterfaceArray, :RightProceduralAnimationInterfaceFactoryInterfaceArray, :RightLayerInfo, :RightRectangleArrayOfArrays, :FireAnimationInterfaceFactoryInterfaceArray, :FireProceduralAnimationInterfaceFactoryInterfaceArray, :FireLayerInfo, :FireRectangleArrayOfArrays, :ScoreTEXTAnimationInterfaceFactoryInterfaceArray, :ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray, :ScoreTEXTLayerInfo, :ScoreTEXTRectangleArrayOfArrays, :ScoreNUMAnimationInterfaceFactoryInterfaceArray, :ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray, :ScoreNUMLayerInfo, :ScoreNUMRectangleArrayOfArrays, :UFOAnimationInterfaceFactoryInterfaceArray, :UFOProceduralAnimationInterfaceFactoryInterfaceArray, :UFOLayerInfo, :UFORectangleArrayOfArrays, :BombAnimationInterfaceFactoryInterfaceArray, :BombProceduralAnimationInterfaceFactoryInterfaceArray, :BombLayerInfo, :BombRectangleArrayOfArrays, :CountAnimationInterfaceFactoryInterfaceArray, :CountProceduralAnimationInterfaceFactoryInterfaceArray, :CountLayerInfo, :CountRectangleArrayOfArrays, :BombTextNUMAnimationInterfaceFactoryInterfaceArray, :BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray, :BombTextNUMLayerInfo, :BombTextNUMRectangleArrayOfArrays, :BaseAnimationInterfaceFactoryInterfaceArray, :BaseProceduralAnimationInterfaceFactoryInterfaceArray, :BaseLayerInfo, :BaseRectangleArrayOfArrays, :Invader1GDGameLayerFactory, :Invader2GDGameLayerFactory, :Invader3GDGameLayerFactory, :ShipGDGameLayerFactory, :BackgroundGDGameLayerFactory, :BulletGDGameLayerFactory, :LeftGDGameLayerFactory, :RightGDGameLayerFactory, :FireGDGameLayerFactory, :ScoreTEXTGDGameLayerFactory, :ScoreNUMGDGameLayerFactory, :UFOGDGameLayerFactory, :BombGDGameLayerFactory, :CountGDGameLayerFactory, :BombTextNUMGDGameLayerFactory, :BaseGDGameLayerFactory

    def jfields_org_allbinary_game_canvas_GD0SpecialAnimationGDResources
        @pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
        @basicColorUtil = ::Org::Allbinary::Graphics::Color::BasicColorUtil.getInstance()
        @smallBasicColorCacheFactory = ::Org::Allbinary::Graphics::Color::SmallBasicColorCacheFactory.getInstance()
        @globals = GD0SpecialAnimationGlobals.getInstance()
        @specialAnimationResources = GD0SpecialAnimationResources.getInstance()
        @animationInterfaceFactoryInterfaceFactory = ::Org::Allbinary::Animation::Image::GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.new()
        @EnemyGDGameLayerFactoryList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @Invader1AnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@Invader1AnimationInterfaceFactoryInterfaceArray)
        @Invader1ProceduralAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@Invader1ProceduralAnimationInterfaceFactoryInterfaceArray)
        @Invader1LayerInfo = nil unless instance_variable_defined?(:@Invader1LayerInfo)
        @Invader1RectangleArrayOfArrays = nil unless instance_variable_defined?(:@Invader1RectangleArrayOfArrays)
        @Invader2AnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@Invader2AnimationInterfaceFactoryInterfaceArray)
        @Invader2ProceduralAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@Invader2ProceduralAnimationInterfaceFactoryInterfaceArray)
        @Invader2LayerInfo = nil unless instance_variable_defined?(:@Invader2LayerInfo)
        @Invader2RectangleArrayOfArrays = nil unless instance_variable_defined?(:@Invader2RectangleArrayOfArrays)
        @Invader3AnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@Invader3AnimationInterfaceFactoryInterfaceArray)
        @Invader3ProceduralAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@Invader3ProceduralAnimationInterfaceFactoryInterfaceArray)
        @Invader3LayerInfo = nil unless instance_variable_defined?(:@Invader3LayerInfo)
        @Invader3RectangleArrayOfArrays = nil unless instance_variable_defined?(:@Invader3RectangleArrayOfArrays)
        @ShipAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@ShipAnimationInterfaceFactoryInterfaceArray)
        @ShipProceduralAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@ShipProceduralAnimationInterfaceFactoryInterfaceArray)
        @ShipLayerInfo = nil unless instance_variable_defined?(:@ShipLayerInfo)
        @ShipRectangleArrayOfArrays = nil unless instance_variable_defined?(:@ShipRectangleArrayOfArrays)
        @BackgroundAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@BackgroundAnimationInterfaceFactoryInterfaceArray)
        @BackgroundProceduralAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@BackgroundProceduralAnimationInterfaceFactoryInterfaceArray)
        @BackgroundLayerInfo = nil unless instance_variable_defined?(:@BackgroundLayerInfo)
        @BackgroundRectangleArrayOfArrays = nil unless instance_variable_defined?(:@BackgroundRectangleArrayOfArrays)
        @BulletAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@BulletAnimationInterfaceFactoryInterfaceArray)
        @BulletProceduralAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@BulletProceduralAnimationInterfaceFactoryInterfaceArray)
        @BulletLayerInfo = nil unless instance_variable_defined?(:@BulletLayerInfo)
        @BulletRectangleArrayOfArrays = nil unless instance_variable_defined?(:@BulletRectangleArrayOfArrays)
        @LeftAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@LeftAnimationInterfaceFactoryInterfaceArray)
        @LeftProceduralAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@LeftProceduralAnimationInterfaceFactoryInterfaceArray)
        @LeftLayerInfo = nil unless instance_variable_defined?(:@LeftLayerInfo)
        @LeftRectangleArrayOfArrays = nil unless instance_variable_defined?(:@LeftRectangleArrayOfArrays)
        @RightAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@RightAnimationInterfaceFactoryInterfaceArray)
        @RightProceduralAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@RightProceduralAnimationInterfaceFactoryInterfaceArray)
        @RightLayerInfo = nil unless instance_variable_defined?(:@RightLayerInfo)
        @RightRectangleArrayOfArrays = nil unless instance_variable_defined?(:@RightRectangleArrayOfArrays)
        @FireAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@FireAnimationInterfaceFactoryInterfaceArray)
        @FireProceduralAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@FireProceduralAnimationInterfaceFactoryInterfaceArray)
        @FireLayerInfo = nil unless instance_variable_defined?(:@FireLayerInfo)
        @FireRectangleArrayOfArrays = nil unless instance_variable_defined?(:@FireRectangleArrayOfArrays)
        @ScoreTEXTAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@ScoreTEXTAnimationInterfaceFactoryInterfaceArray)
        @ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray)
        @ScoreTEXTLayerInfo = nil unless instance_variable_defined?(:@ScoreTEXTLayerInfo)
        @ScoreTEXTRectangleArrayOfArrays = nil unless instance_variable_defined?(:@ScoreTEXTRectangleArrayOfArrays)
        @ScoreNUMAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@ScoreNUMAnimationInterfaceFactoryInterfaceArray)
        @ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray)
        @ScoreNUMLayerInfo = nil unless instance_variable_defined?(:@ScoreNUMLayerInfo)
        @ScoreNUMRectangleArrayOfArrays = nil unless instance_variable_defined?(:@ScoreNUMRectangleArrayOfArrays)
        @UFOAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@UFOAnimationInterfaceFactoryInterfaceArray)
        @UFOProceduralAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@UFOProceduralAnimationInterfaceFactoryInterfaceArray)
        @UFOLayerInfo = nil unless instance_variable_defined?(:@UFOLayerInfo)
        @UFORectangleArrayOfArrays = nil unless instance_variable_defined?(:@UFORectangleArrayOfArrays)
        @BombAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@BombAnimationInterfaceFactoryInterfaceArray)
        @BombProceduralAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@BombProceduralAnimationInterfaceFactoryInterfaceArray)
        @BombLayerInfo = nil unless instance_variable_defined?(:@BombLayerInfo)
        @BombRectangleArrayOfArrays = nil unless instance_variable_defined?(:@BombRectangleArrayOfArrays)
        @CountAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@CountAnimationInterfaceFactoryInterfaceArray)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        @CountProceduralAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@CountProceduralAnimationInterfaceFactoryInterfaceArray)
        @CountLayerInfo = nil unless instance_variable_defined?(:@CountLayerInfo)
        @CountRectangleArrayOfArrays = nil unless instance_variable_defined?(:@CountRectangleArrayOfArrays)
        @BombTextNUMAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@BombTextNUMAnimationInterfaceFactoryInterfaceArray)
        @BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray)
        @BombTextNUMLayerInfo = nil unless instance_variable_defined?(:@BombTextNUMLayerInfo)
        @BombTextNUMRectangleArrayOfArrays = nil unless instance_variable_defined?(:@BombTextNUMRectangleArrayOfArrays)
        @BaseAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@BaseAnimationInterfaceFactoryInterfaceArray)
        @BaseProceduralAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@BaseProceduralAnimationInterfaceFactoryInterfaceArray)
        @BaseLayerInfo = nil unless instance_variable_defined?(:@BaseLayerInfo)
        @BaseRectangleArrayOfArrays = nil unless instance_variable_defined?(:@BaseRectangleArrayOfArrays)
        @Invader1GDGameLayerFactory = ::Org::Allbinary::Game::Layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY
        @Invader2GDGameLayerFactory = ::Org::Allbinary::Game::Layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY
        @Invader3GDGameLayerFactory = ::Org::Allbinary::Game::Layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY
        @ShipGDGameLayerFactory = ::Org::Allbinary::Game::Layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY
        @BackgroundGDGameLayerFactory = ::Org::Allbinary::Game::Layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY
        @BulletGDGameLayerFactory = ::Org::Allbinary::Game::Layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY
        @LeftGDGameLayerFactory = ::Org::Allbinary::Game::Layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY
        @RightGDGameLayerFactory = ::Org::Allbinary::Game::Layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY
        @FireGDGameLayerFactory = ::Org::Allbinary::Game::Layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY
        @ScoreTEXTGDGameLayerFactory = ::Org::Allbinary::Game::Layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY
        @ScoreNUMGDGameLayerFactory = ::Org::Allbinary::Game::Layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY
        @UFOGDGameLayerFactory = ::Org::Allbinary::Game::Layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY
        @BombGDGameLayerFactory = ::Org::Allbinary::Game::Layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY
        @CountGDGameLayerFactory = ::Org::Allbinary::Game::Layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY
        @BombTextNUMGDGameLayerFactory = ::Org::Allbinary::Game::Layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY
        @BaseGDGameLayerFactory = ::Org::Allbinary::Game::Layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY
    end
    

    # throws Exception
    def self.getInstanceOrCreate()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD0SpecialAnimationGDResources.new()
        end
        return @@instance
    end
    

    def self.getInstance()
        return @@instance
    end
    

    def initialize()
        super(::Org::Allbinary::Animation::AnimationBehavior.getInstance())
        jfields_org_allbinary_game_canvas_GD0SpecialAnimationGDResources
        @logUtil.putF(@commonStrings.START, self, @commonStrings.CONSTRUCTOR)
        scale = ::Org::Allbinary::Game::Layout::GDConfig.getInstance().getScaleThreed(GD0LayoutUtil.getInstance().scale)
        @animationInterfaceFactoryInterfaceFactory.init(0)
        colorAsInt = 0
        basicColor = nil
        size = 0
        animationInterfaceFactoryInterfaceComposite1 = @animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.INVADER1_ANIMATION_NAME)
        @Invader1AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite1.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite1 = (@animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.INVADER1_PROCEDURAL_ANIMATION_NAME))
        @Invader1ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite1.getBasicAnimationInterfaceFactoryInterfaceArray()
        @Invader1LayerInfo = @animationInterfaceFactoryInterfaceFactory.getRectangle(@specialAnimationResources.INVADER1_RECTANGLE_NAME)
        @Invader1RectangleArrayOfArrays = @animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(@specialAnimationResources.INVADER1_ANIMATION_NAME)
        _Invader1BehaviorList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @Invader1GDGameLayerFactory = ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.new(::Org::Allbinary::Animation::NullAnimationFactory.getFactoryInstance(), @globals.Invader1GDGameLayerList, @globals.Invader1GDGameLayerDestroyedList, [@globals.EnemyGroupInterface, @globals.Invader1GroupInterface], _Invader1BehaviorList, @Invader1AnimationInterfaceFactoryInterfaceArray, @Invader1ProceduralAnimationInterfaceFactoryInterfaceArray, @Invader1LayerInfo, @Invader1RectangleArrayOfArrays, ::Org::Allbinary::Game::Layer::GDRotationBehaviorFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite2 = @animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.INVADER2_ANIMATION_NAME)
        @Invader2AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite2.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite2 = (@animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.INVADER2_PROCEDURAL_ANIMATION_NAME))
        @Invader2ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite2.getBasicAnimationInterfaceFactoryInterfaceArray()
        @Invader2LayerInfo = @animationInterfaceFactoryInterfaceFactory.getRectangle(@specialAnimationResources.INVADER2_RECTANGLE_NAME)
        @Invader2RectangleArrayOfArrays = @animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(@specialAnimationResources.INVADER2_ANIMATION_NAME)
        _Invader2BehaviorList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @Invader2GDGameLayerFactory = ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.new(::Org::Allbinary::Animation::NullAnimationFactory.getFactoryInstance(), @globals.Invader2GDGameLayerList, @globals.Invader2GDGameLayerDestroyedList, [@globals.EnemyGroupInterface, @globals.Invader2GroupInterface], _Invader2BehaviorList, @Invader2AnimationInterfaceFactoryInterfaceArray, @Invader2ProceduralAnimationInterfaceFactoryInterfaceArray, @Invader2LayerInfo, @Invader2RectangleArrayOfArrays, ::Org::Allbinary::Game::Layer::GDRotationBehaviorFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite3 = @animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.INVADER3_ANIMATION_NAME)
        @Invader3AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite3.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite3 = (@animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.INVADER3_PROCEDURAL_ANIMATION_NAME))
        @Invader3ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite3.getBasicAnimationInterfaceFactoryInterfaceArray()
        @Invader3LayerInfo = @animationInterfaceFactoryInterfaceFactory.getRectangle(@specialAnimationResources.INVADER3_RECTANGLE_NAME)
        @Invader3RectangleArrayOfArrays = @animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(@specialAnimationResources.INVADER3_ANIMATION_NAME)
        _Invader3BehaviorList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @Invader3GDGameLayerFactory = ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.new(::Org::Allbinary::Animation::NullAnimationFactory.getFactoryInstance(), @globals.Invader3GDGameLayerList, @globals.Invader3GDGameLayerDestroyedList, [@globals.EnemyGroupInterface, @globals.Invader3GroupInterface], _Invader3BehaviorList, @Invader3AnimationInterfaceFactoryInterfaceArray, @Invader3ProceduralAnimationInterfaceFactoryInterfaceArray, @Invader3LayerInfo, @Invader3RectangleArrayOfArrays, ::Org::Allbinary::Game::Layer::GDRotationBehaviorFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite4 = @animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.SHIP_ANIMATION_NAME)
        @ShipAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite4.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite4 = (@animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.SHIP_PROCEDURAL_ANIMATION_NAME))
        @ShipProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite4.getBasicAnimationInterfaceFactoryInterfaceArray()
        @ShipLayerInfo = @animationInterfaceFactoryInterfaceFactory.getRectangle(@specialAnimationResources.SHIP_RECTANGLE_NAME)
        @ShipRectangleArrayOfArrays = @animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(@specialAnimationResources.SHIP_ANIMATION_NAME)
        _ShipBehaviorList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @ShipGDGameLayerFactory = ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.new(::Org::Allbinary::Animation::NullAnimationFactory.getFactoryInstance(), @globals.ShipGDGameLayerList, @globals.ShipGDGameLayerDestroyedList, [@globals.ShipGroupInterface], _ShipBehaviorList, @ShipAnimationInterfaceFactoryInterfaceArray, @ShipProceduralAnimationInterfaceFactoryInterfaceArray, @ShipLayerInfo, @ShipRectangleArrayOfArrays, ::Org::Allbinary::Game::Layer::GDRotationBehaviorFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite5 = @animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.BACKGROUND_ANIMATION_NAME)
        @BackgroundAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite5.getAnimationInterfaceFactoryInterfaceArray()
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        baseAnimationInterfaceFactoryInterfaceComposite5 = (@animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.BACKGROUND_PROCEDURAL_ANIMATION_NAME))
        @BackgroundProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite5.getBasicAnimationInterfaceFactoryInterfaceArray()
        @BackgroundLayerInfo = @animationInterfaceFactoryInterfaceFactory.getRectangle(@specialAnimationResources.BACKGROUND_RECTANGLE_NAME)
        @BackgroundRectangleArrayOfArrays = @animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(@specialAnimationResources.BACKGROUND_ANIMATION_NAME)
        _BackgroundBehaviorList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @BackgroundGDGameLayerFactory = ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.new(::Org::Allbinary::Animation::NullAnimationFactory.getFactoryInstance(), @globals.BackgroundGDGameLayerList, @globals.BackgroundGDGameLayerDestroyedList, [@globals.BackgroundGroupInterface], _BackgroundBehaviorList, @BackgroundAnimationInterfaceFactoryInterfaceArray, @BackgroundProceduralAnimationInterfaceFactoryInterfaceArray, @BackgroundLayerInfo, @BackgroundRectangleArrayOfArrays, ::Org::Allbinary::Game::Layer::GDRotationBehaviorFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite6 = @animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.BULLET_ANIMATION_NAME)
        @BulletAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite6.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite6 = (@animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.BULLET_PROCEDURAL_ANIMATION_NAME))
        @BulletProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite6.getBasicAnimationInterfaceFactoryInterfaceArray()
        @BulletLayerInfo = @animationInterfaceFactoryInterfaceFactory.getRectangle(@specialAnimationResources.BULLET_RECTANGLE_NAME)
        @BulletRectangleArrayOfArrays = @animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(@specialAnimationResources.BULLET_ANIMATION_NAME)
        _BulletBehaviorList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @BulletGDGameLayerFactory = ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.new(::Org::Allbinary::Animation::NullAnimationFactory.getFactoryInstance(), @globals.BulletGDGameLayerList, @globals.BulletGDGameLayerDestroyedList, [@globals.BulletGroupInterface], _BulletBehaviorList, @BulletAnimationInterfaceFactoryInterfaceArray, @BulletProceduralAnimationInterfaceFactoryInterfaceArray, @BulletLayerInfo, @BulletRectangleArrayOfArrays, ::Org::Allbinary::Game::Layer::GDRotationBehaviorFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite7 = @animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.LEFT_ANIMATION_NAME)
        @LeftAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite7.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite7 = (@animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.LEFT_PROCEDURAL_ANIMATION_NAME))
        @LeftProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite7.getBasicAnimationInterfaceFactoryInterfaceArray()
        @LeftLayerInfo = @animationInterfaceFactoryInterfaceFactory.getRectangle(@specialAnimationResources.LEFT_RECTANGLE_NAME)
        @LeftRectangleArrayOfArrays = @animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(@specialAnimationResources.LEFT_ANIMATION_NAME)
        _LeftBehaviorList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @LeftGDGameLayerFactory = ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.new(::Org::Allbinary::Animation::NullAnimationFactory.getFactoryInstance(), @globals.LeftGDGameLayerList, @globals.LeftGDGameLayerDestroyedList, [@globals.LeftGroupInterface], _LeftBehaviorList, @LeftAnimationInterfaceFactoryInterfaceArray, @LeftProceduralAnimationInterfaceFactoryInterfaceArray, @LeftLayerInfo, @LeftRectangleArrayOfArrays, ::Org::Allbinary::Game::Layer::GDRotationBehaviorFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite8 = @animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.RIGHT_ANIMATION_NAME)
        @RightAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite8.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite8 = (@animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.RIGHT_PROCEDURAL_ANIMATION_NAME))
        @RightProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite8.getBasicAnimationInterfaceFactoryInterfaceArray()
        @RightLayerInfo = @animationInterfaceFactoryInterfaceFactory.getRectangle(@specialAnimationResources.RIGHT_RECTANGLE_NAME)
        @RightRectangleArrayOfArrays = @animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(@specialAnimationResources.RIGHT_ANIMATION_NAME)
        _RightBehaviorList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @RightGDGameLayerFactory = ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.new(::Org::Allbinary::Animation::NullAnimationFactory.getFactoryInstance(), @globals.RightGDGameLayerList, @globals.RightGDGameLayerDestroyedList, [@globals.RightGroupInterface], _RightBehaviorList, @RightAnimationInterfaceFactoryInterfaceArray, @RightProceduralAnimationInterfaceFactoryInterfaceArray, @RightLayerInfo, @RightRectangleArrayOfArrays, ::Org::Allbinary::Game::Layer::GDRotationBehaviorFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite9 = @animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.FIRE_ANIMATION_NAME)
        @FireAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite9.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite9 = (@animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.FIRE_PROCEDURAL_ANIMATION_NAME))
        @FireProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite9.getBasicAnimationInterfaceFactoryInterfaceArray()
        @FireLayerInfo = @animationInterfaceFactoryInterfaceFactory.getRectangle(@specialAnimationResources.FIRE_RECTANGLE_NAME)
        @FireRectangleArrayOfArrays = @animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(@specialAnimationResources.FIRE_ANIMATION_NAME)
        _FireBehaviorList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @FireGDGameLayerFactory = ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.new(::Org::Allbinary::Animation::NullAnimationFactory.getFactoryInstance(), @globals.FireGDGameLayerList, @globals.FireGDGameLayerDestroyedList, [@globals.FireGroupInterface], _FireBehaviorList, @FireAnimationInterfaceFactoryInterfaceArray, @FireProceduralAnimationInterfaceFactoryInterfaceArray, @FireLayerInfo, @FireRectangleArrayOfArrays, ::Org::Allbinary::Game::Layer::GDRotationBehaviorFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite10 = @animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.SCORETEXT_ANIMATION_NAME)
        @ScoreTEXTAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite10.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite10 = (@animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.SCORETEXT_PROCEDURAL_ANIMATION_NAME))
        @ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite10.getBasicAnimationInterfaceFactoryInterfaceArray()
        @ScoreTEXTLayerInfo = @animationInterfaceFactoryInterfaceFactory.getRectangle(@specialAnimationResources.SCORETEXT_RECTANGLE_NAME)
        @ScoreTEXTRectangleArrayOfArrays = @animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(@specialAnimationResources.SCORETEXT_ANIMATION_NAME)
        _ScoreTEXTBehaviorList = ::Org::Allbinary::Util::BasicArrayListD.new()
        colorAsInt = @basicColorUtil.getARGB(255, 255, 255, 255)
        basicColor = @smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        _ScoreTEXTCustomTextAnimationFactory = @ScoreTEXTAnimationInterfaceFactoryInterfaceArray[0]
        _ScoreTEXTCustomTextAnimationFactory.basicColor = basicColor
        @ScoreTEXTLayerInfo.setWidth((((_ScoreTEXTCustomTextAnimationFactory.getWidth() / scale)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
        @ScoreTEXTLayerInfo.setHeight((((_ScoreTEXTCustomTextAnimationFactory.getHeight())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
        @ScoreTEXTGDGameLayerFactory = Class.new(::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.is_a?(Class) ? ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory : Object) do
            include(::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory) unless ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.is_a?(Class)
            define_method(:initialize) do |*java_arguments|
                super(*java_arguments)
                @pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
            end
            

            define_method(:init) do |gdObject, scaleX, scaleY|
                scaleX = scaleX.to_f
                scaleY = scaleY.to_f
                customTextAnimationFactory = @animationInterfaceFactoryInterfaceArray[0]
                gdObject.width = (((_ScoreTEXTCustomTextAnimationFactory.getWidth() / scale)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
                gdObject.height = (((customTextAnimationFactory.getHeight())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
                rectangle = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.ZERO_ZERO, (((@layerInfo.getWidth())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }), (((@layerInfo.getHeight())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
                return rectangle
            end
            java_overload :init, 3
        end.new(::Org::Allbinary::Animation::NullAnimationFactory.getFactoryInstance(), @globals.ScoreTEXTGDGameLayerList, @globals.ScoreTEXTGDGameLayerDestroyedList, [@globals.ScoreTEXTGroupInterface], _ScoreTEXTBehaviorList, @ScoreTEXTAnimationInterfaceFactoryInterfaceArray, @ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray, @ScoreTEXTLayerInfo, @ScoreTEXTRectangleArrayOfArrays, ::Org::Allbinary::Game::Layer::GDAnimationBehaviorBaseFactory.getInstance())
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        animationInterfaceFactoryInterfaceComposite11 = @animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.SCORENUM_ANIMATION_NAME)
        @ScoreNUMAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite11.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite11 = (@animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.SCORENUM_PROCEDURAL_ANIMATION_NAME))
        @ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite11.getBasicAnimationInterfaceFactoryInterfaceArray()
        @ScoreNUMLayerInfo = @animationInterfaceFactoryInterfaceFactory.getRectangle(@specialAnimationResources.SCORENUM_RECTANGLE_NAME)
        @ScoreNUMRectangleArrayOfArrays = @animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(@specialAnimationResources.SCORENUM_ANIMATION_NAME)
        _ScoreNUMBehaviorList = ::Org::Allbinary::Util::BasicArrayListD.new()
        colorAsInt = @basicColorUtil.getARGB(255, 255, 255, 255)
        basicColor = @smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        _ScoreNUMCustomTextAnimationFactory = @ScoreNUMAnimationInterfaceFactoryInterfaceArray[0]
        _ScoreNUMCustomTextAnimationFactory.basicColor = basicColor
        @ScoreNUMLayerInfo.setWidth((((_ScoreNUMCustomTextAnimationFactory.getWidth() / scale)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
        @ScoreNUMLayerInfo.setHeight((((_ScoreNUMCustomTextAnimationFactory.getHeight())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
        @ScoreNUMGDGameLayerFactory = Class.new(::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.is_a?(Class) ? ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory : Object) do
            include(::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory) unless ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.is_a?(Class)
            define_method(:initialize) do |*java_arguments|
                super(*java_arguments)
                @pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
            end
            

            define_method(:init) do |gdObject, scaleX, scaleY|
                scaleX = scaleX.to_f
                scaleY = scaleY.to_f
                customTextAnimationFactory = @animationInterfaceFactoryInterfaceArray[0]
                gdObject.width = (((_ScoreNUMCustomTextAnimationFactory.getWidth() / scale)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
                gdObject.height = (((customTextAnimationFactory.getHeight())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
                rectangle = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.ZERO_ZERO, (((@layerInfo.getWidth())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }), (((@layerInfo.getHeight())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
                return rectangle
            end
            java_overload :init, 3
        end.new(::Org::Allbinary::Animation::NullAnimationFactory.getFactoryInstance(), @globals.ScoreNUMGDGameLayerList, @globals.ScoreNUMGDGameLayerDestroyedList, [@globals.ScoreNUMGroupInterface], _ScoreNUMBehaviorList, @ScoreNUMAnimationInterfaceFactoryInterfaceArray, @ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray, @ScoreNUMLayerInfo, @ScoreNUMRectangleArrayOfArrays, ::Org::Allbinary::Game::Layer::GDAnimationBehaviorBaseFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite12 = @animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.UFO_ANIMATION_NAME)
        @UFOAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite12.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite12 = (@animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.UFO_PROCEDURAL_ANIMATION_NAME))
        @UFOProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite12.getBasicAnimationInterfaceFactoryInterfaceArray()
        @UFOLayerInfo = @animationInterfaceFactoryInterfaceFactory.getRectangle(@specialAnimationResources.UFO_RECTANGLE_NAME)
        @UFORectangleArrayOfArrays = @animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(@specialAnimationResources.UFO_ANIMATION_NAME)
        _UFOBehaviorList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @UFOGDGameLayerFactory = ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.new(::Org::Allbinary::Animation::NullAnimationFactory.getFactoryInstance(), @globals.UFOGDGameLayerList, @globals.UFOGDGameLayerDestroyedList, [@globals.UFOGroupInterface], _UFOBehaviorList, @UFOAnimationInterfaceFactoryInterfaceArray, @UFOProceduralAnimationInterfaceFactoryInterfaceArray, @UFOLayerInfo, @UFORectangleArrayOfArrays, ::Org::Allbinary::Game::Layer::GDRotationBehaviorFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite13 = @animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.BOMB_ANIMATION_NAME)
        @BombAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite13.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite13 = (@animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.BOMB_PROCEDURAL_ANIMATION_NAME))
        @BombProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite13.getBasicAnimationInterfaceFactoryInterfaceArray()
        @BombLayerInfo = @animationInterfaceFactoryInterfaceFactory.getRectangle(@specialAnimationResources.BOMB_RECTANGLE_NAME)
        @BombRectangleArrayOfArrays = @animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(@specialAnimationResources.BOMB_ANIMATION_NAME)
        _BombBehaviorList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @BombGDGameLayerFactory = ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.new(::Org::Allbinary::Animation::NullAnimationFactory.getFactoryInstance(), @globals.BombGDGameLayerList, @globals.BombGDGameLayerDestroyedList, [@globals.BombGroupInterface], _BombBehaviorList, @BombAnimationInterfaceFactoryInterfaceArray, @BombProceduralAnimationInterfaceFactoryInterfaceArray, @BombLayerInfo, @BombRectangleArrayOfArrays, ::Org::Allbinary::Game::Layer::GDRotationBehaviorFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite14 = @animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.COUNT_ANIMATION_NAME)
        @CountAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite14.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite14 = (@animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.COUNT_PROCEDURAL_ANIMATION_NAME))
        @CountProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite14.getBasicAnimationInterfaceFactoryInterfaceArray()
        @CountLayerInfo = @animationInterfaceFactoryInterfaceFactory.getRectangle(@specialAnimationResources.COUNT_RECTANGLE_NAME)
        @CountRectangleArrayOfArrays = @animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(@specialAnimationResources.COUNT_ANIMATION_NAME)
        _CountBehaviorList = ::Org::Allbinary::Util::BasicArrayListD.new()
        colorAsInt = @basicColorUtil.getARGB(255, 255, 255, 255)
        basicColor = @smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        _CountCustomTextAnimationFactory = @CountAnimationInterfaceFactoryInterfaceArray[0]
        _CountCustomTextAnimationFactory.basicColor = basicColor
        @CountLayerInfo.setWidth((((_CountCustomTextAnimationFactory.getWidth() / scale)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
        @CountLayerInfo.setHeight((((_CountCustomTextAnimationFactory.getHeight())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
        @CountGDGameLayerFactory = Class.new(::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.is_a?(Class) ? ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory : Object) do
            include(::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory) unless ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.is_a?(Class)
            define_method(:initialize) do |*java_arguments|
                super(*java_arguments)
                @pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
            end
            

            define_method(:init) do |gdObject, scaleX, scaleY|
                scaleX = scaleX.to_f
                scaleY = scaleY.to_f
                customTextAnimationFactory = @animationInterfaceFactoryInterfaceArray[0]
                gdObject.width = (((_CountCustomTextAnimationFactory.getWidth() / scale)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
                gdObject.height = (((customTextAnimationFactory.getHeight())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
                rectangle = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.ZERO_ZERO, (((@layerInfo.getWidth())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }), (((@layerInfo.getHeight())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
                return rectangle
            end
            java_overload :init, 3
        end.new(::Org::Allbinary::Animation::NullAnimationFactory.getFactoryInstance(), @globals.CountGDGameLayerList, @globals.CountGDGameLayerDestroyedList, [@globals.CountGroupInterface], _CountBehaviorList, @CountAnimationInterfaceFactoryInterfaceArray, @CountProceduralAnimationInterfaceFactoryInterfaceArray, @CountLayerInfo, @CountRectangleArrayOfArrays, ::Org::Allbinary::Game::Layer::GDAnimationBehaviorBaseFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite15 = @animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.BOMBTEXTNUM_ANIMATION_NAME)
        @BombTextNUMAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite15.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite15 = (@animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME))
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        @BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite15.getBasicAnimationInterfaceFactoryInterfaceArray()
        @BombTextNUMLayerInfo = @animationInterfaceFactoryInterfaceFactory.getRectangle(@specialAnimationResources.BOMBTEXTNUM_RECTANGLE_NAME)
        @BombTextNUMRectangleArrayOfArrays = @animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(@specialAnimationResources.BOMBTEXTNUM_ANIMATION_NAME)
        _BombTextNUMBehaviorList = ::Org::Allbinary::Util::BasicArrayListD.new()
        colorAsInt = @basicColorUtil.getARGB(255, 255, 255, 255)
        basicColor = @smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        _BombTextNUMCustomTextAnimationFactory = @BombTextNUMAnimationInterfaceFactoryInterfaceArray[0]
        _BombTextNUMCustomTextAnimationFactory.basicColor = basicColor
        @BombTextNUMLayerInfo.setWidth((((_BombTextNUMCustomTextAnimationFactory.getWidth() / scale)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
        @BombTextNUMLayerInfo.setHeight((((_BombTextNUMCustomTextAnimationFactory.getHeight())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
        @BombTextNUMGDGameLayerFactory = Class.new(::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.is_a?(Class) ? ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory : Object) do
            include(::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory) unless ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.is_a?(Class)
            define_method(:initialize) do |*java_arguments|
                super(*java_arguments)
                @pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
            end
            

            define_method(:init) do |gdObject, scaleX, scaleY|
                scaleX = scaleX.to_f
                scaleY = scaleY.to_f
                customTextAnimationFactory = @animationInterfaceFactoryInterfaceArray[0]
                gdObject.width = (((_BombTextNUMCustomTextAnimationFactory.getWidth() / scale)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
                gdObject.height = (((customTextAnimationFactory.getHeight())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
                rectangle = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.ZERO_ZERO, (((@layerInfo.getWidth())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }), (((@layerInfo.getHeight())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
                return rectangle
            end
            java_overload :init, 3
        end.new(::Org::Allbinary::Animation::NullAnimationFactory.getFactoryInstance(), @globals.BombTextNUMGDGameLayerList, @globals.BombTextNUMGDGameLayerDestroyedList, [@globals.BombTextNUMGroupInterface], _BombTextNUMBehaviorList, @BombTextNUMAnimationInterfaceFactoryInterfaceArray, @BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray, @BombTextNUMLayerInfo, @BombTextNUMRectangleArrayOfArrays, ::Org::Allbinary::Game::Layer::GDAnimationBehaviorBaseFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite16 = @animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.BASE_ANIMATION_NAME)
        @BaseAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite16.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite16 = (@animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.BASE_PROCEDURAL_ANIMATION_NAME))
        @BaseProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite16.getBasicAnimationInterfaceFactoryInterfaceArray()
        @BaseLayerInfo = @animationInterfaceFactoryInterfaceFactory.getRectangle(@specialAnimationResources.BASE_RECTANGLE_NAME)
        @BaseRectangleArrayOfArrays = @animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(@specialAnimationResources.BASE_ANIMATION_NAME)
        _BaseBehaviorList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @BaseGDGameLayerFactory = ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.new(::Org::Allbinary::Animation::NullAnimationFactory.getFactoryInstance(), @globals.BaseGDGameLayerList, @globals.BaseGDGameLayerDestroyedList, [@globals.BaseGroupInterface], _BaseBehaviorList, @BaseAnimationInterfaceFactoryInterfaceArray, @BaseProceduralAnimationInterfaceFactoryInterfaceArray, @BaseLayerInfo, @BaseRectangleArrayOfArrays, ::Org::Allbinary::Game::Layer::GDRotationBehaviorFactory.getInstance())
        @EnemyGDGameLayerFactoryList.add(@Invader1GDGameLayerFactory)
        @EnemyGDGameLayerFactoryList.add(@Invader2GDGameLayerFactory)
        @EnemyGDGameLayerFactoryList.add(@Invader3GDGameLayerFactory)
        @logUtil.putF(@commonStrings.END_, self, @commonStrings.CONSTRUCTOR)
    end

    def self.instance()
        GD0SpecialAnimationGDResources.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD0SpecialAnimationGDResources.java_static_fields unless @java_static_fields_started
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
            GD0SpecialAnimationGDResources.java_static_fields
            return GD0SpecialAnimationGDResources.const_get(name, false) if GD0SpecialAnimationGDResources.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationInterfaceFactoryInterface, "org/allbinary/animation/AnimationInterfaceFactoryInterface" unless const_defined?(:AnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationInterfaceFactoryInterfaceComposite, "org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite" unless const_defined?(:AnimationInterfaceFactoryInterfaceComposite, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :BaseAnimationInterfaceFactoryInterfaceComposite, "org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite" unless const_defined?(:BaseAnimationInterfaceFactoryInterfaceComposite, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :BasicAnimationInterfaceFactoryInterface, "org/allbinary/animation/BasicAnimationInterfaceFactoryInterface" unless const_defined?(:BasicAnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :ProceduralAnimationInterfaceFactoryInterface, "org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface" unless const_defined?(:ProceduralAnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :RotationAnimationFactory, "org/allbinary/animation/RotationAnimationFactory" unless const_defined?(:RotationAnimationFactory, false); end; end; end
module ::Org; module Allbinary; module Animation; module Image; autoload :GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "org/allbinary/animation/image/GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" unless const_defined?(:GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, false); end; end; end; end
module ::Org; module Allbinary; module Animation; module Compound; autoload :SliderAnimationInterfaceFactory, "org/allbinary/animation/compound/SliderAnimationInterfaceFactory" unless const_defined?(:SliderAnimationInterfaceFactory, false); end; end; end; end
module ::Org; module Allbinary; module Animation; autoload :NullAnimationFactory, "org/allbinary/animation/NullAnimationFactory" unless const_defined?(:NullAnimationFactory, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :NullRotationAnimationFactory, "org/allbinary/animation/NullRotationAnimationFactory" unless const_defined?(:NullRotationAnimationFactory, false); end; end; end
module ::Org; module Allbinary; module Animation; module Text; autoload :CustomTextAnimationFactory, "org/allbinary/animation/text/CustomTextAnimationFactory" unless const_defined?(:CustomTextAnimationFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayerFactory, "org/allbinary/game/layer/GDGameLayerFactory" unless const_defined?(:GDGameLayerFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDCustomGameLayerFactory, "org/allbinary/game/layer/GDCustomGameLayerFactory" unless const_defined?(:GDCustomGameLayerFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Identification; autoload :Group, "org/allbinary/game/identification/Group" unless const_defined?(:Group, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDSingleAnimationBehaviorFactory, "org/allbinary/game/layer/GDSingleAnimationBehaviorFactory" unless const_defined?(:GDSingleAnimationBehaviorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDIndividualAnimationBehaviorFactory, "org/allbinary/game/layer/GDIndividualAnimationBehaviorFactory" unless const_defined?(:GDIndividualAnimationBehaviorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDAnimationBehaviorBase, "org/allbinary/game/layer/GDAnimationBehaviorBase" unless const_defined?(:GDAnimationBehaviorBase, false); end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>module ::Org; module Allbinary; module Game; module Layer; autoload :GDAnimationBehaviorBaseFactory, "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory" unless const_defined?(:GDAnimationBehaviorBaseFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDPrimitiveDrawing, "org/allbinary/game/layer/GDPrimitiveDrawing" unless const_defined?(:GDPrimitiveDrawing, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDRectOnlyPrimitiveDrawing, "org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing" unless const_defined?(:GDRectOnlyPrimitiveDrawing, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDPrimitiveDrawingLinesOnly, "org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly" unless const_defined?(:GDPrimitiveDrawingLinesOnly, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDPrimitiveDrawingLinesOnlyAnimationFactory, "org/allbinary/game/layer/GDPrimitiveDrawingLinesOnlyAnimationFactory" unless const_defined?(:GDPrimitiveDrawingLinesOnlyAnimationFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDPrimitiveDrawingAnimationFactory, "org/allbinary/game/layer/GDPrimitiveDrawingAnimationFactory" unless const_defined?(:GDPrimitiveDrawingAnimationFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDRectOnlyPrimitiveDrawingAnimationFactory, "org/allbinary/game/layer/GDRectOnlyPrimitiveDrawingAnimationFactory" unless const_defined?(:GDRectOnlyPrimitiveDrawingAnimationFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDSoftJoystickAnimationBehaviorBaseFactory, "org/allbinary/game/layer/GDSoftJoystickAnimationBehaviorBaseFactory" unless const_defined?(:GDSoftJoystickAnimationBehaviorBaseFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Form; autoload :GDSliderAnimationBehaviorFactory, "org/allbinary/game/layer/form/GDSliderAnimationBehaviorFactory" unless const_defined?(:GDSliderAnimationBehaviorFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Form; autoload :GDTextInputAnimationBehaviorFactory, "org/allbinary/game/layer/form/GDTextInputAnimationBehaviorFactory" unless const_defined?(:GDTextInputAnimationBehaviorFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :GDConditionWithGroupActions, "org/allbinary/game/layer/special/GDConditionWithGroupActions" unless const_defined?(:GDConditionWithGroupActions, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorUtil, "org/allbinary/graphics/color/BasicColorUtil" unless const_defined?(:BasicColorUtil, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :SmallBasicColorCacheFactory, "org/allbinary/graphics/color/SmallBasicColorCacheFactory" unless const_defined?(:SmallBasicColorCacheFactory, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Media; autoload :ScaleProperties, "org/allbinary/media/ScaleProperties" unless const_defined?(:ScaleProperties, false); end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDRotationBehaviorFactory, "org/allbinary/game/layer/GDRotationBehaviorFactory" unless const_defined?(:GDRotationBehaviorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :Features, "org/allbinary/game/configuration/feature/Features" unless const_defined?(:Features, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Opengles; autoload :OpenGLFeatureFactory, "org/allbinary/graphics/opengles/OpenGLFeatureFactory" unless const_defined?(:OpenGLFeatureFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :NullGDGameLayerFactory, "org/allbinary/game/layer/NullGDGameLayerFactory" unless const_defined?(:NullGDGameLayerFactory, false); end; end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
autoload :GD0LayoutUtil, "org/allbinary/game/canvas/GD0LayoutUtil" unless const_defined?(:GD0LayoutUtil, false)
autoload :GD0SpecialAnimationGlobals, "org/allbinary/game/canvas/GD0SpecialAnimationGlobals" unless const_defined?(:GD0SpecialAnimationGlobals, false)
autoload :GD0SpecialAnimationResources, "org/allbinary/game/canvas/GD0SpecialAnimationResources" unless const_defined?(:GD0SpecialAnimationResources, false)

begin
    GD0SpecialAnimationGDResources.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/special/SpecialAnimation"

module ::Org; module Allbinary; module Game; module Canvas

#LayoutGDResources name=Title
class GD1SpecialAnimationGDResources &lt; ::Org::Allbinary::Animation::Special::SpecialAnimation
    attr_accessor :pointFactory, :basicColorUtil, :smallBasicColorCacheFactory, :globals, :specialAnimationResources, :animationInterfaceFactoryInterfaceFactory, :BackgroundAnimationInterfaceFactoryInterfaceArray, :BackgroundProceduralAnimationInterfaceFactoryInterfaceArray, :BackgroundLayerInfo, :BackgroundRectangleArrayOfArrays, :TitleAnimationInterfaceFactoryInterfaceArray, :TitleProceduralAnimationInterfaceFactoryInterfaceArray, :TitleLayerInfo, :TitleRectangleArrayOfArrays, :Instruction1AnimationInterfaceFactoryInterfaceArray, :Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray, :Instruction1LayerInfo, :Instruction1RectangleArrayOfArrays, :Instruction2AnimationInterfaceFactoryInterfaceArray, :Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray, :Instruction2LayerInfo, :Instruction2RectangleArrayOfArrays, :Instruction1bAnimationInterfaceFactoryInterfaceArray, :Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray, :Instruction1bLayerInfo, :Instruction1bRectangleArrayOfArrays, :BackgroundGDGameLayerFactory, :TitleGDGameLayerFactory, :Instruction1GDGameLayerFactory, :Instruction2GDGameLayerFactory, :Instruction1bGDGameLayerFactory

    def jfields_org_allbinary_game_canvas_GD1SpecialAnimationGDResources
        @pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
        @basicColorUtil = ::Org::Allbinary::Graphics::Color::BasicColorUtil.getInstance()
        @smallBasicColorCacheFactory = ::Org::Allbinary::Graphics::Color::SmallBasicColorCacheFactory.getInstance()
        @globals = GD1SpecialAnimationGlobals.getInstance()
        @specialAnimationResources = GD1SpecialAnimationResources.getInstance()
        @animationInterfaceFactoryInterfaceFactory = ::Org::Allbinary::Animation::Image::GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.new()
        @BackgroundAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@BackgroundAnimationInterfaceFactoryInterfaceArray)
        @BackgroundProceduralAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@BackgroundProceduralAnimationInterfaceFactoryInterfaceArray)
        @BackgroundLayerInfo = nil unless instance_variable_defined?(:@BackgroundLayerInfo)
        @BackgroundRectangleArrayOfArrays = nil unless instance_variable_defined?(:@BackgroundRectangleArrayOfArrays)
        @TitleAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@TitleAnimationInterfaceFactoryInterfaceArray)
        @TitleProceduralAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@TitleProceduralAnimationInterfaceFactoryInterfaceArray)
        @TitleLayerInfo = nil unless instance_variable_defined?(:@TitleLayerInfo)
        @TitleRectangleArrayOfArrays = nil unless instance_variable_defined?(:@TitleRectangleArrayOfArrays)
        @Instruction1AnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@Instruction1AnimationInterfaceFactoryInterfaceArray)
        @Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray)
        @Instruction1LayerInfo = nil unless instance_variable_defined?(:@Instruction1LayerInfo)
        @Instruction1RectangleArrayOfArrays = nil unless instance_variable_defined?(:@Instruction1RectangleArrayOfArrays)
        @Instruction2AnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@Instruction2AnimationInterfaceFactoryInterfaceArray)
        @Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray)
        @Instruction2LayerInfo = nil unless instance_variable_defined?(:@Instruction2LayerInfo)
        @Instruction2RectangleArrayOfArrays = nil unless instance_variable_defined?(:@Instruction2RectangleArrayOfArrays)
        @Instruction1bAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@Instruction1bAnimationInterfaceFactoryInterfaceArray)
        @Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray)
        @Instruction1bLayerInfo = nil unless instance_variable_defined?(:@Instruction1bLayerInfo)
        @Instruction1bRectangleArrayOfArrays = nil unless instance_variable_defined?(:@Instruction1bRectangleArrayOfArrays)
        @BackgroundGDGameLayerFactory = ::Org::Allbinary::Game::Layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY
        @TitleGDGameLayerFactory = ::Org::Allbinary::Game::Layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY
        @Instruction1GDGameLayerFactory = ::Org::Allbinary::Game::Layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY
        @Instruction2GDGameLayerFactory = ::Org::Allbinary::Game::Layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY
        @Instruction1bGDGameLayerFactory = ::Org::Allbinary::Game::Layer::NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY
    end
    

    # throws Exception
    def self.getInstanceOrCreate()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD1SpecialAnimationGDResources.new()
        end
        return @@instance
    end
    

    def self.getInstance()
        return @@instance
    end
    

    def initialize()
        super(::Org::Allbinary::Animation::AnimationBehavior.getInstance())
        jfields_org_allbinary_game_canvas_GD1SpecialAnimationGDResources
        @logUtil.putF(@commonStrings.START, self, @commonStrings.CONSTRUCTOR)
        scale = ::Org::Allbinary::Game::Layout::GDConfig.getInstance().getScaleThreed(GD1LayoutUtil.getInstance().scale)
        @animationInterfaceFactoryInterfaceFactory.init(1)
        colorAsInt = 0
        basicColor = nil
        size = 0
        animationInterfaceFactoryInterfaceComposite1 = @animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.BACKGROUND_ANIMATION_NAME)
        @BackgroundAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite1.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite1 = (@animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.BACKGROUND_PROCEDURAL_ANIMATION_NAME))
        @BackgroundProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite1.getBasicAnimationInterfaceFactoryInterfaceArray()
        @BackgroundLayerInfo = @animationInterfaceFactoryInterfaceFactory.getRectangle(@specialAnimationResources.BACKGROUND_RECTANGLE_NAME)
        @BackgroundRectangleArrayOfArrays = @animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(@specialAnimationResources.BACKGROUND_ANIMATION_NAME)
        _BackgroundBehaviorList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @BackgroundGDGameLayerFactory = ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.new(::Org::Allbinary::Animation::NullAnimationFactory.getFactoryInstance(), @globals.BackgroundGDGameLayerList, @globals.BackgroundGDGameLayerDestroyedList, [@globals.BackgroundGroupInterface], _BackgroundBehaviorList, @BackgroundAnimationInterfaceFactoryInterfaceArray, @BackgroundProceduralAnimationInterfaceFactoryInterfaceArray, @BackgroundLayerInfo, @BackgroundRectangleArrayOfArrays, ::Org::Allbinary::Game::Layer::GDRotationBehaviorFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite2 = @animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.TITLE_ANIMATION_NAME)
        @TitleAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite2.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite2 = (@animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.TITLE_PROCEDURAL_ANIMATION_NAME))
        @TitleProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite2.getBasicAnimationInterfaceFactoryInterfaceArray()
        @TitleLayerInfo = @animationInterfaceFactoryInterfaceFactory.getRectangle(@specialAnimationResources.TITLE_RECTANGLE_NAME)
        @TitleRectangleArrayOfArrays = @animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(@specialAnimationResources.TITLE_ANIMATION_NAME)
        _TitleBehaviorList = ::Org::Allbinary::Util::BasicArrayListD.new()
        colorAsInt = @basicColorUtil.getARGB(255, 178, 0, 0)
        basicColor = @smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        _TitleCustomTextAnimationFactory = @TitleAnimationInterfaceFactoryInterfaceArray[0]
        _TitleCustomTextAnimationFactory.basicColor = basicColor
        @TitleLayerInfo.setWidth((((_TitleCustomTextAnimationFactory.getWidth() / scale)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
        @TitleLayerInfo.setHeight((((_TitleCustomTextAnimationFactory.getHeight())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
        @TitleGDGameLayerFactory = Class.new(::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.is_a?(Class) ? ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory : Object) do
            include(::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory) unless ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.is_a?(Class)
            define_method(:initialize) do |*java_arguments|
                super(*java_arguments)
                @pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
            end
            

            define_method(:init) do |gdObject, scaleX, scaleY|
                scaleX = scaleX.to_f
                scaleY = scaleY.to_f
                customTextAnimationFactory = @animationInterfaceFactoryInterfaceArray[0]
                gdObject.width = (((_TitleCustomTextAnimationFactory.getWidth() / scale)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
                gdObject.height = (((customTextAnimationFactory.getHeight())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
                rectangle = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.ZERO_ZERO, (((@layerInfo.getWidth())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }), (((@layerInfo.getHeight())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>                return rectangle
            end
            java_overload :init, 3
        end.new(::Org::Allbinary::Animation::NullAnimationFactory.getFactoryInstance(), @globals.TitleGDGameLayerList, @globals.TitleGDGameLayerDestroyedList, [@globals.TitleGroupInterface], _TitleBehaviorList, @TitleAnimationInterfaceFactoryInterfaceArray, @TitleProceduralAnimationInterfaceFactoryInterfaceArray, @TitleLayerInfo, @TitleRectangleArrayOfArrays, ::Org::Allbinary::Game::Layer::GDAnimationBehaviorBaseFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite3 = @animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.INSTRUCTION1_ANIMATION_NAME)
        @Instruction1AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite3.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite3 = (@animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.INSTRUCTION1_PROCEDURAL_ANIMATION_NAME))
        @Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite3.getBasicAnimationInterfaceFactoryInterfaceArray()
        @Instruction1LayerInfo = @animationInterfaceFactoryInterfaceFactory.getRectangle(@specialAnimationResources.INSTRUCTION1_RECTANGLE_NAME)
        @Instruction1RectangleArrayOfArrays = @animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(@specialAnimationResources.INSTRUCTION1_ANIMATION_NAME)
        _Instruction1BehaviorList = ::Org::Allbinary::Util::BasicArrayListD.new()
        colorAsInt = @basicColorUtil.getARGB(255, 250, 251, 133)
        basicColor = @smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        _Instruction1CustomTextAnimationFactory = @Instruction1AnimationInterfaceFactoryInterfaceArray[0]
        _Instruction1CustomTextAnimationFactory.basicColor = basicColor
        @Instruction1LayerInfo.setWidth((((_Instruction1CustomTextAnimationFactory.getWidth() / scale)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
        @Instruction1LayerInfo.setHeight((((_Instruction1CustomTextAnimationFactory.getHeight())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
        @Instruction1GDGameLayerFactory = Class.new(::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.is_a?(Class) ? ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory : Object) do
            include(::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory) unless ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.is_a?(Class)
            define_method(:initialize) do |*java_arguments|
                super(*java_arguments)
                @pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
            end
            

            define_method(:init) do |gdObject, scaleX, scaleY|
                scaleX = scaleX.to_f
                scaleY = scaleY.to_f
                customTextAnimationFactory = @animationInterfaceFactoryInterfaceArray[0]
                gdObject.width = (((_Instruction1CustomTextAnimationFactory.getWidth() / scale)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
                gdObject.height = (((customTextAnimationFactory.getHeight())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
                rectangle = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.ZERO_ZERO, (((@layerInfo.getWidth())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }), (((@layerInfo.getHeight())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
                return rectangle
            end
            java_overload :init, 3
        end.new(::Org::Allbinary::Animation::NullAnimationFactory.getFactoryInstance(), @globals.Instruction1GDGameLayerList, @globals.Instruction1GDGameLayerDestroyedList, [@globals.Instruction1GroupInterface], _Instruction1BehaviorList, @Instruction1AnimationInterfaceFactoryInterfaceArray, @Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray, @Instruction1LayerInfo, @Instruction1RectangleArrayOfArrays, ::Org::Allbinary::Game::Layer::GDAnimationBehaviorBaseFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite4 = @animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.INSTRUCTION2_ANIMATION_NAME)
        @Instruction2AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite4.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite4 = (@animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.INSTRUCTION2_PROCEDURAL_ANIMATION_NAME))
        @Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite4.getBasicAnimationInterfaceFactoryInterfaceArray()
        @Instruction2LayerInfo = @animationInterfaceFactoryInterfaceFactory.getRectangle(@specialAnimationResources.INSTRUCTION2_RECTANGLE_NAME)
        @Instruction2RectangleArrayOfArrays = @animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(@specialAnimationResources.INSTRUCTION2_ANIMATION_NAME)
        _Instruction2BehaviorList = ::Org::Allbinary::Util::BasicArrayListD.new()
        colorAsInt = @basicColorUtil.getARGB(255, 145, 218, 76)
        basicColor = @smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        _Instruction2CustomTextAnimationFactory = @Instruction2AnimationInterfaceFactoryInterfaceArray[0]
        _Instruction2CustomTextAnimationFactory.basicColor = basicColor
        @Instruction2LayerInfo.setWidth((((_Instruction2CustomTextAnimationFactory.getWidth() / scale)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
        @Instruction2LayerInfo.setHeight((((_Instruction2CustomTextAnimationFactory.getHeight())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
        @Instruction2GDGameLayerFactory = Class.new(::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.is_a?(Class) ? ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory : Object) do
            include(::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory) unless ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.is_a?(Class)
            define_method(:initialize) do |*java_arguments|
                super(*java_arguments)
                @pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
            end
            

            define_method(:init) do |gdObject, scaleX, scaleY|
                scaleX = scaleX.to_f
                scaleY = scaleY.to_f
                customTextAnimationFactory = @animationInterfaceFactoryInterfaceArray[0]
                gdObject.width = (((_Instruction2CustomTextAnimationFactory.getWidth() / scale)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
                gdObject.height = (((customTextAnimationFactory.getHeight())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
                rectangle = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.ZERO_ZERO, (((@layerInfo.getWidth())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }), (((@layerInfo.getHeight())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
                return rectangle
            end
            java_overload :init, 3
        end.new(::Org::Allbinary::Animation::NullAnimationFactory.getFactoryInstance(), @globals.Instruction2GDGameLayerList, @globals.Instruction2GDGameLayerDestroyedList, [@globals.Instruction2GroupInterface], _Instruction2BehaviorList, @Instruction2AnimationInterfaceFactoryInterfaceArray, @Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray, @Instruction2LayerInfo, @Instruction2RectangleArrayOfArrays, ::Org::Allbinary::Game::Layer::GDAnimationBehaviorBaseFactory.getInstance())
        animationInterfaceFactoryInterfaceComposite5 = @animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.INSTRUCTION1B_ANIMATION_NAME)
        @Instruction1bAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite5.getAnimationInterfaceFactoryInterfaceArray()
        baseAnimationInterfaceFactoryInterfaceComposite5 = (@animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(@specialAnimationResources.INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME))
        @Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite5.getBasicAnimationInterfaceFactoryInterfaceArray()
        @Instruction1bLayerInfo = @animationInterfaceFactoryInterfaceFactory.getRectangle(@specialAnimationResources.INSTRUCTION1B_RECTANGLE_NAME)
        @Instruction1bRectangleArrayOfArrays = @animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(@specialAnimationResources.INSTRUCTION1B_ANIMATION_NAME)
        _Instruction1bBehaviorList = ::Org::Allbinary::Util::BasicArrayListD.new()
        colorAsInt = @basicColorUtil.getARGB(255, 250, 251, 133)
        basicColor = @smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        _Instruction1bCustomTextAnimationFactory = @Instruction1bAnimationInterfaceFactoryInterfaceArray[0]
        _Instruction1bCustomTextAnimationFactory.basicColor = basicColor
        @Instruction1bLayerInfo.setWidth((((_Instruction1bCustomTextAnimationFactory.getWidth() / scale)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
        @Instruction1bLayerInfo.setHeight((((_Instruction1bCustomTextAnimationFactory.getHeight())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
        @Instruction1bGDGameLayerFactory = Class.new(::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.is_a?(Class) ? ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory : Object) do
            include(::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory) unless ::Org::Allbinary::Game::Layer::GDCustomGameLayerFactory.is_a?(Class)
            define_method(:initialize) do |*java_arguments|
                super(*java_arguments)
                @pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
            end
            

            define_method(:init) do |gdObject, scaleX, scaleY|
                scaleX = scaleX.to_f
                scaleY = scaleY.to_f
                customTextAnimationFactory = @animationInterfaceFactoryInterfaceArray[0]
                gdObject.width = (((_Instruction1bCustomTextAnimationFactory.getWidth() / scale)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>                gdObject.height = (((customTextAnimationFactory.getHeight())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
                rectangle = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.ZERO_ZERO, (((@layerInfo.getWidth())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }), (((@layerInfo.getHeight())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
                return rectangle
            end
            java_overload :init, 3
        end.new(::Org::Allbinary::Animation::NullAnimationFactory.getFactoryInstance(), @globals.Instruction1bGDGameLayerList, @globals.Instruction1bGDGameLayerDestroyedList, [@globals.Instruction1bGroupInterface], _Instruction1bBehaviorList, @Instruction1bAnimationInterfaceFactoryInterfaceArray, @Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray, @Instruction1bLayerInfo, @Instruction1bRectangleArrayOfArrays, ::Org::Allbinary::Game::Layer::GDAnimationBehaviorBaseFactory.getInstance())
        @logUtil.putF(@commonStrings.END_, self, @commonStrings.CONSTRUCTOR)
    end

    def self.instance()
        GD1SpecialAnimationGDResources.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD1SpecialAnimationGDResources.java_static_fields unless @java_static_fields_started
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
            GD1SpecialAnimationGDResources.java_static_fields
            return GD1SpecialAnimationGDResources.const_get(name, false) if GD1SpecialAnimationGDResources.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationInterfaceFactoryInterface, "org/allbinary/animation/AnimationInterfaceFactoryInterface" unless const_defined?(:AnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationInterfaceFactoryInterfaceComposite, "org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite" unless const_defined?(:AnimationInterfaceFactoryInterfaceComposite, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :BaseAnimationInterfaceFactoryInterfaceComposite, "org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite" unless const_defined?(:BaseAnimationInterfaceFactoryInterfaceComposite, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :BasicAnimationInterfaceFactoryInterface, "org/allbinary/animation/BasicAnimationInterfaceFactoryInterface" unless const_defined?(:BasicAnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :ProceduralAnimationInterfaceFactoryInterface, "org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface" unless const_defined?(:ProceduralAnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :RotationAnimationFactory, "org/allbinary/animation/RotationAnimationFactory" unless const_defined?(:RotationAnimationFactory, false); end; end; end
module ::Org; module Allbinary; module Animation; module Image; autoload :GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "org/allbinary/animation/image/GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" unless const_defined?(:GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, false); end; end; end; end
module ::Org; module Allbinary; module Animation; module Compound; autoload :SliderAnimationInterfaceFactory, "org/allbinary/animation/compound/SliderAnimationInterfaceFactory" unless const_defined?(:SliderAnimationInterfaceFactory, false); end; end; end; end
module ::Org; module Allbinary; module Animation; autoload :NullAnimationFactory, "org/allbinary/animation/NullAnimationFactory" unless const_defined?(:NullAnimationFactory, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :NullRotationAnimationFactory, "org/allbinary/animation/NullRotationAnimationFactory" unless const_defined?(:NullRotationAnimationFactory, false); end; end; end
module ::Org; module Allbinary; module Animation; module Text; autoload :CustomTextAnimationFactory, "org/allbinary/animation/text/CustomTextAnimationFactory" unless const_defined?(:CustomTextAnimationFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayerFactory, "org/allbinary/game/layer/GDGameLayerFactory" unless const_defined?(:GDGameLayerFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDCustomGameLayerFactory, "org/allbinary/game/layer/GDCustomGameLayerFactory" unless const_defined?(:GDCustomGameLayerFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Identification; autoload :Group, "org/allbinary/game/identification/Group" unless const_defined?(:Group, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDSingleAnimationBehaviorFactory, "org/allbinary/game/layer/GDSingleAnimationBehaviorFactory" unless const_defined?(:GDSingleAnimationBehaviorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDIndividualAnimationBehaviorFactory, "org/allbinary/game/layer/GDIndividualAnimationBehaviorFactory" unless const_defined?(:GDIndividualAnimationBehaviorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDAnimationBehaviorBase, "org/allbinary/game/layer/GDAnimationBehaviorBase" unless const_defined?(:GDAnimationBehaviorBase, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDAnimationBehaviorBaseFactory, "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory" unless const_defined?(:GDAnimationBehaviorBaseFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDPrimitiveDrawing, "org/allbinary/game/layer/GDPrimitiveDrawing" unless const_defined?(:GDPrimitiveDrawing, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDRectOnlyPrimitiveDrawing, "org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing" unless const_defined?(:GDRectOnlyPrimitiveDrawing, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDPrimitiveDrawingLinesOnly, "org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly" unless const_defined?(:GDPrimitiveDrawingLinesOnly, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDPrimitiveDrawingLinesOnlyAnimationFactory, "org/allbinary/game/layer/GDPrimitiveDrawingLinesOnlyAnimationFactory" unless const_defined?(:GDPrimitiveDrawingLinesOnlyAnimationFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDPrimitiveDrawingAnimationFactory, "org/allbinary/game/layer/GDPrimitiveDrawingAnimationFactory" unless const_defined?(:GDPrimitiveDrawingAnimationFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDRectOnlyPrimitiveDrawingAnimationFactory, "org/allbinary/game/layer/GDRectOnlyPrimitiveDrawingAnimationFactory" unless const_defined?(:GDRectOnlyPrimitiveDrawingAnimationFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDSoftJoystickAnimationBehaviorBaseFactory, "org/allbinary/game/layer/GDSoftJoystickAnimationBehaviorBaseFactory" unless const_defined?(:GDSoftJoystickAnimationBehaviorBaseFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Form; autoload :GDSliderAnimationBehaviorFactory, "org/allbinary/game/layer/form/GDSliderAnimationBehaviorFactory" unless const_defined?(:GDSliderAnimationBehaviorFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Form; autoload :GDTextInputAnimationBehaviorFactory, "org/allbinary/game/layer/form/GDTextInputAnimationBehaviorFactory" unless const_defined?(:GDTextInputAnimationBehaviorFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :GDConditionWithGroupActions, "org/allbinary/game/layer/special/GDConditionWithGroupActions" unless const_defined?(:GDConditionWithGroupActions, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorUtil, "org/allbinary/graphics/color/BasicColorUtil" unless const_defined?(:BasicColorUtil, false); end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>module ::Org; module Allbinary; module Graphics; module Color; autoload :SmallBasicColorCacheFactory, "org/allbinary/graphics/color/SmallBasicColorCacheFactory" unless const_defined?(:SmallBasicColorCacheFactory, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Media; autoload :ScaleProperties, "org/allbinary/media/ScaleProperties" unless const_defined?(:ScaleProperties, false); end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDRotationBehaviorFactory, "org/allbinary/game/layer/GDRotationBehaviorFactory" unless const_defined?(:GDRotationBehaviorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :Features, "org/allbinary/game/configuration/feature/Features" unless const_defined?(:Features, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Opengles; autoload :OpenGLFeatureFactory, "org/allbinary/graphics/opengles/OpenGLFeatureFactory" unless const_defined?(:OpenGLFeatureFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :NullGDGameLayerFactory, "org/allbinary/game/layer/NullGDGameLayerFactory" unless const_defined?(:NullGDGameLayerFactory, false); end; end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
autoload :GD1LayoutUtil, "org/allbinary/game/canvas/GD1LayoutUtil" unless const_defined?(:GD1LayoutUtil, false)
autoload :GD1SpecialAnimationGlobals, "org/allbinary/game/canvas/GD1SpecialAnimationGlobals" unless const_defined?(:GD1SpecialAnimationGlobals, false)
autoload :GD1SpecialAnimationResources, "org/allbinary/game/canvas/GD1SpecialAnimationResources" unless const_defined?(:GD1SpecialAnimationResources, false)

begin
    GD1SpecialAnimationGDResources.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
