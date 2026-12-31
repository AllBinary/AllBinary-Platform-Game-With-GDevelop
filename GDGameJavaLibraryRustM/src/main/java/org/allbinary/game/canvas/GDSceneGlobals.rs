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
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessor;
use crate::org::allbinary::game::input::InputFactory::InputFactory;
use crate::java::lang::ThreadLocal::*;
use super::GDInstructionState::GDInstructionState;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDSceneGlobals {
    pub instructions: Option<Rc<RefCell<GDInstructionState>>>,
    pub anyKeyProcessorArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessorDyn>>>>,
    pub inputProcessorArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessorDyn>>>>,
    pub unmappedInputProcessorArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::input::GameInputProcessor::GameInputProcessorDyn>>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDSceneGlobals
impl crate::java::lang::JavaCycles::JavaTrace for GDSceneGlobals {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.instructions, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.anyKeyProcessorArray, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.inputProcessorArray, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.unmappedInputProcessorArray, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.instructions);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.anyKeyProcessorArray);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.inputProcessorArray);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.unmappedInputProcessorArray);
    }
}

pub static GDSceneGlobals_ACTIVE: crate::JavaStatic<Option<Rc<RefCell<ThreadLocal<Option<Rc<RefCell<dyn GDSceneGlobalsDyn>>>>>>>> = crate::JavaStatic::new(|| ThreadLocal::new());

impl GDSceneGlobals {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            instructions: None,
            anyKeyProcessorArray: Vec::new(),
            inputProcessorArray: Vec::new(),
            unmappedInputProcessorArray: Vec::new(),
        };
        this.instructions = GDInstructionState::new();
        this.anyKeyProcessorArray = vec![None; (1) as usize];
        this.inputProcessorArray = vec![None; (({ let java_field = jcall!(InputFactory::getInstance()).MAX.clone(); java_field })) as usize];
        this.unmappedInputProcessorArray = vec![None; (({ let java_field = jcall!(InputFactory::getInstance()).MAX.clone(); java_field })) as usize];
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn hasCurrent() -> bool {
        return !crate::java::lang::JavaSelf::java_is_null(&(jcall!(GDSceneGlobals_ACTIVE.with(Clone::clone)).get()));
    }
    

    pub fn deactivate(&mut self) {
        if match &(jcall!(GDSceneGlobals_ACTIVE.with(Clone::clone)).get()) { Some(reference) => std::ptr::addr_eq(&*self as *const Self, reference.as_ptr()), None => false } {
            jcall!(GDSceneGlobals_ACTIVE.with(Clone::clone)).remove();
        }
    }
    

    pub fn current() -> Option<Rc<RefCell<dyn GDSceneGlobalsDyn>>> {
        let mut globals: Option<Rc<RefCell<dyn GDSceneGlobalsDyn>>> = { let java_object = (jcall!(GDSceneGlobals_ACTIVE.with(Clone::clone)).get()).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<dyn GDSceneGlobalsDyn>>>>().cloned().expect("ClassCastException")) };
        if crate::java::lang::JavaSelf::java_is_null(&(globals)) {
            panic!("{:?}", format!("{}: {:?}", "IllegalStateException", (String::from("No active GDevelop scene"))));
        }
        return globals.clone();
    }
    

    pub fn activate(&mut self) {
        jcall!(GDSceneGlobals_ACTIVE.with(Clone::clone)).set(crate::java::lang::JavaSelf::java_box_reference(crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self))));
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDSceneGlobals ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            instructions: None,
            anyKeyProcessorArray: Vec::new(),
            inputProcessorArray: Vec::new(),
            unmappedInputProcessorArray: Vec::new(),
        }
    }
}
pub trait GDSceneGlobalsDyn: std::any::Any {
    fn as_GDSceneGlobals(&self) -> &GDSceneGlobals;
    fn as_GDSceneGlobals_mut(&mut self) -> &mut GDSceneGlobals;
    fn deactivate(&mut self) { GDSceneGlobals::deactivate(self.as_GDSceneGlobals_mut()) }
    fn activate(&mut self) { GDSceneGlobals::activate(self.as_GDSceneGlobals_mut()) }
}
impl GDSceneGlobalsDyn for GDSceneGlobals {
    fn as_GDSceneGlobals(&self) -> &GDSceneGlobals { self }
    fn as_GDSceneGlobals_mut(&mut self) -> &mut GDSceneGlobals { self }
}


// Public field names match the named children in a GDevelop coordinate array. 
pub struct VariablePoint {
    pub X: f64,
    pub Y: f64,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of VariablePoint
impl crate::java::lang::JavaCycles::JavaTrace for VariablePoint {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}


impl VariablePoint {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut x: f64, mut y: f64) -> Self {
            let mut this = Self {
            X: 0.0,
            Y: 0.0,
            };
            this.X = x.clone();
            this.Y = y.clone();
            this
        }

        pub fn new(mut x: f64, mut y: f64) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(x, y))))
        }
}

