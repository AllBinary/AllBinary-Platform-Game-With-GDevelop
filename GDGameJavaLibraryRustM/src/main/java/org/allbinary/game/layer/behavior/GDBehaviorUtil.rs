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
// package org.allbinary.game.layer.behavior
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::lang::RuntimeException::*;
use super::GDBehavior::GDBehavior;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDBehaviorUtil {
    pub PATHFINDING_BEHAVIOR_INDEX: i32,
    pub DRAGGABLE_BEHAVIOR_INDEX: i32,
    pub PHYSICS2_BEHAVIOR_INDEX: i32,
    pub TOPDOWNMOVEMENT_BEHAVIOR_INDEX: i32,
    pub SPRITEPROJECTION_BEHAVIOR_INDEX: i32,
    pub MAX: i32,
}

pub static GDBehaviorUtil_instance: crate::JavaStatic<Option<Rc<RefCell<GDBehaviorUtil>>>> = crate::JavaStatic::new(|| GDBehaviorUtil::new());

impl GDBehaviorUtil {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            PATHFINDING_BEHAVIOR_INDEX: 0,
            DRAGGABLE_BEHAVIOR_INDEX: 0,
            PHYSICS2_BEHAVIOR_INDEX: 0,
            TOPDOWNMOVEMENT_BEHAVIOR_INDEX: 0,
            SPRITEPROJECTION_BEHAVIOR_INDEX: 0,
            MAX: 0,
        };
        this.PATHFINDING_BEHAVIOR_INDEX = 0;
        this.DRAGGABLE_BEHAVIOR_INDEX = 1;
        this.PHYSICS2_BEHAVIOR_INDEX = 2;
        this.TOPDOWNMOVEMENT_BEHAVIOR_INDEX = this.PHYSICS2_BEHAVIOR_INDEX + 1;
        this.SPRITEPROJECTION_BEHAVIOR_INDEX = this.TOPDOWNMOVEMENT_BEHAVIOR_INDEX + 1;
        this.MAX = this.SPRITEPROJECTION_BEHAVIOR_INDEX + 1;
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<GDBehaviorUtil>>> {
        return GDBehaviorUtil_instance.with(Clone::clone).clone();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn getInstance1(&mut self, mut index: i32) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::behavior::GDBehavior::GDBehaviorDyn>>> {
        if index == self.PATHFINDING_BEHAVIOR_INDEX {
            return PathFindingBehavior::PathFindingBehavior::getInstance().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::behavior::GDBehavior::GDBehaviorDyn>>);
        } else if index == self.DRAGGABLE_BEHAVIOR_INDEX {
            return DraggableBehavior::DraggableBehavior::getInstance().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::behavior::GDBehavior::GDBehaviorDyn>>);
        } else {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            PATHFINDING_BEHAVIOR_INDEX: 0,
            DRAGGABLE_BEHAVIOR_INDEX: 0,
            PHYSICS2_BEHAVIOR_INDEX: 0,
            TOPDOWNMOVEMENT_BEHAVIOR_INDEX: 0,
            SPRITEPROJECTION_BEHAVIOR_INDEX: 0,
            MAX: 0,
        }
    }
}

