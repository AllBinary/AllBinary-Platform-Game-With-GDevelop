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
<xsl:when test="$index=1"><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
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
// use crate::javax::microedition::lcdui::CommandListener::CommandListener;
// use crate::javax::microedition::lcdui::Font::Font;
// use crate::javax::microedition::lcdui::Graphics::Graphics;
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
    pub imageCache: Option&lt;Rc&lt;RefCell&lt;ImageCache&gt;&gt;&gt;,
    pub GD_LAYOUT_COLOR: String,
    pub WAIT: i32,
    pub portion: i32,
    pub gdResources: Option&lt;Rc&lt;RefCell&lt;GDResources&gt;&gt;&gt;,
    pub gdNodeStatsFactory: Option&lt;Rc&lt;RefCell&lt;BaseGDNodeStats&gt;&gt;&gt;,
    pub stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt;,
    pub specialAnimation: Option&lt;Rc&lt;RefCell&lt;SpecialAnimation&gt;&gt;&gt;,
    pub tileLayerPaintable: Option&lt;Rc&lt;RefCell&lt;dyn PaintableInterface&gt;&gt;&gt;,
    pub gdGameInputProcessor: Option&lt;Rc&lt;RefCell&lt;GDGameInputProcessor&gt;&gt;&gt;,
    pub downKeyEventHandler: Option&lt;Rc&lt;RefCell&lt;DownKeyEventHandler&gt;&gt;&gt;,
    pub upKeyEventHandler: Option&lt;Rc&lt;RefCell&lt;UpKeyEventHandler&gt;&gt;&gt;,
    pub smallIntegerSingletonFactory: Option&lt;Rc&lt;RefCell&lt;SmallIntegerSingletonFactory&gt;&gt;&gt;,
    pub musicManager: Option&lt;Rc&lt;RefCell&lt;MusicManager&gt;&gt;&gt;,
    pub abeClientInformation: Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;,
    pub initGameProcessor: Option&lt;Rc&lt;RefCell&lt;InitGameProcessor&gt;&gt;&gt;,
    pub gamePerformanceInitUpdatePaintable: Option&lt;Rc&lt;RefCell&lt;InitUpdatePaintable&gt;&gt;&gt;,
    pub gyroOrientationSensor: Option&lt;Rc&lt;RefCell&lt;AllBinaryOrientationSensor&gt;&gt;&gt;,
    pub accelerometerOrientationSensor: Option&lt;Rc&lt;RefCell&lt;AllBinaryOrientationSensor&gt;&gt;&gt;,
    pub playerTimeDelayHelper: Option&lt;Rc&lt;RefCell&lt;TimeDelayHelper&gt;&gt;&gt;,
    pub primaryPlayerQueue: Option&lt;Rc&lt;RefCell&lt;PlayerQueue&gt;&gt;&gt;,
    pub secondaryPlayerQueue: Option&lt;Rc&lt;RefCell&lt;PlayerQueue&gt;&gt;&gt;,
    pub features: Option&lt;Rc&lt;RefCell&lt;Features&gt;&gt;&gt;,
    pub soundGameFeature: Option&lt;Rc&lt;RefCell&lt;GameFeature&gt;&gt;&gt;,
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>}


impl GDGamePhase1Canvas {
    

