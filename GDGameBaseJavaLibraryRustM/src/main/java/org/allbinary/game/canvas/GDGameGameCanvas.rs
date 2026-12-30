//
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
use crate::javax::microedition::lcdui::NullCommandListener::NullCommandListener;
use crate::org::allbinary::game::init::GDGameStaticInitializerFactory::GDGameStaticInitializerFactory;
use crate::org::allbinary::game::state::GameStateFactory::GameStateFactory;
use crate::org::allbinary::input::accelerometer::AccelerometerSensorFactory::AccelerometerSensorFactory;
use crate::org::allbinary::input::gyro::AllBinaryOrientationSensor::AllBinaryOrientationSensor;
use crate::org::allbinary::input::gyro::GyroSensorFactory::GyroSensorFactory;
use crate::org::allbinary::media::audio::GDGameSoundsFactory::GDGameSoundsFactory;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::ai::OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer::OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer;
use crate::org::allbinary::game::GameInfo::GameInfo;
use crate::org::allbinary::game::GameTypeFactory::GameTypeFactory;
use crate::org::allbinary::game::IntermissionFactory::IntermissionFactory;
use crate::org::allbinary::game::collision::OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer::OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer;
use crate::org::allbinary::game::combat::canvas::CombatGameCanvas::CombatGameCanvas;
use crate::org::allbinary::game::configuration::GameSpeed::GameSpeed;
use crate::org::allbinary::game::configuration::event::ChangedGameFeatureListener::ChangedGameFeatureListener;
use crate::org::allbinary::game::configuration::feature::Features::Features;
use crate::org::allbinary::game::configuration::feature::GameFeature::GameFeature;
use crate::org::allbinary::game::configuration::feature::GameFeatureFactory::GameFeatureFactory;
use crate::org::allbinary::game::configuration::feature::TouchFeatureFactory::TouchFeatureFactory;
use crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas;
use crate::org::allbinary::game::displayable::canvas::GamePerformanceInitUpdatePaintable::GamePerformanceInitUpdatePaintable;
use crate::org::allbinary::game::displayable::canvas::StartIntermissionPaintable::StartIntermissionPaintable;
use crate::org::allbinary::game::input::OptimizedGameInputLayerProcessorForCollidableLayer::OptimizedGameInputLayerProcessorForCollidableLayer;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::layer::PlayerGameInputGameLayer::PlayerGameInputGameLayer;
use crate::org::allbinary::game::layer::identification::GroupLayerManagerListener::GroupLayerManagerListener;
use crate::org::allbinary::game::score::BasicHighScoresFactory::BasicHighScoresFactory;
use crate::org::allbinary::game::state::GameState::GameState;
use crate::org::allbinary::game::tick::OptimizedTickableLayerProcessor::OptimizedTickableLayerProcessor;
use crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::ProgressCanvas;
use crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory::ProgressCanvasFactory;
use crate::org::allbinary::graphics::color::BasicColorFactory::BasicColorFactory;
use crate::org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::GameTickDisplayInfoSingleton;
use crate::org::allbinary::graphics::displayable::command::MyCommandsFactory::MyCommandsFactory;
use crate::org::allbinary::input::motion::button::BaseTouchInput::BaseTouchInput;
use crate::org::allbinary::input::motion::button::GDGameNeededTouchButtonsBuilder::GDGameNeededTouchButtonsBuilder;
use crate::org::allbinary::input::motion::button::GDGameTouchButtonsBuilder::GDGameTouchButtonsBuilder;
use crate::org::allbinary::logic::system::security::licensing::AbeClientInformationInterface::AbeClientInformationInterface;
use crate::org::allbinary::media::AllBinaryVibration::AllBinaryVibration;
use crate::org::allbinary::media::audio::AllBinaryMediaManager::AllBinaryMediaManager;
use crate::org::allbinary::media::audio::PlayerQueue::PlayerQueue;
use crate::org::allbinary::media::audio::PrimaryPlayerQueueFactory::PrimaryPlayerQueueFactory;
use crate::org::allbinary::media::audio::SecondaryPlayerQueueFactory::SecondaryPlayerQueueFactory;
use crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelper;
use crate::java::lang::Exception::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDGameGameCanvas {
    pub base: AllBinaryGameCanvas,
    pub WAIT: i32,
    pub portion: i32,
    pub abeClientInformation: Option<Rc<RefCell<dyn AbeClientInformationInterface>>>,
    pub gamePerformanceInitUpdatePaintable: Option<Rc<RefCell<GamePerformanceInitUpdatePaintable>>>,
    pub gyroOrientationSensor: Option<Rc<RefCell<dyn crate::org::allbinary::input::gyro::AllBinaryOrientationSensor::AllBinaryOrientationSensorDyn>>>,
    pub accelerometerOrientationSensor: Option<Rc<RefCell<dyn crate::org::allbinary::input::gyro::AllBinaryOrientationSensor::AllBinaryOrientationSensorDyn>>>,
    pub playerTimeDelayHelper: Option<Rc<RefCell<dyn crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelperDyn>>>,
    pub primaryPlayerQueue: Option<Rc<RefCell<PlayerQueue>>>,
    pub secondaryPlayerQueue: Option<Rc<RefCell<PlayerQueue>>>,
    pub features: Option<Rc<RefCell<Features>>>,
    pub soundGameFeature: Option<Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::GameFeature::GameFeatureDyn>>>,
}

