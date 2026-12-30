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
// package org.allbinary.game.layout
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use crate::Runnable;
use super::*;
use crate::org::allbinary::game::input::event::GameKeyEvent::GameKeyEvent;
use crate::org::allbinary::game::layer::GDGameLayer::GDGameLayer;
use crate::org::allbinary::input::motion::gesture::MotionGestureInput::MotionGestureInput;
use crate::org::allbinary::input::motion::gesture::observer::MotionGestureEvent::MotionGestureEvent;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::thread::NullRunnable::NullRunnable;
use crate::java::lang::Exception::*;
use crate::java::lang::RuntimeException::*;
use super::BaseGDNodeStats::BaseGDNodeStats;
use super::GDObject::GDObject;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDNode {
    pub logUtil: Option<Rc<RefCell<LogUtil>>>,
    pub commonStrings: Option<Rc<RefCell<CommonStrings>>>,
    pub nodeStatsFactory: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::BaseGDNodeStats::BaseGDNodeStatsDyn>>>,
    pub currentRunnable: Option<Rc<RefCell<dyn Runnable>>>,
    pub matchedForElse: bool,
    pub name: i32,
}


impl GDNode {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut name: i32) -> Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct(name);
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&mut self, mut name: i32) {
        let this: &mut Self = self;
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.nodeStatsFactory = GDNodeStatsFactory::GDNodeStatsFactory::getInstance();
        this.currentRunnable = NullRunnable::getInstance().map(|reference| reference as Rc<RefCell<dyn crate::Runnable>>);
        this.name = name.clone();
        { let java_arguments = (); crate::org::allbinary::game::layout::GDNode::GDNodeDyn::init(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>(crate::java::lang::JavaSelf::java_self_address(&*this), this)) };
    }

    pub fn new(mut name: i32) -> Option<Rc<RefCell<Self>>> {
        let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
        unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct(name);
        this
    }
    

    pub fn init(&mut self) {
    }
    

    pub fn reset(&mut self) {
        self.currentRunnable = { let java_value = (NullRunnable::getInstance()).clone(); java_value }.map(|reference| reference as Rc<RefCell<dyn crate::Runnable>>);
    }
    

    // throws Exception
    pub fn process(&mut self) -> bool {
        return true;
    }
    

    pub fn processExtensionParams(&mut self, mut objecArray: Vec<Option<Rc<RefCell<Box<dyn std::any::Any>>>>>, mut intArray: Vec<i32>, mut longArray: Vec<i64>, mut floatArray: Vec<f32>) -> bool {
        return true;
    }
    

    pub fn processStats(&mut self) {
        jcall!(self.nodeStatsFactory).push(2, self.name.clone());
    }
    

    pub fn processStatsE(&mut self) {
        jcall!(self.nodeStatsFactory).push(3, self.name.clone());
    }
    

    // throws Exception
    pub fn processReleased(&mut self) -> bool {
        { let java_arguments = (); crate::org::allbinary::game::layout::GDNode::GDNodeDyn::processReleasedStats(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self)) };
        return true;
    }
    

    pub fn processReleasedStats(&mut self) {
        jcall!(self.nodeStatsFactory).push(4, self.name.clone());
    }
    

    // throws Exception
    pub fn processGameKey(&mut self, mut gameKeyEvent: Option<Rc<RefCell<GameKeyEvent>>>) -> bool {
        return false;
    }
    

    // throws Exception
    // Java overloaded method: Rust needs a different name
    pub fn processReleased1(&mut self, mut gameKeyEvent: Option<Rc<RefCell<GameKeyEvent>>>) -> bool {
        return false;
    }
    

    // throws Exception
    pub fn processKeyAsInteger(&mut self, mut keyAsInteger: Option<i32>) -> bool {
        return false;
    }
    

    // throws Exception
    // Java overloaded method: Rust needs a different name
    pub fn processReleased1_Integer(&mut self, mut keyAsInteger: Option<i32>) -> bool {
        return false;
    }
    

    // throws Exception
    pub fn processMotion(&mut self, mut motionGestureEvent: Option<Rc<RefCell<MotionGestureEvent>>>, mut lastMotionGestureInput: Option<Rc<RefCell<MotionGestureInput>>>) -> bool {
        return false;
    }
    

    // throws Exception
    pub fn processScrolling(&mut self, mut motionGestureEvent: Option<Rc<RefCell<MotionGestureEvent>>>, mut lastMotionGestureInput: Option<Rc<RefCell<MotionGestureInput>>>) -> bool {
        return false;
    }
    

    pub fn processMotionStats(&mut self, mut motionGestureEvent: Option<Rc<RefCell<MotionGestureEvent>>>) {
        jcall!(self.nodeStatsFactory).push(5, self.name.clone());
    }
    

    // throws Exception
    pub fn processIndex(&mut self, mut index: i32) -> bool {
        return false;
    }
    

    // throws Exception
    pub fn processIndexStats(&mut self, mut index: i32) {
        jcall!(self.nodeStatsFactory).push(6, self.name.clone());
    }
    

    // throws Exception
    pub fn processEnd(&mut self) {
    }
    

    // throws Exception
    pub fn processIndexEnd(&mut self, mut index: i32, mut createIndex: i32) {
    }
    

    // throws Exception
    pub fn processEndStats(&mut self) {
        jcall!(self.nodeStatsFactory).push(7, self.name.clone());
    }
    

    // throws Exception
    pub fn processCreate(&mut self) -> bool {
        if true {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
        return true;
    }
    

    // throws Exception
    pub fn processCreateWithGDObject(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>) -> bool {
        if true {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
        return true;
    }
    

    // throws Exception
    pub fn processCreateByName(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut createString: String, mut createIndex: i32) -> bool {
        if true {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
        return true;
    }
    

    // throws Exception
    pub fn processCreateGD(&mut self, mut gameLayerArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>) -> bool {
        if true {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
        }
        return true;
    }
    

    pub fn processCreateStats(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>) {
        jcall!(self.nodeStatsFactory).push(10, self.name.clone());
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn processReleasedStats1(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>) {
        jcall!(self.nodeStatsFactory).push(11, self.name.clone());
    }
    

    // throws Exception
    pub fn processGD(&mut self, mut gameLayerArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>) -> bool {
        { let java_arguments = (gameLayerArray.clone(),); crate::org::allbinary::game::layout::GDNode::GDNodeDyn::processGDStats(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
        return false;
    }
    

    pub fn processGDStats(&mut self, mut gameLayerArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>) {
        jcall!(self.nodeStatsFactory).push(14, self.name.clone());
    }
    

    pub fn processGDGameLayer(&mut self, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut x: i32, mut y: i32) {
        panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
    }
    

    pub fn processGDObject(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut x: i32, mut y: i32) {
        panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
    }
    

    // throws Exception
    pub fn processSub(&mut self) {
        panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
    }
    

    // throws Exception
    pub fn processMotionSub(&mut self, mut motionGestureEvent: Option<Rc<RefCell<MotionGestureEvent>>>, mut lastMotionGestureInput: Option<Rc<RefCell<MotionGestureInput>>>) {
        panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
    }
    

    // throws Exception
    pub fn processArraySub(&mut self, mut gameLayerArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>) {
        panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
    }
    

    // throws Exception
    pub fn processC(&mut self) -> bool {
        panic!("{:?}", format!("{}: {:?}", "RuntimeException", ()));
    }
    

    pub fn getReturnValue(&mut self) -> Option<Rc<RefCell<Box<dyn std::any::Any>>>> {
        return ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone();
    }
    

    pub fn getName(&mut self) -> i64 {
        return ((self.name) as i64).clone();
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDNode ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            logUtil: None,
            commonStrings: None,
            nodeStatsFactory: None,
            currentRunnable: None,
            matchedForElse: false,
            name: 0,
        }
    }
}
pub trait GDNodeDyn: std::any::Any {
    fn as_GDNode(&self) -> &GDNode;
    fn as_GDNode_mut(&mut self) -> &mut GDNode;
    fn init(&mut self) { GDNode::init(self.as_GDNode_mut()) }
    fn reset(&mut self) { GDNode::reset(self.as_GDNode_mut()) }
    fn process(&mut self) -> bool { GDNode::process(self.as_GDNode_mut()) }
    fn processExtensionParams(&mut self, mut objecArray: Vec<Option<Rc<RefCell<Box<dyn std::any::Any>>>>>, mut intArray: Vec<i32>, mut longArray: Vec<i64>, mut floatArray: Vec<f32>) -> bool { GDNode::processExtensionParams(self.as_GDNode_mut(), objecArray, intArray, longArray, floatArray) }
    fn processStats(&mut self) { GDNode::processStats(self.as_GDNode_mut()) }
    fn processStatsE(&mut self) { GDNode::processStatsE(self.as_GDNode_mut()) }
    fn processReleased(&mut self) -> bool { GDNode::processReleased(self.as_GDNode_mut()) }
    fn processReleasedStats(&mut self) { GDNode::processReleasedStats(self.as_GDNode_mut()) }
    fn processGameKey(&mut self, mut gameKeyEvent: Option<Rc<RefCell<GameKeyEvent>>>) -> bool { GDNode::processGameKey(self.as_GDNode_mut(), gameKeyEvent) }
    fn processKeyAsInteger(&mut self, mut keyAsInteger: Option<i32>) -> bool { GDNode::processKeyAsInteger(self.as_GDNode_mut(), keyAsInteger) }
    fn processMotion(&mut self, mut motionGestureEvent: Option<Rc<RefCell<MotionGestureEvent>>>, mut lastMotionGestureInput: Option<Rc<RefCell<MotionGestureInput>>>) -> bool { GDNode::processMotion(self.as_GDNode_mut(), motionGestureEvent, lastMotionGestureInput) }
    fn processScrolling(&mut self, mut motionGestureEvent: Option<Rc<RefCell<MotionGestureEvent>>>, mut lastMotionGestureInput: Option<Rc<RefCell<MotionGestureInput>>>) -> bool { GDNode::processScrolling(self.as_GDNode_mut(), motionGestureEvent, lastMotionGestureInput) }
    fn processMotionStats(&mut self, mut motionGestureEvent: Option<Rc<RefCell<MotionGestureEvent>>>) { GDNode::processMotionStats(self.as_GDNode_mut(), motionGestureEvent) }
    fn processIndex(&mut self, mut index: i32) -> bool { GDNode::processIndex(self.as_GDNode_mut(), index) }
    fn processIndexStats(&mut self, mut index: i32) { GDNode::processIndexStats(self.as_GDNode_mut(), index) }
    fn processEnd(&mut self) { GDNode::processEnd(self.as_GDNode_mut()) }
    fn processIndexEnd(&mut self, mut index: i32, mut createIndex: i32) { GDNode::processIndexEnd(self.as_GDNode_mut(), index, createIndex) }
    fn processEndStats(&mut self) { GDNode::processEndStats(self.as_GDNode_mut()) }
    fn processCreate(&mut self) -> bool { GDNode::processCreate(self.as_GDNode_mut()) }
    fn processCreateWithGDObject(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>) -> bool { GDNode::processCreateWithGDObject(self.as_GDNode_mut(), gdObject) }
    fn processCreateByName(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut createString: String, mut createIndex: i32) -> bool { GDNode::processCreateByName(self.as_GDNode_mut(), gdObject, createString, createIndex) }
    fn processCreateGD(&mut self, mut gameLayerArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>) -> bool { GDNode::processCreateGD(self.as_GDNode_mut(), gameLayerArray) }
    fn processCreateStats(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>) { GDNode::processCreateStats(self.as_GDNode_mut(), gdObject) }
    fn processReleasedStats1(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>) { GDNode::processReleasedStats1(self.as_GDNode_mut(), gdObject) }
    fn processGD(&mut self, mut gameLayerArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>) -> bool { GDNode::processGD(self.as_GDNode_mut(), gameLayerArray) }
    fn processGDStats(&mut self, mut gameLayerArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>) { GDNode::processGDStats(self.as_GDNode_mut(), gameLayerArray) }
    fn processGDGameLayer(&mut self, mut gameLayer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut x: i32, mut y: i32) { GDNode::processGDGameLayer(self.as_GDNode_mut(), gameLayer, x, y) }
    fn processGDObject(&mut self, mut gdObject: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDObject::GDObjectDyn>>>, mut x: i32, mut y: i32) { GDNode::processGDObject(self.as_GDNode_mut(), gdObject, x, y) }
    fn processSub(&mut self) { GDNode::processSub(self.as_GDNode_mut()) }
    fn processMotionSub(&mut self, mut motionGestureEvent: Option<Rc<RefCell<MotionGestureEvent>>>, mut lastMotionGestureInput: Option<Rc<RefCell<MotionGestureInput>>>) { GDNode::processMotionSub(self.as_GDNode_mut(), motionGestureEvent, lastMotionGestureInput) }
    fn processArraySub(&mut self, mut gameLayerArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>>) { GDNode::processArraySub(self.as_GDNode_mut(), gameLayerArray) }
    fn processC(&mut self) -> bool { GDNode::processC(self.as_GDNode_mut()) }
    fn getReturnValue(&mut self) -> Option<Rc<RefCell<Box<dyn std::any::Any>>>> { GDNode::getReturnValue(self.as_GDNode_mut()) }
    fn getName(&mut self) -> i64 { GDNode::getName(self.as_GDNode_mut()) }
}
impl GDNodeDyn for GDNode {
    fn as_GDNode(&self) -> &GDNode { self }
    fn as_GDNode_mut(&mut self) -> &mut GDNode { self }
}


