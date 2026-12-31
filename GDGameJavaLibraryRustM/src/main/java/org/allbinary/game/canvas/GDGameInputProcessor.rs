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
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::WeakHashMap::WeakHashMap;
use crate::java::util::concurrent::ConcurrentLinkedQueue::ConcurrentLinkedQueue;
use crate::javax::microedition::lcdui::Canvas::Canvas;
use crate::org::allbinary::animation::Animation::Animation;
use crate::org::allbinary::game::input::GDRGameInputProcessor::GDRGameInputProcessor;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;
use crate::org::allbinary::game::input::GameInputStrings::GameInputStrings;
use crate::org::allbinary::game::input::PlayerGameInput::PlayerGameInput;
use crate::org::allbinary::game::input::PlayerInput::PlayerInput;
use crate::org::allbinary::game::input::event::GameKeyEvent::GameKeyEvent;
use crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManager;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::java::lang::Exception::*;
use super::GDSceneGlobals::GDSceneGlobals;
use super::GDSpecialAnimation::GDSpecialAnimation;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDGameInputProcessor {
    pub logUtil: Option<Rc<RefCell<LogUtil>>>,
    pub gameInputStrings: Option<Rc<RefCell<GameInputStrings>>>,
    pub heldLetters: Vec<bool>,
    pub currentLetters: Option<Rc<RefCell<ConcurrentLinkedQueue<Option<i32>>>>>,
    pub digitEvents: Vec<Option<Rc<RefCell<GameKeyEvent>>>>,
    pub physicalSpace: Option<Rc<RefCell<GameKeyEvent>>>,
    pub physicalControl: Option<Rc<RefCell<GameKeyEvent>>>,
    pub gameKeyEventList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub removalGameKeyEventList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub keyEventList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub removalKeyEventList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub playerGameInput: Option<Rc<RefCell<dyn crate::org::allbinary::game::input::PlayerGameInput::PlayerGameInputDyn>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDGameInputProcessor
impl crate::java::lang::JavaCycles::JavaTrace for GDGameInputProcessor {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.logUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.gameInputStrings, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.currentLetters, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.digitEvents, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.physicalSpace, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.physicalControl, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.gameKeyEventList, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.removalGameKeyEventList, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.keyEventList, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.removalKeyEventList, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.playerGameInput, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.logUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.gameInputStrings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.currentLetters);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.digitEvents);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.physicalSpace);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.physicalControl);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.gameKeyEventList);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.removalGameKeyEventList);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.keyEventList);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.removalKeyEventList);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.playerGameInput);
    }
}

pub static GDGameInputProcessor_LETTER_SCENES: crate::JavaStatic<Option<Rc<RefCell<WeakHashMap<Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, Option<Rc<RefCell<ConcurrentLinkedQueue<Option<i32>>>>>>>>>> = crate::JavaStatic::new(|| WeakHashMap::new());
pub static GDGameInputProcessor_NO_LETTERS: crate::JavaStatic<Option<Rc<RefCell<ConcurrentLinkedQueue<Option<i32>>>>>> = crate::JavaStatic::new(|| ConcurrentLinkedQueue::new());
pub static mut GDGameInputProcessor_activeLetters: std::cell::LazyCell<Option<Rc<RefCell<ConcurrentLinkedQueue<Option<i32>>>>>> = std::cell::LazyCell::new(|| GDGameInputProcessor_NO_LETTERS.with(Clone::clone).clone());
pub static mut GDGameInputProcessor_boundLetters: std::cell::LazyCell<i32> = std::cell::LazyCell::new(|| 0);
pub static GDGameInputProcessor_SPACE: crate::JavaStatic<Option<Rc<RefCell<PhysicalKey>>>> = crate::JavaStatic::new(|| PhysicalKey::new(32));
pub static GDGameInputProcessor_CONTROL: crate::JavaStatic<Option<Rc<RefCell<PhysicalKey>>>> = crate::JavaStatic::new(|| PhysicalKey::new(17));
pub static GDGameInputProcessor_RETURN: crate::JavaStatic<Option<Rc<RefCell<PhysicalKey>>>> = crate::JavaStatic::new(|| PhysicalKey::new(crate::javax::microedition::lcdui::Canvas::Canvas_KEY_NUM0.with(Clone::clone).clone()));
pub static GDGameInputProcessor_DIGITS: crate::JavaStatic<Vec<Option<Rc<RefCell<PhysicalKey>>>>> = crate::JavaStatic::new(|| GDGameInputProcessor::createDigitKeys());

