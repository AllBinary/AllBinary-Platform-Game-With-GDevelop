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
use crate::org::allbinary::gdevelop::json::event::GDEvent::GDEvent;
use crate::org::allbinary::gdevelop::json::event::builtin::GDEventFactory::GDEventFactory;
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::org::allbinary::graphics::color::BasicColorFactory::BasicColorFactory;
use crate::org::allbinary::graphics::color::BasicColorUtil::BasicColorUtil;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::json::JSONArray::JSONArray;
use crate::org::json::JSONObject::JSONObject;
use crate::java::lang::Exception::*;
use super::GDProjectStrings::GDProjectStrings;
use super::GDObjectFactory::GDObjectFactory;
use super::GDInitialInstance::GDInitialInstance;
use super::GDVariable::GDVariable;
use super::GDLayer::GDLayer;
use super::GDBehavior::GDBehavior;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDLayout {
    pub logUtil: Option<Rc<RefCell<LogUtil>>>,
    pub name: String,
    pub basicColor: Option<Rc<RefCell<BasicColor>>>,
    pub title: String,
    pub standardSortMethod: bool,
    pub stopSoundsOnStartup: bool,
    pub disableInputWhenNotFocused: bool,
    pub objectList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub initialInstanceList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub layerList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub variableList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub behaviorContentList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub eventList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
}


