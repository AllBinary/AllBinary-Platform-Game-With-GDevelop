// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::json::JSONArray::JSONArray;
use crate::org::json::JSONObject::JSONObject;
use super::GDProjectStrings::GDProjectStrings;
use super::GDInitialInstance::GDInitialInstance;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDExternalLayout {
    pub name: String,
    pub initialInstanceList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub associatedLayout: String,
}


impl GDExternalLayout {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Self {
        let mut this = Self {
            name: String::new(),
            initialInstanceList: None,
            associatedLayout: String::new(),
        };
        this.initialInstanceList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        let mut gdProjectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
        this.name = { let java_value = (jcall!(jsonObject).getString(({ let java_field = jcall!(gdProjectStrings).NAME.clone(); java_field }).clone())).clone(); java_value };
        let mut initialInstancesJSONArray: Option<Rc<RefCell<JSONArray>>> = jcall!(jsonObject).getJSONArray(({ let java_field = jcall!(gdProjectStrings).INSTANCES.clone(); java_field }).clone());
        let mut size: i32 = jcall!(initialInstancesJSONArray).length();
        let mut nextJSONObject: Option<Rc<RefCell<JSONObject>>> = None;
        for index in (0..size) {
            nextJSONObject = { let java_value = (jcall!(initialInstancesJSONArray).getJSONObject(index.clone())).clone(); java_value };
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(GDInitialInstance::new(nextJSONObject.clone())),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.initialInstanceList), java_arguments.0) };
        }
        this.associatedLayout = { let java_value = (jcall!(jsonObject).getString(({ let java_field = jcall!(gdProjectStrings).ASSOCIATED_LAYOUT.clone(); java_field }).clone())).clone(); java_value };
        this
    }

    pub fn new(mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(jsonObject))))
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            name: String::new(),
            initialInstanceList: None,
            associatedLayout: String::new(),
        }
    }
}

