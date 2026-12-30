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
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation;
use super::GDGameLayer::GDGameLayer;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct ScalableBaseProcessor {
}

pub static ScalableBaseProcessor_instance: crate::JavaStatic<Option<Rc<RefCell<dyn ScalableBaseProcessorDyn>>>> = crate::JavaStatic::new(|| ScalableBaseProcessor::new().map(|reference| reference as Rc<RefCell<dyn ScalableBaseProcessorDyn>>));

impl ScalableBaseProcessor {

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
    

    pub fn getInstance() -> Option<Rc<RefCell<dyn ScalableBaseProcessorDyn>>> {
        return ScalableBaseProcessor_instance.with(Clone::clone).clone();
    }
    

    pub fn process(&mut self, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut initIndexedAnimationInterface: Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>) {
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
        }
    }
}
pub trait ScalableBaseProcessorDyn: std::any::Any {
    fn as_ScalableBaseProcessor(&self) -> &ScalableBaseProcessor;
    fn as_ScalableBaseProcessor_mut(&mut self) -> &mut ScalableBaseProcessor;
    fn process(&mut self, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut initIndexedAnimationInterface: Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>) { ScalableBaseProcessor::process(self.as_ScalableBaseProcessor_mut(), gameLayer, initIndexedAnimationInterface) }
}
impl ScalableBaseProcessorDyn for ScalableBaseProcessor {
    fn as_ScalableBaseProcessor(&self) -> &ScalableBaseProcessor { self }
    fn as_ScalableBaseProcessor_mut(&mut self) -> &mut ScalableBaseProcessor { self }
}