    pub fn new_struct(mut abeClientInformation: Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;, mut commandListener: Option&lt;Rc&lt;RefCell&lt;CommandListener&gt;&gt;&gt;, mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: CombatGameCanvas::new_struct5(commandListener.clone(), allBinaryGameLayerManager.clone(), NoHighScoresFactory::getInstance(), GDGameStaticInitializerFactory::new(), false),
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
        };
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
        this.tileLayerPaintable = NullPaintable::getInstance();
        this.gdGameInputProcessor = GDGameInputProcessor::new();
        this.downKeyEventHandler = DownKeyEventHandler::getInstance();
        this.upKeyEventHandler = UpKeyEventHandler::getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
        this.gamePerformanceInitUpdatePaintable = GamePerformanceInitUpdatePaintable::new();
        this.gyroOrientationSensor = GyroSensorFactory::getInstance();
        this.accelerometerOrientationSensor = AccelerometerSensorFactory::getInstance();
        this.playerTimeDelayHelper = TimeDelayHelper::new(2000);
        this.primaryPlayerQueue = PrimaryPlayerQueueFactory::getInstance();
        this.secondaryPlayerQueue = SecondaryPlayerQueueFactory::getInstance();
        this.features = Features::getInstance();
        this.soundGameFeature = ({ let java_field = jcall!(GameFeatureFactory::getInstance()).SOUND.clone(); java_field }).clone();
        // super(...) is in the struct literal above
        jcall!(this.gdResources).currentLayoutRequiredTotal = 0;
        this.abeClientInformation = abeClientInformation.clone();
        this.musicManager = { let java_value = (MusicManagerFactory::createMusicManager(({ let java_field = jcall!(GD0GameMusicFactory::getInstance()).soundList.clone(); java_field }).clone())).clone(); java_value };
        this.cleanupGame();
        jcall!(LayerManagerEventHandler::getInstance()).addListener(GroupLayerManagerListener::getInstance());
        let mut backgroundBasicColor: Option&lt;Rc&lt;RefCell&lt;BasicColor&gt;&gt;&gt; = { let java_receiver = this.smallBasicColorCacheFactory.clone(); let java_arguments = (jcall!(this.basicColorUtil).getARGB(255, 99, 99, 99),); let java_result = jcall!(java_receiver).getAndOrCreate(java_arguments.0); java_result };
        let mut foregroundBasicColor: Option&lt;Rc&lt;RefCell&lt;BasicColor&gt;&gt;&gt; = { let java_receiver = this.smallBasicColorCacheFactory.clone(); let java_arguments = (jcall!(this.basicColorUtil).getARGB(255, 255 - ({ let java_field = jcall!(backgroundBasicColor).red.clone(); java_field }), 255 - ({ let java_field = jcall!(backgroundBasicColor).green.clone(); java_field }), 255 - ({ let java_field = jcall!(backgroundBasicColor).blue.clone(); java_field })),); let java_result = jcall!(java_receiver).getAndOrCreate(java_arguments.0); java_result };
        jcall!(this.gameLayerManager).setBackgroundBasicColor(backgroundBasicColor.clone());
        jcall!(this.gameLayerManager).setForegroundBasicColor(foregroundBasicColor.clone());
        this
    }

    pub fn new(mut abeClientInformation: Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;, mut commandListener: Option&lt;Rc&lt;RefCell&lt;CommandListener&gt;&gt;&gt;, mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Some(Rc::new(RefCell::new(Self::new_struct(abeClientInformation.clone(), commandListener.clone(), allBinaryGameLayerManager.clone()))));
        jcall!(this).initGameProcessor = InitGameProcessor::new((|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()));
            let mut backgroundBasicColor: Option&lt;Rc&lt;RefCell&lt;BasicColor&gt;&gt;&gt; = { let java_receiver = jcall!(this).smallBasicColorCacheFactory.clone(); let java_arguments = (jcall!(jcall!(this).basicColorUtil).getARGB(255, 99, 99, 99),); let java_result = jcall!(java_receiver).getAndOrCreate(java_arguments.0); java_result };
            let mut foregroundBasicColor: Option&lt;Rc&lt;RefCell&lt;BasicColor&gt;&gt;&gt; = { let java_receiver = jcall!(this).smallBasicColorCacheFactory.clone(); let java_arguments = (jcall!(jcall!(this).basicColorUtil).getARGB(255, 255 - ({ let java_field = jcall!(backgroundBasicColor).red.clone(); java_field }), 255 - ({ let java_field = jcall!(backgroundBasicColor).green.clone(); java_field }), 255 - ({ let java_field = jcall!(backgroundBasicColor).blue.clone(); java_field })),); let java_result = jcall!(java_receiver).getAndOrCreate(java_arguments.0); java_result };
        this
    }
    

    pub fn getInGameMenuBehavior(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;BaseMenuBehavior&gt;&gt;&gt; {
        return BaseMenuBehavior::getInstance();
    }
    

    pub fn setProcessGameProcessorInit(&amp;mut self) {
        if jcall!(ProgressCanvasFactory::getInstance()).isInGame() {
            self.setProcessGameProcessor(GameProcessor::new(None /* Java this: a &amp;mut self method has no Rc of itself */));
            if match (&amp;self.getMainStateProcessor(), &amp;self.initGameProcessor) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                if match (&amp;self.getGameState(), &amp;({ let java_field = jcall!(self.gameStateFactory).PLAYING_GAME_STATE.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                    { let java_arguments = (self.getProcessGameProcessor(),); self.setMainStateProcessor(java_arguments.0) };
                }
            }
        } else {
            { let java_arguments = (self.initGameProcessor.clone(),); self.setProcessGameProcessor(java_arguments.0) };
        }
    }
    

    pub fn setPlayingGameState(&amp;mut self) {
        { let java_arguments = (self.WAIT.clone(),); self.setWait(java_arguments.0) };
        self.setGameSpecificPaintableP(GDGamePhase1CanvasAnonymous1::new(self as *const Self as *mut Self, None));
    }
    

    pub fn open(&amp;mut self) {
        self.base.open();
        jcall!(self.specialAnimation).open();
    }
    

    pub fn close(&amp;mut self) {
        self.base.close();
        jcall!(self.specialAnimation).close();
    }
    

    pub fn initSpecialPaint(&amp;mut self) {
        self.base.initSpecialPaint();
        jcall!(GameNotificationEventHandler::getInstance()).enabled = false;
        { let java_arguments = (NullInitUpdatePaintable::getInstance(),); self.setStartIntermissionPaintable(java_arguments.0) };
    }
    

    // throws Exception
    pub fn mediaInit(&amp;mut self) {
        jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).START.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, String::from("mediaInit"));
        AllBinaryMediaManager::init(GDGameSoundsFactory::getInstance());
    }
    

    // throws Exception
    pub fn updateTouch(&amp;mut self) {
        let mut gameInfo: Option&lt;Rc&lt;RefCell&lt;GameInfo&gt;&gt;&gt; = jcall!(self.gameLayerManager).getGameInfo();
    }
    

    // throws Exception
    // synchronized
    pub fn initConfigurable(&amp;mut self, mut abeClientInformation: Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut progressCanvas: Option&lt;Rc&lt;RefCell&lt;ProgressCanvas&gt;&gt;&gt; = ProgressCanvasFactory::getInstance();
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

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, String::from("initConfigurable"), e.clone());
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                    return;
                }
                let mut progressCanvas: Option&lt;Rc&lt;RefCell&lt;ProgressCanvas&gt;&gt;&gt; = ProgressCanvasFactory::getInstance();
                jcall!(progressCanvas).addNormalPortion(self.portion.clone(), String::from("Main Processors"));
                { let java_arguments = (self.WAIT.clone(),); self.setWait(java_arguments.0) };
                self.loadState();
                let mut list: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
                let mut features: Option&lt;Rc&lt;RefCell&lt;Features&gt;&gt;&gt; = Features::getInstance();
                let mut gameFeatureFactory: Option&lt;Rc&lt;RefCell&lt;GameFeatureFactory&gt;&gt;&gt; = GameFeatureFactory::getInstance();
                if jcall!(features).isFeature(({ let java_field = jcall!(gameFeatureFactory).ARTIFICIAL_INTELLEGENCE_PROCESSOR.clone(); java_field }).clone()) {
                    jcall!(list).add(OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer::new());
                }
                if jcall!(features).isFeature(({ let java_field = jcall!(gameFeatureFactory).GAME_INPUT_LAYER_PROCESSOR.clone(); java_field }).clone()) {
                    jcall!(list).add(OptimizedGameInputLayerProcessorForCollidableLayer::new());
                }
                if jcall!(features).isFeature(({ let java_field = jcall!(gameFeatureFactory).TICKABLE_LAYER_PROCESSOR.clone(); java_field }).clone()) {
                    jcall!(list).add(OptimizedTickableLayerProcessor::new());
                }
                jcall!(self.gameLayerManager).setLayerProcessorList(list.clone());
                jcall!(progressCanvas).addNormalPortion(self.portion.clone(), String::from("Initializing Game"));
            }
            { let java_arguments = (jcall!(self.gdGameInputProcessor).getPlayerGameInput(),); self.addPlayerGameInput(java_arguments.0) };
            self.buildGame(false);
            jcall!(FullScreenUtil::getInstance()).initOnRun(None /* Java this: a &amp;mut self method has no Rc of itself */, self.getCustomCommandListener());
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, String::from("_init"), e.clone());
            }
        }
    }
    

    // throws Exception
    pub fn buildGame(&amp;mut self, mut isProgress: bool) {
        self.specialAnimation = { let java_value = (GD0SpecialAnimation::GD0SpecialAnimation::getInstance(None /* Java this: a &amp;mut self method has no Rc of itself */, self.gameLayerManager.clone())).clone(); java_value };
        self.setPlayingGameState();
        { let java_arguments = (jcall!(jcall!(self.gameLayerManager).getGameInfo()).getCurrentLevel(),); self.loadResources(java_arguments.0) };
        let mut progressCanvas: Option&lt;Rc&lt;RefCell&lt;ProgressCanvas&gt;&gt;&gt; = ProgressCanvasFactory::getInstance();
        let mut portion: i32 = 30;
        if isProgress &amp;&amp; self.isMainCanvas() {
            jcall!(progressCanvas).start();
            jcall!(self.getCustomCommandListener()).commandAction(({ let java_field = jcall!(MyCommandsFactory::getInstance()).SET_DISPLAYABLE.clone(); java_field }).clone(), progressCanvas.clone());
            portion = 4;
        }
        jcall!(PrimaryPlayerQueueFactory::getInstance()).clear();
        jcall!(SecondaryPlayerQueueFactory::getInstance()).clear();
        if !self.isRunning() {
            return;
        }
        jcall!(progressCanvas).addNormalPortion(self.portion.clone(), String::from("Building Game Level"));
        let mut layerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt; = self.getLayerManager();
        jcall!(GDGamePhase1LevelBuilder::new(layerManager.clone())).build();
        jcall!(progressCanvas).addNormalPortion(self.portion.clone(), String::from("Set Background"));
        if !self.isRunning() {
            return;
        }
        jcall!(progressCanvas).addNormalPortion(self.portion.clone(), String::from("Ending Custom Build"));
        if !match (&amp;jcall!(jcall!(self.gameLayerManager).getGameInfo()).getGameType(), &amp;({ let java_field = jcall!(GameTypeFactory::getInstance()).BOT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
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
            { let java_arguments = (self.getProcessGameProcessor(),); self.setMainStateProcessor(java_arguments.0) };
        } else if match (&amp;self.getGameState(), &amp;({ let java_field = jcall!(intermissionFactory).WAIT_LEVEL_INTERMISSION_GAME_STATE.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } || match (&amp;self.getGameState(), &amp;({ let java_field = jcall!(intermissionFactory).SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } || match (&amp;self.getGameState(), &amp;({ let java_field = jcall!(intermissionFactory).SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
        } else {
            { let java_arguments = (self.getProcessGameProcessor(),); self.setMainStateProcessor(java_arguments.0) };
        }
    }
    

    pub fn draw(&amp;mut self, mut graphics: Option&lt;Rc&lt;RefCell&lt;Graphics&gt;&gt;&gt;) {
        self.clear(graphics.clone());
        { let java_receiver = self.basicSetColorUtil.clone(); let java_arguments = (graphics.clone(), jcall!(self.gameLayerManager).getForegroundBasicColor(),); jcall!(java_receiver).setBasicColorP(java_arguments.0, java_arguments.1); };
        jcall!(self.tileLayerPaintable).paint(graphics.clone());
        jcall!(self.gameLayerManager).paint(graphics.clone(), 0, 0);
        jcall!(self.nonBotPaintable).paint(graphics.clone());
        jcall!(self.gameSpecificPaintable).paint(graphics.clone());
        jcall!(self.touchPaintable).paint(graphics.clone());
        jcall!(self.screenCapture).saveFrame();
        jcall!(self.getTouchPaintableP()).paint(graphics.clone());
    }
    

    // throws Exception
    pub fn processGame(&amp;mut self) {
        if jcall!(self.playerTimeDelayHelper).isTimeTNT() {
            if jcall!(self.features).isFeature(self.soundGameFeature.clone()) {
            }
        }
        self.base.processGame();
        jcall!(self.gamePerformanceInitUpdatePaintable).update();
    }
    

    // throws Exception
    pub fn processPlayingGame(&amp;mut self) {
        jcall!(self.gdNodeStatsFactory).reset();
        jcall!(self.musicManager).process();
        jcall!(self.gdGameInputProcessor).process(self.gameLayerManager.clone(), self.specialAnimation.clone());
        self.base.processPlayingGame();
        jcall!(self.specialAnimation).process();
        jcall!(self.gdNodeStatsFactory).log(self.stringBuilder.clone(), None /* Java this: a &amp;mut self method has no Rc of itself */);
    }
    

    pub fn nextSong(&amp;mut self, mut nextSongSound: Option&lt;Rc&lt;RefCell&lt;Sound&gt;&gt;&gt;, mut leftVolume: i32, mut rightVolume: i32) {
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
        { let java_arguments = (({ let java_field = jcall!(myCommandsFactory).PAUSE_COMMAND.clone(); java_field }).clone(),); self.addCommand(java_arguments.0) };
        { let java_arguments = (({ let java_field = jcall!(gameCommandsFactory).QUIT_COMMAND.clone(); java_field }).clone(),); self.addCommand(java_arguments.0) };
    }
    

    // throws Exception
    pub fn handleRawKey(&amp;mut self, mut keyCode: i32, mut deviceId: i32, mut repeated: bool) {
    }
    

    pub fn addKeyInputListener(&amp;mut self, mut playerGameInput: Option&lt;Rc&lt;RefCell&lt;PlayerGameInput&gt;&gt;&gt;) {
        { let java_arguments = (playerGameInput.clone(),); self.base.addKeyInputListener(java_arguments.0) };
        jcall!({ let java_receiver = self.downKeyEventHandler.clone(); let java_arguments = (jcall!(playerGameInput).getPlayerInputId(),); let java_result = jcall!(java_receiver).getInstanceForPlayer(java_arguments.0); java_result }).addListenerSingleThreaded(playerGameInput.clone());
        jcall!({ let java_receiver = self.upKeyEventHandler.clone(); let java_arguments = (jcall!(playerGameInput).getPlayerInputId(),); let java_result = jcall!(java_receiver).getInstanceForPlayer(java_arguments.0); java_result }).addListenerSingleThreaded(playerGameInput.clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    }
    

    pub fn removeAllGameKeyInputListenersOnBuild(&amp;mut self) {
    }
    

    pub fn removeKeyInputListener(&amp;mut self, mut playerGameInput: Option&lt;Rc&lt;RefCell&lt;PlayerGameInput&gt;&gt;&gt;) {
        { let java_arguments = (playerGameInput.clone(),); self.base.removeKeyInputListener(java_arguments.0) };
        jcall!(self.downKeyEventHandler).removeListener(playerGameInput.clone());
        jcall!(self.upKeyEventHandler).removeListener(playerGameInput.clone());
    }
    

    pub fn setRunning(&amp;mut self, mut running: bool) {
        { let java_arguments = (running.clone(),); self.base.setRunning(java_arguments.0) };
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut features: Option&lt;Rc&lt;RefCell&lt;Features&gt;&gt;&gt; = Features::getInstance();
            if (jcall!(features).isDefault(({ let java_field = jcall!(OpenGLFeatureFactory::getInstance()).OPENGL.clone(); java_field }).clone()) || J2MEUtil::isHTML()) &amp;&amp; !running {
                let mut currentDisplayableFactory: Option&lt;Rc&lt;RefCell&lt;CurrentDisplayableFactory&gt;&gt;&gt; = CurrentDisplayableFactory::getInstance();
                jcall!(currentDisplayableFactory).clearRunnable();
                self.end();
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, SET_RUNNING.clone(), e.clone());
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
            jcall!(self.specialAnimation).reset();
            jcall!(GDGameGlobals::GDGameGlobals::getInstance()).reset();
            jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).END.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).END.clone(); java_field }).clone());
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).END.clone(); java_field }).clone(), e.clone());
            }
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



