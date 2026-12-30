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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutSceneAsSpecialAnimationGlobals</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#game
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/layer/event/LayerManagerEventListener"
require "org/allbinary/game/canvas/GDSceneGlobals"

module ::Org; module Allbinary; module Game; module Canvas

#LayoutGlobals name=Phase1
class GD0SpecialAnimationGlobals &lt; GDSceneGlobals
    attr_accessor :logUtil, :commonStrings, :stringUtil, :EMPTY_STRING, :nullUtil, :arrayUtil, :groupFactory, :gameTickDisplayInfoSingleton, :smallIntegerSingletonFactory, :pointFactory, :gdNodeUtil, :touchMotionGestureFactory, :PROCESS_RELEASE, :highscoreSubmissionComplete, :LandscapeBasesGDNode, :PortraitBasesGDNode, :graphics, :ENEMY_OBJECT_GROUPS_NAME, :EnemyGroupInterface, :EnemyGDGameLayerListOfList, :EnemyGDGameLayerRemoveListOfList, :EnemyCacheGDGameLayerListOfList, :EnemyGDConditionWithGroupActionsList, :Invader1GDGameLayerList, :Invader1RemoveList, :Invader1RectangleList, :INVADER, :Invader2GDGameLayerList, :Invader2RemoveList, :Invader2RectangleList, :Invader3GDGameLayerList, :Invader3RemoveList, :Invader3RectangleList, :ShipGDGameLayerList, :ShipRemoveList, :ShipRectangleList, :SHIP, :BackgroundGDGameLayerList, :BackgroundRemoveList, :BackgroundRectangleList, :BulletGDGameLayerList, :BulletRemoveList, :BulletRectangleList, :LeftGDGameLayerList, :LeftRemoveList, :LeftRectangleList, :RightGDGameLayerList, :RightRemoveList, :RightRectangleList, :FireGDGameLayerList, :FireRemoveList, :FireRectangleList, :ScoreTEXTGDGameLayerList, :ScoreTEXTRemoveList, :ScoreTEXTRectangleList, :ScoreNUMGDGameLayerList, :ScoreNUMRemoveList, :ScoreNUMRectangleList, :UFOGDGameLayerList, :UFORemoveList, :UFORectangleList, :BombGDGameLayerList, :BombRemoveList, :BombRectangleList, :CountGDGameLayerList, :CountRemoveList, :CountRectangleList, :BombTextNUMGDGameLayerList, :BombTextNUMRemoveList, :BombTextNUMRectangleList, :BaseGDGameLayerList, :BaseRemoveList, :BaseRectangleList, :ShipGDInstanceGDGameLayerList, :BackgroundGDInstanceGDGameLayerList, :LeftGDInstanceGDGameLayerList, :RightGDInstanceGDGameLayerList, :FireGDInstanceGDGameLayerList, :ScoreTEXTGDInstanceGDGameLayerList, :ScoreNUMGDInstanceGDGameLayerList, :CountGDInstanceGDGameLayerList, :BombTextNUMGDInstanceGDGameLayerList, :BaseGDInstanceGDGameLayerList, :destroyOutsideBehavior, :Invader1CacheGDGameLayerList, :Invader2CacheGDGameLayerList, :Invader3CacheGDGameLayerList, :ShipCacheGDGameLayerList, :BackgroundCacheGDGameLayerList, :BulletCacheGDGameLayerList, :LeftCacheGDGameLayerList, :RightCacheGDGameLayerList, :FireCacheGDGameLayerList, :ScoreTEXTCacheGDGameLayerList, :ScoreNUMCacheGDGameLayerList, :UFOCacheGDGameLayerList, :BombCacheGDGameLayerList, :CountCacheGDGameLayerList, :BombTextNUMCacheGDGameLayerList, :BaseCacheGDGameLayerList, :INVADER1_OBJECT_NAME, :INVADER2_OBJECT_NAME, :INVADER3_OBJECT_NAME, :SHIP_OBJECT_NAME, :BACKGROUND_OBJECT_NAME, :BULLET_OBJECT_NAME, :LEFT_OBJECT_NAME, :RIGHT_OBJECT_NAME, :FIRE_OBJECT_NAME, :SCORETEXT_OBJECT_NAME, :SCORENUM_OBJECT_NAME, :UFO_OBJECT_NAME, :BOMB_OBJECT_NAME, :COUNT_OBJECT_NAME, :BOMBTEXTNUM_OBJECT_NAME, :BASE_OBJECT_NAME, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :SPRITE, :TEXTOBJECT__TEXT, :enemyDirection, :enemyCount, :delayNominator, :enemyRow, :invader1Count, :invader2Count, :invader3Count, :UFOTime, :bombCount, :randomValue, :BOMB_MAX, :bombFrequency, :InvaderTimerTimeDelayHelper, :mouseButtonGDNode_19564, :UFOTimerTimeDelayHelper, :eventListenerInterfaceLastPoint, :lastPointGDNode, :inUseMotionEventListIndex, :processingMotionEventListIndex, :motionEventListOfList, :inUseScrollingMotionEventListIndex, :processingScrollingMotionEventListIndex, :scrollingMotionEventListOfList, :lastMotionGestureInput, :lastScrollingMotionGestureInput, :Invader1GroupInterface, :Invader2GroupInterface, :Invader3GroupInterface, :ShipGroupInterface, :BackgroundGroupInterface, :BulletGroupInterface, :LeftGroupInterface, :RightGroupInterface, :FireGroupInterface, :ScoreTEXTGroupInterface, :ScoreNUMGroupInterface, :UFOGroupInterface, :BombGroupInterface, :CountGroupInterface, :BombTextNUMGroupInterface, :BaseGroupInterface, :Invader1GDGameLayerDestroyedList, :Invader2GDGameLayerDestroyedList, :Invader3GDGameLayerDestroyedList, :ShipGDGameLayerDestroyedList, :BackgroundGDGameLayerDestroyedList, :BulletGDGameLayerDestroyedList, :LeftGDGameLayerDestroyedList, :RightGDGameLayerDestroyedList, :FireGDGameLayerDestroyedList, :ScoreTEXTGDGameLayerDestroyedList, :ScoreNUMGDGameLayerDestroyedList, :UFOGDGameLayerDestroyedList, :BombGDGameLayerDestroyedList, :CountGDGameLayerDestroyedList, :BombTextNUMGDGameLayerDestroyedList, :BaseGDGameLayerDestroyedList, :layerManagerEventListener
