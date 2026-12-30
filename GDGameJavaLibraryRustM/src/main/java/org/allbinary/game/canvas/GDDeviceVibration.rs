// Generated Code Do Not Modify
// package org.allbinary.game.canvas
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

// A vibration pattern alternates motor pulses and silent intervals, starting with a pulse. 
pub struct GDDeviceVibration {
    pub pattern: Vec<i32>,
    pub index: i32,
    pub remaining: i32,
    pub pulseCount: i32,
    pub lastPulse: i32,
}

pub static mut GDDeviceVibration_output: std::cell::LazyCell<Option<Rc<RefCell<Output>>>> = std::cell::LazyCell::new(|| Output::new());
pub static mut GDDeviceVibration_platformInstalled: std::cell::LazyCell<bool> = std::cell::LazyCell::new(|| false);
pub static GDDeviceVibration_EMPTY: crate::JavaStatic<Vec<i32>> = crate::JavaStatic::new(|| vec![0; (0) as usize]);

impl GDDeviceVibration {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            pattern: Vec::new(),
            index: 0,
            remaining: 0,
            pulseCount: 0,
            lastPulse: 0,
        };
        this.pattern = GDDeviceVibration_EMPTY.with(Clone::clone).clone();
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn installPlatform(mut output: Option<Rc<RefCell<Output>>>) {
        unsafe { *GDDeviceVibration_output = output.clone() };
        unsafe { *GDDeviceVibration_platformInstalled = true };
    }
    

    pub fn installDisplay(mut output: Option<Rc<RefCell<Output>>>) {
        if !unsafe { GDDeviceVibration_platformInstalled.clone() } {
            unsafe { *GDDeviceVibration_output = output.clone() };
        }
    }
    

    pub fn pulseCount(&mut self) -> i32 {
        return self.pulseCount.clone();
    }
    

    pub fn lastPulse(&mut self) -> i32 {
        return self.lastPulse.clone();
    }
    

    pub fn active(&mut self) -> bool {
        return self.index < (self.pattern.len() as i32);
    }
    

    pub fn stop(&mut self) {
        if self.active() {
            jcall!(unsafe { GDDeviceVibration_output.clone() }).vibrate(0);
        }
        self.pattern = { let java_value = (GDDeviceVibration_EMPTY.with(Clone::clone)).clone(); java_value }.clone();
        self.index = 0;
        self.remaining = 0;
    }
    

    pub fn start(&mut self, mut duration: i32) {
        self.stop();
        if duration > 0 {
            self.play(vec![duration.clone()]);
        }
    }
    

    pub fn startPattern(&mut self, mut text: String) {
        let mut parts: Vec<String> = text.split(&String::from(",")).map(String::from).collect::<Vec<String>>();
        let mut values: Vec<i32> = vec![0; ((parts.len() as i32)) as usize];
        for i in (0..(parts.len() as i32)) {
            match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                values[(i) as usize] = (0).max(parts[(i) as usize].trim().to_string().parse::<i32>().unwrap());
            })) {
                Ok(_) => {}
                Err(invalid) => {
            let invalid: String = crate::java::lang::Exception::java_panic_message(&invalid);

                return;
                }
            }
        }
        self.stop();
        self.play(values.clone());
    }
    

    pub fn play(&mut self, mut values: Vec<i32>) {
        self.pattern = values.clone();
        self.remaining = { let java_value = (values[(0) as usize]).clone(); java_value }.clone();
        self.advance2(0_i64.clone(), true);
    }
    

    pub fn advance(&mut self, mut elapsed: i64) {
        if elapsed > 0_i64 {
            self.advance2(elapsed.clone(), false);
        }
    }
    

    // Java overloaded method: Rust needs a different name
    pub fn advance2(&mut self, mut elapsed: i64, mut starting: bool) {
        if !self.active() {
            return;
        }
        let mut previous: i32 = self.index.clone();
        let mut delta: i64 = (0_i64).max(elapsed);
        while self.active() && delta >= ((self.remaining) as i64) {
            delta -= ((self.remaining) as i64).clone();
            self.index += 1;
            if self.active() {
                self.remaining = { let java_value = (self.pattern[(self.index) as usize]).clone(); java_value }.clone();
            }
        }
        if !self.active() {
            return;
        }
        self.remaining -= ((delta) as i32);
        if (self.index & 1) == 0 && (previous != self.index || starting) {
            self.pulseCount += 1;
            self.lastPulse = { let java_value = (self.pattern[(self.index) as usize]).clone(); java_value }.clone();
            jcall!(unsafe { GDDeviceVibration_output.clone() }).vibrate(self.remaining.clone());
        }
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            pattern: Vec::new(),
            index: 0,
            remaining: 0,
            pulseCount: 0,
            lastPulse: 0,
        }
    }
}

pub struct Output {
}


impl Output {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
        

        pub fn vibrate(&mut self, mut milliseconds: i32) {
        }
}