pub struct GDGamePhase1CanvasAnonymous1 {
    pub base: Paintable,
    pub specialAnimation: Option&lt;Rc&lt;RefCell&lt;SpecialAnimation&gt;&gt;&gt;,
    pub jouter: *mut GDGamePhase1Canvas,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GDGamePhase1Canvas&gt;&gt;&gt;,
}


impl GDGamePhase1CanvasAnonymous1 {

    pub fn new_struct(jouter: *mut GDGamePhase1Canvas, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GDGamePhase1Canvas&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: Paintable::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            specialAnimation: None,
        };
        this.specialAnimation = GD0SpecialAnimation::GD0SpecialAnimation::getInstance();
        this
    }

    pub fn new(jouter: *mut GDGamePhase1Canvas, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GDGamePhase1Canvas&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
        

        pub fn paint(&amp;mut self, mut graphics: Option&lt;Rc&lt;RefCell&lt;Graphics&gt;&gt;&gt;) {
            jcall!(self.specialAnimation).paintXY(graphics.clone(), 0, 0);
        }
        

        pub fn paintThreed(&amp;mut self, mut graphics: Option&lt;Rc&lt;RefCell&lt;Graphics&gt;&gt;&gt;) {
            jcall!(self.specialAnimation).paintThreedXYZ(graphics.clone(), 0, 0, 0);
        }
}
impl std::ops::Deref for GDGamePhase1CanvasAnonymous1 {
    type Target = Paintable;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDGamePhase1CanvasAnonymous1 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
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
// use crate::javax::microedition::lcdui::CommandListener::CommandListener;
// use crate::javax::microedition::lcdui::Font::Font;
// use crate::javax::microedition::lcdui::Graphics::Graphics;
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
    pub imageCache: Option&lt;Rc&lt;RefCell&lt;ImageCache&gt;&gt;&gt;,
    pub GD_LAYOUT_COLOR: String,
    pub WAIT: i32,
    pub portion: i32,
    pub gdResources: Option&lt;Rc&lt;RefCell&lt;GDResources&gt;&gt;&gt;,
    pub gdNodeStatsFactory: Option&lt;Rc&lt;RefCell&lt;BaseGDNodeStats&gt;&gt;&gt;,
    pub stringBuilder: Option&lt;Rc&lt;RefCell&lt;StringMaker&gt;&gt;&gt;,
    pub specialAnimation: Option&lt;Rc&lt;RefCell&lt;SpecialAnimation&gt;&gt;&gt;,
    pub tileLayerPaintable: Option&lt;Rc&lt;RefCell&lt;dyn PaintableInterface&gt;&gt;&gt;,
    pub gdGameInputProcessor: Option&lt;Rc&lt;RefCell&lt;GDGameInputProcessor&gt;&gt;&gt;,
    pub downKeyEventHandler: Option&lt;Rc&lt;RefCell&lt;DownKeyEventHandler&gt;&gt;&gt;,
    pub upKeyEventHandler: Option&lt;Rc&lt;RefCell&lt;UpKeyEventHandler&gt;&gt;&gt;,
    pub smallIntegerSingletonFactory: Option&lt;Rc&lt;RefCell&lt;SmallIntegerSingletonFactory&gt;&gt;&gt;,
    pub musicManager: Option&lt;Rc&lt;RefCell&lt;MusicManager&gt;&gt;&gt;,
    pub abeClientInformation: Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;,
    pub initGameProcessor: Option&lt;Rc&lt;RefCell&lt;InitGameProcessor&gt;&gt;&gt;,
    pub gamePerformanceInitUpdatePaintable: Option&lt;Rc&lt;RefCell&lt;InitUpdatePaintable&gt;&gt;&gt;,
    pub gyroOrientationSensor: Option&lt;Rc&lt;RefCell&lt;AllBinaryOrientationSensor&gt;&gt;&gt;,
    pub accelerometerOrientationSensor: Option&lt;Rc&lt;RefCell&lt;AllBinaryOrientationSensor&gt;&gt;&gt;,
    pub playerTimeDelayHelper: Option&lt;Rc&lt;RefCell&lt;TimeDelayHelper&gt;&gt;&gt;,
    pub primaryPlayerQueue: Option&lt;Rc&lt;RefCell&lt;PlayerQueue&gt;&gt;&gt;,
    pub secondaryPlayerQueue: Option&lt;Rc&lt;RefCell&lt;PlayerQueue&gt;&gt;&gt;,
    pub features: Option&lt;Rc&lt;RefCell&lt;Features&gt;&gt;&gt;,
    pub soundGameFeature: Option&lt;Rc&lt;RefCell&lt;GameFeature&gt;&gt;&gt;,
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>}


