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
use crate::org::json::JSONArray::JSONArray;
use crate::org::json::JSONException::JSONException;
use crate::org::json::JSONObject::JSONObject;
use super::GDProjectStrings::GDProjectStrings;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDIde {
    pub major: i32,
    pub minor: i32,
    pub build: i32,
    pub revision: i32,
    pub author: String,
    pub packageName: String,
    pub orientation: String,
    pub folderProject: bool,
    pub latestCompilationDirectory: String,
    pub platformSpecificAssets: Option<Rc<RefCell<JSONObject>>>,
    pub loadingScreen: Option<Rc<RefCell<JSONObject>>>,
    pub extensionProperties: Option<Rc<RefCell<JSONArray>>>,
    pub currentPlatformName: String,
    pub platforms: Option<Rc<RefCell<JSONArray>>>,
    pub objectsGroups: Option<Rc<RefCell<JSONArray>>>,
    pub externalEvents: Option<Rc<RefCell<JSONArray>>>,
    pub eventsFunctionsExtensions: Option<Rc<RefCell<JSONArray>>>,
}


impl GDIde {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            major: 0,
            minor: 0,
            build: 0,
            revision: 0,
            author: String::new(),
            packageName: String::new(),
            orientation: String::new(),
            folderProject: false,
            latestCompilationDirectory: String::new(),
            platformSpecificAssets: None,
            loadingScreen: None,
            extensionProperties: None,
            currentPlatformName: String::new(),
            platforms: None,
            objectsGroups: None,
            externalEvents: None,
            eventsFunctionsExtensions: None,
        };
        this.author = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone();
        this.packageName = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone();
        this.orientation = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone();
        this.latestCompilationDirectory = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone();
        this.platformSpecificAssets = unsafe { crate::org::json::JSONObject::JSONObject_NULL_JSONOBJECT.clone() }.clone();
        this.loadingScreen = unsafe { crate::org::json::JSONObject::JSONObject_NULL_JSONOBJECT.clone() }.clone();
        this.extensionProperties = unsafe { crate::org::json::JSONArray::JSONArray_NULL_JSONARRAY.clone() }.clone();
        this.currentPlatformName = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone();
        this.platforms = unsafe { crate::org::json::JSONArray::JSONArray_NULL_JSONARRAY.clone() }.clone();
        this.objectsGroups = unsafe { crate::org::json::JSONArray::JSONArray_NULL_JSONARRAY.clone() }.clone();
        this.externalEvents = unsafe { crate::org::json::JSONArray::JSONArray_NULL_JSONARRAY.clone() }.clone();
        this.eventsFunctionsExtensions = unsafe { crate::org::json::JSONArray::JSONArray_NULL_JSONARRAY.clone() }.clone();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    // throws JSONException
    pub fn load(&mut self, mut gameAsConfiguration: Option<Rc<RefCell<JSONObject>>>) {
        let mut gdProjectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
        let mut versionJSONObject: Option<Rc<RefCell<JSONObject>>> = jcall!(gameAsConfiguration).getJSONObject(({ let java_field = jcall!(gdProjectStrings).GD_VERSION.clone(); java_field }).clone());
        self.major = { let java_value = (jcall!(versionJSONObject).getInt(({ let java_field = jcall!(gdProjectStrings).MAJOR.clone(); java_field }).clone())).clone(); java_value };
        self.minor = { let java_value = (jcall!(versionJSONObject).getInt(({ let java_field = jcall!(gdProjectStrings).MINOR.clone(); java_field }).clone())).clone(); java_value };
        self.build = { let java_value = (jcall!(versionJSONObject).getInt(({ let java_field = jcall!(gdProjectStrings).BUILD.clone(); java_field }).clone())).clone(); java_value };
        self.revision = { let java_value = (jcall!(versionJSONObject).getInt(({ let java_field = jcall!(gdProjectStrings).REVISION.clone(); java_field }).clone())).clone(); java_value };
        let mut propertiesJSONObject: Option<Rc<RefCell<JSONObject>>> = jcall!(gameAsConfiguration).getJSONObject(({ let java_field = jcall!(gdProjectStrings).PROPERTIES.clone(); java_field }).clone());
        self.author = { let java_value = (jcall!(propertiesJSONObject).getString(({ let java_field = jcall!(gdProjectStrings).AUTHOR.clone(); java_field }).clone())).clone(); java_value };
        self.packageName = { let java_value = (jcall!(propertiesJSONObject).getString(({ let java_field = jcall!(gdProjectStrings).PACKAGE_NAME.clone(); java_field }).clone())).clone(); java_value };
        self.orientation = { let java_value = (jcall!(propertiesJSONObject).getString(({ let java_field = jcall!(gdProjectStrings).ORIENTATION.clone(); java_field }).clone())).clone(); java_value };
        self.folderProject = { let java_value = (jcall!(propertiesJSONObject).getBoolean(({ let java_field = jcall!(gdProjectStrings).FOLDER_PROJECT.clone(); java_field }).clone())).clone(); java_value };
        self.latestCompilationDirectory = { let java_value = (jcall!(propertiesJSONObject).getString(({ let java_field = jcall!(gdProjectStrings).LATEST_COMPILATION_DIRECTORY.clone(); java_field }).clone())).clone(); java_value };
        self.platformSpecificAssets = { let java_value = (jcall!(propertiesJSONObject).getJSONObject(({ let java_field = jcall!(gdProjectStrings).PLATFORM_SPECIFIC_ASSETS.clone(); java_field }).clone())).clone(); java_value };
        self.loadingScreen = { let java_value = (jcall!(propertiesJSONObject).getJSONObject(({ let java_field = jcall!(gdProjectStrings).LOADING_SCREEN.clone(); java_field }).clone())).clone(); java_value };
        self.extensionProperties = { let java_value = ((if jcall!(propertiesJSONObject).has(({ let java_field = jcall!(gdProjectStrings).EXTENSION_PROPERTIES.clone(); java_field }).clone()) { jcall!(propertiesJSONObject).getJSONArray(({ let java_field = jcall!(gdProjectStrings).EXTENSION_PROPERTIES.clone(); java_field }).clone()) } else { unsafe { crate::org::json::JSONArray::JSONArray_NULL_JSONARRAY.clone() }.clone() })).clone(); java_value };
        self.currentPlatformName = { let java_value = (jcall!(propertiesJSONObject).getString(({ let java_field = jcall!(gdProjectStrings).CURRENT_PLATFORM.clone(); java_field }).clone())).clone(); java_value };
        self.platforms = { let java_value = (jcall!(propertiesJSONObject).getJSONArray(({ let java_field = jcall!(gdProjectStrings).PLATFORMS.clone(); java_field }).clone())).clone(); java_value };
        self.objectsGroups = { let java_value = (jcall!(gameAsConfiguration).getJSONArray(({ let java_field = jcall!(gdProjectStrings).OBJECT_GROUPS.clone(); java_field }).clone())).clone(); java_value };
        self.externalEvents = { let java_value = (jcall!(gameAsConfiguration).getJSONArray(({ let java_field = jcall!(gdProjectStrings).EXTERNAL_EVENTS.clone(); java_field }).clone())).clone(); java_value };
        self.eventsFunctionsExtensions = { let java_value = (jcall!(gameAsConfiguration).getJSONArray(({ let java_field = jcall!(gdProjectStrings).EVENTS_FUNCTIONS_EXTENSIONS.clone(); java_field }).clone())).clone(); java_value };
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            major: 0,
            minor: 0,
            build: 0,
            revision: 0,
            author: String::new(),
            packageName: String::new(),
            orientation: String::new(),
            folderProject: false,
            latestCompilationDirectory: String::new(),
            platformSpecificAssets: None,
            loadingScreen: None,
            extensionProperties: None,
            currentPlatformName: String::new(),
            platforms: None,
            objectsGroups: None,
            externalEvents: None,
            eventsFunctionsExtensions: None,
        }
    }
}

