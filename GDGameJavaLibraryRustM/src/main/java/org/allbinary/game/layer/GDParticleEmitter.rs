// Generated Code Do Not Modify
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::Arrays::Arrays;
// use crate::java::util::Random::Random;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::javax::microedition::lcdui::Image::Image;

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
use crate::java::lang::Exception::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Software particles in scene coordinates. Active particles occupy the start of the array. 
pub struct GDParticleEmitter {
    pub particles: Vec<Option<Rc<RefCell<Particle>>>>,
    pub random: Option<Rc<RefCell<Random>>>,
    pub count: i32,
    pub remaining: i32,
    pub credit: f64,
    pub flow: f64,
    pub autoDestroy: bool,
    pub radius: f64,
    pub angle: f64,
    pub arc: f64,
    pub force: f64,
    pub forceRange: f64,
    pub lifetime: f64,
    pub lifeRange: f64,
    pub gravityX: f64,
    pub gravityY: f64,
    pub start: Vec<i32>,
    pub end: Vec<i32>,
    pub additive: bool,
    pub line: bool,
    pub width: f64,
    pub height: f64,
    pub initialSize: f64,
    pub sizeChange: f64,
    pub texture: Vec<i32>,
    pub textureWidth: i32,
    pub textureHeight: i32,
    pub pixels: Vec<i32>,
    pub disk: bool,
    pub minSpin: f64,
    pub spinRange: f64,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDParticleEmitter
impl crate::java::lang::JavaCycles::JavaTrace for GDParticleEmitter {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.particles, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.random, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.particles);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.random);
    }
}


