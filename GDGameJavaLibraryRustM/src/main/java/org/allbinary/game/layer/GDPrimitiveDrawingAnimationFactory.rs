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
use crate::org::allbinary::animation::Animation::Animation;
use crate::org::allbinary::animation::AnimationInterfaceFactoryInterface::AnimationInterfaceFactoryInterface;
use crate::org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface::ProceduralAnimationInterfaceFactoryInterface;
use crate::org::allbinary::media::ScaleProperties::ScaleProperties;
use crate::java::lang::Exception::*;
use super::GDPrimitiveDrawing::GDPrimitiveDrawing;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDPrimitiveDrawingAnimationFactory {
    pub clearBetweenFrames: bool,
    pub absolute: bool,
    pub filled: bool,
    pub outlineSize: i32,
    pub outlineColor: i32,
    pub fillColor: i32,
}

impl AnimationInterfaceFactoryInterface for GDPrimitiveDrawingAnimationFactory {
    fn getInstance(&mut self, mut instanceId: i32) -> Option<Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>> { Self::getInstance(self, instanceId) }
    fn setInitialScale(&mut self, mut scaleProperties: Option<Rc<RefCell<ScaleProperties>>>) { Self::setInitialScale(self, scaleProperties) }
}
impl crate::org::allbinary::animation::BasicAnimationInterfaceFactoryInterface::BasicAnimationInterfaceFactoryInterface for GDPrimitiveDrawingAnimationFactory {
}
impl ProceduralAnimationInterfaceFactoryInterface for GDPrimitiveDrawingAnimationFactory {
    fn getInstanceAnimation(&mut self, mut animationInterface: Option<Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>>) -> Option<Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>> { Self::getInstanceAnimation(self, animationInterface) }
}

impl GDPrimitiveDrawingAnimationFactory {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct() -> Self {
        let mut this = Self::new_struct5(false, true, 1, 0, 0xffffff);
        // this(...) is in the struct literal above
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn new_struct5(mut absolute: bool, mut filled: bool, mut outlineSize: i32, mut outlineColor: i32, mut fillColor: i32) -> Self {
        let mut this = Self::new_struct6(absolute.clone(), filled.clone(), outlineSize.clone(), outlineColor.clone(), fillColor.clone(), true);
        // this(...) is in the struct literal above
        this
    }

    pub fn new5(mut absolute: bool, mut filled: bool, mut outlineSize: i32, mut outlineColor: i32, mut fillColor: i32) -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct5(absolute, filled, outlineSize, outlineColor, fillColor)))))
    }
    

    pub fn new_struct6(mut absolute: bool, mut filled: bool, mut outlineSize: i32, mut outlineColor: i32, mut fillColor: i32, mut clearBetweenFrames: bool) -> Self {
        let mut this = Self {
            clearBetweenFrames: false,
            absolute: false,
            filled: false,
            outlineSize: 0,
            outlineColor: 0,
            fillColor: 0,
        };
        this.clearBetweenFrames = clearBetweenFrames.clone();
        this.absolute = absolute.clone();
        this.filled = filled.clone();
        this.outlineSize = { let java_value = ((0).max(outlineSize)).clone(); java_value };
        this.outlineColor = outlineColor.clone();
        this.fillColor = fillColor.clone();
        this
    }

    pub fn new6(mut absolute: bool, mut filled: bool, mut outlineSize: i32, mut outlineColor: i32, mut fillColor: i32, mut clearBetweenFrames: bool) -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct6(absolute, filled, outlineSize, outlineColor, fillColor, clearBetweenFrames)))))
    }
    

    pub fn drawing(&mut self) -> Option<Rc<RefCell<GDPrimitiveDrawing>>> {
        let mut drawing: Option<Rc<RefCell<GDPrimitiveDrawing>>> = GDPrimitiveDrawing::new();
        jcall!(drawing).clearBetweenFrames = self.clearBetweenFrames.clone();
        jcall!(drawing).absolute = self.absolute.clone();
        jcall!(drawing).filled = self.filled.clone();
        jcall!(drawing).outlineSize = self.outlineSize.clone();
        jcall!(drawing).color(false, self.outlineColor.clone());
        jcall!(drawing).color(true, self.fillColor.clone());
        return drawing.clone();
    }
    

    // throws Exception
    pub fn getInstance(&mut self, mut instanceId: i32) -> Option<Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>> {
        return self.drawing().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>);
    }
    

    // throws Exception
    pub fn getInstanceAnimation(&mut self, mut animationInterface: Option<Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>>) -> Option<Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>> {
        return self.drawing().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>);
    }
    

    pub fn setInitialScale(&mut self, mut scaleProperties: Option<Rc<RefCell<ScaleProperties>>>) {
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::<dyn AnimationInterfaceFactoryInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn AnimationInterfaceFactoryInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::animation::BasicAnimationInterfaceFactoryInterface::BasicAnimationInterfaceFactoryInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::animation::BasicAnimationInterfaceFactoryInterface::BasicAnimationInterfaceFactoryInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn ProceduralAnimationInterfaceFactoryInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn ProceduralAnimationInterfaceFactoryInterface>>));
            crate::java::lang::JavaSelf::java_interface_register(&Some(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::animation::AnimationInterfaceFactoryInterface::AnimationInterfaceFactoryInterface>>));
            crate::java::lang::JavaSelf::java_interface_register(&Some(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface::ProceduralAnimationInterfaceFactoryInterface>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDPrimitiveDrawingAnimationFactory ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            clearBetweenFrames: false,
            absolute: false,
            filled: false,
            outlineSize: 0,
            outlineColor: 0,
            fillColor: 0,
        }
    }
}