impl GDGameTitleCanvas {
    

    pub fn new_struct(mut abeClientInformation: Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;, mut commandListener: Option&lt;Rc&lt;RefCell&lt;CommandListener&gt;&gt;&gt;, mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: CombatGameCanvas::new_struct5(commandListener.clone(), allBinaryGameLayerManager.clone(), NoHighScoresFactory::getInstance(), GDGameStaticInitializerFactory::new(), false),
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
        };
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
        this.tileLayerPaintable = NullPaintable::getInstance();
        this.gdGameInputProcessor = GDGameInputProcessor::new();
        this.downKeyEventHandler = DownKeyEventHandler::getInstance();
        this.upKeyEventHandler = UpKeyEventHandler::getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
        this.gamePerformanceInitUpdatePaintable = GamePerformanceInitUpdatePaintable::new();
        this.gyroOrientationSensor = GyroSensorFactory::getInstance();
        this.accelerometerOrientationSensor = AccelerometerSensorFactory::getInstance();
        this.playerTimeDelayHelper = TimeDelayHelper::new(2000);
        this.primaryPlayerQueue = PrimaryPlayerQueueFactory::getInstance();
        this.secondaryPlayerQueue = SecondaryPlayerQueueFactory::getInstance();
        this.features = Features::getInstance();
        this.soundGameFeature = ({ let java_field = jcall!(GameFeatureFactory::getInstance()).SOUND.clone(); java_field }).clone();
        // super(...) is in the struct literal above
        jcall!(this.imageCache).initProgress();
        let mut resourceStringArray: Vec&lt;String&gt; = ({ let java_field = jcall!(this.gdResources).resourceStringArray.clone(); java_field }).clone();
        jcall!(this.gdResources).currentLayoutRequiredTotal = (resourceStringArray.len() as i32).clone();
        this.abeClientInformation = abeClientInformation.clone();
        this.musicManager = { let java_value = (MusicManagerFactory::createMusicManager(({ let java_field = jcall!(GD1GameMusicFactory::getInstance()).soundList.clone(); java_field }).clone())).clone(); java_value };
        this.cleanupGame();
        jcall!(LayerManagerEventHandler::getInstance()).addListener(GroupLayerManagerListener::getInstance());
        let mut backgroundBasicColor: Option&lt;Rc&lt;RefCell&lt;BasicColor&gt;&gt;&gt; = { let java_receiver = this.smallBasicColorCacheFactory.clone(); let java_arguments = (jcall!(this.basicColorUtil).getARGB(255, 209, 209, 209),); let java_result = jcall!(java_receiver).getAndOrCreate(java_arguments.0); java_result };
        let mut foregroundBasicColor: Option&lt;Rc&lt;RefCell&lt;BasicColor&gt;&gt;&gt; = { let java_receiver = this.smallBasicColorCacheFactory.clone(); let java_arguments = (jcall!(this.basicColorUtil).getARGB(255, 255 - ({ let java_field = jcall!(backgroundBasicColor).red.clone(); java_field }), 255 - ({ let java_field = jcall!(backgroundBasicColor).green.clone(); java_field }), 255 - ({ let java_field = jcall!(backgroundBasicColor).blue.clone(); java_field })),); let java_result = jcall!(java_receiver).getAndOrCreate(java_arguments.0); java_result };
        jcall!(this.gameLayerManager).setBackgroundBasicColor(backgroundBasicColor.clone());
        jcall!(this.gameLayerManager).setForegroundBasicColor(foregroundBasicColor.clone());
        this
    }

    pub fn new(mut abeClientInformation: Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;, mut commandListener: Option&lt;Rc&lt;RefCell&lt;CommandListener&gt;&gt;&gt;, mut allBinaryGameLayerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Some(Rc::new(RefCell::new(Self::new_struct(abeClientInformation.clone(), commandListener.clone(), allBinaryGameLayerManager.clone()))));
        jcall!(this).initGameProcessor = InitGameProcessor::new((|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()));
            let mut resourceStringArray: Vec&lt;String&gt; = ({ let java_field = jcall!(jcall!(this).gdResources).resourceStringArray.clone(); java_field }).clone();
            let mut backgroundBasicColor: Option&lt;Rc&lt;RefCell&lt;BasicColor&gt;&gt;&gt; = { let java_receiver = jcall!(this).smallBasicColorCacheFactory.clone(); let java_arguments = (jcall!(jcall!(this).basicColorUtil).getARGB(255, 209, 209, 209),); let java_result = jcall!(java_receiver).getAndOrCreate(java_arguments.0); java_result };
            let mut foregroundBasicColor: Option&lt;Rc&lt;RefCell&lt;BasicColor&gt;&gt;&gt; = { let java_receiver = jcall!(this).smallBasicColorCacheFactory.clone(); let java_arguments = (jcall!(jcall!(this).basicColorUtil).getARGB(255, 255 - ({ let java_field = jcall!(backgroundBasicColor).red.clone(); java_field }), 255 - ({ let java_field = jcall!(backgroundBasicColor).green.clone(); java_field }), 255 - ({ let java_field = jcall!(backgroundBasicColor).blue.clone(); java_field })),); let java_result = jcall!(java_receiver).getAndOrCreate(java_arguments.0); java_result };
        this
    }
    

    pub fn getInGameMenuBehavior(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;BaseMenuBehavior&gt;&gt;&gt; {
        return BaseMenuBehavior::getInstance();
    }
    

    pub fn setProcessGameProcessorInit(&amp;mut self) {
        if jcall!(ProgressCanvasFactory::getInstance()).isInGame() {
            self.setProcessGameProcessor(GameProcessor::new(None /* Java this: a &amp;mut self method has no Rc of itself */));
            if match (&amp;self.getMainStateProcessor(), &amp;self.initGameProcessor) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                if match (&amp;self.getGameState(), &amp;({ let java_field = jcall!(self.gameStateFactory).PLAYING_GAME_STATE.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
                    { let java_arguments = (self.getProcessGameProcessor(),); self.setMainStateProcessor(java_arguments.0) };
                }
            }
        } else {
            { let java_arguments = (self.initGameProcessor.clone(),); self.setProcessGameProcessor(java_arguments.0) };
        }
    }
    

    pub fn setPlayingGameState(&amp;mut self) {
        { let java_arguments = (self.WAIT.clone(),); self.setWait(java_arguments.0) };
        self.setGameSpecificPaintableP(GDGameTitleCanvasAnonymous1::new(self as *const Self as *mut Self, None));
    }
    

    pub fn open(&amp;mut self) {
        self.base.open();
        jcall!(self.specialAnimation).open();
    }
    

    pub fn close(&amp;mut self) {
        self.base.close();
        jcall!(self.specialAnimation).close();
    }
    

    pub fn initSpecialPaint(&amp;mut self) {
        self.base.initSpecialPaint();
        jcall!(GameNotificationEventHandler::getInstance()).enabled = false;
        { let java_arguments = (NullInitUpdatePaintable::getInstance(),); self.setStartIntermissionPaintable(java_arguments.0) };
    }
    

    // throws Exception
    pub fn mediaInit(&amp;mut self) {
        jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).START.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, String::from("mediaInit"));
        AllBinaryMediaManager::init(GDGameSoundsFactory::getInstance());
    }
    

    // throws Exception
    pub fn updateTouch(&amp;mut self) {
        let mut gameInfo: Option&lt;Rc&lt;RefCell&lt;GameInfo&gt;&gt;&gt; = jcall!(self.gameLayerManager).getGameInfo();
    }
    

    // throws Exception
    // synchronized
    pub fn initConfigurable(&amp;mut self, mut abeClientInformation: Option&lt;Rc&lt;RefCell&lt;dyn AbeClientInformationInterface&gt;&gt;&gt;) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut progressCanvas: Option&lt;Rc&lt;RefCell&lt;ProgressCanvas&gt;&gt;&gt; = ProgressCanvasFactory::getInstance();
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

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, String::from("initConfigurable"), e.clone());
            }
        }
    }
    

    // throws Exception
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>    pub fn threadInit(&amp;mut self) {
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
                let mut progressCanvas: Option&lt;Rc&lt;RefCell&lt;ProgressCanvas&gt;&gt;&gt; = ProgressCanvasFactory::getInstance();
                jcall!(progressCanvas).addNormalPortion(self.portion.clone(), String::from("Main Processors"));
                { let java_arguments = (self.WAIT.clone(),); self.setWait(java_arguments.0) };
                self.loadState();
                let mut list: Option&lt;Rc&lt;RefCell&lt;BasicArrayList&gt;&gt;&gt; = BasicArrayListD::new();
                let mut features: Option&lt;Rc&lt;RefCell&lt;Features&gt;&gt;&gt; = Features::getInstance();
                let mut gameFeatureFactory: Option&lt;Rc&lt;RefCell&lt;GameFeatureFactory&gt;&gt;&gt; = GameFeatureFactory::getInstance();
                if jcall!(features).isFeature(({ let java_field = jcall!(gameFeatureFactory).ARTIFICIAL_INTELLEGENCE_PROCESSOR.clone(); java_field }).clone()) {
                    jcall!(list).add(OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer::new());
                }
                if jcall!(features).isFeature(({ let java_field = jcall!(gameFeatureFactory).GAME_INPUT_LAYER_PROCESSOR.clone(); java_field }).clone()) {
                    jcall!(list).add(OptimizedGameInputLayerProcessorForCollidableLayer::new());
                }
                if jcall!(features).isFeature(({ let java_field = jcall!(gameFeatureFactory).TICKABLE_LAYER_PROCESSOR.clone(); java_field }).clone()) {
                    jcall!(list).add(OptimizedTickableLayerProcessor::new());
                }
                jcall!(self.gameLayerManager).setLayerProcessorList(list.clone());
                jcall!(progressCanvas).addNormalPortion(self.portion.clone(), String::from("Initializing Game"));
            }
            { let java_arguments = (jcall!(self.gdGameInputProcessor).getPlayerGameInput(),); self.addPlayerGameInput(java_arguments.0) };
            self.buildGame(false);
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, String::from("_init"), e.clone());
            }
        }
    }
    

    // throws Exception
    pub fn buildGame(&amp;mut self, mut isProgress: bool) {
        self.specialAnimation = { let java_value = (GD1SpecialAnimation::GD1SpecialAnimation::getInstance(None /* Java this: a &amp;mut self method has no Rc of itself */, self.gameLayerManager.clone())).clone(); java_value };
        self.setPlayingGameState();
        { let java_arguments = (jcall!(jcall!(self.gameLayerManager).getGameInfo()).getCurrentLevel(),); self.loadResources(java_arguments.0) };
        let mut progressCanvas: Option&lt;Rc&lt;RefCell&lt;ProgressCanvas&gt;&gt;&gt; = ProgressCanvasFactory::getInstance();
        let mut portion: i32 = 30;
        if isProgress &amp;&amp; self.isMainCanvas() {
            jcall!(progressCanvas).start();
            jcall!(self.getCustomCommandListener()).commandAction(({ let java_field = jcall!(MyCommandsFactory::getInstance()).SET_DISPLAYABLE.clone(); java_field }).clone(), progressCanvas.clone());
            portion = 4;
        }
        jcall!(PrimaryPlayerQueueFactory::getInstance()).clear();
        jcall!(SecondaryPlayerQueueFactory::getInstance()).clear();
        if !self.isRunning() {
            return;
        }
        jcall!(progressCanvas).addNormalPortion(self.portion.clone(), String::from("Building Game Level"));
        let mut layerManager: Option&lt;Rc&lt;RefCell&lt;AllBinaryGameLayerManager&gt;&gt;&gt; = self.getLayerManager();
        jcall!(GDGameTitleLevelBuilder::new(layerManager.clone())).build();
        jcall!(progressCanvas).addNormalPortion(self.portion.clone(), String::from("Set Background"));
        if !self.isRunning() {
            return;
        }
        jcall!(progressCanvas).addNormalPortion(self.portion.clone(), String::from("Ending Custom Build"));
        if !match (&amp;jcall!(jcall!(self.gameLayerManager).getGameInfo()).getGameType(), &amp;({ let java_field = jcall!(GameTypeFactory::getInstance()).BOT.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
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
            { let java_arguments = (self.getProcessGameProcessor(),); self.setMainStateProcessor(java_arguments.0) };
        } else if match (&amp;self.getGameState(), &amp;({ let java_field = jcall!(intermissionFactory).WAIT_LEVEL_INTERMISSION_GAME_STATE.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } || match (&amp;self.getGameState(), &amp;({ let java_field = jcall!(intermissionFactory).SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } || match (&amp;self.getGameState(), &amp;({ let java_field = jcall!(intermissionFactory).SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE.clone(); java_field })) { (Some(left), Some(right)) =&gt; std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) =&gt; true, _ =&gt; false } {
        } else {
            { let java_arguments = (self.getProcessGameProcessor(),); self.setMainStateProcessor(java_arguments.0) };
        }
    }
    

    pub fn draw(&amp;mut self, mut graphics: Option&lt;Rc&lt;RefCell&lt;Graphics&gt;&gt;&gt;) {
        self.clear(graphics.clone());
        { let java_receiver = self.basicSetColorUtil.clone(); let java_arguments = (graphics.clone(), jcall!(self.gameLayerManager).getForegroundBasicColor(),); jcall!(java_receiver).setBasicColorP(java_arguments.0, java_arguments.1); };
        jcall!(self.tileLayerPaintable).paint(graphics.clone());
        jcall!(self.gameLayerManager).paint(graphics.clone(), 0, 0);
        jcall!(self.nonBotPaintable).paint(graphics.clone());
        jcall!(self.gameSpecificPaintable).paint(graphics.clone());
        jcall!(self.touchPaintable).paint(graphics.clone());
        jcall!(self.screenCapture).saveFrame();
        jcall!(self.getTouchPaintableP()).paint(graphics.clone());
    }
    

    // throws Exception
    pub fn processGame(&amp;mut self) {
        if jcall!(self.playerTimeDelayHelper).isTimeTNT() {
            if jcall!(self.features).isFeature(self.soundGameFeature.clone()) {
            }
        }
        self.base.processGame();
        jcall!(self.gamePerformanceInitUpdatePaintable).update();
    }
    

    // throws Exception
    pub fn processPlayingGame(&amp;mut self) {
        jcall!(self.gdNodeStatsFactory).reset();
        jcall!(self.musicManager).process();
        jcall!(self.gdGameInputProcessor).process(self.gameLayerManager.clone(), self.specialAnimation.clone());
        self.base.processPlayingGame();
        jcall!(self.specialAnimation).process();
        jcall!(self.gdNodeStatsFactory).log(self.stringBuilder.clone(), None /* Java this: a &amp;mut self method has no Rc of itself */);
    }
    

    pub fn nextSong(&amp;mut self, mut nextSongSound: Option&lt;Rc&lt;RefCell&lt;Sound&gt;&gt;&gt;, mut leftVolume: i32, mut rightVolume: i32) {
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
        { let java_arguments = (({ let java_field = jcall!(myCommandsFactory).PAUSE_COMMAND.clone(); java_field }).clone(),); self.addCommand(java_arguments.0) };
        { let java_arguments = (({ let java_field = jcall!(gameCommandsFactory).QUIT_COMMAND.clone(); java_field }).clone(),); self.addCommand(java_arguments.0) };
    }
    

    // throws Exception
    pub fn handleRawKey(&amp;mut self, mut keyCode: i32, mut deviceId: i32, mut repeated: bool) {
    }
    

    pub fn addKeyInputListener(&amp;mut self, mut playerGameInput: Option&lt;Rc&lt;RefCell&lt;PlayerGameInput&gt;&gt;&gt;) {
        { let java_arguments = (playerGameInput.clone(),); self.base.addKeyInputListener(java_arguments.0) };
        jcall!({ let java_receiver = self.downKeyEventHandler.clone(); let java_arguments = (jcall!(playerGameInput).getPlayerInputId(),); let java_result = jcall!(java_receiver).getInstanceForPlayer(java_arguments.0); java_result }).addListenerSingleThreaded(playerGameInput.clone());
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>        jcall!({ let java_receiver = self.upKeyEventHandler.clone(); let java_arguments = (jcall!(playerGameInput).getPlayerInputId(),); let java_result = jcall!(java_receiver).getInstanceForPlayer(java_arguments.0); java_result }).addListenerSingleThreaded(playerGameInput.clone());
    }
    

    pub fn removeKeyInputListener(&amp;mut self, mut playerGameInput: Option&lt;Rc&lt;RefCell&lt;PlayerGameInput&gt;&gt;&gt;) {
        { let java_arguments = (playerGameInput.clone(),); self.base.removeKeyInputListener(java_arguments.0) };
        jcall!(self.downKeyEventHandler).removeListener(playerGameInput.clone());
        jcall!(self.upKeyEventHandler).removeListener(playerGameInput.clone());
    }
    

    pub fn setRunning(&amp;mut self, mut running: bool) {
        { let java_arguments = (running.clone(),); self.base.setRunning(java_arguments.0) };
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut features: Option&lt;Rc&lt;RefCell&lt;Features&gt;&gt;&gt; = Features::getInstance();
            if (jcall!(features).isDefault(({ let java_field = jcall!(OpenGLFeatureFactory::getInstance()).OPENGL.clone(); java_field }).clone()) || J2MEUtil::isHTML()) &amp;&amp; !running {
                let mut currentDisplayableFactory: Option&lt;Rc&lt;RefCell&lt;CurrentDisplayableFactory&gt;&gt;&gt; = CurrentDisplayableFactory::getInstance();
                jcall!(currentDisplayableFactory).clearRunnable();
                self.end();
            }
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, SET_RUNNING.clone(), e.clone());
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
            jcall!(self.specialAnimation).reset();
            jcall!(GDGameGlobals::GDGameGlobals::getInstance()).reset();
            jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).END.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).END.clone(); java_field }).clone());
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), None /* Java this: a &amp;mut self method has no Rc of itself */, ({ let java_field = jcall!(self.commonStrings).END.clone(); java_field }).clone(), e.clone());
            }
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



