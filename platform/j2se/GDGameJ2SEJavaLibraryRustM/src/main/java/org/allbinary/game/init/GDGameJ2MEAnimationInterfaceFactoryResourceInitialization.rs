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
use crate::org::allbinary::animation::image::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory;
use crate::org::allbinary::animation::image::GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory;
use crate::org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory::FeaturedAnimationInterfaceFactoryInterfaceFactory;
use crate::org::allbinary::game::resource::ResourceInitialization::ResourceInitialization;
use crate::org::allbinary::input::motion::button::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory;
use crate::org::allbinary::input::motion::button::TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory::TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory;
use crate::java::lang::Exception::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDGameJ2MEAnimationInterfaceFactoryResourceInitialization {
    pub base: ResourceInitialization,
}


impl GDGameJ2MEAnimationInterfaceFactoryResourceInitialization {
    

    pub fn new_struct() -> Self {
        let mut this = Self {
            base: ResourceInitialization::new_struct(),
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    // throws Exception
    pub fn init(&mut self) {
        let mut featuredAnimationInterfaceFactoryInterfaceFactory: Option<Rc<RefCell<FeaturedAnimationInterfaceFactoryInterfaceFactory>>> = FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance();
        { let java_arguments = (GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::new(crate::org::allbinary::animation::image::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_IMAGE_ANIMATIONS.with(Clone::clone).clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::animation::image::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactoryDyn>>).map(|reference| crate::java::lang::JavaSelf::java_interface_cast::<dyn crate::org::allbinary::game::configuration::feature::GameFeatureControlledInterface::GameFeatureControlledInterface, _>(&Some(reference)).expect("ClassCastException: incompatible Java interface")),); crate::org::allbinary::game::resource::FeaturedResourceFactory::FeaturedResourceFactoryDyn::add(jcall!(featuredAnimationInterfaceFactoryInterfaceFactory), java_arguments.0) };
        { let java_arguments = (GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::GameFeatureControlledInterface::GameFeatureControlledInterface>>),); crate::org::allbinary::game::resource::FeaturedResourceFactory::FeaturedResourceFactoryDyn::add(jcall!(featuredAnimationInterfaceFactoryInterfaceFactory), java_arguments.0) };
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::init::InitInterface::InitInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::init::InitInterface::InitInterface>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDGameJ2MEAnimationInterfaceFactoryResourceInitialization ResourceInitialization Init ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::resource::ResourceInitialization::ResourceInitializationDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::resource::ResourceInitialization::ResourceInitializationDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::init::Init::InitDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::init::Init::InitDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameJ2MEAnimationInterfaceFactoryResourceInitialization ResourceInitialization Init ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::resource::ResourceInitialization::ResourceInitializationDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::resource::ResourceInitialization::ResourceInitializationDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::init::Init::InitDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::init::Init::InitDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameJ2MEAnimationInterfaceFactoryResourceInitialization ResourceInitialization Init ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::init::Init::InitDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::init::Init::InitDyn>>));
        }
        this
    }
}
impl std::ops::Deref for GDGameJ2MEAnimationInterfaceFactoryResourceInitialization {
    type Target = ResourceInitialization;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDGameJ2MEAnimationInterfaceFactoryResourceInitialization {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::resource::ResourceInitialization::ResourceInitializationDyn for GDGameJ2MEAnimationInterfaceFactoryResourceInitialization {
    fn as_ResourceInitialization(&self) -> &crate::org::allbinary::game::resource::ResourceInitialization::ResourceInitialization { &self.base }
    fn as_ResourceInitialization_mut(&mut self) -> &mut crate::org::allbinary::game::resource::ResourceInitialization::ResourceInitialization { &mut self.base }
}
impl crate::org::allbinary::init::Init::InitDyn for GDGameJ2MEAnimationInterfaceFactoryResourceInitialization {
    fn as_Init(&self) -> &crate::org::allbinary::init::Init::Init { &self.base.base }
    fn as_Init_mut(&mut self) -> &mut crate::org::allbinary::init::Init::Init { &mut self.base.base }
}
impl crate::org::allbinary::init::InitInterface::InitInterface for GDGameJ2MEAnimationInterfaceFactoryResourceInitialization {
    fn init(&mut self) { Self::init(self) }
}


