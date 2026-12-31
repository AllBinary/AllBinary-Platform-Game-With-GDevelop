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
use crate::java::util::HashMap::HashMap;
use crate::java::util::HashSet::HashSet;
use crate::javax::microedition::media::Control::Control;
use crate::javax::microedition::media::control::RateControl::RateControl;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::javax::microedition::media::Player::Player;
use crate::org::allbinary::media::audio::CompositeSound::CompositeSound;
use crate::org::allbinary::media::audio::NoPlayer::NoPlayer;
use crate::org::allbinary::media::audio::Sound::Sound;
use crate::org::allbinary::media::audio::PlayerComposite::PlayerComposite;
use crate::org::allbinary::game::identification::GroupFactory::GroupFactory;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
use crate::java::lang::Exception::*;
use super::GDExtensionSound::GDExtensionSound;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDGlobals {
    pub extensionNodes: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub implicitStructureStrings: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub selectedLeaderboardIndex: i32,
    pub highScoresTitle: String,
    pub highScoresNameArray: Vec<String>,
    pub highScoresLongArray: Vec<i64>,
    pub masterVolume: f64,
    pub listenerX: f64,
    pub listenerY: f64,
    pub listenerZ: f64,
    pub pendingSoundPositions: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub songShare: i32,
    pub soundShare: i32,
    pub songVolumes: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub soundChannels: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub musicChannels: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub loadedSounds: Option<Rc<RefCell<HashSet<crate::JavaObject>>>>,
    pub extensionSounds: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub extraChannels: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
    pub nullUtil: Option<Rc<RefCell<NullUtil>>>,
    pub arrayUtil: Option<Rc<RefCell<ArrayUtil>>>,
    pub groupFactory: Option<Rc<RefCell<GroupFactory>>>,
    pub commonStrings: Option<Rc<RefCell<CommonStrings>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDGlobals
impl crate::java::lang::JavaCycles::JavaTrace for GDGlobals {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.extensionNodes, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.implicitStructureStrings, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.pendingSoundPositions, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.songVolumes, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.soundChannels, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.musicChannels, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.loadedSounds, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.extensionSounds, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.extraChannels, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.nullUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.arrayUtil, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.groupFactory, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.commonStrings, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.extensionNodes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.implicitStructureStrings);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.pendingSoundPositions);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.songVolumes);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.soundChannels);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.musicChannels);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.loadedSounds);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.extensionSounds);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.extraChannels);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.nullUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.arrayUtil);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.groupFactory);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.commonStrings);
    }
}


