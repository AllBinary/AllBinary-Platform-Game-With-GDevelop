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
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::animation::AnimationInterfaceFactoryInterface::AnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::BasicAnimationInterfaceFactoryInterface::BasicAnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::NullRotationAnimationFactory::NullRotationAnimationFactory;
use crate::org::allbinary::game::identification::GroupFactory::GroupFactory;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::graphics::RectangleFactory::RectangleFactory;
use crate::org::allbinary::util::BasicArrayListUtil::BasicArrayListUtil;
use crate::java::lang::RuntimeException::*;
use super::GDGameLayerFactory::GDGameLayerFactory;
use super::GDGameLayer::GDGameLayer;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct NullGDGameLayerFactory {
    pub base: GDGameLayerFactory,
}

pub static NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY: crate::JavaStatic<Option<Rc<RefCell<NullGDGameLayerFactory>>>> = crate::JavaStatic::new(|| NullGDGameLayerFactory::new());

impl NullGDGameLayerFactory {
    

    pub fn new_struct() -> Self {
        let mut this = Self {
            base: GDGameLayerFactory::new_struct({ let java_argument = jcall!(BasicArrayListUtil::getInstance()).getImmutableInstance(); java_argument }, { let java_argument = jcall!(BasicArrayListUtil::getInstance()).getImmutableInstance(); java_argument }, { let java_argument = ({ let java_field = jcall!(GroupFactory::getInstance()).NULL_GROUP_ARRAY.clone(); java_field }).clone(); java_argument }, { let java_argument = jcall!(BasicArrayListUtil::getInstance()).getImmutableInstance(); java_argument }, { let java_argument = vec![NullRotationAnimationFactory::getFactoryInstance().map(|reference| reference as Rc<RefCell<dyn AnimationInterfaceFactoryInterface>>)]; java_argument }, { let java_argument = vec![NullRotationAnimationFactory::getFactoryInstance().map(|reference| reference as Rc<RefCell<dyn BasicAnimationInterfaceFactoryInterface>>)]; java_argument }, crate::org::allbinary::graphics::RectangleFactory::RectangleFactory_SINGLETON.with(Clone::clone).clone(), crate::org::allbinary::graphics::RectangleFactory::RectangleFactory_ARRAY_OF_ARRAYS.with(Clone::clone).clone(), { let java_argument = GDRotationBehaviorFactory::GDRotationBehaviorFactory::getInstance(); java_argument }, false),
        };
        // super(...) is in the struct literal above
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn create1(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> {
        panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " NullGDGameLayerFactory GDGameLayerFactory ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::GDGameLayerFactory::GDGameLayerFactoryDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayerFactory::GDGameLayerFactoryDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " NullGDGameLayerFactory GDGameLayerFactory ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::GDGameLayerFactory::GDGameLayerFactoryDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayerFactory::GDGameLayerFactoryDyn>>));
        }
        this
    }
}
impl std::ops::Deref for NullGDGameLayerFactory {
    type Target = GDGameLayerFactory;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for NullGDGameLayerFactory {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::layer::GDGameLayerFactory::GDGameLayerFactoryDyn for NullGDGameLayerFactory {
    fn as_GDGameLayerFactory(&self) -> &crate::org::allbinary::game::layer::GDGameLayerFactory::GDGameLayerFactory { &self.base }
    fn as_GDGameLayerFactory_mut(&mut self) -> &mut crate::org::allbinary::game::layer::GDGameLayerFactory::GDGameLayerFactory { &mut self.base }
}


