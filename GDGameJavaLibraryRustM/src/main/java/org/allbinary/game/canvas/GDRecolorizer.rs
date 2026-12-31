// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::HashMap::HashMap;
use crate::javax::microedition::lcdui::Image::Image;
use crate::org::allbinary::game::layer::GDWorldImage::GDWorldImage;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Recolor each source texture independently. Later matches take precedence, without changing the shared asset. 
pub struct GDRecolorizer {
    pub rules: Vec<Option<Rc<RefCell<Rule>>>>,
    pub sources: Vec<Vec<Option<Rc<RefCell<GDWorldImage>>>>>,
    pub rendered: Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of GDRecolorizer
impl crate::java::lang::JavaCycles::JavaTrace for GDRecolorizer {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.rules, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.sources, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.rendered, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.rules);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.sources);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.rendered);
    }
}

pub static GDRecolorizer_EMPTY: crate::JavaStatic<Option<Rc<RefCell<GDRecolorizer>>>> = crate::JavaStatic::new(|| GDRecolorizer::new());

impl GDRecolorizer {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct() -> Self {
        let mut this = Self {
            rules: Vec::new(),
            sources: Vec::new(),
            rendered: None,
        };
        this.rendered = HashMap::new();
        this.rules = vec![None; (0) as usize];
        this.sources = vec![vec![None; (0) as usize]; (0) as usize];
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct())))
    }
    

    pub fn new_struct3(mut previous: Option<Rc<RefCell<GDRecolorizer>>>, mut sources: Vec<Vec<Option<Rc<RefCell<GDWorldImage>>>>>, mut rule: Option<Rc<RefCell<Rule>>>) -> Self {
        let mut this = Self {
            rules: Vec::new(),
            sources: Vec::new(),
            rendered: None,
        };
        this.rendered = HashMap::new();
        this.sources = sources.clone();
        this.rules = { let java_value = (vec![None; ((({ let java_field = jcall!(previous).rules.clone(); java_field }).len() as i32) + 1) as usize]).clone(); java_value };
        
                { let java_copy_source = ({ let java_field = jcall!(previous).rules.clone(); java_field })[(0) as usize..(0 + (({ let java_field = jcall!(previous).rules.clone(); java_field }).len() as i32)) as usize].to_vec(); let java_copy_start = (0) as usize; let java_copy_end = java_copy_start + java_copy_source.len(); this.rules[java_copy_start..java_copy_end].clone_from_slice(&java_copy_source); };
        { let java_index = ((({ let java_field = jcall!(previous).rules.clone(); java_field }).len() as i32)) as usize; this.rules[java_index] = rule.clone(); };
        this
    }

    pub fn new3(mut previous: Option<Rc<RefCell<GDRecolorizer>>>, mut sources: Vec<Vec<Option<Rc<RefCell<GDWorldImage>>>>>, mut rule: Option<Rc<RefCell<Rule>>>) -> Option<Rc<RefCell<Self>>> {
        Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct3(previous, sources, rule))))
    }
    

    pub fn apply(mut pixels: Vec<i32>, mut rules: Vec<Option<Rc<RefCell<Rule>>>>) {
        let mut pixel: Option<Rc<RefCell<Hsl>>> = Hsl::new(0);
        for i in (0..(pixels.len() as i32)) {
            let mut color: i32 = pixels[(i) as usize].clone();
            if (((((color) as u32) >> (24)) as i32)) == 0 {
                continue;
            }
            jcall!(pixel).set(color.clone());
            for j in (0..=(rules.len() as i32) - 1).rev() {
                if jcall!(rules[(j) as usize]).matches(pixel.clone()) {
                    pixels[(i) as usize] = (color & 0xff000000_u32 as i32) | jcall!(rules[(j) as usize]).rgb(pixel.clone());
                    break;
                }
            }
        }
    }
    

    pub fn frame(&mut self, mut animation: i32, mut frame: i32) -> Option<Rc<RefCell<GDWorldImage>>> {
        let mut frames: Vec<Option<Rc<RefCell<GDWorldImage>>>> = self.sources[((0).max((animation).min((self.sources.len() as i32) - 1))) as usize].clone();
        let mut source: Option<Rc<RefCell<GDWorldImage>>> = frames[({ let x = (frame) as i32; let y = ((frames.len() as i32)) as i32; let r = x.wrapping_rem(y); let adjust = r != 0 && (x ^ y) < 0; (if adjust { r + y } else { r }) }) as usize].clone();
        if !jcall!(self.rendered).containsKey(crate::java::lang::JavaSelf::java_box_reference(source.clone())) {
            let mut image: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>> = jcall!(source).getSource();
            let mut width: i32 = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(image)) };
            let mut height: i32 = { let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(image)) };
            let mut pixels: Vec<i32> = vec![0; (width * height) as usize];
            jcall!(image).getRGB(pixels.clone(), 0, width.clone(), 0, 0, width.clone(), height.clone());
            GDRecolorizer::apply(pixels.clone(), self.rules.clone());
            let mut mapped: Option<Rc<RefCell<GDWorldImage>>> = GDWorldImage::new1_Image(image.clone());
            jcall!(mapped).setFrame(pixels.clone());
            jcall!(self.rendered).put(crate::java::lang::JavaSelf::java_box_reference(source.clone()), crate::java::lang::JavaSelf::java_box_reference(mapped.clone()));
        }
        return jcall!(self.rendered).get(crate::java::lang::JavaSelf::java_box_reference(source.clone()));
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            rules: Vec::new(),
            sources: Vec::new(),
            rendered: None,
        }
    }
}

