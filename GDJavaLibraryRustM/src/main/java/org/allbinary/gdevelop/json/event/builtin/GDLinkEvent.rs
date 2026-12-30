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
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::json::JSONObject::JSONObject;
use crate::java::lang::Exception::*;
use super::GDIncludeConfigFactory::GDIncludeConfigFactory;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDLinkEvent {
    pub base: GDEvent,
    pub logUtil: Option<Rc<RefCell<LogUtil>>>,
    pub target: String,
    pub includeConfig: i32,
    pub eventsGroupName: String,
    pub includeStart: i32,
    pub includeEnd: i32,
    pub linkWasInvalid: bool,
}


impl GDLinkEvent {
    

    pub fn new_struct(mut r#type: String, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct(r#type, jsonObject);
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&mut self, mut r#type: String, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) {
        let this: &mut Self = self;
    this.base = GDEvent::new_struct(r#type.clone(), jsonObject.clone());
        this.logUtil = LogUtil::getInstance();
        // super(...) is in the struct literal above
        let mut gdProjectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
        let mut includeConfigFactory: Option<Rc<RefCell<GDIncludeConfigFactory>>> = GDIncludeConfigFactory::getInstance();
        let mut includeJSONObject: Option<Rc<RefCell<JSONObject>>> = jcall!(jsonObject).getJSONObject(({ let java_field = jcall!(gdProjectStrings).INCLUDE.clone(); java_field }).clone());
        this.includeConfig = { let java_value = (jcall!(includeJSONObject).getInt(({ let java_field = jcall!(gdProjectStrings).INCLUDE_CONFIG.clone(); java_field }).clone())).clone(); java_value };
        this.target = { let java_value = (jcall!(jsonObject).getString(({ let java_field = jcall!(gdProjectStrings).TARGET.clone(); java_field }).clone())).clone(); java_value };
        if this.includeConfig == ({ let java_field = jcall!(includeConfigFactory).INCLUDE_ALL.clone(); java_field }) {
            this.eventsGroupName = { let java_value = (({ let java_field = jcall!(StringUtil::getInstance()).NULL_STRING.clone(); java_field })).clone(); java_value }.clone();
        } else if this.includeConfig == ({ let java_field = jcall!(includeConfigFactory).INCLUDE_EVENTS_GROUP.clone(); java_field }) {
            this.eventsGroupName = { let java_value = (jcall!(includeJSONObject).getString(({ let java_field = jcall!(gdProjectStrings).EVENTS_GROUP.clone(); java_field }).clone())).clone(); java_value };
        } else {
            this.eventsGroupName = { let java_value = (({ let java_field = jcall!(StringUtil::getInstance()).NULL_STRING.clone(); java_field })).clone(); java_value }.clone();
            let mut commonStrings: Option<Rc<RefCell<CommonStrings>>> = CommonStrings::getInstance();
            jcall!(this.logUtil).put(({ let java_field = jcall!(commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::<Self>())), ({ let java_field = jcall!(commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(format!("{}: {:?}", "Exception", ())));
        }
        this.includeStart = 0;
        this.includeEnd = 0;
        this.linkWasInvalid = false;
    }

    pub fn new(mut r#type: String, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Option<Rc<RefCell<Self>>> {
        let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
        unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct(r#type, jsonObject);
        this
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDLinkEvent GDEvent ");
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDLinkEvent GDEvent ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: GDEvent::default_struct(),
            logUtil: None,
            target: String::new(),
            includeConfig: 0,
            eventsGroupName: String::new(),
            includeStart: 0,
            includeEnd: 0,
            linkWasInvalid: false,
        }
    }
}
impl std::ops::Deref for GDLinkEvent {
    type Target = GDEvent;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDLinkEvent {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}