impl crate::javax::microedition::lcdui::ItemStateListener::ItemStateListener for GDGameGameCanvas {
    fn itemStateChanged(&mut self, p1: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDQuestUI::ItemDyn>>>) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::itemStateChanged(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
}
impl crate::org::allbinary::game::state::GameStateCompositeInterface::GameStateCompositeInterface for GDGameGameCanvas {
    fn setGameState(&mut self, mut gameState: Option<Rc<RefCell<GameState>>>) { Self::setGameState(self, gameState) }
    fn getGameState(&mut self) -> Option<Rc<RefCell<crate::org::allbinary::game::state::GameState::GameState>>> { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getGameState(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
}
impl crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvasInterface::AllBinaryGameCanvasInterface for GDGameGameCanvas {
    fn getLayerManager(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn>>> { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getLayerManager(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
}
impl crate::org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface::GameCanvasRunnableInterface for GDGameGameCanvas {
    fn getTitle(&mut self) -> String { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getTitle(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn isInitialized(&mut self) -> bool { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::isInitialized(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn isPaused(&mut self) -> bool { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::isPaused(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn unPause(&mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::unPause(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn pause(&mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::pause(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn isHighScoreSubmitted(&mut self) -> bool { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::isHighScoreSubmitted(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn setHighScoreSubmitted(&mut self, p1: bool) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::setHighScoreSubmitted(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn processGameOver(&mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::processGameOver(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn isGameOver(&mut self) -> bool { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::isGameOver(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn initCommands(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::CommandListener::CommandListener>>>) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::initCommands(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn getCurrentStateHashtable(&mut self) -> Option<Rc<RefCell<crate::org::allbinary::util::ABHashtable::ABHashtable<crate::JavaObject, crate::JavaObject>>>> { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getCurrentStateHashtable(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn getLoadStateHashtable(&mut self) -> Option<Rc<RefCell<crate::org::allbinary::util::ABHashtable::ABHashtable<crate::JavaObject, crate::JavaObject>>>> { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getLoadStateHashtable(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn setLoadStateHashtable(&mut self, p1: Option<Rc<RefCell<crate::org::allbinary::util::ABHashtable::ABHashtable<crate::JavaObject, crate::JavaObject>>>>) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::setLoadStateHashtable(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn getType(&mut self) -> i32 { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getType(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
}
impl crate::org::allbinary::game::displayable::canvas::MenuListener::MenuListener for GDGameGameCanvas {
    fn open(&mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::open(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn close(&mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::close(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
}
impl crate::org::allbinary::game::input::GameKeyEventSourceInterface::GameKeyEventSourceInterface for GDGameGameCanvas {
    fn getSourceId(&mut self) -> i32 { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getSourceId(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
}
impl crate::org::allbinary::graphics::displayable::DisplayableInterface::DisplayableInterface for GDGameGameCanvas {
    fn addCommand(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Command::CommandDyn>>>) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::addCommand(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
    fn getHeight(&mut self) -> i32 { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::getHeight(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self)) }
    fn getWidth(&mut self) -> i32 { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::getWidth(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self)) }
    fn removeCommand(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Command::CommandDyn>>>) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::removeCommand(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
    fn setCommandListener(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::CommandListener::CommandListener>>>) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::setCommandListener(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
}
impl crate::org::allbinary::graphics::displayable::command::MyCommandInterface::MyCommandInterface for GDGameGameCanvas {
    fn addCommand(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Command::CommandDyn>>>) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::addCommand(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
    fn removeAllCommands(&mut self) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::removeAllCommands(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self)) }
}
impl crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface for GDGameGameCanvas {
    fn paint(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::paint(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn paintThreed(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::paintThreed(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
}
impl crate::org::allbinary::thread::RunnableInterface::RunnableInterface for GDGameGameCanvas {
    fn isRunning(&mut self) -> bool { crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvas::isRunning(crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn::as_RunnableCanvas_mut(self)) }
    fn setRunning(&mut self, p1: bool) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::setRunning(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn setThread(&mut self, p1: Option<Rc<RefCell<crate::java::lang::Thread::Thread>>>) { crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvas::setThread(crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn::as_RunnableCanvas_mut(self), p1) }
}
impl crate::org::allbinary::graphics::displayable::event::DisplayChangeEventListener::DisplayChangeEventListener for GDGameGameCanvas {
    fn onDisplayChangeEvent(&mut self, p1: Option<Rc<RefCell<crate::org::allbinary::graphics::displayable::event::DisplayChangeEvent::DisplayChangeEvent>>>) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::onDisplayChangeEvent(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
}
impl crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface for GDGameGameCanvas {
    fn onEvent(&mut self, p1: Option<Rc<RefCell<dyn crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObjectDyn>>>) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::onEvent(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
}
impl crate::Runnable for GDGameGameCanvas {
    fn run(&mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::run(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
}

impl GDGameGameCanvas {
    

    pub fn new_struct(mut abeClientInformation: Option<Rc<RefCell<dyn AbeClientInformationInterface>>>, mut commandListener: Option<Rc<RefCell<dyn CommandListener>>>, mut allBinaryGameLayerManager: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn>>>) -> Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct(abeClientInformation, commandListener, allBinaryGameLayerManager);
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&mut self, mut abeClientInformation: Option<Rc<RefCell<dyn AbeClientInformationInterface>>>, mut commandListener: Option<Rc<RefCell<dyn CommandListener>>>, mut allBinaryGameLayerManager: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn>>>) {
        let this: &mut Self = self;
    this.base.init_struct(commandListener.clone(), allBinaryGameLayerManager.clone(), { let java_argument = BasicHighScoresFactory::new(abeClientInformation.clone(), { let java_argument = GDGameSoftwareInfo::GDGameSoftwareInfo::getInstance(); java_argument }).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::score::HighScoresFactoryInterface::HighScoresFactoryInterface>>); java_argument }, GDGameStaticInitializerFactory::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::init::BasicBuildGameInitializerFactory::BasicBuildGameInitializerFactoryDyn>>), false);
        this.WAIT = jcall!(GameSpeed::getInstance()).getDelay();
        this.portion = 4;
        this.gamePerformanceInitUpdatePaintable = GamePerformanceInitUpdatePaintable::new();
        this.gyroOrientationSensor = GyroSensorFactory::getInstance();
        this.accelerometerOrientationSensor = AccelerometerSensorFactory::getInstance();
        this.playerTimeDelayHelper = TimeDelayHelper::new(2000).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::time::TimeDelayHelper::TimeDelayHelperDyn>>);
        this.primaryPlayerQueue = PrimaryPlayerQueueFactory::getInstance();
        this.secondaryPlayerQueue = SecondaryPlayerQueueFactory::getInstance();
        this.features = Features::getInstance();
        this.soundGameFeature = ({ let java_field = jcall!(GameFeatureFactory::getInstance()).SOUND.clone(); java_field }).clone();
        // super(...) is in the struct literal above
        this.abeClientInformation = abeClientInformation.clone();
    }

    pub fn new(mut abeClientInformation: Option<Rc<RefCell<dyn AbeClientInformationInterface>>>, mut commandListener: Option<Rc<RefCell<dyn CommandListener>>>, mut allBinaryGameLayerManager: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn>>>) -> Option<Rc<RefCell<Self>>> {
        let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
        unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct(abeClientInformation, commandListener, allBinaryGameLayerManager);
        this
    }
    

    pub fn initSpecialPaint(&mut self) {
        self.base.initSpecialPaint();
        { let java_arguments = (GDStartIntermissionPaintable::new(self as *const Self as *mut Self, crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::canvas::GDGameGameCanvas::GDGameGameCanvas>(crate::java::lang::JavaSelf::java_self_address(&*self)), crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&*self))).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::graphics::paint::InitUpdatePaintable::InitUpdatePaintableDyn>>),); self.setStartIntermissionPaintable(java_arguments.0) };
    }
    

    // throws Exception
    pub fn mediaInit(&mut self) {
        jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).START.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::<Self>())), String::from("mediaInit"));
        AllBinaryMediaManager::init({ let java_argument = GDGameSoundsFactory::getInstance(); java_argument });
    }
    

    // throws Exception
    pub fn updateTouch(&mut self) {
        let mut gameInfo: Option<Rc<RefCell<GameInfo>>> = jcall!(self.gameLayerManager).getGameInfo();
        if !match (&jcall!(gameInfo).getGameType(), &({ let java_field = jcall!(GameTypeFactory::getInstance()).BOT.clone(); java_field })) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            let mut nextTouchInputFactory: Option<Rc<RefCell<dyn crate::org::allbinary::input::motion::button::BaseTouchInput::BaseTouchInputDyn>>> = GDGameTouchButtonsBuilder::getInstance({ let java_argument = self.getSensorGameUpdateProcessor(); java_argument });
            if jcall!(Features::getInstance()).isFeature(({ let java_field = jcall!(TouchFeatureFactory::getInstance()).AUTO_HIDE_SHOW_SCREEN_BUTTONS.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>)) {
                if ({ let java_value = jcall!(gameInfo).getCurrentLevel(); java_value }) - self.getStartLevel() >= 1 {
                    nextTouchInputFactory = { let java_value = (GDGameNeededTouchButtonsBuilder::getInstance({ let java_argument = self.getSensorGameUpdateProcessor(); java_argument })).clone(); java_value };
                }
            }
            self.updateCurrentTouchInputFactory(nextTouchInputFactory.clone());
        }
    }
    

    // throws Exception
    // synchronized
    pub fn initConfigurable(&mut self, mut abeClientInformation: Option<Rc<RefCell<dyn AbeClientInformationInterface>>>) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut progressCanvas: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::ProgressCanvasDyn>>> = ProgressCanvasFactory::getInstance();
            if jcall!(ChangedGameFeatureListener::getInstance()).isChanged() {
                { let java_arguments = (abeClientInformation.clone(),); self.base.initConfigurable(java_arguments.0) };
                jcall!(progressCanvas).addNormalPortion(self.portion.clone(), String::from("Group Manager"));
                jcall!(GroupLayerManagerListener::getInstance()).init(3);
                AllBinaryVibration::init();
                jcall!(ChangedGameFeatureListener::getInstance()).setChanged(false);
                if !self.isRunning() {
                    return;
                }
            } else {
                jcall!(progressCanvas).addNormalPortion(4, String::from("Skipping Configurable"));
            }
        })) {
            Ok(_) => {}
            Err(e) => {
            let e: String = crate::java::lang::Exception::java_panic_message(&e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::<Self>())), String::from("initConfigurable"), crate::java_into_object(e.clone()));
            }
        }
    }
    

    // throws Exception
    pub fn threadInit(&mut self) {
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
                let mut progressCanvas: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::ProgressCanvasDyn>>> = ProgressCanvasFactory::getInstance();
                jcall!(progressCanvas).addNormalPortion(self.portion.clone(), String::from("Main Processors"));
                { let java_arguments = (self.WAIT.clone(),); self.setWait(java_arguments.0) };
                self.loadState();
                let mut list: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
                let mut features: Option<Rc<RefCell<Features>>> = Features::getInstance();
                let mut gameFeatureFactory: Option<Rc<RefCell<GameFeatureFactory>>> = GameFeatureFactory::getInstance();
                if jcall!(features).isFeature(({ let java_field = jcall!(gameFeatureFactory).ARTIFICIAL_INTELLEGENCE_PROCESSOR.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>)) {
                    { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer::new()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(list), java_arguments.0) };
                }
                if jcall!(features).isFeature(({ let java_field = jcall!(gameFeatureFactory).GAME_INPUT_LAYER_PROCESSOR.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>)) {
                    { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(OptimizedGameInputLayerProcessorForCollidableLayer::new()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(list), java_arguments.0) };
                }
                if jcall!(features).isFeature(({ let java_field = jcall!(gameFeatureFactory).COLLIDABLE_INTERFACE_LAYER_PROCESSOR.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>)) {
                    { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer::new()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(list), java_arguments.0) };
                }
                if jcall!(features).isFeature(({ let java_field = jcall!(gameFeatureFactory).TICKABLE_LAYER_PROCESSOR.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>)) {
                    { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(OptimizedTickableLayerProcessor::new()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(list), java_arguments.0) };
                }
                jcall!(self.gameLayerManager).setLayerProcessorList(list.clone());
                jcall!(progressCanvas).addNormalPortion(self.portion.clone(), String::from("Initializing Game"));
            }
            self.buildGameInit(false);
        })) {
            Ok(_) => {}
            Err(e) => {
            let e: String = crate::java::lang::Exception::java_panic_message(&e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::<Self>())), String::from("_init"), crate::java_into_object(e.clone()));
            }
        }
    }
    

    // throws Exception
    pub fn buildGameInit(&mut self, mut isProgress: bool) {
        { let java_arguments = ({ let java_argument = jcall!({ let receiver = jcall!(self.gameLayerManager).getGameInfo(); receiver }).getCurrentLevel(); java_argument },); self.loadResources(java_arguments.0) };
        let mut progressCanvas: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::ProgressCanvasDyn>>> = ProgressCanvasFactory::getInstance();
        let mut portion: i32 = 30;
        if isProgress && self.isMainCanvas() {
            { let java_arguments = (); crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::ProgressCanvasDyn::start(jcall!(progressCanvas)) };
            jcall!(self.getCustomCommandListener()).commandAction(({ let java_field = jcall!(MyCommandsFactory::getInstance()).SET_DISPLAYABLE.clone(); java_field }).clone(), progressCanvas.clone().map(|reference| reference as Rc<RefCell<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>>));
            portion = 4;
        }
        jcall!(PrimaryPlayerQueueFactory::getInstance()).clear();
        jcall!(SecondaryPlayerQueueFactory::getInstance()).clear();
        jcall!(self.gameLayerManager).cleanup();
        if !self.isRunning() {
            return;
        }
        jcall!(progressCanvas).addNormalPortion(self.portion.clone(), String::from("Building Game Level"));
        jcall!(progressCanvas).addNormalPortion(self.portion.clone(), String::from("Set Background"));
        if !self.isRunning() {
            return;
        }
        { let java_arguments = (PlayerGameInputGameLayer::new(0).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>),); crate::org::allbinary::layer::LayerManager::LayerManagerDyn::append(jcall!(self.gameLayerManager), java_arguments.0) };
        jcall!(progressCanvas).addNormalPortion(self.portion.clone(), String::from("Ending Custom Build"));
        if !match (&jcall!({ let receiver = jcall!(self.gameLayerManager).getGameInfo(); receiver }).getGameType(), &({ let java_field = jcall!(GameTypeFactory::getInstance()).BOT.clone(); java_field })) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
        }
        { let java_arguments = (self.portion.clone(),); self.base.buildGame(java_arguments.0) };
        jcall!(self.getStartIntermissionInterface()).setEnabled(true);
        jcall!(self.getEndLevelIntermissionInterface()).setEnabled(false);
        { let java_arguments = (({ let java_field = jcall!(self.gameStateFactory).PLAYING_GAME_STATE.clone(); java_field }).clone(),); self.setGameState(java_arguments.0) };
    }
    

    // throws Exception
    pub fn setGameState(&mut self, mut gameState: Option<Rc<RefCell<GameState>>>) {
        { let java_arguments = (gameState.clone(),); self.base.setGameState(java_arguments.0) };
        let mut intermissionFactory: Option<Rc<RefCell<IntermissionFactory>>> = IntermissionFactory::getInstance();
        if match (&self.getGameState(), &({ let java_field = jcall!(self.gameStateFactory).PLAYING_GAME_STATE.clone(); java_field })) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            { let java_arguments = ({ let java_argument = self.getProcessGameProcessor(); java_argument },); self.setMainStateProcessor(java_arguments.0) };
        } else if ({ let java_value = ({ let java_value = match (&self.getGameState(), &({ let java_field = jcall!(intermissionFactory).WAIT_LEVEL_INTERMISSION_GAME_STATE.clone(); java_field })) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false }; java_value }) || match (&self.getGameState(), &({ let java_field = jcall!(intermissionFactory).SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE.clone(); java_field })) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false }; java_value }) || match (&self.getGameState(), &({ let java_field = jcall!(intermissionFactory).SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE.clone(); java_field })) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
        } else {
            { let java_arguments = ({ let java_argument = self.getProcessGameProcessor(); java_argument },); self.setMainStateProcessor(java_arguments.0) };
        }
    }
    

    pub fn draw(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) {
        self.clear(graphics.clone());
        { let java_receiver = self.basicSetColorUtil.clone(); let java_arguments = (graphics.clone(), { let java_argument = { let java_arguments = (); crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn::getForegroundBasicColor(jcall!(self.gameLayerManager)) }; java_argument },); jcall!(java_receiver).setBasicColorP(java_arguments.0, java_arguments.1); };
        { let java_arguments = (graphics.clone(), 0, 0,); crate::org::allbinary::layer::LayerManager::LayerManagerDyn::paint(jcall!(self.gameLayerManager), java_arguments.0, java_arguments.1, java_arguments.2) };
        { let painter = (self.nonBotPaintable).clone(); if std::any::Any::type_id(&*jcall!(painter)) == std::any::TypeId::of::<crate::org::allbinary::game::displayable::canvas::GameCanvasNonBotPaintable::GameCanvasNonBotPaintable>() { self.nonBotPaint(graphics.clone()); } else { crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface::paint(&mut *jcall!(painter), graphics.clone()); } };
        crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface::paint(&mut *jcall!(self.gameSpecificPaintable), graphics.clone());
        { let java_arguments = (graphics.clone(),); crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface::paint(jcall!(self.gamePerformanceInitUpdatePaintable), java_arguments.0) };
        crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface::paint(&mut *jcall!(self.touchPaintable), graphics.clone());
        jcall!(self.screenCapture).saveFrame();
        let mut halfHeight: i32 = jcall!(GameTickDisplayInfoSingleton::getInstance()).getLastHalfHeight();
        { let java_receiver = graphics.clone(); let java_arguments = (jcall!(self.gyroOrientationSensor).as_AllBinaryOrientationSensor_mut().toString(), 0, halfHeight + 30 + 60, 0,); jcall!(java_receiver).drawString(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
        { let java_receiver = graphics.clone(); let java_arguments = (jcall!(self.accelerometerOrientationSensor).as_AllBinaryOrientationSensor_mut().toString(), 0, halfHeight + 30 + 75, 0,); jcall!(java_receiver).drawString(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
        crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface::paint(&mut *jcall!(self.getTouchPaintableP()), graphics.clone());
    }
    

    // throws Exception
    pub fn processGame(&mut self) {
        if jcall!(self.playerTimeDelayHelper).isTimeTNT() {
            if jcall!(self.features).isFeature(self.soundGameFeature.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>)) {
            }
        }
        self.base.processGame();
        { let java_arguments = (); crate::org::allbinary::graphics::paint::InitUpdatePaintable::InitUpdatePaintableDyn::update(jcall!(self.gamePerformanceInitUpdatePaintable)) };
    }
    

    // throws Exception
    pub fn threadInitOnReference(mut sharedReceiver: Option<Rc<RefCell<GDGameGameCanvas>>>) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut portion: i32 = 60;
            { let canvas = sharedReceiver.as_ref().expect("null game canvas"); let init = crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::initAppOnReferenceFn(unsafe { &*canvas.as_ptr() }); init(canvas.as_ptr() as *const () as usize, ({ let java_field = jcall!(sharedReceiver).abeClientInformation.clone(); java_field }).clone()); };
            if !{ let java_arguments = (); crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn::isRunning(jcall!(sharedReceiver)) } {
                return;
            }
            if !{ let java_arguments = (); crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::isInitialized(jcall!(sharedReceiver)) } {
                if !{ let java_arguments = (); crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn::isRunning(jcall!(sharedReceiver)) } {
                    return;
                }
                let mut progressCanvas: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::ProgressCanvasDyn>>> = ProgressCanvasFactory::getInstance();
                jcall!(progressCanvas).addNormalPortion(({ let java_field = jcall!(sharedReceiver).portion.clone(); java_field }).clone(), String::from("Main Processors"));
                { let java_receiver = sharedReceiver.clone(); let java_arguments = (({ let java_field = jcall!(sharedReceiver).WAIT.clone(); java_field }).clone(),); jcall!(java_receiver).setWait(java_arguments.0); };
                jcall!(sharedReceiver).loadState();
                let mut list: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
                let mut features: Option<Rc<RefCell<Features>>> = Features::getInstance();
                let mut gameFeatureFactory: Option<Rc<RefCell<GameFeatureFactory>>> = GameFeatureFactory::getInstance();
                if jcall!(features).isFeature(({ let java_field = jcall!(gameFeatureFactory).ARTIFICIAL_INTELLEGENCE_PROCESSOR.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>)) {
                    { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer::new()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(list), java_arguments.0) };
                }
                if jcall!(features).isFeature(({ let java_field = jcall!(gameFeatureFactory).GAME_INPUT_LAYER_PROCESSOR.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>)) {
                    { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(OptimizedGameInputLayerProcessorForCollidableLayer::new()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(list), java_arguments.0) };
                }
                if jcall!(features).isFeature(({ let java_field = jcall!(gameFeatureFactory).COLLIDABLE_INTERFACE_LAYER_PROCESSOR.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>)) {
                    { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer::new()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(list), java_arguments.0) };
                }
                if jcall!(features).isFeature(({ let java_field = jcall!(gameFeatureFactory).TICKABLE_LAYER_PROCESSOR.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>)) {
                    { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(OptimizedTickableLayerProcessor::new()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(list), java_arguments.0) };
                }
                jcall!(({ let java_field = jcall!(sharedReceiver).gameLayerManager.clone(); java_field })).setLayerProcessorList(list.clone());
                jcall!(progressCanvas).addNormalPortion(({ let java_field = jcall!(sharedReceiver).portion.clone(); java_field }).clone(), String::from("Initializing Game"));
            }
            { let canvas = sharedReceiver.as_ref().expect("null canvas"); let init = crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::buildGameInitOnReferenceFn(unsafe { &*canvas.as_ptr() }); init(canvas.as_ref().as_ptr() as *mut () as usize, false); };
        })) {
            Ok(_) => {}
            Err(e) => {
            let e: String = crate::java::lang::Exception::java_panic_message(&e);

            jcall!(({ let java_field = jcall!(sharedReceiver).logUtil.clone(); java_field })).put(({ let java_field = jcall!(({ let java_field = jcall!(sharedReceiver).commonStrings.clone(); java_field })).EXCEPTION.clone(); java_field }).clone(), crate::java::lang::JavaSelf::java_box_reference(sharedReceiver.clone()), String::from("_init"), crate::java_into_object(e.clone()));
            }
        }
    }
    

    // throws Exception
    pub fn buildGameInitOnReference(mut sharedReceiver: Option<Rc<RefCell<GDGameGameCanvas>>>, mut isProgress: bool) {
        { let java_receiver = sharedReceiver.clone(); let java_arguments = ({ let java_argument = jcall!({ let receiver = jcall!(({ let java_field = jcall!(sharedReceiver).gameLayerManager.clone(); java_field })).getGameInfo(); receiver }).getCurrentLevel(); java_argument },); jcall!(java_receiver).loadResources(java_arguments.0); };
        let mut progressCanvas: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::ProgressCanvasDyn>>> = ProgressCanvasFactory::getInstance();
        let mut portion: i32 = 30;
        if isProgress && jcall!(sharedReceiver).isMainCanvas() {
            { let java_arguments = (); crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::ProgressCanvasDyn::start(jcall!(progressCanvas)) };
            jcall!({ let receiver = jcall!(sharedReceiver).getCustomCommandListener(); receiver }).commandAction(({ let java_field = jcall!(MyCommandsFactory::getInstance()).SET_DISPLAYABLE.clone(); java_field }).clone(), progressCanvas.clone().map(|reference| reference as Rc<RefCell<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>>));
            portion = 4;
        }
        jcall!(PrimaryPlayerQueueFactory::getInstance()).clear();
        jcall!(SecondaryPlayerQueueFactory::getInstance()).clear();
        jcall!(({ let java_field = jcall!(sharedReceiver).gameLayerManager.clone(); java_field })).cleanup();
        if !{ let java_arguments = (); crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn::isRunning(jcall!(sharedReceiver)) } {
            return;
        }
        jcall!(progressCanvas).addNormalPortion(({ let java_field = jcall!(sharedReceiver).portion.clone(); java_field }).clone(), String::from("Building Game Level"));
        jcall!(progressCanvas).addNormalPortion(({ let java_field = jcall!(sharedReceiver).portion.clone(); java_field }).clone(), String::from("Set Background"));
        if !{ let java_arguments = (); crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn::isRunning(jcall!(sharedReceiver)) } {
            return;
        }
        { let java_arguments = (PlayerGameInputGameLayer::new(0).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>),); crate::org::allbinary::layer::LayerManager::LayerManagerDyn::append(jcall!(({ let java_field = jcall!(sharedReceiver).gameLayerManager.clone(); java_field })), java_arguments.0) };
        jcall!(progressCanvas).addNormalPortion(({ let java_field = jcall!(sharedReceiver).portion.clone(); java_field }).clone(), String::from("Ending Custom Build"));
        if !match (&jcall!({ let receiver = jcall!(({ let java_field = jcall!(sharedReceiver).gameLayerManager.clone(); java_field })).getGameInfo(); receiver }).getGameType(), &({ let java_field = jcall!(GameTypeFactory::getInstance()).BOT.clone(); java_field })) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
        }
        crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::buildGameOnReference(sharedReceiver.clone().map(|r| r as Rc<RefCell<dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn>>), ({ let java_field = jcall!(sharedReceiver).portion.clone(); java_field }).clone());
        jcall!({ let java_arguments = (); crate::org::allbinary::game::IntermissionCompositeInterface::IntermissionCompositeInterface::getStartIntermissionInterface(jcall!(sharedReceiver)) }).setEnabled(true);
        jcall!({ let java_arguments = (); crate::org::allbinary::game::IntermissionCompositeInterface::IntermissionCompositeInterface::getEndLevelIntermissionInterface(jcall!(sharedReceiver)) }).setEnabled(false);
        { let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(sharedReceiver).gameStateFactory.clone(); java_field })).PLAYING_GAME_STATE.clone(); java_field }).clone(),); crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::setGameState(jcall!(sharedReceiver), java_arguments.0) };
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::lcdui::ItemStateListener::ItemStateListener>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::lcdui::ItemStateListener::ItemStateListener>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::state::GameStateCompositeInterface::GameStateCompositeInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::state::GameStateCompositeInterface::GameStateCompositeInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvasInterface::AllBinaryGameCanvasInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvasInterface::AllBinaryGameCanvasInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface::GameCanvasRunnableInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface::GameCanvasRunnableInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::displayable::canvas::MenuListener::MenuListener>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::displayable::canvas::MenuListener::MenuListener>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::input::GameKeyEventSourceInterface::GameKeyEventSourceInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::input::GameKeyEventSourceInterface::GameKeyEventSourceInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::displayable::DisplayableInterface::DisplayableInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::displayable::DisplayableInterface::DisplayableInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::displayable::command::MyCommandInterface::MyCommandInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::displayable::command::MyCommandInterface::MyCommandInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::thread::RunnableInterface::RunnableInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::thread::RunnableInterface::RunnableInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::displayable::event::DisplayChangeEventListener::DisplayChangeEventListener>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::displayable::event::DisplayChangeEventListener::DisplayChangeEventListener>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::Runnable>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::Runnable>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::IntermissionCompositeInterface::IntermissionCompositeInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::IntermissionCompositeInterface::IntermissionCompositeInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::IntermissionEnableListenerInterface::IntermissionEnableListenerInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::IntermissionEnableListenerInterface::IntermissionEnableListenerInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::displayable::canvas::PopupMenuInterface::PopupMenuInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::displayable::canvas::PopupMenuInterface::PopupMenuInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::font::UpdateMyFontInterface::UpdateMyFontInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::font::UpdateMyFontInterface::UpdateMyFontInterface>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDGameGameCanvas AllBinaryGameCanvas RunnableCanvas MyCanvas Canvas Displayable ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameGameCanvas AllBinaryGameCanvas RunnableCanvas MyCanvas Canvas Displayable ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameGameCanvas AllBinaryGameCanvas RunnableCanvas MyCanvas Canvas Displayable ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameGameCanvas AllBinaryGameCanvas RunnableCanvas MyCanvas Canvas Displayable ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameGameCanvas AllBinaryGameCanvas RunnableCanvas MyCanvas Canvas Displayable ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameGameCanvas AllBinaryGameCanvas RunnableCanvas MyCanvas Canvas Displayable ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: AllBinaryGameCanvas::default_struct(),
            WAIT: 0,
            portion: 0,
            abeClientInformation: None,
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
impl std::ops::Deref for GDGameGameCanvas {
    type Target = AllBinaryGameCanvas;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDGameGameCanvas {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::javax::microedition::lcdui::Canvas::CanvasDyn for GDGameGameCanvas {
    fn as_Canvas(&self) -> &crate::javax::microedition::lcdui::Canvas::Canvas { &self.base.base.base.base }
    fn as_Canvas_mut(&mut self) -> &mut crate::javax::microedition::lcdui::Canvas::Canvas { &mut self.base.base.base.base }
}
impl crate::javax::microedition::lcdui::Displayable::DisplayableDyn for GDGameGameCanvas {
    fn as_Displayable(&self) -> &crate::javax::microedition::lcdui::Displayable::Displayable { &self.base.base.base.base.base }
    fn as_Displayable_mut(&mut self) -> &mut crate::javax::microedition::lcdui::Displayable::Displayable { &mut self.base.base.base.base.base }
    fn addCommand(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Command::CommandDyn>>>) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::addCommand(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
    fn removeCommand(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Command::CommandDyn>>>) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::removeCommand(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
    fn getWidth(&mut self) -> i32 { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::getWidth(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self)) }
    fn getHeight(&mut self) -> i32 { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::getHeight(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self)) }
    fn getTitle(&mut self) -> String { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getTitle(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn setCommandListener(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::CommandListener::CommandListener>>>) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::setCommandListener(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
    fn hideNotify(&mut self) { crate::javax::microedition::lcdui::Canvas::Canvas::hideNotify(crate::javax::microedition::lcdui::Canvas::CanvasDyn::as_Canvas_mut(self)) }
    fn keyPressed(&mut self, p1: i32) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::keyPressed(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn keyRepeated(&mut self, p1: i32) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::keyRepeated(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn keyReleased(&mut self, p1: i32) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::keyReleased(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn pointerPressed(&mut self, p1: i32, p2: i32) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::pointerPressed(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1, p2) }
    fn pointerReleased(&mut self, p1: i32, p2: i32) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::pointerReleased(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1, p2) }
    fn pointerDragged(&mut self, p1: i32, p2: i32) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::pointerDragged(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1, p2) }
    fn paintThreed(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::paintThreed(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn paint(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::paint(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn repaint(&mut self) { crate::javax::microedition::lcdui::Canvas::Canvas::repaint(crate::javax::microedition::lcdui::Canvas::CanvasDyn::as_Canvas_mut(self)) }
    fn repaint4(&mut self, p1: i32, p2: i32, p3: i32, p4: i32) { crate::javax::microedition::lcdui::Canvas::Canvas::repaint4(crate::javax::microedition::lcdui::Canvas::CanvasDyn::as_Canvas_mut(self), p1, p2, p3, p4) }
    fn sizeChanged2(&mut self, p1: i32, p2: i32) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::sizeChanged2(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1, p2) }
    fn showNotify(&mut self) { crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvas::showNotify(crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn::as_RunnableCanvas_mut(self)) }
    fn setFullScreenMode(&mut self, p1: bool) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::setFullScreenMode(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
    fn getTypeAsInt(&mut self) -> i32 { crate::javax::microedition::lcdui::Canvas::Canvas::getTypeAsInt(crate::javax::microedition::lcdui::Canvas::CanvasDyn::as_Canvas_mut(self)) }
}
impl crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn for GDGameGameCanvas {
    fn as_AllBinaryGameCanvas(&self) -> &crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas { &self.base }
    fn as_AllBinaryGameCanvas_mut(&mut self) -> &mut crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas { &mut self.base }
    fn initSpecialPaint(&mut self) { Self::initSpecialPaint(self) }
    fn mediaInit(&mut self) { Self::mediaInit(self) }
    fn initConfigurable(&mut self, mut abeClientInformation: Option<Rc<RefCell<dyn AbeClientInformationInterface>>>) { Self::initConfigurable(self, abeClientInformation) }
    fn updateTouch(&mut self) { Self::updateTouch(self) }
    fn setGameState(&mut self, mut gameState: Option<Rc<RefCell<GameState>>>) { Self::setGameState(self, gameState) }
    fn buildGameInitOnReferenceFn(&self) -> fn(address: usize, p1: bool) -> () { |address, p1| crate::org::allbinary::game::canvas::GDGameGameCanvas::GDGameGameCanvas::buildGameInitOnReference(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::canvas::GDGameGameCanvas::GDGameGameCanvas>(address), p1) }
    fn buildGameInit(&mut self, mut isProgress: bool) { Self::buildGameInit(self, isProgress) }
    fn threadInitOnReferenceFn(&self) -> fn(address: usize) -> () { |address| crate::org::allbinary::game::canvas::GDGameGameCanvas::GDGameGameCanvas::threadInitOnReference(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::canvas::GDGameGameCanvas::GDGameGameCanvas>(address)) }
    fn threadInit(&mut self) { Self::threadInit(self) }
    fn processGame(&mut self) { Self::processGame(self) }
}
impl crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn for GDGameGameCanvas {
    fn as_MyCanvas(&self) -> &crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas { &self.base.base.base }
    fn as_MyCanvas_mut(&mut self) -> &mut crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas { &mut self.base.base.base }
    fn isPaused(&mut self) -> bool { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::isPaused(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn pause(&mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::pause(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn unPause(&mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::unPause(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn draw(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) { Self::draw(self, graphics) }
    fn keyPressedByDevice(&mut self, p1: i32, p2: i32) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::keyPressedByDevice(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1, p2) }
    fn keyRepeatedByDevice(&mut self, p1: i32, p2: i32) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::keyRepeatedByDevice(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1, p2) }
    fn keyReleasedByDevice(&mut self, p1: i32, p2: i32) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::keyReleasedByDevice(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1, p2) }
}
impl crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn for GDGameGameCanvas {
    fn as_RunnableCanvas(&self) -> &crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvas { &self.base.base }
    fn as_RunnableCanvas_mut(&mut self) -> &mut crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvas { &mut self.base.base }
    fn initCommands(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::CommandListener::CommandListener>>>) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::initCommands(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn setRunning(&mut self, p1: bool) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::setRunning(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
    fn setCurrentThread(&mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::setCurrentThread(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn processSleep(&mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::processSleep(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn isPausable(&mut self) -> bool { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::isPausable(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn isSingleThread(&mut self) -> bool { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::isSingleThread(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn run(&mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::run(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn getType(&mut self) -> i32 { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getType(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
}
impl crate::org::allbinary::game::IntermissionCompositeInterface::IntermissionCompositeInterface for GDGameGameCanvas {
    fn getStartIntermissionInterface(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::IntermissionInterface::IntermissionInterface>>> { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getStartIntermissionInterface(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn getEndLevelIntermissionInterface(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::IntermissionInterface::IntermissionInterface>>> { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::getEndLevelIntermissionInterface(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
}
impl crate::org::allbinary::game::IntermissionEnableListenerInterface::IntermissionEnableListenerInterface for GDGameGameCanvas {
    fn notifyIntermission(&mut self, p1: bool) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::notifyIntermission(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
}
impl crate::org::allbinary::game::displayable::canvas::PopupMenuInterface::PopupMenuInterface for GDGameGameCanvas {
    fn popupMenu(&mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::popupMenu(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn closeMenu(&mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::closeMenu(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
    fn toggleMenu(&mut self) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::toggleMenu(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self)) }
}
impl crate::org::allbinary::graphics::font::UpdateMyFontInterface::UpdateMyFontInterface for GDGameGameCanvas {
    fn updateMeasurement(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) { crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvas::updateMeasurement(crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn::as_AllBinaryGameCanvas_mut(self), p1) }
}


pub struct GDStartIntermissionPaintable {
    pub base: StartIntermissionPaintable,
    pub jouter: *mut GDGameGameCanvas,
    pub jouter_rc: Option<Rc<RefCell<GDGameGameCanvas>>>,
}

impl crate::org::allbinary::graphics::paint::InitUpdatePaintableInterface::InitUpdatePaintableInterface for GDStartIntermissionPaintable {
}
impl crate::org::allbinary::init::InitInterface::InitInterface for GDStartIntermissionPaintable {
    fn init(&mut self) { crate::org::allbinary::graphics::paint::InitUpdatePaintable::InitUpdatePaintable::init(crate::org::allbinary::graphics::paint::InitUpdatePaintable::InitUpdatePaintableDyn::as_InitUpdatePaintable_mut(self)) }
}
impl crate::org::allbinary::init::UpdateInterface::UpdateInterface for GDStartIntermissionPaintable {
    fn update(&mut self) { crate::org::allbinary::game::displayable::canvas::StartIntermissionPaintable::StartIntermissionPaintable::update(crate::org::allbinary::game::displayable::canvas::StartIntermissionPaintable::StartIntermissionPaintableDyn::as_StartIntermissionPaintable_mut(self)) }
}

impl GDStartIntermissionPaintable {
        

        pub fn new_struct(jouter: *mut GDGameGameCanvas, jouter_rc: Option<Rc<RefCell<GDGameGameCanvas>>>, mut combatGameCanvas: Option<Rc<RefCell<dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn>>>) -> Self {
            let mut java_value = Self::default_struct();
            java_value.jouter = jouter; java_value.jouter_rc = jouter_rc.clone();
            java_value.init_struct(combatGameCanvas);
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&mut self, mut combatGameCanvas: Option<Rc<RefCell<dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn>>>) {
            let this: &mut Self = self;
            let jouter = this.jouter; let jouter_rc = this.jouter_rc.clone();
        this.base.init_struct(combatGameCanvas.clone(), { let java_argument = vec![({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone()]; java_argument }, { let java_argument = ({ let java_field = jcall!(BasicColorFactory::getInstance()).RED.clone(); java_field }).clone(); java_argument }, { let java_argument = Font::getDefaultFont(); java_argument });
            // super(...) is in the struct literal above
            this.lineYOffsetArray = vec![0];
        }

        pub fn new(jouter: *mut GDGameGameCanvas, jouter_rc: Option<Rc<RefCell<GDGameGameCanvas>>>, mut combatGameCanvas: Option<Rc<RefCell<dyn crate::org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::AllBinaryGameCanvasDyn>>>) -> Option<Rc<RefCell<Self>>> {
            let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
            { let java_object = unsafe { &mut *this.as_ref().expect("new object").as_ptr() }; java_object.jouter = jouter; java_object.jouter_rc = jouter_rc.clone(); }
            unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct(combatGameCanvas);
            this
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::paint::InitUpdatePaintableInterface::InitUpdatePaintableInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::paint::InitUpdatePaintableInterface::InitUpdatePaintableInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::init::InitInterface::InitInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::init::InitInterface::InitInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::init::UpdateInterface::UpdateInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::init::UpdateInterface::UpdateInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::font::UpdateMyFontInterface::UpdateMyFontInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::font::UpdateMyFontInterface::UpdateMyFontInterface>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDStartIntermissionPaintable StartIntermissionPaintable InitUpdatePaintable Paintable ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::displayable::canvas::StartIntermissionPaintable::StartIntermissionPaintableDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::displayable::canvas::StartIntermissionPaintable::StartIntermissionPaintableDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::paint::InitUpdatePaintable::InitUpdatePaintableDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::paint::InitUpdatePaintable::InitUpdatePaintableDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::paint::Paintable::PaintableDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::paint::Paintable::PaintableDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDStartIntermissionPaintable StartIntermissionPaintable InitUpdatePaintable Paintable ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::displayable::canvas::StartIntermissionPaintable::StartIntermissionPaintableDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::displayable::canvas::StartIntermissionPaintable::StartIntermissionPaintableDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::paint::InitUpdatePaintable::InitUpdatePaintableDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::paint::InitUpdatePaintable::InitUpdatePaintableDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::paint::Paintable::PaintableDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::paint::Paintable::PaintableDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDStartIntermissionPaintable StartIntermissionPaintable InitUpdatePaintable Paintable ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::paint::InitUpdatePaintable::InitUpdatePaintableDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::paint::InitUpdatePaintable::InitUpdatePaintableDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::paint::Paintable::PaintableDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::paint::Paintable::PaintableDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDStartIntermissionPaintable StartIntermissionPaintable InitUpdatePaintable Paintable ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::paint::Paintable::PaintableDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::paint::Paintable::PaintableDyn>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: StartIntermissionPaintable::default_struct(),
            jouter: std::ptr::null_mut(),
            jouter_rc: None,
        }
    }
}
impl std::ops::Deref for GDStartIntermissionPaintable {
    type Target = StartIntermissionPaintable;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDStartIntermissionPaintable {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::displayable::canvas::StartIntermissionPaintable::StartIntermissionPaintableDyn for GDStartIntermissionPaintable {
    fn as_StartIntermissionPaintable(&self) -> &crate::org::allbinary::game::displayable::canvas::StartIntermissionPaintable::StartIntermissionPaintable { &self.base }
    fn as_StartIntermissionPaintable_mut(&mut self) -> &mut crate::org::allbinary::game::displayable::canvas::StartIntermissionPaintable::StartIntermissionPaintable { &mut self.base }
}
impl crate::org::allbinary::graphics::paint::InitUpdatePaintable::InitUpdatePaintableDyn for GDStartIntermissionPaintable {
    fn as_InitUpdatePaintable(&self) -> &crate::org::allbinary::graphics::paint::InitUpdatePaintable::InitUpdatePaintable { &self.base.base }
    fn as_InitUpdatePaintable_mut(&mut self) -> &mut crate::org::allbinary::graphics::paint::InitUpdatePaintable::InitUpdatePaintable { &mut self.base.base }
    fn update(&mut self) { crate::org::allbinary::game::displayable::canvas::StartIntermissionPaintable::StartIntermissionPaintable::update(crate::org::allbinary::game::displayable::canvas::StartIntermissionPaintable::StartIntermissionPaintableDyn::as_StartIntermissionPaintable_mut(self)) }
}
impl crate::org::allbinary::graphics::paint::Paintable::PaintableDyn for GDStartIntermissionPaintable {
    fn as_Paintable(&self) -> &crate::org::allbinary::graphics::paint::Paintable::Paintable { &self.base.base.base }
    fn as_Paintable_mut(&mut self) -> &mut crate::org::allbinary::graphics::paint::Paintable::Paintable { &mut self.base.base.base }
    fn setBasicColorP(&mut self, p1: Option<Rc<RefCell<crate::org::allbinary::graphics::color::BasicColor::BasicColor>>>) { crate::org::allbinary::game::displayable::canvas::StartIntermissionPaintable::StartIntermissionPaintable::setBasicColorP(crate::org::allbinary::game::displayable::canvas::StartIntermissionPaintable::StartIntermissionPaintableDyn::as_StartIntermissionPaintable_mut(self), p1) }
}
impl crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface for GDStartIntermissionPaintable {
    fn paint(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) { crate::org::allbinary::game::displayable::canvas::StartIntermissionPaintable::StartIntermissionPaintable::paint(crate::org::allbinary::game::displayable::canvas::StartIntermissionPaintable::StartIntermissionPaintableDyn::as_StartIntermissionPaintable_mut(self), p1) }
    fn paintThreed(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) { crate::org::allbinary::graphics::paint::Paintable::Paintable::paintThreed(crate::org::allbinary::graphics::paint::Paintable::PaintableDyn::as_Paintable_mut(self), p1) }
}
impl crate::org::allbinary::graphics::font::UpdateMyFontInterface::UpdateMyFontInterface for GDStartIntermissionPaintable {
    fn updateMeasurement(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) { crate::org::allbinary::game::displayable::canvas::StartIntermissionPaintable::StartIntermissionPaintable::updateMeasurement(crate::org::allbinary::game::displayable::canvas::StartIntermissionPaintable::StartIntermissionPaintableDyn::as_StartIntermissionPaintable_mut(self), p1) }
}