impl GDGameInputProcessor {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct();
        java_value
    }

    // The Java default constructor on the object (base default constructor and field initializers)
    pub fn init_struct(&mut self) {
        let this: &mut Self = self;
        this.logUtil = LogUtil::getInstance();
        this.gameInputStrings = GameInputStrings::getInstance();
        this.heldLetters = vec![false; (26) as usize];
        this.currentLetters = GDGameInputProcessor_NO_LETTERS.with(Clone::clone).clone();
        this.digitEvents = this.createDigitEvents();
        this.physicalSpace = GameKeyEvent::createEvent(crate::java_into_object(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::canvas::GDGameInputProcessor::GDGameInputProcessor>(crate::java::lang::JavaSelf::java_self_address(&*this))), 0, ({ let java_field = jcall!(GDGameInputProcessor_SPACE.with(Clone::clone)).code.clone(); java_field }).clone());
        this.physicalControl = GameKeyEvent::createEvent(crate::java_into_object(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::canvas::GDGameInputProcessor::GDGameInputProcessor>(crate::java::lang::JavaSelf::java_self_address(&*this))), 0, ({ let java_field = jcall!(GDGameInputProcessor_CONTROL.with(Clone::clone)).code.clone(); java_field }).clone());
        this.gameKeyEventList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.removalGameKeyEventList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.keyEventList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.removalKeyEventList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.playerGameInput = PlayerInput::new(this.keyEventList.clone(), this.removalKeyEventList.clone(), this.gameKeyEventList.clone(), this.removalGameKeyEventList.clone(), 0).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::input::PlayerGameInput::PlayerGameInputDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::input::PlayerGameInput::PlayerGameInputDyn>>);
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
        unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
        this
    }
    

    pub fn enqueueBoundLetter(mut letter: i32, mut down: bool) -> bool {
        if letter < (('A') as i32) || letter > (('Z') as i32) || (unsafe { GDGameInputProcessor_boundLetters.clone() } & (1 << (letter - (('A') as i32)))) == 0 {
            return false;
        }
        return GDGameInputProcessor::enqueueLetter(letter.clone(), down.clone());
    }
    

    pub fn registerLetterInput(mut scene: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>) {
        { // synchronized (GDGameInputProcessor_LETTER_SCENES.with(Clone::clone))
            if !jcall!(GDGameInputProcessor_LETTER_SCENES.with(Clone::clone)).containsKey(scene.clone()) {
                jcall!(GDGameInputProcessor_LETTER_SCENES.with(Clone::clone)).put(scene.clone(), ConcurrentLinkedQueue::new());
            }
        }
    }
    

    pub fn enqueueLetter(mut letter: i32, mut down: bool) -> bool {
        let mut events: Option<Rc<RefCell<ConcurrentLinkedQueue<Option<i32>>>>> = unsafe { GDGameInputProcessor_activeLetters.clone() }.clone();
        if match (&events, &GDGameInputProcessor_NO_LETTERS.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } || letter < (('A') as i32) || letter > (('Z') as i32) {
            return false;
        }
        jcall!(events).offer((if down { letter.clone() } else { -letter }));
        return true;
    }
    

    // throws Exception
    pub fn processLetters(&mut self, mut globals: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut manager: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn>>>) {
        let mut events: Option<Rc<RefCell<ConcurrentLinkedQueue<Option<i32>>>>> = None;
        let mut polled: i32 = jcall!(({ let java_field = jcall!(globals).as_GDSceneGlobals_mut().instructions.clone(); java_field })).polledLetterMask();
        { // synchronized (GDGameInputProcessor_LETTER_SCENES.with(Clone::clone))
            if polled != 0 && !jcall!(GDGameInputProcessor_LETTER_SCENES.with(Clone::clone)).containsKey(globals.clone()) {
                GDGameInputProcessor::registerLetterInput(globals.clone());
            }
            if !jcall!(GDGameInputProcessor_LETTER_SCENES.with(Clone::clone)).containsKey(globals.clone()) {
                {
                    let mut key: i32 = (('a') as i32);
                    while key <= (('z') as i32) && key < (({ let java_field = jcall!(globals).as_GDSceneGlobals_mut().inputProcessorArray.clone(); java_field }).len() as i32) {
                    if crate::java::lang::JavaSelf::java_interface_cast::<dyn crate::org::allbinary::game::input::GDRGameInputProcessor::GDRGameInputProcessorDyn, _>(&(jcall!(globals).as_GDSceneGlobals_mut().inputProcessorArray[(key) as usize])).is_some() {
                        GDGameInputProcessor::registerLetterInput(globals.clone());
                        break;
                    }
                    key += 1;
                    }
                }
            }
            events = { let java_value = (jcall!(GDGameInputProcessor_LETTER_SCENES.with(Clone::clone)).getOrDefault(globals.clone(), GDGameInputProcessor_NO_LETTERS.with(Clone::clone).clone())).clone(); java_value };
        }
        if !match (&self.currentLetters, &events) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            for i in (0..(self.heldLetters.len() as i32)) {
                { let java_index = (i) as usize; self.heldLetters[java_index] = false; };
            }
            self.currentLetters = events.clone();
        }
        unsafe { *GDGameInputProcessor_activeLetters = events.clone() };
        if match (&events, &GDGameInputProcessor_NO_LETTERS.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            unsafe { *GDGameInputProcessor_boundLetters = 0 };
            return;
        }
        let mut edge: Option<i32> = jcall!(events).poll();
        if !crate::java::lang::JavaSelf::java_is_null(&(edge)) {
            let mut letter: i32 = (edge.clone()).abs();
            jcall!(({ let java_field = jcall!(globals).as_GDSceneGlobals_mut().instructions.clone(); java_field })).key(letter.clone(), (edge).unwrap() > 0);
            { let java_index = (letter - (('A') as i32)) as usize; self.heldLetters[java_index] = (edge).unwrap() > 0; };
        }
        let mut bindings: i32 = polled.clone();
        for i in (0..(self.heldLetters.len() as i32)) {
            let mut code: i32 = (('a') as i32) + i;
            if code >= (({ let java_field = jcall!(globals).as_GDSceneGlobals_mut().inputProcessorArray.clone(); java_field }).len() as i32) || !(crate::java::lang::JavaSelf::java_interface_cast::<dyn crate::org::allbinary::game::input::GDRGameInputProcessor::GDRGameInputProcessorDyn, _>(&(jcall!(globals).as_GDSceneGlobals_mut().inputProcessorArray[(code) as usize])).is_some()) {
                continue;
            }
            bindings |= 1 << i;
            let mut released: bool = !crate::java::lang::JavaSelf::java_is_null(&(edge)) && edge == -((('A') as i32) + i);
            if !self.heldLetters[(i) as usize] && !released {
                continue;
            }
            let mut key: Option<Rc<RefCell<GameKeyEvent>>> = GameKeyEvent::createEvent(crate::java::lang::JavaSelf::java_box_reference(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::canvas::GDGameInputProcessor::GDGameInputProcessor>(crate::java::lang::JavaSelf::java_self_address(&*self))), 0, code.clone());
            if released {
                jcall!(jcall!(globals).as_GDSceneGlobals_mut().inputProcessorArray[(code) as usize]).processReleasedEvent(manager.clone(), key.clone());
            } else {
                jcall!(jcall!(globals).as_GDSceneGlobals_mut().inputProcessorArray[(code) as usize]).processEvent(manager.clone(), key.clone());
            }
        }
        unsafe { *GDGameInputProcessor_boundLetters = bindings.clone() };
    }
    

    pub fn createDigitKeys() -> Vec<Option<Rc<RefCell<PhysicalKey>>>> {
        let mut keys: Vec<Option<Rc<RefCell<PhysicalKey>>>> = vec![None; (10) as usize];
        keys[(0) as usize] = { let java_value = (GDGameInputProcessor_RETURN.with(Clone::clone)).clone(); java_value }.clone();
        for digit in (1..(keys.len() as i32)) {
            keys[(digit) as usize] = PhysicalKey::new(crate::javax::microedition::lcdui::Canvas::Canvas_KEY_NUM0.with(Clone::clone) + digit);
        }
        return keys.clone();
    }
    

    pub fn createDigitEvents(&mut self) -> Vec<Option<Rc<RefCell<GameKeyEvent>>>> {
        let mut events: Vec<Option<Rc<RefCell<GameKeyEvent>>>> = vec![None; ((GDGameInputProcessor_DIGITS.with(Clone::clone).len() as i32)) as usize];
        for digit in (0..(events.len() as i32)) {
            events[(digit) as usize] = GameKeyEvent::createEvent(crate::java::lang::JavaSelf::java_box_reference(crate::java::lang::JavaSelf::java_self::<crate::org::allbinary::game::canvas::GDGameInputProcessor::GDGameInputProcessor>(crate::java::lang::JavaSelf::java_self_address(&*self))), 0, ({ let java_field = jcall!(GDGameInputProcessor_DIGITS.with(Clone::clone)[(digit) as usize]).code.clone(); java_field }).clone());
        }
        return events.clone();
    }
    

    pub fn enqueueDigit(mut digit: i32, mut down: bool) -> bool {
        return jcall!(GDGameInputProcessor_DIGITS.with(Clone::clone)[(digit) as usize]).enqueue(down.clone());
    }
    

    pub fn enqueueControl(mut down: bool) -> bool {
        return jcall!(GDGameInputProcessor_CONTROL.with(Clone::clone)).enqueue(down.clone());
    }
    

    pub fn enqueueSpace(mut down: bool) -> bool {
        return jcall!(GDGameInputProcessor_SPACE.with(Clone::clone)).enqueue(down.clone());
    }
    

    pub fn enqueueReturn(mut down: bool) -> bool {
        return jcall!(GDGameInputProcessor_RETURN.with(Clone::clone)).enqueue(down.clone());
    }
    

    // throws Exception
    pub fn process(&mut self, mut allbinaryLayerManager: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn>>>, mut specialAnimation: Option<Rc<RefCell<dyn crate::org::allbinary::animation::Animation::AnimationDyn>>>) {
        if match (&specialAnimation, &SpecialAnimation::getInstance()) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            return;
        }
        let mut globals: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>> = jcall!(((specialAnimation).clone().map(|reference| crate::java::lang::JavaSelf::java_self::<dyn crate::org::allbinary::game::canvas::GDSpecialAnimation::GDSpecialAnimationDyn>(reference.as_ref().as_ptr() as *mut () as usize).expect("ClassCastException: incompatible Java class")))).getGlobals();
        self.processLetters(globals.clone(), allbinaryLayerManager.clone());
        jcall!(GDGameInputProcessor_SPACE.with(Clone::clone)).process(globals.clone(), allbinaryLayerManager.clone(), self.physicalSpace.clone());
        jcall!(GDGameInputProcessor_CONTROL.with(Clone::clone)).process(globals.clone(), allbinaryLayerManager.clone(), self.physicalControl.clone());
        for digit in (0..(GDGameInputProcessor_DIGITS.with(Clone::clone).len() as i32)) {
            jcall!(GDGameInputProcessor_DIGITS.with(Clone::clone)[(digit) as usize]).process(globals.clone(), allbinaryLayerManager.clone(), self.digitEvents[(digit) as usize].clone());
        }
        let mut gameKeyEvent: Option<Rc<RefCell<GameKeyEvent>>> = None;
        let mut size: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(self.gameKeyEventList)) };
        for index in (0..size) {
            gameKeyEvent = { let java_value = ({ let java_object = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(self.gameKeyEventList), java_arguments.0) }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObjectDyn>>>>() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::<GameKeyEvent, _>(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::<Option<Rc<RefCell<GameKeyEvent>>>>().expect("ClassCastException").clone() }) }).clone(); java_value };
            { let java_receiver = ({ let java_field = jcall!(globals).as_GDSceneGlobals_mut().instructions.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = jcall!(gameKeyEvent).getKey(); java_argument }, true,); jcall!(java_receiver).key(java_arguments.0, java_arguments.1); };
            jcall!(jcall!(globals).as_GDSceneGlobals_mut().inputProcessorArray[(jcall!(gameKeyEvent).getKey()) as usize]).processEvent(allbinaryLayerManager.clone(), gameKeyEvent.clone());
        }
        let mut size2: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(self.removalGameKeyEventList)) };
        for index in (0..size2) {
            gameKeyEvent = { let java_value = ({ let java_object = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(self.removalGameKeyEventList), java_arguments.0) }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); if let Some(parent) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObjectDyn>>>>() { return parent.as_ref().map(|_| crate::java::lang::JavaSelf::java_interface_cast::<GameKeyEvent, _>(parent).expect("ClassCastException: incompatible Java class")); } boxed.downcast_ref::<Option<Rc<RefCell<GameKeyEvent>>>>().expect("ClassCastException").clone() }) }).clone(); java_value };
            { let java_receiver = ({ let java_field = jcall!(globals).as_GDSceneGlobals_mut().instructions.clone(); java_field }).clone(); let java_arguments = ({ let java_argument = jcall!(gameKeyEvent).getKey(); java_argument }, false,); jcall!(java_receiver).key(java_arguments.0, java_arguments.1); };
            jcall!(jcall!(globals).as_GDSceneGlobals_mut().inputProcessorArray[(jcall!(gameKeyEvent).getKey()) as usize]).processReleasedEvent(allbinaryLayerManager.clone(), gameKeyEvent.clone());
        }
        let mut keyAsInteger: Option<i32> = None;
        let mut size3: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(self.keyEventList)) };
        if size3 > 0 {
            keyAsInteger = { let java_value = ({ let java_object = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(self.keyEventList), java_arguments.0) }).clone(); java_object.as_ref().map(|object| { let object = object.borrow(); object.downcast_ref::<i32>().copied().or_else(|| object.downcast_ref::<Option<i32>>().copied().flatten()).expect("ClassCastException") }) }).clone(); java_value };
            jcall!(jcall!(globals).as_GDSceneGlobals_mut().anyKeyProcessorArray[(0) as usize]).process(allbinaryLayerManager.clone(), keyAsInteger.clone());
        }
        for index in (0..size3) {
            keyAsInteger = { let java_value = ({ let java_object = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(self.keyEventList), java_arguments.0) }).clone(); java_object.as_ref().map(|object| { let object = object.borrow(); object.downcast_ref::<i32>().copied().or_else(|| object.downcast_ref::<Option<i32>>().copied().flatten()).expect("ClassCastException") }) }).clone(); java_value };
            jcall!(jcall!(globals).as_GDSceneGlobals_mut().unmappedInputProcessorArray[(((keyAsInteger).unwrap() as i32)) as usize]).process(allbinaryLayerManager.clone(), keyAsInteger.clone());
        }
        let mut size4: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(self.removalKeyEventList)) };
        for index in (0..size4) {
            keyAsInteger = { let java_value = ({ let java_object = ({ let java_arguments = (index.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(self.removalKeyEventList), java_arguments.0) }).clone(); java_object.as_ref().map(|object| { let object = object.borrow(); object.downcast_ref::<i32>().copied().or_else(|| object.downcast_ref::<Option<i32>>().copied().flatten()).expect("ClassCastException") }) }).clone(); java_value };
            jcall!(jcall!(globals).as_GDSceneGlobals_mut().unmappedInputProcessorArray[(((keyAsInteger).unwrap() as i32)) as usize]).processReleased(allbinaryLayerManager.clone(), keyAsInteger.clone());
        }
        self.processInput(allbinaryLayerManager.clone());
    }
    

    // throws Exception
    pub fn processInput(&mut self, mut allbinaryLayerManager: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn>>>) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            { let java_arguments = (); crate::org::allbinary::game::input::GameInput::GameInputDyn::update(jcall!(self.playerGameInput)) };
        })) {
            Ok(_) => {}
            Err(e) => {
            let e: String = crate::java::lang::Exception::java_panic_message(&e);

            let mut commonStrings: Option<Rc<RefCell<CommonStrings>>> = CommonStrings::getInstance();
            jcall!(self.logUtil).putF(({ let java_field = jcall!(commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::<Self>())), ({ let java_field = jcall!(self.gameInputStrings).PROCESS_INPUT.clone(); java_field }).clone());
            }
        }
    }
    

    pub fn getPlayerGameInput(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::input::PlayerGameInput::PlayerGameInputDyn>>> {
        return self.playerGameInput.clone();
    }
    

    pub fn getGameKeyEventList(&mut self) -> Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> {
        return self.gameKeyEventList.clone();
    }
    

    // throws Exception
    pub fn processInputOnReference(mut sharedReceiver: Option<Rc<RefCell<GDGameInputProcessor>>>, mut allbinaryLayerManager: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn>>>) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            { let java_arguments = (); crate::org::allbinary::game::input::GameInput::GameInputDyn::update(jcall!(({ let java_field = jcall!(sharedReceiver).playerGameInput.clone(); java_field }))) };
        })) {
            Ok(_) => {}
            Err(e) => {
            let e: String = crate::java::lang::Exception::java_panic_message(&e);

            let mut commonStrings: Option<Rc<RefCell<CommonStrings>>> = CommonStrings::getInstance();
            jcall!(({ let java_field = jcall!(sharedReceiver).logUtil.clone(); java_field })).putF(({ let java_field = jcall!(commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java::lang::JavaSelf::java_box_reference(sharedReceiver.clone()), ({ let java_field = jcall!(({ let java_field = jcall!(sharedReceiver).gameInputStrings.clone(); java_field })).PROCESS_INPUT.clone(); java_field }).clone());
            }
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDGameInputProcessor ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            logUtil: None,
            gameInputStrings: None,
            heldLetters: Vec::new(),
            currentLetters: None,
            digitEvents: Vec::new(),
            physicalSpace: None,
            physicalControl: None,
            gameKeyEventList: None,
            removalGameKeyEventList: None,
            keyEventList: None,
            removalKeyEventList: None,
            playerGameInput: None,
        }
    }
}

// Deliver physical keys to the active scene, one edge per game tick.
pub struct PhysicalKey {
    pub code: i32,
    pub edges: Option<Rc<RefCell<ConcurrentLinkedQueue<Option<bool>>>>>,
    pub bound: bool,
    pub held: bool,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of PhysicalKey
impl crate::java::lang::JavaCycles::JavaTrace for PhysicalKey {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.edges, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.edges);
    }
}


