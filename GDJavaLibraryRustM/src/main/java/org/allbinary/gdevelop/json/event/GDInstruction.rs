// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::gdevelop::json::GDProjectStrings::GDProjectStrings;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::json::JSONArray::JSONArray;
use crate::org::json::JSONObject::JSONObject;
use super::GDExpression::GDExpression;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDInstruction {
    pub typeValue: String,
    pub parametersExpressionList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDInstruction
impl crate::java::lang::JavaCycles::JavaTrace for GDInstruction {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.parametersExpressionList, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.parametersExpressionList);
    }
}


impl GDInstruction {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Self {
        let mut this = Self {
            typeValue: String::new(),
            parametersExpressionList: None,
        };
        this.parametersExpressionList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        let mut gdProjectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
        let mut typeJSONObject: Option<Rc<RefCell<JSONObject>>> = jcall!(jsonObject).getJSONObject(({ let java_field = jcall!(gdProjectStrings).TYPE.clone(); java_field }).clone());
        this.typeValue = { let java_value = (jcall!(typeJSONObject).getString(({ let java_field = jcall!(gdProjectStrings).VALUE.clone(); java_field }).clone())).clone(); java_value };
        let mut expressionJSONArray: Option<Rc<RefCell<JSONArray>>> = jcall!(jsonObject).getJSONArray(({ let java_field = jcall!(gdProjectStrings).PARAMETERS.clone(); java_field }).clone());
        let mut size: i32 = jcall!(expressionJSONArray).length();
        for index in (0..size) {
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(GDExpression::new({ let java_argument = jcall!(expressionJSONArray).getString(index.clone()); java_argument })),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.parametersExpressionList), java_arguments.0) };
        }
        this
    }

    pub fn new(mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jsonObject))))
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            typeValue: String::new(),
            parametersExpressionList: None,
        }
    }
}

