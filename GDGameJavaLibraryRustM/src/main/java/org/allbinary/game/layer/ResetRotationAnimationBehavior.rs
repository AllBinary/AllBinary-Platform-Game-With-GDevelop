// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation;
use crate::org::allbinary::math::FrameUtil::FrameUtil;
use super::ResetAnimationBehavior::ResetAnimationBehavior;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct ResetRotationAnimationBehavior {
    pub base: ResetAnimationBehavior,
    pub frameUtil: Option<Rc<RefCell<FrameUtil>>>,
}

pub static ResetRotationAnimationBehavior_instance: crate::JavaStatic<Option<Rc<RefCell<ResetRotationAnimationBehavior>>>> = crate::JavaStatic::new(|| ResetRotationAnimationBehavior::new());

impl ResetRotationAnimationBehavior {

    pub fn new_struct() -> Self {
        let mut this = Self {
            base: ResetAnimationBehavior::new_struct(),
            frameUtil: None,
        };
        this.frameUtil = FrameUtil::getInstance();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<ResetRotationAnimationBehavior>>> {
        return ResetRotationAnimationBehavior_instance.with(Clone::clone).clone();
    }
    

    pub fn resetAnimation(&mut self, mut indexedAnimationInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>>, mut animationIndex: i32) {
        { let java_arguments = ({ let java_argument = jcall!(self.frameUtil).getFrameForAngle(((0) as i16), 1); java_argument },); crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::setFrame(jcall!(indexedAnimationInterfaceArray[(animationIndex) as usize]), java_arguments.0) };
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " ResetRotationAnimationBehavior ResetAnimationBehavior ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::ResetAnimationBehavior::ResetAnimationBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::ResetAnimationBehavior::ResetAnimationBehaviorDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " ResetRotationAnimationBehavior ResetAnimationBehavior ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::ResetAnimationBehavior::ResetAnimationBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::ResetAnimationBehavior::ResetAnimationBehaviorDyn>>));
        }
        this
    }
}
impl std::ops::Deref for ResetRotationAnimationBehavior {
    type Target = ResetAnimationBehavior;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for ResetRotationAnimationBehavior {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::layer::ResetAnimationBehavior::ResetAnimationBehaviorDyn for ResetRotationAnimationBehavior {
    fn as_ResetAnimationBehavior(&self) -> &crate::org::allbinary::game::layer::ResetAnimationBehavior::ResetAnimationBehavior { &self.base }
    fn as_ResetAnimationBehavior_mut(&mut self) -> &mut crate::org::allbinary::game::layer::ResetAnimationBehavior::ResetAnimationBehavior { &mut self.base }
    fn resetAnimation(&mut self, mut indexedAnimationInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>>, mut animationIndex: i32) { Self::resetAnimation(self, indexedAnimationInterfaceArray, animationIndex) }
}


