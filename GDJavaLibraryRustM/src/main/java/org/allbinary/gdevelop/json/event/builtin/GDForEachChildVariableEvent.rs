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
use crate::org::allbinary::gdevelop::json::event::GDEvent::GDEvent;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::json::JSONArray::JSONArray;
use crate::org::json::JSONObject::JSONObject;
use super::GDStandardEvent::GDStandardEvent;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDForEachChildVariableEvent {
    pub base: GDStandardEvent,
    pub valueIteratorVariableName: String,
    pub keyIteratorVariableName: String,
    pub iterableVariableName: String,
}


impl GDForEachChildVariableEvent {
    

    pub fn new_struct(mut r#type: String, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Self {
        let mut this = Self {
            base: GDStandardEvent::new_struct(r#type.clone(), jsonObject.clone()),
            valueIteratorVariableName: String::new(),
            keyIteratorVariableName: String::new(),
            iterableVariableName: String::new(),
        };
        // super(...) is in the struct literal above
        let mut gdProjectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
        this.valueIteratorVariableName = { let java_value = (jcall!(jsonObject).getString(({ let java_field = jcall!(gdProjectStrings).VALUE_ITERATOR_VARIABLE_NAME.clone(); java_field }).clone())).clone(); java_value };
        this.keyIteratorVariableName = { let java_value = (jcall!(jsonObject).getString(({ let java_field = jcall!(gdProjectStrings).KEY_ITERATOR_VARIABLE_NAME.clone(); java_field }).clone())).clone(); java_value };
        this.iterableVariableName = { let java_value = (jcall!(jsonObject).getString(({ let java_field = jcall!(gdProjectStrings).ITERABLE_VARIABLE_NAME.clone(); java_field }).clone())).clone(); java_value };
        this
    }

    pub fn new(mut r#type: String, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(r#type, jsonObject))))
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: GDStandardEvent::default_struct(),
            valueIteratorVariableName: String::new(),
            keyIteratorVariableName: String::new(),
            iterableVariableName: String::new(),
        }
    }
}
impl std::ops::Deref for GDForEachChildVariableEvent {
    type Target = GDStandardEvent;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDForEachChildVariableEvent {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}



