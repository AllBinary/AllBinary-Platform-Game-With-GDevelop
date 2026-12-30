// Generated Code Do Not Modify
// package org.allbinary.game.layer
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::util::HashMap::HashMap;
use crate::javax::microedition::lcdui::Image::Image;
use crate::java::lang::Exception::*;
use super::GDWorldImage::GDWorldImage;
use super::GDGameLayer::GDGameLayer;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// A single optional animation binding per live layer. 
pub struct GDSkeletalSprite {
    pub fractionalMillis: f64,
    pub horizontalAnchor: f32,
    pub verticalAnchor: f32,
}

pub static GDSkeletalSprite_EMPTY: crate::JavaStatic<Option<Rc<RefCell<GDSkeletalSprite>>>> = crate::JavaStatic::new(|| GDSkeletalSprite::new());
pub static GDSkeletalSprite_FACTORIES: crate::JavaStatic<Option<Rc<RefCell<HashMap<crate::JavaObject, crate::JavaObject>>>>> = crate::JavaStatic::new(|| HashMap::new());

impl GDSkeletalSprite {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            fractionalMillis: 0.0,
            horizontalAnchor: 0.0_f32,
            verticalAnchor: 0.0_f32,
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn offsetX(&mut self, mut width: i32) -> i32 {
        return ((((width) as f32) * self.horizontalAnchor) as f32).round() as i32;
    }
    

    pub fn offsetY(&mut self, mut height: i32) -> i32 {
        return ((((height) as f32) * self.verticalAnchor) as f32).round() as i32;
    }
    

    pub fn scaledMillis(&mut self, mut elapsed: i64, mut speed: f32) -> i64 {
        if elapsed <= 0_i64 || speed == 0.0_f32 {
            return 0_i64;
        }
        let mut scaled: f64 = self.fractionalMillis + ((elapsed) as f64) * (((speed) as f64)).abs();
        let mut whole: i64 = ((scaled) as i64);
        self.fractionalMillis = scaled - ((whole) as f64);
        return whole.clone();
    }
    

    pub fn register(mut key: String, mut factory: Option<Rc<RefCell<Factory>>>) {
        jcall!(GDSkeletalSprite_FACTORIES.with(Clone::clone)).put(crate::java_into_object(key.clone()), crate::java::lang::JavaSelf::java_box_reference(factory.clone()));
    }
    

    // throws Exception
    pub fn update(mut layer: Option<Rc<RefCell<dyn crate::org::allbinary::game::layer::GDGameLayer::GDGameLayerDyn>>>, mut key: String, mut millis: i64) {
        if match (&({ let java_field = jcall!(layer).as_GDGameLayer_mut().skeleton.clone(); java_field }), &GDSkeletalSprite_EMPTY.with(Clone::clone)) { (Some(left), Some(right)) => std::ptr::addr_eq(Rc::as_ptr(left), Rc::as_ptr(right)), (None, None) => true, _ => false } {
            let mut factory: Option<Rc<RefCell<Factory>>> = { let java_object = (jcall!(GDSkeletalSprite_FACTORIES.with(Clone::clone)).get(crate::java_into_object(key.clone()))).clone(); java_object.as_ref().and_then(|object| object.borrow().downcast_ref::<Option<Rc<RefCell<Factory>>>>().cloned().expect("ClassCastException")) };
            if crate::java::lang::JavaSelf::java_is_null(&(factory)) {
                panic!("{:?}", format!("{}: {:?}", "IllegalStateException", (format!("{}{}", String::from("Missing skeletal sprite factory "), key))));
            }
            let mut width: i32 = ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }).clone();
            let mut height: i32 = ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }).clone();
            if width <= 0 || height <= 0 {
                return;
            }
            jcall!(layer).as_GDGameLayer_mut().skeleton = jcall!(factory).create(width.clone(), height.clone());
        }
        let mut clip: String = { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field }).clone(); let java_arguments = (({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().animation.clone(); java_field }).clone(),); let java_result = jcall!(java_receiver).getAnimationFromIndex(java_arguments.0); java_result };
        jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().skeleton.clone(); java_field })).setMixDuration(({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().animationMixingDuration.clone(); java_field }).clone());
        let mut pixels: Vec<i32> = { let java_receiver = ({ let java_field = jcall!(layer).as_GDGameLayer_mut().skeleton.clone(); java_field }).clone(); let java_arguments = (clip.clone(), (if ({ let java_field = jcall!(layer).as_GDGameLayer_mut().animationPaused.clone(); java_field }) { ((0) as i64) } else { jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().skeleton.clone(); java_field })).scaledMillis(millis.clone(), ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().timeScale.clone(); java_field }).clone()) }),); let java_result = jcall!(java_receiver).advance(java_arguments.0, java_arguments.1); java_result };
        if (pixels.len() as i32) != 0 {
            if (({ let java_field = jcall!(layer).as_GDGameLayer_mut().worldImage.clone(); java_field }).len() as i32) == 0 {
                let mut first: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>> = Image::createRGBImage(pixels.clone(), ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().width.clone(); java_field }).clone(), ({ let java_field = jcall!(({ let java_field = jcall!(layer).as_GDGameLayer_mut().gdObject.clone(); java_field })).as_GDObject_mut().height.clone(); java_field }).clone(), true);
                jcall!(layer).as_GDGameLayer_mut().worldImage = vec![GDWorldImage::new1_Image(first.clone())];
            }
            jcall!(jcall!(layer).as_GDGameLayer_mut().worldImage[(0) as usize]).setFrame(pixels.clone());
        }
    }
    

    pub fn setMixDuration(&mut self, mut seconds: f32) {
    }
    

    // throws Exception
    pub fn advance(&mut self, mut clip: String, mut millis: i64) -> Vec<i32> {
        return vec![0; (0) as usize];
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            fractionalMillis: 0.0,
            horizontalAnchor: 0.0_f32,
            verticalAnchor: 0.0_f32,
        }
    }
}

pub struct Factory {
}


impl Factory {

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
        

        // throws Exception
        pub fn create(&mut self, mut width: i32, mut height: i32) -> Option<Rc<RefCell<GDSkeletalSprite>>> {
            return GDSkeletalSprite_EMPTY.with(Clone::clone).clone();
        }
}

pub struct Texture {
    pub width: i32,
    pub height: i32,
    pub pixels: Vec<i32>,
}


impl Texture {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
        

        pub fn new_struct(mut asset: String) -> Self {
            let mut this = Self {
            width: 0,
            height: 0,
            pixels: Vec::new(),
            };
            let mut source: Option<Rc<RefCell<dyn crate::javax::microedition::lcdui::Image::ImageDyn>>> = GDWorldImage::load(asset.clone());
            this.width = { let java_value = ({ let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getWidth(jcall!(source)) }).clone(); java_value };
            this.height = { let java_value = ({ let java_arguments = (); crate::javax::microedition::lcdui::Image::ImageDyn::getHeight(jcall!(source)) }).clone(); java_value };
            this.pixels = vec![0; (this.width * this.height) as usize];
            jcall!(source).getRGB(this.pixels.clone(), 0, this.width.clone(), 0, 0, this.width.clone(), this.height.clone());
            this
        }

        pub fn new(mut asset: String) -> Option<Rc<RefCell<Self>>> {
            Some(Rc::new(RefCell::new(Self::new_struct(asset))))
        }
}

