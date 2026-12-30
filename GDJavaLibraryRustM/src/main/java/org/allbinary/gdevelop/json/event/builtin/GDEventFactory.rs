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
use crate::org::json::JSONObject::JSONObject;
use super::GDEventTypeFactory::GDEventTypeFactory;
use super::GDWhileEvent::GDWhileEvent;
use super::GDStandardEvent::GDStandardEvent;
use super::GDRepeatEvent::GDRepeatEvent;
use super::GDLinkEvent::GDLinkEvent;
use super::GDGroupEvent::GDGroupEvent;
use super::GDForEachChildVariableEvent::GDForEachChildVariableEvent;
use super::GDForEachEvent::GDForEachEvent;
use super::GDCommentEvent::GDCommentEvent;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDEventFactory {
}

pub static GDEventFactory_instance: crate::JavaStatic<Option<Rc<RefCell<GDEventFactory>>>> = crate::JavaStatic::new(|| GDEventFactory::new());

impl GDEventFactory {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<GDEventFactory>>> {
        return GDEventFactory_instance.with(Clone::clone).clone();
    }
    

    pub fn create(&mut self, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Option<Rc<RefCell<GDEvent>>> {
        let mut gdProjectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
        let mut eventTypeFactory: Option<Rc<RefCell<GDEventTypeFactory>>> = GDEventTypeFactory::getInstance();
        let mut r#type: String = jcall!(jsonObject).getString(({ let java_field = jcall!(gdProjectStrings).TYPE.clone(); java_field }).clone());
        if (String::from("BuiltinCommonInstructions::JsCode") == r#type.clone()) {
            return GDEvent::new(r#type.clone(), jsonObject.clone());
        }
        r#type = { let java_value = (jcall!(eventTypeFactory).get(r#type.clone())).clone(); java_value };
        if r#type == ({ let java_field = jcall!(eventTypeFactory).COMMENT.clone(); java_field }) {
            return GDCommentEvent::new(r#type.clone(), jsonObject.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        } else if r#type == ({ let java_field = jcall!(eventTypeFactory).FOR_EACH.clone(); java_field }) {
            return GDForEachEvent::new(r#type.clone(), jsonObject.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base.base)));
        } else if r#type == ({ let java_field = jcall!(eventTypeFactory).FOR_EACH_CHILD.clone(); java_field }) {
            return GDForEachChildVariableEvent::new(r#type.clone(), jsonObject.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base.base)));
        } else if r#type == ({ let java_field = jcall!(eventTypeFactory).GROUP.clone(); java_field }) {
            return GDGroupEvent::new(r#type.clone(), jsonObject.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        } else if r#type == ({ let java_field = jcall!(eventTypeFactory).LINK.clone(); java_field }) {
            return GDLinkEvent::new(r#type.clone(), jsonObject.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        } else if r#type == ({ let java_field = jcall!(eventTypeFactory).REPEAT.clone(); java_field }) {
            return GDRepeatEvent::new(r#type.clone(), jsonObject.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base.base)));
        } else if r#type == ({ let java_field = jcall!(eventTypeFactory).STANDARD.clone(); java_field }) {
            return GDStandardEvent::new(r#type.clone(), jsonObject.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        } else if r#type == ({ let java_field = jcall!(eventTypeFactory).WHILE.clone(); java_field }) {
            return GDWhileEvent::new(r#type.clone(), jsonObject.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base.base)));
        }
        return crate::org::allbinary::gdevelop::json::event::GDEvent::GDEvent_NULL_GDEVENT.with(Clone::clone).clone();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
        }
    }
}

