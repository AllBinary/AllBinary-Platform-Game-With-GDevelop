// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::java::io::File::File;
use crate::java::io::IOException::IOException;
use crate::org::allbinary::logic::io::file::AbFileSystem::AbFileSystem;
use crate::org::allbinary::logic::io::file::FileSystem::FileSystem;
use crate::java::lang::Character::*;
use super::GDDirectories::GDDirectories;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

// Native host opt-in. Only single folder names under existing, trusted roots are writable. 
pub struct GDNativeDirectories {
    pub base: GDDirectories,
    pub desktop: Option<Rc<RefCell<File>>>,
    pub documents: Option<Rc<RefCell<File>>>,
}


impl GDNativeDirectories {
    

    pub fn installConfigured() {
        let mut root: String = match .as_str() { "os.name" => match std::env::consts::OS { "windows" => "Windows", "linux" => "Linux", "macos" => "Mac OS X", other => other }.to_string(), "os.arch" => std::env::consts::ARCH.to_string(), "user.home" => std::env::var("USERPROFILE").or_else(|_| std::env::var("HOME")).unwrap_or_default(), java_other => crate::java::lang::SystemProperties::java_system_get_property(java_other).unwrap_or_default() };
        if root.is_empty() {
            return;
        }
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            GDDirectories::install(GDNativeDirectories::new(File::new1(root.clone())).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDDirectories::GDDirectoriesDyn>>));
        })) {
            Ok(_) => {}
            Err(invalidRoot) => {
            let invalidRoot: String = crate::java::lang::Exception::java_panic_message(&invalidRoot);

            GDDirectories::install(GDDirectories::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDDirectories::GDDirectoriesDyn>>));
            }
        }
    }
    

    pub fn new_struct(mut root: Option<Rc<RefCell<File>>>) -> Self {
        let mut this = Self {
            base: GDDirectories::new_struct(),
            desktop: None,
            documents: None,
        };
        let mut approved: Option<Rc<RefCell<File>>> = GDNativeDirectories::existing(root.clone());
        this.desktop = { let java_value = (GDNativeDirectories::existing(File::new2(approved.clone(), String::from("Desktop")))).clone(); java_value };
        this.documents = { let java_value = (GDNativeDirectories::existing(File::new2(approved.clone(), String::from("Documents")))).clone(); java_value };
        this
    }

    pub fn new(mut root: Option<Rc<RefCell<File>>>) -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct(root)))))
    }
    

    // throws IOException
    pub fn existing(mut directory: Option<Rc<RefCell<File>>>) -> Option<Rc<RefCell<File>>> {
        if ({ let java_value = ({ let java_value = ({ let java_value = !jcall!(directory).isAbsolute(); java_value }) || crate::java::lang::JavaSelf::java_is_null(&(jcall!(directory).getParentFile())); java_value }) || !jcall!(AbFileSystem::getInstance()).isDirectory({ let java_argument = jcall!(directory).getPath(); java_argument }); java_value }) || !{ let java_receiver = directory.clone(); let java_arguments = ({ let java_argument = jcall!(directory).getCanonicalFile(); java_argument },); let java_result = jcall!(java_receiver).equals(java_arguments.0); java_result } {
            panic!("{:?}", format!("{}: {:?}", "IOException", (String::from("Expected an existing, canonical directory"))));
        }
        return directory.clone();
    }
    

    pub fn desktopPath(&mut self) -> String {
        return jcall!(self.desktop).getPath();
    }
    

    pub fn documentsPath(&mut self) -> String {
        return jcall!(self.documents).getPath();
    }
    

    pub fn validLeaf(mut name: String) -> bool {
        if ({ let java_value = ({ let java_value = name.is_empty() || (name.chars().count() as i32) > 255; java_value }) || !(name == name.trim().to_string()); java_value }) || name.ends_with(&String::from(".")) {
            return false;
        }
        for index in (0..(name.chars().count() as i32)) {
            let mut c: char = name.chars().nth((index.clone()) as usize).unwrap();
            if !(c.clone()).is_alphanumeric() && c != ' ' && c != '_' && c != '-' && c != '.' {
                return false;
            }
        }
        let mut dot: i32 = name.find('.').map(|index| index as i32).unwrap_or(-1);
        let mut base: String = jcall!(((if dot < 0 { name.clone() } else { name[(0) as usize..(dot) as usize].to_string() }))).trim();
        if ({ let java_value = ({ let java_value = ({ let java_value = base.is_empty() || base.eq_ignore_ascii_case(&String::from("con")); java_value }) || base.eq_ignore_ascii_case(&String::from("prn")); java_value }) || base.eq_ignore_ascii_case(&String::from("aux")); java_value }) || base.eq_ignore_ascii_case(&String::from("nul")) {
            return false;
        }
        return ({ let java_value = ({ let java_value = (base.chars().count() as i32) != 4; java_value }) || !(base.chars().nth((3) as usize).unwrap()).is_ascii_digit(); java_value }) || (({ let java_value = !jcall!(base).regionMatches(true, 0, String::from("com"), 0, 3); java_value }) && !jcall!(base).regionMatches(true, 0, String::from("lpt"), 0, 3));
    }
    

    pub fn makeDirectory(&mut self, mut path: String) -> bool {
        let java_try_result = match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut parent: Option<Rc<RefCell<File>>> = None;
            if path.starts_with(&format!("{}{}", self.desktopPath(), ({ let java_value = FileSystem::PathDelimiter(); java_value }))) {
                parent = self.desktop.clone();
            } else if path.starts_with(&format!("{}{}", self.documentsPath(), ({ let java_value = FileSystem::PathDelimiter(); java_value }))) {
                parent = self.documents.clone();
            } else {
                return Some(false);
            }
            let mut leaf: String = path[(jcall!({ let receiver = jcall!(parent).getPath(); receiver }).length() + 1) as usize..].to_string();
            if !GDNativeDirectories::validLeaf(leaf.clone()) {
                return Some(false);
            }
            let mut child: Option<Rc<RefCell<File>>> = File::new2({ let java_argument = GDNativeDirectories::existing(parent.clone()); java_argument }, leaf.clone());
            if ({ let java_value = !{ let java_receiver = child.clone(); let java_arguments = ({ let java_argument = jcall!(child).getCanonicalFile(); java_argument },); let java_result = jcall!(java_receiver).equals(java_arguments.0); java_result }; java_value }) || jcall!(AbFileSystem::getInstance()).isDirectoryOrFile({ let java_argument = jcall!(child).getPath(); java_argument }) {
                return Some(false);
            }
            return Some(jcall!(child).mkdir());
        })) {
            Ok(java_return) => java_return,
            Err(invalidDirectory) => {
            let invalidDirectory: String = crate::java::lang::Exception::java_panic_message(&invalidDirectory);

            return false;
            None
            }
        };if let Some(java_return) = java_try_result { return java_return; }unreachable!("try statement")
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDNativeDirectories GDDirectories ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::canvas::GDDirectories::GDDirectoriesDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDDirectories::GDDirectoriesDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDNativeDirectories GDDirectories ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::canvas::GDDirectories::GDDirectoriesDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::canvas::GDDirectories::GDDirectoriesDyn>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: GDDirectories::default_struct(),
            desktop: None,
            documents: None,
        }
    }
}
impl std::ops::Deref for GDNativeDirectories {
    type Target = GDDirectories;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for GDNativeDirectories {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::canvas::GDDirectories::GDDirectoriesDyn for GDNativeDirectories {
    fn as_GDDirectories(&self) -> &crate::org::allbinary::game::canvas::GDDirectories::GDDirectories { &self.base }
    fn as_GDDirectories_mut(&mut self) -> &mut crate::org::allbinary::game::canvas::GDDirectories::GDDirectories { &mut self.base }
    fn desktopPath(&mut self) -> String { Self::desktopPath(self) }
    fn documentsPath(&mut self) -> String { Self::documentsPath(self) }
    fn makeDirectory(&mut self, mut path: String) -> bool { Self::makeDirectory(self, path) }
}


