// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::java::util::Random::Random;

// java.util.Random's seeded 48-bit linear congruential generator.
pub struct Random { seed: u64 }
impl Random {
    pub fn new(seed: i64) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self { seed: (seed as u64 ^ 0x5DEECE66D) & ((1u64 << 48) - 1) })))
    }
    pub fn nextInt(&mut self) -> i32 {
        self.seed = self.seed.wrapping_mul(0x5DEECE66D).wrapping_add(11) & ((1u64 << 48) - 1);
        (self.seed >> 16) as u32 as i32
    }
    pub fn nextIntBounded(&mut self, bound: i32) -> i32 {
        assert!(bound > 0, "IllegalArgumentException: bound must be positive");
        let mask = bound - 1;
        loop {
            let bits = (self.nextInt() as u32 >> 1) as i32;
            if bound & mask == 0 {
                return ((bits as i64 * bound as i64) >> 31) as i32;
            }
            let value = bits % bound;
            if (bits - value).checked_add(mask).is_some() {
                return value;
            }
        }
    }
    pub fn nextDouble(&mut self) -> f64 {
        let high = (self.nextInt() as u32 >> 6) as u64;
        let low = (self.nextInt() as u32 >> 5) as u64;
        ((high << 27) | low) as f64 / 9007199254740992.0
    }
    // Java nextBytes(bytes) fills the array: the converted code assigns the array these count random bytes
    pub fn java_next_bytes(&mut self, count: usize) -> Vec<i8> {
        let mut bytes: Vec<i8> = Vec::with_capacity(count);
        while bytes.len() < count {
            let value = self.nextInt();
            for shift in 0..4 { if bytes.len() < count { bytes.push((value >> (8 * shift)) as i8); } }
        }
        bytes
    }
}

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Scene-local 2D simplex noise for procedural terrain expressions. 
pub struct GDNoise2D {
    pub permutation: Vec<i32>,
    pub seed: i32,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDNoise2D
impl crate::java::lang::JavaCycles::JavaTrace for GDNoise2D {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}

pub static GDNoise2D_SKEW: crate::JavaStatic<f64> = crate::JavaStatic::new(|| (((3) as f64).sqrt() - 1.0) / 2.0);
pub static GDNoise2D_UNSKEW: crate::JavaStatic<f64> = crate::JavaStatic::new(|| (3.0 - ((3) as f64).sqrt()) / 6.0);
pub static GDNoise2D_X: crate::JavaStatic<Vec<i32>> = crate::JavaStatic::new(|| vec![1, -1, 1, -1, 1, -1, 1, -1, 0, 0, 0, 0]);
pub static GDNoise2D_Y: crate::JavaStatic<Vec<i32>> = crate::JavaStatic::new(|| vec![1, 1, -1, -1, 0, 0, 0, 0, 1, -1, 1, -1]);

impl GDNoise2D {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct() -> Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct();
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&mut self) {
        let this: &mut Self = self;
        this.permutation = vec![0; (256) as usize];
        { let java_arguments = (0,); this.setSeed(java_arguments.0) };
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
        unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct();
        this
    }
    

    pub fn seed(&mut self) -> i32 {
        return self.seed.clone();
    }
    

    pub fn setSeed(&mut self, mut seed: i32) {
        self.seed = seed.clone();
        let mut random: Option<Rc<RefCell<Random>>> = Random::new(seed.clone());
        for i in (0..(self.permutation.len() as i32)) {
            let mut j: i32 = { let java_random = (random).clone(); let java_bound = i + 1; jcall!(java_random).nextIntBounded(java_bound) };
            { let java_index = (i) as usize; self.permutation[java_index] = { let java_value = (self.permutation[(j) as usize]).clone(); java_value }.clone(); };
            { let java_index = (j) as usize; self.permutation[java_index] = i.clone(); };
        }
    }
    

    pub fn contribution(&mut self, mut i: i32, mut j: i32, mut x: f64, mut y: f64) -> f64 {
        let mut weight: f64 = 0.5 - x * x - y * y;
        if weight <= 0.0 {
            return 0.0;
        }
        let mut gradient: i32 = self.permutation[((i + self.permutation[(j & 255) as usize]) & 255) as usize] % (GDNoise2D_X.with(Clone::clone).len() as i32);
        let mut square: f64 = weight * weight;
        return square * square * (x * ((GDNoise2D_X.with(Clone::clone)[(gradient) as usize]) as f64) + y * ((GDNoise2D_Y.with(Clone::clone)[(gradient) as usize]) as f64));
    }
    

    pub fn value(&mut self, mut x: f64, mut y: f64) -> f64 {
        let mut skew: f64 = (x + y) * GDNoise2D_SKEW.with(Clone::clone);
        let mut i: i32 = ((((x + skew) as f64).floor()) as i32);
        let mut j: i32 = ((((y + skew) as f64).floor()) as i32);
        let mut unskew: f64 = (((i + j)) as f64) * GDNoise2D_UNSKEW.with(Clone::clone);
        let mut a: f64 = x - ((i) as f64) + unskew;
        let mut b: f64 = y - ((j) as f64) + unskew;
        let mut stepX: i32 = (if a > b { 1 } else { 0 });
        let mut stepY: i32 = 1 - stepX;
        let mut far: f64 = 2.0 * GDNoise2D_UNSKEW.with(Clone::clone) - 1.0;
        let mut total: f64 = ({ let java_value = ({ let java_value = self.contribution(i.clone(), j.clone(), a.clone(), b.clone()); java_value }) + { let java_arguments = (i + stepX, j + stepY, a - ((stepX) as f64) + GDNoise2D_UNSKEW.with(Clone::clone), b - ((stepY) as f64) + GDNoise2D_UNSKEW.with(Clone::clone),); self.contribution(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) }; java_value }) + self.contribution(i + 1, j + 1, a + far, b + far);
        return ((-1.0) as f64).max((((1.0) as f64).min((70.0 * total) as f64)) as f64);
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDNoise2D ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            permutation: Vec::new(),
            seed: 0,
        }
    }
}

