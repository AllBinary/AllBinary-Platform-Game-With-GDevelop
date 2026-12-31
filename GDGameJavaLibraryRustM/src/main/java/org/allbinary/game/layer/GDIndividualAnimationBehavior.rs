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
use crate::org::allbinary::animation::IndexedAnimationBehavior::IndexedAnimationBehavior;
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

pub struct GDIndividualAnimationBehavior {
    pub base: GDAnimationBehaviorBase,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDIndividualAnimationBehavior
impl crate::java::lang::JavaCycles::JavaTrace for GDIndividualAnimationBehavior {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&self.base).java_trace_part(visit); }
    }
    fn java_clear(&mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&mut self.base).java_clear_part(); }
    }
}

pub static GDIndividualAnimationBehavior_instance: crate::JavaStatic<Option<Rc<RefCell<GDIndividualAnimationBehavior>>>> = crate::JavaStatic::new(|| GDIndividualAnimationBehavior::new());

impl GDIndividualAnimationBehavior {

    pub fn new_struct() -> Self {
        let mut this = Self {
            base: GDAnimationBehaviorBase::new_struct(),
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<GDIndividualAnimationBehavior>>> {
        return GDIndividualAnimationBehavior_instance.with(Clone::clone).clone();
    }
    

    pub fn hasAnimationEnded(mut current: Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>) -> bool {
        if ({ let java_value = !jcall!(current).isLastFrame(); java_value }) || !(crate::java::lang::JavaSelf::java_interface_cast::<crate::org::allbinary::animation::IndexedAnimationBehavior::IndexedAnimationBehavior, _>(&(jcall!(current).getAnimationBehavior())).is_some()) {
            return false;
        }
        let mut behavior: Option<Rc<RefCell<IndexedAnimationBehavior>>> = (jcall!(current).getAnimationBehavior()).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<IndexedAnimationBehavior>() }, "ClassCastException: not a IndexedAnimationBehavior"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<IndexedAnimationBehavior>) } });
        return ({ let java_field = jcall!(behavior).loopTotal.clone(); java_field }) >= 0 && ({ let java_field = jcall!(behavior).elapsedTime.clone(); java_field }) >= ({ let java_field = jcall!(behavior).frameDelayTime.clone(); java_field });
    }
    

    pub fn animate(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut initIndexedAnimationInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>>, mut timeDelta: i64) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            if timeDelta <= 0_i64 || ({ let java_field = jcall!(gdObject).as_GDObject_mut().timeScale.clone(); java_field }) == 0.0_f32 {
                return;
            }
            let mut indexedAnimation: Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>> = initIndexedAnimationInterfaceArray[(({ let java_field = jcall!(gdObject).as_GDObject_mut().animation.clone(); java_field })) as usize].clone();
            let mut expected: i32 = jcall!(gdObject).animationFrameCount();
            if expected > 0 && expected != { let java_arguments = (); crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::getSize(jcall!(indexedAnimation)) } {
                return;
            }
            let mut timing: Option<Rc<RefCell<IndexedAnimationBehavior>>> = (jcall!(indexedAnimation).getAnimationBehavior()).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<IndexedAnimationBehavior>() }, "ClassCastException: not a IndexedAnimationBehavior"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<IndexedAnimationBehavior>) } });
            let mut forward: bool = ({ let java_field = jcall!(gdObject).as_GDObject_mut().timeScale.clone(); java_field }) > 0.0_f32;
            let mut looping: bool = ({ let java_field = jcall!(timing).loopTotal.clone(); java_field }) < 0;
            let mut delay: i64 = ({ let java_field = jcall!(timing).frameDelayTime.clone(); java_field }).clone();
            let mut scaledDelta: i64 = ((((timeDelta) as f64) * (((({ let java_field = jcall!(gdObject).as_GDObject_mut().timeScale.clone(); java_field })) as f64)).abs()) as f64).round() as i64;
            let mut elapsed: i64 = (({ let java_field = jcall!(timing).elapsedTime.clone(); java_field })).min(i64::MAX - scaledDelta) + scaledDelta;
            let mut steps: i64 = (if delay > 0_i64 { elapsed / delay } else { ((1) as i64) });
            jcall!(timing).elapsedTime = (if delay > 0_i64 { elapsed % delay } else { ((0) as i64) });
            let mut size: i32 = { let java_arguments = (); crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::getSize(jcall!(indexedAnimation)) };
            if looping && size > 0 {
                steps %= ((size) as i64).clone();
            } else {
                steps = { let java_value = (((steps) as i64).min(((1).max(size)) as i64)).clone(); java_value };
            }
            while steps > 0_i64 {
                if !looping && forward && jcall!(indexedAnimation).isLastFrame() {
                    jcall!(timing).elapsedTime = delay.clone();
                    break;
                }
                if forward {
                    { let java_arguments = (); crate::org::allbinary::animation::Animation::AnimationDyn::nextFrame(jcall!(indexedAnimation)) };
                } else {
                    { let java_arguments = (); crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn::previousFrame(jcall!(indexedAnimation)) };
                }
                steps -= 1;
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
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDIndividualAnimationBehavior GDAnimationBehaviorBase ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDIndividualAnimationBehavior GDAnimationBehaviorBase ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn>>));
        }
        this
    }
}
impl std::ops::Deref for GDIndividualAnimationBehavior {
    type Target = GDAnimationBehaviorBase;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDIndividualAnimationBehavior {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBaseDyn for GDIndividualAnimationBehavior {
    fn as_GDAnimationBehaviorBase(&self) -> &crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBase { &self.base }
    fn as_GDAnimationBehaviorBase_mut(&mut self) -> &mut crate::org::allbinary::game::layer::GDAnimationBehaviorBase::GDAnimationBehaviorBase { &mut self.base }
    fn animate(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut initIndexedAnimationInterfaceArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::animation::IndexedAnimation::IndexedAnimationDyn>>>>, mut timeDelta: i64) { Self::animate(self, gdObject, initIndexedAnimationInterfaceArray, timeDelta) }
}