impl GDParticleEmitter {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut capacity: i32, mut tank: i32, mut flow: f64, mut autoDestroy: bool, mut radius: f64, mut fromAngle: f64, mut toAngle: f64, mut minForce: f64, mut maxForce: f64, mut minLife: f64, mut maxLife: f64, mut gravityX: f64, mut gravityY: f64, mut start: Vec<i32>, mut end: Vec<i32>, mut additive: bool, mut line: bool, mut width: f64, mut height: f64, mut initialSize: f64, mut finalSize: f64, mut resource: String) -> Self {
        let mut this = Self {
            particles: Vec::new(),
            random: None,
            count: 0,
            remaining: 0,
            credit: 0.0,
            flow: 0.0,
            autoDestroy: false,
            radius: 0.0,
            angle: 0.0,
            arc: 0.0,
            force: 0.0,
            forceRange: 0.0,
            lifetime: 0.0,
            lifeRange: 0.0,
            gravityX: 0.0,
            gravityY: 0.0,
            start: Vec::new(),
            end: Vec::new(),
            additive: false,
            line: false,
            width: 0.0,
            height: 0.0,
            initialSize: 0.0,
            sizeChange: 0.0,
            texture: Vec::new(),
            textureWidth: 0,
            textureHeight: 0,
            pixels: Vec::new(),
            disk: false,
            minSpin: 0.0,
            spinRange: 0.0,
        };
        this.random = Random::new(std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).map(|java_time| java_time.as_nanos() as i64).unwrap_or(0));
        this.texture = vec![-1];
        this.textureWidth = 1;
        this.textureHeight = 1;
        this.pixels = vec![0; (0) as usize];
        this.particles = { let java_value = (vec![None; (((1) as i32).max((capacity) as i32)) as usize]).clone(); java_value };
        this.flow = flow.clone();
        this.autoDestroy = autoDestroy.clone();
        this.radius = radius.clone();
        this.angle = fromAngle.clone();
        this.arc = toAngle - fromAngle;
        this.force = minForce.clone();
        this.forceRange = maxForce - minForce;
        this.lifetime = minLife.clone();
        this.lifeRange = maxLife - minLife;
        this.gravityX = gravityX.clone();
        this.gravityY = gravityY.clone();
        this.start = start.clone();
        this.end = end.clone();
        this.additive = additive.clone();
        this.line = line.clone();
        this.width = width.clone();
        this.height = height.clone();
        this.initialSize = initialSize * 0.01;
        this.sizeChange = (finalSize - initialSize) * 0.01;
        if !line && !resource.is_empty() {
            let mut image: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>> = GDWorldImage::GDWorldImage::load(resource.clone());
            this.textureWidth = { let java_value = ({ let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(image)) }).clone(); java_value };
            this.textureHeight = { let java_value = ({ let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(image)) }).clone(); java_value };
            this.texture = vec![0; (this.textureWidth * this.textureHeight) as usize];
            jcall!(image).getRGB(this.texture.clone(), 0, this.textureWidth.clone(), 0, 0, this.textureWidth.clone(), this.textureHeight.clone());
        }
        this.remaining = tank.clone();
        this
    }

    pub fn new(mut capacity: i32, mut tank: i32, mut flow: f64, mut autoDestroy: bool, mut radius: f64, mut fromAngle: f64, mut toAngle: f64, mut minForce: f64, mut maxForce: f64, mut minLife: f64, mut maxLife: f64, mut gravityX: f64, mut gravityY: f64, mut start: Vec<i32>, mut end: Vec<i32>, mut additive: bool, mut line: bool, mut width: f64, mut height: f64, mut initialSize: f64, mut finalSize: f64, mut resource: String) -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(capacity, tank, flow, autoDestroy, radius, fromAngle, toAngle, minForce, maxForce, minLife, maxLife, gravityX, gravityY, start, end, additive, line, width, height, initialSize, finalSize, resource))))
    }
    

    pub fn configureRendering(&mut self, mut disk: bool, mut minSpin: f64, mut maxSpin: f64) {
        self.disk = disk.clone();
        self.minSpin = { let java_value = (((minSpin.clone()) as f64).to_radians()).clone(); java_value };
        self.spinRange = { let java_value = (((maxSpin - minSpin) as f64).to_radians()).clone(); java_value };
    }
    

    pub fn size(&mut self) -> i32 {
        return self.count.clone();
    }
    

    pub fn emit(&mut self) {
        if crate::java::lang::JavaSelf::java_is_null(&(self.particles[(self.count) as usize])) {
            { let java_index = (self.count) as usize; self.particles[java_index] = Particle::new(); };
        }
        let mut particle: Option<Rc<RefCell<Particle>>> = self.particles[({ let value = self.count; self.count += 1; value }) as usize].clone();
        let mut direction: f64 = ((self.angle + self.arc * jcall!(self.random).nextDouble()) as f64).to_radians();
        let mut speed: f64 = self.force + self.forceRange * jcall!(self.random).nextDouble();
        let mut distance: f64 = self.radius * ((jcall!(self.random).nextDouble()) as f64).sqrt();
        let mut bearing: f64 = jcall!(self.random).nextDouble() * 2 * std::f64::consts::PI;
        jcall!(particle).x = distance * ((bearing.clone()) as f64).cos();
        jcall!(particle).y = distance * ((bearing.clone()) as f64).sin();
        jcall!(particle).vx = speed * ((direction.clone()) as f64).cos();
        jcall!(particle).vy = speed * ((direction.clone()) as f64).sin();
        jcall!(particle).age = 0.0;
        jcall!(particle).spin = self.minSpin + self.spinRange * jcall!(self.random).nextDouble();
        jcall!(particle).bearing = direction.clone();
        jcall!(particle).life = (0.001).max(self.lifetime + self.lifeRange * jcall!(self.random).nextDouble());
        if self.remaining > 0 {
            self.remaining -= 1;
        }
    }
    

    pub fn step(&mut self, mut elapsed: i64) -> bool {
        let mut seconds: f64 = ((elapsed) as f64) * 0.001;
        for i in (0..=self.count - 1).rev() {
            let mut particle: Option<Rc<RefCell<Particle>>> = self.particles[(i) as usize].clone();
            jcall!(particle).age += seconds.clone();
            if ({ let java_field = jcall!(particle).age.clone(); java_field }) >= ({ let java_field = jcall!(particle).life.clone(); java_field }) {
                { let java_index = (i) as usize; self.particles[java_index] = { let java_value = (self.particles[({ self.count -= 1; self.count }) as usize]).clone(); java_value }.clone(); };
                { let java_index = (self.count) as usize; self.particles[java_index] = particle.clone(); };
                continue;
            }
            jcall!(particle).x += (({ let java_field = jcall!(particle).vx.clone(); java_field }) + self.gravityX * seconds * 0.5) * seconds;
            jcall!(particle).y += (({ let java_field = jcall!(particle).vy.clone(); java_field }) + self.gravityY * seconds * 0.5) * seconds;
            jcall!(particle).vx += self.gravityX * seconds;
            jcall!(particle).vy += self.gravityY * seconds;
        }
        self.credit += (if self.flow < 0.0 { (((self.particles.len() as i32).clone()) as f64) } else { self.flow * seconds });
        let mut requested: i32 = ((self.credit) as i32);
        self.credit -= ((requested) as f64).clone();
        {
            let mut i: i32 = 0;
            while i < requested && self.remaining != 0 && self.count < (self.particles.len() as i32) {
            self.emit();
            i += 1;
            }
        }
        return self.autoDestroy && self.remaining == 0 && self.count == 0;
    }
    

    pub fn channel(&mut self, mut index: i32, mut t: f64) -> i32 {
        return ((0) as i32).max((((255) as i32).min(((((((self.start[(index) as usize]) as f64) + (((self.end[(index) as usize] - self.start[(index) as usize])) as f64) * t)) as i32)) as i32)) as i32);
    }
    

    pub fn blend(&mut self, mut index: i32, mut alpha: i32, mut red: i32, mut green: i32, mut blue: i32) {
        if alpha == 0 {
            return;
        }
        let mut previous: i32 = self.pixels[(index) as usize].clone();
        let mut weight: i32 = (if self.additive { 255 } else { 255 - alpha });
        let mut a: i32 = ((255) as i32).min((alpha + (((((previous) as u32) >> (24)) as i32)) * weight / 255) as i32);
        let mut r: i32 = ((255) as i32).min(((red * alpha + ((((((previous) as u32) >> (16)) as i32)) & 255) * weight) / 255) as i32);
        let mut g: i32 = ((255) as i32).min(((green * alpha + ((((((previous) as u32) >> (8)) as i32)) & 255) * weight) / 255) as i32);
        let mut b: i32 = ((255) as i32).min(((blue * alpha + (previous & 255) * weight) / 255) as i32);
        { let java_index = (index) as usize; self.pixels[java_index] = (a << 24) | (r << 16) | (g << 8) | b; };
    }
    

    pub fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32) {
        if self.count == 0 {
            return;
        }
        let mut left: i32 = i32::MAX.clone();
        let mut top: i32 = i32::MAX.clone();
        let mut right: i32 = i32::MIN.clone();
        let mut bottom: i32 = i32::MIN.clone();
        let mut pad: i32 = 2 + (((((self.width + self.height) * ((self.initialSize) as f64).max((self.initialSize + self.sizeChange) as f64)) as f64).ceil()) as i32);
        for i in (0..self.count) {
            let mut p: Option<Rc<RefCell<Particle>>> = self.particles[(i) as usize].clone();
            left = { let java_value = (((left) as i32).min((((({ let java_field = jcall!(p).x.clone(); java_field })) as i32) - pad) as i32)).clone(); java_value };
            right = { let java_value = (((right) as i32).max((((({ let java_field = jcall!(p).x.clone(); java_field })) as i32) + pad) as i32)).clone(); java_value };
            top = { let java_value = (((top) as i32).min((((({ let java_field = jcall!(p).y.clone(); java_field })) as i32) - pad) as i32)).clone(); java_value };
            bottom = { let java_value = (((bottom) as i32).max((((({ let java_field = jcall!(p).y.clone(); java_field })) as i32) + pad) as i32)).clone(); java_value };
        }
        left = { let java_value = (((left) as i32).max((jcall!(graphics).getClipX() - x) as i32)).clone(); java_value };
        top = { let java_value = (((top) as i32).max((jcall!(graphics).getClipY() - y) as i32)).clone(); java_value };
        right = { let java_value = (((right) as i32).min((({ let java_value = jcall!(graphics).getClipX(); java_value }) + jcall!(graphics).getClipWidth() - x) as i32)).clone(); java_value };
        bottom = { let java_value = (((bottom) as i32).min((({ let java_value = jcall!(graphics).getClipY(); java_value }) + jcall!(graphics).getClipHeight() - y) as i32)).clone(); java_value };
        let mut stride: i32 = right - left;
        let mut rows: i32 = bottom - top;
        if stride <= 0 || rows <= 0 {
            return;
        }
        let mut length: i32 = stride * rows;
        if (self.pixels.len() as i32) < length {
            self.pixels = vec![0; (length + length / 4) as usize];
        }
        { let java_from = 0; let java_to = length; let java_fill = (0).clone(); self.pixels[java_from as usize..java_to as usize].fill(java_fill); };
        for i in (0..self.count) {
            let mut p: Option<Rc<RefCell<Particle>>> = self.particles[(i) as usize].clone();
            let mut t: f64 = ({ let java_field = jcall!(p).age.clone(); java_field }) / ({ let java_field = jcall!(p).life.clone(); java_field });
            let mut alpha: i32 = self.channel(3, t.clone());
            let mut red: i32 = self.channel(0, t.clone());
            let mut green: i32 = self.channel(1, t.clone());
            let mut blue: i32 = self.channel(2, t.clone());
            let mut scale: f64 = self.initialSize + t * self.sizeChange;
            let mut w: i32 = ((1) as i32).max((((((self.width * scale) as f64).round() as i64) as i32)) as i32);
            let mut h: i32 = ((1) as i32).max((((((self.height * scale) as f64).round() as i64) as i32)) as i32);
            let mut cx: i32 = ((((({ let java_field = jcall!(p).x.clone(); java_field }).clone()) as f64).round() as i64) as i32) - left;
            let mut cy: i32 = ((((({ let java_field = jcall!(p).y.clone(); java_field }).clone()) as f64).round() as i64) as i32) - top;
            if self.disk {
                for dy in (((-w) as i32).max((-cy) as i32)..=((w) as i32).min((rows - 1 - cy) as i32)) {
                    let mut extent: i32 = ((((((w) as f64) * ((w) as f64) - ((dy) as f64) * ((dy) as f64)) as f64).sqrt()) as i32);
                    for dx in (((-extent) as i32).max((-cx) as i32)..=((extent) as i32).min((stride - 1 - cx) as i32)) {
                        self.blend((cy + dy) * stride + cx + dx, alpha.clone(), red.clone(), green.clone(), blue.clone());
                    }
                }
            } else if self.line {
                let mut direction: f64 = (if ({ let java_field = jcall!(p).spin.clone(); java_field }) == 0.0 && (({ let java_field = jcall!(p).vx.clone(); java_field }) != 0.0 || ({ let java_field = jcall!(p).vy.clone(); java_field }) != 0.0) { ((({ let java_field = jcall!(p).vy.clone(); java_field })) as f64).atan2((({ let java_field = jcall!(p).vx.clone(); java_field })) as f64) } else { ({ let java_field = jcall!(p).bearing.clone(); java_field }) + ({ let java_field = jcall!(p).age.clone(); java_field }) * ({ let java_field = jcall!(p).spin.clone(); java_field }) });
                let mut cos: f64 = ((direction.clone()) as f64).cos();
                let mut sin: f64 = ((direction.clone()) as f64).sin();
                for j in (-w / 2..w - w / 2) {
                    for k in (-h / 2..h - h / 2) {
                        let mut px: i32 = cx + ((((cos * ((j) as f64) - sin * ((k) as f64)) as f64).round() as i64) as i32);
                        let mut py: i32 = cy + ((((sin * ((j) as f64) + cos * ((k) as f64)) as f64).round() as i64) as i32);
                        if px >= 0 && py >= 0 && px < stride && py < rows {
                            self.blend(py * stride + px, alpha.clone(), red.clone(), green.clone(), blue.clone());
                        }
                    }
                }
            } else if ({ let java_field = jcall!(p).spin.clone(); java_field }) != 0.0 {
                let mut cos: f64 = ((({ let java_field = jcall!(p).age.clone(); java_field }) * ({ let java_field = jcall!(p).spin.clone(); java_field })) as f64).cos();
                let mut sin: f64 = ((({ let java_field = jcall!(p).age.clone(); java_field }) * ({ let java_field = jcall!(p).spin.clone(); java_field })) as f64).sin();
                let mut radius: i32 = ((((((w) as f64).hypot((h) as f64) / 2.0) as f64).ceil()) as i32);
                for py in (((0) as i32).max((cy - radius) as i32)..((rows) as i32).min((cy + radius) as i32)) {
                    for px in (((0) as i32).max((cx - radius) as i32)..((stride) as i32).min((cx + radius) as i32)) {
                        let mut dx: f64 = ((px - cx) as f64) + 0.5;
                        let mut dy: f64 = ((py - cy) as f64) + 0.5;
                        let mut sx: i32 = (((((0.5 + (dx * cos + dy * sin) / ((w) as f64)) * ((self.textureWidth) as f64)) as f64).floor()) as i32);
                        let mut sy: i32 = (((((0.5 + (dy * cos - dx * sin) / ((h) as f64)) * ((self.textureHeight) as f64)) as f64).floor()) as i32);
                        if sx < 0 || sy < 0 || sx >= self.textureWidth || sy >= self.textureHeight {
                            continue;
                        }
                        let mut sample: i32 = self.texture[(sy * self.textureWidth + sx) as usize].clone();
                        self.blend(py * stride + px, alpha * (((((sample) as u32) >> (24)) as i32)) / 255, red * ((((((sample) as u32) >> (16)) as i32)) & 255) / 255, green * ((((((sample) as u32) >> (8)) as i32)) & 255) / 255, blue * (sample & 255) / 255);
                    }
                }
            } else {
                let mut ox: i32 = cx - w / 2;
                let mut oy: i32 = cy - h / 2;
                for py in (((0) as i32).max((oy) as i32)..((rows) as i32).min((oy + h) as i32)) {
                    let mut sy: i32 = (py - oy) * self.textureHeight / h;
                    for px in (((0) as i32).max((ox) as i32)..((stride) as i32).min((ox + w) as i32)) {
                        let mut sample: i32 = self.texture[(sy * self.textureWidth + (px - ox) * self.textureWidth / w) as usize].clone();
                        self.blend(py * stride + px, alpha * (((((sample) as u32) >> (24)) as i32)) / 255, red * ((((((sample) as u32) >> (16)) as i32)) & 255) / 255, green * ((((((sample) as u32) >> (8)) as i32)) & 255) / 255, blue * (sample & 255) / 255);
                    }
                }
            }
        }
        for i in (0..length) {
            let mut pixel: i32 = self.pixels[(i) as usize].clone();
            let mut alpha: i32 = ((((pixel) as u32) >> (24)) as i32);
            if alpha > 0 && alpha < 255 {
                { let java_index = (i) as usize; self.pixels[java_index] = (alpha << 24) | ((((((((pixel) as u32) >> (16)) as i32)) & 255) * 255 / alpha) << 16) | ((((((((pixel) as u32) >> (8)) as i32)) & 255) * 255 / alpha) << 8) | ((pixel & 255) * 255 / alpha); };
            }
        }
        jcall!(graphics).drawRGB(self.pixels.clone(), 0, stride.clone(), x + left, y + top, stride.clone(), rows.clone(), true);
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            particles: Vec::new(),
            random: None,
            count: 0,
            remaining: 0,
            credit: 0.0,
            flow: 0.0,
            autoDestroy: false,
            radius: 0.0,
            angle: 0.0,
            arc: 0.0,
            force: 0.0,
            forceRange: 0.0,
            lifetime: 0.0,
            lifeRange: 0.0,
            gravityX: 0.0,
            gravityY: 0.0,
            start: Vec::new(),
            end: Vec::new(),
            additive: false,
            line: false,
            width: 0.0,
            height: 0.0,
            initialSize: 0.0,
            sizeChange: 0.0,
            texture: Vec::new(),
            textureWidth: 0,
            textureHeight: 0,
            pixels: Vec::new(),
            disk: false,
            minSpin: 0.0,
            spinRange: 0.0,
        }
    }
}

pub struct Particle {
    pub x: f64,
    pub y: f64,
    pub vx: f64,
    pub vy: f64,
    pub age: f64,
    pub life: f64,
    pub spin: f64,
    pub bearing: f64,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Particle
impl crate::java::lang::JavaCycles::JavaTrace for Particle {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}


impl Particle {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            x: 0.0,
            y: 0.0,
            vx: 0.0,
            vy: 0.0,
            age: 0.0,
            life: 0.0,
            spin: 0.0,
            bearing: 0.0,
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
}

