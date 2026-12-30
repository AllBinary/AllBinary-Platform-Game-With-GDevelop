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
use crate::org::allbinary::animation::IndexedAnimation::IndexedAnimation;
use crate::org::allbinary::game::layout::GDObject::GDObject;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::java::lang::Exception::*;
use super::GDAnimationBehaviorBase::GDAnimationBehaviorBase;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDSingleAnimationBehavior {
    pub base: GDAnimationBehaviorBase,
    pub elapsedTime: i64,
}

pub static GDSingleAnimationBehavior_instance: crate::JavaStatic<Option<Rc<RefCell<GDSingleAnimationBehavior>>>> = crate::JavaStatic::new(|| GDSingleAnimationBehavior::new());

impl GDSingleAnimationBehavior {

    pub fn new_struct() -> Self {
        let mut this = Self {
            base: GDAnimationBehaviorBase::new_struct(),
            elapsedTime: 0_i64,
        };
        this.elapsedTime = 0_i64;
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<GDSingleAnimationBehavior>>> {
        return GDSingleAnimationBehavior_instance.with(Clone::clone).clone();
    }
    

    pub fn animate(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut initIndexedAnimationInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>>, mut timeDelta: i64) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            self.elapsedTime += timeDelta.clone();
            if self.elapsedTime > 200_i64 {
                self.elapsedTime = self.elapsedTime - 200_i64;
                { let java_arguments = (); crate::org::allbinary::animation::Animation::AnimationDyn::nextFrame(jcall!(initIndexedAnimationInterfaceArray[(({ let java_field = jcall!(gdObject).as_GDObject_mut().animation.clone(); java_field })) as usize])) };
            }
        })) {
            Ok(_) => {}
            Err(e) => {
            let e: String = crate::java::lang::Exception::java_panic_message(&e);

            let mut commonStrings: Option<Rc<RefCell<CommonStrings>>> = CommonStrings::getInstance();
            jcall!(self.logUtil).put(({ let java_field = jcall!(commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::<Self>())), String::from("animate"), crate::java_into_object(e.clone()));
            }
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDSingleAnimationBehavior GDAnimationBehaviorBase ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDSingleAnimationBehavior GDAnimationBehaviorBase ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>>));
        }
        this
    }
}
impl std::ops::Deref for GDSingleAnimationBehavior {
    type Target = GDAnimationBehaviorBase;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDSingleAnimationBehavior {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn for GDSingleAnimationBehavior {
    fn as_GDAnimationBehaviorBase(&self) -> &crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBase { &self.base }
    fn as_GDAnimationBehaviorBase_mut(&mut self) -> &mut crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBase { &mut self.base }
    fn animate(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut initIndexedAnimationInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>>, mut timeDelta: i64) { Self::animate(self, gdObject, initIndexedAnimationInterfaceArray, timeDelta) }
}


