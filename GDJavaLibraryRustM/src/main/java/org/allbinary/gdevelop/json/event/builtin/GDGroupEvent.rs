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
use crate::org::allbinary::gdevelop::json::event::GDExpression::GDExpression;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::json::JSONArray::JSONArray;
use crate::org::json::JSONObject::JSONObject;
use super::GDEventFactory::GDEventFactory;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDGroupEvent {
    pub base: GDEvent,
    pub name: String,
    pub source: String,
    pub creationTime: i32,
    pub colorR: i32,
    pub colorG: i32,
    pub colorB: i32,
    pub parametersExpressionList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub eventList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
}


impl GDGroupEvent {
    

    pub fn new_struct(mut r#type: String, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Self {
        let mut this = Self {
            base: GDEvent::new_struct(r#type.clone(), jsonObject.clone()),
            name: String::new(),
            source: String::new(),
            creationTime: 0,
            colorR: 0,
            colorG: 0,
            colorB: 0,
            parametersExpressionList: None,
            eventList: None,
        };
        this.parametersExpressionList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.eventList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        // super(...) is in the struct literal above
        let mut gdProjectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
        let mut eventFactory: Option<Rc<RefCell<GDEventFactory>>> = GDEventFactory::getInstance();
        this.name = { let java_value = (jcall!(jsonObject).getString(({ let java_field = jcall!(gdProjectStrings).NAME.clone(); java_field }).clone())).clone(); java_value };
        this.source = { let java_value = (jcall!(jsonObject).getString(({ let java_field = jcall!(gdProjectStrings).SOURCE.clone(); java_field }).clone())).clone(); java_value };
        this.creationTime = { let java_value = (jcall!(jsonObject).getInt(({ let java_field = jcall!(gdProjectStrings).CREATION_TIME.clone(); java_field }).clone())).clone(); java_value };
        this.colorR = { let java_value = (jcall!(jsonObject).getInt(({ let java_field = jcall!(gdProjectStrings).COLOR_R.clone(); java_field }).clone())).clone(); java_value };
        this.colorG = { let java_value = (jcall!(jsonObject).getInt(({ let java_field = jcall!(gdProjectStrings).COLOR_G.clone(); java_field }).clone())).clone(); java_value };
        this.colorB = { let java_value = (jcall!(jsonObject).getInt(({ let java_field = jcall!(gdProjectStrings).COLOR_B.clone(); java_field }).clone())).clone(); java_value };
        let mut expressionJSONArray: Option<Rc<RefCell<JSONArray>>> = jcall!(jsonObject).getJSONArray(({ let java_field = jcall!(gdProjectStrings).PARAMETERS.clone(); java_field }).clone());
        let mut size: i32 = jcall!(expressionJSONArray).length();
        let mut nextJSONObject: Option<Rc<RefCell<JSONObject>>> = None;
        for index in (0..size) {
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(GDExpression::new({ let java_argument = jcall!(expressionJSONArray).getString(index.clone()); java_argument })),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.parametersExpressionList), java_arguments.0) };
        }
        let mut eventJSONArray: Option<Rc<RefCell<JSONArray>>> = jcall!(jsonObject).getJSONArray(({ let java_field = jcall!(gdProjectStrings).EVENTS.clone(); java_field }).clone());
        size = { let java_value = (jcall!(eventJSONArray).length()).clone(); java_value };
        for index in (0..size) {
            nextJSONObject = { let java_value = (jcall!(eventJSONArray).getJSONObject(index.clone())).clone(); java_value };
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(jcall!(eventFactory).create(nextJSONObject.clone())),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.eventList), java_arguments.0) };
        }
        this
    }

    pub fn new(mut r#type: String, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(r#type, jsonObject))))
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: GDEvent::default_struct(),
            name: String::new(),
            source: String::new(),
            creationTime: 0,
            colorR: 0,
            colorG: 0,
            colorB: 0,
            parametersExpressionList: None,
            eventList: None,
        }
    }
}
impl std::ops::Deref for GDGroupEvent {
    type Target = GDEvent;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDGroupEvent {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}



