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
// package org.allbinary.logic.system.security.licensing
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use super::ClientInformationFactory::ClientInformationFactory;
use super::ClientInformation::ClientInformation;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDGameClientInformationInterfaceFactory {
    pub base: ClientInformationFactory,
}

pub static GDGameClientInformationInterfaceFactory_instance: crate::JavaStatic<Option<Rc<RefCell<dyn crate::org::allbinary::logic::system::security::licensing::ClientInformationFactory::ClientInformationFactoryDyn>>>> = crate::JavaStatic::new(|| GDGameClientInformationInterfaceFactory::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::logic::system::security::licensing::ClientInformationFactory::ClientInformationFactoryDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::logic::system::security::licensing::ClientInformationFactory::ClientInformationFactoryDyn>>));

impl GDGameClientInformationInterfaceFactory {

    pub fn new_struct() -> Self {
        let mut this = Self {
            base: ClientInformationFactory::new_struct(),
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn getFactoryInstance() -> Option<Rc<RefCell<dyn crate::org::allbinary::logic::system::security::licensing::ClientInformationFactory::ClientInformationFactoryDyn>>> {
        return GDGameClientInformationInterfaceFactory_instance.with(Clone::clone).clone();
    }
    

    pub fn getInstance(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::logic::system::security::licensing::ClientInformation::ClientInformationDyn>>> {
        return crate::org::allbinary::logic::system::security::licensing::GDGamePCClientInformation::GDGamePCClientInformation_instance.with(Clone::clone).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::logic::system::security::licensing::ClientInformation::ClientInformationDyn>>);
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDGameClientInformationInterfaceFactory ClientInformationFactory ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::logic::system::security::licensing::ClientInformationFactory::ClientInformationFactoryDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::logic::system::security::licensing::ClientInformationFactory::ClientInformationFactoryDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameClientInformationInterfaceFactory ClientInformationFactory ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::logic::system::security::licensing::ClientInformationFactory::ClientInformationFactoryDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::logic::system::security::licensing::ClientInformationFactory::ClientInformationFactoryDyn>>));
        }
        this
    }
}
impl std::ops::Deref for GDGameClientInformationInterfaceFactory {
    type Target = ClientInformationFactory;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDGameClientInformationInterfaceFactory {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::logic::system::security::licensing::ClientInformationFactory::ClientInformationFactoryDyn for GDGameClientInformationInterfaceFactory {
    fn as_ClientInformationFactory(&self) -> &crate::org::allbinary::logic::system::security::licensing::ClientInformationFactory::ClientInformationFactory { &self.base }
    fn as_ClientInformationFactory_mut(&mut self) -> &mut crate::org::allbinary::logic::system::security::licensing::ClientInformationFactory::ClientInformationFactory { &mut self.base }
    fn getInstance(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::logic::system::security::licensing::ClientInformation::ClientInformationDyn>>> { Self::getInstance(self) }
}


