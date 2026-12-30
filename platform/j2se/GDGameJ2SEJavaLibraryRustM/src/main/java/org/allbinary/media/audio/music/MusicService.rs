// Generated Code Do Not Modify
// package org.allbinary.media.audio.music
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use super::BaseMusicService::BaseMusicService;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct MusicService {
    pub base: BaseMusicService,
}


impl MusicService {

    pub fn new_struct() -> Self {
        let mut this = Self {
            base: BaseMusicService::new_struct(),
        };
        this
    }

    pub fn new() -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " MusicService BaseMusicService ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::media::audio::music::BaseMusicService::BaseMusicServiceDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::media::audio::music::BaseMusicService::BaseMusicServiceDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " MusicService BaseMusicService ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::media::audio::music::BaseMusicService::BaseMusicServiceDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::media::audio::music::BaseMusicService::BaseMusicServiceDyn>>));
        }
        this
    }
}
impl std::ops::Deref for MusicService {
    type Target = BaseMusicService;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for MusicService {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::media::audio::music::BaseMusicService::BaseMusicServiceDyn for MusicService {
    fn as_BaseMusicService(&self) -> &crate::org::allbinary::media::audio::music::BaseMusicService::BaseMusicService { &self.base }
    fn as_BaseMusicService_mut(&mut self) -> &mut crate::org::allbinary::media::audio::music::BaseMusicService::BaseMusicService { &mut self.base }
}


