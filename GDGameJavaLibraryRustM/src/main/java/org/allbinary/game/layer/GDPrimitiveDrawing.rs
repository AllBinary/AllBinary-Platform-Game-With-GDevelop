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
use crate::java::util::ArrayList::ArrayList;
use crate::java::util::Arrays::Arrays;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::org::allbinary::animation::Animation::Animation;
use crate::org::allbinary::animation::vector::ARectangleFilledAnimation::ARectangleFilledAnimation;
use crate::org::allbinary::graphics::color::BasicColor::BasicColor;
use crate::org::allbinary::graphics::color::BasicColorFactory::BasicColorFactory;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::org::allbinary::util::CircularIndexUtil::CircularIndexUtil;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDPrimitiveDrawing {
    pub base: Animation,
    pub logUtil: Option<Rc<RefCell<LogUtil>>>,
    pub animationListArray: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>>,
    pub circularIndexUtil: Option<Rc<RefCell<CircularIndexUtil>>>,
    pub colorAnimationInUseList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub colorAnimationCacheList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub aRetangleFilledAnimationInUseList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub aRetangleFilledAnimationCacheList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub animationList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub composite: Vec<i32>,
    pub fill: i32,
    pub outline: i32,
    pub clearBetweenFrames: bool,
    pub strokes: Option<Rc<RefCell<ArrayList<crate::JavaObject>>>>,
    pub strokeIndex: i32,
    pub nextStroke: i32,
    pub absolute: bool,
    pub filled: bool,
    pub fillOpacity: i32,
    pub outlineSize: i32,
    pub outlineOpacity: i32,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDPrimitiveDrawing
impl crate::java::lang::JavaCycles::JavaTrace for GDPrimitiveDrawing {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&self.base).java_trace_part(visit); }
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.logUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.animationListArray, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.circularIndexUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.colorAnimationInUseList, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.colorAnimationCacheList, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.aRetangleFilledAnimationInUseList, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.aRetangleFilledAnimationCacheList, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.animationList, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.strokes, visit);
    }
    fn java_clear(&mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&mut self.base).java_clear_part(); }
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.logUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.animationListArray);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.circularIndexUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.colorAnimationInUseList);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.colorAnimationCacheList);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.aRetangleFilledAnimationInUseList);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.aRetangleFilledAnimationCacheList);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.animationList);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.strokes);
    }
}

impl crate::org::allbinary::animation::AnimationInterface::AnimationInterface for GDPrimitiveDrawing {
    fn nextFrame(&mut self) { Self::nextFrame(self) }
    fn paintThreedXYZ(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32, mut z: i32) { Self::paintThreedXYZ(self, graphics, x, y, z) }
}
impl crate::org::allbinary::graphics::paint::LocationPaintableInterface::LocationPaintableInterface for GDPrimitiveDrawing {
    fn paintXY(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32) { Self::paintXY(self, graphics, x, y) }
}

impl GDPrimitiveDrawing {

