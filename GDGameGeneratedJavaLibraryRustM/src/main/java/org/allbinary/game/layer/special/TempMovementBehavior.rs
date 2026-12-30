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
// package org.allbinary.game.layer.special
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

pub struct TempMovementBehavior {
}

pub static TempMovementBehavior_NULL_TEMP_MOVEMENT_BEHAVIOR: crate::JavaStatic<Option<Rc<RefCell<dyn TempMovementBehaviorDyn>>>> = crate::JavaStatic::new(|| TempMovementBehavior::new().map(|reference| reference as Rc<RefCell<dyn TempMovementBehaviorDyn>>));

impl TempMovementBehavior {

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

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
        }
    }
}
pub trait TempMovementBehaviorDyn: std::any::Any {
    fn as_TempMovementBehavior(&self) -> &TempMovementBehavior;
    fn as_TempMovementBehavior_mut(&mut self) -> &mut TempMovementBehavior;
}
impl TempMovementBehaviorDyn for TempMovementBehavior {
    fn as_TempMovementBehavior(&self) -> &TempMovementBehavior { self }
    fn as_TempMovementBehavior_mut(&mut self) -> &mut TempMovementBehavior { self }
}


