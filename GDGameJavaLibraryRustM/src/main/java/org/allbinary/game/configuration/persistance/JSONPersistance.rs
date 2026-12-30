//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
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
// package org.allbinary.game.configuration.persistance
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
// use crate::java::io::ByteArrayInputStream::ByteArrayInputStream;
// use crate::java::io::ByteArrayOutputStream::ByteArrayOutputStream;
use crate::java::io::DataInputStream::DataInputStream;
use crate::java::io::DataOutputStream::DataOutputStream;
use crate::javax::microedition::rms::RecordEnumeration::RecordEnumeration;
use crate::javax::microedition::rms::RecordStore::RecordStore;
use crate::org::allbinary::TsUtil::TsUtil;
use crate::org::allbinary::logic::string::StringMaker::StringMaker;
use crate::org::allbinary::logic::math::SmallIntegerSingletonFactory::SmallIntegerSingletonFactory;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::logic::system::security::licensing::AbeClientInformationInterface::AbeClientInformationInterface;
use crate::java::lang::Exception::*;
use super::BasicPersitance::BasicPersitance;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

fn java_string_hash(text: &str) -> i32 {
    text.chars().fold(0i32, |hash, character| hash.wrapping_mul(31).wrapping_add(character as i32))
}

pub struct JSONPersistance {
    pub base: BasicPersitance,
    pub tsUtil: Option<Rc<RefCell<TsUtil>>>,
}

pub static JSONPersistance_JSON_: crate::JavaStatic<String> = crate::JavaStatic::new(|| String::from("JSON "));

impl JSONPersistance {
    

    pub fn new_struct(mut recordId: String) -> Self {
        let mut this = Self {
            base: BasicPersitance::new_struct(recordId.clone()),
            tsUtil: None,
        };
        this.tsUtil = TsUtil::getInstance();
        // super(...) is in the struct literal above
        this
    }

