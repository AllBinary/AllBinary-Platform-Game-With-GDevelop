// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::logic::io::file::FileSystem::FileSystem;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Host capability for the synchronous, single-directory GDevelop action. 
pub struct GDDirectories {
}

pub static GDDirectories_OK: crate::JavaStatic<String> = crate::JavaStatic::new(|| String::from("ok"));
pub static GDDirectories_ERROR: crate::JavaStatic<String> = crate::JavaStatic::new(|| String::from("error"));
pub static mut GDDirectories_service: std::cell::LazyCell<Option<Rc<RefCell<dyn GDDirectoriesDyn>>>> = std::cell::LazyCell::new(|| GDDirectories::new().map(|reference| reference as Rc<RefCell<dyn GDDirectoriesDyn>>));

impl GDDirectories {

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
    

    pub fn install(mut service: Option<Rc<RefCell<dyn GDDirectoriesDyn>>>) {
        unsafe { *GDDirectories_service = service.clone() };
    }
    

    pub fn getInstance() -> Option<Rc<RefCell<dyn GDDirectoriesDyn>>> {
        return unsafe { GDDirectories_service.clone() }.clone();
    }
    

    pub fn desktopPath(&mut self) -> String {
        return FileSystem::DesktopPath();
    }
    

    pub fn documentsPath(&mut self) -> String {
        return String::from("");
    }
    

    pub fn makeDirectory(&mut self, mut path: String) -> bool {
        return false;
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
        }
    }
}
pub trait GDDirectoriesDyn: std::any::Any {
    fn as_GDDirectories(&self) -> &GDDirectories;
    fn as_GDDirectories_mut(&mut self) -> &mut GDDirectories;
    fn desktopPath(&mut self) -> String { GDDirectories::desktopPath(self.as_GDDirectories_mut()) }
    fn documentsPath(&mut self) -> String { GDDirectories::documentsPath(self.as_GDDirectories_mut()) }
    fn makeDirectory(&mut self, mut path: String) -> bool { GDDirectories::makeDirectory(self.as_GDDirectories_mut(), path) }
}
impl GDDirectoriesDyn for GDDirectories {
    fn as_GDDirectories(&self) -> &GDDirectories { self }
    fn as_GDDirectories_mut(&mut self) -> &mut GDDirectories { self }
}