    pub fn new_struct() -> Self {
        let mut this = Self {
            base: Animation::new_struct(),
            logUtil: None,
            animationListArray: Vec::new(),
            circularIndexUtil: None,
            colorAnimationInUseList: None,
            colorAnimationCacheList: None,
            aRetangleFilledAnimationInUseList: None,
            aRetangleFilledAnimationCacheList: None,
            animationList: None,
            composite: Vec::new(),
            fill: 0,
            outline: 0,
            clearBetweenFrames: false,
            strokes: None,
            strokeIndex: 0,
            nextStroke: 0,
            absolute: false,
            filled: false,
            fillOpacity: 0,
            outlineSize: 0,
            outlineOpacity: 0,
        };
        this.logUtil = LogUtil::getInstance();
        this.animationListArray = vec![BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayListD::BasicArrayListDDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>), BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayListD::BasicArrayListDDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>), BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayListD::BasicArrayListDDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>), BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayListD::BasicArrayListDDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>), BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayListD::BasicArrayListDDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>), BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayListD::BasicArrayListDDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>), BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayListD::BasicArrayListDDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>), BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayListD::BasicArrayListDDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>), BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayListD::BasicArrayListDDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>)];
        this.circularIndexUtil = CircularIndexUtil::createInstance((this.animationListArray.len() as i32).clone());
        this.colorAnimationInUseList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.colorAnimationCacheList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.aRetangleFilledAnimationInUseList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.aRetangleFilledAnimationCacheList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.animationList = this.animationListArray[((this.animationListArray.len() as i32) - 1) as usize].clone();
        this.composite = vec![0; (0) as usize];
        this.fill = 0xffffff;
        this.clearBetweenFrames = true;
        this.strokes = ArrayList::new();
        this.filled = true;
        this.fillOpacity = 255;
        this.outlineSize = 1;
        this.outlineOpacity = 255;
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn over(mut foreground: i32, mut background: i32) -> i32 {
        let mut front: i32 = ((((foreground) as u32) >> (24)) as i32);
        let mut back: i32 = (((((background) as u32) >> (24)) as i32)) * (255 - front) / 255;
        if back == 0 {
            return foreground.clone();
        }
        let mut alpha: i32 = front + back;
        let mut result: i32 = alpha << 24;
        for shift in (0..=16).step_by((8) as usize) {
            let mut channel: i32 = ((foreground >> shift & 255) * front + (background >> shift & 255) * back) / alpha;
            result |= channel << shift;
        }
        return result.clone();
    }
    

    pub fn paintStrokes(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut list: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>, mut start: i32, mut x: i32, mut y: i32) -> i32 {
        let mut end: i32 = start.clone();
        let mut left: i32 = i32::MAX.clone();
        let mut top: i32 = i32::MAX.clone();
        let mut right: i32 = i32::MIN.clone();
        let mut bottom: i32 = i32::MIN.clone();
        while ({ let java_value = end < { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(list)) }; java_value }) && ({ let java_arguments = (end.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(list), java_arguments.0) }).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<crate::org::allbinary::game::layer::GDPrimitiveDrawing::Stroke>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDPrimitiveDrawing::Stroke>>>>().is_some_and(Option::is_some)) {
            let mut stroke: Option<Rc<RefCell<Stroke>>> = { let java_object = ({ let java_arguments = (end.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(list), java_arguments.0) }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>>>() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::<Stroke, _>(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::<Option<Rc<RefCell<Stroke>>>>().expect("ClassCastException").clone() }) };
            if ({ let java_field = jcall!(stroke).rectangle.clone(); java_field }) || ({ let java_field = jcall!(stroke).outlineAlpha.clone(); java_field }) < 255 || (({ let java_field = jcall!(stroke).opacity.clone(); java_field }) == 255 && self.clearBetweenFrames) || ({ let java_field = jcall!(stroke).thickness.clone(); java_field }) > 0 || ({ let java_field = jcall!(stroke).fill.clone(); java_field }) < 0 {
                break;
            }
            let mut radius: i32 = (if ({ let java_field = jcall!(stroke).circle.clone(); java_field }) { ({ let java_field = jcall!(stroke).size.clone(); java_field }).clone() } else { (({ let java_field = jcall!(stroke).size.clone(); java_field }) + 1) / 2 });
            let mut bx: i32 = (if ({ let java_field = jcall!(stroke).circle.clone(); java_field }) { ({ let java_field = jcall!(stroke).x1.clone(); java_field }).clone() } else { ({ let java_field = jcall!(stroke).x2.clone(); java_field }).clone() });
            let mut by: i32 = (if ({ let java_field = jcall!(stroke).circle.clone(); java_field }) { ({ let java_field = jcall!(stroke).y1.clone(); java_field }).clone() } else { ({ let java_field = jcall!(stroke).y2.clone(); java_field }).clone() });
            left = { let java_value = (((left) as i32).min((x + ((({ let java_field = jcall!(stroke).x1.clone(); java_field })) as i32).min((bx) as i32) - radius) as i32)).clone(); java_value };
            right = { let java_value = (((right) as i32).max((x + ((({ let java_field = jcall!(stroke).x1.clone(); java_field })) as i32).max((bx) as i32) + radius + 1) as i32)).clone(); java_value };
            top = { let java_value = (((top) as i32).min((y + ((({ let java_field = jcall!(stroke).y1.clone(); java_field })) as i32).min((by) as i32) - radius) as i32)).clone(); java_value };
            bottom = { let java_value = (((bottom) as i32).max((y + ((({ let java_field = jcall!(stroke).y1.clone(); java_field })) as i32).max((by) as i32) + radius + 1) as i32)).clone(); java_value };
            end += 1;
        }
        if end <= start + 1 {
            return start.clone();
        }
        left = { let java_value = (((left) as i32).max((jcall!(graphics).getClipX()) as i32)).clone(); java_value };
        top = { let java_value = (((top) as i32).max((jcall!(graphics).getClipY()) as i32)).clone(); java_value };
        right = { let java_value = (((right) as i32).min((({ let java_value = jcall!(graphics).getClipX(); java_value }) + jcall!(graphics).getClipWidth()) as i32)).clone(); java_value };
        bottom = { let java_value = (((bottom) as i32).min((({ let java_value = jcall!(graphics).getClipY(); java_value }) + jcall!(graphics).getClipHeight()) as i32)).clone(); java_value };
        let mut width: i32 = right - left;
        let mut height: i32 = bottom - top;
        if width <= 0 || height <= 0 {
            return end.clone();
        }
        if (self.composite.len() as i32) < width * height {
            self.composite = vec![0; (width * height) as usize];
        }
        { let java_from = 0; let java_to = width * height; let java_fill = (0).clone(); self.composite[java_from as usize..java_to as usize].fill(java_fill); };
        for i in (start..end) {
            let mut stroke: Option<Rc<RefCell<Stroke>>> = { let java_object = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(list), java_arguments.0) }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>>>() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::<Stroke, _>(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::<Option<Rc<RefCell<Stroke>>>>().expect("ClassCastException").clone() }) };
            jcall!(stroke).raster(self.composite.clone(), left.clone(), top.clone(), width.clone(), height.clone(), x.clone(), y.clone());
        }
        jcall!(graphics).drawRGB(self.composite.clone(), 0, width.clone(), left.clone(), top.clone(), width.clone(), height.clone(), true);
        return end.clone();
    }
    

    pub fn drawBand(&mut self, mut x: Vec<i32>, mut upper: Vec<i32>, mut lower: Vec<i32>) {
        if (x.len() as i32) < 2 || (x.len() as i32) != (upper.len() as i32) || (x.len() as i32) != (lower.len() as i32) {
            return;
        }
        { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(Band::new(x.clone(), upper.clone(), lower.clone(), crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::layer::GDPrimitiveDrawing::GDPrimitiveDrawing>(crate::java::lang::JavaSelf::java_self_address(&*self)))),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.animationListArray[(jcall!(self.circularIndexUtil).getIndex()) as usize]), java_arguments.0) };
    }
    

    pub fn clearShapes(&mut self) {
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(self.animationListArray[(jcall!(self.circularIndexUtil).getIndex()) as usize])) };
        self.strokeIndex = self.nextStroke.clone();
    }
    

    pub fn rectangle(&mut self, mut x: i32, mut y: i32, mut x2: i32, mut y2: i32) {
        self.draw(false, x.clone(), y.clone(), x2.clone(), y2.clone(), 1);
        jcall!(crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<Stroke>>>>(jcall!(self.strokes).get(self.strokeIndex - 2))).rectangle = true;
    }
    

    pub fn color(&mut self, mut changeFill: bool, mut value: i32) {
        if changeFill {
            self.fill = value.clone();
        } else {
            self.outline = value.clone();
        }
    }
    

    pub fn draw(&mut self, mut circle: bool, mut x: i32, mut y: i32, mut endX: i32, mut endY: i32, mut size: i32) {
        while jcall!(self.strokes).size() <= self.strokeIndex {
            jcall!(self.strokes).add(crate::java::lang::JavaSelf::java_box_reference(Stroke::new()));
        }
        let mut stroke: Option<Rc<RefCell<Stroke>>> = { let java_object = (jcall!(self.strokes).get(self.strokeIndex.clone())).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Stroke>>>>().cloned().expect("ClassCastException")) };
        self.strokeIndex += 2;
        jcall!(stroke).circle = circle.clone();
        jcall!(stroke).rectangle = false;
        jcall!(stroke).outlineAlpha = self.outlineOpacity.clone();
        jcall!(stroke).x1 = x.clone();
        jcall!(stroke).y1 = y.clone();
        jcall!(stroke).x2 = endX.clone();
        jcall!(stroke).y2 = endY.clone();
        jcall!(stroke).size = ((1) as i32).max((size) as i32);
        jcall!(stroke).fill = (if self.filled { self.fill.clone() } else { -1 });
        jcall!(stroke).opacity = self.fillOpacity.clone();
        jcall!(stroke).outline = self.outline.clone();
        jcall!(stroke).thickness = self.outlineSize.clone();
        { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(stroke.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.animationListArray[(jcall!(self.circularIndexUtil).getIndex()) as usize]), java_arguments.0) };
    }
    

    pub fn nextFrame(&mut self) {
        if !self.clearBetweenFrames {
            self.animationList = { let java_value = (self.animationListArray[(jcall!(self.circularIndexUtil).getIndex()) as usize]).clone(); java_value }.clone();
            return;
        }
        self.nextStroke ^= 1;
        self.strokeIndex = self.nextStroke.clone();
        self.animationList = { let java_value = (self.animationListArray[(jcall!(self.circularIndexUtil).getIndex()) as usize]).clone(); java_value }.clone();
        jcall!(self.circularIndexUtil).next();
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(self.animationListArray[(jcall!(self.circularIndexUtil).getIndex()) as usize])) };
        jcall!(self.colorAnimationCacheList).addAllList(self.colorAnimationInUseList.clone());
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(self.colorAnimationInUseList)) };
        jcall!(self.aRetangleFilledAnimationCacheList).addAllList(self.aRetangleFilledAnimationInUseList.clone());
        { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(self.aRetangleFilledAnimationInUseList)) };
    }
    

    pub fn addFillColor(&mut self, mut basicColor: Option<Rc<RefCell<BasicColor>>>) {
        if ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(self.colorAnimationCacheList)) }) == 0 {
            let mut colorAnimation: Option<Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>> = Animation::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>);
            { let java_arguments = (basicColor.clone(),); crate::org::allbinary::animation::Animation::AnimationDyn::setBasicColorP(jcall!(colorAnimation), java_arguments.0) };
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(colorAnimation.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.animationListArray[(jcall!(self.circularIndexUtil).getIndex()) as usize]), java_arguments.0) };
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(colorAnimation.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.colorAnimationInUseList), java_arguments.0) };
        } else {
            let mut colorAnimation: Option<Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>> = { let erased = ({ let java_receiver = self.colorAnimationCacheList.clone(); let java_arguments = (({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(self.colorAnimationCacheList)) }) - 1,); let java_result = jcall!(java_receiver).removeAt(java_arguments.0); java_result }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::animation::Animation::Animation>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>) }) };
            { let java_arguments = (basicColor.clone(),); crate::org::allbinary::animation::Animation::AnimationDyn::setBasicColorP(jcall!(colorAnimation), java_arguments.0) };
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(colorAnimation.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.animationListArray[(jcall!(self.circularIndexUtil).getIndex()) as usize]), java_arguments.0) };
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(colorAnimation.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.colorAnimationInUseList), java_arguments.0) };
        }
    }
    

    pub fn addFillRectangle(&mut self, mut x: i32, mut y: i32, mut x2: i32, mut y2: i32) {
        if ({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(self.aRetangleFilledAnimationCacheList)) }) == 0 {
            let mut rectangleFilledAnimation: Option<Rc<RefCell<ARectangleFilledAnimation>>> = ARectangleFilledAnimation::new();
            jcall!(rectangleFilledAnimation).x = x.clone();
            jcall!(rectangleFilledAnimation).y = y.clone();
            jcall!(rectangleFilledAnimation).setWidth(x2 - x);
            jcall!(rectangleFilledAnimation).setHeight(y2 - y);
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(rectangleFilledAnimation.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.animationListArray[(jcall!(self.circularIndexUtil).getIndex()) as usize]), java_arguments.0) };
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(rectangleFilledAnimation.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.aRetangleFilledAnimationInUseList), java_arguments.0) };
        } else {
            let mut rectangleFilledAnimation: Option<Rc<RefCell<ARectangleFilledAnimation>>> = { let java_object = ({ let java_receiver = self.aRetangleFilledAnimationCacheList.clone(); let java_arguments = (({ let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(self.aRetangleFilledAnimationCacheList)) }) - 1,); let java_result = jcall!(java_receiver).removeAt(java_arguments.0); java_result }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::animation::vector::RectangleFilledAnimation::RectangleFilledAnimationDyn>>>>() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::<ARectangleFilledAnimation, _>(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::<Option<Rc<RefCell<ARectangleFilledAnimation>>>>().expect("ClassCastException").clone() }) };
            jcall!(rectangleFilledAnimation).x = x.clone();
            jcall!(rectangleFilledAnimation).y = y.clone();
            jcall!(rectangleFilledAnimation).setWidth(x2 - x);
            jcall!(rectangleFilledAnimation).setHeight(y2 - y);
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(rectangleFilledAnimation.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.animationListArray[(jcall!(self.circularIndexUtil).getIndex()) as usize]), java_arguments.0) };
            { let java_arguments = (crate::java::lang::JavaSelf::java_box_reference(rectangleFilledAnimation.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.aRetangleFilledAnimationInUseList), java_arguments.0) };
        }
    }
    

    pub fn paintXY(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32) {
        let mut animationList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> = self.animationList.clone();
        let mut size: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(animationList)) };
        {
            let mut index: i32 = 0;
            while index < size {
                'java_next_N77013: {
            if ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(animationList), java_arguments.0) }).as_ref().is_some_and(|object| crate::java::lang::JavaSelf::java_unbox_reference::<crate::org::allbinary::game::layer::GDPrimitiveDrawing::Stroke>(object).is_some() || object.borrow().downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::game::layer::GDPrimitiveDrawing::Stroke>>>>().is_some_and(Option::is_some)) {
                let mut end: i32 = self.paintStrokes(graphics.clone(), animationList.clone(), index.clone(), x.clone(), y.clone());
                if end > index {
                    index = end - 1;
                    break 'java_next_N77013;
                }
            }
            { let java_arguments = (graphics.clone(), x.clone(), y.clone(),); crate::org::allbinary::animation::Animation::AnimationDyn::paintXY(jcall!(({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(animationList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::animation::Animation::Animation>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>) }) })), java_arguments.0, java_arguments.1, java_arguments.2) };
                }
            index += 1;
            }
        }
    }
    

    pub fn paintThreedXYZ(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32, mut z: i32) {
        let mut animationList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> = self.animationList.clone();
        let mut size: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(animationList)) };
        let mut animation: Option<Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>> = None;
        for index in (0..size) {
            animation = { let java_value = ({ let erased = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(animationList), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::animation::Animation::Animation>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>) }) }).clone(); java_value };
            { let java_arguments = (graphics.clone(), x.clone(), y.clone(), z.clone(),); crate::org::allbinary::animation::Animation::AnimationDyn::paintThreedXYZ(jcall!(animation), java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) };
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::animation::AnimationInterface::AnimationInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::animation::AnimationInterface::AnimationInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::paint::LocationPaintableInterface::LocationPaintableInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::paint::LocationPaintableInterface::LocationPaintableInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDPrimitiveDrawing Animation ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::animation::Animation::AnimationDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDPrimitiveDrawing Animation ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::animation::Animation::AnimationDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>));
        }
        this
    }
}
impl std::ops::Deref for GDPrimitiveDrawing {
    type Target = Animation;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDPrimitiveDrawing {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::animation::Animation::AnimationDyn for GDPrimitiveDrawing {
    fn as_Animation(&self) -> &crate::org::allbinary::animation::Animation::Animation { &self.base }
    fn as_Animation_mut(&mut self) -> &mut crate::org::allbinary::animation::Animation::Animation { &mut self.base }
    fn nextFrame(&mut self) { Self::nextFrame(self) }
    fn paintXY(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32) { Self::paintXY(self, graphics, x, y) }
    fn paintThreedXYZ(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32, mut z: i32) { Self::paintThreedXYZ(self, graphics, x, y, z) }
}
impl crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface for GDPrimitiveDrawing {
    fn set(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::khronos::opengles::GL::GL>>>) { crate::org::allbinary::animation::Animation::Animation::set(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1) }
}


pub struct Stroke {
    pub base: Animation,
    pub x1: i32,
    pub y1: i32,
    pub x2: i32,
    pub y2: i32,
    pub size: i32,
    pub fill: i32,
    pub outline: i32,
    pub thickness: i32,
    pub opacity: i32,
    pub circle: bool,
    pub rectangle: bool,
    pub outlineAlpha: i32,
    pub pixels: Vec<i32>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Stroke
impl crate::java::lang::JavaCycles::JavaTrace for Stroke {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&self.base).java_trace_part(visit); }
    }
    fn java_clear(&mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&mut self.base).java_clear_part(); }
    }
}

