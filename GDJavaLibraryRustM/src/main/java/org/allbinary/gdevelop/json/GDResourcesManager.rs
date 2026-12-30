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
use crate::org::allbinary::gdevelop::json::resource::GDResourceFactory::GDResourceFactory;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::json::JSONArray::JSONArray;
use crate::org::json::JSONObject::JSONObject;
use super::GDProjectStrings::GDProjectStrings;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDResourcesManager {
    pub logUtil: Option<Rc<RefCell<LogUtil>>>,
    pub RESOURCES: String,
    pub resourceList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
}

pub static GDResourcesManager_NULL_GDRESOURCEMANAGER: crate::JavaStatic<Option<Rc<RefCell<GDResourcesManager>>>> = crate::JavaStatic::new(|| GDResourcesManager::new(unsafe { crate::org::json::JSONObject::JSONObject_NULL_JSONOBJECT.clone() }.clone()));

impl GDResourcesManager {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct(jsonObject);
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&mut self, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) {
        let this: &mut Self = self;
        this.logUtil = LogUtil::getInstance();
        this.RESOURCES = String::from("GDResources: ");
        this.resourceList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        if match (&jsonObject, &unsafe { crate::org::json::JSONObject::JSONObject_NULL_JSONOBJECT.clone() }) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
        } else {
            let mut commonStrings: Option<Rc<RefCell<CommonStrings>>> = CommonStrings::getInstance();
            let mut gdProjectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
            let mut resourceFactory: Option<Rc<RefCell<GDResourceFactory>>> = GDResourceFactory::getInstance();
            let mut conditionJSONArray: Option<Rc<RefCell<JSONArray>>> = jcall!(jsonObject).getJSONArray(({ let java_field = jcall!(gdProjectStrings).RESOURCES.clone(); java_field }).clone());
            let mut size: i32 = jcall!(conditionJSONArray).length();
            let mut nextJSONObject: Option<Rc<RefCell<JSONObject>>> = None;
            for index in (0..size) {
                nextJSONObject = { let java_value = (jcall!(conditionJSONArray).getJSONObject(index.clone())).clone(); java_value };
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(jcall!(resourceFactory).create(nextJSONObject.clone())),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.resourceList), java_arguments.0) };
            }
            { let java_receiver = this.logUtil.clone(); let java_arguments = (format!("{}{}", this.RESOURCES, { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(this.resourceList)) }), crate::java_into_object(String::from(std::any::type_name::<Self>())), ({ let java_field = jcall!(commonStrings).CONSTRUCTOR.clone(); java_field }).clone(),); jcall!(java_receiver).putF(java_arguments.0, java_arguments.1, java_arguments.2); };
        }
    }

    pub fn new(mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Option<Rc<RefCell<Self>>> {
        let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
        unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct(jsonObject);
        this
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDResourcesManager ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            logUtil: None,
            RESOURCES: String::new(),
            resourceList: None,
        }
    }
}

