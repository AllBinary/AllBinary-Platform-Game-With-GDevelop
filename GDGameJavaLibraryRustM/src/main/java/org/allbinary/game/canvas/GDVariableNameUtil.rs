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
use crate::org::allbinary::logic::NullUtil::NullUtil;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDVariableNameUtil {
    pub NOT_FOUND: Option<Rc<RefCell<Box<dyn std::any::Any>>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDVariableNameUtil
impl crate::java::lang::JavaCycles::JavaTrace for GDVariableNameUtil {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.NOT_FOUND, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.NOT_FOUND);
    }
}

pub static GDVariableNameUtil_instance: crate::JavaStatic<Option<Rc<RefCell<GDVariableNameUtil>>>> = crate::JavaStatic::new(|| GDVariableNameUtil::new());

impl GDVariableNameUtil {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<GDVariableNameUtil>>> {
        return GDVariableNameUtil_instance.with(Clone::clone).clone();
    }
    

    pub fn new_struct() -> Self {
        let mut this = Self {
            NOT_FOUND: None,
        };
        this.NOT_FOUND = ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
    

    pub fn convert(&mut self, mut old: i32, mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) -> i32 {
        return (if crate::java::lang::Number::java_is_number(&(value)) { crate::java::lang::Number::java_number_int(&(((value).clone() /* as Number */))) } else { old.clone() });
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn convert_long_Any(&mut self, mut old: i64, mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) -> i64 {
        return (if crate::java::lang::Number::java_is_number(&(value)) { crate::java::lang::Number::java_number_long(&(((value).clone() /* as Number */))) } else { old.clone() });
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn convert_float_Any(&mut self, mut old: f32, mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) -> f32 {
        return (if crate::java::lang::Number::java_is_number(&(value)) { crate::java::lang::Number::java_number_float(&(((value).clone() /* as Number */))) } else { old.clone() });
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn convert_double_Any(&mut self, mut old: f64, mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) -> f64 {
        return (if crate::java::lang::Number::java_is_number(&(value)) { crate::java::lang::Number::java_number_double(&(((value).clone() /* as Number */))) } else { old.clone() });
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn convert_boolean_Any(&mut self, mut old: bool, mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) -> bool {
        return (if (value).is_some() /* instanceof Boolean */ { ({ let java_object = (value).clone(); java_object.as_ref().map(|object| { let object = object.borrow(); object.downcast_ref::<bool>().copied().or_else(|| object.downcast_ref::<Option<bool>>().copied().flatten()).expect("ClassCastException") }) }).unwrap() } else { old.clone() });
    }
    

    pub fn arrayValue<T>(&mut self, mut current: T, mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) -> T {
        if !crate::java::lang::JavaSelf::java_is_null(&(value)) && (std::any::type_name_of_val(&current) == std::any::type_name_of_val(&value)) {
            return (value).clone() /* as T */;
        }
        return current.clone();
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn convert_String_Any(&mut self, mut old: String, mut value: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) -> String {
        return { let java_object = (value).clone(); let value = jcall!(java_object); let value = value.as_ref(); if let Some(text) = value.downcast_ref::<String>() { text.clone() } else if let Some(number) = value.downcast_ref::<i32>() { number.to_string() } else if let Some(number) = value.downcast_ref::<i64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f64>() { number.to_string() } else if let Some(number) = value.downcast_ref::<f32>() { number.to_string() } else { format!("{:?}", value.type_id()) } };
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            NOT_FOUND: None,
        }
    }
}

