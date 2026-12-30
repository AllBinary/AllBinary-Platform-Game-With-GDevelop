// 
// AllBinary Open License Version 1 
// Copyright (c) 2026 AllBinary 
//  
// By agreeing to this license you and any business entity you represent are 
// legally bound to the AllBinary Open License Version 1 legal agreement. 
//  
// You may obtain the AllBinary Open License Version 1 legal agreement from 
// AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
//  
// Created By: Travis Berthelot 
//   
// Generated Code Do Not Modify
// package org.allbinary.logic.io.file
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::game::layout::GDScreenshot::GDScreenshot;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::logic::io::path::AbPathData::AbPathData;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::system::os::SystemProperties::SystemProperties;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::string::CommonStrings::CommonStrings;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct FileSystem {
}


impl FileSystem {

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
    

    pub fn PathExists(mut path: String) -> bool {
        return jcall!(AbFileSystem::AbFileSystem::getInstance()).isDirectoryOrFile(path.clone());
    }
    

    pub fn LoadStringFromFileSync(mut path: String) -> String {
        let mut logUtil: Option<Rc<RefCell<LogUtil>>> = LogUtil::getInstance();
        let mut commonStrings: Option<Rc<RefCell<CommonStrings>>> = CommonStrings::getInstance();
        jcall!(logUtil).putF(path.clone(), crate::java::lang::JavaSelf::java_box_reference(commonStrings.clone()), ({ let java_field = jcall!(commonStrings).PROCESS.clone(); java_field }).clone());
        return jcall!(AbFileSystem::AbFileSystem::getInstance()).readAsString(path.clone());
    }
    

    pub fn DirectoryName(mut currentDirPath: String) -> String {
        let mut name: String = jcall!(AbPathData::getInstance()).removeNameFromPath(currentDirPath.clone());
        return name.clone();
    }
    

    pub fn ReadDirectory(mut currentDirPath: String, mut fileList: Vec<String>) -> Vec<String> {
        let mut PAGE_SIZE: i32 = 15;
        let mut logUtil: Option<Rc<RefCell<LogUtil>>> = LogUtil::getInstance();
        let mut commonStrings: Option<Rc<RefCell<CommonStrings>>> = CommonStrings::getInstance();
        let mut stringUtil: Option<Rc<RefCell<StringUtil>>> = StringUtil::getInstance();
        let mut path: String = FileSystem::FixPath(currentDirPath.clone());
        let mut realFilePathAsStringArray: Vec<String> = jcall!(AbFileSystem::AbFileSystem::getInstance()).getFilesAsStringArrayForPath(path.clone());
        if realFilePathAsStringArray.is_empty() {
            return vec![String::new(); (PAGE_SIZE) as usize];
        }
        let mut totalPages: i32 = ((realFilePathAsStringArray.len() as i32) / PAGE_SIZE) + 1;
        fileList = vec![String::new(); (totalPages * PAGE_SIZE) as usize];
        let mut size: i32 = (realFilePathAsStringArray.len() as i32).clone();
        { let java_receiver = logUtil.clone(); let java_arguments = ({ let java_argument = jcall!(StringMaker::new()).append(String::from("FileSystem::ReadDirectory - total files: ")).appendint(size.clone()).toString(); java_argument }, crate::java_into_object(currentDirPath.clone()), ({ let java_field = jcall!(commonStrings).PROCESS.clone(); java_field }).clone(),); jcall!(java_receiver).putF(java_arguments.0, java_arguments.1, java_arguments.2); };
        let mut remainingPageSize: i32 = (fileList.len() as i32) - (realFilePathAsStringArray.len() as i32);
        for index in (size..remainingPageSize) {
            fileList[(index) as usize] = { let java_value = (({ let java_field = jcall!(stringUtil).EMPTY_STRING.clone(); java_field })).clone(); java_value }.clone();
        }
        for index in (0..size) {
            fileList[(index) as usize] = { let java_value = (realFilePathAsStringArray[(index) as usize]).clone(); java_value }.clone();
        }
        return fileList.clone();
    }
    

    pub fn FixPath(mut path: String) -> String {
        if path.ends_with(&({ let java_field = jcall!(CommonSeps::getInstance()).COLON.clone(); java_field }).clone()) {
            return format!("{}{}", path, ({ let java_field = jcall!(FilePathData::FilePathData::getInstance()).SEPARATORCHAR.clone(); java_field }));
        }
        return path.clone();
    }
    

    pub fn DesktopPath() -> String {
        return jcall!(GDScreenshot::getInstance()).desktopPath();
    }
    

    pub fn UserHomePath() -> String {
        return jcall!(SystemProperties::getInstance()).getUserHomePath();
    }
    

    pub fn PathDelimiter() -> char {
        let mut SEPARATOR: char = ({ let java_field = jcall!(FilePathData::FilePathData::getInstance()).SEPARATORCHAR.clone(); java_field }).clone();
        return SEPARATOR.clone();
    }
    

    pub fn ExtensionName(mut fullPath: String) -> String {
        let mut pathData: Option<Rc<RefCell<AbPathData>>> = AbPathData::getInstance();
        let mut name: String = jcall!(pathData).getNameFromPath(fullPath.clone());
        if name.starts_with(&({ let java_field = jcall!(pathData).EXTENSION_SEP.clone(); java_field }).clone()) {
            return ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone();
        } else {
            return jcall!(pathData).getExtensionWithDot(name.clone());
        }
    }
    

    pub fn main(mut args: Vec<String>) {
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
        }
    }
}

