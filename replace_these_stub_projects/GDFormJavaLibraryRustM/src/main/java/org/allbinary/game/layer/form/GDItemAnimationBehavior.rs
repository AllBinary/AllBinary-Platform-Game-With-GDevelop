// Generated Code Do Not Modify
// package org.allbinary.game.layer.form
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::game::input::GameKey::GameKey;
use crate::org::allbinary::game::input::GameKeyFactory::GameKeyFactory;
use crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBase;
use crate::org::allbinary::input::motion::gesture::observer::MotionGestureEvent::MotionGestureEvent;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDItemAnimationBehavior {
    pub base: GDAnimationBehaviorBase,
    pub gameKeyFactory: Option<Rc<RefCell<GameKeyFactory>>>,
    pub hasFocus: bool,
}


impl GDItemAnimationBehavior {

    pub fn new_struct() -> Self {
        let mut this = Self {
            base: GDAnimationBehaviorBase::new_struct(),
            gameKeyFactory: None,
            hasFocus: false,
        };
        this.gameKeyFactory = GameKeyFactory::getInstance();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn select(&mut self, mut gameKey: Option<Rc<RefCell<GameKey>>>, mut keyCode: i32) -> i32 {
        return 0;
    }
    

    pub fn onMotionGestureEvent(&mut self, mut motionGestureEvent: Option<Rc<RefCell<MotionGestureEvent>>>) {
    }
    

    pub fn keyPressed(&mut self, mut keyCode: i32) {
    }
    

    pub fn isFocusable(&mut self) -> bool {
        return true;
    }
    

    pub fn setFocus(&mut self, mut hasFocus: bool) {
        self.hasFocus = hasFocus.clone();
    }
    

    pub fn hasFocus(&mut self) -> bool {
        return self.hasFocus.clone();
    }
    

    pub fn traverse(&mut self, mut gameKeyCode: i32, mut top: i32, mut bottom: i32, mut action: bool) -> i32 {
        return 0;
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDItemAnimationBehavior GDAnimationBehaviorBase ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::form::GDItemAnimationBehavior::GDItemAnimationBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::form::GDItemAnimationBehavior::GDItemAnimationBehaviorDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDItemAnimationBehavior GDAnimationBehaviorBase ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>>));
        }
        this
    }
}
impl std::ops::Deref for GDItemAnimationBehavior {
    type Target = GDAnimationBehaviorBase;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDItemAnimationBehavior {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

pub trait GDItemAnimationBehaviorDyn: crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn {
    fn as_GDItemAnimationBehavior(&self) -> &GDItemAnimationBehavior;
    fn as_GDItemAnimationBehavior_mut(&mut self) -> &mut GDItemAnimationBehavior;
    fn select(&mut self, mut gameKey: Option<Rc<RefCell<GameKey>>>, mut keyCode: i32) -> i32 { GDItemAnimationBehavior::select(self.as_GDItemAnimationBehavior_mut(), gameKey, keyCode) }
    fn onMotionGestureEvent(&mut self, mut motionGestureEvent: Option<Rc<RefCell<MotionGestureEvent>>>) { GDItemAnimationBehavior::onMotionGestureEvent(self.as_GDItemAnimationBehavior_mut(), motionGestureEvent) }
    fn keyPressed(&mut self, mut keyCode: i32) { GDItemAnimationBehavior::keyPressed(self.as_GDItemAnimationBehavior_mut(), keyCode) }
    fn isFocusable(&mut self) -> bool { GDItemAnimationBehavior::isFocusable(self.as_GDItemAnimationBehavior_mut()) }
    fn traverse(&mut self, mut gameKeyCode: i32, mut top: i32, mut bottom: i32, mut action: bool) -> i32 { GDItemAnimationBehavior::traverse(self.as_GDItemAnimationBehavior_mut(), gameKeyCode, top, bottom, action) }
}
impl GDItemAnimationBehaviorDyn for GDItemAnimationBehavior {
    fn as_GDItemAnimationBehavior(&self) -> &GDItemAnimationBehavior { self }
    fn as_GDItemAnimationBehavior_mut(&mut self) -> &mut GDItemAnimationBehavior { self }
}

impl crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn for GDItemAnimationBehavior {
    fn as_GDAnimationBehaviorBase(&self) -> &crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBase { &self.base }
    fn as_GDAnimationBehaviorBase_mut(&mut self) -> &mut crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBase { &mut self.base }
    fn hasFocus(&mut self) -> bool { Self::hasFocus(self) }
    fn setFocus(&mut self, mut hasFocus: bool) { Self::setFocus(self, hasFocus) }
}


