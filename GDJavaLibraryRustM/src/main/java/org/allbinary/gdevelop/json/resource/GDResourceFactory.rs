// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.resource
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::gdevelop::json::GDProjectStrings::GDProjectStrings;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::json::JSONObject::JSONObject;
use crate::java::lang::RuntimeException::*;
use super::GDResource::GDResource;
use super::GDBitmapFontResource::GDBitmapFontResource;
use super::GDJsonResource::GDJsonResource;
use super::GDVideoResource::GDVideoResource;
use super::GDFontResource::GDFontResource;
use super::GDAudioResource::GDAudioResource;
use super::GDImageResource::GDImageResource;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDResourceFactory {
    pub logUtil: Option<Rc<RefCell<LogUtil>>>,
    pub KIND: String,
    pub IMAGE: String,
    pub AUDIO: String,
    pub ATLAS: String,
    pub SPINE: String,
    pub MODEL_3D: String,
    pub FONT: String,
    pub VIDEO: String,
    pub JSON: String,
    pub BITMAP_FONT: String,
    pub TILE_MAP: String,
    pub TILE_SET: String,
}

pub static GDResourceFactory_instance: crate::JavaStatic<Option<Rc<RefCell<GDResourceFactory>>>> = crate::JavaStatic::new(|| GDResourceFactory::new());

impl GDResourceFactory {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            logUtil: None,
            KIND: String::new(),
            IMAGE: String::new(),
            AUDIO: String::new(),
            ATLAS: String::new(),
            SPINE: String::new(),
            MODEL_3D: String::new(),
            FONT: String::new(),
            VIDEO: String::new(),
            JSON: String::new(),
            BITMAP_FONT: String::new(),
            TILE_MAP: String::new(),
            TILE_SET: String::new(),
        };
        this.logUtil = LogUtil::getInstance();
        this.KIND = String::from("kind");
        this.IMAGE = String::from("image");
        this.AUDIO = String::from("audio");
        this.ATLAS = String::from("atlas");
        this.SPINE = String::from("spine");
        this.MODEL_3D = String::from("model3D");
        this.FONT = String::from("font");
        this.VIDEO = String::from("video");
        this.JSON = String::from("json");
        this.BITMAP_FONT = String::from("bitmapFont");
        this.TILE_MAP = String::from("tilemap");
        this.TILE_SET = String::from("tileset");
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<GDResourceFactory>>> {
        return GDResourceFactory_instance.with(Clone::clone).clone();
    }
    

    pub fn get(&mut self, mut kind: String) -> String {
        if (self.ATLAS == kind.clone()) {
            return self.ATLAS.clone();
        }
        if (self.SPINE == kind.clone()) {
            return self.SPINE.clone();
        }
        if (self.MODEL_3D == kind.clone()) {
            return self.MODEL_3D.clone();
        }
        if (kind.cmp(&self.IMAGE.clone()) as i32) == 0 {
            return self.IMAGE.clone();
        } else if (kind.cmp(&self.AUDIO.clone()) as i32) == 0 {
            return self.AUDIO.clone();
        } else if (kind.cmp(&self.FONT.clone()) as i32) == 0 {
            return self.FONT.clone();
        } else if (kind.cmp(&self.VIDEO.clone()) as i32) == 0 {
            return self.VIDEO.clone();
        } else if (kind.cmp(&self.JSON.clone()) as i32) == 0 {
            return self.JSON.clone();
        } else if (kind.cmp(&self.TILE_MAP.clone()) as i32) == 0 {
            return self.TILE_MAP.clone();
        } else if (kind.cmp(&self.TILE_SET.clone()) as i32) == 0 {
            return self.TILE_SET.clone();
        } else if (kind.cmp(&self.BITMAP_FONT.clone()) as i32) == 0 {
            return self.BITMAP_FONT.clone();
        } else {
            let mut commonStrings: Option<Rc<RefCell<CommonStrings>>> = CommonStrings::getInstance();
            jcall!(self.logUtil).putF(kind.clone(), crate::java_into_object(String::from(std::any::type_name::<Self>())), ({ let java_field = jcall!(commonStrings).CONSTRUCTOR.clone(); java_field }).clone());
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", (kind.clone())));
        }
    }
    

    pub fn create(&mut self, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Option<Rc<RefCell<GDResource>>> {
        let mut kind: String = { let java_arguments = ({ let java_argument = jcall!(jsonObject).getString(self.KIND.clone()); java_argument },); self.get(java_arguments.0) };
        if kind == self.ATLAS || kind == self.SPINE || kind == self.MODEL_3D {
            return GDResource::new(kind.clone(), jsonObject.clone());
        }
        if kind == self.IMAGE {
            return GDImageResource::new(kind.clone(), jsonObject.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        } else if kind == self.AUDIO {
            return GDAudioResource::new(kind.clone(), jsonObject.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        } else if kind == self.FONT {
            return GDFontResource::new(kind.clone(), jsonObject.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        } else if kind == self.VIDEO {
            return GDVideoResource::new(kind.clone(), jsonObject.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        } else if kind == self.JSON {
            return GDJsonResource::new(kind.clone(), jsonObject.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        } else if kind == self.TILE_MAP {
            return GDJsonResource::new(kind.clone(), jsonObject.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        } else if kind == self.TILE_SET {
            return GDJsonResource::new(kind.clone(), jsonObject.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        } else if kind == self.BITMAP_FONT {
            return GDBitmapFontResource::new(kind.clone(), jsonObject.clone()).map(|reference| Rc::new(RefCell::new(Rc::try_unwrap(reference).ok().expect("new object is not shared").into_inner().base)));
        } else {
            panic!("{:?}", format!("{}: {:?}", "RuntimeException", (kind.clone())));
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDResourceFactory ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            logUtil: None,
            KIND: String::new(),
            IMAGE: String::new(),
            AUDIO: String::new(),
            ATLAS: String::new(),
            SPINE: String::new(),
            MODEL_3D: String::new(),
            FONT: String::new(),
            VIDEO: String::new(),
            JSON: String::new(),
            BITMAP_FONT: String::new(),
            TILE_MAP: String::new(),
            TILE_SET: String::new(),
        }
    }
}

