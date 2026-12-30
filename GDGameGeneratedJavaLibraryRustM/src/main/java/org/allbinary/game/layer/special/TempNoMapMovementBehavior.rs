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

pub struct TempNoMapMovementBehavior {
    pub base: TempMovementBehavior,
}

pub static TempNoMapMovementBehavior_instance: crate::JavaStatic<Option<Rc<RefCell<TempNoMapMovementBehavior>>>> = crate::JavaStatic::new(|| TempNoMapMovementBehavior::new());

impl TempNoMapMovementBehavior {

    pub fn new_struct() -> Self {
        let mut this = Self {
            base: TempMovementBehavior::new_struct(),
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<TempNoMapMovementBehavior>>> {
        return TempNoMapMovementBehavior_instance.with(Clone::clone).clone();
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " TempNoMapMovementBehavior TempMovementBehavior ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::special::TempMovementBehavior::TempMovementBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::special::TempMovementBehavior::TempMovementBehaviorDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " TempNoMapMovementBehavior TempMovementBehavior ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::special::TempMovementBehavior::TempMovementBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::special::TempMovementBehavior::TempMovementBehaviorDyn>>));
        }
        this
    }
}
impl std::ops::Deref for TempNoMapMovementBehavior {
    type Target = TempMovementBehavior;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for TempNoMapMovementBehavior {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::layer::special::TempMovementBehavior::TempMovementBehaviorDyn for TempNoMapMovementBehavior {
    fn as_TempMovementBehavior(&self) -> &crate::org::allbinary::game::layer::special::TempMovementBehavior::TempMovementBehavior { &self.base }
    fn as_TempMovementBehavior_mut(&mut self) -> &mut crate::org::allbinary::game::layer::special::TempMovementBehavior::TempMovementBehavior { &mut self.base }
}


