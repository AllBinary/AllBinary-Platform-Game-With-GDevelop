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
// package org.allbinary.game.init
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::game::resource::ResourceInitialization::ResourceInitialization;
use crate::org::allbinary::game::resource::GDGameJ2MEEarlyResourceInitialization::GDGameJ2MEEarlyResourceInitialization;
use super::BasicBuildGameInitializerFactory::BasicBuildGameInitializerFactory;
use super::J2MEGDGameStaticInitializer::J2MEGDGameStaticInitializer;
use super::GDGameResourceInitialization::GDGameResourceInitialization;
use super::GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization::GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization;
use super::GDGameJ2MEAnimationInterfaceFactoryResourceInitialization::GDGameJ2MEAnimationInterfaceFactoryResourceInitialization;
use super::GameInitializationInterface::GameInitializationInterface;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDGameStaticInitializerFactory {
    pub base: BasicBuildGameInitializerFactory,
}

pub static mut GDGameStaticInitializerFactory_STATIC: std::cell::LazyCell<Option<Rc<RefCell<dyn GameInitializationInterface>>>> = std::cell::LazyCell::new(|| J2MEGDGameStaticInitializer::new(vec![GDGameJ2MEEarlyResourceInitialization::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::resource::ResourceInitialization::ResourceInitializationDyn>>), GDGameResourceInitialization::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::init::GDGameResourceInitialization::GDGameResourceInitializationDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::resource::ResourceInitialization::ResourceInitializationDyn>>), GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::resource::ResourceInitialization::ResourceInitializationDyn>>), GDGameJ2MEAnimationInterfaceFactoryResourceInitialization::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::resource::ResourceInitialization::ResourceInitializationDyn>>)], 15).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::init::GameInitializationInterface::GameInitializationInterface>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::init::GameInitializationInterface::GameInitializationInterface>>));

impl GDGameStaticInitializerFactory {

    pub fn new_struct() -> Self {
        let mut this = Self {
            base: BasicBuildGameInitializerFactory::new_struct(),
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn getInstance(&mut self) -> Option<Rc<RefCell<dyn GameInitializationInterface>>> {
        return unsafe { GDGameStaticInitializerFactory_STATIC.clone() }.clone();
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::init::GameInitializationInterfaceFactoryInterface::GameInitializationInterfaceFactoryInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::init::GameInitializationInterfaceFactoryInterface::GameInitializationInterfaceFactoryInterface>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDGameStaticInitializerFactory BasicBuildGameInitializerFactory ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::init::BasicBuildGameInitializerFactory::BasicBuildGameInitializerFactoryDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::init::BasicBuildGameInitializerFactory::BasicBuildGameInitializerFactoryDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameStaticInitializerFactory BasicBuildGameInitializerFactory ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::init::BasicBuildGameInitializerFactory::BasicBuildGameInitializerFactoryDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::init::BasicBuildGameInitializerFactory::BasicBuildGameInitializerFactoryDyn>>));
        }
        this
    }
}
impl std::ops::Deref for GDGameStaticInitializerFactory {
    type Target = BasicBuildGameInitializerFactory;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDGameStaticInitializerFactory {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::init::BasicBuildGameInitializerFactory::BasicBuildGameInitializerFactoryDyn for GDGameStaticInitializerFactory {
    fn as_BasicBuildGameInitializerFactory(&self) -> &crate::org::allbinary::game::init::BasicBuildGameInitializerFactory::BasicBuildGameInitializerFactory { &self.base }
    fn as_BasicBuildGameInitializerFactory_mut(&mut self) -> &mut crate::org::allbinary::game::init::BasicBuildGameInitializerFactory::BasicBuildGameInitializerFactory { &mut self.base }
}
impl crate::org::allbinary::game::init::GameInitializationInterfaceFactoryInterface::GameInitializationInterfaceFactoryInterface for GDGameStaticInitializerFactory {
    fn getInstance(&mut self) -> Option<Rc<RefCell<dyn GameInitializationInterface>>> { Self::getInstance(self) }
}


