// Generated Code Do Not Modify
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::javax::microedition::lcdui::Graphics::Graphics;
use crate::javax::microedition::lcdui::Image::Image;
use crate::java::lang::Exception::*;
use super::GDGameLayer::GDGameLayer;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// State transitions for built-in sprite button effects with a single idle frame. 
pub struct GDButtonEffect {
    pub mode: String,
    pub state: String,
    pub target: String,
    pub easing: String,
    pub start: i64,
    pub duration: i64,
    pub from: f64,
    pub to: f64,
    pub value: f64,
    pub color: i32,
    pub fromColor: i32,
    pub toColor: i32,
    pub source: Vec<i32>,
    pub output: Vec<i32>,
    pub width: i32,
    pub height: i32,
    pub drawWidth: i32,
    pub drawHeight: i32,
    pub thickness: i32,
    pub edge: i32,
    pub outlined: bool,
    pub outline: Vec<i32>,
}

pub static GDButtonEffect_EMPTY: crate::JavaStatic<Option<Rc<RefCell<GDButtonEffect>>>> = crate::JavaStatic::new(|| GDButtonEffect::new());

impl GDButtonEffect {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct() -> Self {
        let mut this = Self {
            mode: String::new(),
            state: String::new(),
            target: String::new(),
            easing: String::new(),
            start: 0_i64,
            duration: 0_i64,
            from: 0.0,
            to: 0.0,
            value: 0.0,
            color: 0,
            fromColor: 0,
            toColor: 0,
            source: Vec::new(),
            output: Vec::new(),
            width: 0,
            height: 0,
            drawWidth: 0,
            drawHeight: 0,
            thickness: 0,
            edge: 0,
            outlined: false,
            outline: Vec::new(),
        };
        this.mode = String::from("");
        this.state = String::from("");
        this.target = String::from("");
        this.easing = String::from("");
        this.color = 0xffffff;
        this.source = vec![0; (0) as usize];
        this.output = vec![0; (0) as usize];
        this.outline = vec![0; (0) as usize];
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn new_struct4(mut mode: String, mut asset: String, mut thickness: i32, mut outline: String) -> Self {
        let mut this = Self {
            mode: String::new(),
            state: String::new(),
            target: String::new(),
            easing: String::new(),
            start: 0_i64,
            duration: 0_i64,
            from: 0.0,
            to: 0.0,
            value: 0.0,
            color: 0,
            fromColor: 0,
            toColor: 0,
            source: Vec::new(),
            output: Vec::new(),
            width: 0,
            height: 0,
            drawWidth: 0,
            drawHeight: 0,
            thickness: 0,
            edge: 0,
            outlined: false,
            outline: Vec::new(),
        };
        this.mode = String::from("");
        this.state = String::from("");
        this.target = String::from("");
        this.easing = String::from("");
        this.color = 0xffffff;
        this.source = vec![0; (0) as usize];
        this.output = vec![0; (0) as usize];
        this.outline = vec![0; (0) as usize];
        this.mode = mode.clone();
        this.thickness = thickness.clone();
        if !outline.is_empty() {
            this.edge = { let java_value = (GDRichText::GDRichText::rgb(outline.clone())).clone(); java_value };
        }
        if mode.ends_with(&String::from("ButtonAnimationName")) || mode.ends_with(&String::from("ButtonAngleTween")) {
            return this;
        }
        let mut image: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>> = GDWorldImage::GDWorldImage::load(asset.clone());
        this.width = { let java_value = ({ let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(image)) }).clone(); java_value };
        this.height = { let java_value = ({ let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(image)) }).clone(); java_value };
        this.source = vec![0; (this.width * this.height) as usize];
        jcall!(image).getRGB(this.source.clone(), 0, this.width.clone(), 0, 0, this.width.clone(), this.height.clone());
        this
    }

    pub fn new4(mut mode: String, mut asset: String, mut thickness: i32, mut outline: String) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct4(mode, asset, thickness, outline))))
    }
    

    pub fn target(&mut self) -> String {
        return self.target.clone();
    }
    

    pub fn value(&mut self) -> f64 {
        return self.value.clone();
    }
    

    pub fn color(&mut self) -> i32 {
        return self.color.clone();
    }
    

    pub fn ease(&mut self, mut t: f64) -> f64 {
        if (String::from("easeOutQuad") == self.easing.clone()) {
            return t * (2.0 - t);
        }
        if (String::from("easeInOutQuad") == self.easing.clone()) {
            return (if t < 0.5 { 2.0 * t * t } else { 1.0 - 2.0 * (1.0 - t) * (1.0 - t) });
        }
        if (String::from("easeOutBounce") == self.easing.clone()) {
            if t < 1.0 / 2.75 {
                return 7.5625 * t * t;
            }
            let mut shift: f64 = (if t < 2.0 / 2.75 { 1.5 } else { (if t < 2.5 / 2.75 { 2.25 } else { 2.625 }) });
            let mut bump: f64 = t - shift / 2.75;
            return 7.5625 * bump * bump + ((if shift == 1.5 { 0.75 } else { (if shift == 2.25 { 0.9375 } else { 0.984375 }) }));
        }
        return t.clone();
    }
    

    // throws Exception
    pub fn update(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut next: String, mut requested: String, mut now: i64, mut easing: String, mut millis: i64) {
        let mut changed: bool = !(next == self.state.clone());
        if changed {
            self.duration = { let java_value = ((if self.state.is_empty() { ((0) as i64) } else { millis.clone() })).clone(); java_value };
            self.state = next.clone();
            self.start = now.clone();
            self.easing = easing.clone();
            self.target = requested.clone();
            if self.mode.ends_with(&String::from("ButtonAnimationName")) {
                if ({ let java_value = !requested.is_empty(); java_value }) && { let java_arguments = ({ let java_argument = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).getAnimation(requested.clone()); java_argument },); crate::org::allbinary::game::layout::GDObject::GDObjectDyn::setAnimation(jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })), java_arguments.0) } {
                    jcall!(layer).resetAnimation();
                }
                return;
            }
            if self.mode.ends_with(&String::from("ButtonColorTintTween")) {
                self.fromColor = self.color.clone();
                self.toColor = { let java_value = (GDRichText::GDRichText::rgb(requested.clone())).clone(); java_value };
            } else if !self.mode.ends_with(&String::from("ButtonObjectEffects")) {
                self.from = self.value.clone();
                self.to = { let java_value = (requested.clone().parse::<f64>().unwrap()).clone(); java_value };
            }
        } else if self.duration == 0_i64 {
            return;
        }
        let mut elapsed: i64 = (0).max(now - self.start);
        if elapsed >= self.duration {
            self.duration = 0_i64;
        }
        let mut progress: f64 = (if self.duration == 0_i64 { ((1) as f64) } else { { let java_arguments = (((elapsed) as f64) / ((self.duration) as f64),); self.ease(java_arguments.0) } });
        self.value = self.from + (self.to - self.from) * progress;
        if self.mode.ends_with(&String::from("ButtonAngleTween")) {
            { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = (((((self.value.clone()) as f64).round() as i64) as i16), layer.clone(),); jcall!(java_receiver).setAngle2(java_arguments.0, java_arguments.1); };
            return;
        }
        if self.mode.ends_with(&String::from("ButtonScaleTween")) {
            jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleX = ((self.value) as f32);
            jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().scaleY = ((self.value) as f32);
        }
        if self.mode.ends_with(&String::from("ButtonColorTintTween")) {
            self.color = 0;
            for shift in (0..=16).step_by((8) as usize) {
                let mut a: i32 = (((((self.fromColor) as u32) >> (shift)) as i32)) & 255;
                let mut b: i32 = (((((self.toColor) as u32) >> (shift)) as i32)) & 255;
                self.color |= ((((((a) as f64) + (((b - a)) as f64) * progress) as f64).round() as i64) as i32) << shift;
            }
        }
        self.rasterize(layer.clone());
    }
    

    pub fn rasterize(&mut self, mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>) {
        if (self.source.len() as i32) == 0 {
            return;
        }
        let mut scale: bool = self.mode.ends_with(&String::from("ButtonScaleTween"));
        self.drawWidth = { let java_value = ((1).max((if scale { ((((((self.width) as f64) * self.value) as f64).round() as i64) as i32) } else { ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }).clone() }))).clone(); java_value };
        self.drawHeight = { let java_value = ((1).max((if scale { ((((((self.height) as f64) * self.value) as f64).round() as i64) as i32) } else { ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }).clone() }))).clone(); java_value };
        let mut count: i32 = self.drawWidth * self.drawHeight;
        if (self.output.len() as i32) < count {
            self.output = vec![0; (count) as usize];
        }
        let mut grey: bool = (String::from("BlackAndWhite") == self.target.clone());
        let mut brightness: f64 = (if self.mode.ends_with(&String::from("ButtonObjectEffectTween")) { self.value.clone() } else { ((1) as f64) });
        let mut red: f64 = (((self.color >> 16 & 255)) as f64) * brightness / 255.0;
        let mut green: f64 = (((self.color >> 8 & 255)) as f64) * brightness / 255.0;
        let mut blue: f64 = (((self.color & 255)) as f64) * brightness / 255.0;
        for y in (0..self.drawHeight) {
            let mut row: i32 = (y * self.height / self.drawHeight) * self.width;
            for x in (0..self.drawWidth) {
                let mut px: i32 = self.source[(row + x * self.width / self.drawWidth) as usize].clone();
                let mut r: i32 = (255).min(((((((px >> 16 & 255)) as f64) * red)) as i32));
                let mut g: i32 = (255).min(((((((px >> 8 & 255)) as f64) * green)) as i32));
                let mut b: i32 = (255).min(((((((px & 255)) as f64) * blue)) as i32));
                let mut rgb: i32 = (if grey { ((r * 299 + g * 587 + b * 114) / 1000) * 0x010101 } else { r << 16 | g << 8 | b });
                { let java_index = (y * self.drawWidth + x) as usize; self.output[java_index] = (px & 0xff000000_u32 as i32) | rgb; };
            }
        }
        self.outlined = { let java_value = ((String::from("Outline") == self.target.clone())).clone(); java_value };
        if self.outlined {
            if (self.outline.len() as i32) != count {
                self.outline = vec![0; (count) as usize];
            }
            for i in (0..count) {
                { let java_index = (i) as usize; self.outline[java_index] = (self.output[(i) as usize] & 0xff000000_u32 as i32) | self.edge; };
            }
        }
    }
    

    pub fn paint(&mut self, mut graphics: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Graphics::GraphicsDyn>>>, mut x: i32, mut y: i32) -> bool {
        if (self.output.len() as i32) == 0 {
            return false;
        }
        if self.outlined {
            for step in (0..16) {
                let mut dx: i32 = ((((((self.thickness) as f64) * ((((step) as f64) * std::f64::consts::PI / 8.0) as f64).cos()) as f64).round() as i64) as i32);
                let mut dy: i32 = ((((((self.thickness) as f64) * ((((step) as f64) * std::f64::consts::PI / 8.0) as f64).sin()) as f64).round() as i64) as i32);
                jcall!(graphics).drawRGB(self.outline.clone(), 0, self.drawWidth.clone(), x + dx, y + dy, self.drawWidth.clone(), self.drawHeight.clone(), true);
            }
        }
        jcall!(graphics).drawRGB(self.output.clone(), 0, self.drawWidth.clone(), x.clone(), y.clone(), self.drawWidth.clone(), self.drawHeight.clone(), true);
        return true;
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            mode: String::new(),
            state: String::new(),
            target: String::new(),
            easing: String::new(),
            start: 0_i64,
            duration: 0_i64,
            from: 0.0,
            to: 0.0,
            value: 0.0,
            color: 0,
            fromColor: 0,
            toColor: 0,
            source: Vec::new(),
            output: Vec::new(),
            width: 0,
            height: 0,
            drawWidth: 0,
            drawHeight: 0,
            thickness: 0,
            edge: 0,
            outlined: false,
            outline: Vec::new(),
        }
    }
}

