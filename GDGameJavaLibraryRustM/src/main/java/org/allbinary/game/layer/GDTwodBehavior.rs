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
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::java::lang::Exception::*;
use super::GDAnimationBehaviorBase::GDAnimationBehaviorBase;
use super::GDGameLayer::GDGameLayer;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDTwodBehavior {
    pub animationBehavior: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>>>,
    pub rotationRemainder: f32,
}


impl GDTwodBehavior {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut animationBehavior: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>>>) -> Self {
        let mut this = Self {
            animationBehavior: None,
            rotationRemainder: 0.0_f32,
        };
        this.animationBehavior = animationBehavior.clone();
        this
    }

    pub fn new(mut animationBehavior: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>>>) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(animationBehavior))))
    }
    

    pub fn process(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut rotationAnimation: Option<Rc<RefCell<dyn crate::org::allbinary::animation::RotationAnimation::RotationAnimationDyn>>>) {
    }
    

    // throws Exception
    pub fn reset(&mut self, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>) {
        self.rotationRemainder = 0.0_f32;
        { let java_arguments = (gameLayer.clone(), gdObject.clone(),); crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn::set(jcall!(self.animationBehavior), java_arguments.0, java_arguments.1) };
    }
    

    pub fn updateRotation(&mut self, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut timeDelta: i64) {
        let mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>> = ({ let java_field = jcall!(gameLayer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone();
        let mut newPortion: f32 = (({ let java_field = jcall!(gdObject).as_GDObject_mut().rotationP.clone(); java_field }) * ((timeDelta) as f32) / 1000.0_f32);
        self.rotationRemainder = self.rotationRemainder + newPortion;
        let mut angleAdjustment: i16 = ((self.rotationRemainder) as i16);
        if ((angleAdjustment) as i32) != 0 {
            let mut adjustedAngle2: i32 = ((({ let java_field = jcall!(gdObject).as_GDObject_mut().angleP.clone(); java_field })) as i32) + ((angleAdjustment) as i32);
            while adjustedAngle2 > 359 {
                adjustedAngle2 -= 360;
            }
            while adjustedAngle2 < 0 {
                adjustedAngle2 += 360;
            }
            jcall!(gdObject).setAngle(((adjustedAngle2) as i16));
            jcall!(gdObject).as_GDObject_mut().angleP = ((adjustedAngle2) as i16);
            jcall!({ let java_arguments = (); crate::org::allbinary::game::layer::GDTwodBehavior::GDTwodBehaviorDyn::getAnimationBehavior(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layer::GDTwodBehavior::GDTwodBehaviorDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) }).setRotation(gameLayer.clone(), angleAdjustment.clone());
            self.rotationRemainder -= ((angleAdjustment) as f32).clone();
        } else {
        }
    }
    

    pub fn getAnimationBehavior(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>>> {
        return self.animationBehavior.clone();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            animationBehavior: None,
            rotationRemainder: 0.0_f32,
        }
    }
}
pub trait GDTwodBehaviorDyn: std::any::Any {
    fn as_GDTwodBehavior(&self) -> &GDTwodBehavior;
    fn as_GDTwodBehavior_mut(&mut self) -> &mut GDTwodBehavior;
    fn process(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut rotationAnimation: Option<Rc<RefCell<dyn crate::org::allbinary::animation::RotationAnimation::RotationAnimationDyn>>>) { GDTwodBehavior::process(self.as_GDTwodBehavior_mut(), gdObject, rotationAnimation) }
    fn reset(&mut self, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>) { GDTwodBehavior::reset(self.as_GDTwodBehavior_mut(), gameLayer, gdObject) }
    fn updateRotation(&mut self, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut timeDelta: i64) { GDTwodBehavior::updateRotation(self.as_GDTwodBehavior_mut(), gameLayer, timeDelta) }
    fn getAnimationBehavior(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>>> { GDTwodBehavior::getAnimationBehavior(self.as_GDTwodBehavior_mut()) }
}
impl GDTwodBehaviorDyn for GDTwodBehavior {
    fn as_GDTwodBehavior(&self) -> &GDTwodBehavior { self }
    fn as_GDTwodBehavior_mut(&mut self) -> &mut GDTwodBehavior { self }
}


