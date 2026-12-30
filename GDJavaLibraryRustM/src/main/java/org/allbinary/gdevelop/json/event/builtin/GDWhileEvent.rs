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
use crate::org::allbinary::gdevelop::json::event::GDInstruction::GDInstruction;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::json::JSONObject::JSONObject;
use crate::org::json::JSONArray::JSONArray;
use super::GDStandardEvent::GDStandardEvent;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDWhileEvent {
    pub base: GDStandardEvent,
    pub whileConditionInstructionList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub infiniteLoopWarning: bool,
    pub justCreatedByTheUser: bool,
}


impl GDWhileEvent {
    

    pub fn new_struct(mut r#type: String, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Self {
        let mut this = Self {
            base: GDStandardEvent::new_struct(r#type.clone(), jsonObject.clone()),
            whileConditionInstructionList: None,
            infiniteLoopWarning: false,
            justCreatedByTheUser: false,
        };
        this.whileConditionInstructionList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        // super(...) is in the struct literal above
        let mut gdProjectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
        this.justCreatedByTheUser = false;
        this.infiniteLoopWarning = { let java_value = (jcall!(jsonObject).getBoolean(({ let java_field = jcall!(gdProjectStrings).INFINITE_LOOP_WARNING.clone(); java_field }).clone())).clone(); java_value };
        let mut whileConditionJSONArray: Option<Rc<RefCell<JSONArray>>> = jcall!(jsonObject).getJSONArray(({ let java_field = jcall!(gdProjectStrings).WHILE_CONDITIONS.clone(); java_field }).clone());
        let mut size: i32 = jcall!(whileConditionJSONArray).length();
        let mut nextJSONObject: Option<Rc<RefCell<JSONObject>>> = None;
        for index in (0..size) {
            nextJSONObject = { let java_value = (jcall!(whileConditionJSONArray).getJSONObject(index.clone())).clone(); java_value };
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(GDInstruction::new(nextJSONObject.clone())),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.whileConditionInstructionList), java_arguments.0) };
        }
        this
    }

    pub fn new(mut r#type: String, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(r#type, jsonObject))))
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: GDStandardEvent::default_struct(),
            whileConditionInstructionList: None,
            infiniteLoopWarning: false,
            justCreatedByTheUser: false,
        }
    }
}
impl std::ops::Deref for GDWhileEvent {
    type Target = GDStandardEvent;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDWhileEvent {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}



