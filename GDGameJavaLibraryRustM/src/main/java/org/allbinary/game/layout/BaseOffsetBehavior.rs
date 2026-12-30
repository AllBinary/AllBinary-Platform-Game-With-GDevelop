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
// package org.allbinary.game.layout
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct BaseOffsetBehavior {
}

pub static BaseOffsetBehavior_instance: crate::JavaStatic<Option<Rc<RefCell<dyn BaseOffsetBehaviorDyn>>>> = crate::JavaStatic::new(|| BaseOffsetBehavior::new().map(|reference| reference as Rc<RefCell<dyn BaseOffsetBehaviorDyn>>));

impl BaseOffsetBehavior {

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
    

    pub fn getInstance() -> Option<Rc<RefCell<dyn BaseOffsetBehaviorDyn>>> {
        return BaseOffsetBehavior_instance.with(Clone::clone).clone();
    }
    

    pub fn PointX(&mut self, mut value: i32) -> i32 {
        return 0;
    }
    

    pub fn PointY(&mut self, mut value: i32) -> i32 {
        return 0;
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
        }
    }
}
pub trait BaseOffsetBehaviorDyn: std::any::Any {
    fn as_BaseOffsetBehavior(&self) -> &BaseOffsetBehavior;
    fn as_BaseOffsetBehavior_mut(&mut self) -> &mut BaseOffsetBehavior;
    fn PointX(&mut self, mut value: i32) -> i32 { BaseOffsetBehavior::PointX(self.as_BaseOffsetBehavior_mut(), value) }
    fn PointY(&mut self, mut value: i32) -> i32 { BaseOffsetBehavior::PointY(self.as_BaseOffsetBehavior_mut(), value) }
}
impl BaseOffsetBehaviorDyn for BaseOffsetBehavior {
    fn as_BaseOffsetBehavior(&self) -> &BaseOffsetBehavior { self }
    fn as_BaseOffsetBehavior_mut(&mut self) -> &mut BaseOffsetBehavior { self }
}