pub struct GDGameTitleCanvasAnonymous1 {
    pub base: Paintable,
    pub specialAnimation: Option&lt;Rc&lt;RefCell&lt;SpecialAnimation&gt;&gt;&gt;,
    pub jouter: *mut GDGameTitleCanvas,
    pub jouter_rc: Option&lt;Rc&lt;RefCell&lt;GDGameTitleCanvas&gt;&gt;&gt;,
}


impl GDGameTitleCanvasAnonymous1 {

    pub fn new_struct(jouter: *mut GDGameTitleCanvas, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GDGameTitleCanvas&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            base: Paintable::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            specialAnimation: None,
        };
        this.specialAnimation = GD1SpecialAnimation::GD1SpecialAnimation::getInstance();
        this
    }

    pub fn new(jouter: *mut GDGameTitleCanvas, jouter_rc: Option&lt;Rc&lt;RefCell&lt;GDGameTitleCanvas&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone()))))
    }
        

        pub fn paint(&amp;mut self, mut graphics: Option&lt;Rc&lt;RefCell&lt;Graphics&gt;&gt;&gt;) {
            jcall!(self.specialAnimation).paintXY(graphics.clone(), 0, 0);
        }
        

        pub fn paintThreed(&amp;mut self, mut graphics: Option&lt;Rc&lt;RefCell&lt;Graphics&gt;&gt;&gt;) {
            jcall!(self.specialAnimation).paintThreedXYZ(graphics.clone(), 0, 0, 0);
        }
}
impl std::ops::Deref for GDGameTitleCanvasAnonymous1 {
    type Target = Paintable;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDGameTitleCanvasAnonymous1 {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



</xsl:text>
</xsl:template>
</xsl:stylesheet>
