// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
//  
// By agreeing to this license you and any business entity you represent are 
// legally bound to the AllBinary Open License Version 1 legal agreement. 
//  
// You may obtain the AllBinary Open License Version 1 legal agreement from 
// AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
//  
// Created By: Travis Berthelot 
//   
// Generated Code Do Not Modify
// package org.allbinary.game.layout
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use super::GDNode::GDNode;
use super::GDNodes::GDNodes;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDNodeUtil {
    pub NULL_GDNODE: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>,
    pub gdNodesList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
}

pub static GDNodeUtil_instance: crate::JavaStatic<Option<Rc<RefCell<GDNodeUtil>>>> = crate::JavaStatic::new(|| GDNodeUtil::new());

impl GDNodeUtil {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            NULL_GDNODE: None,
            gdNodesList: None,
        };
        this.NULL_GDNODE = GDNode::new(i32::MIN.clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>);
        this.gdNodesList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<GDNodeUtil>>> {
        return GDNodeUtil_instance.with(Clone::clone).clone();
    }
    

    pub fn getOrCreateInstance(&mut self, mut index: i32) -> Option<Rc<RefCell<GDNodes>>> {
        while index > { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(self.gdNodesList)) } - 1 {
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(GDNodes::new()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.gdNodesList), java_arguments.0) };
        }
        return { let java_object = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(self.gdNodesList), java_arguments.0) }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::<Option<Rc<RefCell<GDNodes>>>>().expect("ClassCastException").clone() }) };
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            NULL_GDNODE: None,
            gdNodesList: None,
        }
    }
}