pub struct Hsl {
    pub hue: f64,
    pub saturation: f64,
    pub lightness: f64,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Hsl
impl crate::java::lang::JavaCycles::JavaTrace for Hsl {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
    }
    fn java_clear(&mut self) {
    }
}


impl Hsl {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut color: i32) -> Self {
            let mut java_value = Self::default_struct();
            java_value.init_struct(color);
            java_value
        }

        // The Java constructor on the object (two-phase construction: this is registered)
        pub fn init_struct(&mut self, mut color: i32) {
            let this: &mut Self = self;
            { let java_arguments = (color.clone(),); this.set(java_arguments.0) };
        }

        pub fn new(mut color: i32) -> Option<Rc<RefCell<Self>>> {
            let this = Self::java_self_new(Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::default_struct()))));
            unsafe { &mut *this.as_ref().expect("new object").as_ptr() }.init_struct(color);
            this
        }
        

        pub fn set(&mut self, mut color: i32) {
            let mut r: f64 = (((color >> 16 & 255)) as f64) / 255.0;
            let mut g: f64 = (((color >> 8 & 255)) as f64) / 255.0;
            let mut b: f64 = (((color & 255)) as f64) / 255.0;
            let mut high: f64 = (r).max((g).max(b));
            let mut low: f64 = (r).min((g).min(b));
            let mut range: f64 = high - low;
            self.lightness = (high + low) / 2.0;
            if range == 0.0 {
                self.hue = 0.0;
                self.saturation = 0.0;
            } else {
                self.saturation = range / ((if self.lightness > 0.5 { 2.0 - high - low } else { high + low }));
                if high == r {
                    self.hue = (g - b) / range + ((((if g < b { 6 } else { 0 }))) as f64);
                } else if high == g {
                    self.hue = (b - r) / range + 2.0;
                } else {
                    self.hue = (r - g) / range + 4.0;
                }
                self.hue /= 6.0;
            }
        }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " Hsl ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            hue: 0.0,
            saturation: 0.0,
            lightness: 0.0,
        }
    }
}

pub struct Rule {
    pub from: Option<Rc<RefCell<Hsl>>>,
    pub to: Option<Rc<RefCell<Hsl>>>,
    pub hueScope: f64,
    pub saturationScope: f64,
    pub lightnessScope: f64,
}
// Java garbage collection of cycles (java/lang/JavaCycles.rs): the references of Rule
impl crate::java::lang::JavaCycles::JavaTrace for Rule {
    fn java_trace(&self, visit: &mut dyn FnMut(usize)) {
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.from, visit);
        crate::java::lang::JavaCycles::JavaField::java_trace_field(&self.to, visit);
    }
    fn java_clear(&mut self) {
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.from);
        crate::java::lang::JavaCycles::JavaField::java_clear_field(&mut self.to);
    }
}


