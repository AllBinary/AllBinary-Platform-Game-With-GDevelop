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
// package org.allbinary.game.layout
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use super::BaseGDNodeStats::BaseGDNodeStats;
use super::CallCountGDNodeStats::CallCountGDNodeStats;
use super::CallStackGDNodeStats::CallStackGDNodeStats;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDNodeStatsFactory {
    pub base: BaseGDNodeStats,
    pub callCountGDNodeStats: Option<Rc<RefCell<CallCountGDNodeStats>>>,
    pub callStackGDNodeStats: Option<Rc<RefCell<CallStackGDNodeStats>>>,
}

pub static GDNodeStatsFactory_instance: crate::JavaStatic<Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStatsDyn>>>> = crate::JavaStatic::new(|| BaseGDNodeStats::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStatsDyn>>));

impl GDNodeStatsFactory {

    pub fn new_struct() -> Self {
        let mut this = Self {
            base: BaseGDNodeStats::new_struct(),
            callCountGDNodeStats: None,
            callStackGDNodeStats: None,
        };
        this.callCountGDNodeStats = CallCountGDNodeStats::new();
        this.callStackGDNodeStats = CallStackGDNodeStats::new();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStatsDyn>>> {
        return GDNodeStatsFactory_instance.with(Clone::clone).clone();
    }
    

    pub fn reset(&mut self) {
        jcall!(self.callCountGDNodeStats).reset();
        jcall!(self.callStackGDNodeStats).reset();
    }
    

    pub fn push(&mut self, mut index: i32, mut name: i32) {
        jcall!(self.callCountGDNodeStats).push(index.clone(), name.clone());
        jcall!(self.callStackGDNodeStats).push(index.clone(), name.clone());
    }
    

    pub fn log(&mut self, mut stringBuilder: Option<Rc<RefCell<StringMaker>>>, mut anyType: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) {
        jcall!(self.callCountGDNodeStats).log(stringBuilder.clone());
        jcall!(self.callStackGDNodeStats).log(stringBuilder.clone(), anyType.clone());
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDNodeStatsFactory BaseGDNodeStats ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStatsDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStatsDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDNodeStatsFactory BaseGDNodeStats ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStatsDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStatsDyn>>));
        }
        this
    }
}
impl std::ops::Deref for GDNodeStatsFactory {
    type Target = BaseGDNodeStats;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDNodeStatsFactory {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStatsDyn for GDNodeStatsFactory {
    fn as_BaseGDNodeStats(&self) -> &crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStats { &self.base }
    fn as_BaseGDNodeStats_mut(&mut self) -> &mut crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStats { &mut self.base }
    fn reset(&mut self) { Self::reset(self) }
    fn push(&mut self, mut index: i32, mut name: i32) { Self::push(self, index, name) }
    fn log(&mut self, mut stringBuilder: Option<Rc<RefCell<StringMaker>>>, mut anyType: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) { Self::log(self, stringBuilder, anyType) }
}


