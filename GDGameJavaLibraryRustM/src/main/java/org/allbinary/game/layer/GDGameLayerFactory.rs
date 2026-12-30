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
use crate::org::allbinary::animation::NullAnimationFactory::NullAnimationFactory;
use crate::org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface::ProceduralAnimationInterfaceFactoryInterface;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::game::identification::Group::Group;
use crate::org::allbinary::game::layer::special::GDConditionWithGroupActions::GDConditionWithGroupActions;
use crate::org::allbinary::game::multiplayer::layer::RemoteInfo::RemoteInfo;
use crate::org::allbinary::game::physics::velocity::VelocityProperties::VelocityProperties;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::graphics::Rectangle::Rectangle;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::view::ViewPosition::ViewPosition;
use crate::java::lang::Exception::*;
use super::GDAnimationBehaviorBaseFactory::GDAnimationBehaviorBaseFactory;
use super::GDGameLayer::GDGameLayer;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDGameLayerFactory {
    pub logUtil: Option<Rc<RefCell<LogUtil>>>,
    pub behaviorList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub groupInterface: Vec<Option<Rc<RefCell<Group>>>>,
    pub animationInterfaceFactoryInterfaceArray: Vec<Option<Rc<RefCell<dyn AnimationInterfaceFactoryInterface>>>>,
    pub proceduralAnimationInterfaceFactoryInterfaceArray: Vec<Option<Rc<RefCell<dyn BasicAnimationInterfaceFactoryInterface>>>>,
    pub layerInfo: Option<Rc<RefCell<Rectangle>>>,
    pub rectangleArrayOfArrays: Vec<Vec<Option<Rc<RefCell<Rectangle>>>>>,
    pub animationBehaviorFactory: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBaseFactory::GDAnimationBehaviorBaseFactoryDyn>>>,
    pub gameLayerList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub gameLayerDestroyedList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub resetAnimationBehavior: bool,
}


