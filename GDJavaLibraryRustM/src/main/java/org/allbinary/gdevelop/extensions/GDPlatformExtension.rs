// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::gdevelop::extensions::builtin::metadata::GDBehaviorMetadata::GDBehaviorMetadata;
use crate::org::allbinary::gdevelop::project::GDProjectBehavior::GDProjectBehavior;
use crate::org::allbinary::gdevelop::project::GDProjectBehaviorsSharedData::GDProjectBehaviorsSharedData;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDPlatformExtension {
    pub base: GDBehaviorMetadata,
    pub NAMESPACE_SEP: String,
}

pub static GDPlatformExtension_instance: crate::JavaStatic<Option<Rc<RefCell<GDPlatformExtension>>>> = crate::JavaStatic::new(|| GDPlatformExtension::new());

impl GDPlatformExtension {
    

    pub fn getInstance() -> Option<Rc<RefCell<GDPlatformExtension>>> {
        return GDPlatformExtension_instance.with(Clone::clone).clone();
    }
    

    pub fn new_struct() -> Self {
        let mut this = Self {
            base: GDBehaviorMetadata::new_struct({ let java_argument = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(); java_argument }, { let java_argument = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(); java_argument }, { let java_argument = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(); java_argument }, { let java_argument = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(); java_argument }, { let java_argument = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(); java_argument }, { let java_argument = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(); java_argument }, { let java_argument = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(); java_argument }, { let java_argument = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(); java_argument }, crate::org::allbinary::gdevelop::project::GDProjectBehavior::GDProjectBehavior_NULL_GDBEHAVIOR.with(Clone::clone).clone(), crate::org::allbinary::gdevelop::project::GDProjectBehaviorsSharedData::GDProjectBehaviorsSharedData_NULL_GDBEHAVIORSHAREDDATA.with(Clone::clone).clone()),
            NAMESPACE_SEP: String::new(),
        };
        this.NAMESPACE_SEP = String::from("::");
        // super(...) is in the struct literal above
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
}
impl std::ops::Deref for GDPlatformExtension {
    type Target = GDBehaviorMetadata;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDPlatformExtension {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}



