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
use crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory;
use crate::org::allbinary::game::configuration::feature::Features::Features;
use crate::org::allbinary::game::configuration::feature::GraphicsFeatureFactory::GraphicsFeatureFactory;
use crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::ProgressCanvas;
use crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory::ProgressCanvasFactory;
use crate::org::allbinary::image::ImageCache::ImageCache;
use crate::org::allbinary::image::ImageCacheFactory::ImageCacheFactory;
use crate::org::allbinary::logic::StdUtil::StdUtil;
use crate::java::lang::Exception::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory {
    pub base: BaseResourceAnimationInterfaceFactoryInterfaceFactory,
}

pub static GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_IMAGE_ANIMATIONS: crate::JavaStatic<String> = crate::JavaStatic::new(|| String::from("Image Animations"));
impl crate::org::allbinary::animation::resource::FeatureResourceAnimationInterfaceFactoryInterface::FeatureResourceAnimationInterfaceFactoryInterface for GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn getHashtable(&mut self) -> Option<Rc<RefCell<crate::org::allbinary::util::ABHashtable::ABHashtable<crate::JavaObject, crate::JavaObject>>>> { crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory::getHashtable(crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn::as_BaseResourceAnimationInterfaceFactoryInterfaceFactory_mut(self)) }
}
impl crate::org::allbinary::animation::resource::ResourceAnimationInterfaceFactoryInterface::ResourceAnimationInterfaceFactoryInterface for GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn getBasicAnimationInterfaceFactoryInstance(&mut self, p1: String) -> Option<Rc<RefCell<dyn crate::org::allbinary::animation::BasicAnimationInterfaceFactoryInterface::BasicAnimationInterfaceFactoryInterface>>> { crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory::getBasicAnimationInterfaceFactoryInstance(crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn::as_BaseResourceAnimationInterfaceFactoryInterfaceFactory_mut(self), p1) }
}
impl crate::org::allbinary::game::resource::RectangleResourceFactoryInterface::RectangleResourceFactoryInterface for GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn getRectangle(&mut self, p1: String) -> Option<Rc<RefCell<crate::org::allbinary::graphics::Rectangle::Rectangle>>> { crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory::getRectangle(crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn::as_BaseResourceAnimationInterfaceFactoryInterfaceFactory_mut(self), p1) }
    fn getRectangleArrayOfArrays(&mut self, p1: String) -> Vec<Vec<Option<Rc<RefCell<crate::org::allbinary::graphics::Rectangle::Rectangle>>>>> { crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory::getRectangleArrayOfArrays(crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn::as_BaseResourceAnimationInterfaceFactoryInterfaceFactory_mut(self), p1) }
}
impl crate::org::allbinary::game::configuration::feature::GameFeatureControlledInterface::GameFeatureControlledInterface for GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn init(&mut self, mut level: i32) { Self::init(self, level) }
    fn isFeature(&mut self) -> bool { Self::isFeature(self) }
    fn isLoadingLevel(&mut self, mut level: i32) -> bool { Self::isLoadingLevel(self, level) }
}

impl GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory {
    

    pub fn new_struct(mut name: String) -> Self {
        let mut this = Self {
            base: BaseResourceAnimationInterfaceFactoryInterfaceFactory::new_struct(name.clone(), { let java_argument = jcall!(StdUtil::getInstance()).createHashtable(); java_argument }, { let java_argument = jcall!(StdUtil::getInstance()).createHashtable(); java_argument }, { let java_argument = jcall!(StdUtil::getInstance()).createHashtable(); java_argument }),
        };
        // super(...) is in the struct literal above
        this
    }

