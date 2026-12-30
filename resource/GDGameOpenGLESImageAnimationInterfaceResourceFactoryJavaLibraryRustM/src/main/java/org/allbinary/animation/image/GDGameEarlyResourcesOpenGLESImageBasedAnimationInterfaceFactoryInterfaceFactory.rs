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
// package org.allbinary.animation.image
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::graphics::opengles::OpenGLFeatureFactory::OpenGLFeatureFactory;
use crate::org::allbinary::image::opengles::OpenGLImageCacheFactory::OpenGLImageCacheFactory;
use crate::org::allbinary::game::configuration::feature::Features::Features;
use crate::org::allbinary::game::configuration::feature::GraphicsFeatureFactory::GraphicsFeatureFactory;
use crate::java::lang::Exception::*;
use super::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory {
    pub base: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory,
}

impl crate::org::allbinary::game::configuration::feature::GameFeatureControlledInterface::GameFeatureControlledInterface for GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn init(&mut self, mut level: i32) { Self::init(self, level) }
    fn isFeature(&mut self) -> bool { Self::isFeature(self) }
    fn isLoadingLevel(&mut self, p1: i32) -> bool { crate::org::allbinary::animation::image::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::isLoadingLevel(crate::org::allbinary::animation::image::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDyn::as_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_mut(self), p1) }
}
impl crate::org::allbinary::animation::resource::FeatureResourceAnimationInterfaceFactoryInterface::FeatureResourceAnimationInterfaceFactoryInterface for GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn getHashtable(&mut self) -> Option<Rc<RefCell<crate::org::allbinary::util::ABHashtable::ABHashtable<crate::JavaObject, crate::JavaObject>>>> { crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory::getHashtable(crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn::as_BaseResourceAnimationInterfaceFactoryInterfaceFactory_mut(self)) }
}
impl crate::org::allbinary::animation::resource::ResourceAnimationInterfaceFactoryInterface::ResourceAnimationInterfaceFactoryInterface for GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn getBasicAnimationInterfaceFactoryInstance(&mut self, p1: String) -> Option<Rc<RefCell<dyn crate::org::allbinary::animation::BasicAnimationInterfaceFactoryInterface::BasicAnimationInterfaceFactoryInterface>>> { crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory::getBasicAnimationInterfaceFactoryInstance(crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn::as_BaseResourceAnimationInterfaceFactoryInterfaceFactory_mut(self), p1) }
}
impl crate::org::allbinary::game::resource::RectangleResourceFactoryInterface::RectangleResourceFactoryInterface for GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn getRectangle(&mut self, p1: String) -> Option<Rc<RefCell<crate::org::allbinary::graphics::Rectangle::Rectangle>>> { crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory::getRectangle(crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn::as_BaseResourceAnimationInterfaceFactoryInterfaceFactory_mut(self), p1) }
    fn getRectangleArrayOfArrays(&mut self, p1: String) -> Vec<Vec<Option<Rc<RefCell<crate::org::allbinary::graphics::Rectangle::Rectangle>>>>> { crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory::getRectangleArrayOfArrays(crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn::as_BaseResourceAnimationInterfaceFactoryInterfaceFactory_mut(self), p1) }
}

impl GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory {
    

    pub fn new_struct() -> Self {
        let mut this = Self {
            base: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::new_struct(String::from("Early OpenGL Image Animations")),
        };
        // super(...) is in the struct literal above
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    // throws Exception
    pub fn init(&mut self, mut level: i32) {
        { let java_arguments = ({ let java_argument = OpenGLImageCacheFactory::getInstance(); java_argument }, level.clone(),); self.base.initImageCache(java_arguments.0, java_arguments.1) };
    }
    

    pub fn isFeature(&mut self) -> bool {
        let mut features: Option<Rc<RefCell<Features>>> = Features::getInstance();
        if ({ let java_value = ({ let java_value = { let java_receiver = features.clone(); let java_arguments = (({ let java_field = jcall!(GraphicsFeatureFactory::getInstance()).IMAGE_GRAPHICS.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>),); let java_result = jcall!(java_receiver).isFeature(java_arguments.0); java_result }; java_value }) && { let java_receiver = features.clone(); let java_arguments = (({ let java_field = jcall!(GraphicsFeatureFactory::getInstance()).IMAGE_TO_ARRAY_GRAPHICS.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>),); let java_result = jcall!(java_receiver).isFeature(java_arguments.0); java_result }; java_value }) && { let java_receiver = features.clone(); let java_arguments = (({ let java_field = jcall!(OpenGLFeatureFactory::getInstance()).OPENGL.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>),); let java_result = jcall!(java_receiver).isDefault(java_arguments.0); java_result } {
            return true;
        } else {
            return false;
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::configuration::feature::GameFeatureControlledInterface::GameFeatureControlledInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::GameFeatureControlledInterface::GameFeatureControlledInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::animation::resource::FeatureResourceAnimationInterfaceFactoryInterface::FeatureResourceAnimationInterfaceFactoryInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::animation::resource::FeatureResourceAnimationInterfaceFactoryInterface::FeatureResourceAnimationInterfaceFactoryInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::animation::resource::ResourceAnimationInterfaceFactoryInterface::ResourceAnimationInterfaceFactoryInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::animation::resource::ResourceAnimationInterfaceFactoryInterface::ResourceAnimationInterfaceFactoryInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::resource::RectangleResourceFactoryInterface::RectangleResourceFactoryInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::resource::RectangleResourceFactoryInterface::RectangleResourceFactoryInterface>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory BaseResourceAnimationInterfaceFactoryInterfaceFactory ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::animation::image::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::animation::image::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory BaseResourceAnimationInterfaceFactoryInterfaceFactory ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::animation::image::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::animation::image::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory BaseResourceAnimationInterfaceFactoryInterfaceFactory ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn>>));
        }
        this
    }
}
impl std::ops::Deref for GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory {
    type Target = GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::animation::image::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDyn for GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn as_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(&self) -> &crate::org::allbinary::animation::image::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory { &self.base }
    fn as_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_mut(&mut self) -> &mut crate::org::allbinary::animation::image::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory { &mut self.base }
}
impl crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn for GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn as_BaseResourceAnimationInterfaceFactoryInterfaceFactory(&self) -> &crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory { &self.base.base }
    fn as_BaseResourceAnimationInterfaceFactoryInterfaceFactory_mut(&mut self) -> &mut crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory { &mut self.base.base }
    fn init(&mut self, mut level: i32) { Self::init(self, level) }
    fn initImageCache(&mut self, p1: Option<Rc<RefCell<dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn>>>, p2: i32) { crate::org::allbinary::animation::image::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::initImageCache(crate::org::allbinary::animation::image::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDyn::as_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_mut(self), p1, p2) }
    fn isFeature(&mut self) -> bool { Self::isFeature(self) }
    fn isLoadingLevel(&mut self, p1: i32) -> bool { crate::org::allbinary::animation::image::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::isLoadingLevel(crate::org::allbinary::animation::image::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactoryDyn::as_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_mut(self), p1) }
}


