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
// package org.allbinary.game
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use crate::Runnable;
use super::*;
use crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidlet;
use crate::org::allbinary::game::midlet::DemoGameMidletEvent::DemoGameMidletEvent;
use crate::org::allbinary::game::midlet::DemoGameMidletEventHandler::DemoGameMidletEventHandler;
use crate::org::allbinary::game::midlet::DemoGameMidletStateFactory::DemoGameMidletStateFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory::ProgressCanvasFactory;
use crate::org::allbinary::graphics::displayable::command::MyCommandsFactory::MyCommandsFactory;
use crate::org::allbinary::string::CommonLabels::CommonLabels;
use crate::java::lang::Exception::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//Similar to DemoRunnable
pub struct StartRunnable {
    pub logUtil: Option<Rc<RefCell<LogUtil>>>,
    pub commonStrings: Option<Rc<RefCell<CommonStrings>>>,
    pub demoGameMidlet: Option<Rc<RefCell<dyn crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn>>>,
    pub startDemoGameMidletEvent: Option<Rc<RefCell<DemoGameMidletEvent>>>,
}

impl Runnable for StartRunnable {
    fn run(&mut self) { Self::run(self) }
}

impl StartRunnable {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut demoGameMidlet: Option<Rc<RefCell<dyn crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn>>>) -> Self {
        let mut this = Self {
            logUtil: None,
            commonStrings: None,
            demoGameMidlet: None,
            startDemoGameMidletEvent: None,
        };
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.demoGameMidlet = demoGameMidlet.clone();
        this.startDemoGameMidletEvent = { let java_value = (DemoGameMidletEvent::new(crate::java::lang::JavaSelf::java_box_reference(this.demoGameMidlet.clone()), { let java_argument = ({ let java_field = jcall!(DemoGameMidletStateFactory::getInstance()).START_DEMO.clone(); java_field }).clone(); java_argument })).clone(); java_value };
        this
    }

    pub fn new(mut demoGameMidlet: Option<Rc<RefCell<dyn crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn>>>) -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct(demoGameMidlet)))))
    }
    

    pub fn run(&mut self) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            { let java_receiver = self.logUtil.clone(); let java_arguments = (format!("{}{}", ({ let java_field = jcall!(CommonLabels::getInstance()).START_LABEL.clone(); java_field }), String::from("GameCanvasRunnableInterface")), crate::java_into_object(String::from(std::any::type_name::<Self>())), ({ let java_field = jcall!(self.commonStrings).RUN.clone(); java_field }).clone(),); jcall!(java_receiver).putF(java_arguments.0, java_arguments.1, java_arguments.2); };
            { let java_arguments = ({ let java_argument = ({ let java_field = jcall!(MyCommandsFactory::getInstance()).SET_DISPLAYABLE.clone(); java_field }).clone(); java_argument }, { let java_argument = ProgressCanvasFactory::getInstance().map(|reference| reference as Rc<RefCell<dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn>>); java_argument },); crate::javax::microedition::lcdui::CommandListener::CommandListener::commandAction(jcall!(self.demoGameMidlet), java_arguments.0, java_arguments.1) };
            { let java_receiver = self.demoGameMidlet.clone(); let java_arguments = ({ let receiver = (self.demoGameMidlet).clone(); let reference = receiver.as_ref().expect("null canvas factory"); let function = reference.borrow().createDemoGameCanvasRunnableInterfaceOnReferenceFn(); function(reference.as_ref().as_ptr() as *mut () as usize) },); jcall!(java_receiver).setGameCanvasRunnableInterface(java_arguments.0); };
            jcall!(self.demoGameMidlet).demoSetup();
            { let java_arguments = (self.startDemoGameMidletEvent.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObjectDyn>>),); crate::org::allbinary::logic::util::event::handler::BasicEventHandlerInterface::BasicEventHandlerInterface::fireEvent(jcall!(DemoGameMidletEventHandler::getInstance()), java_arguments.0) };
            jcall!(self.demoGameMidlet).startGameCanvasRunnableInterface();
            jcall!(self.demoGameMidlet).postDemoSetup();
            jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).END_RUNNABLE.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::<Self>())), ({ let java_field = jcall!(self.commonStrings).RUN.clone(); java_field }).clone());
        })) {
            Ok(_) => {}
            Err(e) => {
            let e: String = crate::java::lang::Exception::java_panic_message(&e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::<Self>())), ({ let java_field = jcall!(self.commonStrings).RUN.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
            }
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " StartRunnable ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            logUtil: None,
            commonStrings: None,
            demoGameMidlet: None,
            startDemoGameMidletEvent: None,
        }
    }
}

