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
use crate::org::allbinary::game::canvas::GDGameSoftwareInfo::GDGameSoftwareInfo;
use crate::org::allbinary::game::canvas::GDGameMenuPaintable::GDGameMenuPaintable;
use crate::javax::microedition::lcdui::CommandListener::CommandListener;
use crate::javax::microedition::lcdui::NullCommandListener::NullCommandListener;
use crate::org::allbinary::game::init::GDGameStaticInitializerFactory::GDGameStaticInitializerFactory;
use crate::org::allbinary::game::layer::GDGameLayerManager::GDGameLayerManager;
use crate::org::allbinary::logic::communication::log::PreLogUtil::PreLogUtil;
use crate::org::allbinary::game::GameInfo::GameInfo;
use crate::org::allbinary::game::GameMode::GameMode;
use crate::org::allbinary::game::GameTypeFactory::GameTypeFactory;
use crate::org::allbinary::game::PlayerTypesFactory::PlayerTypesFactory;
use crate::org::allbinary::game::configuration::GameSpeed::GameSpeed;
use crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas;
use crate::org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface::GameCanvasRunnableInterface;
use crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager;
use crate::org::allbinary::game::paint::ColorFillPaintableFactory::ColorFillPaintableFactory;
use crate::org::allbinary::game::score::BasicHighScoresFactory::BasicHighScoresFactory;
use crate::org::allbinary::graphics::color::BasicColorFactory::BasicColorFactory;
use crate::org::allbinary::graphics::form::FormPaintable::FormPaintable;
use crate::org::allbinary::graphics::paint::NullInitUpdatePaintable::NullInitUpdatePaintable;
use crate::org::allbinary::graphics::paint::NullPaintable::NullPaintable;
use crate::org::allbinary::logic::system::security::licensing::AbeClientInformationInterface::AbeClientInformationInterface;
use crate::java::lang::Exception::*;
use super::GDGameGameCanvas::GDGameGameCanvas;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDGameStartCanvas {
    pub base: DemoCanvas,
    pub WAIT: i32,
}

