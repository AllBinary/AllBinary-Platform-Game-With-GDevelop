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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGDLayoutCanvas</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
//
// By agreeing to this license you and any business entity you represent are
// legally bound to the AllBinary Open License Version 1 legal agreement.
//
// You may obtain the AllBinary Open License Version 1 legal agreement from
// AllBinary or the root directory of AllBinary's AllBinary Platform repository.
//
// Created By: Travis Berthelot
// 
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::CommandListener::CommandListener;
use crate::javax::microedition::lcdui::Font::Font;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::init::GDGameStaticInitializerFactory::GDGameStaticInitializerFactory;
use crate::org::allbinary::game::level::GDGamePhase1LevelBuilder::GDGamePhase1LevelBuilder;
use crate::org::allbinary::input::accelerometer::AccelerometerSensorFactory::AccelerometerSensorFactory;
use crate::org::allbinary::input::gyro::AllBinaryOrientationSensor::AllBinaryOrientationSensor;
use crate::org::allbinary::input::gyro::GyroSensorFactory::GyroSensorFactory;
use crate::org::allbinary::media::audio::GDGameSoundsFactory::GDGameSoundsFactory;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::ai::OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer::OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::GameInfo::GameInfo;
use crate::org::allbinary::game::GameTypeFactory::GameTypeFactory;
use crate::org::allbinary::game::IntermissionFactory::IntermissionFactory;
use crate::org::allbinary::canvas::FullScreenUtil::FullScreenUtil;
use crate::org::allbinary::debug::DebugFactory::DebugFactory;
use crate::org::allbinary::debug::NoDebug::NoDebug;
use crate::org::allbinary::game::GDGameCommandFactory::GDGameCommandFactory;
use crate::org::allbinary::game::collision::OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer::OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer;
use crate::org::allbinary::game::configuration::GameSpeed::GameSpeed;
use crate::org::allbinary::game::configuration::event::ChangedGameFeatureListener::ChangedGameFeatureListener;
use crate::org::allbinary::game::configuration::feature::Features::Features;
use crate::org::allbinary::game::configuration::feature::GameFeature::GameFeature;
use crate::org::allbinary::game::configuration::feature::GameFeatureFactory::GameFeatureFactory;
use crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas;
use crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvas;
use crate::org::allbinary::game::commands::GameCommandsFactory::GameCommandsFactory;
use crate::org::allbinary::game::displayable::canvas::BaseMenuBehavior::BaseMenuBehavior;
use crate::org::allbinary::game::displayable::canvas::GamePerformanceInitUpdatePaintable::GamePerformanceInitUpdatePaintable;
use crate::org::allbinary::game::displayable::canvas::StartIntermissionPaintable::StartIntermissionPaintable;
use crate::org::allbinary::game::identification::GroupFactory::GroupFactory;
use crate::org::allbinary::game::input::PlayerGameInput::PlayerGameInput;
use crate::org::allbinary::game::input::event::DownKeyEventHandler::DownKeyEventHandler;
use crate::org::allbinary::game::input::event::UpKeyEventHandler::UpKeyEventHandler;
use crate::org::allbinary::game::input::OptimizedGameInputLayerProcessorForCollidableLayer::OptimizedGameInputLayerProcessorForCollidableLayer;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::PaintableLayerComposite::PaintableLayerComposite;
use crate::org::allbinary::game::layer::PlayerGameInputGameLayer::PlayerGameInputGameLayer;
use crate::org::allbinary::game::layer::identification::GroupLayerManagerListener::GroupLayerManagerListener;
use crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStats;
use crate::org::allbinary::game::layout::GDNodeStatsFactory::GDNodeStatsFactory;
use crate::org::allbinary::game::map::GDGeographicMap::GDGeographicMap;
use crate::org::allbinary::game::gd::resource::GDResources::GDResources;
use crate::org::allbinary::game::gd::resource::GDLazyResources::GDLazyResources;
use crate::org::allbinary::game::score::BasicHighScoresFactory::BasicHighScoresFactory;
use crate::org::allbinary::game::score::NoHighScoresFactory::NoHighScoresFactory;
use crate::org::allbinary::game::state::GameState::GameState;
use crate::org::allbinary::game::tick::OptimizedTickableLayerProcessor::OptimizedTickableLayerProcessor;
use crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::ProgressCanvas;
use crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory::ProgressCanvasFactory;
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::org::allbinary::graphics::color::BasicColorFactory::BasicColorFactory;
use crate::org::allbinary::graphics::color::SmallBasicColorCacheFactory::SmallBasicColorCacheFactory;
use crate::org::allbinary::graphics::color::BasicColorUtil::BasicColorUtil;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::graphics::displayable::command::MyCommandsFactory::MyCommandsFactory;
use crate::org::allbinary::media::audio::music::MusicManagerFactory::MusicManagerFactory;
use crate::org::allbinary::game::layer::hud::event::GameNotificationEventHandler::GameNotificationEventHandler;
use crate::org::allbinary::graphics::opengles::CurrentDisplayableFactory::CurrentDisplayableFactory;
use crate::org::allbinary::graphics::opengles::OpenGLFeatureFactory::OpenGLFeatureFactory;
use crate::org::allbinary::graphics::paint::NullPaintable::NullPaintable;
use crate::org::allbinary::graphics::paint::InitUpdatePaintable::InitUpdatePaintable;
use crate::org::allbinary::graphics::paint::NullInitUpdatePaintable::NullInitUpdatePaintable;
use crate::org::allbinary::graphics::paint::Paintable::Paintable;
use crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface;
use crate::org::allbinary::image::ImageCache::ImageCache;
use crate::org::allbinary::image::ImageCacheFactory::ImageCacheFactory;
use crate::org::allbinary::layer::event::LayerManagerEventHandler::LayerManagerEventHandler;
use crate::org::allbinary::logic::math::SmallIntegerSingletonFactory::SmallIntegerSingletonFactory;
use crate::org::allbinary::media::AllBinaryVibration::AllBinaryVibration;
use crate::org::allbinary::media::audio::AllBinaryMediaManager::AllBinaryMediaManager;
use crate::org::allbinary::game::displayable::canvas::GameProcessor::GameProcessor;
use crate::org::allbinary::game::displayable::canvas::InitGameProcessor::InitGameProcessor;
use crate::org::allbinary::game::canvas::GD0LayoutUtil::GD0LayoutUtil;
use crate::org::allbinary::media::audio::GD0GameMusicFactory::GD0GameMusicFactory;
use crate::org::allbinary::media::audio::PlayerQueue::PlayerQueue;
use crate::org::allbinary::media::audio::PrimaryPlayerQueueFactory::PrimaryPlayerQueueFactory;
use crate::org::allbinary::media::audio::SecondaryPlayerQueueFactory::SecondaryPlayerQueueFactory;
use crate::org::allbinary::media::audio::Sound::Sound;
use crate::org::allbinary::media::audio::music::MusicManager::MusicManager;
use crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMap;
use crate::org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil::BasicGeographicMapUtil;
use crate::org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface::GeographicMapCompositeInterface;
use crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelper;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::system::security::licensing::AbeClientInformationInterface::AbeClientInformationInterface;
use crate::java::lang::Exception::*;
use super::GDGameInputProcessor::GDGameInputProcessor;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDGamePhase1Canvas {
    pub base: CombatGameCanvas,
    pub basicColorUtil: Option&lt;Rc&lt;RefCell&lt;BasicColorUtil&gt;&gt;&gt;,
    pub smallBasicColorCacheFactory: Option&lt;Rc&lt;RefCell&lt;SmallBasicColorCacheFactory&gt;&gt;&gt;,
    pub imageCache: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn&gt;&gt;&gt;,
    pub GD_LAYOUT_COLOR: String,
    pub WAIT: i32,
    pub portion: i32,
    pub gdResources: Option&lt;Rc&lt;RefCell&lt;GDResources&gt;&gt;&gt;,
    pub gdNodeStatsFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStatsDyn&gt;&gt;&gt;,
    pub stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt;,
    pub specialAnimation: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;&gt;,
    pub tileLayerPaintable: Option&lt;Rc&lt;RefCell&lt;dyn PaintableInterface&gt;&gt;&gt;,
    pub gdGameInputProcessor: Option&lt;Rc&lt;RefCell&lt;GDGameInputProcessor&gt;&gt;&gt;,
    pub downKeyEventHandler: Option&lt;Rc&lt;RefCell&lt;DownKeyEventHandler&gt;&gt;&gt;,
    pub upKeyEventHandler: Option&lt;Rc&lt;RefCell&lt;UpKeyEventHandler&gt;&gt;&gt;,
    pub smallIntegerSingletonFactory: Option&lt;Rc&lt;RefCell&lt;SmallIntegerSingletonFactory&gt;&gt;&gt;,
    pub musicManager: Option&lt;Rc&lt;RefCell&lt;MusicManager&gt;&gt;&gt;,
    pub abeClientInformation: Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;,
    pub initGameProcessor: Option&lt;Rc&lt;RefCell&lt;InitGameProcessor&gt;&gt;&gt;,
    pub gamePerformanceInitUpdatePaintable: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::paint::InitUpdatePaintable::InitUpdatePaintableDyn&gt;&gt;&gt;,
    pub gyroOrientationSensor: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::input::gyro::AllBinaryOrientationSensor::AllBinaryOrientationSensorDyn&gt;&gt;&gt;,
    pub accelerometerOrientationSensor: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::input::gyro::AllBinaryOrientationSensor::AllBinaryOrientationSensorDyn&gt;&gt;&gt;,
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    pub playerTimeDelayHelper: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelperDyn&gt;&gt;&gt;,
    pub primaryPlayerQueue: Option&lt;Rc&lt;RefCell&lt;PlayerQueue&gt;&gt;&gt;,
    pub secondaryPlayerQueue: Option&lt;Rc&lt;RefCell&lt;PlayerQueue&gt;&gt;&gt;,
    pub features: Option&lt;Rc&lt;RefCell&lt;Features&gt;&gt;&gt;,
    pub soundGameFeature: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::configuration::feature::GameFeature::GameFeatureDyn&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDGamePhase1Canvas
impl crate::java::lang::JavaCycles::JavaTrace for GDGamePhase1Canvas {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.basicColorUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.smallBasicColorCacheFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.imageCache, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdResources, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdNodeStatsFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringBuilder, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.specialAnimation, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.tileLayerPaintable, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdGameInputProcessor, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.downKeyEventHandler, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.upKeyEventHandler, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.smallIntegerSingletonFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.musicManager, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.abeClientInformation, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.initGameProcessor, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gamePerformanceInitUpdatePaintable, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gyroOrientationSensor, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.accelerometerOrientationSensor, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.playerTimeDelayHelper, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.primaryPlayerQueue, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.secondaryPlayerQueue, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.features, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.soundGameFeature, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.basicColorUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.smallBasicColorCacheFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.imageCache);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdResources);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdNodeStatsFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringBuilder);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.specialAnimation);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.tileLayerPaintable);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdGameInputProcessor);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.downKeyEventHandler);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.upKeyEventHandler);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.smallIntegerSingletonFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.musicManager);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.abeClientInformation);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.initGameProcessor);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gamePerformanceInitUpdatePaintable);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gyroOrientationSensor);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.accelerometerOrientationSensor);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.playerTimeDelayHelper);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.primaryPlayerQueue);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.secondaryPlayerQueue);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.features);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.soundGameFeature);
    }
}

