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
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use super::GDParameterFactory::GDParameterFactory;
use super::GDParameterMetadata::GDParameterMetadata;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDExpressionMetadata {
    pub stringUtil: Option<Rc<RefCell<StringUtil>>>,
    pub parameterFactory: Option<Rc<RefCell<GDParameterFactory>>>,
    pub returnType: String,
    pub fullname: String,
    pub description: String,
    pub group: String,
    pub smallIconFilename: String,
    pub extensionNamespace: String,
    pub isPrivate: bool,
    pub parameterMetadataList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub shown: bool,
    pub helpPath: String,
}


impl GDExpressionMetadata {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut returnType: String, mut extensionNamespace: String, mut name: String, mut fullname: String, mut description: String, mut group: String, mut smallicon: String) -> Self {
        let mut this = Self {
            stringUtil: None,
            parameterFactory: None,
            returnType: String::new(),
            fullname: String::new(),
            description: String::new(),
            group: String::new(),
            smallIconFilename: String::new(),
            extensionNamespace: String::new(),
            isPrivate: false,
            parameterMetadataList: None,
            shown: false,
            helpPath: String::new(),
        };
        this.stringUtil = StringUtil::getInstance();
        this.parameterFactory = GDParameterFactory::getInstance();
        this.parameterMetadataList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.helpPath = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone();
        this.returnType = returnType.clone();
        this.extensionNamespace = extensionNamespace.clone();
        this.fullname = fullname.clone();
        this.description = description.clone();
        this.group = group.clone();
        this.shown = true;
        this.smallIconFilename = smallicon.clone();
        this.isPrivate = false;
        this
    }

    pub fn new(mut returnType: String, mut extensionNamespace: String, mut name: String, mut fullname: String, mut description: String, mut group: String, mut smallicon: String) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(returnType, extensionNamespace, name, fullname, description, group, smallicon))))
    }
    

    pub fn addParameter(&mut self, mut r#type: String, mut description: String, mut optionalObjectType: String, mut parameterIsOptional: bool) -> &mut Self {
        let mut supplementaryInformation: String = (if (({ let java_value = jcall!(self.parameterFactory).isObject(r#type.clone()); java_value }) || jcall!(self.parameterFactory).isBehavior(r#type.clone())) { ((if optionalObjectType.is_empty() { ({ let java_field = jcall!(self.stringUtil).EMPTY_STRING.clone(); java_field }).clone() } else { format!("{}{}", self.extensionNamespace, optionalObjectType) })) } else { optionalObjectType.clone() });
        let mut parameterMetadata: Option<Rc<RefCell<GDParameterMetadata>>> = GDParameterMetadata::new(r#type.clone(), supplementaryInformation.clone(), parameterIsOptional.clone(), description.clone(), false);
        jcall!(self.parameterMetadataList).add(crate::java::lang::JavaSelf::java_box_reference(parameterMetadata.clone()));
        return self;
    }
    

    pub fn addCodeOnlyParameter(&mut self, mut r#type: String, mut supplementaryInformation: String) -> &mut Self {
        let mut parameterMetadata: Option<Rc<RefCell<GDParameterMetadata>>> = GDParameterMetadata::new(r#type.clone(), supplementaryInformation.clone(), false, ({ let java_field = jcall!(self.stringUtil).EMPTY_STRING.clone(); java_field }).clone(), true);
        jcall!(self.parameterMetadataList).add(crate::java::lang::JavaSelf::java_box_reference(parameterMetadata.clone()));
        return self;
    }
    

    pub fn setHidden(&mut self) -> &mut Self {
        self.shown = false;
        return self;
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            stringUtil: None,
            parameterFactory: None,
            returnType: String::new(),
            fullname: String::new(),
            description: String::new(),
            group: String::new(),
            smallIconFilename: String::new(),
            extensionNamespace: String::new(),
            isPrivate: false,
            parameterMetadataList: None,
            shown: false,
            helpPath: String::new(),
        }
    }
}

