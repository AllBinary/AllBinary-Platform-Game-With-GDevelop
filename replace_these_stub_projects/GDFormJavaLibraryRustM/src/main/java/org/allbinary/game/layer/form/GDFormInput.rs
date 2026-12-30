// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.layer.form
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::game::input::KeyInterface::KeyInterface;
use crate::org::allbinary::game::input::event::DownGameKeyEventListenerInterface::DownGameKeyEventListenerInterface;
use crate::org::allbinary::game::input::event::DownKeyEventListenerInterface::DownKeyEventListenerInterface;
use crate::org::allbinary::game::input::event::GameKeyEvent::GameKeyEvent;
use crate::org::allbinary::game::input::event::GameKeyEventListenerInterface::GameKeyEventListenerInterface;
use crate::org::allbinary::game::input::event::RawKeyEventListener::RawKeyEventListener;
use crate::org::allbinary::game::input::event::UpGameKeyEventListenerInterface::UpGameKeyEventListenerInterface;
use crate::org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener::BaseMotionGestureEventListener;
use crate::org::allbinary::input::motion::gesture::observer::MotionGestureEvent::MotionGestureEvent;
use crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObject;
use crate::java::lang::Exception::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDFormInput {
}

impl KeyInterface for GDFormInput {
    fn keyPressed(&mut self, mut keyCode: i32) { Self::keyPressed(self, keyCode) }
    fn keyReleased(&mut self, mut keyCode: i32) { Self::keyReleased(self, keyCode) }
    fn keyPressedByDevice(&mut self, mut keyCode: i32, mut deviceId: i32) { Self::keyPressedByDevice(self, keyCode, deviceId) }
    fn keyReleasedByDevice(&mut self, mut keyCode: i32, mut deviceId: i32) { Self::keyReleasedByDevice(self, keyCode, deviceId) }
}
impl DownGameKeyEventListenerInterface for GDFormInput {
    fn onDownGameKeyEvent(&mut self, mut gameKeyEvent: Option<Rc<RefCell<GameKeyEvent>>>) { Self::onDownGameKeyEvent(self, gameKeyEvent) }
}
impl crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface for GDFormInput {
    fn onEvent(&mut self, mut eventObject: Option<Rc<RefCell<dyn crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObjectDyn>>>) { Self::onEvent(self, eventObject) }
}
impl BaseMotionGestureEventListener for GDFormInput {
    fn onMotionGestureEvent(&mut self, mut motionGestureEvent: Option<Rc<RefCell<MotionGestureEvent>>>) { Self::onMotionGestureEvent(self, motionGestureEvent) }
    fn onScrolledMotionGestureEvent(&mut self, mut motionGestureEvent: Option<Rc<RefCell<MotionGestureEvent>>>) { Self::onScrolledMotionGestureEvent(self, motionGestureEvent) }
}
impl RawKeyEventListener for GDFormInput {
    fn onEventRaw(&mut self, mut keyCode: i32, mut deviceId: i32, mut repeated: bool) { Self::onEventRaw(self, keyCode, deviceId, repeated) }
}
impl DownKeyEventListenerInterface for GDFormInput {
    fn onDownKeyEvent(&mut self, mut keyInteger: Option<Rc<RefCell<GameKeyEvent>>>) { Self::onDownKeyEvent(self, keyInteger) }
    fn onDownKey(&mut self, mut keyInteger: Option<i32>) { Self::onDownKey(self, keyInteger) }
}

impl GDFormInput {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn onEventRaw(&mut self, mut keyCode: i32, mut deviceId: i32, mut repeated: bool) {
    }
    

    pub fn onEvent(&mut self, mut eventObject: Option<Rc<RefCell<dyn crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObjectDyn>>>) {
    }
    

    pub fn onPressGameKeyEvent(&mut self, mut gameKeyEvent: Option<Rc<RefCell<GameKeyEvent>>>) {
    }
    

    pub fn onDownGameKeyEvent(&mut self, mut gameKeyEvent: Option<Rc<RefCell<GameKeyEvent>>>) {
    }
    

    // throws Exception
    pub fn onDownKeyEvent(&mut self, mut keyInteger: Option<Rc<RefCell<GameKeyEvent>>>) {
    }
    

    // throws Exception
    pub fn onDownKey(&mut self, mut keyInteger: Option<i32>) {
    }
    

