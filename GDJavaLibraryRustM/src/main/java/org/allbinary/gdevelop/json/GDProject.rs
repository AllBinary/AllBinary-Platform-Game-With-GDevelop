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
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::graphics::RectangleFactory::RectangleFactory;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::json::JSONArray::JSONArray;
use crate::org::json::JSONException::JSONException;
use crate::org::json::JSONObject::JSONObject;
use super::GDIde::GDIde;
use super::GDResourcesManager::GDResourcesManager;
use super::GDProjectStrings::GDProjectStrings;
use super::GDObjectFactory::GDObjectFactory;
use super::GDVariable::GDVariable;
use super::GDLayout::GDLayout;
use super::GDExternalLayout::GDExternalLayout;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDProject {
    pub logUtil: Option<Rc<RefCell<LogUtil>>>,
    pub LOAD: String,
    pub OBJECTS: String,
    pub VARIABLES: String,
    pub LAYOUTS: String,
    pub EXTERNAL_LAYOUT: String,
    pub gdIde: Option<Rc<RefCell<GDIde>>>,
    pub packageName: String,
    pub name: String,
    pub version: String,
    pub gameResolutionSize: Option<Rc<RefCell<Rectangle>>>,
    pub maxFPS: i32,
    pub minFPS: i32,
    pub verticalSyncActivatedByDefault: bool,
    pub scaleMode: String,
    pub adaptGameResolutionAtRuntime: bool,
    pub sizeOnStartupMode: String,
    pub projectUuid: String,
    pub resourcesManager: Option<Rc<RefCell<GDResourcesManager>>>,
    pub objectList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub variableList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub layoutList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub externalLayoutList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
}