impl crate::org::allbinary::animation::AnimationInterface::AnimationInterface for Stroke {
    fn nextFrame(&mut self) { crate::org::allbinary::animation::Animation::Animation::nextFrame(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self)) }
    fn paintThreedXYZ(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, p2: i32, p3: i32, p4: i32) { crate::org::allbinary::animation::Animation::Animation::paintThreedXYZ(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1, p2, p3, p4) }
}
impl crate::org::allbinary::graphics::paint::LocationPaintableInterface::LocationPaintableInterface for Stroke {
    fn paintXY(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32) { Self::paintXY(self, graphics, x, y) }
}

impl Stroke {

    pub fn new_struct() -> Self {
        let mut this = Self {
            base: Animation::new_struct(),
            x1: 0,
            y1: 0,
            x2: 0,
            y2: 0,
            size: 0,
            fill: 0,
            outline: 0,
            thickness: 0,
            opacity: 0,
            circle: false,
            rectangle: false,
            outlineAlpha: 0,
            pixels: Vec::new(),
        };
        this.pixels = vec![0; (0) as usize];
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct()))))
    }
        

        pub fn paintWithOutline(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut ax: i32, mut ay: i32, mut bx: i32, mut by: i32) {
            let mut sizeRadius: f64 = (if self.rectangle { 0 } else { ((if self.circle { ((self.size.clone()) as f64) } else { ((self.size) as f64) * 0.5 })) });
            let mut extent: i32 = ((((sizeRadius.clone()) as f64).ceil()) as i32) + self.thickness;
            let mut minX: i32 = ((ax) as i32).min((bx) as i32);
            let mut minY: i32 = ((ay) as i32).min((by) as i32);
            let mut maxX: i32 = ((ax) as i32).max((bx) as i32);
            let mut maxY: i32 = ((ay) as i32).max((by) as i32);
            let mut left: i32 = ((jcall!(graphics).getClipX()) as i32).max((minX - extent) as i32);
            let mut top: i32 = ((jcall!(graphics).getClipY()) as i32).max((minY - extent) as i32);
            let mut right: i32 = ((({ let java_value = jcall!(graphics).getClipX(); java_value }) + jcall!(graphics).getClipWidth()) as i32).min((maxX + extent + 1) as i32);
            let mut bottom: i32 = ((({ let java_value = jcall!(graphics).getClipY(); java_value }) + jcall!(graphics).getClipHeight()) as i32).min((maxY + extent + 1) as i32);
            let mut width: i32 = right - left;
            let mut height: i32 = bottom - top;
            if width <= 0 || height <= 0 {
                return;
            }
            if (self.pixels.len() as i32) < width * height {
                self.pixels = vec![0; (width * height) as usize];
            }
            let mut inside: i32 = (if self.fill < 0 { 0 } else { (self.opacity << 24) | (self.fill & 0xffffff) });
            let mut outside: i32 = (if self.outline < 0 { 0 } else { (self.outlineAlpha << 24) | (self.outline & 0xffffff) });
            let mut dx: f64 = ((bx - ax) as f64);
            let mut dy: f64 = ((by - ay) as f64);
            let mut length: f64 = dx * dx + dy * dy;
            let mut edge: f64 = sizeRadius + ((self.thickness) as f64);
            let mut index: i32 = 0;
            for row in (top..bottom) {
                for col in (left..right) {
                    if self.rectangle {
                        let mut distance: i32 = ((((minX - col) as i32).max((col - maxX + 1) as i32)) as i32).max((((minY - row) as i32).max((row - maxY + 1) as i32)) as i32);
                        { let java_index = ({ let value = index; index += 1; value }) as usize; self.pixels[java_index] = (if distance <= 0 { inside.clone() } else { (if distance <= self.thickness { outside.clone() } else { 0 }) }); };
                    } else {
                        let mut s: f64 = (if length == 0.0 { ((0) as f64) } else { ((1) as f64).min((((0) as f64).max((((((col - ax)) as f64) * dx + (((row - ay)) as f64) * dy) / length) as f64)) as f64) });
                        let mut x: f64 = ((col - ax) as f64) - s * dx;
                        let mut y: f64 = ((row - ay) as f64) - s * dy;
                        let mut square: f64 = x * x + y * y;
                        { let java_index = ({ let value = index; index += 1; value }) as usize; self.pixels[java_index] = (if square <= sizeRadius * sizeRadius { inside.clone() } else { (if square <= edge * edge { outside.clone() } else { 0 }) }); };
                    }
                }
            }
            jcall!(graphics).drawRGB(self.pixels.clone(), 0, width.clone(), left.clone(), top.clone(), width.clone(), height.clone(), true);
        }
        

        pub fn paintFill(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut ax: i32, mut ay: i32, mut bx: i32, mut by: i32) {
            if self.opacity == 0 || self.fill < 0 {
                return;
            }
            let mut radius: i32 = (if self.circle { self.size.clone() } else { (self.size + 1) / 2 });
            let mut left: i32 = ((jcall!(graphics).getClipX()) as i32).max((((ax) as i32).min((bx) as i32) - radius) as i32);
            let mut top: i32 = ((jcall!(graphics).getClipY()) as i32).max((((ay) as i32).min((by) as i32) - radius) as i32);
            let mut right: i32 = ((({ let java_value = jcall!(graphics).getClipX(); java_value }) + jcall!(graphics).getClipWidth()) as i32).min((((ax) as i32).max((bx) as i32) + radius + 1) as i32);
            let mut bottom: i32 = ((({ let java_value = jcall!(graphics).getClipY(); java_value }) + jcall!(graphics).getClipHeight()) as i32).min((((ay) as i32).max((by) as i32) + radius + 1) as i32);
            let mut width: i32 = right - left;
            let mut height: i32 = bottom - top;
            if width <= 0 || height <= 0 {
                return;
            }
            if (self.pixels.len() as i32) < width * height {
                self.pixels = vec![0; (width * height) as usize];
            }
            { let java_from = 0; let java_to = width * height; let java_fill = (0).clone(); self.pixels[java_from as usize..java_to as usize].fill(java_fill); };
            { let java_arguments = (self.pixels.clone(), left.clone(), top.clone(), width.clone(), height.clone(), ax - self.x1, ay - self.y1,); self.raster(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4, java_arguments.5, java_arguments.6) };
            jcall!(graphics).drawRGB(self.pixels.clone(), 0, width.clone(), left.clone(), top.clone(), width.clone(), height.clone(), true);
        }
        

        pub fn raster(&mut self, mut buffer: Vec<i32>, mut minX: i32, mut minY: i32, mut width: i32, mut height: i32, mut originX: i32, mut originY: i32) {
            if self.opacity == 0 || self.fill < 0 {
                return;
            }
            let mut ax: i32 = originX + self.x1;
            let mut ay: i32 = originY + self.y1;
            let mut bx: i32 = (if self.circle { ax.clone() } else { originX + self.x2 });
            let mut by: i32 = (if self.circle { ay.clone() } else { originY + self.y2 });
            let mut radius: i32 = (if self.circle { self.size.clone() } else { (self.size + 1) / 2 });
            let mut left: i32 = ((minX) as i32).max((((ax) as i32).min((bx) as i32) - radius) as i32);
            let mut top: i32 = ((minY) as i32).max((((ay) as i32).min((by) as i32) - radius) as i32);
            let mut right: i32 = ((minX + width) as i32).min((((ax) as i32).max((bx) as i32) + radius + 1) as i32);
            let mut bottom: i32 = ((minY + height) as i32).min((((ay) as i32).max((by) as i32) + radius + 1) as i32);
            let mut color: i32 = (self.opacity << 24) | (self.fill & 0xffffff);
            let mut dx: f64 = ((bx - ax) as f64);
            let mut dy: f64 = ((by - ay) as f64);
            let mut length: f64 = dx * dx + dy * dy;
            let mut extent: f64 = (if self.circle { ((self.size.clone()) as f64) } else { ((self.size) as f64) * 0.5 });
            for row in (top..bottom) {
                let mut index: i32 = (row - minY) * width + left - minX;
                for col in (left..right) {
                    let mut t: f64 = (if length == 0.0 { ((0) as f64) } else { ((0) as f64).max((((1) as f64).min((((((col - ax)) as f64) * dx + (((row - ay)) as f64) * dy) / length) as f64)) as f64) });
                    let mut x: f64 = ((col - ax) as f64) - t * dx;
                    let mut y: f64 = ((row - ay) as f64) - t * dy;
                    if x * x + y * y <= extent * extent {
                        buffer[(index) as usize] = GDPrimitiveDrawing::over(color.clone(), buffer[(index) as usize].clone());
                    }
                    index += 1;
                }
            }
        }
        

        pub fn paintXY(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32) {
            let mut ax: i32 = x + self.x1;
            let mut ay: i32 = y + self.y1;
            if self.rectangle || self.outlineAlpha < 255 {
                { let java_arguments = (graphics.clone(), ax.clone(), ay.clone(), (if self.circle { ax.clone() } else { x + self.x2 }), (if self.circle { ay.clone() } else { y + self.y2 }),); self.paintWithOutline(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4) };
                return;
            }
            if self.opacity < 255 {
                { let java_arguments = (graphics.clone(), ax.clone(), ay.clone(), (if self.circle { ax.clone() } else { x + self.x2 }), (if self.circle { ay.clone() } else { y + self.y2 }),); self.paintFill(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3, java_arguments.4) };
            }
            if self.circle {
                if self.fill >= 0 && self.opacity == 255 {
                    jcall!(graphics).setColor(0xff000000_u32 as i32 | self.fill);
                    jcall!(graphics).fillArc(ax - self.size, ay - self.size, 2 * self.size, 2 * self.size, 0, 360);
                }
                if self.outline >= 0 {
                    jcall!(graphics).setColor(0xff000000_u32 as i32 | self.outline);
                    for i in (0..self.thickness) {
                        let mut radius: i32 = self.size + i;
                        jcall!(graphics).drawArc(ax - radius, ay - radius, 2 * radius, 2 * radius, 0, 360);
                    }
                }
                return;
            }
            let mut bx: i32 = x + self.x2;
            let mut by: i32 = y + self.y2;
            let mut horizontal: bool = ({ let java_value = (bx - ax).abs(); java_value }) >= (by - ay).abs();
            let mut first: i32 = -(self.size / 2);
            for index in (-self.thickness..self.size + self.thickness) {
                if index >= 0 && index < self.size && self.opacity < 255 {
                    continue;
                }
                let mut color: i32 = (if index < 0 || index >= self.size { self.outline.clone() } else { self.fill.clone() });
                if color < 0 {
                    continue;
                }
                jcall!(graphics).setColor(0xff000000_u32 as i32 | color);
                let mut dx: i32 = (if horizontal { 0 } else { first + index });
                let mut dy: i32 = (if horizontal { first + index } else { 0 });
                jcall!(graphics).drawLine(ax + dx, ay + dy, bx + dx, by + dy);
            }
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::animation::AnimationInterface::AnimationInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::animation::AnimationInterface::AnimationInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::paint::LocationPaintableInterface::LocationPaintableInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::paint::LocationPaintableInterface::LocationPaintableInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Stroke Animation ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::animation::Animation::AnimationDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " Stroke Animation ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::animation::Animation::AnimationDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>));
        }
        this
    }
}
impl std::ops::Deref for Stroke {
    type Target = Animation;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for Stroke {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::animation::Animation::AnimationDyn for Stroke {
    fn as_Animation(&self) -> &crate::org::allbinary::animation::Animation::Animation { &self.base }
    fn as_Animation_mut(&mut self) -> &mut crate::org::allbinary::animation::Animation::Animation { &mut self.base }
    fn paintXY(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32) { Self::paintXY(self, graphics, x, y) }
}
impl crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface for Stroke {
    fn set(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::khronos::opengles::GL::GL>>>) { crate::org::allbinary::animation::Animation::Animation::set(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1) }
}


// A filled strip between two sampled curves sharing ascending horizontal coordinates. 
pub struct Band {
    pub base: Animation,
    pub x: Vec<i32>,
    pub upper: Vec<i32>,
    pub lower: Vec<i32>,
    pub fill: i32,
    pub outline: i32,
    pub thickness: i32,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Band
impl crate::java::lang::JavaCycles::JavaTrace for Band {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&self.base).java_trace_part(visit); }
    }
    fn java_clear(&mut self) {
        { use crate::java::lang::JavaCycles::JavaUntracedPart; crate::java::lang::JavaCycles::JavaBasePart(&mut self.base).java_clear_part(); }
    }
}