impl crate::javax::microedition::lcdui::ItemStateListener::ItemStateListener for GDGameStartCanvas {
    fn itemStateChanged(&mut self, p1: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDQuestUI::ItemDyn>>>) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::itemStateChanged(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self), p1) }
}
impl crate::org::allbinary::game::state::GameStateCompositeInterface::GameStateCompositeInterface for GDGameStartCanvas {
    fn setGameState(&mut self, p1: Option<Rc<RefCell<crate::org::allbinary::game::state::GameState::GameState>>>) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::setGameState(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self), p1) }
    fn getGameState(&mut self) -> Option<Rc<RefCell<crate::org::allbinary::game::state::GameState::GameState>>> { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::getGameState(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self)) }
}
impl GameCanvasRunnableInterface for GDGameStartCanvas {
    fn getTitle(&mut self) -> String { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::getTitle(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self)) }
    fn isInitialized(&mut self) -> bool { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::isInitialized(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self)) }
    fn isPaused(&mut self) -> bool { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::isPaused(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self)) }
    fn unPause(&mut self) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::unPause(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self)) }
    fn pause(&mut self) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::pause(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self)) }
    fn isHighScoreSubmitted(&mut self) -> bool { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::isHighScoreSubmitted(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self)) }
    fn setHighScoreSubmitted(&mut self, p1: bool) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::setHighScoreSubmitted(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self), p1) }
    fn processGameOver(&mut self) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::processGameOver(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self)) }
    fn isGameOver(&mut self) -> bool { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::isGameOver(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self)) }
    fn initCommands(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::CommandListener::CommandListener>>>) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::initCommands(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self), p1) }
    fn getCurrentStateHashtable(&mut self) -> Option<Rc<RefCell<crate::org::allbinary::util::ABHashtable::ABHashtable<crate::JavaObject, crate::JavaObject>>>> { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::getCurrentStateHashtable(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self)) }
    fn getLoadStateHashtable(&mut self) -> Option<Rc<RefCell<crate::org::allbinary::util::ABHashtable::ABHashtable<crate::JavaObject, crate::JavaObject>>>> { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::getLoadStateHashtable(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self)) }
    fn setLoadStateHashtable(&mut self, p1: Option<Rc<RefCell<crate::org::allbinary::util::ABHashtable::ABHashtable<crate::JavaObject, crate::JavaObject>>>>) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::setLoadStateHashtable(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self), p1) }
    fn getType(&mut self) -> i32 { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::getType(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self)) }
}
impl crate::org::allbinary::game::displayable::canvas::MenuListener::MenuListener for GDGameStartCanvas {
    fn open(&mut self) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::open(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self)) }
    fn close(&mut self) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::close(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self)) }
}
impl crate::org::allbinary::game::input::GameKeyEventSourceInterface::GameKeyEventSourceInterface for GDGameStartCanvas {
    fn getSourceId(&mut self) -> i32 { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::getSourceId(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self)) }
}
impl crate::org::allbinary::graphics::displayable::DisplayableInterface::DisplayableInterface for GDGameStartCanvas {
    fn addCommand(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Command::CommandDyn>>>) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::addCommand(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
    fn getHeight(&mut self) -> i32 { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::getHeight(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self)) }
    fn getWidth(&mut self) -> i32 { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::getWidth(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self)) }
    fn removeCommand(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Command::CommandDyn>>>) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::removeCommand(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
    fn setCommandListener(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::CommandListener::CommandListener>>>) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::setCommandListener(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
}
impl crate::org::allbinary::graphics::displayable::command::MyCommandInterface::MyCommandInterface for GDGameStartCanvas {
    fn addCommand(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Command::CommandDyn>>>) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::addCommand(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
    fn removeAllCommands(&mut self) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::removeAllCommands(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self)) }
}
impl crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface for GDGameStartCanvas {
    fn paint(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::paint(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self), p1) }
    fn paintThreed(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::paintThreed(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self), p1) }
}
impl crate::org::allbinary::thread::RunnableInterface::RunnableInterface for GDGameStartCanvas {
    fn isRunning(&mut self) -> bool { crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvas::isRunning(crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn::as_RunnableCanvas_mut(self)) }
    fn setRunning(&mut self, p1: bool) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::setRunning(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self), p1) }
    fn setThread(&mut self, p1: Option<Rc<RefCell<crate::java::lang::Thread::Thread>>>) { crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvas::setThread(crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn::as_RunnableCanvas_mut(self), p1) }
}
impl crate::org::allbinary::graphics::displayable::event::DisplayChangeEventListener::DisplayChangeEventListener for GDGameStartCanvas {
    fn onDisplayChangeEvent(&mut self, p1: Option<Rc<RefCell<crate::org::allbinary::graphics::displayable::event::DisplayChangeEvent::DisplayChangeEvent>>>) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::onDisplayChangeEvent(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self), p1) }
}
impl crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface for GDGameStartCanvas {
    fn onEvent(&mut self, p1: Option<Rc<RefCell<dyn crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObjectDyn>>>) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::onEvent(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self), p1) }
}
impl crate::Runnable for GDGameStartCanvas {
    fn run(&mut self) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::run(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self)) }
}

impl GDGameStartCanvas {
    

