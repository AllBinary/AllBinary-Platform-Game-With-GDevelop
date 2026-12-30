// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::gdevelop::extensions::builtin::sprite::GDParticleSystemParticleEmitterObject::GDParticleSystemParticleEmitterObject;
use crate::org::allbinary::gdevelop::extensions::builtin::sprite::GDSpriteObject::GDSpriteObject;
use crate::org::allbinary::gdevelop::extensions::builtin::sprite::GDTileMapObject::GDTileMapObject;
use crate::org::json::JSONObject::JSONObject;
use super::GDProjectStrings::GDProjectStrings;
use super::GDObject::GDObject;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDObjectFactory {
    pub SPRITE: String,
    pub TILE_MAP: String,
    pub PARTICLE_SYSTEM_PARTICLE_EMITTER: String,
}

pub static GDObjectFactory_instance: crate::JavaStatic<Option<Rc<RefCell<dyn GDObjectFactoryDyn>>>> = crate::JavaStatic::new(|| GDObjectFactory::new().map(|reference| reference as Rc<RefCell<dyn GDObjectFactoryDyn>>));

impl GDObjectFactory {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }

    pub fn new_struct() -> Self {
        let mut this = Self {
            SPRITE: String::new(),
            TILE_MAP: String::new(),
            PARTICLE_SYSTEM_PARTICLE_EMITTER: String::new(),
        };
        this.SPRITE = String::from("Sprite");
        this.TILE_MAP = String::from("TileMap::TileMap");
        this.PARTICLE_SYSTEM_PARTICLE_EMITTER = String::from("ParticleSystem::ParticleEmitter");
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<dyn GDObjectFactoryDyn>>> {
        return GDObjectFactory_instance.with(Clone::clone).clone();
    }
    

    pub fn create(&mut self, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Option<Rc<RefCell<dyn crate::org::allbinary::gdevelop::json::GDObject::GDObjectDyn>>> {
        let mut gdProjectStrings: Option<Rc<RefCell<GDProjectStrings>>> = GDProjectStrings::getInstance();
        let mut r#type: String = jcall!(jsonObject).getString(({ let java_field = jcall!(gdProjectStrings).TYPE.clone(); java_field }).clone());
        if (r#type.cmp(&self.SPRITE.clone()) as i32) == 0 {
            return GDSpriteObject::new(self.SPRITE.clone(), jsonObject.clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::gdevelop::json::GDObject::GDObjectDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::gdevelop::json::GDObject::GDObjectDyn>>);
        } else if (r#type.cmp(&self.PARTICLE_SYSTEM_PARTICLE_EMITTER.clone()) as i32) == 0 {
            return GDParticleSystemParticleEmitterObject::new(self.PARTICLE_SYSTEM_PARTICLE_EMITTER.clone(), jsonObject.clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::gdevelop::json::GDObject::GDObjectDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::gdevelop::json::GDObject::GDObjectDyn>>);
        } else if (r#type.cmp(&self.TILE_MAP.clone()) as i32) == 0 {
            return GDTileMapObject::new(self.TILE_MAP.clone(), jsonObject.clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::gdevelop::json::GDObject::GDObjectDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::gdevelop::json::GDObject::GDObjectDyn>>);
        } else {
            return GDObject::new(r#type.clone(), jsonObject.clone()).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::gdevelop::json::GDObject::GDObjectDyn>>);
        }
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            SPRITE: String::new(),
            TILE_MAP: String::new(),
            PARTICLE_SYSTEM_PARTICLE_EMITTER: String::new(),
        }
    }
}
pub trait GDObjectFactoryDyn: std::any::Any {
    fn as_GDObjectFactory(&self) -> &GDObjectFactory;
    fn as_GDObjectFactory_mut(&mut self) -> &mut GDObjectFactory;
    fn create(&mut self, mut jsonObject: Option<Rc<RefCell<JSONObject>>>) -> Option<Rc<RefCell<dyn crate::org::allbinary::gdevelop::json::GDObject::GDObjectDyn>>> { GDObjectFactory::create(self.as_GDObjectFactory_mut(), jsonObject) }
}
impl GDObjectFactoryDyn for GDObjectFactory {
    fn as_GDObjectFactory(&self) -> &GDObjectFactory { self }
    fn as_GDObjectFactory_mut(&mut self) -> &mut GDObjectFactory { self }
}