impl GDProject {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            logUtil: None,
            LOAD: String::new(),
            OBJECTS: String::new(),
            VARIABLES: String::new(),
            LAYOUTS: String::new(),
            EXTERNAL_LAYOUT: String::new(),
            gdIde: None,
            packageName: String::new(),
            name: String::new(),
            version: String::new(),
            gameResolutionSize: None,
            maxFPS: 0,
            minFPS: 0,
            verticalSyncActivatedByDefault: false,
            scaleMode: String::new(),
            adaptGameResolutionAtRuntime: false,
            sizeOnStartupMode: String::new(),
            projectUuid: String::new(),
            resourcesManager: None,
            objectList: None,
            variableList: None,
            layoutList: None,
            externalLayoutList: None,
        };
        this.logUtil = LogUtil::getInstance();
        this.LOAD = String::from("load");
        this.OBJECTS = String::from("GDObjects: ");
        this.VARIABLES = String::from("GDVariables: ");
        this.LAYOUTS = String::from("GDLayouts: ");
        this.EXTERNAL_LAYOUT = String::from("GDExternalLayouts: ");
        this.gdIde = GDIde::new();
        this.packageName = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone();
        this.name = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone();
        this.version = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone();
        this.gameResolutionSize = crate::org::allbinary::graphics::RectangleFactory::RectangleFactory_SINGLETON.with(Clone::clone).clone();
        this.scaleMode = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone();
        this.sizeOnStartupMode = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone();
        this.projectUuid = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone();
        this.resourcesManager = crate::org::allbinary::gdevelop::json::GDResourcesManager::GDResourcesManager_NULL_GDRESOURCEMANAGER.with(Clone::clone).clone();
        this.objectList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.variableList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.layoutList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.externalLayoutList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    // throws JSONException
    pub fn load(&mut self, mut gameAsConfiguration: Option<Rc<RefCell<JSONObject>>>) {
        let mut gdProjectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
        jcall!(self.gdIde).load(gameAsConfiguration.clone());
        let mut properties: Option<Rc<RefCell<JSONObject>>> = jcall!(gameAsConfiguration).getJSONObject(({ let java_field = jcall!(gdProjectStrings).PROPERTIES.clone(); java_field }).clone());
        self.packageName = { let java_value = (jcall!(properties).getString(({ let java_field = jcall!(gdProjectStrings).PACKAGE_NAME.clone(); java_field }).clone())).clone(); java_value };
        self.name = { let java_value = (jcall!(properties).getString(({ let java_field = jcall!(gdProjectStrings).NAME.clone(); java_field }).clone())).clone(); java_value };
        self.version = { let java_value = (jcall!(properties).getString(({ let java_field = jcall!(gdProjectStrings).VERSION.clone(); java_field }).clone())).clone(); java_value };
        let mut width: i32 = jcall!(properties).getInt(({ let java_field = jcall!(gdProjectStrings).WINDOW_WIDTH.clone(); java_field }).clone());
        let mut height: i32 = jcall!(properties).getInt(({ let java_field = jcall!(gdProjectStrings).WINDOW_HEIGHT.clone(); java_field }).clone());
        self.gameResolutionSize = { let java_value = (Rectangle::new({ let java_argument = ({ let java_field = jcall!(PointFactory::getInstance()).ZERO_ZERO.clone(); java_field }).clone(); java_argument }, width.clone(), height.clone())).clone(); java_value };
        self.maxFPS = { let java_value = (jcall!(properties).getInt(({ let java_field = jcall!(gdProjectStrings).MAX_FPS.clone(); java_field }).clone())).clone(); java_value };
        self.minFPS = { let java_value = (jcall!(properties).getInt(({ let java_field = jcall!(gdProjectStrings).MIN_FPS.clone(); java_field }).clone())).clone(); java_value };
        self.verticalSyncActivatedByDefault = { let java_value = (jcall!(properties).getBoolean(({ let java_field = jcall!(gdProjectStrings).VERTICAL_SYNC.clone(); java_field }).clone())).clone(); java_value };
        self.scaleMode = { let java_value = (jcall!(properties).getString(({ let java_field = jcall!(gdProjectStrings).SCALE_MODE.clone(); java_field }).clone())).clone(); java_value };
        self.adaptGameResolutionAtRuntime = { let java_value = (jcall!(properties).has(({ let java_field = jcall!(gdProjectStrings).ADAPT_GAME_RESOLUTION_AT_RUNTIME.clone(); java_field }).clone()) && jcall!(properties).getBoolean(({ let java_field = jcall!(gdProjectStrings).ADAPT_GAME_RESOLUTION_AT_RUNTIME.clone(); java_field }).clone())).clone(); java_value };
        self.sizeOnStartupMode = { let java_value = (jcall!(properties).getString(({ let java_field = jcall!(gdProjectStrings).SIZE_ON_STARTUP_MODE.clone(); java_field }).clone())).clone(); java_value };
        self.projectUuid = { let java_value = ((if jcall!(properties).has(({ let java_field = jcall!(gdProjectStrings).PROJECT_UUID.clone(); java_field }).clone()) { jcall!(properties).getString(({ let java_field = jcall!(gdProjectStrings).PROJECT_UUID.clone(); java_field }).clone()) } else { ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone() })).clone(); java_value };
        let mut resourceJSONObject: Option<Rc<RefCell<JSONObject>>> = jcall!(gameAsConfiguration).getJSONObject(({ let java_field = jcall!(gdProjectStrings).RESOURCES.clone(); java_field }).clone());
        self.resourcesManager = GDResourcesManager::new(resourceJSONObject.clone());
        let mut objectFactory: Option<Rc<RefCell<dyn crate::org::allbinary::gdevelop::json::GDObjectFactory::GDObjectFactoryDyn>>> = GDObjectFactory::getInstance();
        let mut objectJSONArray: Option<Rc<RefCell<JSONArray>>> = jcall!(gameAsConfiguration).getJSONArray(({ let java_field = jcall!(gdProjectStrings).OBJECTS.clone(); java_field }).clone());
        let mut size: i32 = jcall!(objectJSONArray).length();
        let mut objectJSONObject: Option<Rc<RefCell<JSONObject>>> = None;
        for index in (0..size) {
            objectJSONObject = { let java_value = (jcall!(objectJSONArray).getJSONObject(index.clone())).clone(); java_value };
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(jcall!(objectFactory).create(objectJSONObject.clone())),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.objectList), java_arguments.0) };
        }
        { let java_receiver = self.logUtil.clone(); let java_arguments = (format!("{}{}", self.OBJECTS, { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(self.objectList)) }), crate::java_into_object(String::from(std::any::type_name::<Self>())), self.LOAD.clone(),); jcall!(java_receiver).putF(java_arguments.0, java_arguments.1, java_arguments.2); };
        let mut variableJSONArray: Option<Rc<RefCell<JSONArray>>> = jcall!(gameAsConfiguration).getJSONArray(({ let java_field = jcall!(gdProjectStrings).VARIABLES.clone(); java_field }).clone());
        size = { let java_value = (jcall!(variableJSONArray).length()).clone(); java_value };
        for index in (0..size) {
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(GDVariable::new({ let java_argument = jcall!(variableJSONArray).getJSONObject(index.clone()); java_argument })),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.variableList), java_arguments.0) };
        }
        { let java_receiver = self.logUtil.clone(); let java_arguments = (format!("{}{}", self.VARIABLES, { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(self.variableList)) }), crate::java_into_object(String::from(std::any::type_name::<Self>())), self.LOAD.clone(),); jcall!(java_receiver).putF(java_arguments.0, java_arguments.1, java_arguments.2); };
        let mut layoutsJSONArray: Option<Rc<RefCell<JSONArray>>> = jcall!(gameAsConfiguration).getJSONArray(({ let java_field = jcall!(gdProjectStrings).LAYOUTS.clone(); java_field }).clone());
        size = { let java_value = (jcall!(layoutsJSONArray).length()).clone(); java_value };
        for index in (0..size) {
            objectJSONObject = { let java_value = (jcall!(layoutsJSONArray).getJSONObject(index.clone())).clone(); java_value };
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(GDLayout::new(objectJSONObject.clone())),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.layoutList), java_arguments.0) };
        }
        { let java_receiver = self.logUtil.clone(); let java_arguments = (format!("{}{}", self.LAYOUTS, { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(self.layoutList)) }), crate::java_into_object(String::from(std::any::type_name::<Self>())), self.LOAD.clone(),); jcall!(java_receiver).putF(java_arguments.0, java_arguments.1, java_arguments.2); };
        let mut externalLayoutsJSONArray: Option<Rc<RefCell<JSONArray>>> = jcall!(gameAsConfiguration).getJSONArray(({ let java_field = jcall!(gdProjectStrings).EXTERNAL_LAYOUTS.clone(); java_field }).clone());
        size = { let java_value = (jcall!(externalLayoutsJSONArray).length()).clone(); java_value };
        for index in (0..size) {
            objectJSONObject = { let java_value = (jcall!(externalLayoutsJSONArray).getJSONObject(index.clone())).clone(); java_value };
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(GDExternalLayout::new(objectJSONObject.clone())),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.externalLayoutList), java_arguments.0) };
        }
        { let java_receiver = self.logUtil.clone(); let java_arguments = (format!("{}{}", self.EXTERNAL_LAYOUT, { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(self.externalLayoutList)) }), crate::java_into_object(String::from(std::any::type_name::<Self>())), self.LOAD.clone(),); jcall!(java_receiver).putF(java_arguments.0, java_arguments.1, java_arguments.2); };
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDProject ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            logUtil: None,
            LOAD: String::new(),
            OBJECTS: String::new(),
            VARIABLES: String::new(),
            LAYOUTS: String::new(),
            EXTERNAL_LAYOUT: String::new(),
            gdIde: None,
            packageName: String::new(),
            name: String::new(),
            version: String::new(),
            gameResolutionSize: None,
            maxFPS: 0,
            minFPS: 0,
            verticalSyncActivatedByDefault: false,
            scaleMode: String::new(),
            adaptGameResolutionAtRuntime: false,
            sizeOnStartupMode: String::new(),
            projectUuid: String::new(),
            resourcesManager: None,
            objectList: None,
            variableList: None,
            layoutList: None,
            externalLayoutList: None,
        }
    }
}