    pub fn new_struct(mut abeClientInformation: Option<Rc<RefCell<dyn AbeClientInformationInterface>>>, mut commandListener: Option<Rc<RefCell<dyn CommandListener>>>) -> Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct(abeClientInformation, commandListener);
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&mut self, mut abeClientInformation: Option<Rc<RefCell<dyn AbeClientInformationInterface>>>, mut commandListener: Option<Rc<RefCell<dyn CommandListener>>>) {
        let this: &mut Self = self;
    this.base.init_struct(abeClientInformation.clone(), commandListener.clone(), { let java_argument = BasicHighScoresFactory::new(abeClientInformation.clone(), { let java_argument = GDGameSoftwareInfo::getInstance(); java_argument }).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::score::HighScoresFactoryInterface::HighScoresFactoryInterface>>); java_argument }, { let java_argument = NullPaintable::getInstance(); java_argument }, { let java_argument = NullInitUpdatePaintable::getInstance(); java_argument }, GDGameStaticInitializerFactory::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::init::BasicBuildGameInitializerFactory::BasicBuildGameInitializerFactoryDyn>>), false);
        this.WAIT = ((jcall!(GameSpeed::getInstance()).getDelay() * 3) >> 1);
        // super(...) is in the struct literal above
        { let java_arguments = (this.WAIT.clone(),); this.setWait(java_arguments.0) };
        GD0SpecialAnimation::GD0SpecialAnimation::getInstance2(crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&*this)), { let java_argument = AllBinaryGameLayerManager::getNullInstance(); java_argument });
    }

    pub fn new(mut abeClientInformation: Option<Rc<RefCell<dyn AbeClientInformationInterface>>>, mut commandListener: Option<Rc<RefCell<dyn CommandListener>>>) -> Option<Rc<RefCell<Self>>> {
        let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
        unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct(abeClientInformation, commandListener);
        this
    }
    

    // throws Exception
    pub fn initPostPaint(&mut self) {
        { let java_arguments = (GDGameMenuPaintable::new({ let java_argument = FormPaintable::new({ let java_argument = self.getMenuForm().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::graphics::form::PaintableForm::PaintableFormDyn>>); java_argument }).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::graphics::paint::Paintable::PaintableDyn>>); java_argument }).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::graphics::paint::StatePaintable::StatePaintableDyn>>),); self.setBasicGameDemoPaintable(java_arguments.0) };
        { let java_arguments = ({ let java_argument = GD0SpecialAnimation::GD0SpecialAnimation::getInstance().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimationDyn>>); java_argument },); self.setSpecialAnimationInterface(java_arguments.0) };
        { let java_arguments = ({ let java_argument = jcall!(ColorFillPaintableFactory::getInstance()).getInstance2(({ let java_field = jcall!(BasicColorFactory::getInstance()).RED.clone(); java_field }).clone(), false).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::graphics::paint::Paintable::PaintableDyn>>); java_argument },); self.setDefaultPaintableInterface(java_arguments.0) };
    }
    

    pub fn getNextRandom(&mut self) -> i32 {
        PreLogUtil::put(String::from("******************Demo Next Random Is Always 1"), crate::java_into_object(String::from(std::any::type_name::<Self>())), String::from("getNextRandom"));
        return 1;
    }
    

    // throws Exception
    pub fn createGameLayerManager(&mut self, mut randomValue: i32) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn>>> {
        let mut gameInfo: Option<Rc<RefCell<GameInfo>>> = GameInfo::new({ let java_argument = ({ let java_field = jcall!(GameTypeFactory::getInstance()).BOT.clone(); java_field }).clone(); java_argument }, unsafe { crate::org::allbinary::game::GameMode::GameMode_SERVER.clone() }.clone(), { let java_argument = ({ let java_field = jcall!(PlayerTypesFactory::getInstance()).PLAYER_TYPE_ONE.clone(); java_field }).clone(); java_argument }, unsafe { crate::org::allbinary::game::layer::GDGameLayerManager::GDGameLayerManager_MAX_LEVEL.clone() }.clone(), randomValue.clone());
        let mut basicColorFactory: Option<Rc<RefCell<BasicColorFactory>>> = BasicColorFactory::getInstance();
        return GDGameLayerManager::new(({ let java_field = jcall!(basicColorFactory).NULL_COLOR.clone(); java_field }).clone(), ({ let java_field = jcall!(basicColorFactory).NULL_COLOR.clone(); java_field }).clone(), gameInfo.clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn>>);
    }
    

    // throws Exception
    pub fn createRunnable(&mut self, mut randomValue: i32) -> Option<Rc<RefCell<dyn GameCanvasRunnableInterface>>> {
        return GDGameGameCanvas::new(self.abeClientInformation.clone(), crate::javax::microedition::lcdui::NullCommandListener::NullCommandListener_NULL_COMMAND_LISTENER.with(Clone::clone).clone().map(|reference| reference as Rc<RefCell<dyn CommandListener>>), { let java_argument = { let java_arguments = ({ let java_argument = self.getNextRandom(); java_argument },); self.createGameLayerManager(java_arguments.0) }; java_argument }).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface::GameCanvasRunnableInterface>>).map(|reference| reference as Rc<RefCell<dyn GameCanvasRunnableInterface>>);
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::lcdui::ItemStateListener::ItemStateListener>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::lcdui::ItemStateListener::ItemStateListener>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::state::GameStateCompositeInterface::GameStateCompositeInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::state::GameStateCompositeInterface::GameStateCompositeInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn GameCanvasRunnableInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn GameCanvasRunnableInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::displayable::canvas::MenuListener::MenuListener>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::displayable::canvas::MenuListener::MenuListener>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::input::GameKeyEventSourceInterface::GameKeyEventSourceInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::input::GameKeyEventSourceInterface::GameKeyEventSourceInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::displayable::DisplayableInterface::DisplayableInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::displayable::DisplayableInterface::DisplayableInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::displayable::command::MyCommandInterface::MyCommandInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::displayable::command::MyCommandInterface::MyCommandInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::paint::PaintableInterface::PaintableInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::thread::RunnableInterface::RunnableInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::thread::RunnableInterface::RunnableInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::displayable::event::DisplayChangeEventListener::DisplayChangeEventListener>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::displayable::event::DisplayChangeEventListener::DisplayChangeEventListener>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::Runnable>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::Runnable>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::displayable::canvas::DemoPaintableInterface::DemoPaintableInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::displayable::canvas::DemoPaintableInterface::DemoPaintableInterface>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDGameStartCanvas DemoCanvas RunnableCanvas MyCanvas Canvas Displayable ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameStartCanvas DemoCanvas RunnableCanvas MyCanvas Canvas Displayable ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameStartCanvas DemoCanvas RunnableCanvas MyCanvas Canvas Displayable ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameStartCanvas DemoCanvas RunnableCanvas MyCanvas Canvas Displayable ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameStartCanvas DemoCanvas RunnableCanvas MyCanvas Canvas Displayable ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::lcdui::Canvas::CanvasDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameStartCanvas DemoCanvas RunnableCanvas MyCanvas Canvas Displayable ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: DemoCanvas::default_struct(),
            WAIT: 0,
        }
    }
}
impl std::ops::Deref for GDGameStartCanvas {
    type Target = DemoCanvas;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDGameStartCanvas {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::javax::microedition::lcdui::Canvas::CanvasDyn for GDGameStartCanvas {
    fn as_Canvas(&self) -> &crate::javax::microedition::lcdui::Canvas::Canvas { &self.base.base.base.base }
    fn as_Canvas_mut(&mut self) -> &mut crate::javax::microedition::lcdui::Canvas::Canvas { &mut self.base.base.base.base }
}
impl crate::javax::microedition::lcdui::Displayable::DisplayableDyn for GDGameStartCanvas {
    fn as_Displayable(&self) -> &crate::javax::microedition::lcdui::Displayable::Displayable { &self.base.base.base.base.base }
    fn as_Displayable_mut(&mut self) -> &mut crate::javax::microedition::lcdui::Displayable::Displayable { &mut self.base.base.base.base.base }
    fn addCommand(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Command::CommandDyn>>>) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::addCommand(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
    fn removeCommand(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Command::CommandDyn>>>) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::removeCommand(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
    fn getWidth(&mut self) -> i32 { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::getWidth(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self)) }
    fn getHeight(&mut self) -> i32 { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::getHeight(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self)) }
    fn getTitle(&mut self) -> String { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::getTitle(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self)) }
    fn setCommandListener(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::CommandListener::CommandListener>>>) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::setCommandListener(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
    fn hideNotify(&mut self) { crate::javax::microedition::lcdui::Canvas::Canvas::hideNotify(crate::javax::microedition::lcdui::Canvas::CanvasDyn::as_Canvas_mut(self)) }
    fn keyPressed(&mut self, p1: i32) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::keyPressed(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self), p1) }
    fn keyRepeated(&mut self, p1: i32) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::keyRepeated(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self), p1) }
    fn keyReleased(&mut self, p1: i32) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::keyReleased(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self), p1) }
    fn pointerPressed(&mut self, p1: i32, p2: i32) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::pointerPressed(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1, p2) }
    fn pointerReleased(&mut self, p1: i32, p2: i32) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::pointerReleased(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1, p2) }
    fn pointerDragged(&mut self, p1: i32, p2: i32) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::pointerDragged(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1, p2) }
    fn paintThreed(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::paintThreed(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self), p1) }
    fn paint(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::paint(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self), p1) }
    fn repaint(&mut self) { crate::javax::microedition::lcdui::Canvas::Canvas::repaint(crate::javax::microedition::lcdui::Canvas::CanvasDyn::as_Canvas_mut(self)) }
    fn repaint4(&mut self, p1: i32, p2: i32, p3: i32, p4: i32) { crate::javax::microedition::lcdui::Canvas::Canvas::repaint4(crate::javax::microedition::lcdui::Canvas::CanvasDyn::as_Canvas_mut(self), p1, p2, p3, p4) }
    fn sizeChanged2(&mut self, p1: i32, p2: i32) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::sizeChanged2(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1, p2) }
    fn showNotify(&mut self) { crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvas::showNotify(crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn::as_RunnableCanvas_mut(self)) }
    fn setFullScreenMode(&mut self, p1: bool) { crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas::setFullScreenMode(crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn::as_MyCanvas_mut(self), p1) }
    fn getTypeAsInt(&mut self) -> i32 { crate::javax::microedition::lcdui::Canvas::Canvas::getTypeAsInt(crate::javax::microedition::lcdui::Canvas::CanvasDyn::as_Canvas_mut(self)) }
}
impl crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn for GDGameStartCanvas {
    fn as_DemoCanvas(&self) -> &crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas { &self.base }
    fn as_DemoCanvas_mut(&mut self) -> &mut crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas { &mut self.base }
    fn initPostPaint(&mut self) { Self::initPostPaint(self) }
    fn getNextRandom(&mut self) -> i32 { Self::getNextRandom(self) }
    fn createGameLayerManager(&mut self, mut randomValue: i32) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn>>> { Self::createGameLayerManager(self, randomValue) }
    fn createRunnable(&mut self, mut randomValue: i32) -> Option<Rc<RefCell<dyn GameCanvasRunnableInterface>>> { Self::createRunnable(self, randomValue) }
}
impl crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvasDyn for GDGameStartCanvas {
    fn as_MyCanvas(&self) -> &crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas { &self.base.base.base }
    fn as_MyCanvas_mut(&mut self) -> &mut crate::org::allbinary::graphics::displayable::MyCanvas::MyCanvas { &mut self.base.base.base }
    fn isPaused(&mut self) -> bool { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::isPaused(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self)) }
    fn pause(&mut self) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::pause(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self)) }
    fn unPause(&mut self) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::unPause(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self)) }
    fn process(&mut self) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::process(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self)) }
    fn keyPressedByDevice(&mut self, p1: i32, p2: i32) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::keyPressedByDevice(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self), p1, p2) }
    fn keyRepeatedByDevice(&mut self, p1: i32, p2: i32) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::keyRepeatedByDevice(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self), p1, p2) }
    fn keyReleasedByDevice(&mut self, p1: i32, p2: i32) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::keyReleasedByDevice(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self), p1, p2) }
}
impl crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvasDyn for GDGameStartCanvas {
    fn as_RunnableCanvas(&self) -> &crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvas { &self.base.base }
    fn as_RunnableCanvas_mut(&mut self) -> &mut crate::org::allbinary::canvas::RunnableCanvas::RunnableCanvas { &mut self.base.base }
    fn initCommands(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::CommandListener::CommandListener>>>) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::initCommands(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self), p1) }
    fn setRunning(&mut self, p1: bool) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::setRunning(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self), p1) }
    fn isPausable(&mut self) -> bool { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::isPausable(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self)) }
    fn isSingleThread(&mut self) -> bool { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::isSingleThread(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self)) }
    fn run(&mut self) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::run(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self)) }
    fn getType(&mut self) -> i32 { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::getType(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self)) }
}
impl crate::org::allbinary::game::displayable::canvas::DemoPaintableInterface::DemoPaintableInterface for GDGameStartCanvas {
    fn showGamePaintable(&mut self) { crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvas::showGamePaintable(crate::org::allbinary::game::displayable::canvas::DemoCanvas::DemoCanvasDyn::as_DemoCanvas_mut(self)) }
}


