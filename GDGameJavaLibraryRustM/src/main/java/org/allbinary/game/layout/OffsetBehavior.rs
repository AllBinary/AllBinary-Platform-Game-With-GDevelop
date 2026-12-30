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
use super::BaseOffsetBehavior::BaseOffsetBehavior;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct OffsetBehavior {
    pub base: BaseOffsetBehavior,
}

pub static OffsetBehavior_instance: crate::JavaStatic<Option<Rc<RefCell<OffsetBehavior>>>> = crate::JavaStatic::new(|| OffsetBehavior::new());

impl OffsetBehavior {

    pub fn new_struct() -> Self {
        let mut this = Self {
            base: BaseOffsetBehavior::new_struct(),
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<OffsetBehavior>>> {
        return OffsetBehavior_instance.with(Clone::clone).clone();
    }
    

    pub fn PointX(&mut self, mut value: i32) -> i32 {
        return value.clone();
    }
    

    pub fn PointY(&mut self, mut value: i32) -> i32 {
        return value.clone();
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " OffsetBehavior BaseOffsetBehavior ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layout::BaseOffsetBehavior::BaseOffsetBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layout::BaseOffsetBehavior::BaseOffsetBehaviorDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " OffsetBehavior BaseOffsetBehavior ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layout::BaseOffsetBehavior::BaseOffsetBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layout::BaseOffsetBehavior::BaseOffsetBehaviorDyn>>));
        }
        this
    }
}
impl std::ops::Deref for OffsetBehavior {
    type Target = BaseOffsetBehavior;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for OffsetBehavior {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::layout::BaseOffsetBehavior::BaseOffsetBehaviorDyn for OffsetBehavior {
    fn as_BaseOffsetBehavior(&self) -> &crate::org::allbinary::game::layout::BaseOffsetBehavior::BaseOffsetBehavior { &self.base }
    fn as_BaseOffsetBehavior_mut(&mut self) -> &mut crate::org::allbinary::game::layout::BaseOffsetBehavior::BaseOffsetBehavior { &mut self.base }
    fn PointX(&mut self, mut value: i32) -> i32 { Self::PointX(self, value) }
    fn PointY(&mut self, mut value: i32) -> i32 { Self::PointY(self, value) }
}