impl crate::org::allbinary::animation::AnimationInterface::AnimationInterface for Band {
    fn nextFrame(&mut self) { crate::org::allbinary::animation::Animation::Animation::nextFrame(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self)) }
    fn paintThreedXYZ(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, p2: i32, p3: i32, p4: i32) { crate::org::allbinary::animation::Animation::Animation::paintThreedXYZ(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1, p2, p3, p4) }
}
impl crate::org::allbinary::graphics::paint::LocationPaintableInterface::LocationPaintableInterface for Band {
    fn paintXY(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut left: i32, mut top: i32) { Self::paintXY(self, graphics, left, top) }
}

impl Band {
        

        pub fn new_struct(mut x: Vec<i32>, mut upper: Vec<i32>, mut lower: Vec<i32>, mut painter: Option<Rc<RefCell<GDPrimitiveDrawing>>>) -> Self {
            let mut this = Self {
            base: Animation::new_struct(),
            x: Vec::new(),
            upper: Vec::new(),
            lower: Vec::new(),
            fill: 0,
            outline: 0,
            thickness: 0,
            };
            this.x = x.clone();
            this.upper = upper.clone();
            this.lower = lower.clone();
            this.fill = { let java_value = ((if ({ let java_field = jcall!(painter).filled.clone(); java_field }) && ({ let java_field = jcall!(painter).fillOpacity.clone(); java_field }) > 0 { ({ let java_field = jcall!(painter).fill.clone(); java_field }).clone() } else { -1 })).clone(); java_value };
            this.outline = { let java_value = ((if ({ let java_field = jcall!(painter).outlineOpacity.clone(); java_field }) > 0 { ({ let java_field = jcall!(painter).outline.clone(); java_field }).clone() } else { -1 })).clone(); java_value };
            this.thickness = { let java_value = (({ let java_field = jcall!(painter).outlineSize.clone(); java_field })).clone(); java_value }.clone();
            this
        }

