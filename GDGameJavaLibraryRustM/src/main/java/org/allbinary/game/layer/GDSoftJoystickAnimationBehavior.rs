// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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
use crate::org::allbinary::animation::Animation::Animation;
use crate::org::allbinary::animation::AnimationInterfaceFactoryInterface::AnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation;
use crate::org::allbinary::animation::compound::SimultaneousCompoundIndexedAnimation::SimultaneousCompoundIndexedAnimation;
use crate::org::allbinary::game::layout::GDConfig::GDConfig;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::graphics::GPoint::GPoint;
use crate::org::allbinary::graphics::PointFactory::PointFactory;
use crate::org::allbinary::input::motion::gesture::TouchMotionGestureFactory::TouchMotionGestureFactory;
use crate::java::lang::Exception::*;
use super::GDAnimationBehaviorBase::GDAnimationBehaviorBase;
use super::SoftJoystickInterface::SoftJoystickInterface;
use super::GDGameLayer::GDGameLayer;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDSoftJoystickAnimationBehavior {
    pub base: GDAnimationBehaviorBase,
    pub touchMotionGestureFactory: Option<Rc<RefCell<TouchMotionGestureFactory>>>,
    pub initialX: i32,
    pub initialY: i32,
}


impl GDSoftJoystickAnimationBehavior {

    pub fn new_struct() -> Self {
        let mut this = Self {
            base: GDAnimationBehaviorBase::new_struct(),
            touchMotionGestureFactory: None,
            initialX: 0,
            initialY: 0,
        };
        this.touchMotionGestureFactory = TouchMotionGestureFactory::getInstance();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn init(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut animationInterfaceFactoryInterfaceArray: Vec<Option<Rc<RefCell<dyn AnimationInterfaceFactoryInterface>>>>) -> Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>> {
        let mut indexedAnimationArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>> = { let java_arguments = (gdObject.clone(), animationInterfaceFactoryInterfaceArray.clone(),); self.base.init(java_arguments.0, java_arguments.1) };
        let mut simultaneousCompoundIndexedAnimation: Option<Rc<RefCell<SimultaneousCompoundIndexedAnimation>>> = (indexedAnimationArray[(0) as usize]).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<SimultaneousCompoundIndexedAnimation>() }, "ClassCastException: not a SimultaneousCompoundIndexedAnimation"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<SimultaneousCompoundIndexedAnimation>) } });
        let mut animation: Option<Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>> = jcall!(simultaneousCompoundIndexedAnimation).getAnimationInterfaceArray()[(1) as usize].clone();
        if jcall!(GDConfig::getInstance()).isFingerControls() {
            jcall!(animation).setDx(({ let java_field = jcall!(gdObject).as_GDObject_mut().width.clone(); java_field }) >> 2);
            jcall!(animation).setDy(({ let java_field = jcall!(gdObject).as_GDObject_mut().height.clone(); java_field }) >> 2);
        }
        self.initialX = { let java_value = (jcall!(animation).getDx()).clone(); java_value };
        self.initialY = { let java_value = (jcall!(animation).getDy()).clone(); java_value };
        return indexedAnimationArray.clone();
    }
    

    // throws Exception
    pub fn set(&mut self, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>) {
        let mut simultaneousCompoundIndexedAnimation: Option<Rc<RefCell<SimultaneousCompoundIndexedAnimation>>> = (jcall!(gameLayer).getIndexedAnimationInterfaceArray()[(0) as usize]).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<SimultaneousCompoundIndexedAnimation>() }, "ClassCastException: not a SimultaneousCompoundIndexedAnimation"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<SimultaneousCompoundIndexedAnimation>) } });
        let mut animation: Option<Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>> = jcall!(simultaneousCompoundIndexedAnimation).getAnimationInterfaceArray()[(1) as usize].clone();
        let mut softJoystickInterface: Option<Rc<RefCell<dyn SoftJoystickInterface>>> = { let reference = (gdObject).clone(); reference.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::<dyn SoftJoystickInterface, _>(&reference).expect("ClassCastException: unregistered Java interface")) };
        let mut point: Option<Rc<RefCell<dyn crate::org::allbinary::graphics::GPoint::GPointDyn>>> = jcall!(softJoystickInterface).getPoint();
        if match (&point, &({ let java_field = jcall!(PointFactory::getInstance()).ZERO_ZERO.clone(); java_field })) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            jcall!(animation).setDx(self.initialX.clone());
            jcall!(animation).setDy(self.initialY.clone());
        } else {
            { let java_receiver = animation.clone(); let java_arguments = (({ let java_value = ({ let java_value = jcall!(point).getX(); java_value }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getXP(jcall!(gameLayer)) }; java_value }) - ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getWidth(jcall!(gameLayer)) } >> 2),); jcall!(java_receiver).setDx(java_arguments.0); };
            { let java_receiver = animation.clone(); let java_arguments = (({ let java_value = ({ let java_value = jcall!(point).getY(); java_value }) - { let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getYP(jcall!(gameLayer)) }; java_value }) - ({ let java_arguments = (); crate::org::allbinary::layer::Layer::LayerDyn::getHeight(jcall!(gameLayer)) } >> 2),); jcall!(java_receiver).setDy(java_arguments.0); };
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDSoftJoystickAnimationBehavior GDAnimationBehaviorBase ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDSoftJoystickAnimationBehavior GDAnimationBehaviorBase ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>>));
        }
        this
    }
}
impl std::ops::Deref for GDSoftJoystickAnimationBehavior {
    type Target = GDAnimationBehaviorBase;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDSoftJoystickAnimationBehavior {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn for GDSoftJoystickAnimationBehavior {
    fn as_GDAnimationBehaviorBase(&self) -> &crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBase { &self.base }
    fn as_GDAnimationBehaviorBase_mut(&mut self) -> &mut crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBase { &mut self.base }
    fn init(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut animationInterfaceFactoryInterfaceArray: Vec<Option<Rc<RefCell<dyn AnimationInterfaceFactoryInterface>>>>) -> Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>> { Self::init(self, gdObject, animationInterfaceFactoryInterfaceArray) }
    fn set(&mut self, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>) { Self::set(self, gameLayer, gdObject) }
}


