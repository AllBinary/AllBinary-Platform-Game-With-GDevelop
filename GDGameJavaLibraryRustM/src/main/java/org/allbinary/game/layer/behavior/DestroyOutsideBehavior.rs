//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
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
// package org.allbinary.game.layer.behavior
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::layout::GDUtil::GDUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use super::GDBehavior::GDBehavior;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct DestroyOutsideBehavior {
    pub base: GDBehavior,
    pub gdUtil: Option<Rc<RefCell<GDUtil>>>,
}


impl DestroyOutsideBehavior {

    pub fn new_struct() -> Self {
        let mut this = Self {
            base: GDBehavior::new_struct(),
            gdUtil: None,
        };
        this.gdUtil = GDUtil::getInstance();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn process(&mut self, mut gameLayerList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut index: i32, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) -> bool {
        return self.process4(gameLayerList.clone(), index.clone(), graphics.clone(), 0.0);
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn process4(&mut self, mut gameLayerList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut index: i32, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut border: f64) -> bool {
        return { let java_arguments = (gameLayerList.clone(), index.clone(), graphics.clone(), border.clone(), { let java_argument = self.SceneWindowWidth(); java_argument }, self.SceneWindowHeight(),); self.process6(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5) };
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn process6(&mut self, mut gameLayerList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut index: i32, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut border: f64, mut sceneWidth: i32, mut sceneHeight: i32) -> bool {
        let mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = { let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(gameLayerList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>) }) };
        let mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
        if crate::java::lang::JavaSelf::java_is_null(&(gdObject)) {
            return false;
        }
        if ((({ let java_field = jcall!(gdObject).as_GDObject_mut().xP.clone(); java_field })) as f64) > ((sceneWidth + jcall!(gdObject).Width(graphics.clone())) as f64) + border {
            return true;
        }
        if ((({ let java_field = jcall!(gdObject).as_GDObject_mut().yP.clone(); java_field })) as f64) > ((sceneHeight + jcall!(gdObject).Height(graphics.clone())) as f64) + border {
            return true;
        }
        if ((({ let java_field = jcall!(gdObject).as_GDObject_mut().yP.clone(); java_field }) + jcall!(gdObject).Height(graphics.clone())) as f64) < -border {
            return true;
        }
        if ((({ let java_field = jcall!(gdObject).as_GDObject_mut().xP.clone(); java_field }) + jcall!(gdObject).Width(graphics.clone())) as f64) < -border {
            return true;
        }
        return false;
    }
    

    pub fn SceneWindowWidth(&mut self) -> i32 {
        return jcall!(self.gdUtil).SceneWindowWidth();
    }
    

    pub fn SceneWindowHeight(&mut self) -> i32 {
        return jcall!(self.gdUtil).SceneWindowHeight();
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " DestroyOutsideBehavior GDBehavior ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::behavior::GDBehavior::GDBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::behavior::GDBehavior::GDBehaviorDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " DestroyOutsideBehavior GDBehavior ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::behavior::GDBehavior::GDBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::behavior::GDBehavior::GDBehaviorDyn>>));
        }
        this
    }
}
impl std::ops::Deref for DestroyOutsideBehavior {
    type Target = GDBehavior;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for DestroyOutsideBehavior {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::layer::behavior::GDBehavior::GDBehaviorDyn for DestroyOutsideBehavior {
    fn as_GDBehavior(&self) -> &crate::org::allbinary::game::layer::behavior::GDBehavior::GDBehavior { &self.base }
    fn as_GDBehavior_mut(&mut self) -> &mut crate::org::allbinary::game::layer::behavior::GDBehavior::GDBehavior { &mut self.base }
    fn process(&mut self, mut gameLayerList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut index: i32, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>) -> bool { Self::process(self, gameLayerList, index, graphics) }
}


