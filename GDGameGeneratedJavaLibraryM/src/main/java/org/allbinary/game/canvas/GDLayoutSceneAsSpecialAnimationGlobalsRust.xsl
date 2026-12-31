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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutSceneAsSpecialAnimationGlobals</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>//game
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Font::Font;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::json::me::JSONTokener::JSONTokener;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::animation::text::CustomTextAnimation::CustomTextAnimation;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::configuration::persistance::GDStructure::GDStructure;
use crate::org::allbinary::game::identification::Group::Group;
use crate::org::allbinary::game::identification::GroupFactory::GroupFactory;
use crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessor;
use crate::org::allbinary::game::input::InputFactory::InputFactory;
use crate::org::allbinary::game::layer::behavior::DestroyOutsideBehavior::DestroyOutsideBehavior;
use crate::org::allbinary::game::layer::behavior::GDBehavior::GDBehavior;
use crate::org::allbinary::game::layer::SWTUtil::SWTUtil;
use crate::org::allbinary::game::layer::GDGameLayerStrings::GDGameLayerStrings;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layout::GDNodes::GDNodes;
use crate::org::allbinary::game::layout::GDNodeUtil::GDNodeUtil;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::graphics::GPoint::GPoint;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::input::motion::gesture::MotionGestureInput::MotionGestureInput;
use crate::org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener::BaseMotionGestureEventListener;
use crate::org::allbinary::input::motion::gesture::observer::GDMotionGestureEventListener::GDMotionGestureEventListener;
use crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer;
use crate::org::allbinary::layer::event::LayerManagerEvent::LayerManagerEvent;
use crate::org::allbinary::layer::event::LayerManagerEventHandler::LayerManagerEventHandler;
use crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListener;
use crate::org::allbinary::input::motion::gesture::TouchMotionGestureFactory::TouchMotionGestureFactory;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::media::audio::Sound::Sound;
use crate::org::allbinary::time::GameTickTimeDelayHelper::GameTickTimeDelayHelper;
use crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelper;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::logic::math::SmallIntegerSingletonFactory::SmallIntegerSingletonFactory;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::java::lang::Exception::*;
use super::GDSceneGlobals::GDSceneGlobals;
use super::GDGameGlobals::GDGameGlobals;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//LayoutGlobals name=Phase1
pub struct GD0SpecialAnimationGlobals {
    pub base: GDSceneGlobals,
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub EMPTY_STRING: String,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub groupFactory: Option&lt;Rc&lt;RefCell&lt;GroupFactory&gt;&gt;&gt;,
    pub gameTickDisplayInfoSingleton: Option&lt;Rc&lt;RefCell&lt;GameTickDisplayInfoSingleton&gt;&gt;&gt;,
    pub smallIntegerSingletonFactory: Option&lt;Rc&lt;RefCell&lt;SmallIntegerSingletonFactory&gt;&gt;&gt;,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub gdNodeUtil: Option&lt;Rc&lt;RefCell&lt;GDNodeUtil&gt;&gt;&gt;,
    pub touchMotionGestureFactory: Option&lt;Rc&lt;RefCell&lt;TouchMotionGestureFactory&gt;&gt;&gt;,
    pub PROCESS_RELEASE: String,
    pub highscoreSubmissionComplete: bool,
    pub LandscapeBasesGDNode: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt;,
    pub PortraitBasesGDNode: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt;,
    pub graphics: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;,
    pub ENEMY_OBJECT_GROUPS_NAME: String,
    pub EnemyGroupInterface: Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;,
    pub EnemyGDGameLayerListOfList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub EnemyGDGameLayerRemoveListOfList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub EnemyCacheGDGameLayerListOfList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub EnemyGDConditionWithGroupActionsList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Invader1GDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Invader1RemoveList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Invader1RectangleList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub INVADER: String,
    pub Invader2GDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Invader2RemoveList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Invader2RectangleList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Invader3GDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Invader3RemoveList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Invader3RectangleList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub ShipGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub ShipRemoveList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub ShipRectangleList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub SHIP: String,
    pub BackgroundGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BackgroundRemoveList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BackgroundRectangleList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BulletGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BulletRemoveList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BulletRectangleList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub LeftGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub LeftRemoveList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub LeftRectangleList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub RightGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub RightRemoveList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub RightRectangleList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub FireGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub FireRemoveList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub FireRectangleList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub ScoreTEXTGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub ScoreTEXTRemoveList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub ScoreTEXTRectangleList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub ScoreNUMGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    pub ScoreNUMRemoveList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub ScoreNUMRectangleList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub UFOGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub UFORemoveList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub UFORectangleList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BombGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BombRemoveList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BombRectangleList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub CountGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub CountRemoveList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub CountRectangleList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BombTextNUMGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BombTextNUMRemoveList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BombTextNUMRectangleList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BaseGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BaseRemoveList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BaseRectangleList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub ShipGDInstanceGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BackgroundGDInstanceGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub LeftGDInstanceGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub RightGDInstanceGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub FireGDInstanceGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub ScoreTEXTGDInstanceGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub ScoreNUMGDInstanceGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub CountGDInstanceGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BombTextNUMGDInstanceGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BaseGDInstanceGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub destroyOutsideBehavior: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::behavior::GDBehavior::GDBehaviorDyn&gt;&gt;&gt;,
    pub Invader1CacheGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Invader2CacheGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Invader3CacheGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub ShipCacheGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BackgroundCacheGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BulletCacheGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub LeftCacheGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub RightCacheGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub FireCacheGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub ScoreTEXTCacheGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub ScoreNUMCacheGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub UFOCacheGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BombCacheGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub CountCacheGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BombTextNUMCacheGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BaseCacheGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub INVADER1_OBJECT_NAME: String,
    pub INVADER2_OBJECT_NAME: String,
    pub INVADER3_OBJECT_NAME: String,
    pub SHIP_OBJECT_NAME: String,
    pub BACKGROUND_OBJECT_NAME: String,
    pub BULLET_OBJECT_NAME: String,
    pub LEFT_OBJECT_NAME: String,
    pub RIGHT_OBJECT_NAME: String,
    pub FIRE_OBJECT_NAME: String,
    pub SCORETEXT_OBJECT_NAME: String,
    pub SCORENUM_OBJECT_NAME: String,
    pub UFO_OBJECT_NAME: String,
    pub BOMB_OBJECT_NAME: String,
    pub COUNT_OBJECT_NAME: String,
    pub BOMBTEXTNUM_OBJECT_NAME: String,
    pub BASE_OBJECT_NAME: String,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub SPRITE: String,
    pub TEXTOBJECT__TEXT: String,
    pub enemyDirection: i32,
    pub enemyCount: i32,
    pub delayNominator: i32,
    pub enemyRow: i32,
    pub invader1Count: i32,
    pub invader2Count: i32,
    pub invader3Count: i32,
    pub UFOTime: i64,
    pub bombCount: i32,
    pub randomValue: i32,
    pub BOMB_MAX: i32,
    pub bombFrequency: i32,
    pub InvaderTimerTimeDelayHelper: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelperDyn&gt;&gt;&gt;,
    pub mouseButtonGDNode_19564: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt;,
    pub UFOTimerTimeDelayHelper: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelperDyn&gt;&gt;&gt;,
    pub eventListenerInterfaceLastPoint: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::input::motion::gesture::observer::GDMotionGestureEventListener::GDMotionGestureEventListenerDyn&gt;&gt;&gt;,
    pub lastPointGDNode: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt;,
    pub inUseMotionEventListIndex: i32,
    pub processingMotionEventListIndex: i32,
    pub motionEventListOfList: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;&gt;,
    pub inUseScrollingMotionEventListIndex: i32,
    pub processingScrollingMotionEventListIndex: i32,
    pub scrollingMotionEventListOfList: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;&gt;,
    pub lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;,
    pub lastScrollingMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;,
    pub Invader1GroupInterface: Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;,
    pub Invader2GroupInterface: Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;,
    pub Invader3GroupInterface: Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;,
    pub ShipGroupInterface: Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;,
    pub BackgroundGroupInterface: Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;,
    pub BulletGroupInterface: Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;,
    pub LeftGroupInterface: Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;,
    pub RightGroupInterface: Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;,
    pub FireGroupInterface: Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;,
    pub ScoreTEXTGroupInterface: Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;,
    pub ScoreNUMGroupInterface: Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;,
    pub UFOGroupInterface: Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;,
    pub BombGroupInterface: Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;,
    pub CountGroupInterface: Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;,
    pub BombTextNUMGroupInterface: Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;,
    pub BaseGroupInterface: Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;,
    pub Invader1GDGameLayerDestroyedList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Invader2GDGameLayerDestroyedList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Invader3GDGameLayerDestroyedList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub ShipGDGameLayerDestroyedList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BackgroundGDGameLayerDestroyedList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BulletGDGameLayerDestroyedList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub LeftGDGameLayerDestroyedList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    pub RightGDGameLayerDestroyedList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub FireGDGameLayerDestroyedList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub ScoreTEXTGDGameLayerDestroyedList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub ScoreNUMGDGameLayerDestroyedList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub UFOGDGameLayerDestroyedList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BombGDGameLayerDestroyedList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub CountGDGameLayerDestroyedList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BombTextNUMGDGameLayerDestroyedList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BaseGDGameLayerDestroyedList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub layerManagerEventListener: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn&gt;&gt;&gt;,
}