impl Rule {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut from: i32, mut to: i32, mut hue: f64, mut saturation: f64, mut lightness: f64) -> Self {
            let mut this = Self {
            from: None,
            to: None,
            hueScope: 0.0,
            saturationScope: 0.0,
            lightnessScope: 0.0,
            };
            this.from = Hsl::new(from.clone());
            this.to = Hsl::new(to.clone());
            this.hueScope = { let java_value = (((0) as f64).max((hue / 360.0) as f64)).clone(); java_value };
            this.saturationScope = { let java_value = (((0) as f64).max((saturation / 100.0) as f64)).clone(); java_value };
            this.lightnessScope = { let java_value = (((0) as f64).max((lightness / 100.0) as f64)).clone(); java_value };
            this
        }

        pub fn new(mut from: i32, mut to: i32, mut hue: f64, mut saturation: f64, mut lightness: f64) -> Option<Rc<RefCell<Self>>> {
            Some(crate::java::lang::JavaCycles::java_new(RefCell::new(Self::new_struct(from, to, hue, saturation, lightness))))
        }
        

        pub fn clamp(mut value: f64) -> f64 {
            return ((0) as f64).max((((1) as f64).min((value) as f64)) as f64);
        }
        

        pub fn wrap(mut value: f64) -> f64 {
            return value - ((value.clone()) as f64).floor();
        }
        

        pub fn matches(&mut self, mut pixel: Option<Rc<RefCell<Hsl>>>) -> bool {
            let mut difference: f64 = Rule::wrap(({ let java_field = jcall!(pixel).hue.clone(); java_field }) - ({ let java_field = jcall!(self.from).hue.clone(); java_field }) + 0.5) - 0.5;
            return ({ let java_value = ({ let java_value = (self.hueScope >= 0.5 || (difference.clone()).abs() <= self.hueScope); java_value }) && (({ let java_field = jcall!(pixel).saturation.clone(); java_field }) - ({ let java_field = jcall!(self.from).saturation.clone(); java_field })).abs() <= self.saturationScope; java_value }) && (({ let java_field = jcall!(pixel).lightness.clone(); java_field }) - ({ let java_field = jcall!(self.from).lightness.clone(); java_field })).abs() <= self.lightnessScope;
        }
        

        pub fn rgb(&mut self, mut pixel: Option<Rc<RefCell<Hsl>>>) -> i32 {
            let mut hue: f64 = 360.0 * ((if ({ let java_field = jcall!(pixel).saturation.clone(); java_field }) == 0.0 { ({ let java_field = jcall!(self.to).hue.clone(); java_field }).clone() } else { Rule::wrap(({ let java_field = jcall!(pixel).hue.clone(); java_field }) - ({ let java_field = jcall!(self.from).hue.clone(); java_field }) + ({ let java_field = jcall!(self.to).hue.clone(); java_field })) }));
            let mut saturation: f64 = (if ({ let java_field = jcall!(pixel).lightness.clone(); java_field }) > 0.999 { ({ let java_field = jcall!(self.to).saturation.clone(); java_field }).clone() } else { Rule::clamp(({ let java_field = jcall!(pixel).saturation.clone(); java_field }) + ({ let java_field = jcall!(self.to).saturation.clone(); java_field }) - ({ let java_field = jcall!(self.from).saturation.clone(); java_field })) });
            let mut lightness: f64 = Rule::clamp(({ let java_field = jcall!(pixel).lightness.clone(); java_field }) + ({ let java_field = jcall!(self.to).lightness.clone(); java_field }) - ({ let java_field = jcall!(self.from).lightness.clone(); java_field }));
            return ({ let java_value = ({ let java_value = GDInstructionOperands::GDInstructionOperands::channel(hue.clone(), saturation.clone(), lightness.clone(), 0) << 16; java_value }) | GDInstructionOperands::GDInstructionOperands::channel(hue.clone(), saturation.clone(), lightness.clone(), 8) << 8; java_value }) | GDInstructionOperands::GDInstructionOperands::channel(hue.clone(), saturation.clone(), lightness.clone(), 4);
        }
}

