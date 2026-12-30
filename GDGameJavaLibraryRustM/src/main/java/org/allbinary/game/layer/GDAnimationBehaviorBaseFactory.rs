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
use super::GDAnimationBehaviorBase::GDAnimationBehaviorBase;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDAnimationBehaviorBaseFactory {
}

pub static GDAnimationBehaviorBaseFactory_instance: crate::JavaStatic<Option<Rc<RefCell<dyn GDAnimationBehaviorBaseFactoryDyn>>>> = crate::JavaStatic::new(|| GDAnimationBehaviorBaseFactory::new().map(|reference| reference as Rc<RefCell<dyn GDAnimationBehaviorBaseFactoryDyn>>));

impl GDAnimationBehaviorBaseFactory {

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
    

    pub fn getInstance() -> Option<Rc<RefCell<dyn GDAnimationBehaviorBaseFactoryDyn>>> {
        return GDAnimationBehaviorBaseFactory_instance.with(Clone::clone).clone();
    }
    

    pub fn create(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>>> {
        return GDAnimationBehaviorBase::getInstance();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
        }
    }
}
pub trait GDAnimationBehaviorBaseFactoryDyn: std::any::Any {
    fn as_GDAnimationBehaviorBaseFactory(&self) -> &GDAnimationBehaviorBaseFactory;
    fn as_GDAnimationBehaviorBaseFactory_mut(&mut self) -> &mut GDAnimationBehaviorBaseFactory;
    fn create(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>>> { GDAnimationBehaviorBaseFactory::create(self.as_GDAnimationBehaviorBaseFactory_mut()) }
}
impl GDAnimationBehaviorBaseFactoryDyn for GDAnimationBehaviorBaseFactory {
    fn as_GDAnimationBehaviorBaseFactory(&self) -> &GDAnimationBehaviorBaseFactory { self }
    fn as_GDAnimationBehaviorBaseFactory_mut(&mut self) -> &mut GDAnimationBehaviorBaseFactory { self }
}


