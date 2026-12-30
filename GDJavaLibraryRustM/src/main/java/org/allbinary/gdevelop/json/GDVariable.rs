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
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::util::ABHashMap::ABHashMap;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::json::JSONArray::JSONArray;
use crate::org::json::JSONObject::JSONObject;
use super::GDProjectStrings::GDProjectStrings;
use super::GDTypeFactory::GDTypeFactory;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDVariable {
    pub r#type: String,
    pub string: String,
    pub value: f64,
    pub boolValue: bool,
    pub childVariableMap: Option<Rc<RefCell<ABHashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub childVariableList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
}


impl GDVariable {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Self {
        let mut this = Self {
            r#type: String::new(),
            string: String::new(),
            value: 0.0,
            boolValue: false,
            childVariableMap: None,
            childVariableList: None,
        };
        this.childVariableMap = ABHashMap::new();
        this.childVariableList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        let mut gdProjectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
        let mut typeFactory: Option<Rc<RefCell<GDTypeFactory>>> = GDTypeFactory::getInstance();
        this.r#type = { let java_value = ({ let java_receiver = typeFactory.clone(); let java_arguments = ({ let java_argument = jcall!(jsonObject).getString(({ let java_field = jcall!(gdProjectStrings).TYPE.clone(); java_field }).clone()); java_argument },); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result }).clone(); java_value };
        let mut string: String = String::new();
        let mut value: f64 = 0.0;
        let mut boolValue: bool = false;
        if jcall!(typeFactory).isPrimitive(this.r#type.clone()) {
            if this.r#type == ({ let java_field = jcall!(typeFactory).STRING.clone(); java_field }) {
                string = { let java_value = (jcall!(jsonObject).getString(({ let java_field = jcall!(gdProjectStrings).VALUE.clone(); java_field }).clone())).clone(); java_value };
                value = 0.0;
                boolValue = false;
            } else if this.r#type == ({ let java_field = jcall!(typeFactory).NUMBER.clone(); java_field }) {
                string = { let java_value = (({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field })).clone(); java_value }.clone();
                value = { let java_value = (jcall!(jsonObject).getDouble(({ let java_field = jcall!(gdProjectStrings).VALUE.clone(); java_field }).clone())).clone(); java_value };
                boolValue = false;
            } else if this.r#type == ({ let java_field = jcall!(typeFactory).BOOLEAN.clone(); java_field }) {
                string = { let java_value = (({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field })).clone(); java_value }.clone();
                value = 0.0;
                boolValue = { let java_value = (jcall!(jsonObject).getBoolean(({ let java_field = jcall!(gdProjectStrings).VALUE.clone(); java_field }).clone())).clone(); java_value };
            } else {
                string = { let java_value = (({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field })).clone(); java_value }.clone();
                value = 0.0;
                boolValue = false;
            }
        } else {
            string = { let java_value = (({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field })).clone(); java_value }.clone();
            value = 0.0;
            boolValue = false;
            if jcall!(jsonObject).has(({ let java_field = jcall!(gdProjectStrings).CHILDREN.clone(); java_field }).clone()) {
                let mut variableJSONArray: Option<Rc<RefCell<JSONArray>>> = jcall!(jsonObject).getJSONArray(({ let java_field = jcall!(gdProjectStrings).CHILDREN.clone(); java_field }).clone());
                let mut size: i32 = jcall!(variableJSONArray).length();
                let mut childJSONObject: Option<Rc<RefCell<JSONObject>>> = None;
                for index in (0..size) {
                    childJSONObject = { let java_value = (jcall!(variableJSONArray).getJSONObject(index.clone())).clone(); java_value };
                    if this.r#type == ({ let java_field = jcall!(typeFactory).STRUCTURE.clone(); java_field }) {
                        { let java_receiver = this.childVariableMap.clone(); let java_arguments = ({ let java_argument = crate::java_into_object(jcall!(childJSONObject).getString(({ let java_field = jcall!(gdProjectStrings).NAME.clone(); java_field }).clone())); java_argument }, crate::java::lang::JavaSelf::java_box_reference(GDVariable::new(childJSONObject.clone())),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1); };
                    } else if this.r#type == ({ let java_field = jcall!(typeFactory).ARRAY.clone(); java_field }) {
                        { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(GDVariable::new(childJSONObject.clone())),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.childVariableList), java_arguments.0) };
                    }
                }
            }
        }
        this.string = string.clone();
        this.value = value.clone();
        this.boolValue = boolValue.clone();
        this
    }

    pub fn new(mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(jsonObject))))
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            r#type: String::new(),
            string: String::new(),
            value: 0.0,
            boolValue: false,
            childVariableMap: None,
            childVariableList: None,
        }
    }
}