pub static mut GD0SpecialAnimationGlobals_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD0SpecialAnimationGlobals {
    

    pub fn getInstanceOrCreate() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt; {
        if match (&amp;unsafe { GD0SpecialAnimationGlobals_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD0SpecialAnimationGlobals_instance = crate::java::lang::JavaSelf::java_box_reference(GD0SpecialAnimationGlobals::new()) };
        }
        return { let java_object = (unsafe { GD0SpecialAnimationGlobals_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn&gt;&gt;&gt;&gt;() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;GD0SpecialAnimationGlobals, _&gt;(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt; {
        return { let java_object = (unsafe { GD0SpecialAnimationGlobals_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn&gt;&gt;&gt;&gt;() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;GD0SpecialAnimationGlobals, _&gt;(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn reset(&amp;mut self) {
        self.enemyDirection = 0;
        self.enemyCount = 0;
        self.delayNominator = 0;
        self.enemyRow = 0;
        self.invader1Count = 0;
        self.invader2Count = 0;
        self.invader3Count = 0;
        self.UFOTime = 0_i64;
        self.bombCount = 0;
        self.randomValue = 0;
        self.BOMB_MAX = 0;
        self.bombFrequency = 0;
    }
    

    pub fn new_struct() -&gt; Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct();
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&amp;mut self) {
        let this: &amp;mut Self = self;
    this.base = GDSceneGlobals::new_struct();
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.EMPTY_STRING = ({ let java_field = jcall!(this.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.groupFactory = GroupFactory::getInstance();
        this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton::getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
        this.pointFactory = PointFactory::getInstance();
        this.gdNodeUtil = GDNodeUtil::getInstance();
        this.touchMotionGestureFactory = TouchMotionGestureFactory::getInstance();
        this.PROCESS_RELEASE = String::from("processReleased");
        this.highscoreSubmissionComplete = false;
        this.LandscapeBasesGDNode = ({ let java_field = jcall!(this.gdNodeUtil).NULL_GDNODE.clone(); java_field }).clone();
        this.PortraitBasesGDNode = ({ let java_field = jcall!(this.gdNodeUtil).NULL_GDNODE.clone(); java_field }).clone();
        this.graphics = Graphics::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;);
        this.ENEMY_OBJECT_GROUPS_NAME = String::from("Enemy");
        this.EnemyGroupInterface = jcall!(this.groupFactory).getNextGroupByName(this.ENEMY_OBJECT_GROUPS_NAME.clone());
        this.EnemyGDGameLayerListOfList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.EnemyGDGameLayerRemoveListOfList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.EnemyCacheGDGameLayerListOfList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.EnemyGDConditionWithGroupActionsList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Invader1GDGameLayerList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Invader1RemoveList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Invader1RectangleList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.INVADER = String::from("Invader");
        this.Invader2GDGameLayerList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Invader2RemoveList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Invader2RectangleList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Invader3GDGameLayerList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Invader3RemoveList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Invader3RectangleList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.ShipGDGameLayerList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.ShipRemoveList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.ShipRectangleList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        this.SHIP = String::from("Ship");
        this.BackgroundGDGameLayerList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BackgroundRemoveList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BackgroundRectangleList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BulletGDGameLayerList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BulletRemoveList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BulletRectangleList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.LeftGDGameLayerList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.LeftRemoveList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.LeftRectangleList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.RightGDGameLayerList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.RightRemoveList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.RightRectangleList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.FireGDGameLayerList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.FireRemoveList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.FireRectangleList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.ScoreTEXTGDGameLayerList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.ScoreTEXTRemoveList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.ScoreTEXTRectangleList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.ScoreNUMGDGameLayerList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.ScoreNUMRemoveList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.ScoreNUMRectangleList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.UFOGDGameLayerList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.UFORemoveList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.UFORectangleList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BombGDGameLayerList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BombRemoveList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BombRectangleList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.CountGDGameLayerList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.CountRemoveList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.CountRectangleList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BombTextNUMGDGameLayerList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BombTextNUMRemoveList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BombTextNUMRectangleList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BaseGDGameLayerList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BaseRemoveList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BaseRectangleList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.ShipGDInstanceGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        this.BackgroundGDInstanceGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.LeftGDInstanceGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.RightGDInstanceGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.FireGDInstanceGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.ScoreTEXTGDInstanceGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.ScoreNUMGDInstanceGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.CountGDInstanceGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BombTextNUMGDInstanceGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BaseGDInstanceGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.destroyOutsideBehavior = DestroyOutsideBehavior::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::behavior::GDBehavior::GDBehaviorDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::behavior::GDBehavior::GDBehaviorDyn&gt;&gt;);
        this.Invader1CacheGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Invader2CacheGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Invader3CacheGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.ShipCacheGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BackgroundCacheGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BulletCacheGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.LeftCacheGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.RightCacheGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.FireCacheGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.ScoreTEXTCacheGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.ScoreNUMCacheGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.UFOCacheGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BombCacheGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.CountCacheGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BombTextNUMCacheGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BaseCacheGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.INVADER1_OBJECT_NAME = String::from("Invader1");
        this.INVADER2_OBJECT_NAME = String::from("Invader2");
        this.INVADER3_OBJECT_NAME = String::from("Invader3");
        this.SHIP_OBJECT_NAME = String::from("Ship");
        this.BACKGROUND_OBJECT_NAME = String::from("Background");
        this.BULLET_OBJECT_NAME = String::from("Bullet");
        this.LEFT_OBJECT_NAME = String::from("Left");
        this.RIGHT_OBJECT_NAME = String::from("Right");
        this.FIRE_OBJECT_NAME = String::from("Fire");
        this.SCORETEXT_OBJECT_NAME = String::from("ScoreTEXT");
        this.SCORENUM_OBJECT_NAME = String::from("ScoreNUM");
        this.UFO_OBJECT_NAME = String::from("UFO");
        this.BOMB_OBJECT_NAME = String::from("Bomb");
        this.COUNT_OBJECT_NAME = String::from("Count");
        this.BOMBTEXTNUM_OBJECT_NAME = String::from("BombTextNUM");
        this.BASE_OBJECT_NAME = String::from("Base");
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.SPRITE = ({ let java_field = jcall!(this.gameGlobals).SPRITE.clone(); java_field }).clone();
        this.TEXTOBJECT__TEXT = ({ let java_field = jcall!(this.gameGlobals).TEXTOBJECT__TEXT.clone(); java_field }).clone();
        this.enemyDirection = 0;
        this.enemyCount = 0;
        this.delayNominator = 0;
        this.enemyRow = 0;
        this.invader1Count = 0;
        this.invader2Count = 0;
        this.invader3Count = 0;
        this.UFOTime = 0_i64;
        this.bombCount = 0;
        this.randomValue = 0;
        this.BOMB_MAX = 0;
        this.bombFrequency = 0;
        this.InvaderTimerTimeDelayHelper = TimeDelayHelper::new({ let java_argument = (((1000 * jcall!(this.gdUtil).Variable(this.delayNominator.clone()) / jcall!(this.gdUtil).GlobalVariable_int(({ let java_field = jcall!(this.gameGlobals).defaultDenominator.clone(); java_field }).clone()))) as i32); java_argument }).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelperDyn&gt;&gt;);
        this.mouseButtonGDNode_19564 = ({ let java_field = jcall!(this.gdNodeUtil).NULL_GDNODE.clone(); java_field }).clone();
        this.UFOTimerTimeDelayHelper = TimeDelayHelper::new((1000 * 15)).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelperDyn&gt;&gt;);
        this.eventListenerInterfaceLastPoint = crate::org::allbinary::input::motion::gesture::observer::GDMotionGestureEventListener::GDMotionGestureEventListener_NULL_GD_MOTION_GESTURE_EVENT_LISTENER.with(Clone::clone).clone();
        this.lastPointGDNode = ({ let java_field = jcall!(this.gdNodeUtil).NULL_GDNODE.clone(); java_field }).clone();
        this.inUseMotionEventListIndex = 0;
        this.processingMotionEventListIndex = 0;
        this.motionEventListOfList = vec![BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayListD::BasicArrayListDDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;), BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayListD::BasicArrayListDDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;)];
        this.inUseScrollingMotionEventListIndex = 0;
        this.processingScrollingMotionEventListIndex = 0;
        this.scrollingMotionEventListOfList = vec![BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayListD::BasicArrayListDDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;), BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayListD::BasicArrayListDDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;)];
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        this.lastMotionGestureInput = ({ let java_field = jcall!(this.touchMotionGestureFactory).NO_MOTION.clone(); java_field }).clone();
        this.lastScrollingMotionGestureInput = ({ let java_field = jcall!(this.touchMotionGestureFactory).NO_MOTION.clone(); java_field }).clone();
        this.Invader1GDGameLayerDestroyedList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Invader2GDGameLayerDestroyedList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Invader3GDGameLayerDestroyedList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.ShipGDGameLayerDestroyedList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BackgroundGDGameLayerDestroyedList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BulletGDGameLayerDestroyedList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.LeftGDGameLayerDestroyedList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.RightGDGameLayerDestroyedList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.FireGDGameLayerDestroyedList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.ScoreTEXTGDGameLayerDestroyedList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.ScoreNUMGDGameLayerDestroyedList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.UFOGDGameLayerDestroyedList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BombGDGameLayerDestroyedList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.CountGDGameLayerDestroyedList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BombTextNUMGDGameLayerDestroyedList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BaseGDGameLayerDestroyedList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        let mut scale: f32 = ({ let java_field = jcall!(GD0LayoutUtil::GD0LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
        let mut scaleLayout: i32 = 1;
        let mut scaleTouchButtons: f32 = 1.0_f32;
        this.Invader1GroupInterface = { let java_value = (jcall!(this.groupFactory).getNextGroupByName(this.INVADER1_OBJECT_NAME.clone())).clone(); java_value };
        this.Invader2GroupInterface = { let java_value = (jcall!(this.groupFactory).getNextGroupByName(this.INVADER2_OBJECT_NAME.clone())).clone(); java_value };
        this.Invader3GroupInterface = { let java_value = (jcall!(this.groupFactory).getNextGroupByName(this.INVADER3_OBJECT_NAME.clone())).clone(); java_value };
        this.ShipGroupInterface = { let java_value = (jcall!(this.groupFactory).getNextGroupByName(this.SHIP_OBJECT_NAME.clone())).clone(); java_value };
        this.BackgroundGroupInterface = { let java_value = (jcall!(this.groupFactory).getNextGroupByName(this.BACKGROUND_OBJECT_NAME.clone())).clone(); java_value };
        this.BulletGroupInterface = { let java_value = (jcall!(this.groupFactory).getNextGroupByName(this.BULLET_OBJECT_NAME.clone())).clone(); java_value };
        this.LeftGroupInterface = { let java_value = (jcall!(this.groupFactory).getNextGroupByName(this.LEFT_OBJECT_NAME.clone())).clone(); java_value };
        this.RightGroupInterface = { let java_value = (jcall!(this.groupFactory).getNextGroupByName(this.RIGHT_OBJECT_NAME.clone())).clone(); java_value };
        this.FireGroupInterface = { let java_value = (jcall!(this.groupFactory).getNextGroupByName(this.FIRE_OBJECT_NAME.clone())).clone(); java_value };
        this.ScoreTEXTGroupInterface = { let java_value = (jcall!(this.groupFactory).getNextGroupByName(this.SCORETEXT_OBJECT_NAME.clone())).clone(); java_value };
        this.ScoreNUMGroupInterface = { let java_value = (jcall!(this.groupFactory).getNextGroupByName(this.SCORENUM_OBJECT_NAME.clone())).clone(); java_value };
        this.UFOGroupInterface = { let java_value = (jcall!(this.groupFactory).getNextGroupByName(this.UFO_OBJECT_NAME.clone())).clone(); java_value };
        this.BombGroupInterface = { let java_value = (jcall!(this.groupFactory).getNextGroupByName(this.BOMB_OBJECT_NAME.clone())).clone(); java_value };
        this.CountGroupInterface = { let java_value = (jcall!(this.groupFactory).getNextGroupByName(this.COUNT_OBJECT_NAME.clone())).clone(); java_value };
        this.BombTextNUMGroupInterface = { let java_value = (jcall!(this.groupFactory).getNextGroupByName(this.BOMBTEXTNUM_OBJECT_NAME.clone())).clone(); java_value };
        this.BaseGroupInterface = { let java_value = (jcall!(this.groupFactory).getNextGroupByName(this.BASE_OBJECT_NAME.clone())).clone(); java_value };
        { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(this.Invader1GDGameLayerList.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.EnemyGDGameLayerListOfList), java_arguments.0) };
        { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(this.Invader1RemoveList.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.EnemyGDGameLayerRemoveListOfList), java_arguments.0) };
        { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(this.Invader1CacheGDGameLayerList.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.EnemyCacheGDGameLayerListOfList), java_arguments.0) };
        { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(this.Invader2GDGameLayerList.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.EnemyGDGameLayerListOfList), java_arguments.0) };
        { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(this.Invader2RemoveList.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.EnemyGDGameLayerRemoveListOfList), java_arguments.0) };
        { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(this.Invader2CacheGDGameLayerList.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.EnemyCacheGDGameLayerListOfList), java_arguments.0) };
        { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(this.Invader3GDGameLayerList.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.EnemyGDGameLayerListOfList), java_arguments.0) };
        { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(this.Invader3RemoveList.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.EnemyGDGameLayerRemoveListOfList), java_arguments.0) };
        { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(this.Invader3CacheGDGameLayerList.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.EnemyCacheGDGameLayerListOfList), java_arguments.0) };
        let mut layerManagerEventHandler: Option&lt;Rc&lt;RefCell&lt;LayerManagerEventHandler&gt;&gt;&gt; = LayerManagerEventHandler::getInstance();
        this.layerManagerEventListener = LayoutSceneLayerManagerEventListener::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationGlobals::GD0SpecialAnimationGlobals&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this)), crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD0SpecialAnimationGlobals::GD0SpecialAnimationGlobals&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn&gt;&gt;);
        jcall!(layerManagerEventHandler).addListener(this.layerManagerEventListener.clone());
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
        unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        this
    }
    

    pub fn layerManagerEventListenerRemove(&amp;mut self, mut layerInterface: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;&gt;) {
        if jcall!(self.Invader1GDGameLayerDestroyedList).contains(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone())) {
            jcall!(self.Invader1GDGameLayerDestroyedList).remove(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone()));
            if !jcall!(self.Invader1CacheGDGameLayerList).contains(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone())) {
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.Invader1CacheGDGameLayerList), java_arguments.0) };
            } else {
            }
        }
        if jcall!(self.Invader2GDGameLayerDestroyedList).contains(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone())) {
            jcall!(self.Invader2GDGameLayerDestroyedList).remove(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone()));
            if !jcall!(self.Invader2CacheGDGameLayerList).contains(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone())) {
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.Invader2CacheGDGameLayerList), java_arguments.0) };
            } else {
            }
        }
        if jcall!(self.Invader3GDGameLayerDestroyedList).contains(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone())) {
            jcall!(self.Invader3GDGameLayerDestroyedList).remove(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone()));
            if !jcall!(self.Invader3CacheGDGameLayerList).contains(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone())) {
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.Invader3CacheGDGameLayerList), java_arguments.0) };
            } else {
            }
        }
        if jcall!(self.ShipGDGameLayerDestroyedList).contains(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone())) {
            jcall!(self.ShipGDGameLayerDestroyedList).remove(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone()));
            if !jcall!(self.ShipCacheGDGameLayerList).contains(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone())) {
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.ShipCacheGDGameLayerList), java_arguments.0) };
            } else {
            }
        }
        if jcall!(self.BackgroundGDGameLayerDestroyedList).contains(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone())) {
            jcall!(self.BackgroundGDGameLayerDestroyedList).remove(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone()));
            if !jcall!(self.BackgroundCacheGDGameLayerList).contains(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone())) {
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.BackgroundCacheGDGameLayerList), java_arguments.0) };
            } else {
            }
        }
        if jcall!(self.BulletGDGameLayerDestroyedList).contains(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone())) {
            jcall!(self.BulletGDGameLayerDestroyedList).remove(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone()));
            if !jcall!(self.BulletCacheGDGameLayerList).contains(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone())) {
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.BulletCacheGDGameLayerList), java_arguments.0) };
            } else {
            }
        }
        if jcall!(self.LeftGDGameLayerDestroyedList).contains(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone())) {
            jcall!(self.LeftGDGameLayerDestroyedList).remove(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone()));
            if !jcall!(self.LeftCacheGDGameLayerList).contains(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone())) {
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.LeftCacheGDGameLayerList), java_arguments.0) };
            } else {
            }
        }
        if jcall!(self.RightGDGameLayerDestroyedList).contains(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone())) {
            jcall!(self.RightGDGameLayerDestroyedList).remove(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone()));
            if !jcall!(self.RightCacheGDGameLayerList).contains(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone())) {
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.RightCacheGDGameLayerList), java_arguments.0) };
            } else {
            }
        }
        if jcall!(self.FireGDGameLayerDestroyedList).contains(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone())) {
            jcall!(self.FireGDGameLayerDestroyedList).remove(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone()));
            if !jcall!(self.FireCacheGDGameLayerList).contains(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone())) {
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.FireCacheGDGameLayerList), java_arguments.0) };
            } else {
            }
        }
        if jcall!(self.UFOGDGameLayerDestroyedList).contains(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone())) {
            jcall!(self.UFOGDGameLayerDestroyedList).remove(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone()));
            if !jcall!(self.UFOCacheGDGameLayerList).contains(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone())) {
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.UFOCacheGDGameLayerList), java_arguments.0) };
            } else {
            }
        }
        if jcall!(self.BombGDGameLayerDestroyedList).contains(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone())) {
            jcall!(self.BombGDGameLayerDestroyedList).remove(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone()));
            if !jcall!(self.BombCacheGDGameLayerList).contains(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone())) {
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.BombCacheGDGameLayerList), java_arguments.0) };
            } else {
            }
        }
        if jcall!(self.BaseGDGameLayerDestroyedList).contains(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone())) {
            jcall!(self.BaseGDGameLayerDestroyedList).remove(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone()));
            if !jcall!(self.BaseCacheGDGameLayerList).contains(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone())) {
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.BaseCacheGDGameLayerList), java_arguments.0) };
            } else {
            }
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationGlobals GDSceneGlobals ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD0SpecialAnimationGlobals GDSceneGlobals ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDSceneGlobals::default_struct(),
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            EMPTY_STRING: String::new(),
            nullUtil: None,
            arrayUtil: None,
            groupFactory: None,
            gameTickDisplayInfoSingleton: None,
            smallIntegerSingletonFactory: None,
            pointFactory: None,
            gdNodeUtil: None,
            touchMotionGestureFactory: None,
            PROCESS_RELEASE: String::new(),
            highscoreSubmissionComplete: false,
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            LandscapeBasesGDNode: None,
            PortraitBasesGDNode: None,
            graphics: None,
            ENEMY_OBJECT_GROUPS_NAME: String::new(),
            EnemyGroupInterface: None,
            EnemyGDGameLayerListOfList: None,
            EnemyGDGameLayerRemoveListOfList: None,
            EnemyCacheGDGameLayerListOfList: None,
            EnemyGDConditionWithGroupActionsList: None,
            Invader1GDGameLayerList: None,
            Invader1RemoveList: None,
            Invader1RectangleList: None,
            INVADER: String::new(),
            Invader2GDGameLayerList: None,
            Invader2RemoveList: None,
            Invader2RectangleList: None,
            Invader3GDGameLayerList: None,
            Invader3RemoveList: None,
            Invader3RectangleList: None,
            ShipGDGameLayerList: None,
            ShipRemoveList: None,
            ShipRectangleList: None,
            SHIP: String::new(),
            BackgroundGDGameLayerList: None,
            BackgroundRemoveList: None,
            BackgroundRectangleList: None,
            BulletGDGameLayerList: None,
            BulletRemoveList: None,
            BulletRectangleList: None,
            LeftGDGameLayerList: None,
            LeftRemoveList: None,
            LeftRectangleList: None,
            RightGDGameLayerList: None,
            RightRemoveList: None,
            RightRectangleList: None,
            FireGDGameLayerList: None,
            FireRemoveList: None,
            FireRectangleList: None,
            ScoreTEXTGDGameLayerList: None,
            ScoreTEXTRemoveList: None,
            ScoreTEXTRectangleList: None,
            ScoreNUMGDGameLayerList: None,
            ScoreNUMRemoveList: None,
            ScoreNUMRectangleList: None,
            UFOGDGameLayerList: None,
            UFORemoveList: None,
            UFORectangleList: None,
            BombGDGameLayerList: None,
            BombRemoveList: None,
            BombRectangleList: None,
            CountGDGameLayerList: None,
            CountRemoveList: None,
            CountRectangleList: None,
            BombTextNUMGDGameLayerList: None,
            BombTextNUMRemoveList: None,
            BombTextNUMRectangleList: None,
            BaseGDGameLayerList: None,
            BaseRemoveList: None,
            BaseRectangleList: None,
            ShipGDInstanceGDGameLayerList: None,
            BackgroundGDInstanceGDGameLayerList: None,
            LeftGDInstanceGDGameLayerList: None,
            RightGDInstanceGDGameLayerList: None,
            FireGDInstanceGDGameLayerList: None,
            ScoreTEXTGDInstanceGDGameLayerList: None,
            ScoreNUMGDInstanceGDGameLayerList: None,
            CountGDInstanceGDGameLayerList: None,
            BombTextNUMGDInstanceGDGameLayerList: None,
            BaseGDInstanceGDGameLayerList: None,
            destroyOutsideBehavior: None,
            Invader1CacheGDGameLayerList: None,
            Invader2CacheGDGameLayerList: None,
            Invader3CacheGDGameLayerList: None,
            ShipCacheGDGameLayerList: None,
            BackgroundCacheGDGameLayerList: None,
            BulletCacheGDGameLayerList: None,
            LeftCacheGDGameLayerList: None,
            RightCacheGDGameLayerList: None,
            FireCacheGDGameLayerList: None,
            ScoreTEXTCacheGDGameLayerList: None,
            ScoreNUMCacheGDGameLayerList: None,
            UFOCacheGDGameLayerList: None,
            BombCacheGDGameLayerList: None,
            CountCacheGDGameLayerList: None,
            BombTextNUMCacheGDGameLayerList: None,
            BaseCacheGDGameLayerList: None,
            INVADER1_OBJECT_NAME: String::new(),
            INVADER2_OBJECT_NAME: String::new(),
            INVADER3_OBJECT_NAME: String::new(),
            SHIP_OBJECT_NAME: String::new(),
            BACKGROUND_OBJECT_NAME: String::new(),
            BULLET_OBJECT_NAME: String::new(),
            LEFT_OBJECT_NAME: String::new(),
            RIGHT_OBJECT_NAME: String::new(),
            FIRE_OBJECT_NAME: String::new(),
            SCORETEXT_OBJECT_NAME: String::new(),
            SCORENUM_OBJECT_NAME: String::new(),
            UFO_OBJECT_NAME: String::new(),
            BOMB_OBJECT_NAME: String::new(),
            COUNT_OBJECT_NAME: String::new(),
            BOMBTEXTNUM_OBJECT_NAME: String::new(),
            BASE_OBJECT_NAME: String::new(),
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            SPRITE: String::new(),
            TEXTOBJECT__TEXT: String::new(),
            enemyDirection: 0,
            enemyCount: 0,
            delayNominator: 0,
            enemyRow: 0,
            invader1Count: 0,
            invader2Count: 0,
            invader3Count: 0,
            UFOTime: 0_i64,
            bombCount: 0,
            randomValue: 0,
            BOMB_MAX: 0,
            bombFrequency: 0,
            InvaderTimerTimeDelayHelper: None,
            mouseButtonGDNode_19564: None,
            UFOTimerTimeDelayHelper: None,
            eventListenerInterfaceLastPoint: None,
            lastPointGDNode: None,
            inUseMotionEventListIndex: 0,
            processingMotionEventListIndex: 0,
            motionEventListOfList: Vec::new(),
            inUseScrollingMotionEventListIndex: 0,
            processingScrollingMotionEventListIndex: 0,
            scrollingMotionEventListOfList: Vec::new(),
            lastMotionGestureInput: None,
            lastScrollingMotionGestureInput: None,
            Invader1GroupInterface: None,
            Invader2GroupInterface: None,
            Invader3GroupInterface: None,
            ShipGroupInterface: None,
            BackgroundGroupInterface: None,
            BulletGroupInterface: None,
            LeftGroupInterface: None,
            RightGroupInterface: None,
            FireGroupInterface: None,
            ScoreTEXTGroupInterface: None,
            ScoreNUMGroupInterface: None,
            UFOGroupInterface: None,
            BombGroupInterface: None,
            CountGroupInterface: None,
            BombTextNUMGroupInterface: None,
            BaseGroupInterface: None,
            Invader1GDGameLayerDestroyedList: None,
            Invader2GDGameLayerDestroyedList: None,
            Invader3GDGameLayerDestroyedList: None,
            ShipGDGameLayerDestroyedList: None,
            BackgroundGDGameLayerDestroyedList: None,
            BulletGDGameLayerDestroyedList: None,
            LeftGDGameLayerDestroyedList: None,
            RightGDGameLayerDestroyedList: None,
            FireGDGameLayerDestroyedList: None,
            ScoreTEXTGDGameLayerDestroyedList: None,
            ScoreNUMGDGameLayerDestroyedList: None,
            UFOGDGameLayerDestroyedList: None,
            BombGDGameLayerDestroyedList: None,
            CountGDGameLayerDestroyedList: None,
            BombTextNUMGDGameLayerDestroyedList: None,
            BaseGDGameLayerDestroyedList: None,
            layerManagerEventListener: None,
        }
    }
}
impl std::ops::Deref for GD0SpecialAnimationGlobals {
    type Target = GDSceneGlobals;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationGlobals {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn for GD0SpecialAnimationGlobals {
    fn as_GDSceneGlobals(&amp;self) -&gt; &amp;crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobals { &amp;self.base }
    fn as_GDSceneGlobals_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobals { &amp;mut self.base }
}


pub struct LayoutSceneLayerManagerEventListener {
    pub base: LayerManagerEventListener,
    pub gdGameGlobals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
    pub jouter: *mut GD0SpecialAnimationGlobals,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;,
}

impl EventListenerInterface for LayoutSceneLayerManagerEventListener {
    fn onEvent(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObjectDyn&gt;&gt;&gt;) { crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListener::onEvent(crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn::as_LayerManagerEventListener_mut(self), p1) }
}
impl crate::org::allbinary::layer::event::LayerManagerEventListenerInterface::LayerManagerEventListenerInterface for LayoutSceneLayerManagerEventListener {
    fn onCreateLayerManagerEvent(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::layer::event::LayerManagerEvent::LayerManagerEvent&gt;&gt;&gt;) { crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListener::onCreateLayerManagerEvent(crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn::as_LayerManagerEventListener_mut(self), p1) }
    fn onDeleteLayerManagerEvent(&amp;mut self, mut layerManagerEvent: Option&lt;Rc&lt;RefCell&lt;LayerManagerEvent&gt;&gt;&gt;) { Self::onDeleteLayerManagerEvent(self, layerManagerEvent) }
}

impl LayoutSceneLayerManagerEventListener {
        

        pub fn new_struct(jouter: *mut GD0SpecialAnimationGlobals, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;, mut gdGameGlobals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: LayerManagerEventListener::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdGameGlobals: None,
            };
            this.gdGameGlobals = gdGameGlobals.clone();
            this
        }

        pub fn new(jouter: *mut GD0SpecialAnimationGlobals, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;, mut gdGameGlobals: Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationGlobals&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), gdGameGlobals)))))
        }
        

        // throws Exception
        pub fn onDeleteLayerManagerEvent(&amp;mut self, mut layerManagerEvent: Option&lt;Rc&lt;RefCell&lt;LayerManagerEvent&gt;&gt;&gt;) {
            let mut layerInterface: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;&gt; = jcall!(layerManagerEvent).getLayerInterface();
            jcall!(self.gdGameGlobals).layerManagerEventListenerRemove(layerInterface.clone());
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn EventListenerInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn EventListenerInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::layer::event::LayerManagerEventListenerInterface::LayerManagerEventListenerInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::event::LayerManagerEventListenerInterface::LayerManagerEventListenerInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " LayoutSceneLayerManagerEventListener LayerManagerEventListener ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " LayoutSceneLayerManagerEventListener LayerManagerEventListener ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for LayoutSceneLayerManagerEventListener {
    type Target = LayerManagerEventListener;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for LayoutSceneLayerManagerEventListener {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn for LayoutSceneLayerManagerEventListener {
    fn as_LayerManagerEventListener(&amp;self) -&gt; &amp;crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListener { &amp;self.base }
    fn as_LayerManagerEventListener_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListener { &amp;mut self.base }
    fn onDeleteLayerManagerEvent(&amp;mut self, mut layerManagerEvent: Option&lt;Rc&lt;RefCell&lt;LayerManagerEvent&gt;&gt;&gt;) { Self::onDeleteLayerManagerEvent(self, layerManagerEvent) }
}



</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>//game
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Font::Font;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::json::me::JSONArray::JSONArray;
use crate::org::json::me::JSONObject::JSONObject;
use crate::org::json::me::JSONTokener::JSONTokener;
use crate::org::allbinary::AndroidUtil::AndroidUtil;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::animation::text::CustomTextAnimation::CustomTextAnimation;
use crate::org::allbinary::game::canvas::GDExtensionGDNodes::GDExtensionGDNodes;
use crate::org::allbinary::game::configuration::persistance::GDStructure::GDStructure;
use crate::org::allbinary::game::identification::Group::Group;
use crate::org::allbinary::game::identification::GroupFactory::GroupFactory;
use crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessor;
use crate::org::allbinary::game::input::InputFactory::InputFactory;
use crate::org::allbinary::game::layer::behavior::DestroyOutsideBehavior::DestroyOutsideBehavior;
use crate::org::allbinary::game::layer::behavior::GDBehavior::GDBehavior;
use crate::org::allbinary::game::layer::SWTUtil::SWTUtil;
use crate::org::allbinary::game::layer::GDGameLayerStrings::GDGameLayerStrings;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::game::layer::special::TempGameLayerUtil::TempGameLayerUtil;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::game::layout::GDNodes::GDNodes;
use crate::org::allbinary::game::layout::GDNodeUtil::GDNodeUtil;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::rand::MyRandomFactory::MyRandomFactory;
use crate::org::allbinary::graphics::GPoint::GPoint;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::input::motion::gesture::MotionGestureInput::MotionGestureInput;
use crate::org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener::BaseMotionGestureEventListener;
use crate::org::allbinary::input::motion::gesture::observer::GDMotionGestureEventListener::GDMotionGestureEventListener;
use crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer;
use crate::org::allbinary::layer::event::LayerManagerEvent::LayerManagerEvent;
use crate::org::allbinary::layer::event::LayerManagerEventHandler::LayerManagerEventHandler;
use crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListener;
use crate::org::allbinary::input::motion::gesture::TouchMotionGestureFactory::TouchMotionGestureFactory;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::media::audio::Sound::Sound;
use crate::org::allbinary::time::GameTickTimeDelayHelper::GameTickTimeDelayHelper;
use crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelper;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::logic::math::SmallIntegerSingletonFactory::SmallIntegerSingletonFactory;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::java::lang::Exception::*;
use super::GDSceneGlobals::GDSceneGlobals;
use super::GDGameGlobals::GDGameGlobals;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//LayoutGlobals name=Title
pub struct GD1SpecialAnimationGlobals {
    pub base: GDSceneGlobals,
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub stringUtil: Option&lt;Rc&lt;RefCell&lt;StringUtil&gt;&gt;&gt;,
    pub EMPTY_STRING: String,
    pub nullUtil: Option&lt;Rc&lt;RefCell&lt;NullUtil&gt;&gt;&gt;,
    pub arrayUtil: Option&lt;Rc&lt;RefCell&lt;ArrayUtil&gt;&gt;&gt;,
    pub groupFactory: Option&lt;Rc&lt;RefCell&lt;GroupFactory&gt;&gt;&gt;,
    pub gameTickDisplayInfoSingleton: Option&lt;Rc&lt;RefCell&lt;GameTickDisplayInfoSingleton&gt;&gt;&gt;,
    pub smallIntegerSingletonFactory: Option&lt;Rc&lt;RefCell&lt;SmallIntegerSingletonFactory&gt;&gt;&gt;,
    pub pointFactory: Option&lt;Rc&lt;RefCell&lt;PointFactory&gt;&gt;&gt;,
    pub gdNodeUtil: Option&lt;Rc&lt;RefCell&lt;GDNodeUtil&gt;&gt;&gt;,
    pub touchMotionGestureFactory: Option&lt;Rc&lt;RefCell&lt;TouchMotionGestureFactory&gt;&gt;&gt;,
    pub PROCESS_RELEASE: String,
    pub highscoreSubmissionComplete: bool,
    pub graphics: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;,
    pub BackgroundGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BackgroundRemoveList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BackgroundRectangleList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub TitleGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub TitleRemoveList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub TitleRectangleList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Instruction1GDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Instruction1RemoveList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Instruction1RectangleList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Instruction2GDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Instruction2RemoveList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Instruction2RectangleList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Instruction1bGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Instruction1bRemoveList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Instruction1bRectangleList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BackgroundGDInstanceGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub TitleGDInstanceGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Instruction1GDInstanceGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Instruction2GDInstanceGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Instruction1bGDInstanceGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BackgroundCacheGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub TitleCacheGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Instruction1CacheGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Instruction2CacheGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Instruction1bCacheGDGameLayerList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub BACKGROUND_OBJECT_NAME: String,
    pub TITLE_OBJECT_NAME: String,
    pub INSTRUCTION1_OBJECT_NAME: String,
    pub INSTRUCTION2_OBJECT_NAME: String,
    pub INSTRUCTION1B_OBJECT_NAME: String,
    pub gdUtil: Option&lt;Rc&lt;RefCell&lt;GDUtil&gt;&gt;&gt;,
    pub gameGlobals: Option&lt;Rc&lt;RefCell&lt;GDGameGlobals&gt;&gt;&gt;,
    pub gdExtensionGDNodes: Option&lt;Rc&lt;RefCell&lt;GDExtensionGDNodes&gt;&gt;&gt;,
    pub SPRITE: String,
    pub TEXTOBJECT__TEXT: String,
    pub mouseButtonGDNode_22392: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt;,
    pub eventListenerInterfaceLastPoint: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::input::motion::gesture::observer::GDMotionGestureEventListener::GDMotionGestureEventListenerDyn&gt;&gt;&gt;,
    pub lastPointGDNode: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn&gt;&gt;&gt;,
    pub inUseMotionEventListIndex: i32,
    pub processingMotionEventListIndex: i32,
    pub motionEventListOfList: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;&gt;,
    pub inUseScrollingMotionEventListIndex: i32,
    pub processingScrollingMotionEventListIndex: i32,
    pub scrollingMotionEventListOfList: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;&gt;,
    pub lastMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;,
    pub lastScrollingMotionGestureInput: Option&lt;Rc&lt;RefCell&lt;MotionGestureInput&gt;&gt;&gt;,
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>    pub BackgroundGroupInterface: Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;,
    pub TitleGroupInterface: Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;,
    pub Instruction1GroupInterface: Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;,
    pub Instruction2GroupInterface: Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;,
    pub Instruction1bGroupInterface: Option&lt;Rc&lt;RefCell&lt;Group&gt;&gt;&gt;,
    pub BackgroundGDGameLayerDestroyedList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub TitleGDGameLayerDestroyedList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Instruction1GDGameLayerDestroyedList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Instruction2GDGameLayerDestroyedList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub Instruction1bGDGameLayerDestroyedList: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt;,
    pub layerManagerEventListener: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn&gt;&gt;&gt;,
}

pub static mut GD1SpecialAnimationGlobals_instance: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());

impl GD1SpecialAnimationGlobals {
    

    pub fn getInstanceOrCreate() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt; {
        if match (&amp;unsafe { GD1SpecialAnimationGlobals_instance.clone() }, &amp;({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            unsafe { *GD1SpecialAnimationGlobals_instance = crate::java::lang::JavaSelf::java_box_reference(GD1SpecialAnimationGlobals::new()) };
        }
        return { let java_object = (unsafe { GD1SpecialAnimationGlobals_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn&gt;&gt;&gt;&gt;() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;GD1SpecialAnimationGlobals, _&gt;(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt; {
        return { let java_object = (unsafe { GD1SpecialAnimationGlobals_instance.clone() }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn&gt;&gt;&gt;&gt;() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::&lt;GD1SpecialAnimationGlobals, _&gt;(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;&gt;().expect("ClassCastException").clone() }) };
    }
    

    pub fn reset(&amp;mut self) {
    }
    

    pub fn new_struct() -&gt; Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct();
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&amp;mut self) {
        let this: &amp;mut Self = self;
    this.base = GDSceneGlobals::new_struct();
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.EMPTY_STRING = ({ let java_field = jcall!(this.stringUtil).EMPTY_STRING.clone(); java_field }).clone();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.groupFactory = GroupFactory::getInstance();
        this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton::getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
        this.pointFactory = PointFactory::getInstance();
        this.gdNodeUtil = GDNodeUtil::getInstance();
        this.touchMotionGestureFactory = TouchMotionGestureFactory::getInstance();
        this.PROCESS_RELEASE = String::from("processReleased");
        this.highscoreSubmissionComplete = false;
        this.graphics = Graphics::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;);
        this.BackgroundGDGameLayerList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BackgroundRemoveList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BackgroundRectangleList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.TitleGDGameLayerList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.TitleRemoveList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.TitleRectangleList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Instruction1GDGameLayerList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Instruction1RemoveList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Instruction1RectangleList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Instruction2GDGameLayerList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Instruction2RemoveList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Instruction2RectangleList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Instruction1bGDGameLayerList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Instruction1bRemoveList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Instruction1bRectangleList = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BackgroundGDInstanceGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.TitleGDInstanceGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Instruction1GDInstanceGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Instruction2GDInstanceGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Instruction1bGDInstanceGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>        this.BackgroundCacheGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.TitleCacheGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Instruction1CacheGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Instruction2CacheGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Instruction1bCacheGDGameLayerList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.BACKGROUND_OBJECT_NAME = String::from("Background");
        this.TITLE_OBJECT_NAME = String::from("Title");
        this.INSTRUCTION1_OBJECT_NAME = String::from("Instruction1");
        this.INSTRUCTION2_OBJECT_NAME = String::from("Instruction2");
        this.INSTRUCTION1B_OBJECT_NAME = String::from("Instruction1b");
        this.gdUtil = GDUtil::getInstance();
        this.gameGlobals = GDGameGlobals::getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
        this.SPRITE = ({ let java_field = jcall!(this.gameGlobals).SPRITE.clone(); java_field }).clone();
        this.TEXTOBJECT__TEXT = ({ let java_field = jcall!(this.gameGlobals).TEXTOBJECT__TEXT.clone(); java_field }).clone();
        this.mouseButtonGDNode_22392 = ({ let java_field = jcall!(this.gdNodeUtil).NULL_GDNODE.clone(); java_field }).clone();
        this.eventListenerInterfaceLastPoint = crate::org::allbinary::input::motion::gesture::observer::GDMotionGestureEventListener::GDMotionGestureEventListener_NULL_GD_MOTION_GESTURE_EVENT_LISTENER.with(Clone::clone).clone();
        this.lastPointGDNode = ({ let java_field = jcall!(this.gdNodeUtil).NULL_GDNODE.clone(); java_field }).clone();
        this.inUseMotionEventListIndex = 0;
        this.processingMotionEventListIndex = 0;
        this.motionEventListOfList = vec![BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayListD::BasicArrayListDDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;), BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayListD::BasicArrayListDDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;)];
        this.inUseScrollingMotionEventListIndex = 0;
        this.processingScrollingMotionEventListIndex = 0;
        this.scrollingMotionEventListOfList = vec![BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayListD::BasicArrayListDDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;), BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayListD::BasicArrayListDDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;)];
        this.lastMotionGestureInput = ({ let java_field = jcall!(this.touchMotionGestureFactory).NO_MOTION.clone(); java_field }).clone();
        this.lastScrollingMotionGestureInput = ({ let java_field = jcall!(this.touchMotionGestureFactory).NO_MOTION.clone(); java_field }).clone();
        this.BackgroundGDGameLayerDestroyedList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.TitleGDGameLayerDestroyedList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Instruction1GDGameLayerDestroyedList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Instruction2GDGameLayerDestroyedList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        this.Instruction1bGDGameLayerDestroyedList = BasicArrayList::new(({ let java_field = jcall!(this.nullUtil).NULL_OBJECT_ARRAY.clone(); java_field }).clone()).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        let mut scale: f32 = ({ let java_field = jcall!(GD1LayoutUtil::GD1LayoutUtil::getInstance()).scale.clone(); java_field }).clone();
        let mut scaleLayout: i32 = 1;
        let mut scaleTouchButtons: f32 = jcall!(GDConfig::getInstance()).getGameScale(1.0_f32, 1.0_f32, 1.0_f32);
        this.BackgroundGroupInterface = { let java_value = (jcall!(this.groupFactory).getNextGroupByName(this.BACKGROUND_OBJECT_NAME.clone())).clone(); java_value };
        this.TitleGroupInterface = { let java_value = (jcall!(this.groupFactory).getNextGroupByName(this.TITLE_OBJECT_NAME.clone())).clone(); java_value };
        this.Instruction1GroupInterface = { let java_value = (jcall!(this.groupFactory).getNextGroupByName(this.INSTRUCTION1_OBJECT_NAME.clone())).clone(); java_value };
        this.Instruction2GroupInterface = { let java_value = (jcall!(this.groupFactory).getNextGroupByName(this.INSTRUCTION2_OBJECT_NAME.clone())).clone(); java_value };
        this.Instruction1bGroupInterface = { let java_value = (jcall!(this.groupFactory).getNextGroupByName(this.INSTRUCTION1B_OBJECT_NAME.clone())).clone(); java_value };
        let mut layerManagerEventHandler: Option&lt;Rc&lt;RefCell&lt;LayerManagerEventHandler&gt;&gt;&gt; = LayerManagerEventHandler::getInstance();
        this.layerManagerEventListener = LayoutSceneLayerManagerEventListener::new(this as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD1SpecialAnimationGlobals::GD1SpecialAnimationGlobals&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this)), crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GD1SpecialAnimationGlobals::GD1SpecialAnimationGlobals&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn&gt;&gt;);
        jcall!(layerManagerEventHandler).addListener(this.layerManagerEventListener.clone());
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
        unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
        this
    }
    

    pub fn layerManagerEventListenerRemove(&amp;mut self, mut layerInterface: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;&gt;) {
        if jcall!(self.BackgroundGDGameLayerDestroyedList).contains(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone())) {
            jcall!(self.BackgroundGDGameLayerDestroyedList).remove(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone()));
            if !jcall!(self.BackgroundCacheGDGameLayerList).contains(crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone())) {
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(layerInterface.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.BackgroundCacheGDGameLayerList), java_arguments.0) };
            } else {
            }
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimationGlobals GDSceneGlobals ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GD1SpecialAnimationGlobals GDSceneGlobals ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: GDSceneGlobals::default_struct(),
            logUtil: None,
            commonStrings: None,
            stringUtil: None,
            EMPTY_STRING: String::new(),
            nullUtil: None,
            arrayUtil: None,
            groupFactory: None,
            gameTickDisplayInfoSingleton: None,
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>            smallIntegerSingletonFactory: None,
            pointFactory: None,
            gdNodeUtil: None,
            touchMotionGestureFactory: None,
            PROCESS_RELEASE: String::new(),
            highscoreSubmissionComplete: false,
            graphics: None,
            BackgroundGDGameLayerList: None,
            BackgroundRemoveList: None,
            BackgroundRectangleList: None,
            TitleGDGameLayerList: None,
            TitleRemoveList: None,
            TitleRectangleList: None,
            Instruction1GDGameLayerList: None,
            Instruction1RemoveList: None,
            Instruction1RectangleList: None,
            Instruction2GDGameLayerList: None,
            Instruction2RemoveList: None,
            Instruction2RectangleList: None,
            Instruction1bGDGameLayerList: None,
            Instruction1bRemoveList: None,
            Instruction1bRectangleList: None,
            BackgroundGDInstanceGDGameLayerList: None,
            TitleGDInstanceGDGameLayerList: None,
            Instruction1GDInstanceGDGameLayerList: None,
            Instruction2GDInstanceGDGameLayerList: None,
            Instruction1bGDInstanceGDGameLayerList: None,
            BackgroundCacheGDGameLayerList: None,
            TitleCacheGDGameLayerList: None,
            Instruction1CacheGDGameLayerList: None,
            Instruction2CacheGDGameLayerList: None,
            Instruction1bCacheGDGameLayerList: None,
            BACKGROUND_OBJECT_NAME: String::new(),
            TITLE_OBJECT_NAME: String::new(),
            INSTRUCTION1_OBJECT_NAME: String::new(),
            INSTRUCTION2_OBJECT_NAME: String::new(),
            INSTRUCTION1B_OBJECT_NAME: String::new(),
            gdUtil: None,
            gameGlobals: None,
            gdExtensionGDNodes: None,
            SPRITE: String::new(),
            TEXTOBJECT__TEXT: String::new(),
            mouseButtonGDNode_22392: None,
            eventListenerInterfaceLastPoint: None,
            lastPointGDNode: None,
            inUseMotionEventListIndex: 0,
            processingMotionEventListIndex: 0,
            motionEventListOfList: Vec::new(),
            inUseScrollingMotionEventListIndex: 0,
            processingScrollingMotionEventListIndex: 0,
            scrollingMotionEventListOfList: Vec::new(),
            lastMotionGestureInput: None,
            lastScrollingMotionGestureInput: None,
            BackgroundGroupInterface: None,
            TitleGroupInterface: None,
            Instruction1GroupInterface: None,
            Instruction2GroupInterface: None,
            Instruction1bGroupInterface: None,
            BackgroundGDGameLayerDestroyedList: None,
            TitleGDGameLayerDestroyedList: None,
            Instruction1GDGameLayerDestroyedList: None,
            Instruction2GDGameLayerDestroyedList: None,
            Instruction1bGDGameLayerDestroyedList: None,
            layerManagerEventListener: None,
        }
    }
}
impl std::ops::Deref for GD1SpecialAnimationGlobals {
    type Target = GDSceneGlobals;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1SpecialAnimationGlobals {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn for GD1SpecialAnimationGlobals {
    fn as_GDSceneGlobals(&amp;self) -&gt; &amp;crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobals { &amp;self.base }
    fn as_GDSceneGlobals_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobals { &amp;mut self.base }
}


pub struct LayoutSceneLayerManagerEventListener {
    pub base: LayerManagerEventListener,
    pub gdGameGlobals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
    pub jouter: *mut GD1SpecialAnimationGlobals,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;,
}

impl EventListenerInterface for LayoutSceneLayerManagerEventListener {
    fn onEvent(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObjectDyn&gt;&gt;&gt;) { crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListener::onEvent(crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn::as_LayerManagerEventListener_mut(self), p1) }
}
impl crate::org::allbinary::layer::event::LayerManagerEventListenerInterface::LayerManagerEventListenerInterface for LayoutSceneLayerManagerEventListener {
    fn onCreateLayerManagerEvent(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::layer::event::LayerManagerEvent::LayerManagerEvent&gt;&gt;&gt;) { crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListener::onCreateLayerManagerEvent(crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn::as_LayerManagerEventListener_mut(self), p1) }
    fn onDeleteLayerManagerEvent(&amp;mut self, mut layerManagerEvent: Option&lt;Rc&lt;RefCell&lt;LayerManagerEvent&gt;&gt;&gt;) { Self::onDeleteLayerManagerEvent(self, layerManagerEvent) }
}

impl LayoutSceneLayerManagerEventListener {
        

        pub fn new_struct(jouter: *mut GD1SpecialAnimationGlobals, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;, mut gdGameGlobals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;) -&gt; Self {
            let mut this = Self {
            base: LayerManagerEventListener::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            gdGameGlobals: None,
            };
            this.gdGameGlobals = gdGameGlobals.clone();
            this
        }

        pub fn new(jouter: *mut GD1SpecialAnimationGlobals, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;, mut gdGameGlobals: Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationGlobals&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
            Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), gdGameGlobals)))))
        }
        

        // throws Exception
        pub fn onDeleteLayerManagerEvent(&amp;mut self, mut layerManagerEvent: Option&lt;Rc&lt;RefCell&lt;LayerManagerEvent&gt;&gt;&gt;) {
            let mut layerInterface: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn&gt;&gt;&gt; = jcall!(layerManagerEvent).getLayerInterface();
            jcall!(self.gdGameGlobals).layerManagerEventListenerRemove(layerInterface.clone());
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn EventListenerInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn EventListenerInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::layer::event::LayerManagerEventListenerInterface::LayerManagerEventListenerInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::event::LayerManagerEventListenerInterface::LayerManagerEventListenerInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " LayoutSceneLayerManagerEventListener LayerManagerEventListener ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " LayoutSceneLayerManagerEventListener LayerManagerEventListener ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for LayoutSceneLayerManagerEventListener {
    type Target = LayerManagerEventListener;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for LayoutSceneLayerManagerEventListener {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn for LayoutSceneLayerManagerEventListener {
    fn as_LayerManagerEventListener(&amp;self) -&gt; &amp;crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListener { &amp;self.base }
    fn as_LayerManagerEventListener_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListener { &amp;mut self.base }
    fn onDeleteLayerManagerEvent(&amp;mut self, mut layerManagerEvent: Option&lt;Rc&lt;RefCell&lt;LayerManagerEvent&gt;&gt;&gt;) { Self::onDeleteLayerManagerEvent(self, layerManagerEvent) }
}



</xsl:text>
</xsl:template>
</xsl:stylesheet>
