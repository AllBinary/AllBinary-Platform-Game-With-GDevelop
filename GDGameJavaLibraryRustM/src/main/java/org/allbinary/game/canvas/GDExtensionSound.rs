// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::media::audio::CompositeSound::CompositeSound;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Literal audio referenced only by extension events has no scene-specific factory. 
pub struct GDExtensionSound {
    pub base: CompositeSound,
}


impl GDExtensionSound {
    

    pub fn new_struct(mut fileName: String) -> Self {
        let mut this = Self {
            base: CompositeSound::new_struct(format!("{}{}", String::from("resource:/wav/"), fileName)),
        };
        // super(...) is in the struct literal above
        this
    }

    pub fn new(mut fileName: String) -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct(fileName)))))
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::media::audio::SoundInterface::SoundInterface>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::media::audio::SoundInterface::SoundInterface>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::Runnable>(crate::java::lang::JavaSelf::java_self_address(value), &(reference.clone() as Rc<RefCell<dyn crate::Runnable>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDExtensionSound CompositeSound Sound ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::media::audio::Sound::SoundDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::media::audio::Sound::SoundDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDExtensionSound CompositeSound Sound ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn>>));
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::media::audio::Sound::SoundDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::media::audio::Sound::SoundDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDExtensionSound CompositeSound Sound ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::media::audio::Sound::SoundDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base.base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::media::audio::Sound::SoundDyn>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: CompositeSound::default_struct(),
        }
    }
}
impl std::ops::Deref for GDExtensionSound {
    type Target = CompositeSound;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDExtensionSound {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn for GDExtensionSound {
    fn as_CompositeSound(&self) -> &crate::org::allbinary::media::audio::CompositeSound::CompositeSound { &self.base }
    fn as_CompositeSound_mut(&mut self) -> &mut crate::org::allbinary::media::audio::CompositeSound::CompositeSound { &mut self.base }
}
impl crate::org::allbinary::media::audio::Sound::SoundDyn for GDExtensionSound {
    fn as_Sound(&self) -> &crate::org::allbinary::media::audio::Sound::Sound { &self.base.base }
    fn as_Sound_mut(&mut self) -> &mut crate::org::allbinary::media::audio::Sound::Sound { &mut self.base.base }
}
impl crate::org::allbinary::media::audio::SoundInterface::SoundInterface for GDExtensionSound {
    fn getResource(&mut self) -> String { crate::org::allbinary::media::audio::Sound::Sound::getResource(crate::org::allbinary::media::audio::Sound::SoundDyn::as_Sound_mut(self)) }
    fn getPlayerP(&mut self) -> Option<Rc<RefCell<dyn crate::javax::microedition::media::Player::Player>>> { crate::org::allbinary::media::audio::Sound::Sound::getPlayerP(crate::org::allbinary::media::audio::Sound::SoundDyn::as_Sound_mut(self)) }
    fn init(&mut self) { crate::org::allbinary::media::audio::CompositeSound::CompositeSound::init(crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn::as_CompositeSound_mut(self)) }
}
impl crate::Runnable for GDExtensionSound {
    fn run(&mut self) { crate::org::allbinary::media::audio::Sound::Sound::run(crate::org::allbinary::media::audio::Sound::SoundDyn::as_Sound_mut(self)) }
}


