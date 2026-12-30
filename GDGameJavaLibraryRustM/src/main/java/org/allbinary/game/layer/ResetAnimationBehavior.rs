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
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::math::FrameUtil::FrameUtil;
use crate::org::allbinary::string::CommonStrings::CommonStrings;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct ResetAnimationBehavior {
}

pub static ResetAnimationBehavior_instance: crate::JavaStatic<Option<Rc<RefCell<dyn ResetAnimationBehaviorDyn>>>> = crate::JavaStatic::new(|| ResetAnimationBehavior::new().map(|reference| reference as Rc<RefCell<dyn ResetAnimationBehaviorDyn>>));

impl ResetAnimationBehavior {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<dyn ResetAnimationBehaviorDyn>>> {
        return ResetAnimationBehavior_instance.with(Clone::clone).clone();
    }
    

    pub fn resetAnimation(&mut self, mut indexedAnimationInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>>, mut animationIndex: i32) {
        { let java_arguments = (0,); crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::setFrame(jcall!(indexedAnimationInterfaceArray[(animationIndex) as usize]), java_arguments.0) };
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
        }
    }
}
pub trait ResetAnimationBehaviorDyn: std::any::Any {
    fn as_ResetAnimationBehavior(&self) -> &ResetAnimationBehavior;
    fn as_ResetAnimationBehavior_mut(&mut self) -> &mut ResetAnimationBehavior;
    fn resetAnimation(&mut self, mut indexedAnimationInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>>, mut animationIndex: i32) { ResetAnimationBehavior::resetAnimation(self.as_ResetAnimationBehavior_mut(), indexedAnimationInterfaceArray, animationIndex) }
}
impl ResetAnimationBehaviorDyn for ResetAnimationBehavior {
    fn as_ResetAnimationBehavior(&self) -> &ResetAnimationBehavior { self }
    fn as_ResetAnimationBehavior_mut(&mut self) -> &mut ResetAnimationBehavior { self }
}


