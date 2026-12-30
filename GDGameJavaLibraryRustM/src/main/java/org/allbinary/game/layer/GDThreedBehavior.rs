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
use crate::org::allbinary::animation::RotationAnimation::RotationAnimation;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::java::lang::Exception::*;
use super::GDTwodBehavior::GDTwodBehavior;
use super::GDAnimationBehaviorBase::GDAnimationBehaviorBase;
use super::GDGameLayer::GDGameLayer;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDThreedBehavior {
    pub base: GDTwodBehavior,
    pub rotationAnimationInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::RotationAnimation::RotationAnimationDyn>>>>,
    pub rotationRemainderZ: f32,
}


impl GDThreedBehavior {
    

    pub fn new_struct(mut animationBehavior: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>>>, mut rotationAnimationInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::RotationAnimation::RotationAnimationDyn>>>>) -> Self {
        let mut this = Self {
            base: GDTwodBehavior::new_struct(animationBehavior.clone()),
            rotationAnimationInterfaceArray: Vec::new(),
            rotationRemainderZ: 0.0_f32,
        };
        // super(...) is in the struct literal above
        this.rotationAnimationInterfaceArray = rotationAnimationInterfaceArray.clone();
        this
    }

    pub fn new(mut animationBehavior: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>>>, mut rotationAnimationInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::RotationAnimation::RotationAnimationDyn>>>>) -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct(animationBehavior, rotationAnimationInterfaceArray)))))
    }
    

    // throws Exception
    pub fn reset(&mut self, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>) {
        { let java_arguments = (gameLayer.clone(), gdObject.clone(),); self.base.reset(java_arguments.0, java_arguments.1) };
        self.rotationRemainderZ = 0.0_f32;
    }
    

    pub fn updateRotation(&mut self, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut timeDelta: i64) {
        { let java_arguments = (gameLayer.clone(), timeDelta.clone(),); self.base.updateRotation(java_arguments.0, java_arguments.1) };
        let mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
        let mut newPortion: f32 = (({ let java_field = jcall!(gdObject).as_GDObject_mut().rotationZP.clone(); java_field }) * ((timeDelta) as f32) / 1000.0_f32);
        self.rotationRemainderZ = self.rotationRemainderZ + newPortion;
        let mut angleAdjustment: i16 = ((self.rotationRemainderZ) as i16);
        if ((angleAdjustment) as i32) != 0 {
            jcall!(gdObject).as_GDObject_mut().angleP = { let assigned = (((((({ let java_field = jcall!(gdObject).as_GDObject_mut().angleP.clone(); java_field })) as i32) + ((angleAdjustment) as i32))) as i16); assigned };
            self.setRotationZ(gdObject.clone(), angleAdjustment.clone());
            self.rotationRemainderZ -= ((angleAdjustment) as f32).clone();
        } else {
        }
    }
    

    pub fn setRotationZ(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut angleAdjustment: i16) {
        let mut rotationAnimation: Option<Rc<RefCell<dyn crate::org::allbinary::animation::RotationAnimation::RotationAnimationDyn>>> = self.rotationAnimationInterfaceArray[(({ let java_field = jcall!(gdObject).as_GDObject_mut().animation.clone(); java_field })) as usize].clone();
        if ((angleAdjustment) as i32) > 0 {
            let mut value: i16 = angleAdjustment.clone();
            while ((value) as i32) > 0 {
                jcall!(rotationAnimation).nextRotationZ();
                value -= 1;
            }
        } else {
            let mut value: i16 = angleAdjustment.clone();
            while ((value) as i32) < 0 {
                jcall!(rotationAnimation).previousRotationZ();
                value += 1;
            }
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDThreedBehavior GDTwodBehavior ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::GDTwodBehavior::GDTwodBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDTwodBehavior::GDTwodBehaviorDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDThreedBehavior GDTwodBehavior ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::GDTwodBehavior::GDTwodBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDTwodBehavior::GDTwodBehaviorDyn>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: GDTwodBehavior::default_struct(),
            rotationAnimationInterfaceArray: Vec::new(),
            rotationRemainderZ: 0.0_f32,
        }
    }
}
impl std::ops::Deref for GDThreedBehavior {
    type Target = GDTwodBehavior;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDThreedBehavior {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::layer::GDTwodBehavior::GDTwodBehaviorDyn for GDThreedBehavior {
    fn as_GDTwodBehavior(&self) -> &crate::org::allbinary::game::layer::GDTwodBehavior::GDTwodBehavior { &self.base }
    fn as_GDTwodBehavior_mut(&mut self) -> &mut crate::org::allbinary::game::layer::GDTwodBehavior::GDTwodBehavior { &mut self.base }
    fn reset(&mut self, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>) { Self::reset(self, gameLayer, gdObject) }
    fn updateRotation(&mut self, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut timeDelta: i64) { Self::updateRotation(self, gameLayer, timeDelta) }
}