impl crate::javax::microedition::lcdui::ItemStateListener::ItemStateListener for GDGamePhase1Canvas {
    fn itemStateChanged(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Item::ItemDyn&gt;&gt;&gt;) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::itemStateChanged(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
}
impl crate::org::allbinary::game::state::GameStateCompositeInterface::GameStateCompositeInterface for GDGamePhase1Canvas {
    fn setGameState(&amp;mut self, mut gameState: Option&lt;Rc&lt;RefCell&lt;GameState&gt;&gt;&gt;) { Self::setGameState(self, gameState) }
    fn getGameState(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::state::GameState::GameState&gt;&gt;&gt; { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getGameState(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
}
impl crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvasInterface::AllBinaryGameCanvasInterface for GDGamePhase1Canvas {
    fn getLayerManager(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt; { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getLayerManager(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
}
impl crate::org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface::GameCanvasRunnableInterface for GDGamePhase1Canvas {
    fn getTitle(&amp;mut self) -&gt; String { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getTitle(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn isInitialized(&amp;mut self) -&gt; bool { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::isInitialized(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn isPaused(&amp;mut self) -&gt; bool { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::isPaused(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn unPause(&amp;mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::unPause(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn pause(&amp;mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::pause(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn isHighScoreSubmitted(&amp;mut self) -&gt; bool { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::isHighScoreSubmitted(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn setHighScoreSubmitted(&amp;mut self, p1: bool) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::setHighScoreSubmitted(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn processGameOver(&amp;mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::processGameOver(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn isGameOver(&amp;mut self) -&gt; bool { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::isGameOver(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn initCommands(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::CommandListener::CommandListener&gt;&gt;&gt;) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::initCommands(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn getCurrentStateHashtable(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::util::ABHashtable::ABHashtable&lt;crate::JavaObject, crate::JavaObject&gt;&gt;&gt;&gt; { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getCurrentStateHashtable(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    fn getLoadStateHashtable(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::util::ABHashtable::ABHashtable&lt;crate::JavaObject, crate::JavaObject&gt;&gt;&gt;&gt; { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getLoadStateHashtable(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn setLoadStateHashtable(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::util::ABHashtable::ABHashtable&lt;crate::JavaObject, crate::JavaObject&gt;&gt;&gt;&gt;) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::setLoadStateHashtable(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn getType(&amp;mut self) -&gt; i32 { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getType(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
}
impl crate::org::allbinary::game::displayable::canvas::MenuListener::MenuListener for GDGamePhase1Canvas {
    fn open(&amp;mut self) { Self::open(self) }
    fn close(&amp;mut self) { Self::close(self) }
}
impl crate::org::allbinary::game::input::GameKeyEventSourceInterface::GameKeyEventSourceInterface for GDGamePhase1Canvas {
    fn getSourceId(&amp;mut self) -&gt; i32 { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getSourceId(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
}
impl crate::org::allbinary::graphics::displayable::DisplayableInterface::DisplayableInterface for GDGamePhase1Canvas {
    fn addCommand(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Command::CommandDyn&gt;&gt;&gt;) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::addCommand(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
    fn getHeight(&amp;mut self) -&gt; i32 { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::getHeight(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self)) }
    fn getWidth(&amp;mut self) -&gt; i32 { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::getWidth(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self)) }
    fn removeCommand(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Command::CommandDyn&gt;&gt;&gt;) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::removeCommand(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
    fn setCommandListener(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::CommandListener::CommandListener&gt;&gt;&gt;) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::setCommandListener(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
}
impl crate::org::allbinary::graphics::displayable::command::MyCommandInterface::MyCommandInterface for GDGamePhase1Canvas {
    fn addCommand(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Command::CommandDyn&gt;&gt;&gt;) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::addCommand(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
    fn removeAllCommands(&amp;mut self) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::removeAllCommands(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self)) }
}
impl PaintableInterface for GDGamePhase1Canvas {
    fn paint(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::paint(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn paintThreed(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::paintThreed(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
}
impl crate::org::allbinary::thread::RunnableInterface::RunnableInterface for GDGamePhase1Canvas {
    fn isRunning(&amp;mut self) -&gt; bool { crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvas::isRunning(crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn::as_RunnableCanvas_mut(self)) }
    fn setRunning(&amp;mut self, mut running: bool) { Self::setRunning(self, running) }
    fn setThread(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;crate::java::lang::Thread::Thread&gt;&gt;&gt;) { crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvas::setThread(crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn::as_RunnableCanvas_mut(self), p1) }
}
impl crate::org::allbinary::graphics::displayable::event::DisplayChangeEventListener::DisplayChangeEventListener for GDGamePhase1Canvas {
    fn onDisplayChangeEvent(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::graphics::displayable::event::DisplayChangeEvent::DisplayChangeEvent&gt;&gt;&gt;) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::onDisplayChangeEvent(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
}
impl crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface for GDGamePhase1Canvas {
    fn onEvent(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObjectDyn&gt;&gt;&gt;) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::onEvent(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
}
impl crate::Runnable for GDGamePhase1Canvas {
    fn run(&amp;mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::run(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
}

impl GDGamePhase1Canvas {
    

    pub fn new_struct(mut abeClientInformation: Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;, mut commandListener: Option&lt;Rc&lt;RefCell&lt;dyn CommandListener&gt;&gt;&gt;, mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt;) -&gt; Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct(abeClientInformation, commandListener, allBinaryGameLayerManager);
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&amp;mut self, mut abeClientInformation: Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;, mut commandListener: Option&lt;Rc&lt;RefCell&lt;dyn CommandListener&gt;&gt;&gt;, mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt;) {
        let this: &amp;mut Self = self;
    this.base.init_struct(commandListener.clone(), allBinaryGameLayerManager.clone(), { let java_argument = NoHighScoresFactory::getInstance().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::score::HighScoresFactoryInterface::HighScoresFactoryInterface&gt;&gt;); java_argument }, GDGameStaticInitializerFactory::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::init::BasicBuildGameInitializerFactory::BasicBuildGameInitializerFactoryDyn&gt;&gt;), false);
        this.basicColorUtil = BasicColorUtil::getInstance();
        this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory::getInstance();
        this.imageCache = ImageCacheFactory::getInstance();
        this.GD_LAYOUT_COLOR = String::from("GDLayout1Color");
        this.WAIT = jcall!(GameSpeed::getInstance()).getDelay();
        this.portion = 4;
        this.gdResources = GDResources::getInstance();
        this.gdNodeStatsFactory = GDNodeStatsFactory::getInstance();
        this.stringBuilder = StringMaker::new();
        this.specialAnimation = SpecialAnimation::getInstance();
        this.tileLayerPaintable = NullPaintable::getInstance().map(|reference| reference as Rc&lt;RefCell&lt;dyn PaintableInterface&gt;&gt;);
        this.gdGameInputProcessor = GDGameInputProcessor::new();
        this.downKeyEventHandler = DownKeyEventHandler::getInstance();
        this.upKeyEventHandler = UpKeyEventHandler::getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
        this.initGameProcessor = InitGameProcessor::new(crate::java::lang::JavaSelf::java_self::&lt;dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this)));
        this.gamePerformanceInitUpdatePaintable = GamePerformanceInitUpdatePaintable::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::paint::InitUpdatePaintable::InitUpdatePaintableDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::paint::InitUpdatePaintable::InitUpdatePaintableDyn&gt;&gt;);
        this.gyroOrientationSensor = GyroSensorFactory::getInstance();
        this.accelerometerOrientationSensor = AccelerometerSensorFactory::getInstance();
        this.playerTimeDelayHelper = TimeDelayHelper::new(2000).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelperDyn&gt;&gt;);
        this.primaryPlayerQueue = PrimaryPlayerQueueFactory::getInstance();
        this.secondaryPlayerQueue = SecondaryPlayerQueueFactory::getInstance();
        this.features = Features::getInstance();
        this.soundGameFeature = ({ let java_field = jcall!(GameFeatureFactory::getInstance()).SOUND.clone(); java_field }).clone();
        // super(...) is in the struct literal above
        jcall!(this.gdResources).currentLayoutRequiredTotal = 0;
        this.abeClientInformation = abeClientInformation.clone();
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        this.musicManager = { let java_value = (MusicManagerFactory::createMusicManager(({ let java_field = jcall!(GD0GameMusicFactory::getInstance()).soundList.clone(); java_field }).clone())).clone(); java_value };
        this.cleanupGame();
        jcall!(LayerManagerEventHandler::getInstance()).addListener({ let java_argument = GroupLayerManagerListener::getInstance().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn&gt;&gt;); java_argument });
        let mut backgroundBasicColor: Option&lt;Rc&lt;RefCell&lt;BasicColor&gt;&gt;&gt; = { let java_receiver = this.smallBasicColorCacheFactory.clone(); let java_arguments = ({ let java_argument = jcall!(this.basicColorUtil).getARGB(255, 99, 99, 99); java_argument },); let java_result = jcall!(java_receiver).getAndOrCreate(java_arguments.0); java_result };
        let mut foregroundBasicColor: Option&lt;Rc&lt;RefCell&lt;BasicColor&gt;&gt;&gt; = { let java_receiver = this.smallBasicColorCacheFactory.clone(); let java_arguments = ({ let java_argument = jcall!(this.basicColorUtil).getARGB(255, 255 - ((({ let java_field = jcall!(backgroundBasicColor).red.clone(); java_field })) as i32), 255 - ((({ let java_field = jcall!(backgroundBasicColor).green.clone(); java_field })) as i32), 255 - ((({ let java_field = jcall!(backgroundBasicColor).blue.clone(); java_field })) as i32)); java_argument },); let java_result = jcall!(java_receiver).getAndOrCreate(java_arguments.0); java_result };
        jcall!(this.gameLayerManager).setBackgroundBasicColor(backgroundBasicColor.clone());
        jcall!(this.gameLayerManager).setForegroundBasicColor(foregroundBasicColor.clone());
    }

    pub fn new(mut abeClientInformation: Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;, mut commandListener: Option&lt;Rc&lt;RefCell&lt;dyn CommandListener&gt;&gt;&gt;, mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
        unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(abeClientInformation, commandListener, allBinaryGameLayerManager);
        this
    }
    

    pub fn getInGameMenuBehavior(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::displayable::canvas::BaseMenuBehavior::BaseMenuBehaviorDyn&gt;&gt;&gt; {
        return BaseMenuBehavior::getInstance();
    }
    

    pub fn setProcessGameProcessorInit(&amp;mut self) {
        if jcall!(ProgressCanvasFactory::getInstance()).isInGame() {
            { let java_arguments = (GameProcessor::new(crate::java::lang::JavaSelf::java_self::&lt;dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::canvas::Processor::ProcessorDyn&gt;&gt;),); self.setProcessGameProcessor(java_arguments.0) };
            if match (&amp;self.getMainStateProcessor(), &amp;self.initGameProcessor) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                if match (&amp;self.getGameState(), &amp;({ let java_field = jcall!(self.gameStateFactory).PLAYING_GAME_STATE.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                    { let java_arguments = ({ let java_argument = self.getProcessGameProcessor(); java_argument },); self.setMainStateProcessor(java_arguments.0) };
                }
            }
        } else {
            { let java_arguments = (self.initGameProcessor.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::canvas::Processor::ProcessorDyn&gt;&gt;),); self.setProcessGameProcessor(java_arguments.0) };
        }
    }
    

    pub fn setPlayingGameState(&amp;mut self) {
        { let java_arguments = (self.WAIT.clone(),); self.setWait(java_arguments.0) };
        self.setGameSpecificPaintableP(GDGamePhase1CanvasAnonymous1::new(self as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GDGamePhase1Canvas::GDGamePhase1Canvas&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::paint::Paintable::PaintableDyn&gt;&gt;));
    }
    

    pub fn open(&amp;mut self) {
        self.base.open();
        { let java_arguments = (); crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::open(jcall!(self.specialAnimation)) };
    }
    

    pub fn close(&amp;mut self) {
        self.base.close();
        { let java_arguments = (); crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::close(jcall!(self.specialAnimation)) };
    }
    

    pub fn initSpecialPaint(&amp;mut self) {
        self.base.initSpecialPaint();
        jcall!(GameNotificationEventHandler::getInstance()).enabled = false;
        { let java_arguments = ({ let java_argument = NullInitUpdatePaintable::getInstance(); java_argument },); self.setStartIntermissionPaintable(java_arguments.0) };
    }
    

    // throws Exception
    pub fn mediaInit(&amp;mut self) {
        jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).START.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), String::from("mediaInit"));
        AllBinaryMediaManager::init({ let java_argument = GDGameSoundsFactory::getInstance(); java_argument });
    }
    

    // throws Exception
    pub fn updateTouch(&amp;mut self) {
        let mut gameInfo: Option&lt;Rc&lt;RefCell&lt;GameInfo&gt;&gt;&gt; = jcall!(self.gameLayerManager).getGameInfo();
    }
    

    // throws Exception
    // synchronized
    pub fn initConfigurable(&amp;mut self, mut abeClientInformation: Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut progressCanvas: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::ProgressCanvasDyn&gt;&gt;&gt; = ProgressCanvasFactory::getInstance();
            if jcall!(ChangedGameFeatureListener::getInstance()).isChanged() {
                { let java_arguments = (abeClientInformation.clone(),); self.base.initConfigurable(java_arguments.0) };
                AllBinaryVibration::init();
                { let java_arguments = (self.portion.clone(),); self.base.initConfigurablePortion(java_arguments.0) };
                jcall!(ChangedGameFeatureListener::getInstance()).setChanged(false);
                if !self.isRunning() {
                    return;
                }
            } else {
                jcall!(progressCanvas).addNormalPortion(4, String::from("Skipping Configurable"));
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), String::from("initConfigurable"), crate::java_into_object(e.clone()));
            }
        }
    }
    

    // throws Exception
    pub fn threadInit(&amp;mut self) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut portion: i32 = 60;
            { let java_arguments = (self.abeClientInformation.clone(),); self.base.initApp(java_arguments.0) };
            if !self.isRunning() {
                return;
            }
            if !self.isInitialized() {
                if !self.isRunning() {
                    return;
                }
                let mut progressCanvas: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::ProgressCanvasDyn&gt;&gt;&gt; = ProgressCanvasFactory::getInstance();
                jcall!(progressCanvas).addNormalPortion(self.portion.clone(), String::from("Main Processors"));
                { let java_arguments = (self.WAIT.clone(),); self.setWait(java_arguments.0) };
                self.loadState();
                let mut list: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
                let mut features: Option&lt;Rc&lt;RefCell&lt;Features&gt;&gt;&gt; = Features::getInstance();
                let mut gameFeatureFactory: Option&lt;Rc&lt;RefCell&lt;GameFeatureFactory&gt;&gt;&gt; = GameFeatureFactory::getInstance();
                if jcall!(features).isFeature(({ let java_field = jcall!(gameFeatureFactory).ARTIFICIAL_INTELLEGENCE_PROCESSOR.clone(); java_field }).clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn&gt;&gt;)) {
                    { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer::new()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(list), java_arguments.0) };
                }
                if jcall!(features).isFeature(({ let java_field = jcall!(gameFeatureFactory).GAME_INPUT_LAYER_PROCESSOR.clone(); java_field }).clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn&gt;&gt;)) {
                    { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(OptimizedGameInputLayerProcessorForCollidableLayer::new()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(list), java_arguments.0) };
                }
                if jcall!(features).isFeature(({ let java_field = jcall!(gameFeatureFactory).TICKABLE_LAYER_PROCESSOR.clone(); java_field }).clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn&gt;&gt;)) {
                    { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(OptimizedTickableLayerProcessor::new()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(list), java_arguments.0) };
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                }
                jcall!(self.gameLayerManager).setLayerProcessorList(list.clone());
                jcall!(progressCanvas).addNormalPortion(self.portion.clone(), String::from("Initializing Game"));
            }
            { let java_arguments = ({ let java_argument = jcall!(self.gdGameInputProcessor).getPlayerGameInput(); java_argument },); self.addPlayerGameInput(java_arguments.0) };
            self.buildGame(false);
            jcall!(FullScreenUtil::getInstance()).initOnRun(crate::java::lang::JavaSelf::java_self(crate::java::lang::JavaSelf::java_self_address(&amp;*self)), { let java_argument = self.getCustomCommandListener(); java_argument });
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), String::from("_init"), crate::java_into_object(e.clone()));
            }
        }
    }
    

    // throws Exception
    pub fn buildGame(&amp;mut self, mut isProgress: bool) {
        self.specialAnimation = { let java_value = (GD0SpecialAnimation::GD0SpecialAnimation::getInstance2(crate::java::lang::JavaSelf::java_self::&lt;dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self)), self.gameLayerManager.clone())).clone(); java_value }.map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;);
        self.setPlayingGameState();
        { let java_arguments = ({ let java_argument = jcall!({ let receiver = jcall!(self.gameLayerManager).getGameInfo(); receiver }).getCurrentLevel(); java_argument },); self.loadResources(java_arguments.0) };
        let mut progressCanvas: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::ProgressCanvasDyn&gt;&gt;&gt; = ProgressCanvasFactory::getInstance();
        let mut portion: i32 = 30;
        if isProgress &amp;&amp; self.isMainCanvas() {
            { let java_arguments = (); crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::ProgressCanvasDyn::start(jcall!(progressCanvas)) };
            jcall!(self.getCustomCommandListener()).commandAction(({ let java_field = jcall!(MyCommandsFactory::getInstance()).SET_DISPLAYABLE.clone(); java_field }).clone(), progressCanvas.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;&gt;));
            portion = 4;
        }
        jcall!(PrimaryPlayerQueueFactory::getInstance()).clear();
        jcall!(SecondaryPlayerQueueFactory::getInstance()).clear();
        if !self.isRunning() {
            return;
        }
        jcall!(progressCanvas).addNormalPortion(self.portion.clone(), String::from("Building Game Level"));
        let mut layerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt; = self.getLayerManager();
        jcall!(GDGamePhase1LevelBuilder::new(layerManager.clone())).build();
        jcall!(progressCanvas).addNormalPortion(self.portion.clone(), String::from("Set Background"));
        if !self.isRunning() {
            return;
        }
        jcall!(progressCanvas).addNormalPortion(self.portion.clone(), String::from("Ending Custom Build"));
        if !match (&amp;jcall!({ let receiver = jcall!(self.gameLayerManager).getGameInfo(); receiver }).getGameType(), &amp;({ let java_field = jcall!(GameTypeFactory::getInstance()).BOT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
        }
        { let java_arguments = (self.portion.clone(),); self.base.buildGame(java_arguments.0) };
        jcall!(self.getStartIntermissionInterface()).setEnabled(true);
        jcall!(self.getEndLevelIntermissionInterface()).setEnabled(false);
        { let java_arguments = (({ let java_field = jcall!(self.gameStateFactory).PLAYING_GAME_STATE.clone(); java_field }).clone(),); self.setGameState(java_arguments.0) };
    }
    

    // throws Exception
    pub fn setGameState(&amp;mut self, mut gameState: Option&lt;Rc&lt;RefCell&lt;GameState&gt;&gt;&gt;) {
        { let java_arguments = (gameState.clone(),); self.base.setGameState(java_arguments.0) };
        let mut intermissionFactory: Option&lt;Rc&lt;RefCell&lt;IntermissionFactory&gt;&gt;&gt; = IntermissionFactory::getInstance();
        if match (&amp;self.getGameState(), &amp;({ let java_field = jcall!(self.gameStateFactory).PLAYING_GAME_STATE.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            { let java_arguments = ({ let java_argument = self.getProcessGameProcessor(); java_argument },); self.setMainStateProcessor(java_arguments.0) };
        } else if ({ let java_value = ({ let java_value = match (&amp;self.getGameState(), &amp;({ let java_field = jcall!(intermissionFactory).WAIT_LEVEL_INTERMISSION_GAME_STATE.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false }; java_value }) || match (&amp;self.getGameState(), &amp;({ let java_field = jcall!(intermissionFactory).SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false }; java_value }) || match (&amp;self.getGameState(), &amp;({ let java_field = jcall!(intermissionFactory).SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
        } else {
            { let java_arguments = ({ let java_argument = self.getProcessGameProcessor(); java_argument },); self.setMainStateProcessor(java_arguments.0) };
        }
    }
    

    pub fn draw(&amp;mut self, mut graphics: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;) {
        self.clear(graphics.clone());
        { let java_receiver = self.basicSetColorUtil.clone(); let java_arguments = (graphics.clone(), { let java_argument = { let java_arguments = (); crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn::getForegroundBasicColor(jcall!(self.gameLayerManager)) }; java_argument },); jcall!(java_receiver).setBasicColorP(java_arguments.0, java_arguments.1); };
        jcall!(self.tileLayerPaintable).paint(graphics.clone());
        { let java_arguments = (graphics.clone(), 0, 0,); crate::org::allbinary::layer::LayerManager::LayerManagerDyn::paint(jcall!(self.gameLayerManager), java_arguments.0, java_arguments.1, java_arguments.2) };
        { let painter = (self.nonBotPaintable).clone(); if std::any::Any::type_id(&amp;*jcall!(painter)) == std::any::TypeId::of::&lt;crate::org::allbinary::game::displayable::canvas::GameCanvasNonBotPaintable::GameCanvasNonBotPaintable&gt;() { self.nonBotPaint(graphics.clone()); } else { crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface::paint(&amp;mut *jcall!(painter), graphics.clone()); } };
        crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface::paint(&amp;mut *jcall!(self.gameSpecificPaintable), graphics.clone());
        crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface::paint(&amp;mut *jcall!(self.touchPaintable), graphics.clone());
        jcall!(self.screenCapture).saveFrame();
        crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface::paint(&amp;mut *jcall!(self.getTouchPaintableP()), graphics.clone());
    }
    

    // throws Exception
    pub fn processGame(&amp;mut self) {
        if jcall!(self.playerTimeDelayHelper).isTimeTNT() {
            if jcall!(self.features).isFeature(self.soundGameFeature.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn&gt;&gt;)) {
            }
        }
        self.base.processGame();
        { let java_arguments = (); crate::org::allbinary::graphics::paint::InitUpdatePaintable::InitUpdatePaintableDyn::update(jcall!(self.gamePerformanceInitUpdatePaintable)) };
    }
    

    // throws Exception
    pub fn processPlayingGame(&amp;mut self) {
        { let java_arguments = (); crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStatsDyn::reset(jcall!(self.gdNodeStatsFactory)) };
        jcall!(self.musicManager).process();
        jcall!(self.gdGameInputProcessor).process(self.gameLayerManager.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;), self.specialAnimation.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
        self.base.processPlayingGame();
        jcall!(self.specialAnimation).process();
        jcall!(self.gdNodeStatsFactory).log(self.stringBuilder.clone(), crate::java::lang::JavaSelf::java_box_reference(crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GDGamePhase1Canvas::GDGamePhase1Canvas&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self))));
    }
    

    pub fn nextSong(&amp;mut self, mut nextSongSound: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;&gt;, mut leftVolume: i32, mut rightVolume: i32) {
        jcall!(self.musicManager).nextSong(nextSongSound.clone(), leftVolume.clone(), rightVolume.clone());
    }
    

    // throws Exception
    pub fn endGameThread(&amp;mut self) {
        self.base.endGameThread();
        jcall!(self.musicManager).stop();
    }
    

    pub fn addCommands(&amp;mut self) {
        let mut gdGameCommandFactory: Option&lt;Rc&lt;RefCell&lt;GDGameCommandFactory&gt;&gt;&gt; = GDGameCommandFactory::getInstance();
        let mut gameCommandsFactory: Option&lt;Rc&lt;RefCell&lt;GameCommandsFactory&gt;&gt;&gt; = GameCommandsFactory::getInstance();
        let mut myCommandsFactory: Option&lt;Rc&lt;RefCell&lt;MyCommandsFactory&gt;&gt;&gt; = MyCommandsFactory::getInstance();
        if !match (&amp;DebugFactory::getInstance(), &amp;NoDebug::getInstance()) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            { let java_arguments = (({ let java_field = jcall!(gameCommandsFactory).START_TRACE.clone(); java_field }).clone(),); self.addCommand(java_arguments.0) };
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        }
        { let java_arguments = (({ let java_field = jcall!(gameCommandsFactory).RESTART_COMMAND.clone(); java_field }).clone(),); self.addCommand(java_arguments.0) };
        { let java_arguments = (({ let java_field = jcall!(myCommandsFactory).PAUSE_COMMAND.clone(); java_field }).clone(),); self.addCommand(java_arguments.0) };
        { let java_arguments = (({ let java_field = jcall!(gameCommandsFactory).QUIT_COMMAND.clone(); java_field }).clone(),); self.addCommand(java_arguments.0) };
    }
    

    // throws Exception
    pub fn handleRawKey(&amp;mut self, mut keyCode: i32, mut deviceId: i32, mut repeated: bool) {
    }
    

    pub fn addKeyInputListener(&amp;mut self, mut playerGameInput: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::input::PlayerGameInput::PlayerGameInputDyn&gt;&gt;&gt;) {
        { let java_arguments = (playerGameInput.clone(),); self.base.addKeyInputListener(java_arguments.0) };
        jcall!({ let java_receiver = self.downKeyEventHandler.clone(); let java_arguments = ({ let java_argument = jcall!(playerGameInput).getPlayerInputId(); java_argument },); let java_result = jcall!(java_receiver).getInstanceForPlayer(java_arguments.0); java_result }).addListenerSingleThreaded(playerGameInput.clone().map(|_java_reference| -&gt; Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface&gt;&gt; { let source = Some(_java_reference); crate::java::lang::JavaSelf::java_interface_register(&amp;source); crate::java::lang::JavaSelf::java_interface_cast(&amp;source).expect("ClassCastException: incompatible Java interface") }));
        jcall!({ let java_receiver = self.upKeyEventHandler.clone(); let java_arguments = ({ let java_argument = jcall!(playerGameInput).getPlayerInputId(); java_argument },); let java_result = jcall!(java_receiver).getInstanceForPlayer(java_arguments.0); java_result }).addListenerSingleThreaded(playerGameInput.clone().map(|_java_reference| -&gt; Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface&gt;&gt; { let source = Some(_java_reference); crate::java::lang::JavaSelf::java_interface_register(&amp;source); crate::java::lang::JavaSelf::java_interface_cast(&amp;source).expect("ClassCastException: incompatible Java interface") }));
    }
    

    pub fn removeAllGameKeyInputListenersOnBuild(&amp;mut self) {
    }
    

    pub fn removeKeyInputListener(&amp;mut self, mut playerGameInput: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::input::PlayerGameInput::PlayerGameInputDyn&gt;&gt;&gt;) {
        { let java_arguments = (playerGameInput.clone(),); self.base.removeKeyInputListener(java_arguments.0) };
        { let java_arguments = (playerGameInput.clone().map(|_java_reference| -&gt; Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface&gt;&gt; { let source = Some(_java_reference); crate::java::lang::JavaSelf::java_interface_register(&amp;source); crate::java::lang::JavaSelf::java_interface_cast(&amp;source).expect("ClassCastException: incompatible Java interface") }),); crate::org::allbinary::logic::util::event::handler::BasicEventHandlerInterface::BasicEventHandlerInterface::removeListener(jcall!(self.downKeyEventHandler), java_arguments.0) };
        { let java_arguments = (playerGameInput.clone().map(|_java_reference| -&gt; Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface&gt;&gt; { let source = Some(_java_reference); crate::java::lang::JavaSelf::java_interface_register(&amp;source); crate::java::lang::JavaSelf::java_interface_cast(&amp;source).expect("ClassCastException: incompatible Java interface") }),); crate::org::allbinary::logic::util::event::handler::BasicEventHandlerInterface::BasicEventHandlerInterface::removeListener(jcall!(self.upKeyEventHandler), java_arguments.0) };
    }
    

    pub fn setRunning(&amp;mut self, mut running: bool) {
        { let java_arguments = (running.clone(),); self.base.setRunning(java_arguments.0) };
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut features: Option&lt;Rc&lt;RefCell&lt;Features&gt;&gt;&gt; = Features::getInstance();
            if (({ let java_value = { let java_receiver = features.clone(); let java_arguments = (({ let java_field = jcall!(OpenGLFeatureFactory::getInstance()).OPENGL.clone(); java_field }).clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn&gt;&gt;),); let java_result = jcall!(java_receiver).isDefault(java_arguments.0); java_result }; java_value }) || J2MEUtil::isHTML()) &amp;&amp; !running {
                let mut currentDisplayableFactory: Option&lt;Rc&lt;RefCell&lt;CurrentDisplayableFactory&gt;&gt;&gt; = CurrentDisplayableFactory::getInstance();
                jcall!(currentDisplayableFactory).clearRunnable();
                self.end();
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), self.base.SET_RUNNING.clone(), crate::java_into_object(e.clone()));
            }
        }
    }
    

    pub fn end2(&amp;mut self) {
    }
    

    pub fn end(&amp;mut self) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            self.base.end();
            jcall!(self.musicManager).stop();
            self.cleanupManager();
            { let java_arguments = (); crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::reset(jcall!(self.specialAnimation)) };
            jcall!(GDGameGlobals::GDGameGlobals::getInstance()).reset();
            jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).END.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).END.clone(); java_field }).clone());
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).END.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
            }
        }
    }
    

    // throws Exception
    pub fn threadInitOnReference(mut sharedReceiver: Option&lt;Rc&lt;RefCell&lt;GDGamePhase1Canvas&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut portion: i32 = 60;
            { let canvas = sharedReceiver.as_ref().expect("null game canvas"); let init = crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::initAppOnReferenceFn(unsafe { &amp;*canvas.as_ptr() }); init(canvas.as_ptr() as *const () as usize, ({ let java_field = jcall!(sharedReceiver).abeClientInformation.clone(); java_field }).clone()); };
            if !{ let java_arguments = (); crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn::isRunning(jcall!(sharedReceiver)) } {
                return;
            }
            if !{ let java_arguments = (); crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::isInitialized(jcall!(sharedReceiver)) } {
                if !{ let java_arguments = (); crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn::isRunning(jcall!(sharedReceiver)) } {
                    return;
                }
                let mut progressCanvas: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::ProgressCanvasDyn&gt;&gt;&gt; = ProgressCanvasFactory::getInstance();
                jcall!(progressCanvas).addNormalPortion(({ let java_field = jcall!(sharedReceiver).portion.clone(); java_field }).clone(), String::from("Main Processors"));
                { let java_receiver = sharedReceiver.clone(); let java_arguments = (({ let java_field = jcall!(sharedReceiver).WAIT.clone(); java_field }).clone(),); jcall!(java_receiver).setWait(java_arguments.0); };
                jcall!(sharedReceiver).loadState();
                let mut list: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
                let mut features: Option&lt;Rc&lt;RefCell&lt;Features&gt;&gt;&gt; = Features::getInstance();
                let mut gameFeatureFactory: Option&lt;Rc&lt;RefCell&lt;GameFeatureFactory&gt;&gt;&gt; = GameFeatureFactory::getInstance();
                if jcall!(features).isFeature(({ let java_field = jcall!(gameFeatureFactory).ARTIFICIAL_INTELLEGENCE_PROCESSOR.clone(); java_field }).clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn&gt;&gt;)) {
                    { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer::new()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(list), java_arguments.0) };
                }
                if jcall!(features).isFeature(({ let java_field = jcall!(gameFeatureFactory).GAME_INPUT_LAYER_PROCESSOR.clone(); java_field }).clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn&gt;&gt;)) {
                    { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(OptimizedGameInputLayerProcessorForCollidableLayer::new()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(list), java_arguments.0) };
                }
                if jcall!(features).isFeature(({ let java_field = jcall!(gameFeatureFactory).TICKABLE_LAYER_PROCESSOR.clone(); java_field }).clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn&gt;&gt;)) {
                    { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(OptimizedTickableLayerProcessor::new()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(list), java_arguments.0) };
                }
                jcall!(({ let java_field = jcall!(sharedReceiver).gameLayerManager.clone(); java_field })).setLayerProcessorList(list.clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>                jcall!(progressCanvas).addNormalPortion(({ let java_field = jcall!(sharedReceiver).portion.clone(); java_field }).clone(), String::from("Initializing Game"));
            }
            { let java_receiver = sharedReceiver.clone(); let java_arguments = ({ let java_argument = jcall!(({ let java_field = jcall!(sharedReceiver).gdGameInputProcessor.clone(); java_field })).getPlayerGameInput(); java_argument },); jcall!(java_receiver).addPlayerGameInput(java_arguments.0); };
            jcall!(sharedReceiver).buildGame(false);
            jcall!(FullScreenUtil::getInstance()).initOnRun(sharedReceiver.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn&gt;&gt;), { let java_argument = jcall!(sharedReceiver).getCustomCommandListener(); java_argument });
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(({ let java_field = jcall!(sharedReceiver).logUtil.clone(); java_field })).put(({ let java_field = jcall!(({ let java_field = jcall!(sharedReceiver).commonStrings.clone(); java_field })).EXCEPTION.clone(); java_field }).clone(), crate::java::lang::JavaSelf::java_box_reference(sharedReceiver.clone()), String::from("_init"), crate::java_into_object(e.clone()));
            }
        }
    }
    

    // throws Exception
    pub fn processPlayingGameOnReference(mut sharedReceiver: Option&lt;Rc&lt;RefCell&lt;GDGamePhase1Canvas&gt;&gt;&gt;) {
        { let java_arguments = (); crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStatsDyn::reset(jcall!(({ let java_field = jcall!(sharedReceiver).gdNodeStatsFactory.clone(); java_field }))) };
        jcall!(({ let java_field = jcall!(sharedReceiver).musicManager.clone(); java_field })).process();
        jcall!(({ let java_field = jcall!(sharedReceiver).gdGameInputProcessor.clone(); java_field })).process(({ let java_field = jcall!(sharedReceiver).gameLayerManager.clone(); java_field }).clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;), ({ let java_field = jcall!(sharedReceiver).specialAnimation.clone(); java_field }).clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
        jcall!(sharedReceiver).base.processPlayingGame();
        jcall!(({ let java_field = jcall!(sharedReceiver).specialAnimation.clone(); java_field })).process();
        jcall!(({ let java_field = jcall!(sharedReceiver).gdNodeStatsFactory.clone(); java_field })).log(({ let java_field = jcall!(sharedReceiver).stringBuilder.clone(); java_field }).clone(), crate::java::lang::JavaSelf::java_box_reference(sharedReceiver.clone()));
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::ItemStateListener::ItemStateListener&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::ItemStateListener::ItemStateListener&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::state::GameStateCompositeInterface::GameStateCompositeInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::state::GameStateCompositeInterface::GameStateCompositeInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvasInterface::AllBinaryGameCanvasInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvasInterface::AllBinaryGameCanvasInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface::GameCanvasRunnableInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface::GameCanvasRunnableInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::displayable::canvas::MenuListener::MenuListener&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::displayable::canvas::MenuListener::MenuListener&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::input::GameKeyEventSourceInterface::GameKeyEventSourceInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::input::GameKeyEventSourceInterface::GameKeyEventSourceInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::displayable::DisplayableInterface::DisplayableInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::displayable::DisplayableInterface::DisplayableInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::displayable::command::MyCommandInterface::MyCommandInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::displayable::command::MyCommandInterface::MyCommandInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn PaintableInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn PaintableInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::thread::RunnableInterface::RunnableInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::thread::RunnableInterface::RunnableInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::displayable::event::DisplayChangeEventListener::DisplayChangeEventListener&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::displayable::event::DisplayChangeEventListener::DisplayChangeEventListener&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::Runnable&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::Runnable&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::IntermissionCompositeInterface::IntermissionCompositeInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::IntermissionCompositeInterface::IntermissionCompositeInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::IntermissionEnableListenerInterface::IntermissionEnableListenerInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::IntermissionEnableListenerInterface::IntermissionEnableListenerInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::displayable::canvas::PopupMenuInterface::PopupMenuInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::displayable::canvas::PopupMenuInterface::PopupMenuInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::font::UpdateMyFontInterface::UpdateMyFontInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::font::UpdateMyFontInterface::UpdateMyFontInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDGamePhase1Canvas CombatGameCanvas AllBinaryGameCanvas RunnableCanvas MyCanvas Canvas Displayable ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn&gt;&gt;));
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDGamePhase1Canvas CombatGameCanvas AllBinaryGameCanvas RunnableCanvas MyCanvas Canvas Displayable ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGamePhase1Canvas CombatGameCanvas AllBinaryGameCanvas RunnableCanvas MyCanvas Canvas Displayable ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGamePhase1Canvas CombatGameCanvas AllBinaryGameCanvas RunnableCanvas MyCanvas Canvas Displayable ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGamePhase1Canvas CombatGameCanvas AllBinaryGameCanvas RunnableCanvas MyCanvas Canvas Displayable ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGamePhase1Canvas CombatGameCanvas AllBinaryGameCanvas RunnableCanvas MyCanvas Canvas Displayable ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGamePhase1Canvas CombatGameCanvas AllBinaryGameCanvas RunnableCanvas MyCanvas Canvas Displayable ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: CombatGameCanvas::default_struct(),
            basicColorUtil: None,
            smallBasicColorCacheFactory: None,
            imageCache: None,
            GD_LAYOUT_COLOR: String::new(),
            WAIT: 0,
            portion: 0,
            gdResources: None,
            gdNodeStatsFactory: None,
            stringBuilder: None,
            specialAnimation: None,
            tileLayerPaintable: None,
            gdGameInputProcessor: None,
            downKeyEventHandler: None,
            upKeyEventHandler: None,
            smallIntegerSingletonFactory: None,
            musicManager: None,
            abeClientInformation: None,
            initGameProcessor: None,
            gamePerformanceInitUpdatePaintable: None,
            gyroOrientationSensor: None,
            accelerometerOrientationSensor: None,
            playerTimeDelayHelper: None,
            primaryPlayerQueue: None,
            secondaryPlayerQueue: None,
            features: None,
            soundGameFeature: None,
        }
    }
}
impl std::ops::Deref for GDGamePhase1Canvas {
    type Target = CombatGameCanvas;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDGamePhase1Canvas {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::javax::microedition::lcdui::Canvas::CanvasDyn for GDGamePhase1Canvas {
    fn as_Canvas(&amp;self) -&gt; &amp;crate::javax::microedition::lcdui::Canvas::Canvas { &amp;self.base.base.base.base.base }
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>    fn as_Canvas_mut(&amp;mut self) -&gt; &amp;mut crate::javax::microedition::lcdui::Canvas::Canvas { &amp;mut self.base.base.base.base.base }
}
impl crate::javax::microedition::lcdui::Displayable::DisplayableDyn for GDGamePhase1Canvas {
    fn as_Displayable(&amp;self) -&gt; &amp;crate::javax::microedition::lcdui::Displayable::Displayable { &amp;self.base.base.base.base.base.base }
    fn as_Displayable_mut(&amp;mut self) -&gt; &amp;mut crate::javax::microedition::lcdui::Displayable::Displayable { &amp;mut self.base.base.base.base.base.base }
    fn addCommand(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Command::CommandDyn&gt;&gt;&gt;) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::addCommand(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
    fn removeCommand(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Command::CommandDyn&gt;&gt;&gt;) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::removeCommand(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
    fn getWidth(&amp;mut self) -&gt; i32 { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::getWidth(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self)) }
    fn getHeight(&amp;mut self) -&gt; i32 { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::getHeight(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self)) }
    fn getTitle(&amp;mut self) -&gt; String { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getTitle(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn setCommandListener(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::CommandListener::CommandListener&gt;&gt;&gt;) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::setCommandListener(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
    fn hideNotify(&amp;mut self) { crate::javax::microedition::lcdui::Canvas::Canvas::hideNotify(crate::javax::microedition::lcdui::Canvas::CanvasDyn::as_Canvas_mut(self)) }
    fn keyPressed(&amp;mut self, p1: i32) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::keyPressed(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn keyRepeated(&amp;mut self, p1: i32) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::keyRepeated(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn keyReleased(&amp;mut self, p1: i32) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::keyReleased(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn pointerPressed(&amp;mut self, p1: i32, p2: i32) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::pointerPressed(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1, p2) }
    fn pointerReleased(&amp;mut self, p1: i32, p2: i32) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::pointerReleased(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1, p2) }
    fn pointerDragged(&amp;mut self, p1: i32, p2: i32) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::pointerDragged(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1, p2) }
    fn paintThreed(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::paintThreed(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn paint(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::paint(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn repaint(&amp;mut self) { crate::javax::microedition::lcdui::Canvas::Canvas::repaint(crate::javax::microedition::lcdui::Canvas::CanvasDyn::as_Canvas_mut(self)) }
    fn repaint4(&amp;mut self, p1: i32, p2: i32, p3: i32, p4: i32) { crate::javax::microedition::lcdui::Canvas::Canvas::repaint4(crate::javax::microedition::lcdui::Canvas::CanvasDyn::as_Canvas_mut(self), p1, p2, p3, p4) }
    fn sizeChanged2(&amp;mut self, p1: i32, p2: i32) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::sizeChanged2(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1, p2) }
    fn showNotify(&amp;mut self) { crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvas::showNotify(crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn::as_RunnableCanvas_mut(self)) }
    fn setFullScreenMode(&amp;mut self, p1: bool) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::setFullScreenMode(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
    fn getTypeAsInt(&amp;mut self) -&gt; i32 { crate::javax::microedition::lcdui::Canvas::Canvas::getTypeAsInt(crate::javax::microedition::lcdui::Canvas::CanvasDyn::as_Canvas_mut(self)) }
}
impl crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvasDyn for GDGamePhase1Canvas {
    fn as_CombatGameCanvas(&amp;self) -&gt; &amp;crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvas { &amp;self.base }
    fn as_CombatGameCanvas_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvas { &amp;mut self.base }
}
impl crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn for GDGamePhase1Canvas {
    fn as_AllBinaryGameCanvas(&amp;self) -&gt; &amp;crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas { &amp;self.base.base }
    fn as_AllBinaryGameCanvas_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas { &amp;mut self.base.base }
    fn getInGameMenuBehavior(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::displayable::canvas::BaseMenuBehavior::BaseMenuBehaviorDyn&gt;&gt;&gt; { Self::getInGameMenuBehavior(self) }
    fn open(&amp;mut self) { Self::open(self) }
    fn close(&amp;mut self) { Self::close(self) }
    fn setProcessGameProcessorInit(&amp;mut self) { Self::setProcessGameProcessorInit(self) }
    fn initSpecialPaint(&amp;mut self) { Self::initSpecialPaint(self) }
    fn mediaInit(&amp;mut self) { Self::mediaInit(self) }
    fn initConfigurable(&amp;mut self, mut abeClientInformation: Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;) { Self::initConfigurable(self, abeClientInformation) }
    fn initAppOnReferenceFn(&amp;self) -&gt; fn(address: usize, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::system::security::licensing::AbeClientInformationInterface::AbeClientInformationInterface&gt;&gt;&gt;) -&gt; () { |address, p1| crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvas::initAppOnReference(crate::java::lang::JavaSelf::java_self::&lt;dyn crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvasDyn&gt;(address), p1) }
    fn initApp(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::system::security::licensing::AbeClientInformationInterface::AbeClientInformationInterface&gt;&gt;&gt;) { crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvas::initApp(crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvasDyn::as_CombatGameCanvas_mut(self), p1) }
    fn updateTouch(&amp;mut self) { Self::updateTouch(self) }
    fn addCommands(&amp;mut self) { Self::addCommands(self) }
    fn setGameState(&amp;mut self, mut gameState: Option&lt;Rc&lt;RefCell&lt;GameState&gt;&gt;&gt;) { Self::setGameState(self, gameState) }
    fn removeAllGameKeyInputListenersOnBuild(&amp;mut self) { Self::removeAllGameKeyInputListenersOnBuild(self) }
    fn removeKeyInputListener(&amp;mut self, mut playerGameInput: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::input::PlayerGameInput::PlayerGameInputDyn&gt;&gt;&gt;) { Self::removeKeyInputListener(self, playerGameInput) }
    fn cleanupGame(&amp;mut self) { crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvas::cleanupGame(crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvasDyn::as_CombatGameCanvas_mut(self)) }
    fn addKeyInputListener(&amp;mut self, mut playerGameInput: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::input::PlayerGameInput::PlayerGameInputDyn&gt;&gt;&gt;) { Self::addKeyInputListener(self, playerGameInput) }
    fn handleRawKey(&amp;mut self, mut keyCode: i32, mut deviceId: i32, mut repeated: bool) { Self::handleRawKey(self, keyCode, deviceId, repeated) }
    fn processPlayingGameOnReferenceFn(&amp;self) -&gt; fn(address: usize) -&gt; () { |address| crate::org::allbinary::game::canvas::GDGamePhase1Canvas::GDGamePhase1Canvas::processPlayingGameOnReference(crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GDGamePhase1Canvas::GDGamePhase1Canvas&gt;(address)) }
    fn processPlayingGame(&amp;mut self) { Self::processPlayingGame(self) }
    fn threadInitOnReferenceFn(&amp;self) -&gt; fn(address: usize) -&gt; () { |address| crate::org::allbinary::game::canvas::GDGamePhase1Canvas::GDGamePhase1Canvas::threadInitOnReference(crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GDGamePhase1Canvas::GDGamePhase1Canvas&gt;(address)) }
    fn threadInit(&amp;mut self) { Self::threadInit(self) }
    fn processGame(&amp;mut self) { Self::processGame(self) }
    fn end(&amp;mut self) { Self::end(self) }
    fn endGameThread(&amp;mut self) { Self::endGameThread(self) }
}
impl crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn for GDGamePhase1Canvas {
    fn as_MyCanvas(&amp;self) -&gt; &amp;crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas { &amp;self.base.base.base.base }
    fn as_MyCanvas_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas { &amp;mut self.base.base.base.base }
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>    fn isPaused(&amp;mut self) -&gt; bool { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::isPaused(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn pause(&amp;mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::pause(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn unPause(&amp;mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::unPause(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn draw(&amp;mut self, mut graphics: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;) { Self::draw(self, graphics) }
    fn keyPressedByDevice(&amp;mut self, p1: i32, p2: i32) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::keyPressedByDevice(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1, p2) }
    fn keyRepeatedByDevice(&amp;mut self, p1: i32, p2: i32) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::keyRepeatedByDevice(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1, p2) }
    fn keyReleasedByDevice(&amp;mut self, p1: i32, p2: i32) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::keyReleasedByDevice(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1, p2) }
    fn nextSong(&amp;mut self, mut nextSongSound: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;&gt;, mut leftVolume: i32, mut rightVolume: i32) { Self::nextSong(self, nextSongSound, leftVolume, rightVolume) }
}
impl crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn for GDGamePhase1Canvas {
    fn as_RunnableCanvas(&amp;self) -&gt; &amp;crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvas { &amp;self.base.base.base }
    fn as_RunnableCanvas_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvas { &amp;mut self.base.base.base }
    fn initCommands(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::CommandListener::CommandListener&gt;&gt;&gt;) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::initCommands(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn setRunning(&amp;mut self, mut running: bool) { Self::setRunning(self, running) }
    fn setCurrentThread(&amp;mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::setCurrentThread(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn processSleep(&amp;mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::processSleep(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn isPausable(&amp;mut self) -&gt; bool { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::isPausable(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn isSingleThread(&amp;mut self) -&gt; bool { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::isSingleThread(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn run(&amp;mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::run(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn end2(&amp;mut self) { Self::end2(self) }
    fn getType(&amp;mut self) -&gt; i32 { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getType(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
}
impl crate::org::allbinary::game::IntermissionCompositeInterface::IntermissionCompositeInterface for GDGamePhase1Canvas {
    fn getStartIntermissionInterface(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::IntermissionInterface::IntermissionInterface&gt;&gt;&gt; { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getStartIntermissionInterface(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn getEndLevelIntermissionInterface(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::IntermissionInterface::IntermissionInterface&gt;&gt;&gt; { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getEndLevelIntermissionInterface(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
}
impl crate::org::allbinary::game::IntermissionEnableListenerInterface::IntermissionEnableListenerInterface for GDGamePhase1Canvas {
    fn notifyIntermission(&amp;mut self, p1: bool) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::notifyIntermission(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
}
impl crate::org::allbinary::game::displayable::canvas::PopupMenuInterface::PopupMenuInterface for GDGamePhase1Canvas {
    fn popupMenu(&amp;mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::popupMenu(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn closeMenu(&amp;mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::closeMenu(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn toggleMenu(&amp;mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::toggleMenu(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
}
impl crate::org::allbinary::graphics::font::UpdateMyFontInterface::UpdateMyFontInterface for GDGamePhase1Canvas {
    fn updateMeasurement(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::updateMeasurement(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
}


pub struct GDGamePhase1CanvasAnonymous1 {
    pub base: Paintable,
    pub specialAnimation: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;&gt;,
    pub jouter: *mut GDGamePhase1Canvas,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GDGamePhase1Canvas&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDGamePhase1CanvasAnonymous1
impl crate::java::lang::JavaCycles::JavaTrace for GDGamePhase1CanvasAnonymous1 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.specialAnimation, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.specialAnimation);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GDGamePhase1CanvasAnonymous1 {

    pub fn new_struct(jouter: *mut GDGamePhase1Canvas, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GDGamePhase1Canvas&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: Paintable::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            specialAnimation: None,
        };
        this.specialAnimation = GD0SpecialAnimation::GD0SpecialAnimation::getInstance().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;);
        this
    }

    pub fn new(jouter: *mut GDGamePhase1Canvas, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GDGamePhase1Canvas&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone())))))
    }
        

        pub fn paint(&amp;mut self, mut graphics: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;) {
            { let java_arguments = (graphics.clone(), 0, 0,); crate::org::allbinary::animation::Animation::AnimationDyn::paintXY(jcall!(self.specialAnimation), java_arguments.0, java_arguments.1, java_arguments.2) };
        }
        

        pub fn paintThreed(&amp;mut self, mut graphics: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;) {
            { let java_arguments = (graphics.clone(), 0, 0, 0,); crate::org::allbinary::animation::Animation::AnimationDyn::paintThreedXYZ(jcall!(self.specialAnimation), java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) };
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDGamePhase1CanvasAnonymous1 Paintable ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::paint::Paintable::PaintableDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::paint::Paintable::PaintableDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDGamePhase1CanvasAnonymous1 Paintable ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::paint::Paintable::PaintableDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::paint::Paintable::PaintableDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for GDGamePhase1CanvasAnonymous1 {
    type Target = Paintable;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDGamePhase1CanvasAnonymous1 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::graphics::paint::Paintable::PaintableDyn for GDGamePhase1CanvasAnonymous1 {
    fn as_Paintable(&amp;self) -&gt; &amp;crate::org::allbinary::graphics::paint::Paintable::Paintable { &amp;self.base }
    fn as_Paintable_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::graphics::paint::Paintable::Paintable { &amp;mut self.base }
}
impl crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface for GDGamePhase1CanvasAnonymous1 {
    fn paint(&amp;mut self, mut graphics: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;) { Self::paint(self, graphics) }
    fn paintThreed(&amp;mut self, mut graphics: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;) { Self::paintThreed(self, graphics) }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
//
// By agreeing to this license you and any business entity you represent are
// legally bound to the AllBinary Open License Version 1 legal agreement.
//
// You may obtain the AllBinary Open License Version 1 legal agreement from
// AllBinary or the root directory of AllBinary's AllBinary Platform repository.
//
// Created By: Travis Berthelot
// 
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::CommandListener::CommandListener;
use crate::javax::microedition::lcdui::Font::Font;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::allbinary::J2MEUtil::J2MEUtil;
use crate::org::allbinary::game::init::GDGameStaticInitializerFactory::GDGameStaticInitializerFactory;
use crate::org::allbinary::game::level::GDGameTitleLevelBuilder::GDGameTitleLevelBuilder;
use crate::org::allbinary::input::accelerometer::AccelerometerSensorFactory::AccelerometerSensorFactory;
use crate::org::allbinary::input::gyro::AllBinaryOrientationSensor::AllBinaryOrientationSensor;
use crate::org::allbinary::input::gyro::GyroSensorFactory::GyroSensorFactory;
use crate::org::allbinary::media::audio::GDGameSoundsFactory::GDGameSoundsFactory;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::ai::OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer::OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::GameInfo::GameInfo;
use crate::org::allbinary::game::GameTypeFactory::GameTypeFactory;
use crate::org::allbinary::game::IntermissionFactory::IntermissionFactory;
use crate::org::allbinary::canvas::FullScreenUtil::FullScreenUtil;
use crate::org::allbinary::debug::DebugFactory::DebugFactory;
use crate::org::allbinary::debug::NoDebug::NoDebug;
use crate::org::allbinary::game::GDGameCommandFactory::GDGameCommandFactory;
use crate::org::allbinary::game::collision::OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer::OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer;
use crate::org::allbinary::game::configuration::GameSpeed::GameSpeed;
use crate::org::allbinary::game::configuration::event::ChangedGameFeatureListener::ChangedGameFeatureListener;
use crate::org::allbinary::game::configuration::feature::Features::Features;
use crate::org::allbinary::game::configuration::feature::GameFeature::GameFeature;
use crate::org::allbinary::game::configuration::feature::GameFeatureFactory::GameFeatureFactory;
use crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas;
use crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvas;
use crate::org::allbinary::game::commands::GameCommandsFactory::GameCommandsFactory;
use crate::org::allbinary::game::displayable::canvas::BaseMenuBehavior::BaseMenuBehavior;
use crate::org::allbinary::game::displayable::canvas::GamePerformanceInitUpdatePaintable::GamePerformanceInitUpdatePaintable;
use crate::org::allbinary::game::displayable::canvas::StartIntermissionPaintable::StartIntermissionPaintable;
use crate::org::allbinary::game::identification::GroupFactory::GroupFactory;
use crate::org::allbinary::game::input::PlayerGameInput::PlayerGameInput;
use crate::org::allbinary::game::input::event::DownKeyEventHandler::DownKeyEventHandler;
use crate::org::allbinary::game::input::event::UpKeyEventHandler::UpKeyEventHandler;
use crate::org::allbinary::game::input::OptimizedGameInputLayerProcessorForCollidableLayer::OptimizedGameInputLayerProcessorForCollidableLayer;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::PaintableLayerComposite::PaintableLayerComposite;
use crate::org::allbinary::game::layer::PlayerGameInputGameLayer::PlayerGameInputGameLayer;
use crate::org::allbinary::game::layer::identification::GroupLayerManagerListener::GroupLayerManagerListener;
use crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStats;
use crate::org::allbinary::game::layout::GDNodeStatsFactory::GDNodeStatsFactory;
use crate::org::allbinary::game::map::GDGeographicMap::GDGeographicMap;
use crate::org::allbinary::game::gd::resource::GDResources::GDResources;
use crate::org::allbinary::game::gd::resource::GDLazyResources::GDLazyResources;
use crate::org::allbinary::game::score::BasicHighScoresFactory::BasicHighScoresFactory;
use crate::org::allbinary::game::score::NoHighScoresFactory::NoHighScoresFactory;
use crate::org::allbinary::game::state::GameState::GameState;
use crate::org::allbinary::game::tick::OptimizedTickableLayerProcessor::OptimizedTickableLayerProcessor;
use crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::ProgressCanvas;
use crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory::ProgressCanvasFactory;
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::org::allbinary::graphics::color::BasicColorFactory::BasicColorFactory;
use crate::org::allbinary::graphics::color::SmallBasicColorCacheFactory::SmallBasicColorCacheFactory;
use crate::org::allbinary::graphics::color::BasicColorUtil::BasicColorUtil;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::graphics::displayable::command::MyCommandsFactory::MyCommandsFactory;
use crate::org::allbinary::media::audio::music::MusicManagerFactory::MusicManagerFactory;
use crate::org::allbinary::game::layer::hud::event::GameNotificationEventHandler::GameNotificationEventHandler;
use crate::org::allbinary::graphics::opengles::CurrentDisplayableFactory::CurrentDisplayableFactory;
use crate::org::allbinary::graphics::opengles::OpenGLFeatureFactory::OpenGLFeatureFactory;
use crate::org::allbinary::graphics::paint::NullPaintable::NullPaintable;
use crate::org::allbinary::graphics::paint::InitUpdatePaintable::InitUpdatePaintable;
use crate::org::allbinary::graphics::paint::NullInitUpdatePaintable::NullInitUpdatePaintable;
use crate::org::allbinary::graphics::paint::Paintable::Paintable;
use crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface;
use crate::org::allbinary::image::ImageCache::ImageCache;
use crate::org::allbinary::image::ImageCacheFactory::ImageCacheFactory;
use crate::org::allbinary::layer::event::LayerManagerEventHandler::LayerManagerEventHandler;
use crate::org::allbinary::logic::math::SmallIntegerSingletonFactory::SmallIntegerSingletonFactory;
use crate::org::allbinary::media::AllBinaryVibration::AllBinaryVibration;
use crate::org::allbinary::media::audio::AllBinaryMediaManager::AllBinaryMediaManager;
use crate::org::allbinary::game::displayable::canvas::GameProcessor::GameProcessor;
use crate::org::allbinary::game::displayable::canvas::InitGameProcessor::InitGameProcessor;
use crate::org::allbinary::game::canvas::GD1LayoutUtil::GD1LayoutUtil;
use crate::org::allbinary::media::audio::GD1GameMusicFactory::GD1GameMusicFactory;
use crate::org::allbinary::media::audio::PlayerQueue::PlayerQueue;
use crate::org::allbinary::media::audio::PrimaryPlayerQueueFactory::PrimaryPlayerQueueFactory;
use crate::org::allbinary::media::audio::SecondaryPlayerQueueFactory::SecondaryPlayerQueueFactory;
use crate::org::allbinary::media::audio::Sound::Sound;
use crate::org::allbinary::media::audio::music::MusicManager::MusicManager;
use crate::org::allbinary::media::graphics::geography::map::BasicGeographicMap::BasicGeographicMap;
use crate::org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil::BasicGeographicMapUtil;
use crate::org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface::GeographicMapCompositeInterface;
use crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelper;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::system::security::licensing::AbeClientInformationInterface::AbeClientInformationInterface;
use crate::java::lang::Exception::*;
use super::GDGameInputProcessor::GDGameInputProcessor;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDGameTitleCanvas {
    pub base: CombatGameCanvas,
    pub basicColorUtil: Option&lt;Rc&lt;RefCell&lt;BasicColorUtil&gt;&gt;&gt;,
    pub smallBasicColorCacheFactory: Option&lt;Rc&lt;RefCell&lt;SmallBasicColorCacheFactory&gt;&gt;&gt;,
    pub imageCache: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn&gt;&gt;&gt;,
    pub GD_LAYOUT_COLOR: String,
    pub WAIT: i32,
    pub portion: i32,
    pub gdResources: Option&lt;Rc&lt;RefCell&lt;GDResources&gt;&gt;&gt;,
    pub gdNodeStatsFactory: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStatsDyn&gt;&gt;&gt;,
    pub stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt;,
    pub specialAnimation: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;&gt;,
    pub tileLayerPaintable: Option&lt;Rc&lt;RefCell&lt;dyn PaintableInterface&gt;&gt;&gt;,
    pub gdGameInputProcessor: Option&lt;Rc&lt;RefCell&lt;GDGameInputProcessor&gt;&gt;&gt;,
    pub downKeyEventHandler: Option&lt;Rc&lt;RefCell&lt;DownKeyEventHandler&gt;&gt;&gt;,
    pub upKeyEventHandler: Option&lt;Rc&lt;RefCell&lt;UpKeyEventHandler&gt;&gt;&gt;,
    pub smallIntegerSingletonFactory: Option&lt;Rc&lt;RefCell&lt;SmallIntegerSingletonFactory&gt;&gt;&gt;,
    pub musicManager: Option&lt;Rc&lt;RefCell&lt;MusicManager&gt;&gt;&gt;,
    pub abeClientInformation: Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;,
    pub initGameProcessor: Option&lt;Rc&lt;RefCell&lt;InitGameProcessor&gt;&gt;&gt;,
    pub gamePerformanceInitUpdatePaintable: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::paint::InitUpdatePaintable::InitUpdatePaintableDyn&gt;&gt;&gt;,
    pub gyroOrientationSensor: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::input::gyro::AllBinaryOrientationSensor::AllBinaryOrientationSensorDyn&gt;&gt;&gt;,
    pub accelerometerOrientationSensor: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::input::gyro::AllBinaryOrientationSensor::AllBinaryOrientationSensorDyn&gt;&gt;&gt;,
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>    pub playerTimeDelayHelper: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelperDyn&gt;&gt;&gt;,
    pub primaryPlayerQueue: Option&lt;Rc&lt;RefCell&lt;PlayerQueue&gt;&gt;&gt;,
    pub secondaryPlayerQueue: Option&lt;Rc&lt;RefCell&lt;PlayerQueue&gt;&gt;&gt;,
    pub features: Option&lt;Rc&lt;RefCell&lt;Features&gt;&gt;&gt;,
    pub soundGameFeature: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::configuration::feature::GameFeature::GameFeatureDyn&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDGameTitleCanvas
impl crate::java::lang::JavaCycles::JavaTrace for GDGameTitleCanvas {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.basicColorUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.smallBasicColorCacheFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.imageCache, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdResources, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdNodeStatsFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.stringBuilder, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.specialAnimation, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.tileLayerPaintable, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gdGameInputProcessor, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.downKeyEventHandler, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.upKeyEventHandler, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.smallIntegerSingletonFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.musicManager, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.abeClientInformation, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.initGameProcessor, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gamePerformanceInitUpdatePaintable, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.gyroOrientationSensor, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.accelerometerOrientationSensor, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.playerTimeDelayHelper, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.primaryPlayerQueue, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.secondaryPlayerQueue, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.features, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.soundGameFeature, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.basicColorUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.smallBasicColorCacheFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.imageCache);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdResources);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdNodeStatsFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.stringBuilder);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.specialAnimation);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.tileLayerPaintable);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gdGameInputProcessor);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.downKeyEventHandler);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.upKeyEventHandler);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.smallIntegerSingletonFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.musicManager);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.abeClientInformation);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.initGameProcessor);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gamePerformanceInitUpdatePaintable);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.gyroOrientationSensor);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.accelerometerOrientationSensor);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.playerTimeDelayHelper);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.primaryPlayerQueue);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.secondaryPlayerQueue);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.features);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.soundGameFeature);
    }
}

impl crate::javax::microedition::lcdui::ItemStateListener::ItemStateListener for GDGameTitleCanvas {
    fn itemStateChanged(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Item::ItemDyn&gt;&gt;&gt;) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::itemStateChanged(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
}
impl crate::org::allbinary::game::state::GameStateCompositeInterface::GameStateCompositeInterface for GDGameTitleCanvas {
    fn setGameState(&amp;mut self, mut gameState: Option&lt;Rc&lt;RefCell&lt;GameState&gt;&gt;&gt;) { Self::setGameState(self, gameState) }
    fn getGameState(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::game::state::GameState::GameState&gt;&gt;&gt; { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getGameState(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
}
impl crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvasInterface::AllBinaryGameCanvasInterface for GDGameTitleCanvas {
    fn getLayerManager(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt; { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getLayerManager(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
}
impl crate::org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface::GameCanvasRunnableInterface for GDGameTitleCanvas {
    fn getTitle(&amp;mut self) -&gt; String { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getTitle(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn isInitialized(&amp;mut self) -&gt; bool { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::isInitialized(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn isPaused(&amp;mut self) -&gt; bool { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::isPaused(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn unPause(&amp;mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::unPause(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn pause(&amp;mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::pause(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn isHighScoreSubmitted(&amp;mut self) -&gt; bool { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::isHighScoreSubmitted(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn setHighScoreSubmitted(&amp;mut self, p1: bool) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::setHighScoreSubmitted(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn processGameOver(&amp;mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::processGameOver(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn isGameOver(&amp;mut self) -&gt; bool { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::isGameOver(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn initCommands(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::CommandListener::CommandListener&gt;&gt;&gt;) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::initCommands(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn getCurrentStateHashtable(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::util::ABHashtable::ABHashtable&lt;crate::JavaObject, crate::JavaObject&gt;&gt;&gt;&gt; { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getCurrentStateHashtable(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>    fn getLoadStateHashtable(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::util::ABHashtable::ABHashtable&lt;crate::JavaObject, crate::JavaObject&gt;&gt;&gt;&gt; { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getLoadStateHashtable(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn setLoadStateHashtable(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::util::ABHashtable::ABHashtable&lt;crate::JavaObject, crate::JavaObject&gt;&gt;&gt;&gt;) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::setLoadStateHashtable(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn getType(&amp;mut self) -&gt; i32 { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getType(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
}
impl crate::org::allbinary::game::displayable::canvas::MenuListener::MenuListener for GDGameTitleCanvas {
    fn open(&amp;mut self) { Self::open(self) }
    fn close(&amp;mut self) { Self::close(self) }
}
impl crate::org::allbinary::game::input::GameKeyEventSourceInterface::GameKeyEventSourceInterface for GDGameTitleCanvas {
    fn getSourceId(&amp;mut self) -&gt; i32 { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getSourceId(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
}
impl crate::org::allbinary::graphics::displayable::DisplayableInterface::DisplayableInterface for GDGameTitleCanvas {
    fn addCommand(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Command::CommandDyn&gt;&gt;&gt;) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::addCommand(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
    fn getHeight(&amp;mut self) -&gt; i32 { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::getHeight(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self)) }
    fn getWidth(&amp;mut self) -&gt; i32 { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::getWidth(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self)) }
    fn removeCommand(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Command::CommandDyn&gt;&gt;&gt;) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::removeCommand(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
    fn setCommandListener(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::CommandListener::CommandListener&gt;&gt;&gt;) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::setCommandListener(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
}
impl crate::org::allbinary::graphics::displayable::command::MyCommandInterface::MyCommandInterface for GDGameTitleCanvas {
    fn addCommand(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Command::CommandDyn&gt;&gt;&gt;) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::addCommand(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
    fn removeAllCommands(&amp;mut self) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::removeAllCommands(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self)) }
}
impl PaintableInterface for GDGameTitleCanvas {
    fn paint(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::paint(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn paintThreed(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::paintThreed(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
}
impl crate::org::allbinary::thread::RunnableInterface::RunnableInterface for GDGameTitleCanvas {
    fn isRunning(&amp;mut self) -&gt; bool { crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvas::isRunning(crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn::as_RunnableCanvas_mut(self)) }
    fn setRunning(&amp;mut self, mut running: bool) { Self::setRunning(self, running) }
    fn setThread(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;crate::java::lang::Thread::Thread&gt;&gt;&gt;) { crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvas::setThread(crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn::as_RunnableCanvas_mut(self), p1) }
}
impl crate::org::allbinary::graphics::displayable::event::DisplayChangeEventListener::DisplayChangeEventListener for GDGameTitleCanvas {
    fn onDisplayChangeEvent(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::graphics::displayable::event::DisplayChangeEvent::DisplayChangeEvent&gt;&gt;&gt;) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::onDisplayChangeEvent(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
}
impl crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface for GDGameTitleCanvas {
    fn onEvent(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObjectDyn&gt;&gt;&gt;) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::onEvent(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
}
impl crate::Runnable for GDGameTitleCanvas {
    fn run(&amp;mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::run(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
}

impl GDGameTitleCanvas {
    

    pub fn new_struct(mut abeClientInformation: Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;, mut commandListener: Option&lt;Rc&lt;RefCell&lt;dyn CommandListener&gt;&gt;&gt;, mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt;) -&gt; Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct(abeClientInformation, commandListener, allBinaryGameLayerManager);
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&amp;mut self, mut abeClientInformation: Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;, mut commandListener: Option&lt;Rc&lt;RefCell&lt;dyn CommandListener&gt;&gt;&gt;, mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt;) {
        let this: &amp;mut Self = self;
    this.base.init_struct(commandListener.clone(), allBinaryGameLayerManager.clone(), { let java_argument = NoHighScoresFactory::getInstance().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::score::HighScoresFactoryInterface::HighScoresFactoryInterface&gt;&gt;); java_argument }, GDGameStaticInitializerFactory::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::init::BasicBuildGameInitializerFactory::BasicBuildGameInitializerFactoryDyn&gt;&gt;), false);
        this.basicColorUtil = BasicColorUtil::getInstance();
        this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory::getInstance();
        this.imageCache = ImageCacheFactory::getInstance();
        this.GD_LAYOUT_COLOR = String::from("GDLayout2Color");
        this.WAIT = jcall!(GameSpeed::getInstance()).getDelay();
        this.portion = 4;
        this.gdResources = GDResources::getInstance();
        this.gdNodeStatsFactory = GDNodeStatsFactory::getInstance();
        this.stringBuilder = StringMaker::new();
        this.specialAnimation = SpecialAnimation::getInstance();
        this.tileLayerPaintable = NullPaintable::getInstance().map(|reference| reference as Rc&lt;RefCell&lt;dyn PaintableInterface&gt;&gt;);
        this.gdGameInputProcessor = GDGameInputProcessor::new();
        this.downKeyEventHandler = DownKeyEventHandler::getInstance();
        this.upKeyEventHandler = UpKeyEventHandler::getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
        this.initGameProcessor = InitGameProcessor::new(crate::java::lang::JavaSelf::java_self::&lt;dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this)));
        this.gamePerformanceInitUpdatePaintable = GamePerformanceInitUpdatePaintable::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::paint::InitUpdatePaintable::InitUpdatePaintableDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::paint::InitUpdatePaintable::InitUpdatePaintableDyn&gt;&gt;);
        this.gyroOrientationSensor = GyroSensorFactory::getInstance();
        this.accelerometerOrientationSensor = AccelerometerSensorFactory::getInstance();
        this.playerTimeDelayHelper = TimeDelayHelper::new(2000).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelperDyn&gt;&gt;);
        this.primaryPlayerQueue = PrimaryPlayerQueueFactory::getInstance();
        this.secondaryPlayerQueue = SecondaryPlayerQueueFactory::getInstance();
        this.features = Features::getInstance();
        this.soundGameFeature = ({ let java_field = jcall!(GameFeatureFactory::getInstance()).SOUND.clone(); java_field }).clone();
        // super(...) is in the struct literal above
        jcall!(this.imageCache).initProgress();
        let mut resourceStringArray: Vec&lt;String&gt; = ({ let java_field = jcall!(this.gdResources).resourceStringArray.clone(); java_field }).clone();
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>        jcall!(this.gdResources).currentLayoutRequiredTotal = (resourceStringArray.len() as i32).clone();
        this.abeClientInformation = abeClientInformation.clone();
        this.musicManager = { let java_value = (MusicManagerFactory::createMusicManager(({ let java_field = jcall!(GD1GameMusicFactory::getInstance()).soundList.clone(); java_field }).clone())).clone(); java_value };
        this.cleanupGame();
        jcall!(LayerManagerEventHandler::getInstance()).addListener({ let java_argument = GroupLayerManagerListener::getInstance().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::event::LayerManagerEventListener::LayerManagerEventListenerDyn&gt;&gt;); java_argument });
        let mut backgroundBasicColor: Option&lt;Rc&lt;RefCell&lt;BasicColor&gt;&gt;&gt; = { let java_receiver = this.smallBasicColorCacheFactory.clone(); let java_arguments = ({ let java_argument = jcall!(this.basicColorUtil).getARGB(255, 209, 209, 209); java_argument },); let java_result = jcall!(java_receiver).getAndOrCreate(java_arguments.0); java_result };
        let mut foregroundBasicColor: Option&lt;Rc&lt;RefCell&lt;BasicColor&gt;&gt;&gt; = { let java_receiver = this.smallBasicColorCacheFactory.clone(); let java_arguments = ({ let java_argument = jcall!(this.basicColorUtil).getARGB(255, 255 - ((({ let java_field = jcall!(backgroundBasicColor).red.clone(); java_field })) as i32), 255 - ((({ let java_field = jcall!(backgroundBasicColor).green.clone(); java_field })) as i32), 255 - ((({ let java_field = jcall!(backgroundBasicColor).blue.clone(); java_field })) as i32)); java_argument },); let java_result = jcall!(java_receiver).getAndOrCreate(java_arguments.0); java_result };
        jcall!(this.gameLayerManager).setBackgroundBasicColor(backgroundBasicColor.clone());
        jcall!(this.gameLayerManager).setForegroundBasicColor(foregroundBasicColor.clone());
    }

    pub fn new(mut abeClientInformation: Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;, mut commandListener: Option&lt;Rc&lt;RefCell&lt;dyn CommandListener&gt;&gt;&gt;, mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
        unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(abeClientInformation, commandListener, allBinaryGameLayerManager);
        this
    }
    

    pub fn getInGameMenuBehavior(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::displayable::canvas::BaseMenuBehavior::BaseMenuBehaviorDyn&gt;&gt;&gt; {
        return BaseMenuBehavior::getInstance();
    }
    

    pub fn setProcessGameProcessorInit(&amp;mut self) {
        if jcall!(ProgressCanvasFactory::getInstance()).isInGame() {
            { let java_arguments = (GameProcessor::new(crate::java::lang::JavaSelf::java_self::&lt;dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::canvas::Processor::ProcessorDyn&gt;&gt;),); self.setProcessGameProcessor(java_arguments.0) };
            if match (&amp;self.getMainStateProcessor(), &amp;self.initGameProcessor) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                if match (&amp;self.getGameState(), &amp;({ let java_field = jcall!(self.gameStateFactory).PLAYING_GAME_STATE.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                    { let java_arguments = ({ let java_argument = self.getProcessGameProcessor(); java_argument },); self.setMainStateProcessor(java_arguments.0) };
                }
            }
        } else {
            { let java_arguments = (self.initGameProcessor.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::canvas::Processor::ProcessorDyn&gt;&gt;),); self.setProcessGameProcessor(java_arguments.0) };
        }
    }
    

    pub fn setPlayingGameState(&amp;mut self) {
        { let java_arguments = (self.WAIT.clone(),); self.setWait(java_arguments.0) };
        self.setGameSpecificPaintableP(GDGameTitleCanvasAnonymous1::new(self as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GDGameTitleCanvas::GDGameTitleCanvas&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self))).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::paint::Paintable::PaintableDyn&gt;&gt;));
    }
    

    pub fn open(&amp;mut self) {
        self.base.open();
        { let java_arguments = (); crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::open(jcall!(self.specialAnimation)) };
    }
    

    pub fn close(&amp;mut self) {
        self.base.close();
        { let java_arguments = (); crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn::close(jcall!(self.specialAnimation)) };
    }
    

    pub fn initSpecialPaint(&amp;mut self) {
        self.base.initSpecialPaint();
        jcall!(GameNotificationEventHandler::getInstance()).enabled = false;
        { let java_arguments = ({ let java_argument = NullInitUpdatePaintable::getInstance(); java_argument },); self.setStartIntermissionPaintable(java_arguments.0) };
    }
    

    // throws Exception
    pub fn mediaInit(&amp;mut self) {
        jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).START.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), String::from("mediaInit"));
        AllBinaryMediaManager::init({ let java_argument = GDGameSoundsFactory::getInstance(); java_argument });
    }
    

    // throws Exception
    pub fn updateTouch(&amp;mut self) {
        let mut gameInfo: Option&lt;Rc&lt;RefCell&lt;GameInfo&gt;&gt;&gt; = jcall!(self.gameLayerManager).getGameInfo();
    }
    

    // throws Exception
    // synchronized
    pub fn initConfigurable(&amp;mut self, mut abeClientInformation: Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut progressCanvas: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::ProgressCanvasDyn&gt;&gt;&gt; = ProgressCanvasFactory::getInstance();
            if jcall!(ChangedGameFeatureListener::getInstance()).isChanged() {
                { let java_arguments = (abeClientInformation.clone(),); self.base.initConfigurable(java_arguments.0) };
                AllBinaryVibration::init();
                { let java_arguments = (self.portion.clone(),); self.base.initConfigurablePortion(java_arguments.0) };
                jcall!(ChangedGameFeatureListener::getInstance()).setChanged(false);
                if !self.isRunning() {
                    return;
                }
            } else {
                jcall!(progressCanvas).addNormalPortion(4, String::from("Skipping Configurable"));
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), String::from("initConfigurable"), crate::java_into_object(e.clone()));
            }
        }
    }
    

    // throws Exception
    pub fn threadInit(&amp;mut self) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut portion: i32 = 60;
            { let java_arguments = (self.abeClientInformation.clone(),); self.base.initApp(java_arguments.0) };
            if !self.isRunning() {
                return;
            }
            if !self.isInitialized() {
                if !self.isRunning() {
                    return;
                }
                let mut progressCanvas: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::ProgressCanvasDyn&gt;&gt;&gt; = ProgressCanvasFactory::getInstance();
                jcall!(progressCanvas).addNormalPortion(self.portion.clone(), String::from("Main Processors"));
                { let java_arguments = (self.WAIT.clone(),); self.setWait(java_arguments.0) };
                self.loadState();
                let mut list: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
                let mut features: Option&lt;Rc&lt;RefCell&lt;Features&gt;&gt;&gt; = Features::getInstance();
                let mut gameFeatureFactory: Option&lt;Rc&lt;RefCell&lt;GameFeatureFactory&gt;&gt;&gt; = GameFeatureFactory::getInstance();
                if jcall!(features).isFeature(({ let java_field = jcall!(gameFeatureFactory).ARTIFICIAL_INTELLEGENCE_PROCESSOR.clone(); java_field }).clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn&gt;&gt;)) {
                    { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer::new()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(list), java_arguments.0) };
                }
                if jcall!(features).isFeature(({ let java_field = jcall!(gameFeatureFactory).GAME_INPUT_LAYER_PROCESSOR.clone(); java_field }).clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn&gt;&gt;)) {
                    { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(OptimizedGameInputLayerProcessorForCollidableLayer::new()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(list), java_arguments.0) };
                }
                if jcall!(features).isFeature(({ let java_field = jcall!(gameFeatureFactory).TICKABLE_LAYER_PROCESSOR.clone(); java_field }).clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn&gt;&gt;)) {
                    { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(OptimizedTickableLayerProcessor::new()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(list), java_arguments.0) };
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>                }
                jcall!(self.gameLayerManager).setLayerProcessorList(list.clone());
                jcall!(progressCanvas).addNormalPortion(self.portion.clone(), String::from("Initializing Game"));
            }
            { let java_arguments = ({ let java_argument = jcall!(self.gdGameInputProcessor).getPlayerGameInput(); java_argument },); self.addPlayerGameInput(java_arguments.0) };
            self.buildGame(false);
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), String::from("_init"), crate::java_into_object(e.clone()));
            }
        }
    }
    

    // throws Exception
    pub fn buildGame(&amp;mut self, mut isProgress: bool) {
        self.specialAnimation = { let java_value = (GD1SpecialAnimation::GD1SpecialAnimation::getInstance2(crate::java::lang::JavaSelf::java_self::&lt;dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self)), self.gameLayerManager.clone())).clone(); java_value }.map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;);
        self.setPlayingGameState();
        { let java_arguments = ({ let java_argument = jcall!({ let receiver = jcall!(self.gameLayerManager).getGameInfo(); receiver }).getCurrentLevel(); java_argument },); self.loadResources(java_arguments.0) };
        let mut progressCanvas: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::ProgressCanvasDyn&gt;&gt;&gt; = ProgressCanvasFactory::getInstance();
        let mut portion: i32 = 30;
        if isProgress &amp;&amp; self.isMainCanvas() {
            { let java_arguments = (); crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::ProgressCanvasDyn::start(jcall!(progressCanvas)) };
            jcall!(self.getCustomCommandListener()).commandAction(({ let java_field = jcall!(MyCommandsFactory::getInstance()).SET_DISPLAYABLE.clone(); java_field }).clone(), progressCanvas.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;&gt;));
            portion = 4;
        }
        jcall!(PrimaryPlayerQueueFactory::getInstance()).clear();
        jcall!(SecondaryPlayerQueueFactory::getInstance()).clear();
        if !self.isRunning() {
            return;
        }
        jcall!(progressCanvas).addNormalPortion(self.portion.clone(), String::from("Building Game Level"));
        let mut layerManager: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn&gt;&gt;&gt; = self.getLayerManager();
        jcall!(GDGameTitleLevelBuilder::new(layerManager.clone())).build();
        jcall!(progressCanvas).addNormalPortion(self.portion.clone(), String::from("Set Background"));
        if !self.isRunning() {
            return;
        }
        jcall!(progressCanvas).addNormalPortion(self.portion.clone(), String::from("Ending Custom Build"));
        if !match (&amp;jcall!({ let receiver = jcall!(self.gameLayerManager).getGameInfo(); receiver }).getGameType(), &amp;({ let java_field = jcall!(GameTypeFactory::getInstance()).BOT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
        }
        { let java_arguments = (self.portion.clone(),); self.base.buildGame(java_arguments.0) };
        jcall!(self.getStartIntermissionInterface()).setEnabled(true);
        jcall!(self.getEndLevelIntermissionInterface()).setEnabled(false);
        { let java_arguments = (({ let java_field = jcall!(self.gameStateFactory).PLAYING_GAME_STATE.clone(); java_field }).clone(),); self.setGameState(java_arguments.0) };
    }
    

    // throws Exception
    pub fn setGameState(&amp;mut self, mut gameState: Option&lt;Rc&lt;RefCell&lt;GameState&gt;&gt;&gt;) {
        { let java_arguments = (gameState.clone(),); self.base.setGameState(java_arguments.0) };
        let mut intermissionFactory: Option&lt;Rc&lt;RefCell&lt;IntermissionFactory&gt;&gt;&gt; = IntermissionFactory::getInstance();
        if match (&amp;self.getGameState(), &amp;({ let java_field = jcall!(self.gameStateFactory).PLAYING_GAME_STATE.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            { let java_arguments = ({ let java_argument = self.getProcessGameProcessor(); java_argument },); self.setMainStateProcessor(java_arguments.0) };
        } else if ({ let java_value = ({ let java_value = match (&amp;self.getGameState(), &amp;({ let java_field = jcall!(intermissionFactory).WAIT_LEVEL_INTERMISSION_GAME_STATE.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false }; java_value }) || match (&amp;self.getGameState(), &amp;({ let java_field = jcall!(intermissionFactory).SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false }; java_value }) || match (&amp;self.getGameState(), &amp;({ let java_field = jcall!(intermissionFactory).SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
        } else {
            { let java_arguments = ({ let java_argument = self.getProcessGameProcessor(); java_argument },); self.setMainStateProcessor(java_arguments.0) };
        }
    }
    

    pub fn draw(&amp;mut self, mut graphics: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;) {
        self.clear(graphics.clone());
        { let java_receiver = self.basicSetColorUtil.clone(); let java_arguments = (graphics.clone(), { let java_argument = { let java_arguments = (); crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn::getForegroundBasicColor(jcall!(self.gameLayerManager)) }; java_argument },); jcall!(java_receiver).setBasicColorP(java_arguments.0, java_arguments.1); };
        jcall!(self.tileLayerPaintable).paint(graphics.clone());
        { let java_arguments = (graphics.clone(), 0, 0,); crate::org::allbinary::layer::LayerManager::LayerManagerDyn::paint(jcall!(self.gameLayerManager), java_arguments.0, java_arguments.1, java_arguments.2) };
        { let painter = (self.nonBotPaintable).clone(); if std::any::Any::type_id(&amp;*jcall!(painter)) == std::any::TypeId::of::&lt;crate::org::allbinary::game::displayable::canvas::GameCanvasNonBotPaintable::GameCanvasNonBotPaintable&gt;() { self.nonBotPaint(graphics.clone()); } else { crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface::paint(&amp;mut *jcall!(painter), graphics.clone()); } };
        crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface::paint(&amp;mut *jcall!(self.gameSpecificPaintable), graphics.clone());
        crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface::paint(&amp;mut *jcall!(self.touchPaintable), graphics.clone());
        jcall!(self.screenCapture).saveFrame();
        crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface::paint(&amp;mut *jcall!(self.getTouchPaintableP()), graphics.clone());
    }
    

    // throws Exception
    pub fn processGame(&amp;mut self) {
        if jcall!(self.playerTimeDelayHelper).isTimeTNT() {
            if jcall!(self.features).isFeature(self.soundGameFeature.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn&gt;&gt;)) {
            }
        }
        self.base.processGame();
        { let java_arguments = (); crate::org::allbinary::graphics::paint::InitUpdatePaintable::InitUpdatePaintableDyn::update(jcall!(self.gamePerformanceInitUpdatePaintable)) };
    }
    

    // throws Exception
    pub fn processPlayingGame(&amp;mut self) {
        { let java_arguments = (); crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStatsDyn::reset(jcall!(self.gdNodeStatsFactory)) };
        jcall!(self.musicManager).process();
        jcall!(self.gdGameInputProcessor).process(self.gameLayerManager.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;), self.specialAnimation.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
        self.base.processPlayingGame();
        jcall!(self.specialAnimation).process();
        jcall!(self.gdNodeStatsFactory).log(self.stringBuilder.clone(), crate::java::lang::JavaSelf::java_box_reference(crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GDGameTitleCanvas::GDGameTitleCanvas&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*self))));
    }
    

    pub fn nextSong(&amp;mut self, mut nextSongSound: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;&gt;, mut leftVolume: i32, mut rightVolume: i32) {
        jcall!(self.musicManager).nextSong(nextSongSound.clone(), leftVolume.clone(), rightVolume.clone());
    }
    

    // throws Exception
    pub fn endGameThread(&amp;mut self) {
        self.base.endGameThread();
        jcall!(self.musicManager).stop();
    }
    

    pub fn addCommands(&amp;mut self) {
        let mut gdGameCommandFactory: Option&lt;Rc&lt;RefCell&lt;GDGameCommandFactory&gt;&gt;&gt; = GDGameCommandFactory::getInstance();
        let mut gameCommandsFactory: Option&lt;Rc&lt;RefCell&lt;GameCommandsFactory&gt;&gt;&gt; = GameCommandsFactory::getInstance();
        let mut myCommandsFactory: Option&lt;Rc&lt;RefCell&lt;MyCommandsFactory&gt;&gt;&gt; = MyCommandsFactory::getInstance();
        if !match (&amp;DebugFactory::getInstance(), &amp;NoDebug::getInstance()) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
            { let java_arguments = (({ let java_field = jcall!(gameCommandsFactory).START_TRACE.clone(); java_field }).clone(),); self.addCommand(java_arguments.0) };
        }
        { let java_arguments = (({ let java_field = jcall!(gameCommandsFactory).RESTART_COMMAND.clone(); java_field }).clone(),); self.addCommand(java_arguments.0) };
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>        { let java_arguments = (({ let java_field = jcall!(myCommandsFactory).PAUSE_COMMAND.clone(); java_field }).clone(),); self.addCommand(java_arguments.0) };
        { let java_arguments = (({ let java_field = jcall!(gameCommandsFactory).QUIT_COMMAND.clone(); java_field }).clone(),); self.addCommand(java_arguments.0) };
    }
    

    // throws Exception
    pub fn handleRawKey(&amp;mut self, mut keyCode: i32, mut deviceId: i32, mut repeated: bool) {
    }
    

    pub fn addKeyInputListener(&amp;mut self, mut playerGameInput: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::input::PlayerGameInput::PlayerGameInputDyn&gt;&gt;&gt;) {
        { let java_arguments = (playerGameInput.clone(),); self.base.addKeyInputListener(java_arguments.0) };
        jcall!({ let java_receiver = self.downKeyEventHandler.clone(); let java_arguments = ({ let java_argument = jcall!(playerGameInput).getPlayerInputId(); java_argument },); let java_result = jcall!(java_receiver).getInstanceForPlayer(java_arguments.0); java_result }).addListenerSingleThreaded(playerGameInput.clone().map(|_java_reference| -&gt; Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface&gt;&gt; { let source = Some(_java_reference); crate::java::lang::JavaSelf::java_interface_register(&amp;source); crate::java::lang::JavaSelf::java_interface_cast(&amp;source).expect("ClassCastException: incompatible Java interface") }));
        jcall!({ let java_receiver = self.upKeyEventHandler.clone(); let java_arguments = ({ let java_argument = jcall!(playerGameInput).getPlayerInputId(); java_argument },); let java_result = jcall!(java_receiver).getInstanceForPlayer(java_arguments.0); java_result }).addListenerSingleThreaded(playerGameInput.clone().map(|_java_reference| -&gt; Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface&gt;&gt; { let source = Some(_java_reference); crate::java::lang::JavaSelf::java_interface_register(&amp;source); crate::java::lang::JavaSelf::java_interface_cast(&amp;source).expect("ClassCastException: incompatible Java interface") }));
    }
    

    pub fn removeKeyInputListener(&amp;mut self, mut playerGameInput: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::input::PlayerGameInput::PlayerGameInputDyn&gt;&gt;&gt;) {
        { let java_arguments = (playerGameInput.clone(),); self.base.removeKeyInputListener(java_arguments.0) };
        { let java_arguments = (playerGameInput.clone().map(|_java_reference| -&gt; Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface&gt;&gt; { let source = Some(_java_reference); crate::java::lang::JavaSelf::java_interface_register(&amp;source); crate::java::lang::JavaSelf::java_interface_cast(&amp;source).expect("ClassCastException: incompatible Java interface") }),); crate::org::allbinary::logic::util::event::handler::BasicEventHandlerInterface::BasicEventHandlerInterface::removeListener(jcall!(self.downKeyEventHandler), java_arguments.0) };
        { let java_arguments = (playerGameInput.clone().map(|_java_reference| -&gt; Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface&gt;&gt; { let source = Some(_java_reference); crate::java::lang::JavaSelf::java_interface_register(&amp;source); crate::java::lang::JavaSelf::java_interface_cast(&amp;source).expect("ClassCastException: incompatible Java interface") }),); crate::org::allbinary::logic::util::event::handler::BasicEventHandlerInterface::BasicEventHandlerInterface::removeListener(jcall!(self.upKeyEventHandler), java_arguments.0) };
    }
    

    pub fn setRunning(&amp;mut self, mut running: bool) {
        { let java_arguments = (running.clone(),); self.base.setRunning(java_arguments.0) };
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut features: Option&lt;Rc&lt;RefCell&lt;Features&gt;&gt;&gt; = Features::getInstance();
            if (({ let java_value = { let java_receiver = features.clone(); let java_arguments = (({ let java_field = jcall!(OpenGLFeatureFactory::getInstance()).OPENGL.clone(); java_field }).clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn&gt;&gt;),); let java_result = jcall!(java_receiver).isDefault(java_arguments.0); java_result }; java_value }) || J2MEUtil::isHTML()) &amp;&amp; !running {
                let mut currentDisplayableFactory: Option&lt;Rc&lt;RefCell&lt;CurrentDisplayableFactory&gt;&gt;&gt; = CurrentDisplayableFactory::getInstance();
                jcall!(currentDisplayableFactory).clearRunnable();
                self.end();
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), self.base.SET_RUNNING.clone(), crate::java_into_object(e.clone()));
            }
        }
    }
    

    pub fn end2(&amp;mut self) {
    }
    

    pub fn end(&amp;mut self) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            self.base.end();
            jcall!(self.musicManager).stop();
            self.cleanupManager();
            { let java_arguments = (); crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::reset(jcall!(self.specialAnimation)) };
            jcall!(GDGameGlobals::GDGameGlobals::getInstance()).reset();
            jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).END.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).END.clone(); java_field }).clone());
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).END.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
            }
        }
    }
    

    // throws Exception
    pub fn threadInitOnReference(mut sharedReceiver: Option&lt;Rc&lt;RefCell&lt;GDGameTitleCanvas&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut portion: i32 = 60;
            { let canvas = sharedReceiver.as_ref().expect("null game canvas"); let init = crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::initAppOnReferenceFn(unsafe { &amp;*canvas.as_ptr() }); init(canvas.as_ptr() as *const () as usize, ({ let java_field = jcall!(sharedReceiver).abeClientInformation.clone(); java_field }).clone()); };
            if !{ let java_arguments = (); crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn::isRunning(jcall!(sharedReceiver)) } {
                return;
            }
            if !{ let java_arguments = (); crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::isInitialized(jcall!(sharedReceiver)) } {
                if !{ let java_arguments = (); crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn::isRunning(jcall!(sharedReceiver)) } {
                    return;
                }
                let mut progressCanvas: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::ProgressCanvasDyn&gt;&gt;&gt; = ProgressCanvasFactory::getInstance();
                jcall!(progressCanvas).addNormalPortion(({ let java_field = jcall!(sharedReceiver).portion.clone(); java_field }).clone(), String::from("Main Processors"));
                { let java_receiver = sharedReceiver.clone(); let java_arguments = (({ let java_field = jcall!(sharedReceiver).WAIT.clone(); java_field }).clone(),); jcall!(java_receiver).setWait(java_arguments.0); };
                jcall!(sharedReceiver).loadState();
                let mut list: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
                let mut features: Option&lt;Rc&lt;RefCell&lt;Features&gt;&gt;&gt; = Features::getInstance();
                let mut gameFeatureFactory: Option&lt;Rc&lt;RefCell&lt;GameFeatureFactory&gt;&gt;&gt; = GameFeatureFactory::getInstance();
                if jcall!(features).isFeature(({ let java_field = jcall!(gameFeatureFactory).ARTIFICIAL_INTELLEGENCE_PROCESSOR.clone(); java_field }).clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn&gt;&gt;)) {
                    { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer::new()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(list), java_arguments.0) };
                }
                if jcall!(features).isFeature(({ let java_field = jcall!(gameFeatureFactory).GAME_INPUT_LAYER_PROCESSOR.clone(); java_field }).clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn&gt;&gt;)) {
                    { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(OptimizedGameInputLayerProcessorForCollidableLayer::new()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(list), java_arguments.0) };
                }
                if jcall!(features).isFeature(({ let java_field = jcall!(gameFeatureFactory).TICKABLE_LAYER_PROCESSOR.clone(); java_field }).clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn&gt;&gt;)) {
                    { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(OptimizedTickableLayerProcessor::new()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(list), java_arguments.0) };
                }
                jcall!(({ let java_field = jcall!(sharedReceiver).gameLayerManager.clone(); java_field })).setLayerProcessorList(list.clone());
                jcall!(progressCanvas).addNormalPortion(({ let java_field = jcall!(sharedReceiver).portion.clone(); java_field }).clone(), String::from("Initializing Game"));
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>            }
            { let java_receiver = sharedReceiver.clone(); let java_arguments = ({ let java_argument = jcall!(({ let java_field = jcall!(sharedReceiver).gdGameInputProcessor.clone(); java_field })).getPlayerGameInput(); java_argument },); jcall!(java_receiver).addPlayerGameInput(java_arguments.0); };
            jcall!(sharedReceiver).buildGame(false);
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(({ let java_field = jcall!(sharedReceiver).logUtil.clone(); java_field })).put(({ let java_field = jcall!(({ let java_field = jcall!(sharedReceiver).commonStrings.clone(); java_field })).EXCEPTION.clone(); java_field }).clone(), crate::java::lang::JavaSelf::java_box_reference(sharedReceiver.clone()), String::from("_init"), crate::java_into_object(e.clone()));
            }
        }
    }
    

    // throws Exception
    pub fn processPlayingGameOnReference(mut sharedReceiver: Option&lt;Rc&lt;RefCell&lt;GDGameTitleCanvas&gt;&gt;&gt;) {
        { let java_arguments = (); crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStatsDyn::reset(jcall!(({ let java_field = jcall!(sharedReceiver).gdNodeStatsFactory.clone(); java_field }))) };
        jcall!(({ let java_field = jcall!(sharedReceiver).musicManager.clone(); java_field })).process();
        jcall!(({ let java_field = jcall!(sharedReceiver).gdGameInputProcessor.clone(); java_field })).process(({ let java_field = jcall!(sharedReceiver).gameLayerManager.clone(); java_field }).clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn&gt;&gt;), ({ let java_field = jcall!(sharedReceiver).specialAnimation.clone(); java_field }).clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::Animation::AnimationDyn&gt;&gt;));
        jcall!(sharedReceiver).base.processPlayingGame();
        jcall!(({ let java_field = jcall!(sharedReceiver).specialAnimation.clone(); java_field })).process();
        jcall!(({ let java_field = jcall!(sharedReceiver).gdNodeStatsFactory.clone(); java_field })).log(({ let java_field = jcall!(sharedReceiver).stringBuilder.clone(); java_field }).clone(), crate::java::lang::JavaSelf::java_box_reference(sharedReceiver.clone()));
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::ItemStateListener::ItemStateListener&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::ItemStateListener::ItemStateListener&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::state::GameStateCompositeInterface::GameStateCompositeInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::state::GameStateCompositeInterface::GameStateCompositeInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvasInterface::AllBinaryGameCanvasInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvasInterface::AllBinaryGameCanvasInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface::GameCanvasRunnableInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface::GameCanvasRunnableInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::displayable::canvas::MenuListener::MenuListener&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::displayable::canvas::MenuListener::MenuListener&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::input::GameKeyEventSourceInterface::GameKeyEventSourceInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::input::GameKeyEventSourceInterface::GameKeyEventSourceInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::displayable::DisplayableInterface::DisplayableInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::displayable::DisplayableInterface::DisplayableInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::displayable::command::MyCommandInterface::MyCommandInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::displayable::command::MyCommandInterface::MyCommandInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn PaintableInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn PaintableInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::thread::RunnableInterface::RunnableInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::thread::RunnableInterface::RunnableInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::displayable::event::DisplayChangeEventListener::DisplayChangeEventListener&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::displayable::event::DisplayChangeEventListener::DisplayChangeEventListener&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::Runnable&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::Runnable&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::IntermissionCompositeInterface::IntermissionCompositeInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::IntermissionCompositeInterface::IntermissionCompositeInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::IntermissionEnableListenerInterface::IntermissionEnableListenerInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::IntermissionEnableListenerInterface::IntermissionEnableListenerInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::displayable::canvas::PopupMenuInterface::PopupMenuInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::displayable::canvas::PopupMenuInterface::PopupMenuInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::font::UpdateMyFontInterface::UpdateMyFontInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::font::UpdateMyFontInterface::UpdateMyFontInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDGameTitleCanvas CombatGameCanvas AllBinaryGameCanvas RunnableCanvas MyCanvas Canvas Displayable ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;&gt;));
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameTitleCanvas CombatGameCanvas AllBinaryGameCanvas RunnableCanvas MyCanvas Canvas Displayable ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameTitleCanvas CombatGameCanvas AllBinaryGameCanvas RunnableCanvas MyCanvas Canvas Displayable ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameTitleCanvas CombatGameCanvas AllBinaryGameCanvas RunnableCanvas MyCanvas Canvas Displayable ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameTitleCanvas CombatGameCanvas AllBinaryGameCanvas RunnableCanvas MyCanvas Canvas Displayable ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameTitleCanvas CombatGameCanvas AllBinaryGameCanvas RunnableCanvas MyCanvas Canvas Displayable ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameTitleCanvas CombatGameCanvas AllBinaryGameCanvas RunnableCanvas MyCanvas Canvas Displayable ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base.base.base.base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;&gt;));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            base: CombatGameCanvas::default_struct(),
            basicColorUtil: None,
            smallBasicColorCacheFactory: None,
            imageCache: None,
            GD_LAYOUT_COLOR: String::new(),
            WAIT: 0,
            portion: 0,
            gdResources: None,
            gdNodeStatsFactory: None,
            stringBuilder: None,
            specialAnimation: None,
            tileLayerPaintable: None,
            gdGameInputProcessor: None,
            downKeyEventHandler: None,
            upKeyEventHandler: None,
            smallIntegerSingletonFactory: None,
            musicManager: None,
            abeClientInformation: None,
            initGameProcessor: None,
            gamePerformanceInitUpdatePaintable: None,
            gyroOrientationSensor: None,
            accelerometerOrientationSensor: None,
            playerTimeDelayHelper: None,
            primaryPlayerQueue: None,
            secondaryPlayerQueue: None,
            features: None,
            soundGameFeature: None,
        }
    }
}
impl std::ops::Deref for GDGameTitleCanvas {
    type Target = CombatGameCanvas;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDGameTitleCanvas {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::javax::microedition::lcdui::Canvas::CanvasDyn for GDGameTitleCanvas {
    fn as_Canvas(&amp;self) -&gt; &amp;crate::javax::microedition::lcdui::Canvas::Canvas { &amp;self.base.base.base.base.base }
    fn as_Canvas_mut(&amp;mut self) -&gt; &amp;mut crate::javax::microedition::lcdui::Canvas::Canvas { &amp;mut self.base.base.base.base.base }
}
impl crate::javax::microedition::lcdui::Displayable::DisplayableDyn for GDGameTitleCanvas {
    fn as_Displayable(&amp;self) -&gt; &amp;crate::javax::microedition::lcdui::Displayable::Displayable { &amp;self.base.base.base.base.base.base }
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>    fn as_Displayable_mut(&amp;mut self) -&gt; &amp;mut crate::javax::microedition::lcdui::Displayable::Displayable { &amp;mut self.base.base.base.base.base.base }
    fn addCommand(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Command::CommandDyn&gt;&gt;&gt;) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::addCommand(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
    fn removeCommand(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Command::CommandDyn&gt;&gt;&gt;) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::removeCommand(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
    fn getWidth(&amp;mut self) -&gt; i32 { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::getWidth(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self)) }
    fn getHeight(&amp;mut self) -&gt; i32 { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::getHeight(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self)) }
    fn getTitle(&amp;mut self) -&gt; String { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getTitle(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn setCommandListener(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::CommandListener::CommandListener&gt;&gt;&gt;) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::setCommandListener(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
    fn hideNotify(&amp;mut self) { crate::javax::microedition::lcdui::Canvas::Canvas::hideNotify(crate::javax::microedition::lcdui::Canvas::CanvasDyn::as_Canvas_mut(self)) }
    fn keyPressed(&amp;mut self, p1: i32) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::keyPressed(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn keyRepeated(&amp;mut self, p1: i32) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::keyRepeated(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn keyReleased(&amp;mut self, p1: i32) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::keyReleased(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn pointerPressed(&amp;mut self, p1: i32, p2: i32) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::pointerPressed(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1, p2) }
    fn pointerReleased(&amp;mut self, p1: i32, p2: i32) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::pointerReleased(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1, p2) }
    fn pointerDragged(&amp;mut self, p1: i32, p2: i32) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::pointerDragged(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1, p2) }
    fn paintThreed(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::paintThreed(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn paint(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::paint(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn repaint(&amp;mut self) { crate::javax::microedition::lcdui::Canvas::Canvas::repaint(crate::javax::microedition::lcdui::Canvas::CanvasDyn::as_Canvas_mut(self)) }
    fn repaint4(&amp;mut self, p1: i32, p2: i32, p3: i32, p4: i32) { crate::javax::microedition::lcdui::Canvas::Canvas::repaint4(crate::javax::microedition::lcdui::Canvas::CanvasDyn::as_Canvas_mut(self), p1, p2, p3, p4) }
    fn sizeChanged2(&amp;mut self, p1: i32, p2: i32) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::sizeChanged2(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1, p2) }
    fn showNotify(&amp;mut self) { crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvas::showNotify(crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn::as_RunnableCanvas_mut(self)) }
    fn setFullScreenMode(&amp;mut self, p1: bool) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::setFullScreenMode(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
    fn getTypeAsInt(&amp;mut self) -&gt; i32 { crate::javax::microedition::lcdui::Canvas::Canvas::getTypeAsInt(crate::javax::microedition::lcdui::Canvas::CanvasDyn::as_Canvas_mut(self)) }
}
impl crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvasDyn for GDGameTitleCanvas {
    fn as_CombatGameCanvas(&amp;self) -&gt; &amp;crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvas { &amp;self.base }
    fn as_CombatGameCanvas_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvas { &amp;mut self.base }
}
impl crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn for GDGameTitleCanvas {
    fn as_AllBinaryGameCanvas(&amp;self) -&gt; &amp;crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas { &amp;self.base.base }
    fn as_AllBinaryGameCanvas_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas { &amp;mut self.base.base }
    fn getInGameMenuBehavior(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::displayable::canvas::BaseMenuBehavior::BaseMenuBehaviorDyn&gt;&gt;&gt; { Self::getInGameMenuBehavior(self) }
    fn open(&amp;mut self) { Self::open(self) }
    fn close(&amp;mut self) { Self::close(self) }
    fn setProcessGameProcessorInit(&amp;mut self) { Self::setProcessGameProcessorInit(self) }
    fn initSpecialPaint(&amp;mut self) { Self::initSpecialPaint(self) }
    fn mediaInit(&amp;mut self) { Self::mediaInit(self) }
    fn initConfigurable(&amp;mut self, mut abeClientInformation: Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;) { Self::initConfigurable(self, abeClientInformation) }
    fn initAppOnReferenceFn(&amp;self) -&gt; fn(address: usize, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::system::security::licensing::AbeClientInformationInterface::AbeClientInformationInterface&gt;&gt;&gt;) -&gt; () { |address, p1| crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvas::initAppOnReference(crate::java::lang::JavaSelf::java_self::&lt;dyn crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvasDyn&gt;(address), p1) }
    fn initApp(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::system::security::licensing::AbeClientInformationInterface::AbeClientInformationInterface&gt;&gt;&gt;) { crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvas::initApp(crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvasDyn::as_CombatGameCanvas_mut(self), p1) }
    fn updateTouch(&amp;mut self) { Self::updateTouch(self) }
    fn addCommands(&amp;mut self) { Self::addCommands(self) }
    fn setGameState(&amp;mut self, mut gameState: Option&lt;Rc&lt;RefCell&lt;GameState&gt;&gt;&gt;) { Self::setGameState(self, gameState) }
    fn removeKeyInputListener(&amp;mut self, mut playerGameInput: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::input::PlayerGameInput::PlayerGameInputDyn&gt;&gt;&gt;) { Self::removeKeyInputListener(self, playerGameInput) }
    fn cleanupGame(&amp;mut self) { crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvas::cleanupGame(crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvasDyn::as_CombatGameCanvas_mut(self)) }
    fn addKeyInputListener(&amp;mut self, mut playerGameInput: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::input::PlayerGameInput::PlayerGameInputDyn&gt;&gt;&gt;) { Self::addKeyInputListener(self, playerGameInput) }
    fn handleRawKey(&amp;mut self, mut keyCode: i32, mut deviceId: i32, mut repeated: bool) { Self::handleRawKey(self, keyCode, deviceId, repeated) }
    fn processPlayingGameOnReferenceFn(&amp;self) -&gt; fn(address: usize) -&gt; () { |address| crate::org::allbinary::game::canvas::GDGameTitleCanvas::GDGameTitleCanvas::processPlayingGameOnReference(crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GDGameTitleCanvas::GDGameTitleCanvas&gt;(address)) }
    fn processPlayingGame(&amp;mut self) { Self::processPlayingGame(self) }
    fn threadInitOnReferenceFn(&amp;self) -&gt; fn(address: usize) -&gt; () { |address| crate::org::allbinary::game::canvas::GDGameTitleCanvas::GDGameTitleCanvas::threadInitOnReference(crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::canvas::GDGameTitleCanvas::GDGameTitleCanvas&gt;(address)) }
    fn threadInit(&amp;mut self) { Self::threadInit(self) }
    fn processGame(&amp;mut self) { Self::processGame(self) }
    fn end(&amp;mut self) { Self::end(self) }
    fn endGameThread(&amp;mut self) { Self::endGameThread(self) }
}
impl crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn for GDGameTitleCanvas {
    fn as_MyCanvas(&amp;self) -&gt; &amp;crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas { &amp;self.base.base.base.base }
    fn as_MyCanvas_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas { &amp;mut self.base.base.base.base }
    fn isPaused(&amp;mut self) -&gt; bool { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::isPaused(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn pause(&amp;mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::pause(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>    fn unPause(&amp;mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::unPause(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn draw(&amp;mut self, mut graphics: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;) { Self::draw(self, graphics) }
    fn keyPressedByDevice(&amp;mut self, p1: i32, p2: i32) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::keyPressedByDevice(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1, p2) }
    fn keyRepeatedByDevice(&amp;mut self, p1: i32, p2: i32) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::keyRepeatedByDevice(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1, p2) }
    fn keyReleasedByDevice(&amp;mut self, p1: i32, p2: i32) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::keyReleasedByDevice(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1, p2) }
    fn nextSong(&amp;mut self, mut nextSongSound: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;&gt;, mut leftVolume: i32, mut rightVolume: i32) { Self::nextSong(self, nextSongSound, leftVolume, rightVolume) }
}
impl crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn for GDGameTitleCanvas {
    fn as_RunnableCanvas(&amp;self) -&gt; &amp;crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvas { &amp;self.base.base.base }
    fn as_RunnableCanvas_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvas { &amp;mut self.base.base.base }
    fn initCommands(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::CommandListener::CommandListener&gt;&gt;&gt;) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::initCommands(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn setRunning(&amp;mut self, mut running: bool) { Self::setRunning(self, running) }
    fn setCurrentThread(&amp;mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::setCurrentThread(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn processSleep(&amp;mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::processSleep(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn isPausable(&amp;mut self) -&gt; bool { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::isPausable(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn isSingleThread(&amp;mut self) -&gt; bool { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::isSingleThread(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn run(&amp;mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::run(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn end2(&amp;mut self) { Self::end2(self) }
    fn getType(&amp;mut self) -&gt; i32 { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getType(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
}
impl crate::org::allbinary::game::IntermissionCompositeInterface::IntermissionCompositeInterface for GDGameTitleCanvas {
    fn getStartIntermissionInterface(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::IntermissionInterface::IntermissionInterface&gt;&gt;&gt; { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getStartIntermissionInterface(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn getEndLevelIntermissionInterface(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::IntermissionInterface::IntermissionInterface&gt;&gt;&gt; { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getEndLevelIntermissionInterface(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
}
impl crate::org::allbinary::game::IntermissionEnableListenerInterface::IntermissionEnableListenerInterface for GDGameTitleCanvas {
    fn notifyIntermission(&amp;mut self, p1: bool) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::notifyIntermission(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
}
impl crate::org::allbinary::game::displayable::canvas::PopupMenuInterface::PopupMenuInterface for GDGameTitleCanvas {
    fn popupMenu(&amp;mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::popupMenu(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn closeMenu(&amp;mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::closeMenu(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn toggleMenu(&amp;mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::toggleMenu(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
}
impl crate::org::allbinary::graphics::font::UpdateMyFontInterface::UpdateMyFontInterface for GDGameTitleCanvas {
    fn updateMeasurement(&amp;mut self, p1: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::updateMeasurement(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
}


pub struct GDGameTitleCanvasAnonymous1 {
    pub base: Paintable,
    pub specialAnimation: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;&gt;,
    pub jouter: *mut GDGameTitleCanvas,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GDGameTitleCanvas&gt;&gt;&gt;,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDGameTitleCanvasAnonymous1
impl crate::java::lang::JavaCycles::JavaTrace for GDGameTitleCanvasAnonymous1 {
    fn java_trace(&amp;self, visit: &amp;mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.specialAnimation, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&amp;self.jouter_rc, visit);
    }
    fn java_clear(&amp;mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&amp;mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.specialAnimation);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&amp;mut self.jouter_rc);
    }
}


impl GDGameTitleCanvasAnonymous1 {

    pub fn new_struct(jouter: *mut GDGameTitleCanvas, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GDGameTitleCanvas&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: Paintable::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            specialAnimation: None,
        };
        this.specialAnimation = GD1SpecialAnimation::GD1SpecialAnimation::getInstance().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn&gt;&gt;);
        this
    }

    pub fn new(jouter: *mut GDGameTitleCanvas, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GDGameTitleCanvas&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone())))))
    }
        

        pub fn paint(&amp;mut self, mut graphics: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;) {
            { let java_arguments = (graphics.clone(), 0, 0,); crate::org::allbinary::animation::Animation::AnimationDyn::paintXY(jcall!(self.specialAnimation), java_arguments.0, java_arguments.1, java_arguments.2) };
        }
        

        pub fn paintThreed(&amp;mut self, mut graphics: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;) {
            { let java_arguments = (graphics.clone(), 0, 0, 0,); crate::org::allbinary::animation::Animation::AnimationDyn::paintThreedXYZ(jcall!(self.specialAnimation), java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) };
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDGameTitleCanvasAnonymous1 Paintable ");
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::paint::Paintable::PaintableDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::paint::Paintable::PaintableDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameTitleCanvasAnonymous1 Paintable ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::graphics::paint::Paintable::PaintableDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::graphics::paint::Paintable::PaintableDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for GDGameTitleCanvasAnonymous1 {
    type Target = Paintable;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDGameTitleCanvasAnonymous1 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::graphics::paint::Paintable::PaintableDyn for GDGameTitleCanvasAnonymous1 {
    fn as_Paintable(&amp;self) -&gt; &amp;crate::org::allbinary::graphics::paint::Paintable::Paintable { &amp;self.base }
    fn as_Paintable_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::graphics::paint::Paintable::Paintable { &amp;mut self.base }
}
impl crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface for GDGameTitleCanvasAnonymous1 {
    fn paint(&amp;mut self, mut graphics: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;) { Self::paint(self, graphics) }
    fn paintThreed(&amp;mut self, mut graphics: Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn&gt;&gt;&gt;) { Self::paintThreed(self, graphics) }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
