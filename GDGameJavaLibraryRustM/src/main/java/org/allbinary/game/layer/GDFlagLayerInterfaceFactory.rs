// 
// To change this template, choose Tools | Templates 
// and open the template in the editor.  
// Generated Code Do Not Modify
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::animation::AnimationInterfaceFactoryInterface::AnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::BasicAnimationInterfaceFactoryInterface::BasicAnimationInterfaceFactoryInterface;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::animation::NullRotationAnimationFactory::NullRotationAnimationFactory;
use crate::org::allbinary::game::identification::Group::Group;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::graphics::RectangleFactory::RectangleFactory;
use crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayer;
use crate::org::allbinary::layer::LayerInterfaceFactoryInterface::LayerInterfaceFactoryInterface;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::util::ABHashtable::ABHashtable;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::java::lang::Exception::*;
use super::GDGameLayerFactory::GDGameLayerFactory;
use super::GDGameLayer::GDGameLayer;
use super::AllBinaryGameLayerManager::AllBinaryGameLayerManager;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDFlagLayerInterfaceFactory {
    pub logUtil: Option<Rc<RefCell<LogUtil>>>,
    pub index: i32,
}

pub static GDFlagLayerInterfaceFactory_instance: crate::JavaStatic<Option<Rc<RefCell<GDFlagLayerInterfaceFactory>>>> = crate::JavaStatic::new(|| GDFlagLayerInterfaceFactory::new());
pub static GDFlagLayerInterfaceFactory_NAME: crate::JavaStatic<String> = crate::JavaStatic::new(|| String::from("GDFlagLayerInterfaceFactory"));
impl LayerInterfaceFactoryInterface for GDFlagLayerInterfaceFactory {
    fn getNextInstance(&mut self, mut hashtable: Option<Rc<RefCell<ABHashtable<crate::JavaObject, crate::JavaObject>>>>, mut x: i32, mut y: i32, mut z: i32) -> Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>> { Self::getNextInstance(self, hashtable, x, y, z) }
}

impl GDFlagLayerInterfaceFactory {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<GDFlagLayerInterfaceFactory>>> {
        return GDFlagLayerInterfaceFactory_instance.with(Clone::clone).clone();
    }
    

    pub fn new_struct() -> Self {
        let mut this = Self {
            logUtil: None,
            index: 0,
        };
        this.logUtil = LogUtil::getInstance();
        this.index = 0;
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    // throws Exception
    pub fn getNextInstance(&mut self, mut hashtable: Option<Rc<RefCell<ABHashtable<crate::JavaObject, crate::JavaObject>>>>, mut x: i32, mut y: i32, mut z: i32) -> Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>> {
        let mut gameLayerList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        let mut gameLayerDestroyedList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        let mut behaviorList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        let mut groupInterface: Vec<Option<Rc<RefCell<Group>>>> = vec![];
        let mut animationInterfaceFactoryInterfaceArray: Vec<Option<Rc<RefCell<dyn AnimationInterfaceFactoryInterface>>>> = vec![NullRotationAnimationFactory::getFactoryInstance().map(|reference| reference as Rc<RefCell<dyn AnimationInterfaceFactoryInterface>>)];
        let mut proceduralAnimationInterfaceFactoryInterfaceArray: Vec<Option<Rc<RefCell<dyn BasicAnimationInterfaceFactoryInterface>>>> = vec![NullRotationAnimationFactory::getFactoryInstance().map(|reference| reference as Rc<RefCell<dyn BasicAnimationInterfaceFactoryInterface>>)];
        let mut layerInfo: Option<Rc<RefCell<Rectangle>>> = crate::org::allbinary::graphics::RectangleFactory::RectangleFactory_SINGLETON.with(Clone::clone).clone();
        let mut rectangleArrayOfArrays: Vec<Vec<Option<Rc<RefCell<Rectangle>>>>> = crate::org::allbinary::graphics::RectangleFactory::RectangleFactory_ARRAY_OF_ARRAYS.with(Clone::clone).clone();
        let mut gameLayerFactory: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayerFactory::GDGameLayerFactoryDyn>>> = GDGameLayerFactory::new(gameLayerList.clone(), gameLayerDestroyedList.clone(), groupInterface.clone(), behaviorList.clone(), animationInterfaceFactoryInterfaceArray.clone(), proceduralAnimationInterfaceFactoryInterfaceArray.clone(), layerInfo.clone(), rectangleArrayOfArrays.clone(), { let java_argument = GDRotationBehaviorFactory::GDRotationBehaviorFactory::getInstance(); java_argument }, false).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayerFactory::GDGameLayerFactoryDyn>>);
        let mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = GDObject::new(0, 0, GDFlagLayerInterfaceFactory_NAME.with(Clone::clone).clone(), { let java_argument = ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(); java_argument }).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>);
        { let java_receiver = gdObject.clone(); let java_arguments = (({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone(), x.clone(), y.clone(), z.clone(),); jcall!(java_receiver).as_GDObject_mut().set_String_int_int_int(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
        let mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = jcall!(gameLayerFactory).create(-1, GDFlagLayerInterfaceFactory_NAME.with(Clone::clone).clone(), gdObject.clone(), 0.0_f32, 0.0_f32, GDConditionWithGroupActions::new());
        { let java_receiver = layer.clone(); let java_arguments = ({ let erased = (jcall!(hashtable).get(crate::java_into_object(crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager_ID.with(Clone::clone).clone()))).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManager>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::AllBinaryGameLayerManager::AllBinaryGameLayerManagerDyn>>) }) },); jcall!(java_receiver).setAllBinaryGameLayerManager(java_arguments.0); };
        return layer.clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayer::AllBinaryLayerDyn>>);
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            logUtil: None,
            index: 0,
        }
    }
}

