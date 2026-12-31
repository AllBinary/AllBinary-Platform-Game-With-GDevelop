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
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::json::JSONArray::JSONArray;
use crate::org::json::JSONObject::JSONObject;
use super::GDProjectStrings::GDProjectStrings;
use super::GDVariable::GDVariable;
use super::GDEffect::GDEffect;
use super::GDBehavior::GDBehavior;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDObject {
    pub jsonObject: Option<Rc<RefCell<JSONObject>>>,
    pub r#type: String,
    pub name: String,
    pub tags: String,
    pub variableList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub effectsList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub behaviorContentList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDObject
impl crate::java::lang::JavaCycles::JavaTrace for GDObject {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.jsonObject, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.variableList, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.effectsList, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.behaviorContentList, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.jsonObject);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.variableList);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.effectsList);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.behaviorContentList);
    }
}


impl GDObject {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut r#type: String, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Self {
        let mut this = Self {
            jsonObject: None,
            r#type: String::new(),
            name: String::new(),
            tags: String::new(),
            variableList: None,
            effectsList: None,
            behaviorContentList: None,
        };
        this.variableList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.effectsList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.behaviorContentList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.jsonObject = jsonObject.clone();
        let mut gdProjectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
        this.r#type = r#type.clone();
        this.name = { let java_value = (jcall!(jsonObject).getString(({ let java_field = jcall!(gdProjectStrings).NAME.clone(); java_field }).clone())).clone(); java_value };
        if jcall!(jsonObject).has(({ let java_field = jcall!(gdProjectStrings).TAGS.clone(); java_field }).clone()) {
            this.tags = { let java_value = (jcall!(jsonObject).getString(({ let java_field = jcall!(gdProjectStrings).TAGS.clone(); java_field }).clone())).clone(); java_value };
        } else {
            this.tags = { let java_value = (({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field })).clone(); java_value }.clone();
        }
        let mut variableJSONArray: Option<Rc<RefCell<JSONArray>>> = (if jcall!(jsonObject).has(({ let java_field = jcall!(gdProjectStrings).VARIABLES.clone(); java_field }).clone()) { jcall!(jsonObject).getJSONArray(({ let java_field = jcall!(gdProjectStrings).VARIABLES.clone(); java_field }).clone()) } else { JSONArray::new() });
        let mut size: i32 = jcall!(variableJSONArray).length();
        for index in (0..size) {
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(GDVariable::new({ let java_argument = jcall!(variableJSONArray).getJSONObject(index.clone()); java_argument })),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.variableList), java_arguments.0) };
        }
        if jcall!(jsonObject).has(({ let java_field = jcall!(gdProjectStrings).EFFECTS.clone(); java_field }).clone()) {
            let mut effectsJSONArray: Option<Rc<RefCell<JSONArray>>> = jcall!(jsonObject).getJSONArray(({ let java_field = jcall!(gdProjectStrings).EFFECTS.clone(); java_field }).clone());
            size = { let java_value = (jcall!(effectsJSONArray).length()).clone(); java_value };
            for index in (0..size) {
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(GDEffect::new({ let java_argument = jcall!(effectsJSONArray).getJSONObject(index.clone()); java_argument })),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.effectsList), java_arguments.0) };
            }
        }
        let mut behaviorsJSONArray: Option<Rc<RefCell<JSONArray>>> = (if jcall!(jsonObject).has(({ let java_field = jcall!(gdProjectStrings).BEHAVIORS.clone(); java_field }).clone()) { jcall!(jsonObject).getJSONArray(({ let java_field = jcall!(gdProjectStrings).BEHAVIORS.clone(); java_field }).clone()) } else { JSONArray::new() });
        size = { let java_value = (jcall!(behaviorsJSONArray).length()).clone(); java_value };
        for index in (0..size) {
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(GDBehavior::new({ let java_argument = jcall!(behaviorsJSONArray).getJSONObject(index.clone()); java_argument }).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::gdevelop::json::GDBehavior::GDBehaviorDyn>>)),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.behaviorContentList), java_arguments.0) };
        }
        this
    }

    pub fn new(mut r#type: String, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(r#type, jsonObject))))
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            jsonObject: None,
            r#type: String::new(),
            name: String::new(),
            tags: String::new(),
            variableList: None,
            effectsList: None,
            behaviorContentList: None,
        }
    }
}
pub trait GDObjectDyn: std::any::Any {
    fn as_GDObject(&self) -> &GDObject;
    fn as_GDObject_mut(&mut self) -> &mut GDObject;
}
impl GDObjectDyn for GDObject {
    fn as_GDObject(&self) -> &GDObject { self }
    fn as_GDObject_mut(&mut self) -> &mut GDObject { self }
}


