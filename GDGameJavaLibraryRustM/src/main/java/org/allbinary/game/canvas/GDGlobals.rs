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
// use crate::javax::microedition::media::Control::Control;
// use crate::javax::microedition::media::control::RateControl::RateControl;
use crate::org::allbinary::game::layout::GDNode::GDNode;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
// use crate::javax::microedition::media::Player::Player;
use crate::org::allbinary::media::audio::CompositeSound::CompositeSound;
use crate::org::allbinary::media::audio::NoPlayer::NoPlayer;
use crate::org::allbinary::media::audio::Sound::Sound;
use crate::org::allbinary::media::audio::PlayerComposite::PlayerComposite;
use crate::org::allbinary::game::identification::GroupFactory::GroupFactory;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::util::ArrayUtil::ArrayUtil;
// use crate::java::util::function::Predicate::Predicate;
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
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn registerExtensionNode(&mut self, mut name: String, mut node: Option<Rc<RefCell<GDNode>>>) {
        if node.is_some() {
            jcall!(self.extensionNodes).put(crate::java_into_object(name.clone()), crate::java_into_object(node.clone()));
        }
    }
    

    // throws Exception
    pub fn extensionNode(&mut self, mut name: String, mut registry: Option<Rc<RefCell<Box<dyn std::any::Any>>>>) -> Option<Rc<RefCell<GDNode>>> {
        if jcall!(self.extensionNodes).containsKey(crate::java_into_object(name.clone())) {
            return jcall!(self.extensionNodes).get(crate::java_into_object(name.clone()));
        }
        return ({ let java_field: crate::JavaObject = panic!("{:?}", String::from("NoSuchFieldException: Java reflection (Class.getField) is not available in the Rust conversion")); java_field }).clone();
    }
    

    pub fn positionSound(&mut self, mut index: i32, mut x: f64, mut y: f64, mut z: f64) {
        let mut sound: Option<Rc<RefCell<Channel>>> = { let java_object = (jcall!(self.soundChannels).get(crate::java_into_object(index.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Channel>>>>().cloned().expect("ClassCastException")) };
        if sound.is_none() {
            jcall!(self.pendingSoundPositions).put(crate::java_into_object(index.clone()), crate::java_into_object(vec![x.clone(), y.clone(), z.clone()]));
            return;
        }
        jcall!(sound).spatial = true;
        jcall!(sound).x = x.clone();
        jcall!(sound).y = y.clone();
        jcall!(sound).z = z.clone();
        jcall!(sound).setVolume(({ let java_field = jcall!(sound).volume.clone(); java_field }).clone());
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
                jcall!(sound).setVolume(({ let java_field = jcall!(sound).volume.clone(); java_field }).clone());
            }
            }
        }
    }
    

    pub fn masterVolume(&mut self) -> f64 {
        return self.masterVolume.clone();
    }
    

    pub fn setPlaybackVolume(&mut self, mut player: Option<Rc<RefCell<PlayerComposite>>>, mut requested: i32) {
        let mut share: i32 = (if jcall!(self.songVolumes).containsKey(crate::java_into_object(player.clone())) { self.songShare.clone() } else { self.soundShare.clone() });
        let mut level: i32 = ((((((requested) as f64) * self.masterVolume / 100.0 * ((share) as f64) / 100.0) as f64).round() as i64) as i32);
        jcall!(player).setVolume(level.clone(), level.clone());
    }
    

    pub fn setSongVolume(&mut self, mut player: Option<Rc<RefCell<PlayerComposite>>>, mut requested: i32) {
        jcall!(self.songVolumes).put(crate::java_into_object(player.clone()), crate::java_into_object(requested.clone()));
        self.setPlaybackVolume(player.clone(), requested.clone());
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
            { let java_arguments = (player.clone(), jcall!(self.songVolumes).get(crate::java_into_object(player.clone())),); self.setPlaybackVolume(java_arguments.0, java_arguments.1) };
            }
        }
        {
            let java_iterable = (jcall!(self.soundChannels).values()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut channel: Option<Rc<RefCell<Channel>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            jcall!(channel).setVolume(({ let java_field = jcall!(channel).volume.clone(); java_field }).clone());
            }
        }
        {
            let java_iterable = (jcall!(self.musicChannels).values()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut channel: Option<Rc<RefCell<Channel>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            jcall!(channel).setVolume(({ let java_field = jcall!(channel).volume.clone(); java_field }).clone());
            }
        }
    }
    

    pub fn setMasterVolume(&mut self, mut value: f64) {
        self.masterVolume = { let java_value = ((0).max((100).min(value))).clone(); java_value };
        {
            let java_iterable = (jcall!(self.soundChannels).values()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut channel: Option<Rc<RefCell<Channel>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            jcall!(channel).setVolume(({ let java_field = jcall!(channel).volume.clone(); java_field }).clone());
            }
        }
        {
            let java_iterable = (jcall!(self.musicChannels).values()).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut channel: Option<Rc<RefCell<Channel>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            jcall!(channel).setVolume(({ let java_field = jcall!(channel).volume.clone(); java_field }).clone());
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
        if !name.ends_with(&String::from(".wav")) || name.contains(&String::from("/")) || name.contains(&String::from("\\")) || name.contains(&String::from("..")) {
            panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (String::from("Expected a packaged WAV resource"))));
        }
        if !jcall!(self.extensionSounds).containsKey(crate::java_into_object(name.clone())) {
            jcall!(self.extensionSounds).put(crate::java_into_object(name.clone()), crate::java_into_object(GDExtensionSound::new(name.clone())));
        }
        let mut player: Option<Rc<RefCell<PlayerComposite>>> = { let java_arguments = (jcall!(self.extensionSounds).get(crate::java_into_object(name.clone())),); self.prepareAudio(java_arguments.0) };
        self.setPlaybackVolume(player.clone(), volume.clone());
        jcall!(player).start();
    }
    

    // throws Exception
    pub fn prepareAudio(&mut self, mut sound: Option<Rc<RefCell<Sound>>>) -> Option<Rc<RefCell<PlayerComposite>>> {
        jcall!(self.loadedSounds).add(crate::java_into_object(sound.clone()));
        if match (&jcall!(sound).getPlayerP(), &unsafe { crate::org::allbinary::media::audio::NoPlayer::NoPlayer_NO_PLAYER.clone() }) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            jcall!(sound).init();
        }
        return (jcall!(sound).getPlayerP()).clone() /* as PlayerComposite */;
    }
    

    // throws Exception
    pub fn includeLoadedAudio(&mut self, mut sounds: Option<Rc<RefCell<BasicArrayList>>>) {
        for i in (0..{ let java_bound = jcall!(sounds).size(); java_bound }) {
            { let java_receiver = self.loadedSounds.clone(); let java_arguments = (crate::java_into_object((jcall!(sounds).get(i.clone())).clone() /* as Sound */),); jcall!(java_receiver).add(java_arguments.0); };
        }
    }
    

    // throws Exception
    pub fn unloadAllAudio(&mut self, mut channels: Vec<Option<Rc<RefCell<BasicArrayList>>>>) {
        {
            let java_iterable = (HashSet::new1(self.loadedSounds.clone())).clone();
            let java_iterator = jcall!(java_iterable).iterator();
            while jcall!(java_iterator).hasNext() {
                let mut sound: Option<Rc<RefCell<Sound>>> = crate::java::lang::JavaSelf::java_for_each_value(jcall!(java_iterator).next());
            self.unloadAudio(sound.clone());
            }
        }
        jcall!(self.musicChannels).clear();
        jcall!(self.pendingSoundPositions).clear();
        jcall!(self.soundChannels).clear();
        jcall!(self.extraChannels).clear();
        for mut list in (channels).clone() {
            if list.is_some() {
                jcall!(list).clear();
            }
        }
    }
    

    // throws Exception
    pub fn unloadAudio(&mut self, mut sound: Option<Rc<RefCell<Sound>>>) {
        jcall!(self.loadedSounds).remove(crate::java_into_object(sound.clone()));
        if match (&jcall!(sound).getPlayerP(), &unsafe { crate::org::allbinary::media::audio::NoPlayer::NoPlayer_NO_PLAYER.clone() }) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            return;
        }
        let mut player: Option<Rc<RefCell<Player>>> = jcall!(sound).getPlayerP();
        jcall!(jcall!(self.soundChannels).values()).removeIf(GDGlobalsAnonymous2::new(self as *const Self as *mut Self, None, player.clone()));
        jcall!(jcall!(self.musicChannels).values()).removeIf(GDGlobalsAnonymous1::new(self as *const Self as *mut Self, None, player.clone()));
        jcall!(self.songVolumes).remove(crate::java_into_object(player.clone()));
        jcall!(player).stop();
        jcall!(player).deallocate();
        jcall!(player).close();
        jcall!(sound).setPlayerP(unsafe { crate::org::allbinary::media::audio::NoPlayer::NoPlayer_NO_PLAYER.clone() }.clone());
    }
    

    pub fn musicPaused(&mut self, mut index: i32) -> bool {
        let mut music: Option<Rc<RefCell<Channel>>> = { let java_object = (jcall!(self.musicChannels).get(crate::java_into_object(index.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Channel>>>>().cloned().expect("ClassCastException")) };
        return music.is_some() && ({ let java_field = jcall!(music).paused.clone(); java_field });
    }
    

    pub fn musicPlaying(&mut self, mut index: i32) -> bool {
        let mut music: Option<Rc<RefCell<Channel>>> = { let java_object = (jcall!(self.musicChannels).get(crate::java_into_object(index.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Channel>>>>().cloned().expect("ClassCastException")) };
        return music.is_some() && !({ let java_field = jcall!(music).paused.clone(); java_field }) && match (&jcall!(({ let java_field = jcall!(music).player.clone(); java_field })).getState(), &unsafe { crate::javax::microedition::media::Player::Player_STARTED.clone() }) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false };
    }
    

    pub fn soundPaused(&mut self, mut index: i32) -> bool {
        let mut channel: Option<Rc<RefCell<Channel>>> = { let java_object = (jcall!(self.soundChannels).get(crate::java_into_object(index.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Channel>>>>().cloned().expect("ClassCastException")) };
        return channel.is_some() && ({ let java_field = jcall!(channel).paused.clone(); java_field });
    }
    

    pub fn soundStopped(&mut self, mut index: i32) -> bool {
        let mut channel: Option<Rc<RefCell<Channel>>> = { let java_object = (jcall!(self.soundChannels).get(crate::java_into_object(index.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Channel>>>>().cloned().expect("ClassCastException")) };
        if channel.is_none() {
            return true;
        }
        if ({ let java_field = jcall!(channel).paused.clone(); java_field }) {
            return false;
        }
        let mut state: i32 = jcall!(({ let java_field = jcall!(channel).player.clone(); java_field })).getState();
        return state == unsafe { crate::javax::microedition::media::Player::Player_PREFETCHED.clone() } || state == unsafe { crate::javax::microedition::media::Player::Player_CLOSED.clone() };
    }
    

    pub fn channelIndex(&mut self, mut expression: Option<Rc<RefCell<GDNode>>>, mut argument: String) -> i32 {
        let mut objects: Vec<Option<Rc<RefCell<Box<dyn std::any::Any>>>>> = vec![crate::java_into_object(String::from("")), crate::java_into_object(argument.clone())];
        jcall!(expression).processExtensionParams(objects.clone(), vec![0; (2) as usize], vec![0_i64; (2) as usize], vec![0.0_f32; (2) as usize]);
        return crate::java::lang::Number::java_number_int(&(((jcall!(expression).getReturnValue()).clone() /* as Number */)));
    }
    

    pub fn channelList(&mut self, mut channels: Vec<Option<Rc<RefCell<BasicArrayList>>>>, mut index: i32) -> Option<Rc<RefCell<BasicArrayList>>> {
        if index >= 0 && index < (channels.len() as i32) {
            return channels[(index) as usize].clone();
        }
        if index < 0 {
            panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (format!("{}{}", String::from("Negative channel "), index))));
        }
        if !jcall!(self.extraChannels).containsKey(crate::java_into_object(index.clone())) {
            jcall!(self.extraChannels).put(crate::java_into_object(index.clone()), crate::java_into_object(BasicArrayListD::new()));
        }
        return jcall!(self.extraChannels).get(crate::java_into_object(index.clone()));
    }
    

    // throws Exception
    pub fn stopSoundChannel(&mut self, mut index: i32) {
        let mut channel: Option<Rc<RefCell<Channel>>> = { let java_object = (jcall!(self.soundChannels).remove(crate::java_into_object(index.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Channel>>>>().cloned().expect("ClassCastException")) };
        if channel.is_some() {
            jcall!(({ let java_field = jcall!(channel).player.clone(); java_field })).stop();
        }
    }
    

    // throws Exception
    pub fn stopMusicChannel(&mut self, mut index: i32) {
        let mut channel: Option<Rc<RefCell<Channel>>> = { let java_object = (jcall!(self.musicChannels).remove(crate::java_into_object(index.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Channel>>>>().cloned().expect("ClassCastException")) };
        if channel.is_some() {
            jcall!(({ let java_field = jcall!(channel).player.clone(); java_field })).stop();
        }
    }
    

    pub fn pitch(mut channel: Option<Rc<RefCell<Channel>>>) -> f64 {
        if channel.is_none() {
            return 1.0;
        }
        let mut control: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDGamepadTester::ControlDyn>>> = jcall!(({ let java_field = jcall!(channel).player.clone(); java_field })).getControl(String::from("RateControl"));
        if (control).is_some() /* instanceof RateControl */ {
            return jcall!(((control).clone() /* as RateControl */)).getRate() / 100000.0;
        }
        return 1.0;
    }
    

    pub fn applyPitch(mut player: Option<Rc<RefCell<PlayerComposite>>>, mut pitch: f64) {
        let mut control: Option<Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDGamepadTester::ControlDyn>>> = jcall!(player).getControl(String::from("RateControl"));
        if (control).is_some() /* instanceof RateControl */ {
            jcall!(((control).clone() /* as RateControl */)).setRate((((((0.5).max((4).min(pitch)) * 100000.0) as f64).round() as i64) as i32));
        }
    }
    

    pub fn trackSound(&mut self, mut index: i32, mut player: Option<Rc<RefCell<PlayerComposite>>>, mut volume: i32) {
        jcall!(self.soundChannels).put(crate::java_into_object(index.clone()), crate::java_into_object(Channel::new(self as *const Self as *mut Self, None, player.clone(), volume.clone())));
        let mut pending: Vec<f64> = jcall!(self.pendingSoundPositions).remove(crate::java_into_object(index.clone()));
        if !pending.is_empty() {
            self.positionSound(index.clone(), pending[(0) as usize].clone(), pending[(1) as usize].clone(), pending[(2) as usize].clone());
        }
    }
    

    pub fn trackMusic(&mut self, mut index: i32, mut player: Option<Rc<RefCell<PlayerComposite>>>, mut volume: i32) {
        jcall!(self.songVolumes).put(crate::java_into_object(player.clone()), crate::java_into_object(volume.clone()));
        jcall!(self.musicChannels).put(crate::java_into_object(index.clone()), crate::java_into_object(Channel::new(self as *const Self as *mut Self, None, player.clone(), volume.clone())));
    }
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
    pub jouter_rc: Option<Rc<RefCell<GDGlobals>>>,
}


impl Channel {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn setVolume(&mut self, mut volume: i32) {
            self.volume = volume.clone();
            if !self.spatial {
                (unsafe { &mut *self.jouter }).setPlaybackVolume(self.player.clone(), volume.clone());
                return;
            }
            let mut dx: f64 = self.x - (unsafe { &mut *self.jouter }).listenerX;
            let mut dy: f64 = self.y - (unsafe { &mut *self.jouter }).listenerY;
            let mut dz: f64 = self.z - (unsafe { &mut *self.jouter }).listenerZ;
            let mut distance: f64 = ((dx * dx + dy * dy + dz * dz) as f64).sqrt();
            let mut horizontal: f64 = ((dx.clone(), dz.clone()) as f64).hypot();
            let mut pan: f64 = (if horizontal == 0.0 { ((0) as f64) } else { dx / horizontal });
            let mut level: f64 = volume * (unsafe { &mut *self.jouter }).masterVolume * (unsafe { &mut *self.jouter }).soundShare / (10000.0 * (1).max(distance));
            let mut angle: f64 = (pan + 1.0) * std::f64::consts::PI / 4.0;
            { let java_receiver = self.player.clone(); let java_arguments = (((((level * ((angle.clone()) as f64).cos()) as f64).round() as i64) as i32), ((((level * ((angle.clone()) as f64).sin()) as f64).round() as i64) as i32),); jcall!(java_receiver).setVolume(java_arguments.0, java_arguments.1); };
        }
        

        pub fn new_struct(jouter: *mut GDGlobals, jouter_rc: Option<Rc<RefCell<GDGlobals>>>, mut player: Option<Rc<RefCell<PlayerComposite>>>, mut volume: i32) -> Self {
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

        pub fn new(jouter: *mut GDGlobals, jouter_rc: Option<Rc<RefCell<GDGlobals>>>, mut player: Option<Rc<RefCell<PlayerComposite>>>, mut volume: i32) -> Option<Rc<RefCell<Self>>> {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), player, volume))))
        }
}

pub struct GDGlobalsAnonymous1 {
    pub base: Predicate<Option<Rc<RefCell<Channel>>>>,
    pub player: Option<Rc<RefCell<Player>>>,
    pub jouter: *mut GDGlobals,
    pub jouter_rc: Option<Rc<RefCell<GDGlobals>>>,
}


impl GDGlobalsAnonymous1 {
        

        pub fn new_struct(jouter: *mut GDGlobals, jouter_rc: Option<Rc<RefCell<GDGlobals>>>, mut player: Option<Rc<RefCell<Player>>>) -> Self {
            let mut this = Self {
            base: Predicate::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            player: None,
            };
            this.player = player.clone();
            this
        }

        pub fn new(jouter: *mut GDGlobals, jouter_rc: Option<Rc<RefCell<GDGlobals>>>, mut player: Option<Rc<RefCell<Player>>>) -> Option<Rc<RefCell<Self>>> {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), player))))
        }
        

        pub fn test(&mut self, mut channel: Option<Rc<RefCell<Channel>>>) -> bool {
            return match (&({ let java_field = jcall!(channel).player.clone(); java_field }), &self.player) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false };
        }
}
impl std::ops::Deref for GDGlobalsAnonymous1 {
    type Target = Predicate<Option<Rc<RefCell<Channel>>>>;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDGlobalsAnonymous1 {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}



pub struct GDGlobalsAnonymous2 {
    pub base: Predicate<Option<Rc<RefCell<Channel>>>>,
    pub player: Option<Rc<RefCell<Player>>>,
    pub jouter: *mut GDGlobals,
    pub jouter_rc: Option<Rc<RefCell<GDGlobals>>>,
}


impl GDGlobalsAnonymous2 {
        

        pub fn new_struct(jouter: *mut GDGlobals, jouter_rc: Option<Rc<RefCell<GDGlobals>>>, mut player: Option<Rc<RefCell<Player>>>) -> Self {
            let mut this = Self {
            base: Predicate::new_struct(),
            jouter: jouter,
            jouter_rc: jouter_rc.clone(),
            player: None,
            };
            this.player = player.clone();
            this
        }

        pub fn new(jouter: *mut GDGlobals, jouter_rc: Option<Rc<RefCell<GDGlobals>>>, mut player: Option<Rc<RefCell<Player>>>) -> Option<Rc<RefCell<Self>>> {
            Some(Rc::new(RefCell::new(Self::new_struct(jouter, jouter_rc.clone(), player))))
        }
        

        pub fn test(&mut self, mut channel: Option<Rc<RefCell<Channel>>>) -> bool {
            return match (&({ let java_field = jcall!(channel).player.clone(); java_field }), &self.player) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false };
        }
}
impl std::ops::Deref for GDGlobalsAnonymous2 {
    type Target = Predicate<Option<Rc<RefCell<Channel>>>>;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDGlobalsAnonymous2 {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}