class LayoutSceneLayerManagerEventListener &lt; ::Org::Allbinary::Layer::Event::LayerManagerEventListener
            attr_accessor :gdGameGlobals

            def jfields_org_allbinary_game_canvas_GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener
                @gdGameGlobals = nil unless instance_variable_defined?(:@gdGameGlobals)
            end
            

            def initialize(gdGameGlobals)
                super()
                jfields_org_allbinary_game_canvas_GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener
                @gdGameGlobals = gdGameGlobals
            end
            

            # throws Exception
            def onDeleteLayerManagerEvent(layerManagerEvent)
                layerInterface = layerManagerEvent.getLayerInterface()
                @gdGameGlobals.layerManagerEventListenerRemove(layerInterface)
            end
            java_overload :onDeleteLayerManagerEvent, 1, -&gt; { [::Org::Allbinary::Layer::Event::LayerManagerEvent] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Layer::Event::LayerManagerEvent)) end
        end

    def jfields_org_allbinary_game_canvas_GD0SpecialAnimationGlobals
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
        @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        @EMPTY_STRING = @stringUtil.EMPTY_STRING
        @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
        @arrayUtil = ::Org::Allbinary::Util::ArrayUtil.getInstance()
        @groupFactory = ::Org::Allbinary::Game::Identification::GroupFactory.getInstance()
        @gameTickDisplayInfoSingleton = ::Org::Allbinary::Graphics::Displayable::GameTickDisplayInfoSingleton.getInstance()
        @smallIntegerSingletonFactory = ::Org::Allbinary::Logic::MathPackage::SmallIntegerSingletonFactory.getInstance()
        @pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
        @gdNodeUtil = ::Org::Allbinary::Game::Layout::GDNodeUtil.getInstance()
        @touchMotionGestureFactory = ::Org::Allbinary::Input::Motion::Gesture::TouchMotionGestureFactory.getInstance()
        @PROCESS_RELEASE = "processReleased"
        @highscoreSubmissionComplete = false
        @LandscapeBasesGDNode = @gdNodeUtil.NULL_GDNODE
        @PortraitBasesGDNode = @gdNodeUtil.NULL_GDNODE
        @graphics = ::Javax::Microedition::Lcdui::Graphics.new()
        @ENEMY_OBJECT_GROUPS_NAME = "Enemy"
        @EnemyGroupInterface = @groupFactory.getNextGroupByName(@ENEMY_OBJECT_GROUPS_NAME)
        @EnemyGDGameLayerListOfList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @EnemyGDGameLayerRemoveListOfList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @EnemyCacheGDGameLayerListOfList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @EnemyGDConditionWithGroupActionsList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @Invader1GDGameLayerList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @Invader1RemoveList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @Invader1RectangleList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @INVADER = "Invader"
        @Invader2GDGameLayerList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @Invader2RemoveList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @Invader2RectangleList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @Invader3GDGameLayerList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @Invader3RemoveList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @Invader3RectangleList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @ShipGDGameLayerList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @ShipRemoveList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @ShipRectangleList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @SHIP = "Ship"
        @BackgroundGDGameLayerList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @BackgroundRemoveList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @BackgroundRectangleList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @BulletGDGameLayerList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @BulletRemoveList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @BulletRectangleList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @LeftGDGameLayerList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @LeftRemoveList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @LeftRectangleList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @RightGDGameLayerList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @RightRemoveList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @RightRectangleList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @FireGDGameLayerList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @FireRemoveList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @FireRectangleList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @ScoreTEXTGDGameLayerList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @ScoreTEXTRemoveList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @ScoreTEXTRectangleList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @ScoreNUMGDGameLayerList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @ScoreNUMRemoveList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @ScoreNUMRectangleList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @UFOGDGameLayerList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @UFORemoveList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @UFORectangleList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @BombGDGameLayerList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @BombRemoveList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @BombRectangleList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @CountGDGameLayerList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @CountRemoveList = ::Org::Allbinary::Util::BasicArrayListD.new()
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        @CountRectangleList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @BombTextNUMGDGameLayerList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @BombTextNUMRemoveList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @BombTextNUMRectangleList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @BaseGDGameLayerList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @BaseRemoveList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @BaseRectangleList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @ShipGDInstanceGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @BackgroundGDInstanceGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @LeftGDInstanceGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @RightGDInstanceGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @FireGDInstanceGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @ScoreTEXTGDInstanceGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @ScoreNUMGDInstanceGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @CountGDInstanceGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @BombTextNUMGDInstanceGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @BaseGDInstanceGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @destroyOutsideBehavior = ::Org::Allbinary::Game::Layer::Behavior::DestroyOutsideBehavior.new()
        @Invader1CacheGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @Invader2CacheGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @Invader3CacheGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @ShipCacheGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @BackgroundCacheGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @BulletCacheGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @LeftCacheGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @RightCacheGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @FireCacheGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @ScoreTEXTCacheGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @ScoreNUMCacheGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @UFOCacheGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @BombCacheGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @CountCacheGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @BombTextNUMCacheGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @BaseCacheGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @INVADER1_OBJECT_NAME = "Invader1"
        @INVADER2_OBJECT_NAME = "Invader2"
        @INVADER3_OBJECT_NAME = "Invader3"
        @SHIP_OBJECT_NAME = "Ship"
        @BACKGROUND_OBJECT_NAME = "Background"
        @BULLET_OBJECT_NAME = "Bullet"
        @LEFT_OBJECT_NAME = "Left"
        @RIGHT_OBJECT_NAME = "Right"
        @FIRE_OBJECT_NAME = "Fire"
        @SCORETEXT_OBJECT_NAME = "ScoreTEXT"
        @SCORENUM_OBJECT_NAME = "ScoreNUM"
        @UFO_OBJECT_NAME = "UFO"
        @BOMB_OBJECT_NAME = "Bomb"
        @COUNT_OBJECT_NAME = "Count"
        @BOMBTEXTNUM_OBJECT_NAME = "BombTextNUM"
        @BASE_OBJECT_NAME = "Base"
        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        @gameGlobals = GDGameGlobals.getInstance()
        @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
        @SPRITE = @gameGlobals.SPRITE
        @TEXTOBJECT__TEXT = @gameGlobals.TEXTOBJECT__TEXT
        @enemyDirection = 0
        @enemyCount = 0
        @delayNominator = 0
        @enemyRow = 0
        @invader1Count = 0
        @invader2Count = 0
        @invader3Count = 0
        @UFOTime = 0
        @bombCount = 0
        @randomValue = 0
        @BOMB_MAX = 0
        @bombFrequency = 0
        @InvaderTimerTimeDelayHelper = ::Org::Allbinary::TimePackage::TimeDelayHelper.new(((((1000 * @gdUtil.Variable(@delayNominator)).java_div(@gdUtil.GlobalVariable(@gameGlobals.defaultDenominator)))).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
        @mouseButtonGDNode_19564 = @gdNodeUtil.NULL_GDNODE
        @UFOTimerTimeDelayHelper = ::Org::Allbinary::TimePackage::TimeDelayHelper.new((1000 * 15))
        @eventListenerInterfaceLastPoint = ::Org::Allbinary::Input::Motion::Gesture::Observer::GDMotionGestureEventListener::NULL_GD_MOTION_GESTURE_EVENT_LISTENER
        @lastPointGDNode = @gdNodeUtil.NULL_GDNODE
        @inUseMotionEventListIndex = 0
        @processingMotionEventListIndex = 0
        @motionEventListOfList = [::Org::Allbinary::Util::BasicArrayListD.new(), ::Org::Allbinary::Util::BasicArrayListD.new()]
        @inUseScrollingMotionEventListIndex = 0
        @processingScrollingMotionEventListIndex = 0
        @scrollingMotionEventListOfList = [::Org::Allbinary::Util::BasicArrayListD.new(), ::Org::Allbinary::Util::BasicArrayListD.new()]
        @lastMotionGestureInput = @touchMotionGestureFactory.NO_MOTION
        @lastScrollingMotionGestureInput = @touchMotionGestureFactory.NO_MOTION
        @Invader1GroupInterface = nil unless instance_variable_defined?(:@Invader1GroupInterface)
        @Invader2GroupInterface = nil unless instance_variable_defined?(:@Invader2GroupInterface)
        @Invader3GroupInterface = nil unless instance_variable_defined?(:@Invader3GroupInterface)
        @ShipGroupInterface = nil unless instance_variable_defined?(:@ShipGroupInterface)
        @BackgroundGroupInterface = nil unless instance_variable_defined?(:@BackgroundGroupInterface)
        @BulletGroupInterface = nil unless instance_variable_defined?(:@BulletGroupInterface)
        @LeftGroupInterface = nil unless instance_variable_defined?(:@LeftGroupInterface)
        @RightGroupInterface = nil unless instance_variable_defined?(:@RightGroupInterface)
        @FireGroupInterface = nil unless instance_variable_defined?(:@FireGroupInterface)
        @ScoreTEXTGroupInterface = nil unless instance_variable_defined?(:@ScoreTEXTGroupInterface)
        @ScoreNUMGroupInterface = nil unless instance_variable_defined?(:@ScoreNUMGroupInterface)
        @UFOGroupInterface = nil unless instance_variable_defined?(:@UFOGroupInterface)
        @BombGroupInterface = nil unless instance_variable_defined?(:@BombGroupInterface)
        @CountGroupInterface = nil unless instance_variable_defined?(:@CountGroupInterface)
        @BombTextNUMGroupInterface = nil unless instance_variable_defined?(:@BombTextNUMGroupInterface)
        @BaseGroupInterface = nil unless instance_variable_defined?(:@BaseGroupInterface)
        @Invader1GDGameLayerDestroyedList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @Invader2GDGameLayerDestroyedList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @Invader3GDGameLayerDestroyedList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @ShipGDGameLayerDestroyedList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @BackgroundGDGameLayerDestroyedList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @BulletGDGameLayerDestroyedList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @LeftGDGameLayerDestroyedList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @RightGDGameLayerDestroyedList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @FireGDGameLayerDestroyedList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @ScoreTEXTGDGameLayerDestroyedList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @ScoreNUMGDGameLayerDestroyedList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @UFOGDGameLayerDestroyedList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @BombGDGameLayerDestroyedList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @CountGDGameLayerDestroyedList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @BombTextNUMGDGameLayerDestroyedList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @BaseGDGameLayerDestroyedList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @layerManagerEventListener = nil unless instance_variable_defined?(:@layerManagerEventListener)
    end
    

    def self.getInstanceOrCreate()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD0SpecialAnimationGlobals.new()
        end
        return @@instance
    end
    

    def self.getInstance()
        return @@instance
    end
    

    def reset()
        @enemyDirection = 0
        @enemyCount = 0
        @delayNominator = 0
        @enemyRow = 0
        @invader1Count = 0
        @invader2Count = 0
        @invader3Count = 0
        @UFOTime = 0
        @bombCount = 0
        @randomValue = 0
        @BOMB_MAX = 0
        @bombFrequency = 0
    end
    java_overload :reset, 0
    

    def initialize()
        super()
        jfields_org_allbinary_game_canvas_GD0SpecialAnimationGlobals
        scale = GD0LayoutUtil.getInstance().scale
        scaleLayout = 1
        scaleTouchButtons = 1.0
        @Invader1GroupInterface = @groupFactory.getNextGroupByName(@INVADER1_OBJECT_NAME)
        @Invader2GroupInterface = @groupFactory.getNextGroupByName(@INVADER2_OBJECT_NAME)
        @Invader3GroupInterface = @groupFactory.getNextGroupByName(@INVADER3_OBJECT_NAME)
        @ShipGroupInterface = @groupFactory.getNextGroupByName(@SHIP_OBJECT_NAME)
        @BackgroundGroupInterface = @groupFactory.getNextGroupByName(@BACKGROUND_OBJECT_NAME)
        @BulletGroupInterface = @groupFactory.getNextGroupByName(@BULLET_OBJECT_NAME)
        @LeftGroupInterface = @groupFactory.getNextGroupByName(@LEFT_OBJECT_NAME)
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        @RightGroupInterface = @groupFactory.getNextGroupByName(@RIGHT_OBJECT_NAME)
        @FireGroupInterface = @groupFactory.getNextGroupByName(@FIRE_OBJECT_NAME)
        @ScoreTEXTGroupInterface = @groupFactory.getNextGroupByName(@SCORETEXT_OBJECT_NAME)
        @ScoreNUMGroupInterface = @groupFactory.getNextGroupByName(@SCORENUM_OBJECT_NAME)
        @UFOGroupInterface = @groupFactory.getNextGroupByName(@UFO_OBJECT_NAME)
        @BombGroupInterface = @groupFactory.getNextGroupByName(@BOMB_OBJECT_NAME)
        @CountGroupInterface = @groupFactory.getNextGroupByName(@COUNT_OBJECT_NAME)
        @BombTextNUMGroupInterface = @groupFactory.getNextGroupByName(@BOMBTEXTNUM_OBJECT_NAME)
        @BaseGroupInterface = @groupFactory.getNextGroupByName(@BASE_OBJECT_NAME)
        @EnemyGDGameLayerListOfList.add(@Invader1GDGameLayerList)
        @EnemyGDGameLayerRemoveListOfList.add(@Invader1RemoveList)
        @EnemyCacheGDGameLayerListOfList.add(@Invader1CacheGDGameLayerList)
        @EnemyGDGameLayerListOfList.add(@Invader2GDGameLayerList)
        @EnemyGDGameLayerRemoveListOfList.add(@Invader2RemoveList)
        @EnemyCacheGDGameLayerListOfList.add(@Invader2CacheGDGameLayerList)
        @EnemyGDGameLayerListOfList.add(@Invader3GDGameLayerList)
        @EnemyGDGameLayerRemoveListOfList.add(@Invader3RemoveList)
        @EnemyCacheGDGameLayerListOfList.add(@Invader3CacheGDGameLayerList)
        layerManagerEventHandler = ::Org::Allbinary::Layer::Event::LayerManagerEventHandler.getInstance()
        # local class LayoutSceneLayerManagerEventListener is defined in the class body
        @layerManagerEventListener = LayoutSceneLayerManagerEventListener.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize, self) }
        layerManagerEventHandler.addListener(@layerManagerEventListener)
    end
    

    def layerManagerEventListenerRemove(layerInterface)
        if @Invader1GDGameLayerDestroyedList.contains(layerInterface)
            @Invader1GDGameLayerDestroyedList.remove(layerInterface)
            if !(@Invader1CacheGDGameLayerList.contains(layerInterface))
                @Invader1CacheGDGameLayerList.add(layerInterface)
            else
            end
        end
        if @Invader2GDGameLayerDestroyedList.contains(layerInterface)
            @Invader2GDGameLayerDestroyedList.remove(layerInterface)
            if !(@Invader2CacheGDGameLayerList.contains(layerInterface))
                @Invader2CacheGDGameLayerList.add(layerInterface)
            else
            end
        end
        if @Invader3GDGameLayerDestroyedList.contains(layerInterface)
            @Invader3GDGameLayerDestroyedList.remove(layerInterface)
            if !(@Invader3CacheGDGameLayerList.contains(layerInterface))
                @Invader3CacheGDGameLayerList.add(layerInterface)
            else
            end
        end
        if @ShipGDGameLayerDestroyedList.contains(layerInterface)
            @ShipGDGameLayerDestroyedList.remove(layerInterface)
            if !(@ShipCacheGDGameLayerList.contains(layerInterface))
                @ShipCacheGDGameLayerList.add(layerInterface)
            else
            end
        end
        if @BackgroundGDGameLayerDestroyedList.contains(layerInterface)
            @BackgroundGDGameLayerDestroyedList.remove(layerInterface)
            if !(@BackgroundCacheGDGameLayerList.contains(layerInterface))
                @BackgroundCacheGDGameLayerList.add(layerInterface)
            else
            end
        end
        if @BulletGDGameLayerDestroyedList.contains(layerInterface)
            @BulletGDGameLayerDestroyedList.remove(layerInterface)
            if !(@BulletCacheGDGameLayerList.contains(layerInterface))
                @BulletCacheGDGameLayerList.add(layerInterface)
            else
            end
        end
        if @LeftGDGameLayerDestroyedList.contains(layerInterface)
            @LeftGDGameLayerDestroyedList.remove(layerInterface)
            if !(@LeftCacheGDGameLayerList.contains(layerInterface))
                @LeftCacheGDGameLayerList.add(layerInterface)
            else
            end
        end
        if @RightGDGameLayerDestroyedList.contains(layerInterface)
            @RightGDGameLayerDestroyedList.remove(layerInterface)
            if !(@RightCacheGDGameLayerList.contains(layerInterface))
                @RightCacheGDGameLayerList.add(layerInterface)
            else
            end
        end
        if @FireGDGameLayerDestroyedList.contains(layerInterface)
            @FireGDGameLayerDestroyedList.remove(layerInterface)
            if !(@FireCacheGDGameLayerList.contains(layerInterface))
                @FireCacheGDGameLayerList.add(layerInterface)
            else
            end
        end
        if @UFOGDGameLayerDestroyedList.contains(layerInterface)
            @UFOGDGameLayerDestroyedList.remove(layerInterface)
            if !(@UFOCacheGDGameLayerList.contains(layerInterface))
                @UFOCacheGDGameLayerList.add(layerInterface)
            else
            end
        end
        if @BombGDGameLayerDestroyedList.contains(layerInterface)
            @BombGDGameLayerDestroyedList.remove(layerInterface)
            if !(@BombCacheGDGameLayerList.contains(layerInterface))
                @BombCacheGDGameLayerList.add(layerInterface)
            else
            end
        end
        if @BaseGDGameLayerDestroyedList.contains(layerInterface)
            @BaseGDGameLayerDestroyedList.remove(layerInterface)
            if !(@BaseCacheGDGameLayerList.contains(layerInterface))
                @BaseCacheGDGameLayerList.add(layerInterface)
            else
            end
        end
    end
    java_overload :layerManagerEventListenerRemove, 1, -&gt; { [::Org::Allbinary::Layer::AllBinaryLayer] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Layer::AllBinaryLayer)) end

    def self.instance()
        GD0SpecialAnimationGlobals.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD0SpecialAnimationGlobals.java_static_fields unless @java_static_fields_started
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
            GD0SpecialAnimationGlobals.java_static_fields
            return GD0SpecialAnimationGlobals.const_get(name, false) if GD0SpecialAnimationGlobals.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Font, "javax/microedition/lcdui/Font" unless const_defined?(:Font, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONArray, "org/json/me/JSONArray" unless const_defined?(:JSONArray, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONTokener, "org/json/me/JSONTokener" unless const_defined?(:JSONTokener, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Animation; module Text; autoload :CustomTextAnimation, "org/allbinary/animation/text/CustomTextAnimation" unless const_defined?(:CustomTextAnimation, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDExtensionGDNodes, "org/allbinary/game/canvas/GDExtensionGDNodes" unless const_defined?(:GDExtensionGDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :GDStructure, "org/allbinary/game/configuration/persistance/GDStructure" unless const_defined?(:GDStructure, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Identification; autoload :Group, "org/allbinary/game/identification/Group" unless const_defined?(:Group, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Identification; autoload :GroupFactory, "org/allbinary/game/identification/GroupFactory" unless const_defined?(:GroupFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :GameInputProcessor, "org/allbinary/game/input/GameInputProcessor" unless const_defined?(:GameInputProcessor, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :InputFactory, "org/allbinary/game/input/InputFactory" unless const_defined?(:InputFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Behavior; autoload :DestroyOutsideBehavior, "org/allbinary/game/layer/behavior/DestroyOutsideBehavior" unless const_defined?(:DestroyOutsideBehavior, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Behavior; autoload :GDBehavior, "org/allbinary/game/layer/behavior/GDBehavior" unless const_defined?(:GDBehavior, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :SWTUtil, "org/allbinary/game/layer/SWTUtil" unless const_defined?(:SWTUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayerStrings, "org/allbinary/game/layer/GDGameLayerStrings" unless const_defined?(:GDGameLayerStrings, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :GDConditionWithGroupActions, "org/allbinary/game/layer/special/GDConditionWithGroupActions" unless const_defined?(:GDConditionWithGroupActions, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :TempGameLayerUtil, "org/allbinary/game/layer/special/TempGameLayerUtil" unless const_defined?(:TempGameLayerUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNode, "org/allbinary/game/layout/GDNode" unless const_defined?(:GDNode, false); end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>module ::Org; module Allbinary; module Game; module Layout; autoload :GDNodes, "org/allbinary/game/layout/GDNodes" unless const_defined?(:GDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNodeUtil, "org/allbinary/game/layout/GDNodeUtil" unless const_defined?(:GDNodeUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Rand; autoload :MyRandomFactory, "org/allbinary/game/rand/MyRandomFactory" unless const_defined?(:MyRandomFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :MotionGestureInput, "org/allbinary/input/motion/gesture/MotionGestureInput" unless const_defined?(:MotionGestureInput, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :BaseMotionGestureEventListener, "org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener" unless const_defined?(:BaseMotionGestureEventListener, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :GDMotionGestureEventListener, "org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener" unless const_defined?(:GDMotionGestureEventListener, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Layer; autoload :AllBinaryLayer, "org/allbinary/layer/AllBinaryLayer" unless const_defined?(:AllBinaryLayer, false); end; end; end
module ::Org; module Allbinary; module Layer; module Event; autoload :LayerManagerEvent, "org/allbinary/layer/event/LayerManagerEvent" unless const_defined?(:LayerManagerEvent, false); end; end; end; end
module ::Org; module Allbinary; module Layer; module Event; autoload :LayerManagerEventHandler, "org/allbinary/layer/event/LayerManagerEventHandler" unless const_defined?(:LayerManagerEventHandler, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :TouchMotionGestureFactory, "org/allbinary/input/motion/gesture/TouchMotionGestureFactory" unless const_defined?(:TouchMotionGestureFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Util; module Event; autoload :EventListenerInterface, "org/allbinary/logic/util/event/EventListenerInterface" unless const_defined?(:EventListenerInterface, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :Sound, "org/allbinary/media/audio/Sound" unless const_defined?(:Sound, false); end; end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :GameTickTimeDelayHelper, "org/allbinary/time/GameTickTimeDelayHelper" unless const_defined?(:GameTickTimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :TimeDelayHelper, "org/allbinary/time/TimeDelayHelper" unless const_defined?(:TimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :SmallIntegerSingletonFactory, "org/allbinary/logic/math/SmallIntegerSingletonFactory" unless const_defined?(:SmallIntegerSingletonFactory, false); end; end; end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end
autoload :GD0LayoutUtil, "org/allbinary/game/canvas/GD0LayoutUtil" unless const_defined?(:GD0LayoutUtil, false)
autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false)

begin
    GD0SpecialAnimationGlobals.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>#game
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/layer/event/LayerManagerEventListener"
require "org/allbinary/game/canvas/GDSceneGlobals"

module ::Org; module Allbinary; module Game; module Canvas

#LayoutGlobals name=Title
class GD1SpecialAnimationGlobals &lt; GDSceneGlobals
    attr_accessor :logUtil, :commonStrings, :stringUtil, :EMPTY_STRING, :nullUtil, :arrayUtil, :groupFactory, :gameTickDisplayInfoSingleton, :smallIntegerSingletonFactory, :pointFactory, :gdNodeUtil, :touchMotionGestureFactory, :PROCESS_RELEASE, :highscoreSubmissionComplete, :graphics, :BackgroundGDGameLayerList, :BackgroundRemoveList, :BackgroundRectangleList, :TitleGDGameLayerList, :TitleRemoveList, :TitleRectangleList, :Instruction1GDGameLayerList, :Instruction1RemoveList, :Instruction1RectangleList, :Instruction2GDGameLayerList, :Instruction2RemoveList, :Instruction2RectangleList, :Instruction1bGDGameLayerList, :Instruction1bRemoveList, :Instruction1bRectangleList, :BackgroundGDInstanceGDGameLayerList, :TitleGDInstanceGDGameLayerList, :Instruction1GDInstanceGDGameLayerList, :Instruction2GDInstanceGDGameLayerList, :Instruction1bGDInstanceGDGameLayerList, :BackgroundCacheGDGameLayerList, :TitleCacheGDGameLayerList, :Instruction1CacheGDGameLayerList, :Instruction2CacheGDGameLayerList, :Instruction1bCacheGDGameLayerList, :BACKGROUND_OBJECT_NAME, :TITLE_OBJECT_NAME, :INSTRUCTION1_OBJECT_NAME, :INSTRUCTION2_OBJECT_NAME, :INSTRUCTION1B_OBJECT_NAME, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :SPRITE, :TEXTOBJECT__TEXT, :mouseButtonGDNode_22392, :eventListenerInterfaceLastPoint, :lastPointGDNode, :inUseMotionEventListIndex, :processingMotionEventListIndex, :motionEventListOfList, :inUseScrollingMotionEventListIndex, :processingScrollingMotionEventListIndex, :scrollingMotionEventListOfList, :lastMotionGestureInput, :lastScrollingMotionGestureInput, :BackgroundGroupInterface, :TitleGroupInterface, :Instruction1GroupInterface, :Instruction2GroupInterface, :Instruction1bGroupInterface, :BackgroundGDGameLayerDestroyedList, :TitleGDGameLayerDestroyedList, :Instruction1GDGameLayerDestroyedList, :Instruction2GDGameLayerDestroyedList, :Instruction1bGDGameLayerDestroyedList, :layerManagerEventListener
class LayoutSceneLayerManagerEventListener &lt; ::Org::Allbinary::Layer::Event::LayerManagerEventListener
            attr_accessor :gdGameGlobals

            def jfields_org_allbinary_game_canvas_GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener
                @gdGameGlobals = nil unless instance_variable_defined?(:@gdGameGlobals)
            end
            

            def initialize(gdGameGlobals)
                super()
                jfields_org_allbinary_game_canvas_GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener
                @gdGameGlobals = gdGameGlobals
            end
            

            # throws Exception
            def onDeleteLayerManagerEvent(layerManagerEvent)
                layerInterface = layerManagerEvent.getLayerInterface()
                @gdGameGlobals.layerManagerEventListenerRemove(layerInterface)
            end
            java_overload :onDeleteLayerManagerEvent, 1, -&gt; { [::Org::Allbinary::Layer::Event::LayerManagerEvent] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Layer::Event::LayerManagerEvent)) end
        end

    def jfields_org_allbinary_game_canvas_GD1SpecialAnimationGlobals
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
        @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        @EMPTY_STRING = @stringUtil.EMPTY_STRING
        @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
        @arrayUtil = ::Org::Allbinary::Util::ArrayUtil.getInstance()
        @groupFactory = ::Org::Allbinary::Game::Identification::GroupFactory.getInstance()
        @gameTickDisplayInfoSingleton = ::Org::Allbinary::Graphics::Displayable::GameTickDisplayInfoSingleton.getInstance()
        @smallIntegerSingletonFactory = ::Org::Allbinary::Logic::MathPackage::SmallIntegerSingletonFactory.getInstance()
        @pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
        @gdNodeUtil = ::Org::Allbinary::Game::Layout::GDNodeUtil.getInstance()
        @touchMotionGestureFactory = ::Org::Allbinary::Input::Motion::Gesture::TouchMotionGestureFactory.getInstance()
        @PROCESS_RELEASE = "processReleased"
        @highscoreSubmissionComplete = false
        @graphics = ::Javax::Microedition::Lcdui::Graphics.new()
        @BackgroundGDGameLayerList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @BackgroundRemoveList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @BackgroundRectangleList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @TitleGDGameLayerList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @TitleRemoveList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @TitleRectangleList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @Instruction1GDGameLayerList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @Instruction1RemoveList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @Instruction1RectangleList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @Instruction2GDGameLayerList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @Instruction2RemoveList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @Instruction2RectangleList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @Instruction1bGDGameLayerList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @Instruction1bRemoveList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @Instruction1bRectangleList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @BackgroundGDInstanceGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @TitleGDInstanceGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @Instruction1GDInstanceGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @Instruction2GDInstanceGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @Instruction1bGDInstanceGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @BackgroundCacheGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @TitleCacheGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @Instruction1CacheGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @Instruction2CacheGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @Instruction1bCacheGDGameLayerList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @BACKGROUND_OBJECT_NAME = "Background"
        @TITLE_OBJECT_NAME = "Title"
        @INSTRUCTION1_OBJECT_NAME = "Instruction1"
        @INSTRUCTION2_OBJECT_NAME = "Instruction2"
        @INSTRUCTION1B_OBJECT_NAME = "Instruction1b"
        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        @gameGlobals = GDGameGlobals.getInstance()
        @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
        @SPRITE = @gameGlobals.SPRITE
        @TEXTOBJECT__TEXT = @gameGlobals.TEXTOBJECT__TEXT
        @mouseButtonGDNode_22392 = @gdNodeUtil.NULL_GDNODE
        @eventListenerInterfaceLastPoint = ::Org::Allbinary::Input::Motion::Gesture::Observer::GDMotionGestureEventListener::NULL_GD_MOTION_GESTURE_EVENT_LISTENER
        @lastPointGDNode = @gdNodeUtil.NULL_GDNODE
        @inUseMotionEventListIndex = 0
        @processingMotionEventListIndex = 0
        @motionEventListOfList = [::Org::Allbinary::Util::BasicArrayListD.new(), ::Org::Allbinary::Util::BasicArrayListD.new()]
        @inUseScrollingMotionEventListIndex = 0
        @processingScrollingMotionEventListIndex = 0
        @scrollingMotionEventListOfList = [::Org::Allbinary::Util::BasicArrayListD.new(), ::Org::Allbinary::Util::BasicArrayListD.new()]
        @lastMotionGestureInput = @touchMotionGestureFactory.NO_MOTION
        @lastScrollingMotionGestureInput = @touchMotionGestureFactory.NO_MOTION
        @BackgroundGroupInterface = nil unless instance_variable_defined?(:@BackgroundGroupInterface)
        @TitleGroupInterface = nil unless instance_variable_defined?(:@TitleGroupInterface)
        @Instruction1GroupInterface = nil unless instance_variable_defined?(:@Instruction1GroupInterface)
        @Instruction2GroupInterface = nil unless instance_variable_defined?(:@Instruction2GroupInterface)
        @Instruction1bGroupInterface = nil unless instance_variable_defined?(:@Instruction1bGroupInterface)
        @BackgroundGDGameLayerDestroyedList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @TitleGDGameLayerDestroyedList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @Instruction1GDGameLayerDestroyedList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @Instruction2GDGameLayerDestroyedList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @Instruction1bGDGameLayerDestroyedList = ::Org::Allbinary::Util::BasicArrayList.new(@nullUtil.NULL_OBJECT_ARRAY)
        @layerManagerEventListener = nil unless instance_variable_defined?(:@layerManagerEventListener)
    end
    

    def self.getInstanceOrCreate()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD1SpecialAnimationGlobals.new()
        end
        return @@instance
    end
    

    def self.getInstance()
        return @@instance
    end
    

    def reset()
    end
    java_overload :reset, 0
    

    def initialize()
        super()
        jfields_org_allbinary_game_canvas_GD1SpecialAnimationGlobals
        scale = GD1LayoutUtil.getInstance().scale
        scaleLayout = 1
        scaleTouchButtons = ::Org::Allbinary::Game::Layout::GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
        @BackgroundGroupInterface = @groupFactory.getNextGroupByName(@BACKGROUND_OBJECT_NAME)
        @TitleGroupInterface = @groupFactory.getNextGroupByName(@TITLE_OBJECT_NAME)
        @Instruction1GroupInterface = @groupFactory.getNextGroupByName(@INSTRUCTION1_OBJECT_NAME)
        @Instruction2GroupInterface = @groupFactory.getNextGroupByName(@INSTRUCTION2_OBJECT_NAME)
        @Instruction1bGroupInterface = @groupFactory.getNextGroupByName(@INSTRUCTION1B_OBJECT_NAME)
        layerManagerEventHandler = ::Org::Allbinary::Layer::Event::LayerManagerEventHandler.getInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        # local class LayoutSceneLayerManagerEventListener is defined in the class body
        @layerManagerEventListener = LayoutSceneLayerManagerEventListener.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize, self) }
        layerManagerEventHandler.addListener(@layerManagerEventListener)
    end
    

    def layerManagerEventListenerRemove(layerInterface)
        if @BackgroundGDGameLayerDestroyedList.contains(layerInterface)
            @BackgroundGDGameLayerDestroyedList.remove(layerInterface)
            if !(@BackgroundCacheGDGameLayerList.contains(layerInterface))
                @BackgroundCacheGDGameLayerList.add(layerInterface)
            else
            end
        end
    end
    java_overload :layerManagerEventListenerRemove, 1, -&gt; { [::Org::Allbinary::Layer::AllBinaryLayer] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Layer::AllBinaryLayer)) end

    def self.instance()
        GD1SpecialAnimationGlobals.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD1SpecialAnimationGlobals.java_static_fields unless @java_static_fields_started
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
            GD1SpecialAnimationGlobals.java_static_fields
            return GD1SpecialAnimationGlobals.const_get(name, false) if GD1SpecialAnimationGlobals.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Font, "javax/microedition/lcdui/Font" unless const_defined?(:Font, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONArray, "org/json/me/JSONArray" unless const_defined?(:JSONArray, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONTokener, "org/json/me/JSONTokener" unless const_defined?(:JSONTokener, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Animation; module Text; autoload :CustomTextAnimation, "org/allbinary/animation/text/CustomTextAnimation" unless const_defined?(:CustomTextAnimation, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDExtensionGDNodes, "org/allbinary/game/canvas/GDExtensionGDNodes" unless const_defined?(:GDExtensionGDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :GDStructure, "org/allbinary/game/configuration/persistance/GDStructure" unless const_defined?(:GDStructure, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Identification; autoload :Group, "org/allbinary/game/identification/Group" unless const_defined?(:Group, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Identification; autoload :GroupFactory, "org/allbinary/game/identification/GroupFactory" unless const_defined?(:GroupFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :GameInputProcessor, "org/allbinary/game/input/GameInputProcessor" unless const_defined?(:GameInputProcessor, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :InputFactory, "org/allbinary/game/input/InputFactory" unless const_defined?(:InputFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Behavior; autoload :DestroyOutsideBehavior, "org/allbinary/game/layer/behavior/DestroyOutsideBehavior" unless const_defined?(:DestroyOutsideBehavior, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Behavior; autoload :GDBehavior, "org/allbinary/game/layer/behavior/GDBehavior" unless const_defined?(:GDBehavior, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :SWTUtil, "org/allbinary/game/layer/SWTUtil" unless const_defined?(:SWTUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayerStrings, "org/allbinary/game/layer/GDGameLayerStrings" unless const_defined?(:GDGameLayerStrings, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :GDConditionWithGroupActions, "org/allbinary/game/layer/special/GDConditionWithGroupActions" unless const_defined?(:GDConditionWithGroupActions, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :TempGameLayerUtil, "org/allbinary/game/layer/special/TempGameLayerUtil" unless const_defined?(:TempGameLayerUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNode, "org/allbinary/game/layout/GDNode" unless const_defined?(:GDNode, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNodes, "org/allbinary/game/layout/GDNodes" unless const_defined?(:GDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNodeUtil, "org/allbinary/game/layout/GDNodeUtil" unless const_defined?(:GDNodeUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Rand; autoload :MyRandomFactory, "org/allbinary/game/rand/MyRandomFactory" unless const_defined?(:MyRandomFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :MotionGestureInput, "org/allbinary/input/motion/gesture/MotionGestureInput" unless const_defined?(:MotionGestureInput, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :BaseMotionGestureEventListener, "org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener" unless const_defined?(:BaseMotionGestureEventListener, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :GDMotionGestureEventListener, "org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener" unless const_defined?(:GDMotionGestureEventListener, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Layer; autoload :AllBinaryLayer, "org/allbinary/layer/AllBinaryLayer" unless const_defined?(:AllBinaryLayer, false); end; end; end
module ::Org; module Allbinary; module Layer; module Event; autoload :LayerManagerEvent, "org/allbinary/layer/event/LayerManagerEvent" unless const_defined?(:LayerManagerEvent, false); end; end; end; end
module ::Org; module Allbinary; module Layer; module Event; autoload :LayerManagerEventHandler, "org/allbinary/layer/event/LayerManagerEventHandler" unless const_defined?(:LayerManagerEventHandler, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :TouchMotionGestureFactory, "org/allbinary/input/motion/gesture/TouchMotionGestureFactory" unless const_defined?(:TouchMotionGestureFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Util; module Event; autoload :EventListenerInterface, "org/allbinary/logic/util/event/EventListenerInterface" unless const_defined?(:EventListenerInterface, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :Sound, "org/allbinary/media/audio/Sound" unless const_defined?(:Sound, false); end; end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :GameTickTimeDelayHelper, "org/allbinary/time/GameTickTimeDelayHelper" unless const_defined?(:GameTickTimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :TimeDelayHelper, "org/allbinary/time/TimeDelayHelper" unless const_defined?(:TimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>module ::Org; module Allbinary; module Util; autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :SmallIntegerSingletonFactory, "org/allbinary/logic/math/SmallIntegerSingletonFactory" unless const_defined?(:SmallIntegerSingletonFactory, false); end; end; end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end
autoload :GD1LayoutUtil, "org/allbinary/game/canvas/GD1LayoutUtil" unless const_defined?(:GD1LayoutUtil, false)
autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false)

begin
    GD1SpecialAnimationGlobals.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