impl GDGameLayerFactory {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut gameLayerList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut gameLayerDestroyedList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut groupInterface: Vec<Option<Rc<RefCell<Group>>>>, mut behaviorList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut animationInterfaceFactoryInterfaceArray: Vec<Option<Rc<RefCell<dyn AnimationInterfaceFactoryInterface>>>>, mut proceduralAnimationInterfaceFactoryInterfaceArray: Vec<Option<Rc<RefCell<dyn BasicAnimationInterfaceFactoryInterface>>>>, mut layerInfo: Option<Rc<RefCell<Rectangle>>>, mut rectangleArrayOfArrays: Vec<Vec<Option<Rc<RefCell<Rectangle>>>>>, mut animationBehaviorFactory: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBaseFactory::GDAnimationBehaviorBaseFactoryDyn>>>, mut resetAnimationBehavior: bool) -> Self {
        let mut this = Self {
            logUtil: None,
            behaviorList: None,
            groupInterface: Vec::new(),
            animationInterfaceFactoryInterfaceArray: Vec::new(),
            proceduralAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            layerInfo: None,
            rectangleArrayOfArrays: Vec::new(),
            animationBehaviorFactory: None,
            gameLayerList: None,
            gameLayerDestroyedList: None,
            resetAnimationBehavior: false,
        };
        this.logUtil = LogUtil::getInstance();
        this.groupInterface = groupInterface.clone();
        this.behaviorList = behaviorList.clone();
        this.animationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceArray.clone();
        this.proceduralAnimationInterfaceFactoryInterfaceArray = proceduralAnimationInterfaceFactoryInterfaceArray.clone();
        this.layerInfo = layerInfo.clone();
        this.rectangleArrayOfArrays = rectangleArrayOfArrays.clone();
        this.animationBehaviorFactory = animationBehaviorFactory.clone();
        this.gameLayerList = gameLayerList.clone();
        this.gameLayerDestroyedList = gameLayerDestroyedList.clone();
        this.resetAnimationBehavior = resetAnimationBehavior.clone();
        this
    }

    pub fn new(mut gameLayerList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut gameLayerDestroyedList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut groupInterface: Vec<Option<Rc<RefCell<Group>>>>, mut behaviorList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut animationInterfaceFactoryInterfaceArray: Vec<Option<Rc<RefCell<dyn AnimationInterfaceFactoryInterface>>>>, mut proceduralAnimationInterfaceFactoryInterfaceArray: Vec<Option<Rc<RefCell<dyn BasicAnimationInterfaceFactoryInterface>>>>, mut layerInfo: Option<Rc<RefCell<Rectangle>>>, mut rectangleArrayOfArrays: Vec<Vec<Option<Rc<RefCell<Rectangle>>>>>, mut animationBehaviorFactory: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBaseFactory::GDAnimationBehaviorBaseFactoryDyn>>>, mut resetAnimationBehavior: bool) -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory, resetAnimationBehavior)))))
    }
    

    // throws Exception
    pub fn create(&mut self, mut layoutIndex: i32, mut name: String, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut scaleX: f32, mut scaleY: f32, mut collidableBehavior: Option<Rc<RefCell<GDConditionWithGroupActions>>>) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> {
        if !name.starts_with(&({ let java_field = jcall!(gdObject).as_GDObject_mut().name.clone(); java_field }).clone()) {
            let mut animationName: String = (if (self.animationInterfaceFactoryInterfaceArray.len() as i32) > 0 { jcall!(self.animationInterfaceFactoryInterfaceArray[(0) as usize]).toString() } else { String::from("empty") });
            { let java_receiver = self.logUtil.clone(); let java_arguments = ({ let java_argument = jcall!(StringMaker::new()).append(name.clone()).append(String::from(" GDObject name: ")).append(({ let java_field = jcall!(gdObject).as_GDObject_mut().name.clone(); java_field }).clone()).append(String::from(" animationInterfaceFactoryInterfaceArray size: ")).appendint((self.animationInterfaceFactoryInterfaceArray.len() as i32).clone()).append(String::from(" animationInterfaceFactoryInterfaceArray[0]: ")).append(animationName.clone()).toString(); java_argument }, crate::java_into_object(String::from(std::any::type_name::<Self>())), String::from("create"), crate::java_into_object(format!("{}: {:?}", "Exception", ())),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
        }
        let mut rectangle: Option<Rc<RefCell<Rectangle>>> = Rectangle::new({ let java_argument = ({ let java_field = jcall!(PointFactory::getInstance()).ZERO_ZERO.clone(); java_field }).clone(); java_argument }, { let java_argument = (((((jcall!(self.layerInfo).getWidth()) as f32) * scaleX)) as i32); java_argument }, { let java_argument = (((((jcall!(self.layerInfo).getHeight()) as f32) * scaleY)) as i32); java_argument });
        jcall!(gdObject).updateScale(scaleX.clone(), scaleY.clone());
        let mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> = GDGameLayer::new({ let java_argument = jcall!(NullAnimationFactory::getFactoryInstance()).getInstance(0); java_argument }, self.gameLayerList.clone(), self.gameLayerDestroyedList.clone(), self.behaviorList.clone(), VelocityProperties::new(9600, 9600), crate::org::allbinary::game::multiplayer::layer::RemoteInfo::RemoteInfo_REMOTE_INFO.with(Clone::clone).clone(), self.groupInterface.clone(), name.clone(), self.animationInterfaceFactoryInterfaceArray.clone(), self.proceduralAnimationInterfaceFactoryInterfaceArray.clone(), rectangle.clone(), self.rectangleArrayOfArrays.clone(), { let java_argument = ViewPosition::getInstanceD(); java_argument }, gdObject.clone(), { let java_argument = jcall!(self.animationBehaviorFactory).create(); java_argument }, self.resetAnimationBehavior.clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>);
        return gameLayer.clone();
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDGameLayerFactory ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::GDGameLayerFactory::GDGameLayerFactoryDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayerFactory::GDGameLayerFactoryDyn>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            logUtil: None,
            behaviorList: None,
            groupInterface: Vec::new(),
            animationInterfaceFactoryInterfaceArray: Vec::new(),
            proceduralAnimationInterfaceFactoryInterfaceArray: Vec::new(),
            layerInfo: None,
            rectangleArrayOfArrays: Vec::new(),
            animationBehaviorFactory: None,
            gameLayerList: None,
            gameLayerDestroyedList: None,
            resetAnimationBehavior: false,
        }
    }
}
pub trait GDGameLayerFactoryDyn: std::any::Any {
    fn as_GDGameLayerFactory(&self) -> &GDGameLayerFactory;
    fn as_GDGameLayerFactory_mut(&mut self) -> &mut GDGameLayerFactory;
    fn create(&mut self, mut layoutIndex: i32, mut name: String, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut scaleX: f32, mut scaleY: f32, mut collidableBehavior: Option<Rc<RefCell<GDConditionWithGroupActions>>>) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>> { GDGameLayerFactory::create(self.as_GDGameLayerFactory_mut(), layoutIndex, name, gdObject, scaleX, scaleY, collidableBehavior) }
}
impl GDGameLayerFactoryDyn for GDGameLayerFactory {
    fn as_GDGameLayerFactory(&self) -> &GDGameLayerFactory { self }
    fn as_GDGameLayerFactory_mut(&mut self) -> &mut GDGameLayerFactory { self }
}


