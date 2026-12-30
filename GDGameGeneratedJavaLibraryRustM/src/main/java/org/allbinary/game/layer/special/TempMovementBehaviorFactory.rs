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
use super::TempMovementBehavior::TempMovementBehavior;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct TempMovementBehaviorFactory {
    pub movementBehavior: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::special::TempMovementBehavior::TempMovementBehaviorDyn>>>,
}

pub static TempMovementBehaviorFactory_instance: crate::JavaStatic<Option<Rc<RefCell<TempMovementBehaviorFactory>>>> = crate::JavaStatic::new(|| TempMovementBehaviorFactory::new());

impl TempMovementBehaviorFactory {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            movementBehavior: None,
        };
        this.movementBehavior = crate::org::allbinary::game::layer::special::TempMovementBehavior::TempMovementBehavior_NULL_TEMP_MOVEMENT_BEHAVIOR.with(Clone::clone).clone();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<TempMovementBehaviorFactory>>> {
        return TempMovementBehaviorFactory_instance.with(Clone::clone).clone();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            movementBehavior: None,
        }
    }
}