    pub fn new(mut recordId: String) -> Option<Rc<RefCell<Self>>> {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct(recordId)))))
    }
    

    pub fn getRecordId(&mut self, mut client: Option<Rc<RefCell<dyn AbeClientInformationInterface>>>) -> String {
        return JSONPersistance::recordName({ let java_argument = { let java_arguments = (client.clone(),); self.base.getRecordId(java_arguments.0) }; java_argument });
    }
    

    pub fn recordName(mut fullName: String) -> String {
        if (fullName.chars().count() as i32) <= 32 {
            return fullName.clone();
        }
        let mut suffix: String = format!("{:x}", (java_string_hash(&fullName)) as i32);
        return format!("{}{}", format!("{}{}", fullName[(0) as usize..(31 - (suffix.chars().count() as i32)) as usize].to_string(), String::from("_")), suffix);
    }
    

    // throws Exception
    pub fn loadAll(&mut self, mut abeClientInformation: Option<Rc<RefCell<dyn AbeClientInformationInterface>>>) {
        self.loadAll2(abeClientInformation.clone(), 1);
    }
    

    // throws Exception
    // Java overloaded method: Rust needs a different name
    pub fn loadAll2(&mut self, mut abeClientInformation: Option<Rc<RefCell<dyn AbeClientInformationInterface>>>, mut size: i32) {
        let mut recordStore: Option<Rc<RefCell<dyn crate::javax::microedition::rms::RecordStore::RecordStoreDyn>>> = RecordStore::openRecordStore({ let java_argument = self.getRecordId(abeClientInformation.clone()); java_argument }, true);
        let mut recordEnum: Option<Rc<RefCell<dyn RecordEnumeration>>> = { use crate::org::microemu::util::RecordStoreImpl::RecordStoreImpl; let receiver = (recordStore).clone(); if let Some(store) = crate::java::lang::JavaSelf::java_interface_cast::<RecordStoreImpl, _>(&receiver) { RecordStoreImpl::enumerateRecordsOnReference(Some(store), unsafe { crate::org::allbinary::game::configuration::persistance::NullRecordFilter::NullRecordFilter_NULL_RECORD_FILTER.clone() }.clone().map(|reference| reference as Rc<RefCell<dyn crate::javax::microedition::rms::RecordFilter::RecordFilter>>), crate::org::allbinary::game::configuration::persistance::NullRecordComparator::NullRecordComparator_NULL_RECORD_COMPARATOR.with(Clone::clone).clone().map(|reference| reference as Rc<RefCell<dyn crate::javax::microedition::rms::RecordComparator::RecordComparator>>), true) } else { jcall!(receiver).enumerateRecords(unsafe { crate::org::allbinary::game::configuration::persistance::NullRecordFilter::NullRecordFilter_NULL_RECORD_FILTER.clone() }.clone().map(|reference| reference as Rc<RefCell<dyn crate::javax::microedition::rms::RecordFilter::RecordFilter>>), crate::org::allbinary::game::configuration::persistance::NullRecordComparator::NullRecordComparator_NULL_RECORD_COMPARATOR.with(Clone::clone).clone().map(|reference| reference as Rc<RefCell<dyn crate::javax::microedition::rms::RecordComparator::RecordComparator>>), true) } };
        { let java_receiver = self.logUtil.clone(); let java_arguments = ({ let java_argument = jcall!(StringMaker::new()).append(({ let java_field = jcall!(self.persistanceStrings).NUMBER_OF_RECORDS.clone(); java_field }).clone()).appendint(jcall!(recordEnum).numRecords()).toString(); java_argument }, crate::java_into_object(String::from(std::any::type_name::<Self>())), ({ let java_field = jcall!(self.persistanceStrings).LOAD_ALL.clone(); java_field }).clone(),); jcall!(java_receiver).putF(java_arguments.0, java_arguments.1, java_arguments.2); };
        let mut smallIntegerSingletonFactory: Option<Rc<RefCell<SmallIntegerSingletonFactory>>> = SmallIntegerSingletonFactory::getInstance();
        let mut stringBuffer: Option<Rc<RefCell<StringMaker>>> = StringMaker::new();
        let mut byteArrayInputStream: Option<Rc<RefCell<dyn crate::java::io::InputStream::InputStreamDyn>>> = None;
        let mut inputStream: Option<Rc<RefCell<DataInputStream>>> = None;
        let mut value: String = String::new();
        let mut id: i32 = 0;
        while jcall!(recordEnum).hasNextElement() {
            id = { let java_value = (jcall!(recordEnum).nextRecordId()).clone(); java_value };
            { let java_receiver = stringBuffer.clone(); let java_arguments = (0, jcall!(stringBuffer).length(),); jcall!(java_receiver).delete(java_arguments.0, java_arguments.1); };
            { let java_receiver = self.logUtil.clone(); let java_arguments = ({ let java_argument = jcall!(stringBuffer).append(JSONPersistance_JSON_.with(Clone::clone).clone()).append(({ let java_field = jcall!(self.persistanceStrings).LOADING_ID.clone(); java_field }).clone()).appendint(id.clone()).toString(); java_argument }, crate::java_into_object(String::from(std::any::type_name::<Self>())), ({ let java_field = jcall!(self.persistanceStrings).LOAD_ALL.clone(); java_field }).clone(),); jcall!(java_receiver).putF(java_arguments.0, java_arguments.1, java_arguments.2); };
            byteArrayInputStream = { let java_value = (crate::java::io::InputStream::InputStream::new1({ let java_argument = jcall!(self.tsUtil).getRecord(crate::java::lang::JavaSelf::java_box_reference(recordStore.clone()), id.clone()); java_argument }).map(|reference| reference as Rc<RefCell<dyn crate::java::io::InputStream::InputStreamDyn>>)).clone(); java_value };
            inputStream = DataInputStream::new(byteArrayInputStream.clone());
            for index in (0..size) {
                value = { let java_value = (jcall!(inputStream).readUTF()).clone(); java_value };
                jcall!(self.logUtil).putF(value.clone(), crate::java_into_object(String::from(std::any::type_name::<Self>())), ({ let java_field = jcall!(self.persistanceStrings).LOAD_ALL.clone(); java_field }).clone());
                { let java_arguments = (crate::java_into_object(value.clone()),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.valueList), java_arguments.0) };
            }
            { let java_arguments = ({ let java_argument = crate::java_into_object(jcall!(smallIntegerSingletonFactory).getAt(id.clone())); java_argument },); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(self.idList), java_arguments.0) };
        }
        jcall!(recordStore).closeRecordStore();
    }
    

    // throws Exception
    pub fn save(&mut self, mut abeClientInformation: Option<Rc<RefCell<dyn AbeClientInformationInterface>>>, mut stringAsJSON: String) {
        { let java_receiver = self.logUtil.clone(); let java_arguments = ({ let java_argument = jcall!(StringMaker::new()).append(JSONPersistance_JSON_.with(Clone::clone).clone()).append(({ let java_field = jcall!(self.persistanceStrings).SAVING.clone(); java_field }).clone()).append(stringAsJSON.clone()).toString(); java_argument }, crate::java_into_object(String::from(std::any::type_name::<Self>())), ({ let java_field = jcall!(self.commonStrings).SAVE.clone(); java_field }).clone(),); jcall!(java_receiver).putF(java_arguments.0, java_arguments.1, java_arguments.2); };
        let mut recordStore: Option<Rc<RefCell<dyn crate::javax::microedition::rms::RecordStore::RecordStoreDyn>>> = RecordStore::openRecordStore({ let java_argument = self.getRecordId(abeClientInformation.clone()); java_argument }, true);
        let mut byteArrayOutputStream: Option<Rc<RefCell<crate::java::io::OutputStream::OutputStream>>> = crate::java::io::OutputStream::OutputStream::new();
        let mut outputStream: Option<Rc<RefCell<DataOutputStream>>> = DataOutputStream::new(byteArrayOutputStream.clone());
        jcall!(outputStream).writeUTF((stringAsJSON).clone() /* as String */);
        let mut savedGameBytes: Vec<i8> = jcall!(byteArrayOutputStream).toByteArray();
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            let mut records: Option<Rc<RefCell<dyn RecordEnumeration>>> = { use crate::org::microemu::util::RecordStoreImpl::RecordStoreImpl; let receiver = (recordStore).clone(); if let Some(store) = crate::java::lang::JavaSelf::java_interface_cast::<RecordStoreImpl, _>(&receiver) { RecordStoreImpl::enumerateRecordsOnReference(Some(store), unsafe { crate::org::allbinary::game::configuration::persistance::NullRecordFilter::NullRecordFilter_NULL_RECORD_FILTER.clone() }.clone().map(|reference| reference as Rc<RefCell<dyn crate::javax::microedition::rms::RecordFilter::RecordFilter>>), crate::org::allbinary::game::configuration::persistance::NullRecordComparator::NullRecordComparator_NULL_RECORD_COMPARATOR.with(Clone::clone).clone().map(|reference| reference as Rc<RefCell<dyn crate::javax::microedition::rms::RecordComparator::RecordComparator>>), false) } else { jcall!(receiver).enumerateRecords(unsafe { crate::org::allbinary::game::configuration::persistance::NullRecordFilter::NullRecordFilter_NULL_RECORD_FILTER.clone() }.clone().map(|reference| reference as Rc<RefCell<dyn crate::javax::microedition::rms::RecordFilter::RecordFilter>>), crate::org::allbinary::game::configuration::persistance::NullRecordComparator::NullRecordComparator_NULL_RECORD_COMPARATOR.with(Clone::clone).clone().map(|reference| reference as Rc<RefCell<dyn crate::javax::microedition::rms::RecordComparator::RecordComparator>>), false) } };
            match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
                if jcall!(records).hasNextElement() {
                    { let java_receiver = recordStore.clone(); let java_arguments = (jcall!(records).nextRecordId(), savedGameBytes.clone(), 0, (savedGameBytes.len() as i32).clone(),); jcall!(java_receiver).setRecord(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3); };
                } else {
                    { use crate::org::microemu::util::RecordStoreImpl::RecordStoreImpl; let receiver = (recordStore).clone(); if let Some(store) = crate::java::lang::JavaSelf::java_interface_cast::<RecordStoreImpl, _>(&receiver) { RecordStoreImpl::addRecordOnReference(Some(store), savedGameBytes.clone(), 0, (savedGameBytes.len() as i32).clone()) } else { jcall!(receiver).addRecord(savedGameBytes.clone(), 0, (savedGameBytes.len() as i32).clone()) } };
                }
            })) {
                Ok(_) => {}
                Err(error) => std::panic::resume_unwind(error),
            }
            { // finally
                jcall!(records).destroy();
            }
        })) {
            Ok(_) => {}
            Err(error) => std::panic::resume_unwind(error),
        }
        { // finally
            jcall!(recordStore).closeRecordStore();
        }
    }
    

    pub fn getJSONAsString(&mut self) -> String {
        if { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(self.valueList)) } > 0 {
            return { let java_object = ({ let java_arguments = (0,); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(self.valueList), java_arguments.0) }).clone(); java_object.map(|object| object.borrow().downcast_ref::<String>().cloned().expect("ClassCastException: not a String")).unwrap_or_default() };
        }
        return ({ let java_field = jcall!(StringUtil::getInstance()).EMPTY_STRING.clone(); java_field }).clone();
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option<Rc<RefCell<Self>>>) -> Option<Rc<RefCell<Self>>> {
        if let Some(reference) = &this {
            let value: &Self = unsafe { &*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::<Self>(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value)), crate::java::lang::JavaSelf::java_self_address(value), " JSONPersistance BasicPersitance ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::configuration::persistance::BasicPersitance::BasicPersitanceDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value)), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::configuration::persistance::BasicPersitance::BasicPersitanceDyn>>));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " JSONPersistance BasicPersitance ");
            crate::java::lang::JavaSelf::java_self_register::<dyn crate::org::allbinary::game::configuration::persistance::BasicPersitance::BasicPersitanceDyn>(crate::java::lang::JavaSelf::java_self_address(&(*value).base), &(reference.clone() as Rc<RefCell<dyn crate::org::allbinary::game::configuration::persistance::BasicPersitance::BasicPersitanceDyn>>));
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            base: BasicPersitance::default_struct(),
            tsUtil: None,
        }
    }
}
impl std::ops::Deref for JSONPersistance {
    type Target = BasicPersitance;
    fn deref(&self) -> &Self::Target { &self.base }
}
impl std::ops::DerefMut for JSONPersistance {
    fn deref_mut(&mut self) -> &mut Self::Target { &mut self.base }
}

impl crate::org::allbinary::game::configuration::persistance::BasicPersitance::BasicPersitanceDyn for JSONPersistance {
    fn as_BasicPersitance(&self) -> &crate::org::allbinary::game::configuration::persistance::BasicPersitance::BasicPersitance { &self.base }
    fn as_BasicPersitance_mut(&mut self) -> &mut crate::org::allbinary::game::configuration::persistance::BasicPersitance::BasicPersitance { &mut self.base }
    fn getRecordId(&mut self, mut client: Option<Rc<RefCell<dyn AbeClientInformationInterface>>>) -> String { Self::getRecordId(self, client) }
}


