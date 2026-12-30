// Generated Code Do Not Modify
// package org.allbinary.game.layer.form
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::game::input::event::DownKeyEventListenerInterface::DownKeyEventListenerInterface;
use crate::org::allbinary::game::input::event::GameKeyEvent::GameKeyEvent;
use crate::org::allbinary::game::input::event::RawKeyEventListener::RawKeyEventListener;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::input::motion::gesture::observer::MotionGestureEvent::MotionGestureEvent;
use crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObject;
use crate::java::lang::Exception::*;
use crate::java::lang::RuntimeException::*;
use super::GDGameLayerItemStateListener::GDGameLayerItemStateListener;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDForm {
}

impl RawKeyEventListener for GDForm {
    fn onEventRaw(&mut self, mut keyCode: i32, mut deviceId: i32, mut repeated: bool) { Self::onEventRaw(self, keyCode, deviceId, repeated) }
}
impl DownKeyEventListenerInterface for GDForm {
    fn onDownKeyEvent(&mut self, mut keyInteger: Option<Rc<RefCell<GameKeyEvent>>>) { Self::onDownKeyEvent(self, keyInteger) }
    fn onDownKey(&mut self, mut keyInteger: Option<i32>) { Self::onDownKey(self, keyInteger) }
}
impl crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface for GDForm {
    fn onEvent(&mut self, mut eventObject: Option<Rc<RefCell<dyn crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObjectDyn>>>) { Self::onEvent(self, eventObject) }
}

impl GDForm {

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
    

    pub fn submit(&mut self) {
    }
    

    pub fn open(&mut self) {
    }
    

    // throws Exception
    pub fn close(&mut self) {
    }
    

    pub fn onMotionGestureEvent(&mut self, mut motionGestureEvent: Option<Rc<RefCell<MotionGestureEvent>>>) {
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
    

    pub fn onEvent(&mut self, mut eventObject: Option<Rc<RefCell<dyn crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObjectDyn>>>) {
    }
    

    pub fn append(&mut self, mut gameLayerAsItem: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) -> i32 {
        return -1;
    }
    

    pub fn delete(&mut self, mut itemNum: i32) {
    }
    

    pub fn deleteAll(&mut self) {
    }
    

    pub fn get(&mut self, mut itemNum: i32) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> {
        panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
    }
    

    pub fn getHeight(&mut self) -> i32 {
        return -1;
    }
    

    pub fn getWidth(&mut self) -> i32 {
        return -1;
    }
    

    pub fn insert(&mut self, mut itemNum: i32, mut gameLayerAsItem: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
    }
    

    pub fn set(&mut self, mut itemNum: i32, mut gameLayerAsItem: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
    }
    

    pub fn setItemStateListener(&mut self, mut iListener: Option<Rc<RefCell<dyn GDGameLayerItemStateListener>>>) {
    }
    

    pub fn size(&mut self) -> i32 {
        return 0;
    }
    

    pub fn fireItemStateListener1(&mut self, mut gameLayerAsItem: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn fireItemStateListener(&mut self) {
    }
    

    pub fn hideNotify(&mut self) {
    }
    

    pub fn keyPressed(&mut self, mut keyCode: i32) {
    }
    

    pub fn keyReleased(&mut self, mut keyCode: i32) {
    }
    

    pub fn keyRepeated(&mut self, mut keyCode: i32) {
    }
    

    pub fn keyPressedByDevice(&mut self, mut keyCode: i32, mut deviceId: i32) {
    }
    

    pub fn keyReleasedByDevice(&mut self, mut keyCode: i32, mut deviceId: i32) {
    }
    

    pub fn showNotify(&mut self) {
    }
    

    pub fn traverse(&mut self, mut keyCode: i32, mut top: i32, mut bottom: i32) -> i32 {
        return -1;
    }
    

    pub fn getTopVisibleIndex(&mut self, mut top: i32) -> i32 {
        return -1;
    }
    

    pub fn getBottomVisibleIndex(&mut self, mut bottom: i32) -> i32 {
        return -1;
    }
    

    pub fn getHeightToItem(&mut self, mut itemIndex: i32) -> i32 {
        return -1;
    }
    

    pub fn reset(&mut self) {
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::<dyn RawKeyEventListener>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn RawKeyEventListener>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn DownKeyEventListenerInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn DownKeyEventListenerInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::logic::util::event::EventListenerInterface::EventListenerInterface>>));
            crate::java::lang::JavaSelf::java_interface_register(&Some(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::input::event::DownKeyEventListenerInterface::DownKeyEventListenerInterface>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDForm ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
        }
    }
}

