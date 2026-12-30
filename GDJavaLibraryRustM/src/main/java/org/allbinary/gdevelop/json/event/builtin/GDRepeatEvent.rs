// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::gdevelop::json::GDProjectStrings::GDProjectStrings;
use crate::org::allbinary::gdevelop::json::event::GDExpression::GDExpression;
use crate::org::json::JSONObject::JSONObject;
use super::GDStandardEvent::GDStandardEvent;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDRepeatEvent {
    pub base: GDStandardEvent,
    pub repeatNumberExpression: Option<Rc<RefCell<GDExpression>>>,
    pub repeatNumberExpressionSelected: bool,
}


impl GDRepeatEvent {
    

    pub fn new_struct(mut r#type: String, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Self {
        let mut this = Self {
            base: GDStandardEvent::new_struct(r#type.clone(), jsonObject.clone()),
            repeatNumberExpression: None,
            repeatNumberExpressionSelected: false,
        };
        this.repeatNumberExpressionSelected = false;
        // super(...) is in the struct literal above
        let mut gdProjectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
        this.repeatNumberExpression = { let java_value = (GDExpression::new({ let java_argument = jcall!(jsonObject).getString(({ let java_field = jcall!(gdProjectStrings).REPEAT_EXPRESSION.clone(); java_field }).clone()); java_argument })).clone(); java_value };
        this
    }

    pub fn new(mut r#type: String, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(r#type, jsonObject))))
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: GDStandardEvent::default_struct(),
            repeatNumberExpression: None,
            repeatNumberExpressionSelected: false,
        }
    }
}
impl std::ops::Deref for GDRepeatEvent {
    type Target = GDStandardEvent;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDRepeatEvent {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}



