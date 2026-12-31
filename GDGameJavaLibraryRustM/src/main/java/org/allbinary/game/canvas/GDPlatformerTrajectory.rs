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

// PlatformerTrajectory uses independent falling and jumping velocities. Positive Y points down. 
pub struct GDPlatformerTrajectory {
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDPlatformerTrajectory
impl crate::java::lang::JavaCycles::JavaTrace for GDPlatformerTrajectory {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}


impl GDPlatformerTrajectory {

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
    

    pub fn jumpY(mut time: f64, mut sustain: f64, mut speed: f64, mut gravity: f64, mut maxFall: f64) -> f64 {
        if gravity <= 0.0 {
            return -speed * time;
        }
        let mut fallTime: f64 = (time).min(maxFall / gravity);
        let mut falling: f64 = gravity * fallTime * fallTime / 2.0 + maxFall * (time - fallTime);
        let mut held: f64 = (time).min(sustain);
        let mut decay: f64 = (time - held).min(speed / gravity);
        return falling - speed * (held + decay) + gravity * decay * decay / 2.0;
    }
    

    pub fn peakTime(mut sustain: f64, mut speed: f64, mut gravity: f64, mut maxFall: f64) -> f64 {
        if gravity <= 0.0 {
            return 0.0;
        }
        if speed <= (maxFall).min(gravity * sustain) {
            return speed / gravity;
        }
        let mut peak: f64 = (sustain + speed / gravity) / 2.0;
        if peak <= maxFall / gravity {
            return peak.clone();
        }
        return sustain + (speed - maxFall) / gravity;
    }
    

    pub fn speedForHeight(mut height: f64, mut sustain: f64, mut gravity: f64, mut maxFall: f64) -> f64 {
        if gravity <= 0.0 {
            return 0.0;
        }
        let mut energy: f64 = 2.0 * (height.clone()).abs() * gravity;
        let mut heldSpeed: f64 = ((energy.clone()) as f64).sqrt();
        let mut change: f64 = gravity * sustain;
        if heldSpeed <= (change).min(maxFall) {
            return heldSpeed.clone();
        }
        let mut common: f64 = ((2.0 * (change * change + energy)) as f64).sqrt();
        if common <= 2.0 * maxFall {
            return common - change;
        }
        return maxFall - change + ((((0) as f64).max((change * change + energy - maxFall * maxFall) as f64)) as f64).sqrt();
    }
    

    pub fn crossingTime(mut y: f64, mut descending: bool, mut sustain: f64, mut speed: f64, mut gravity: f64, mut maxFall: f64) -> f64 {
        if gravity <= 0.0 || maxFall <= 0.0 {
            return 0.0;
        }
        let mut peak: f64 = GDPlatformerTrajectory::peakTime(sustain.clone(), speed.clone(), gravity.clone(), maxFall.clone());
        if y <= GDPlatformerTrajectory::jumpY(peak.clone(), sustain.clone(), speed.clone(), gravity.clone(), maxFall.clone()) {
            return peak.clone();
        }
        if !descending && y >= 0.0 {
            return 0.0;
        }
        let mut left: f64 = (if descending { peak.clone() } else { ((0) as f64) });
        let mut right: f64 = (if descending { (sustain + speed / gravity).max(maxFall / gravity) } else { peak.clone() });
        if descending {
            let mut terminalY: f64 = GDPlatformerTrajectory::jumpY(right.clone(), sustain.clone(), speed.clone(), gravity.clone(), maxFall.clone());
            if y >= terminalY {
                return right + (y - terminalY) / maxFall;
            }
        }
        for i in (0..48) {
            let mut middle: f64 = (left + right) / 2.0;
            if (GDPlatformerTrajectory::jumpY(middle.clone(), sustain.clone(), speed.clone(), gravity.clone(), maxFall.clone()) < y) == descending {
                left = middle.clone();
            } else {
                right = middle.clone();
            }
        }
        return (left + right) / 2.0;
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
        }
    }
}