    pub fn new(mut name: String) -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct(name)))))
    }
    

    // throws Exception
    pub fn init(&mut self, mut level: i32) {
        { let java_arguments = ({ let java_argument = ImageCacheFactory::getInstance(); java_argument }, level.clone(),); crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn::initImageCache(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::animation::image::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactoryDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
    }
    

    // throws Exception
    pub fn initImageCache(&mut self, mut imageCache: Option<Rc<RefCell<dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn>>>, mut level: i32) {
        if { let java_arguments = (); crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn::isInitialized(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::animation::image::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactoryDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) } {
            return;
        }
        let mut portion: i32 = 120;
        let mut loadingString: String = format!("{}{}", { let java_arguments = (); crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn::toString(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::animation::image::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactoryDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }, String::from(" Loading: "));
        let mut index: i32 = 0;
        let mut progressCanvas: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvas::ProgressCanvasDyn>>> = ProgressCanvasFactory::getInstance();
        jcall!(progressCanvas).addNormalPortion(portion.clone(), format!("{}{}", loadingString, { let value = index; index += 1; value }));
        { let java_arguments = (); crate::org::allbinary::animation::image::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactoryDyn::addRectangles(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::animation::image::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactoryDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) };
        jcall!(progressCanvas).addNormalPortion(portion.clone(), format!("{}{}", loadingString, { let value = index; index += 1; value }));
        { let java_arguments = (level.clone(),); self.base.init(java_arguments.0) };
    }
    

    pub fn isLoadingLevel(&mut self, mut level: i32) -> bool {
        if level > 0 && level < i32::MAX - 100 {
            return true;
        } else {
            return { let java_arguments = (level.clone(),); self.base.isLoadingLevel(java_arguments.0) };
        }
    }
    

    pub fn isFeature(&mut self) -> bool {
        let mut features: Option<Rc<RefCell<Features>>> = Features::getInstance();
        if ({ let java_value = ({ let java_value = { let java_receiver = features.clone(); let java_arguments = (({ let java_field = jcall!(GraphicsFeatureFactory::getInstance()).IMAGE_GRAPHICS.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>),); let java_result = jcall!(java_receiver).isFeature(java_arguments.0); java_result }; java_value }) && { let java_receiver = features.clone(); let java_arguments = (({ let java_field = jcall!(GraphicsFeatureFactory::getInstance()).IMAGE_TO_ARRAY_GRAPHICS.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>),); let java_result = jcall!(java_receiver).isFeature(java_arguments.0); java_result }; java_value }) && !{ let java_receiver = features.clone(); let java_arguments = (({ let java_field = jcall!(OpenGLFeatureFactory::getInstance()).OPENGL.clone(); java_field }).clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::Feature::FeatureDyn>>),); let java_result = jcall!(java_receiver).isDefault(java_arguments.0); java_result } {
            return true;
        } else {
            return false;
        }
    }
    

    // throws Exception
    pub fn addRectangles(&mut self) {
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::animation::resource::FeatureResourceAnimationInterfaceFactoryInterface::FeatureResourceAnimationInterfaceFactoryInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::animation::resource::FeatureResourceAnimationInterfaceFactoryInterface::FeatureResourceAnimationInterfaceFactoryInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::animation::resource::ResourceAnimationInterfaceFactoryInterface::ResourceAnimationInterfaceFactoryInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::animation::resource::ResourceAnimationInterfaceFactoryInterface::ResourceAnimationInterfaceFactoryInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::resource::RectangleResourceFactoryInterface::RectangleResourceFactoryInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::resource::RectangleResourceFactoryInterface::RectangleResourceFactoryInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::configuration::feature::GameFeatureControlledInterface::GameFeatureControlledInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::configuration::feature::GameFeatureControlledInterface::GameFeatureControlledInterface>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory BaseResourceAnimationInterfaceFactoryInterfaceFactory ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::animation::image::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactoryDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::animation::image::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactoryDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory BaseResourceAnimationInterfaceFactoryInterfaceFactory ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: BaseResourceAnimationInterfaceFactoryInterfaceFactory::default_struct(),
        }
    }
}
impl std::ops::Deref for GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory {
    type Target = BaseResourceAnimationInterfaceFactoryInterfaceFactory;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

pub trait GDGameImageBasedAnimationInterfaceFactoryInterfaceFactoryDyn: crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn {
    fn as_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(&self) -> &GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory;
    fn as_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_mut(&mut self) -> &mut GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory;
    fn addRectangles(&mut self) { GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::addRectangles(self.as_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_mut()) }
}
impl GDGameImageBasedAnimationInterfaceFactoryInterfaceFactoryDyn for GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn as_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(&self) -> &GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory { self }
    fn as_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_mut(&mut self) -> &mut GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory { self }
}

impl crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactoryDyn for GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory {
    fn as_BaseResourceAnimationInterfaceFactoryInterfaceFactory(&self) -> &crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory { &self.base }
    fn as_BaseResourceAnimationInterfaceFactoryInterfaceFactory_mut(&mut self) -> &mut crate::org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory::BaseResourceAnimationInterfaceFactoryInterfaceFactory { &mut self.base }
    fn init(&mut self, mut level: i32) { Self::init(self, level) }
    fn initImageCache(&mut self, mut imageCache: Option<Rc<RefCell<dyn crate::org::allbinary::image::ImageCache::ImageCacheDyn>>>, mut level: i32) { Self::initImageCache(self, imageCache, level) }
    fn isFeature(&mut self) -> bool { Self::isFeature(self) }
    fn isLoadingLevel(&mut self, mut level: i32) -> bool { Self::isLoadingLevel(self, level) }
}