impl GDGlobals {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            extensionNodes: None,
            implicitStructureStrings: None,
            selectedLeaderboardIndex: 0,
            highScoresTitle: String::new(),
            highScoresNameArray: Vec::new(),
            highScoresLongArray: Vec::new(),
            masterVolume: 0.0,
            listenerX: 0.0,
            listenerY: 0.0,
            listenerZ: 0.0,
            pendingSoundPositions: None,
            songShare: 0,
            soundShare: 0,
            songVolumes: None,
            soundChannels: None,
            musicChannels: None,
            loadedSounds: None,
            extensionSounds: None,
            extraChannels: None,
            nullUtil: None,
            arrayUtil: None,
            groupFactory: None,
            commonStrings: None,
        };
        this.extensionNodes = HashMap::new();
        this.implicitStructureStrings = HashMap::new();
        this.highScoresTitle = String::from("");
        this.highScoresNameArray = vec![String::new(); (0) as usize];
        this.highScoresLongArray = vec![0_i64; (0) as usize];
        this.masterVolume = 100.0;
        this.pendingSoundPositions = HashMap::new();
        this.songShare = 100;
        this.soundShare = 100;
        this.songVolumes = HashMap::new();
        this.soundChannels = HashMap::new();
        this.musicChannels = HashMap::new();
        this.loadedSounds = HashSet::new();
        this.extensionSounds = HashMap::new();
        this.extraChannels = HashMap::new();
        this.nullUtil = NullUtil::getInstance();
        this.arrayUtil = ArrayUtil::getInstance();
        this.groupFactory = GroupFactory::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
    

    pub fn registerExtensionNode(&mut self, mut name: String, mut node: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>) {
        if !crate::java::lang::JavaSelf::java_is_null(&(node)) {
            jcall!(self.extensionNodes).put(crate::java_into_object(name.clone()), crate::java::lang::JavaSelf::java_box_reference(node.clone()));
        }
    }
    

    // throws Exception
    pub fn extensionNode(&mut self, mut name: String, mut registry: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>> {
        if jcall!(self.extensionNodes).containsKey(crate::java_into_object(name.clone())) {
            return crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>>(jcall!(self.extensionNodes).get(crate::java_into_object(name.clone())));
        }
        return ({ let java_field: crate::JavaObject = panic!("{:?}", String::from("NoSuchFieldException: Java reflection (Class.getField) is not available in the Rust conversion")); java_field }).clone();
    }
    

    pub fn positionSound(&mut self, mut index: i32, mut x: f64, mut y: f64, mut z: f64) {
        let mut sound: Option<Rc<RefCell<Channel>>> = { let java_object = (jcall!(self.soundChannels).get(crate::java_into_object(index.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Channel>>>>().cloned().expect("ClassCastException")) };
        if crate::java::lang::JavaSelf::java_is_null(&(sound)) {
            jcall!(self.pendingSoundPositions).put(crate::java_into_object(index.clone()), crate::java_into_object(vec![x.clone(), y.clone(), z.clone()]));
            return;
        }
        jcall!(sound).spatial = true;
        jcall!(sound).x = x.clone();
        jcall!(sound).y = y.clone();
        jcall!(sound).z = z.clone();
        { let java_receiver = sound.clone(); let java_arguments = (({ let java_field = jcall!(sound).volume.clone(); java_field }).clone(),); jcall!(java_receiver).setVolume(java_arguments.0); };
    }
    

    pub fn moveListener(&mut self, mut x: f64, mut y: f64, mut z: f64) {
        if self.listenerX == x && self.listenerY == y && self.listenerZ == z {
            return;
        }
        self.listenerX = x.clone();
        self.listenerY = y.clone();
        self.listenerZ = z.clone();
        {
            let java_iterable = (jcall!(self.soundChannels).values()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut sound: Option<Rc<RefCell<Channel>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            if ({ let java_field = jcall!(sound).spatial.clone(); java_field }) {
                { let java_receiver = sound.clone(); let java_arguments = (({ let java_field = jcall!(sound).volume.clone(); java_field }).clone(),); jcall!(java_receiver).setVolume(java_arguments.0); };
            }
            }
        }
    }
    

    pub fn masterVolume(&mut self) -> f64 {
        return self.masterVolume.clone();
    }
    

    pub fn setPlaybackVolume(&mut self, mut player: Option<Rc<RefCell<PlayerComposite>>>, mut requested: i32) {
        let mut share: i32 = (if jcall!(self.songVolumes).containsKey(crate::java::lang::JavaSelf::java_box_reference(player.clone())) { self.songShare.clone() } else { self.soundShare.clone() });
        let mut level: i32 = ((((((requested) as f64) * self.masterVolume / 100.0 * ((share) as f64) / 100.0) as f64).round() as i64) as i32);
        jcall!(player).setVolume(level.clone(), level.clone());
    }
    

    pub fn setSongVolume(&mut self, mut player: Option<Rc<RefCell<PlayerComposite>>>, mut requested: i32) {
        jcall!(self.songVolumes).put(crate::java::lang::JavaSelf::java_box_reference(player.clone()), crate::java_into_object(requested.clone()));
        { let java_arguments = (player.clone(), requested.clone(),); crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn::setPlaybackVolume(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
    }
    

    pub fn songLevel(&mut self, mut requested: i32) -> i32 {
        return requested * self.songShare / 100;
    }
    

    pub fn setVolumeShares(&mut self, mut songShare: i32, mut soundShare: i32) {
        if self.songShare == songShare && self.soundShare == soundShare {
            return;
        }
        self.songShare = songShare.clone();
        self.soundShare = soundShare.clone();
        {
            let java_iterable = (jcall!(self.songVolumes).keySet()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut player: Option<Rc<RefCell<PlayerComposite>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            { let java_arguments = (player.clone(), crate::java::lang::JavaSelf::java_for_each_value::<i32>(jcall!(self.songVolumes).get(crate::java::lang::JavaSelf::java_box_reference(player.clone()))),); crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn::setPlaybackVolume(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
            }
        }
        {
            let java_iterable = (jcall!(self.soundChannels).values()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut channel: Option<Rc<RefCell<Channel>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            { let java_receiver = channel.clone(); let java_arguments = (({ let java_field = jcall!(channel).volume.clone(); java_field }).clone(),); jcall!(java_receiver).setVolume(java_arguments.0); };
            }
        }
        {
            let java_iterable = (jcall!(self.musicChannels).values()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut channel: Option<Rc<RefCell<Channel>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            { let java_receiver = channel.clone(); let java_arguments = (({ let java_field = jcall!(channel).volume.clone(); java_field }).clone(),); jcall!(java_receiver).setVolume(java_arguments.0); };
            }
        }
    }
    

    pub fn setMasterVolume(&mut self, mut value: f64) {
        self.masterVolume = { let java_value = (((0) as f64).max((((100) as f64).min((value) as f64)) as f64)).clone(); java_value };
        {
            let java_iterable = (jcall!(self.soundChannels).values()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut channel: Option<Rc<RefCell<Channel>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            { let java_receiver = channel.clone(); let java_arguments = (({ let java_field = jcall!(channel).volume.clone(); java_field }).clone(),); jcall!(java_receiver).setVolume(java_arguments.0); };
            }
        }
        {
            let java_iterable = (jcall!(self.musicChannels).values()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut channel: Option<Rc<RefCell<Channel>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            { let java_receiver = channel.clone(); let java_arguments = (({ let java_field = jcall!(channel).volume.clone(); java_field }).clone(),); jcall!(java_receiver).setVolume(java_arguments.0); };
            }
        }
    }
    

    // throws Exception
    pub fn playExtensionSound(&mut self, mut name: String) {
        self.playExtensionSound2(name.clone(), 100);
    }
    

    // throws Exception
    // Java overloaded method: Rust needs a different name
    pub fn playExtensionSound2(&mut self, mut name: String, mut volume: i32) {
        if ({ let java_value = ({ let java_value = ({ let java_value = !name.ends_with(&String::from(".wav")); java_value }) || name.contains(&String::from("/")); java_value }) || name.contains(&String::from("\\")); java_value }) || name.contains(&String::from("..")) {
            panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (String::from("Expected a packaged WAV resource"))));
        }
        if !jcall!(self.extensionSounds).containsKey(crate::java_into_object(name.clone())) {
            jcall!(self.extensionSounds).put(crate::java_into_object(name.clone()), crate::java::lang::JavaSelf::java_box_reference(GDExtensionSound::new(name.clone())));
        }
        let mut player: Option<Rc<RefCell<PlayerComposite>>> = { let java_arguments = (crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::media::audio::Sound::SoundDyn>>>>(jcall!(self.extensionSounds).get(crate::java_into_object(name.clone()))),); crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn::prepareAudio(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
        { let java_arguments = (player.clone(), volume.clone(),); crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn::setPlaybackVolume(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1) };
        jcall!(player).start();
    }
    

    // throws Exception
    pub fn prepareAudio(&mut self, mut sound: Option<Rc<RefCell<dyn crate::org::allbinary::media::audio::Sound::SoundDyn>>>) -> Option<Rc<RefCell<PlayerComposite>>> {
        jcall!(self.loadedSounds).add(crate::java::lang::JavaSelf::java_box_reference(sound.clone()));
        if match (&{ let java_arguments = (); crate::org::allbinary::media::audio::SoundInterface::SoundInterface::getPlayerP(jcall!(sound)) }, &crate::org::allbinary::media::audio::NoPlayer::NoPlayer_NO_PLAYER.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            { let java_arguments = (); crate::org::allbinary::media::audio::SoundInterface::SoundInterface::init(jcall!(sound)) };
        }
        return ({ let java_arguments = (); crate::org::allbinary::media::audio::SoundInterface::SoundInterface::getPlayerP(jcall!(sound)) }).clone().map(|reference| { assert!({ #[cfg(allbinary_desktop)] let java_borrowed = unsafe { &*reference.as_ptr() }; #[cfg(not(allbinary_desktop))] let java_borrowed = reference.borrow(); let java_any: &dyn std::any::Any = &*java_borrowed; java_any.is::<PlayerComposite>() }, "ClassCastException: not a PlayerComposite"); unsafe { Rc::from_raw(Rc::into_raw(reference) as *const RefCell<PlayerComposite>) } });
    }
    

    // throws Exception
    pub fn includeLoadedAudio(&mut self, mut sounds: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>) {
        for i in (0..{ let java_bound = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(sounds)) }; java_bound }) {
            { let java_receiver = self.loadedSounds.clone(); let java_arguments = (crate::java_into_object({ let erased = ({ let java_arguments = (i.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(sounds), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::<Option<Rc<RefCell<dyn crate::org::allbinary::media::audio::Sound::SoundDyn>>>>() { return view.clone(); } boxed.downcast_ref::<Option<Rc<RefCell<crate::org::allbinary::media::audio::Sound::Sound>>>>().expect("ClassCastException").clone().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::media::audio::Sound::SoundDyn>>) }) }),); jcall!(java_receiver).add(java_arguments.0); };
        }
    }
    

    // throws Exception
    pub fn unloadAllAudio(&mut self, mut channels: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>>) {
        {
            let java_iterable = (HashSet::new1(self.loadedSounds.clone())).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut sound: Option<Rc<RefCell<dyn crate::org::allbinary::media::audio::Sound::SoundDyn>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            { let java_arguments = (sound.clone(),); crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn::unloadAudio(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0) };
            }
        }
        jcall!(self.musicChannels).clear();
        jcall!(self.pendingSoundPositions).clear();
        jcall!(self.soundChannels).clear();
        jcall!(self.extraChannels).clear();
        for mut list in (channels).clone() {
            if !crate::java::lang::JavaSelf::java_is_null(&(list)) {
                { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::clear(jcall!(list)) };
            }
        }
    }
    

    pub fn removeChannels(mut channels: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>, mut player: Option<Rc<RefCell<dyn Player>>>) {
        let mut matching: Option<Rc<RefCell<HashSet<crate::JavaObject>>>> = HashSet::new();
        {
            let java_iterable = (jcall!(channels).keySet()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut index: Option<i32> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            if match (&({ let java_field = jcall!(jcall!(channels).get(crate::java_into_object((index.clone()).expect("NullPointerException")))).player.clone(); java_field }), &player) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
                jcall!(matching).add(crate::java_into_object((index.clone()).expect("NullPointerException")));
            }
            }
        }
        {
            let java_iterable = (matching).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut index: Option<i32> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            jcall!(channels).remove(crate::java_into_object((index.clone()).expect("NullPointerException")));
            }
        }
    }
    

    // throws Exception
    pub fn unloadAudio(&mut self, mut sound: Option<Rc<RefCell<dyn crate::org::allbinary::media::audio::Sound::SoundDyn>>>) {
        jcall!(self.loadedSounds).remove(crate::java::lang::JavaSelf::java_box_reference(sound.clone()));
        if match (&{ let java_arguments = (); crate::org::allbinary::media::audio::SoundInterface::SoundInterface::getPlayerP(jcall!(sound)) }, &crate::org::allbinary::media::audio::NoPlayer::NoPlayer_NO_PLAYER.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            return;
        }
        let mut player: Option<Rc<RefCell<dyn Player>>> = { let java_arguments = (); crate::org::allbinary::media::audio::SoundInterface::SoundInterface::getPlayerP(jcall!(sound)) };
        GDGlobals::removeChannels(self.soundChannels.clone(), player.clone());
        GDGlobals::removeChannels(self.musicChannels.clone(), player.clone());
        jcall!(self.songVolumes).remove(crate::java::lang::JavaSelf::java_box_reference(player.clone()));
        jcall!(player).stop();
        jcall!(player).deallocate();
        jcall!(player).close();
        jcall!(sound).setPlayerP(crate::org::allbinary::media::audio::NoPlayer::NoPlayer_NO_PLAYER.with(Clone::clone).clone().map(|reference| reference as Rc<RefCell<dyn Player>>));
    }
    

    pub fn musicPaused(&mut self, mut index: i32) -> bool {
        let mut music: Option<Rc<RefCell<Channel>>> = { let java_object = (jcall!(self.musicChannels).get(crate::java_into_object(index.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Channel>>>>().cloned().expect("ClassCastException")) };
        return !crate::java::lang::JavaSelf::java_is_null(&(music)) && ({ let java_field = jcall!(music).paused.clone(); java_field });
    }
    

    pub fn musicPlaying(&mut self, mut index: i32) -> bool {
        let mut music: Option<Rc<RefCell<Channel>>> = { let java_object = (jcall!(self.musicChannels).get(crate::java_into_object(index.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Channel>>>>().cloned().expect("ClassCastException")) };
        return !crate::java::lang::JavaSelf::java_is_null(&(music)) && !({ let java_field = jcall!(music).paused.clone(); java_field }) && jcall!(({ let java_field = jcall!(music).player.clone(); java_field })).getState() == crate::javax::microedition::media::Player::Player_STARTED.with(Clone::clone);
    }
    

    pub fn soundPaused(&mut self, mut index: i32) -> bool {
        let mut channel: Option<Rc<RefCell<Channel>>> = { let java_object = (jcall!(self.soundChannels).get(crate::java_into_object(index.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Channel>>>>().cloned().expect("ClassCastException")) };
        return !crate::java::lang::JavaSelf::java_is_null(&(channel)) && ({ let java_field = jcall!(channel).paused.clone(); java_field });
    }
    

    pub fn soundStopped(&mut self, mut index: i32) -> bool {
        let mut channel: Option<Rc<RefCell<Channel>>> = { let java_object = (jcall!(self.soundChannels).get(crate::java_into_object(index.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Channel>>>>().cloned().expect("ClassCastException")) };
        if crate::java::lang::JavaSelf::java_is_null(&(channel)) {
            return true;
        }
        if ({ let java_field = jcall!(channel).paused.clone(); java_field }) {
            return false;
        }
        let mut state: i32 = jcall!(({ let java_field = jcall!(channel).player.clone(); java_field })).getState();
        return state == crate::javax::microedition::media::Player::Player_PREFETCHED.with(Clone::clone) || state == crate::javax::microedition::media::Player::Player_CLOSED.with(Clone::clone);
    }
    

    pub fn channelIndex(&mut self, mut expression: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>, mut argument: String) -> i32 {
        let mut objects: Vec<Option<Rc<RefCell<Box<dyn std::any::Any>>>>> = vec![crate::java_into_object(String::from("")), crate::java_into_object(argument.clone())];
        jcall!(expression).processExtensionParams(objects.clone(), vec![0; (2) as usize], vec![0_i64; (2) as usize], vec![0.0_f32; (2) as usize]);
        return crate::java::lang::Number::java_number_int(&(((jcall!(expression).getReturnValue()).clone() /* as Number */)));
    }
    

    pub fn channelList(&mut self, mut channels: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>>, mut index: i32) -> Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> {
        if index >= 0 && index < (channels.len() as i32) {
            return channels[(index) as usize].clone();
        }
        if index < 0 {
            panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (format!("{}{}", String::from("Negative channel "), index))));
        }
        if !jcall!(self.extraChannels).containsKey(crate::java_into_object(index.clone())) {
            jcall!(self.extraChannels).put(crate::java_into_object(index.clone()), crate::java::lang::JavaSelf::java_box_reference(BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayListD::BasicArrayListDDyn>>)));
        }
        return crate::java::lang::JavaSelf::java_for_each_value::<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>>(jcall!(self.extraChannels).get(crate::java_into_object(index.clone())));
    }
    

    // throws Exception
    pub fn stopSoundChannel(&mut self, mut index: i32) {
        let mut channel: Option<Rc<RefCell<Channel>>> = { let java_object = (jcall!(self.soundChannels).remove(crate::java_into_object(index.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Channel>>>>().cloned().expect("ClassCastException")) };
        if !crate::java::lang::JavaSelf::java_is_null(&(channel)) {
            jcall!(({ let java_field = jcall!(channel).player.clone(); java_field })).stop();
        }
    }
    

    // throws Exception
    pub fn stopMusicChannel(&mut self, mut index: i32) {
        let mut channel: Option<Rc<RefCell<Channel>>> = { let java_object = (jcall!(self.musicChannels).remove(crate::java_into_object(index.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Channel>>>>().cloned().expect("ClassCastException")) };
        if !crate::java::lang::JavaSelf::java_is_null(&(channel)) {
            jcall!(({ let java_field = jcall!(channel).player.clone(); java_field })).stop();
        }
    }
    

    pub fn pitch(mut channel: Option<Rc<RefCell<Channel>>>) -> f64 {
        if crate::java::lang::JavaSelf::java_is_null(&(channel)) {
            return 1.0;
        }
        let mut control: Option<Rc<RefCell<dyn Control>>> = jcall!(({ let java_field = jcall!(channel).player.clone(); java_field })).getControl(String::from("RateControl"));
        if crate::java::lang::JavaSelf::java_interface_cast::<dyn crate::javax::microedition::media::control::RateControl::RateControl, _>(&(control)).is_some() {
            return ((jcall!(({ let source = (control).clone(); source.as_ref().map(|reference| crate::java::lang::JavaSelf::java_interface_cast::<dyn RateControl, _>(&source).expect("ClassCastException: incompatible Java interface")) })).getRate()) as f64) / 100000.0;
        }
        return 1.0;
    }
    

    pub fn applyPitch(mut player: Option<Rc<RefCell<PlayerComposite>>>, mut pitch: f64) {
        let mut control: Option<Rc<RefCell<dyn Control>>> = jcall!(player).getControl(String::from("RateControl"));
        if crate::java::lang::JavaSelf::java_interface_cast::<dyn crate::javax::microedition::media::control::RateControl::RateControl, _>(&(control)).is_some() {
            jcall!(({ let source = (control).clone(); source.as_ref().map(|reference| crate::java::lang::JavaSelf::java_interface_cast::<dyn RateControl, _>(&source).expect("ClassCastException: incompatible Java interface")) })).setRate(((((((0.5) as f64).max((((4) as f64).min((pitch) as f64)) as f64) * 100000.0) as f64).round() as i64) as i32));
        }
    }
    

    pub fn trackSound(&mut self, mut index: i32, mut player: Option<Rc<RefCell<PlayerComposite>>>, mut volume: i32) {
        jcall!(self.soundChannels).put(crate::java_into_object(index.clone()), crate::java::lang::JavaSelf::java_box_reference(Channel::new(self as *const Self as *mut Self, None, player.clone(), volume.clone())));
        let mut pending: Vec<f64> = jcall!(self.pendingSoundPositions).remove(crate::java_into_object(index.clone()));
        if !pending.is_empty() {
            { let java_arguments = (index.clone(), pending[(0) as usize].clone(), pending[(1) as usize].clone(), pending[(2) as usize].clone(),); crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn::positionSound(crate::java::lang::JavaSelf::java_self_dyn::<dyn crate::org::allbinary::game::canvas::GDGlobals::GDGlobalsDyn>(crate::java::lang::JavaSelf::java_self_address(&*self), self), java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) };
        }
    }
    

    pub fn trackMusic(&mut self, mut index: i32, mut player: Option<Rc<RefCell<PlayerComposite>>>, mut volume: i32) {
        jcall!(self.songVolumes).put(crate::java::lang::JavaSelf::java_box_reference(player.clone()), crate::java_into_object(volume.clone()));
        jcall!(self.musicChannels).put(crate::java_into_object(index.clone()), crate::java::lang::JavaSelf::java_box_reference(Channel::new(self as *const Self as *mut Self, None, player.clone(), volume.clone())));
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            extensionNodes: None,
            implicitStructureStrings: None,
            selectedLeaderboardIndex: 0,
            highScoresTitle: String::new(),
            highScoresNameArray: Vec::new(),
            highScoresLongArray: Vec::new(),
            masterVolume: 0.0,
            listenerX: 0.0,
            listenerY: 0.0,
            listenerZ: 0.0,
            pendingSoundPositions: None,
            songShare: 0,
            soundShare: 0,
            songVolumes: None,
            soundChannels: None,
            musicChannels: None,
            loadedSounds: None,
            extensionSounds: None,
            extraChannels: None,
            nullUtil: None,
            arrayUtil: None,
            groupFactory: None,
            commonStrings: None,
        }
    }
}
pub trait GDGlobalsDyn: std::any::Any {
    fn as_GDGlobals(&self) -> &GDGlobals;
    fn as_GDGlobals_mut(&mut self) -> &mut GDGlobals;
    fn registerExtensionNode(&mut self, mut name: String, mut node: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>) { GDGlobals::registerExtensionNode(self.as_GDGlobals_mut(), name, node) }
    fn extensionNode(&mut self, mut name: String, mut registry: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) -> Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>> { GDGlobals::extensionNode(self.as_GDGlobals_mut(), name, registry) }
    fn positionSound(&mut self, mut index: i32, mut x: f64, mut y: f64, mut z: f64) { GDGlobals::positionSound(self.as_GDGlobals_mut(), index, x, y, z) }
    fn moveListener(&mut self, mut x: f64, mut y: f64, mut z: f64) { GDGlobals::moveListener(self.as_GDGlobals_mut(), x, y, z) }
    fn masterVolume(&mut self) -> f64 { GDGlobals::masterVolume(self.as_GDGlobals_mut()) }
    fn setPlaybackVolume(&mut self, mut player: Option<Rc<RefCell<PlayerComposite>>>, mut requested: i32) { GDGlobals::setPlaybackVolume(self.as_GDGlobals_mut(), player, requested) }
    fn setSongVolume(&mut self, mut player: Option<Rc<RefCell<PlayerComposite>>>, mut requested: i32) { GDGlobals::setSongVolume(self.as_GDGlobals_mut(), player, requested) }
    fn songLevel(&mut self, mut requested: i32) -> i32 { GDGlobals::songLevel(self.as_GDGlobals_mut(), requested) }
    fn setVolumeShares(&mut self, mut songShare: i32, mut soundShare: i32) { GDGlobals::setVolumeShares(self.as_GDGlobals_mut(), songShare, soundShare) }
    fn setMasterVolume(&mut self, mut value: f64) { GDGlobals::setMasterVolume(self.as_GDGlobals_mut(), value) }
    fn playExtensionSound(&mut self, mut name: String) { GDGlobals::playExtensionSound(self.as_GDGlobals_mut(), name) }
    fn playExtensionSound2(&mut self, mut name: String, mut volume: i32) { GDGlobals::playExtensionSound2(self.as_GDGlobals_mut(), name, volume) }
    fn prepareAudio(&mut self, mut sound: Option<Rc<RefCell<dyn crate::org::allbinary::media::audio::Sound::SoundDyn>>>) -> Option<Rc<RefCell<PlayerComposite>>> { GDGlobals::prepareAudio(self.as_GDGlobals_mut(), sound) }
    fn includeLoadedAudio(&mut self, mut sounds: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>) { GDGlobals::includeLoadedAudio(self.as_GDGlobals_mut(), sounds) }
    fn unloadAllAudio(&mut self, mut channels: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>>) { GDGlobals::unloadAllAudio(self.as_GDGlobals_mut(), channels) }
    fn unloadAudio(&mut self, mut sound: Option<Rc<RefCell<dyn crate::org::allbinary::media::audio::Sound::SoundDyn>>>) { GDGlobals::unloadAudio(self.as_GDGlobals_mut(), sound) }
    fn musicPaused(&mut self, mut index: i32) -> bool { GDGlobals::musicPaused(self.as_GDGlobals_mut(), index) }
    fn musicPlaying(&mut self, mut index: i32) -> bool { GDGlobals::musicPlaying(self.as_GDGlobals_mut(), index) }
    fn soundPaused(&mut self, mut index: i32) -> bool { GDGlobals::soundPaused(self.as_GDGlobals_mut(), index) }
    fn soundStopped(&mut self, mut index: i32) -> bool { GDGlobals::soundStopped(self.as_GDGlobals_mut(), index) }
    fn channelIndex(&mut self, mut expression: Option<Rc<RefCell<dyn crate::org::allbinary::game::layout::GDNode::GDNodeDyn>>>, mut argument: String) -> i32 { GDGlobals::channelIndex(self.as_GDGlobals_mut(), expression, argument) }
    fn channelList(&mut self, mut channels: Vec<Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>>, mut index: i32) -> Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>> { GDGlobals::channelList(self.as_GDGlobals_mut(), channels, index) }
    fn stopSoundChannel(&mut self, mut index: i32) { GDGlobals::stopSoundChannel(self.as_GDGlobals_mut(), index) }
    fn stopMusicChannel(&mut self, mut index: i32) { GDGlobals::stopMusicChannel(self.as_GDGlobals_mut(), index) }
    fn trackSound(&mut self, mut index: i32, mut player: Option<Rc<RefCell<PlayerComposite>>>, mut volume: i32) { GDGlobals::trackSound(self.as_GDGlobals_mut(), index, player, volume) }
    fn trackMusic(&mut self, mut index: i32, mut player: Option<Rc<RefCell<PlayerComposite>>>, mut volume: i32) { GDGlobals::trackMusic(self.as_GDGlobals_mut(), index, player, volume) }
}
impl GDGlobalsDyn for GDGlobals {
    fn as_GDGlobals(&self) -> &GDGlobals { self }
    fn as_GDGlobals_mut(&mut self) -> &mut GDGlobals { self }
}


// Sound and music channels have separate identifiers and persist across scenes.
pub struct Channel {
    pub player: Option<Rc<RefCell<PlayerComposite>>>,
    pub volume: i32,
    pub volumeFraction: f64,
    pub paused: bool,
    pub spatial: bool,
    pub x: f64,
    pub y: f64,
    pub z: f64,
    pub jouter: *mut GDGlobals,
    pub jouter_rc: Option<Rc<RefCell<dyn GDGlobalsDyn>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Channel
impl crate::java::lang::JavaCycles::JavaTrace for Channel {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.player, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.jouter_rc, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.player);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.jouter_rc);
    }
}


impl Channel {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn setVolume(&mut self, mut volume: i32) {
            self.volume = volume.clone();
            if !self.spatial {
                { let java_arguments = (self.player.clone(), volume.clone(),); (unsafe { &mut *self.jouter }).setPlaybackVolume(java_arguments.0, java_arguments.1) };
                return;
            }
            let mut dx: f64 = self.x - (unsafe { &mut *self.jouter }).listenerX;
            let mut dy: f64 = self.y - (unsafe { &mut *self.jouter }).listenerY;
            let mut dz: f64 = self.z - (unsafe { &mut *self.jouter }).listenerZ;
            let mut distance: f64 = ((dx * dx + dy * dy + dz * dz) as f64).sqrt();
            let mut horizontal: f64 = ((dx) as f64).hypot((dz) as f64);
            let mut pan: f64 = (if horizontal == 0.0 { ((0) as f64) } else { dx / horizontal });
            let mut level: f64 = volume * (unsafe { &mut *self.jouter }).masterVolume * (unsafe { &mut *self.jouter }).soundShare / (10000.0 * ((1) as f64).max((distance) as f64));
            let mut angle: f64 = (pan + 1.0) * std::f64::consts::PI / 4.0;
            { let java_receiver = self.player.clone(); let java_arguments = ({ let java_argument = ((((level * ((angle.clone()) as f64).cos()) as f64).round() as i64) as i32); java_argument }, ((((level * ((angle.clone()) as f64).sin()) as f64).round() as i64) as i32),); jcall!(java_receiver).setVolume(java_arguments.0, java_arguments.1); };
        }
        

        pub fn new_struct(jouter: *mut GDGlobals, jouter_rc: Option<Rc<RefCell<dyn GDGlobalsDyn>>>, mut player: Option<Rc<RefCell<PlayerComposite>>>, mut volume: i32) -> Self {
            let mut this = Self {
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            player: None,
            volume: 0,
            volumeFraction: 0.0,
            paused: false,
            spatial: false,
            x: 0.0,
            y: 0.0,
            z: 0.0,
            };
            this.player = player.clone();
            this.volume = volume.clone();
            this
        }

        pub fn new(jouter: *mut GDGlobals, jouter_rc: Option<Rc<RefCell<dyn GDGlobalsDyn>>>, mut player: Option<Rc<RefCell<PlayerComposite>>>, mut volume: i32) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), player, volume))))
        }
}