impl PhysicalKey {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut code: i32) -> Self {
            let mut this = Self {
            code: 0,
            edges: None,
            bound: false,
            held: false,
            };
        this.edges = ConcurrentLinkedQueue::new();
            this.code = code.clone();
            this
        }

        pub fn new(mut code: i32) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(code))))
        }
        

        pub fn enqueue(&mut self, mut down: bool) -> bool {
            if !self.bound {
                return false;
            }
            jcall!(self.edges).offer(down.clone());
            return true;
        }
        

        // throws Exception
        pub fn process(&mut self, mut globals: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDSceneGlobals::GDSceneGlobalsDyn>>>, mut manager: Option<Rc<RefCell<dyn crate::org::allbinary::layer::AllBinaryLayerManager::AllBinaryLayerManagerDyn>>>, mut key: Option<Rc<RefCell<GameKeyEvent>>>) {
            let mut hasHandler: bool = crate::java::lang::JavaSelf::java_interface_cast::<dyn crate::org::allbinary::game::input::GDRGameInputProcessor::GDRGameInputProcessorDyn, _>(&(jcall!(globals).as_GDSceneGlobals_mut().inputProcessorArray[(self.code) as usize])).is_some();
            if !hasHandler && !jcall!(({ let java_field = jcall!(globals).as_GDSceneGlobals_mut().instructions.clone(); java_field })).pollsPhysicalKey(self.code.clone()) {
                if self.bound {
                    self.bound = false;
                    jcall!(self.edges).clear();
                }
                self.held = false;
                return;
            }
            self.bound = true;
            let mut edge: Option<bool> = jcall!(self.edges).poll();
            if !crate::java::lang::JavaSelf::java_is_null(&(edge)) {
                self.held = edge.clone();
                jcall!(({ let java_field = jcall!(globals).as_GDSceneGlobals_mut().instructions.clone(); java_field })).key(self.code.clone(), self.held.clone());
                if !self.held && hasHandler {
                    jcall!(jcall!(globals).as_GDSceneGlobals_mut().inputProcessorArray[(self.code) as usize]).processReleasedEvent(manager.clone(), key.clone());
                }
            }
            if self.held && hasHandler {
                jcall!(jcall!(globals).as_GDSceneGlobals_mut().inputProcessorArray[(self.code) as usize]).processEvent(manager.clone(), key.clone());
            }
        }
}

