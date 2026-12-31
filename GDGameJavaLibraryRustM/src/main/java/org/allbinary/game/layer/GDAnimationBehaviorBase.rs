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
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::animation::AnimationInterfaceFactoryInterface::AnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::java::lang::Exception::*;
use super::GDGameLayer::GDGameLayer;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

fn java_string_hash(text: &str) -> i32 {
    text.chars().fold(0i32, |hash, character| hash.wrapping_mul(31).wrapping_add(character as i32))
}

pub struct GDAnimationBehaviorBase {
    pub logUtil: Option<Rc<RefCell<LogUtil>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDAnimationBehaviorBase
impl crate::java::lang::JavaCycles::JavaTrace for GDAnimationBehaviorBase {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.logUtil, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.logUtil);
    }
}

pub static GDAnimationBehaviorBase_instance: crate::JavaStatic<Option<Rc<RefCell<dyn GDAnimationBehaviorBaseDyn>>>> = crate::JavaStatic::new(|| GDAnimationBehaviorBase::new().map(|reference| reference as Rc<RefCell<dyn GDAnimationBehaviorBaseDyn>>));

impl GDAnimationBehaviorBase {

    pub fn new_struct() -> Self {
        let mut this = Self {
            logUtil: None,
        };
        this.logUtil = LogUtil::getInstance();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<dyn GDAnimationBehaviorBaseDyn>>> {
        return GDAnimationBehaviorBase_instance.with(Clone::clone).clone();
    }
    

    pub fn init(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut animationInterfaceFactoryInterfaceArray: Vec<Option<Rc<RefCell<dyn AnimationInterfaceFactoryInterface>>>>) -> Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>> {
        let mut size: i32 = (animationInterfaceFactoryInterfaceArray.len() as i32).clone();
        let mut initIndexedAnimationInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>> = vec![None; (size) as usize];
        for index in (0..size) {
            match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                initIndexedAnimationInterfaceArray[(index) as usize] = ({ let java_receiver = animationInterfaceFactoryInterfaceArray[(index) as usize].clone(); let java_arguments = (jcall!(gdObject).as_GDObject_mut().hashCode(),); let java_result = jcall!(java_receiver).getInstance(java_arguments.0); java_result }).clone().map(|reference| crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>(reference.as_ref().as_ptr() as *mut () as usize).expect("ClassCastException: incompatible Java class"));
            })) {
                Ok(_) => {}
                Err(e) => {
            let e: String = crate::java::lang::Exception::java_panic_message(&e);

                let mut commonStrings: Option<Rc<RefCell<CommonStrings>>> = CommonStrings::getInstance();
                { let java_receiver = self.logUtil.clone(); let java_arguments = ({ let java_argument = jcall!(StringMaker::new()).append({ let java_argument = jcall!(animationInterfaceFactoryInterfaceArray[(index) as usize]).toString(); java_argument }).append(String::from(" index: ")).appendint(index.clone()).toString(); java_argument }, crate::java_into_object(String::from(std::any::type_name::<Self>())), ({ let java_field = jcall!(commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(e.clone()),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
                { let java_receiver = self.logUtil.clone(); let java_arguments = ({ let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::toString(jcall!(gdObject)) }, crate::java_into_object(String::from(std::any::type_name::<Self>())), ({ let java_field = jcall!(commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(e.clone()),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
                }
            }
        }
        return initIndexedAnimationInterfaceArray.clone();
    }
    

    pub fn setAnimationArray(&mut self, mut rotationAnimationInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>>) {
    }
    

    pub fn hasFocus(&mut self) -> bool {
        return false;
    }
    

    pub fn setFocus(&mut self, mut focused: bool) {
    }
    

    pub fn add(&mut self, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
    }
    

    // throws Exception
    pub fn set(&mut self, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>) {
    }
    

    pub fn setRotation(&mut self, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut angleAdjustment: i16) {
    }
    

    pub fn animate(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut initIndexedAnimationInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>>, mut timeDelta: i64) {
    }
    

    pub fn toString(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut stringBuffer: Option<Rc<RefCell<StringMaker>>>) {
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDAnimationBehaviorBase ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            logUtil: None,
        }
    }
}
pub trait GDAnimationBehaviorBaseDyn: std::any::Any {
    fn as_GDAnimationBehaviorBase(&self) -> &GDAnimationBehaviorBase;
    fn as_GDAnimationBehaviorBase_mut(&mut self) -> &mut GDAnimationBehaviorBase;
    fn init(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut animationInterfaceFactoryInterfaceArray: Vec<Option<Rc<RefCell<dyn AnimationInterfaceFactoryInterface>>>>) -> Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>> { GDAnimationBehaviorBase::init(self.as_GDAnimationBehaviorBase_mut(), gdObject, animationInterfaceFactoryInterfaceArray) }
    fn setAnimationArray(&mut self, mut rotationAnimationInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>>) { GDAnimationBehaviorBase::setAnimationArray(self.as_GDAnimationBehaviorBase_mut(), rotationAnimationInterfaceArray) }
    fn hasFocus(&mut self) -> bool { GDAnimationBehaviorBase::hasFocus(self.as_GDAnimationBehaviorBase_mut()) }
    fn setFocus(&mut self, mut focused: bool) { GDAnimationBehaviorBase::setFocus(self.as_GDAnimationBehaviorBase_mut(), focused) }
    fn add(&mut self, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) { GDAnimationBehaviorBase::add(self.as_GDAnimationBehaviorBase_mut(), gameLayer) }
    fn set(&mut self, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>) { GDAnimationBehaviorBase::set(self.as_GDAnimationBehaviorBase_mut(), gameLayer, gdObject) }
    fn setRotation(&mut self, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut angleAdjustment: i16) { GDAnimationBehaviorBase::setRotation(self.as_GDAnimationBehaviorBase_mut(), gameLayer, angleAdjustment) }
    fn animate(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut initIndexedAnimationInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>>, mut timeDelta: i64) { GDAnimationBehaviorBase::animate(self.as_GDAnimationBehaviorBase_mut(), gdObject, initIndexedAnimationInterfaceArray, timeDelta) }
    fn toString(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut stringBuffer: Option<Rc<RefCell<StringMaker>>>) { GDAnimationBehaviorBase::toString(self.as_GDAnimationBehaviorBase_mut(), gdObject, stringBuffer) }
}
impl GDAnimationBehaviorBaseDyn for GDAnimationBehaviorBase {
    fn as_GDAnimationBehaviorBase(&self) -> &GDAnimationBehaviorBase { self }
    fn as_GDAnimationBehaviorBase_mut(&mut self) -> &mut GDAnimationBehaviorBase { self }
}


