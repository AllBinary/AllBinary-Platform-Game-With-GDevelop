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
use crate::org::allbinary::gdevelop::json::event::GDInstruction::GDInstruction;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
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

pub struct GDStandardEvent {
    pub base: GDEvent,
    pub conditionList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub actionList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub eventList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
}


impl GDStandardEvent {
    

    pub fn new_struct(mut r#type: String, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Self {
        let mut this = Self {
            base: GDEvent::new_struct(r#type.clone(), jsonObject.clone()),
            conditionList: None,
            actionList: None,
            eventList: None,
        };
        this.conditionList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.actionList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.eventList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        // super(...) is in the struct literal above
        let mut gdProjectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
        let mut eventFactory: Option<Rc<RefCell<GDEventFactory>>> = GDEventFactory::getInstance();
        let mut conditionJSONArray: Option<Rc<RefCell<JSONArray>>> = jcall!(jsonObject).getJSONArray(({ let java_field = jcall!(gdProjectStrings).CONDITIIONS.clone(); java_field }).clone());
        let mut size: i32 = jcall!(conditionJSONArray).length();
        let mut nextJSONObject: Option<Rc<RefCell<JSONObject>>> = None;
        for index in (0..size) {
            nextJSONObject = { let java_value = (jcall!(conditionJSONArray).getJSONObject(index.clone())).clone(); java_value };
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(GDInstruction::new(nextJSONObject.clone())),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.conditionList), java_arguments.0) };
        }
        let mut actionJSONArray: Option<Rc<RefCell<JSONArray>>> = jcall!(jsonObject).getJSONArray(({ let java_field = jcall!(gdProjectStrings).ACTIONS.clone(); java_field }).clone());
        size = { let java_value = (jcall!(actionJSONArray).length()).clone(); java_value };
        for index in (0..size) {
            nextJSONObject = { let java_value = (jcall!(actionJSONArray).getJSONObject(index.clone())).clone(); java_value };
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(GDInstruction::new(nextJSONObject.clone())),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.actionList), java_arguments.0) };
        }
        if jcall!(jsonObject).has(({ let java_field = jcall!(gdProjectStrings).EVENTS.clone(); java_field }).clone()) {
            let mut eventJSONArray: Option<Rc<RefCell<JSONArray>>> = jcall!(jsonObject).getJSONArray(({ let java_field = jcall!(gdProjectStrings).EVENTS.clone(); java_field }).clone());
            size = { let java_value = (jcall!(eventJSONArray).length()).clone(); java_value };
            for index in (0..size) {
                nextJSONObject = { let java_value = (jcall!(eventJSONArray).getJSONObject(index.clone())).clone(); java_value };
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(jcall!(eventFactory).create(nextJSONObject.clone())),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.eventList), java_arguments.0) };
            }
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
            conditionList: None,
            actionList: None,
            eventList: None,
        }
    }
}
impl std::ops::Deref for GDStandardEvent {
    type Target = GDEvent;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDStandardEvent {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}