        pub fn new(mut x: Vec<i32>, mut upper: Vec<i32>, mut lower: Vec<i32>, mut painter: Option<Rc<RefCell<GDPrimitiveDrawing>>>) -> Option<Rc<RefCell<Self>>> {
            Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(x, upper, lower, painter)))))
        }
        

        pub fn paintXY(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut left: i32, mut top: i32) {
            if self.fill >= 0 {
                jcall!(graphics).setColor(0xff000000_u32 as i32 | self.fill);
                let mut min: i32 = jcall!(graphics).getClipX() - left;
                let mut max: i32 = min + jcall!(graphics).getClipWidth();
                for i in (1..(self.x.len() as i32)) {
                    let mut start: i32 = self.x[(i - 1) as usize].clone();
                    let mut width: i32 = self.x[(i) as usize] - start;
                    let mut end: i32 = ((max) as i32).min((self.x[(i) as usize]) as i32);
                    for column in (((min) as i32).max((start) as i32)..end) {
                        let mut fraction: f64 = (((column - start)) as f64) / ((width) as f64);
                        let mut a: i32 = self.upper[(i - 1) as usize] + ((((fraction * (((self.upper[(i) as usize] - self.upper[(i - 1) as usize])) as f64)) as f64).round() as i64) as i32);
                        let mut b: i32 = self.lower[(i - 1) as usize] + ((((fraction * (((self.lower[(i) as usize] - self.lower[(i - 1) as usize])) as f64)) as f64).round() as i64) as i32);
                        jcall!(graphics).drawLine(left + column, top + a, left + column, top + b);
                    }
                }
            }
            if self.outline < 0 {
                return;
            }
            jcall!(graphics).setColor(0xff000000_u32 as i32 | self.outline);
            for offset in (0..self.thickness) {
                for i in (1..(self.x.len() as i32)) {
                    jcall!(graphics).drawLine(left + self.x[(i - 1) as usize], top + self.upper[(i - 1) as usize] - offset, left + self.x[(i) as usize], top + self.upper[(i) as usize] - offset);
                    jcall!(graphics).drawLine(left + self.x[(i - 1) as usize], top + self.lower[(i - 1) as usize] + offset, left + self.x[(i) as usize], top + self.lower[(i) as usize] + offset);
                }
                let mut last: i32 = (self.x.len() as i32) - 1;
                jcall!(graphics).drawLine(left + self.x[(last) as usize] + offset, top + self.upper[(last) as usize], left + self.x[(last) as usize] + offset, top + self.lower[(last) as usize]);
            }
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::animation::AnimationInterface::AnimationInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::animation::AnimationInterface::AnimationInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::graphics::paint::LocationPaintableInterface::LocationPaintableInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::graphics::paint::LocationPaintableInterface::LocationPaintableInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Band Animation ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::animation::Animation::AnimationDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " Band Animation ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::animation::Animation::AnimationDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>));
        }
        this
    }
}
impl std::ops::Deref for Band {
    type Target = Animation;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for Band {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::animation::Animation::AnimationDyn for Band {
    fn as_Animation(&self) -> &crate::org::allbinary::animation::Animation::Animation { &self.base }
    fn as_Animation_mut(&mut self) -> &mut crate::org::allbinary::animation::Animation::Animation { &mut self.base }
    fn paintXY(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut left: i32, mut top: i32) { Self::paintXY(self, graphics, left, top) }
}
impl crate::org::allbinary::image::opengles::OpenGLSurfaceChangedInterface::OpenGLSurfaceChangedInterface for Band {
    fn set(&mut self, p1: Option<Rc<RefCell<dyn crate::javax::microedition::khronos::opengles::GL::GL>>>) { crate::org::allbinary::animation::Animation::Animation::set(crate::org::allbinary::animation::Animation::AnimationDyn::as_Animation_mut(self), p1) }
}


