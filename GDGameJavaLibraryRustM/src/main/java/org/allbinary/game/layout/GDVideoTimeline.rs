// Generated Code Do Not Modify
// package org.allbinary.game.layout
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Playback clock for an imported silent clip with equally sized strips of video frames. 
pub struct GDVideoTimeline {
    pub frames: i32,
    pub stripSize: i32,
    pub rate: f64,
    pub time: f64,
    pub playing: bool,
    pub r#loop: bool,
    pub muted: bool,
    pub toggleHeld: bool,
    pub playingAtToggle: bool,
    pub volume: f64,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDVideoTimeline
impl crate::java::lang::JavaCycles::JavaTrace for GDVideoTimeline {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}

pub static GDVideoTimeline_EMPTY: crate::JavaStatic<Option<Rc<RefCell<GDVideoTimeline>>>> = crate::JavaStatic::new(|| GDVideoTimeline::new(0, 1, 1.0, false, 0.0));

impl GDVideoTimeline {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut frames: i32, mut stripSize: i32, mut rate: f64, mut r#loop: bool, mut volume: f64) -> Self {
        let mut this = Self {
            frames: 0,
            stripSize: 0,
            rate: 0.0,
            time: 0.0,
            playing: false,
            r#loop: false,
            muted: false,
            toggleHeld: false,
            playingAtToggle: false,
            volume: 0.0,
        };
        if frames < 0 || stripSize < 1 || !(rate > 0.0) {
            panic!("{:?}", format!("{}: {:?}", "IllegalArgumentException", (String::from("Invalid video dimensions"))));
        }
        this.frames = frames.clone();
        this.stripSize = stripSize.clone();
        this.rate = rate.clone();
        this.r#loop = r#loop.clone();
        this.volume = { let java_value = (((0) as f64).max((((100) as f64).min((volume) as f64)) as f64)).clone(); java_value };
        this
    }

    pub fn new(mut frames: i32, mut stripSize: i32, mut rate: f64, mut r#loop: bool, mut volume: f64) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(frames, stripSize, rate, r#loop, volume))))
    }
    

    pub fn toggleRequested(&mut self, mut down: bool) -> bool {
        let mut edge: bool = down && !self.toggleHeld && self.frames > 0;
        if edge {
            self.playingAtToggle = self.playing.clone();
        }
        self.toggleHeld = down && self.frames > 0;
        return edge.clone();
    }
    

    pub fn play(&mut self) {
        if self.frames == 0 {
            return;
        }
        if self.time >= self.duration() {
            self.time = 0.0;
        }
        self.playing = true;
    }
    

    pub fn pause(&mut self) {
        self.playing = false;
    }
    

    pub fn playing(&mut self) -> bool {
        return self.playing.clone();
    }
    

    pub fn wasPlaying(&mut self) -> bool {
        return self.playingAtToggle.clone();
    }
    

    pub fn looping(&mut self) -> bool {
        return self.r#loop.clone();
    }
    

    pub fn muted(&mut self) -> bool {
        return self.muted.clone();
    }
    

    pub fn r#loop(&mut self, mut enabled: bool) {
        if self.frames > 0 {
            self.r#loop = enabled.clone();
        }
    }
    

    pub fn mute(&mut self, mut enabled: bool) {
        if self.frames > 0 {
            self.muted = enabled.clone();
        }
    }
    

    pub fn volume1(&mut self, mut value: f64) {
        if self.frames > 0 {
            self.volume = { let java_value = (((0) as f64).max((((100) as f64).min((value) as f64)) as f64)).clone(); java_value };
        }
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn volume(&mut self) -> f64 {
        return self.volume.clone();
    }
    

    pub fn duration(&mut self) -> f64 {
        return ((self.frames) as f64) / self.rate;
    }
    

    pub fn time(&mut self) -> f64 {
        return self.time.clone();
    }
    

    pub fn seek(&mut self, mut seconds: f64) {
        if self.frames > 0 && !(seconds.clone()).is_nan() {
            self.time = { let java_value = (((0) as f64).max(((self.duration()).min(seconds)) as f64)).clone(); java_value };
        }
    }
    

    pub fn advance(&mut self, mut milliseconds: i64) {
        if !self.playing || milliseconds <= 0_i64 {
            return;
        }
        self.time += ((milliseconds) as f64) * 0.001;
        if self.time >= self.duration() {
            if self.r#loop {
                self.time %= self.duration();
            } else {
                self.time = self.duration();
                self.playing = false;
            }
        }
    }
    

    pub fn frame(&mut self) -> i32 {
        return (0).max((self.frames - 1).min((((self.time * self.rate)) as i32)));
    }
    

    pub fn strip(&mut self) -> i32 {
        return self.frame() / self.stripSize;
    }
    

    pub fn offset(&mut self) -> i32 {
        return self.frame() % self.stripSize;
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            frames: 0,
            stripSize: 0,
            rate: 0.0,
            time: 0.0,
            playing: false,
            r#loop: false,
            muted: false,
            toggleHeld: false,
            playingAtToggle: false,
            volume: 0.0,
        }
    }
}