impl GDLayout {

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
        this.objectList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.initialInstanceList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.layerList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.variableList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.behaviorContentList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.eventList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        let mut gdProjectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
        this.name = { let java_value = (jcall!(jsonObject).getString(({ let java_field = jcall!(gdProjectStrings).NAME.clone(); java_field }).clone())).clone(); java_value };
        this.basicColor = { let java_value = (jcall!(BasicColorFactory::getInstance()).createInstanceARGB({ let java_argument = ({ let java_field = jcall!(BasicColorUtil::getInstance()).ALPHA.clone(); java_field }).clone(); java_argument }, { let java_argument = jcall!(jsonObject).getInt(({ let java_field = jcall!(gdProjectStrings).R.clone(); java_field }).clone()); java_argument }, { let java_argument = jcall!(jsonObject).getInt(({ let java_field = jcall!(gdProjectStrings).G_V.clone(); java_field }).clone()); java_argument }, { let java_argument = jcall!(jsonObject).getInt(({ let java_field = jcall!(gdProjectStrings).B.clone(); java_field }).clone()); java_argument }, this.name.clone())).clone(); java_value };
        if jcall!(jsonObject).has(({ let java_field = jcall!(gdProjectStrings).TITLE.clone(); java_field }).clone()) {
            this.title = { let java_value = (jcall!(jsonObject).getString(({ let java_field = jcall!(gdProjectStrings).TITLE.clone(); java_field }).clone())).clone(); java_value };
        } else {
            this.title = { let java_value = (({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field })).clone(); java_value }.clone();
        }
        this.standardSortMethod = { let java_value = (jcall!(jsonObject).getBoolean(({ let java_field = jcall!(gdProjectStrings).STANDARD_SORT_METHOD.clone(); java_field }).clone())).clone(); java_value };
        this.stopSoundsOnStartup = { let java_value = (jcall!(jsonObject).getBoolean(({ let java_field = jcall!(gdProjectStrings).STOP_SOUNDS_ON_STARTUP.clone(); java_field }).clone())).clone(); java_value };
        this.disableInputWhenNotFocused = { let java_value = (jcall!(jsonObject).getBoolean(({ let java_field = jcall!(gdProjectStrings).DISABLE_INPUT_WHEN_NOT_FOCUSED.clone(); java_field }).clone())).clone(); java_value };
        let mut objectFactory: Option<Rc<RefCell<dyn crate::org::allbinary::gdevelop::json::GDObjectFactory::GDObjectFactoryDyn>>> = GDObjectFactory::getInstance();
        let mut objectJSONArray: Option<Rc<RefCell<JSONArray>>> = jcall!(jsonObject).getJSONArray(({ let java_field = jcall!(gdProjectStrings).OBJECTS.clone(); java_field }).clone());
        let mut size: i32 = jcall!(objectJSONArray).length();
        let mut nextJSONObject: Option<Rc<RefCell<JSONObject>>> = None;
        for index in (0..size) {
            nextJSONObject = { let java_value = (jcall!(objectJSONArray).getJSONObject(index.clone())).clone(); java_value };
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(jcall!(objectFactory).create(nextJSONObject.clone())),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.objectList), java_arguments.0) };
        }
        let mut initialInstancesJSONArray: Option<Rc<RefCell<JSONArray>>> = jcall!(jsonObject).getJSONArray(({ let java_field = jcall!(gdProjectStrings).INSTANCES.clone(); java_field }).clone());
        size = { let java_value = (jcall!(initialInstancesJSONArray).length()).clone(); java_value };
        for index in (0..size) {
            nextJSONObject = { let java_value = (jcall!(initialInstancesJSONArray).getJSONObject(index.clone())).clone(); java_value };
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(GDInitialInstance::new(nextJSONObject.clone())),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.initialInstanceList), java_arguments.0) };
        }
        let mut variableJSONArray: Option<Rc<RefCell<JSONArray>>> = jcall!(jsonObject).getJSONArray(({ let java_field = jcall!(gdProjectStrings).VARIABLES.clone(); java_field }).clone());
        size = { let java_value = (jcall!(variableJSONArray).length()).clone(); java_value };
        for index in (0..size) {
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(GDVariable::new({ let java_argument = jcall!(variableJSONArray).getJSONObject(index.clone()); java_argument })),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.variableList), java_arguments.0) };
        }
        let mut layersJSONArray: Option<Rc<RefCell<JSONArray>>> = jcall!(jsonObject).getJSONArray(({ let java_field = jcall!(gdProjectStrings).LAYERS.clone(); java_field }).clone());
        size = { let java_value = (jcall!(layersJSONArray).length()).clone(); java_value };
        for index in (0..size) {
            nextJSONObject = { let java_value = (jcall!(layersJSONArray).getJSONObject(index.clone())).clone(); java_value };
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(GDLayer::new(nextJSONObject.clone())),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.layerList), java_arguments.0) };
        }
        let mut behaviorsJSONArray: Option<Rc<RefCell<JSONArray>>> = jcall!(jsonObject).getJSONArray(({ let java_field = jcall!(gdProjectStrings).BEHAVIORS_SHARED_DATA.clone(); java_field }).clone());
        size = { let java_value = (jcall!(behaviorsJSONArray).length()).clone(); java_value };
        for index in (0..size) {
            nextJSONObject = { let java_value = (jcall!(behaviorsJSONArray).getJSONObject(index.clone())).clone(); java_value };
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(GDBehavior::new(nextJSONObject.clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::gdevelop::json::GDBehavior::GDBehaviorDyn>>)),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.behaviorContentList), java_arguments.0) };
        }
        let mut eventFactory: Option<Rc<RefCell<GDEventFactory>>> = GDEventFactory::getInstance();
        let mut eventJSONArray: Option<Rc<RefCell<JSONArray>>> = jcall!(jsonObject).getJSONArray(({ let java_field = jcall!(gdProjectStrings).EVENTS.clone(); java_field }).clone());
        size = { let java_value = (jcall!(eventJSONArray).length()).clone(); java_value };
        let mut event: Option<Rc<RefCell<GDEvent>>> = None;
        for index in (0..size) {
            event = { let java_value = ({ let java_receiver = eventFactory.clone(); let java_arguments = ({ let java_argument = jcall!(eventJSONArray).getJSONObject(index.clone()); java_argument },); let java_result = jcall!(java_receiver).create(java_arguments.0); java_result }).clone(); java_value };
            if !match (&event, &crate::org::allbinary::gdevelop::json::event::GDEvent::GDEvent_NULL_GDEVENT.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(event.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(this.eventList), java_arguments.0) };
            } else {
                let mut commonStrings: Option<Rc<RefCell<CommonStrings>>> = CommonStrings::getInstance();
                jcall!(this.logUtil).put(({ let java_field = jcall!(commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::<Self>())), ({ let java_field = jcall!(commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(format!("{}: {:?}", "Exception", ())));
            }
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
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDLayout ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            logUtil: None,
            name: String::new(),
            basicColor: None,
            title: String::new(),
            standardSortMethod: false,
            stopSoundsOnStartup: false,
            disableInputWhenNotFocused: false,
            objectList: None,
            initialInstanceList: None,
            layerList: None,
            variableList: None,
            behaviorContentList: None,
            eventList: None,
        }
    }
}

