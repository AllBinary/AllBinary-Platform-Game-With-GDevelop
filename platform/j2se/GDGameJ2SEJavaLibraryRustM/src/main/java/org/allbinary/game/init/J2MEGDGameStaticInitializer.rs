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
use crate::org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory::FeaturedAnimationInterfaceFactoryInterfaceFactory;
use crate::org::allbinary::game::resource::ResourceInitialization::ResourceInitialization;
use crate::org::allbinary::game::init::GDGameStaticInitializer::GDGameStaticInitializer;
use crate::java::lang::Exception::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct J2MEGDGameStaticInitializer {
    pub base: GDGameStaticInitializer,
}


impl J2MEGDGameStaticInitializer {
    

    pub fn new_struct(mut resourceInitializationArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::resource::ResourceInitialization::ResourceInitializationDyn>>>>, mut portion: i32) -> Self {
        let mut this = Self {
            base: GDGameStaticInitializer::new_struct(resourceInitializationArray.clone(), portion.clone()),
        };
        // super(...) is in the struct literal above
        this
    }

    pub fn new(mut resourceInitializationArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::resource::ResourceInitialization::ResourceInitializationDyn>>>>, mut portion: i32) -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct(resourceInitializationArray, portion)))))
    }
    

    // throws Exception
    pub fn initFeatureResources(&mut self) {
        { let java_arguments = (GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::new(crate::org::allbinary::animation::image::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_IMAGE_ANIMATIONS.with(Clone::clone).clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::animation::image::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactoryDyn>>).map(|reference| crate::java::lang::JavaSelf::java_interface_cast::<dyn crate::org::allbinary::game::configuration::feature::GameFeatureControlledInterface::GameFeatureControlledInterface, _>(&Some(reference)).expect("ClassCastException: incompatible Java interface")),); crate::org::allbinary::game::resource::FeaturedResourceFactory::FeaturedResourceFactoryDyn::add(jcall!(FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance()), java_arguments.0) };
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::init::GameInitializationInterface::GameInitializationInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::init::GameInitializationInterface::GameInitializationInterface>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " J2MEGDGameStaticInitializer GDGameStaticInitializer CommonGameInitialization BaseGameInitialization ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::init::GDGameStaticInitializer::GDGameStaticInitializerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::init::GDGameStaticInitializer::GDGameStaticInitializerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::init::CommonGameInitialization::CommonGameInitializationDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::init::CommonGameInitialization::CommonGameInitializationDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::init::BaseGameInitialization::BaseGameInitializationDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::init::BaseGameInitialization::BaseGameInitializationDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " J2MEGDGameStaticInitializer GDGameStaticInitializer CommonGameInitialization BaseGameInitialization ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::init::GDGameStaticInitializer::GDGameStaticInitializerDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::init::GDGameStaticInitializer::GDGameStaticInitializerDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::init::CommonGameInitialization::CommonGameInitializationDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::init::CommonGameInitialization::CommonGameInitializationDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::init::BaseGameInitialization::BaseGameInitializationDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::init::BaseGameInitialization::BaseGameInitializationDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " J2MEGDGameStaticInitializer GDGameStaticInitializer CommonGameInitialization BaseGameInitialization ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::init::CommonGameInitialization::CommonGameInitializationDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::init::CommonGameInitialization::CommonGameInitializationDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::init::BaseGameInitialization::BaseGameInitializationDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::init::BaseGameInitialization::BaseGameInitializationDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), crate::java::lang::JavaSelf::java_self_address(value), " J2MEGDGameStaticInitializer GDGameStaticInitializer CommonGameInitialization BaseGameInitialization ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::init::BaseGameInitialization::BaseGameInitializationDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::init::BaseGameInitialization::BaseGameInitializationDyn>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: GDGameStaticInitializer::default_struct(),
        }
    }
}
impl std::ops::Deref for J2MEGDGameStaticInitializer {
    type Target = GDGameStaticInitializer;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for J2MEGDGameStaticInitializer {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::init::GDGameStaticInitializer::GDGameStaticInitializerDyn for J2MEGDGameStaticInitializer {
    fn as_GDGameStaticInitializer(&self) -> &crate::org::allbinary::game::init::GDGameStaticInitializer::GDGameStaticInitializer { &self.base }
    fn as_GDGameStaticInitializer_mut(&mut self) -> &mut crate::org::allbinary::game::init::GDGameStaticInitializer::GDGameStaticInitializer { &mut self.base }
}
impl crate::org::allbinary::game::init::BaseGameInitialization::BaseGameInitializationDyn for J2MEGDGameStaticInitializer {
    fn as_BaseGameInitialization(&self) -> &crate::org::allbinary::game::init::BaseGameInitialization::BaseGameInitialization { &self.base.base.base }
    fn as_BaseGameInitialization_mut(&mut self) -> &mut crate::org::allbinary::game::init::BaseGameInitialization::BaseGameInitialization { &mut self.base.base.base }
}
impl crate::org::allbinary::game::init::CommonGameInitialization::CommonGameInitializationDyn for J2MEGDGameStaticInitializer {
    fn as_CommonGameInitialization(&self) -> &crate::org::allbinary::game::init::CommonGameInitialization::CommonGameInitialization { &self.base.base }
    fn as_CommonGameInitialization_mut(&mut self) -> &mut crate::org::allbinary::game::init::CommonGameInitialization::CommonGameInitialization { &mut self.base.base }
    fn initGame(&mut self) { crate::org::allbinary::game::init::GDGameStaticInitializer::GDGameStaticInitializer::initGame(crate::org::allbinary::game::init::GDGameStaticInitializer::GDGameStaticInitializerDyn::as_GDGameStaticInitializer_mut(self)) }
}
impl crate::org::allbinary::game::init::GameInitializationInterface::GameInitializationInterface for J2MEGDGameStaticInitializer {
    fn init(&mut self, p1: Option<Rc<RefCell<dyn crate::org::allbinary::logic::system::security::licensing::AbeClientInformationInterface::AbeClientInformationInterface>>>, p2: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::CommandListener::CommandListener>>>, p3: i32) { crate::org::allbinary::game::init::CommonGameInitialization::CommonGameInitialization::init(crate::org::allbinary::game::init::CommonGameInitialization::CommonGameInitializationDyn::as_CommonGameInitialization_mut(self), p1, p2, p3) }
}


