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
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::animation::AnimationInterfaceFactoryInterface::AnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation;
use crate::org::allbinary::animation::NullRotationAnimationFactory::NullRotationAnimationFactory;
use crate::org::allbinary::animation::RotationAnimation::RotationAnimation;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::graphics::GraphicsStrings::GraphicsStrings;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::math::FrameUtil::FrameUtil;
use crate::java::lang::Exception::*;
use super::GDAnimationBehaviorBase::GDAnimationBehaviorBase;
use super::GDGameLayer::GDGameLayer;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDRotationBehavior {
    pub base: GDAnimationBehaviorBase,
    pub frameUtil: Option<Rc<RefCell<FrameUtil>>>,
    pub rotationAnimationInterfaceArrayP: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::RotationAnimation::RotationAnimationDyn>>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDRotationBehavior
impl crate::java::lang::JavaCycles::JavaTrace for GDRotationBehavior {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.frameUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.rotationAnimationInterfaceArrayP, visit);
    }
    fn java_clear(&mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.frameUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.rotationAnimationInterfaceArrayP);
    }
}


impl GDRotationBehavior {

    pub fn new_struct() -> Self {
        let mut this = Self {
            base: GDAnimationBehaviorBase::new_struct(),
            frameUtil: None,
            rotationAnimationInterfaceArrayP: Vec::new(),
        };
        this.frameUtil = FrameUtil::getInstance();
        this.rotationAnimationInterfaceArrayP = ({ let java_field = jcall!(NullRotationAnimationFactory::getFactoryInstance()).NULL_ROTATION_ANIMATION_ARRAY.clone(); java_field }).clone();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn init(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut animationInterfaceFactoryInterfaceArray: Vec<Option<Rc<RefCell<dyn AnimationInterfaceFactoryInterface>>>>) -> Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>> {
        let mut size: i32 = (animationInterfaceFactoryInterfaceArray.len() as i32).clone();
        let mut initIndexedAnimationInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::RotationAnimation::RotationAnimationDyn>>>> = vec![None; (size) as usize];
        for index in (0..size) {
            match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                initIndexedAnimationInterfaceArray[(index) as usize] = (jcall!(animationInterfaceFactoryInterfaceArray[(index) as usize]).getInstance(0)).clone().map(|reference| crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::animation::RotationAnimation::RotationAnimationDyn>(reference.as_ref().as_ptr() as *mut () as usize).expect("ClassCastException: incompatible Java class"));
            })) {
                Ok(_) => {}
                Err(e) => {
            let e: String = crate::java::lang::Exception::java_panic_message(&e);

                let mut commonStrings: Option<Rc<RefCell<CommonStrings>>> = CommonStrings::getInstance();
                { let java_receiver = self.logUtil.clone(); let java_arguments = ({ let java_argument = jcall!(StringMaker::new()).append({ let java_argument = jcall!(animationInterfaceFactoryInterfaceArray[(index) as usize]).toString(); java_argument }).append(String::from(" index: ")).appendint(index.clone()).toString(); java_argument }, crate::java_into_object(String::from(std::any::type_name::<Self>())), ({ let java_field = jcall!(commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(e.clone()),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
                { let java_receiver = self.logUtil.clone(); let java_arguments = ({ let java_arguments = (); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::toString(jcall!(gdObject)) }, crate::java_into_object(String::from(std::any::type_name::<Self>())), ({ let java_field = jcall!(commonStrings).CONSTRUCTOR.clone(); java_field }).clone(), crate::java_into_object(e.clone()),); jcall!(java_receiver).put(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
                }
            }
        }
        self.rotationAnimationInterfaceArrayP = initIndexedAnimationInterfaceArray.clone();
        return initIndexedAnimationInterfaceArray.clone();
    }
    

    pub fn setAnimationArray(&mut self, mut rotationAnimationInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>>) {
        self.rotationAnimationInterfaceArrayP = (rotationAnimationInterfaceArray).clone().into_iter().map(|java_element| java_element.map(|_java_reference| -> Rc<RefCell<dyn crate::org::allbinary::animation::RotationAnimation::RotationAnimationDyn>> { panic!("ClassCastException: a Rust trait object of IndexedAnimation cannot be cast to RotationAnimation") })).collect::<Vec<_>>();
    }
    

    pub fn getRotationAnimationInterfaceArray(&mut self) -> Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::RotationAnimation::RotationAnimationDyn>>>> {
        return self.rotationAnimationInterfaceArrayP.clone();
    }
    

    // throws Exception
    pub fn set(&mut self, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>) {
        let mut size: i32 = (self.rotationAnimationInterfaceArrayP.len() as i32).clone();
        for index in (0..size) {
            { let java_arguments = ({ let java_argument = jcall!(self.frameUtil).getFrameForAngle(((0) as i16), 1); java_argument },); crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::setFrame(jcall!(self.rotationAnimationInterfaceArrayP[(index) as usize]), java_arguments.0) };
        }
    }
    

    pub fn setRotation(&mut self, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut angleAdjustment: i16) {
        let mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
        let mut rotationAnimation: Option<Rc<RefCell<dyn crate::org::allbinary::animation::RotationAnimation::RotationAnimationDyn>>> = None;
        rotationAnimation = { let java_value = (self.rotationAnimationInterfaceArrayP[(({ let java_field = jcall!(gdObject).as_GDObject_mut().animation.clone(); java_field })) as usize]).clone(); java_value }.clone();
        if ((angleAdjustment) as i32) > 0 {
            let mut value: i16 = angleAdjustment.clone();
            while ((value) as i32) > 0 {
                { let java_arguments = (); crate::org::allbinary::animation::RotationAnimation::RotationAnimationDyn::nextRotation(jcall!(rotationAnimation)) };
                value -= 1;
            }
        } else {
            let mut value: i16 = angleAdjustment.clone();
            while ((value) as i32) < 0 {
                { let java_arguments = (); crate::org::allbinary::animation::RotationAnimation::RotationAnimationDyn::previousRotation(jcall!(rotationAnimation)) };
                value += 1;
            }
        }
    }
    

    pub fn toString(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut stringBuffer: Option<Rc<RefCell<StringMaker>>>) {
        let mut rotationAnimation: Option<Rc<RefCell<dyn crate::org::allbinary::animation::RotationAnimation::RotationAnimationDyn>>> = self.rotationAnimationInterfaceArrayP[(({ let java_field = jcall!(gdObject).as_GDObject_mut().animation.clone(); java_field })) as usize].clone();
        jcall!(stringBuffer).append(({ let java_field = jcall!(GraphicsStrings::getInstance()).ANGLE.clone(); java_field }).clone()).appendint({ let java_argument = ((jcall!({ let java_arguments = (); crate::org::allbinary::animation::RotationAnimation::RotationAnimationDyn::getAngleInfoP(jcall!(rotationAnimation)) }).getAngle()) as i32); java_argument });
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDRotationBehavior GDAnimationBehaviorBase ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDRotationBehavior GDAnimationBehaviorBase ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>>));
        }
        this
    }
}
impl std::ops::Deref for GDRotationBehavior {
    type Target = GDAnimationBehaviorBase;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDRotationBehavior {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn for GDRotationBehavior {
    fn as_GDAnimationBehaviorBase(&self) -> &crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBase { &self.base }
    fn as_GDAnimationBehaviorBase_mut(&mut self) -> &mut crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBase { &mut self.base }
    fn init(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut animationInterfaceFactoryInterfaceArray: Vec<Option<Rc<RefCell<dyn AnimationInterfaceFactoryInterface>>>>) -> Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>> { Self::init(self, gdObject, animationInterfaceFactoryInterfaceArray) }
    fn setAnimationArray(&mut self, mut rotationAnimationInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>>) { Self::setAnimationArray(self, rotationAnimationInterfaceArray) }
    fn set(&mut self, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>) { Self::set(self, gameLayer, gdObject) }
    fn setRotation(&mut self, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut angleAdjustment: i16) { Self::setRotation(self, gameLayer, angleAdjustment) }
    fn toString(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut stringBuffer: Option<Rc<RefCell<StringMaker>>>) { Self::toString(self, gdObject, stringBuffer) }
}


