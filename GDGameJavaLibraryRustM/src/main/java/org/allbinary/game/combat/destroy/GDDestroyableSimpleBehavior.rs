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
// package org.allbinary.game.combat.destroy
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayer;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use super::DestroyableSimpleBehavior::DestroyableSimpleBehavior;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDDestroyableSimpleBehavior {
    pub base: DestroyableSimpleBehavior,
    pub logUtil: Option<Rc<RefCell<LogUtil>>>,
}

impl crate::org::allbinary::game::combat::destroy::DestroyableInterface::DestroyableInterface for GDDestroyableSimpleBehavior {
    fn isDestroyed(&mut self) -> bool { crate::org::allbinary::game::combat::destroy::DestroyableSimpleBehavior::DestroyableSimpleBehavior::isDestroyed(crate::org::allbinary::game::combat::destroy::DestroyableSimpleBehavior::DestroyableSimpleBehaviorDyn::as_DestroyableSimpleBehavior_mut(self)) }
}
impl crate::org::allbinary::layer::NamedInterface::NamedInterface for GDDestroyableSimpleBehavior {
    fn getName(&mut self) -> String { crate::org::allbinary::game::combat::destroy::DestroyableBaseBehavior::DestroyableBaseBehavior::getName(crate::org::allbinary::game::combat::destroy::DestroyableBaseBehavior::DestroyableBaseBehaviorDyn::as_DestroyableBaseBehavior_mut(self)) }
}

impl GDDestroyableSimpleBehavior {
    

    pub fn new_struct(mut ownerLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn>>>) -> Self {
        let mut this = Self {
            base: DestroyableSimpleBehavior::new_struct(ownerLayer.clone()),
            logUtil: None,
        };
        this.logUtil = LogUtil::getInstance();
        // super(...) is in the struct literal above
        this
    }

    pub fn new(mut ownerLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::CollidableCompositeLayer::CollidableCompositeLayerDyn>>>) -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct(ownerLayer)))))
    }
    

    pub fn setDestroyed(&mut self, mut destroyed: bool) {
        { let java_arguments = (destroyed.clone(),); self.base.setDestroyed(java_arguments.0) };
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::combat::destroy::DestroyableInterface::DestroyableInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::combat::destroy::DestroyableInterface::DestroyableInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::layer::NamedInterface::NamedInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::layer::NamedInterface::NamedInterface>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDDestroyableSimpleBehavior DestroyableSimpleBehavior DestroyableBaseBehavior ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::combat::destroy::DestroyableSimpleBehavior::DestroyableSimpleBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::combat::destroy::DestroyableSimpleBehavior::DestroyableSimpleBehaviorDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::combat::destroy::DestroyableBaseBehavior::DestroyableBaseBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::combat::destroy::DestroyableBaseBehavior::DestroyableBaseBehaviorDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDDestroyableSimpleBehavior DestroyableSimpleBehavior DestroyableBaseBehavior ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::combat::destroy::DestroyableSimpleBehavior::DestroyableSimpleBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::combat::destroy::DestroyableSimpleBehavior::DestroyableSimpleBehaviorDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::combat::destroy::DestroyableBaseBehavior::DestroyableBaseBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::combat::destroy::DestroyableBaseBehavior::DestroyableBaseBehaviorDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDDestroyableSimpleBehavior DestroyableSimpleBehavior DestroyableBaseBehavior ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::combat::destroy::DestroyableBaseBehavior::DestroyableBaseBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::combat::destroy::DestroyableBaseBehavior::DestroyableBaseBehaviorDyn>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: DestroyableSimpleBehavior::default_struct(),
            logUtil: None,
        }
    }
}
impl std::ops::Deref for GDDestroyableSimpleBehavior {
    type Target = DestroyableSimpleBehavior;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDDestroyableSimpleBehavior {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::combat::destroy::DestroyableBaseBehavior::DestroyableBaseBehaviorDyn for GDDestroyableSimpleBehavior {
    fn as_DestroyableBaseBehavior(&self) -> &crate::org::allbinary::game::combat::destroy::DestroyableBaseBehavior::DestroyableBaseBehavior { &self.base.base }
    fn as_DestroyableBaseBehavior_mut(&mut self) -> &mut crate::org::allbinary::game::combat::destroy::DestroyableBaseBehavior::DestroyableBaseBehavior { &mut self.base.base }
    fn isDestroyed(&mut self) -> bool { crate::org::allbinary::game::combat::destroy::DestroyableSimpleBehavior::DestroyableSimpleBehavior::isDestroyed(crate::org::allbinary::game::combat::destroy::DestroyableSimpleBehavior::DestroyableSimpleBehaviorDyn::as_DestroyableSimpleBehavior_mut(self)) }
    fn setDestroyed(&mut self, mut destroyed: bool) { Self::setDestroyed(self, destroyed) }
}
impl crate::org::allbinary::game::combat::destroy::DestroyableSimpleBehavior::DestroyableSimpleBehaviorDyn for GDDestroyableSimpleBehavior {
    fn as_DestroyableSimpleBehavior(&self) -> &crate::org::allbinary::game::combat::destroy::DestroyableSimpleBehavior::DestroyableSimpleBehavior { &self.base }
    fn as_DestroyableSimpleBehavior_mut(&mut self) -> &mut crate::org::allbinary::game::combat::destroy::DestroyableSimpleBehavior::DestroyableSimpleBehavior { &mut self.base }
}


