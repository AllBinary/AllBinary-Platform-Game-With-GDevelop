// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDParameterMetadata {
    pub r#type: String,
    pub supplementaryInformation: String,
    pub optional: bool,
    pub description: String,
    pub codeOnly: bool,
    pub longDescription: String,
    pub defaultValue: String,
    pub name: String,
}


impl GDParameterMetadata {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut r#type: String, mut supplementaryInformation: String, mut optional: bool, mut description: String, mut codeOnly: bool) -> Self {
        let mut this = Self {
            r#type: String::new(),
            supplementaryInformation: String::new(),
            optional: false,
            description: String::new(),
            codeOnly: false,
            longDescription: String::new(),
            defaultValue: String::new(),
            name: String::new(),
        };
        this.longDescription = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone();
        this.defaultValue = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone();
        this.name = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone();
        this.r#type = r#type.clone();
        this.supplementaryInformation = supplementaryInformation.clone();
        this.optional = optional.clone();
        this.description = description.clone();
        this.codeOnly = codeOnly.clone();
        this
    }

    pub fn new(mut r#type: String, mut supplementaryInformation: String, mut optional: bool, mut description: String, mut codeOnly: bool) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(r#type, supplementaryInformation, optional, description, codeOnly))))
    }
    

    pub fn setLongDescription(&mut self, mut longDescription: String) -> &mut Self {
        self.longDescription = longDescription.clone();
        return self;
    }
    

    pub fn setDefaultValue(&mut self, mut defaultValue: String) -> &mut Self {
        self.defaultValue = defaultValue.clone();
        return self;
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            r#type: String::new(),
            supplementaryInformation: String::new(),
            optional: false,
            description: String::new(),
            codeOnly: false,
            longDescription: String::new(),
            defaultValue: String::new(),
            name: String::new(),
        }
    }
}

