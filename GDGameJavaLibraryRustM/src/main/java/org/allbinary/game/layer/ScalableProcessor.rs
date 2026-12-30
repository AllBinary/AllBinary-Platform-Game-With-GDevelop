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
use crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use super::ScalableBaseProcessor::ScalableBaseProcessor;
use super::GDGameLayer::GDGameLayer;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct ScalableProcessor {
    pub base: ScalableBaseProcessor,
}

pub static ScalableProcessor_instance: crate::JavaStatic<Option<Rc<RefCell<ScalableProcessor>>>> = crate::JavaStatic::new(|| ScalableProcessor::new());

impl ScalableProcessor {

    pub fn new_struct() -> Self {
        let mut this = Self {
            base: ScalableBaseProcessor::new_struct(),
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<ScalableProcessor>>> {
        return ScalableProcessor_instance.with(Clone::clone).clone();
    }
    

    pub fn process(&mut self, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut initIndexedAnimationInterface: Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>) {
        let mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
        jcall!(initIndexedAnimationInterface).setScale(({ let java_field = jcall!(gdObject).as_GDObject_mut().scaleX.clone(); java_field }).clone(), ({ let java_field = jcall!(gdObject).as_GDObject_mut().scaleY.clone(); java_field }).clone());
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " ScalableProcessor ScalableBaseProcessor ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::ScalableBaseProcessor::ScalableBaseProcessorDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::ScalableBaseProcessor::ScalableBaseProcessorDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " ScalableProcessor ScalableBaseProcessor ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::ScalableBaseProcessor::ScalableBaseProcessorDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::ScalableBaseProcessor::ScalableBaseProcessorDyn>>));
        }
        this
    }
}
impl std::ops::Deref for ScalableProcessor {
    type Target = ScalableBaseProcessor;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for ScalableProcessor {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::layer::ScalableBaseProcessor::ScalableBaseProcessorDyn for ScalableProcessor {
    fn as_ScalableBaseProcessor(&self) -> &crate::org::allbinary::game::layer::ScalableBaseProcessor::ScalableBaseProcessor { &self.base }
    fn as_ScalableBaseProcessor_mut(&mut self) -> &mut crate::org::allbinary::game::layer::ScalableBaseProcessor::ScalableBaseProcessor { &mut self.base }
    fn process(&mut self, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut initIndexedAnimationInterface: Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>) { Self::process(self, gameLayer, initIndexedAnimationInterface) }
}