    pub fn onUpGameKeyEvent(&mut self, mut gameKeyEvent: Option<Rc<RefCell<GameKeyEvent>>>) {
    }
    

    pub fn onMotionGestureEvent(&mut self, mut motionGestureEvent: Option<Rc<RefCell<MotionGestureEvent>>>) {
    }
    

    pub fn onScrolledMotionGestureEvent(&mut self, mut motionGestureEvent: Option<Rc<RefCell<MotionGestureEvent>>>) {
    }
    

    pub fn keyPressed(&mut self, mut keyCode: i32) {
    }
    

    pub fn keyReleased(&mut self, mut keyCode: i32) {
    }
    

    pub fn keyPressedByDevice(&mut self, mut keyCode: i32, mut deviceId: i32) {
    }
    

    pub fn keyReleasedByDevice(&mut self, mut keyCode: i32, mut deviceId: i32) {
    }
    

    pub fn reset(&mut self) {
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::<dyn KeyInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn KeyInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn DownGameKeyEventListenerInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn DownGameKeyEventListenerInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn BaseMotionGestureEventListener>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn BaseMotionGestureEventListener>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn RawKeyEventListener>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn RawKeyEventListener>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn DownKeyEventListenerInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn DownKeyEventListenerInterface>>));
            crate::java::lang::JavaSelf::java_interface_register(&Some(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::input::event::DownGameKeyEventListenerInterface::DownGameKeyEventListenerInterface>>));
            crate::java::lang::JavaSelf::java_interface_register(&Some(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener::BaseMotionGestureEventListener>>));
            crate::java::lang::JavaSelf::java_interface_register(&Some(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::input::event::DownKeyEventListenerInterface::DownKeyEventListenerInterface>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDFormInput ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::form::GDFormInput::GDFormInputDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::form::GDFormInput::GDFormInputDyn>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
        }
    }
}
pub trait GDFormInputDyn: std::any::Any + crate::org::allbinary::game::input::event::RawKeyEventListener::RawKeyEventListener + crate::org::allbinary::game::input::KeyInterface::KeyInterface {
    fn as_GDFormInput(&self) -> &GDFormInput;
    fn as_GDFormInput_mut(&mut self) -> &mut GDFormInput;
    fn onEvent(&mut self, mut eventObject: Option<Rc<RefCell<dyn crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObjectDyn>>>) { GDFormInput::onEvent(self.as_GDFormInput_mut(), eventObject) }
    fn onPressGameKeyEvent(&mut self, mut gameKeyEvent: Option<Rc<RefCell<GameKeyEvent>>>) { GDFormInput::onPressGameKeyEvent(self.as_GDFormInput_mut(), gameKeyEvent) }
    fn onDownGameKeyEvent(&mut self, mut gameKeyEvent: Option<Rc<RefCell<GameKeyEvent>>>) { GDFormInput::onDownGameKeyEvent(self.as_GDFormInput_mut(), gameKeyEvent) }
    fn onDownKeyEvent(&mut self, mut keyInteger: Option<Rc<RefCell<GameKeyEvent>>>) { GDFormInput::onDownKeyEvent(self.as_GDFormInput_mut(), keyInteger) }
    fn onDownKey(&mut self, mut keyInteger: Option<i32>) { GDFormInput::onDownKey(self.as_GDFormInput_mut(), keyInteger) }
    fn onUpGameKeyEvent(&mut self, mut gameKeyEvent: Option<Rc<RefCell<GameKeyEvent>>>) { GDFormInput::onUpGameKeyEvent(self.as_GDFormInput_mut(), gameKeyEvent) }
    fn onMotionGestureEvent(&mut self, mut motionGestureEvent: Option<Rc<RefCell<MotionGestureEvent>>>) { GDFormInput::onMotionGestureEvent(self.as_GDFormInput_mut(), motionGestureEvent) }
    fn onScrolledMotionGestureEvent(&mut self, mut motionGestureEvent: Option<Rc<RefCell<MotionGestureEvent>>>) { GDFormInput::onScrolledMotionGestureEvent(self.as_GDFormInput_mut(), motionGestureEvent) }
    fn reset(&mut self) { GDFormInput::reset(self.as_GDFormInput_mut()) }
}
impl GDFormInputDyn for GDFormInput {
    fn as_GDFormInput(&self) -> &GDFormInput { self }
    fn as_GDFormInput_mut(&mut self) -> &mut GDFormInput { self }
}


