// 
// GDevelop to AllBinary Core 
// Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
// reserved. This project is released under the MIT License.  
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::string::CommonSeps::CommonSeps;
use crate::org::allbinary::logic::string::StringUtil::StringUtil;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use super::GDParameterFactory::GDParameterFactory;
use super::GDExtraInformation::GDExtraInformation;
use super::GDParameterMetadata::GDParameterMetadata;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) => {
        { #[cfg(allbinary_desktop)] { unsafe { &mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDInstructionMetadata {
    pub parameterFactory: Option<Rc<RefCell<GDParameterFactory>>>,
    pub commonSeps: Option<Rc<RefCell<CommonSeps>>>,
    pub stringUtil: Option<Rc<RefCell<StringUtil>>>,
    pub name: String,
    pub fullname: String,
    pub description: String,
    pub sentence: String,
    pub group: String,
    pub icon: String,
    pub smallIcon: String,
    pub extensionNamespace: String,
    pub helpPath: String,
    pub canHaveSubInstructions: bool,
    pub isPrivate: bool,
    pub objectInstruction: bool,
    pub behaviorInstruction: bool,
    pub codeExtraInformation: Option<Rc<RefCell<GDExtraInformation>>>,
    pub parameterList: Option<Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>>,
    pub hidden: bool,
    pub usageComplexity: i32,
}

pub static GDInstructionMetadata__PARAM: crate::JavaStatic<String> = crate::JavaStatic::new(|| String::from("_PARAM"));
pub static GDInstructionMetadata__OF_PARAM0_: crate::JavaStatic<String> = crate::JavaStatic::new(|| String::from(" of _PARAM0_ "));

impl GDInstructionMetadata {

    pub fn toString(&mut self) -> String {
        String::from(std::any::type_name::<Self>())
    }
    

    pub fn new_struct(mut extensionNamespace: String, mut name: String, mut fullname: String, mut description: String, mut sentence: String, mut group: String, mut icon: String, mut smallIcon: String) -> Self {
        let mut this = Self {
            parameterFactory: None,
            commonSeps: None,
            stringUtil: None,
            name: String::new(),
            fullname: String::new(),
            description: String::new(),
            sentence: String::new(),
            group: String::new(),
            icon: String::new(),
            smallIcon: String::new(),
            extensionNamespace: String::new(),
            helpPath: String::new(),
            canHaveSubInstructions: false,
            isPrivate: false,
            objectInstruction: false,
            behaviorInstruction: false,
            codeExtraInformation: None,
            parameterList: None,
            hidden: false,
            usageComplexity: 0,
        };
        this.parameterFactory = GDParameterFactory::getInstance();
        this.commonSeps = CommonSeps::getInstance();
        this.stringUtil = StringUtil::getInstance();
        this.codeExtraInformation = GDExtraInformation::new();
        this.parameterList = BasicArrayListD::new().map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>).map(|reference| reference as Rc<RefCell<dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn>>);
        this.usageComplexity = 5;
        this.extensionNamespace = extensionNamespace.clone();
        this.name = name.clone();
        this.fullname = fullname.clone();
        this.description = description.clone();
        this.sentence = sentence.clone();
        this.group = group.clone();
        this.icon = icon.clone();
        this.smallIcon = smallIcon.clone();
        this.helpPath = { let java_value = (({ let java_field = jcall!(this.stringUtil).EMPTY_STRING.clone(); java_field })).clone(); java_value }.clone();
        this.canHaveSubInstructions = false;
        this.hidden = false;
        this.isPrivate = false;
        this.objectInstruction = false;
        this.behaviorInstruction = false;
        this
    }

    pub fn new(mut extensionNamespace: String, mut name: String, mut fullname: String, mut description: String, mut sentence: String, mut group: String, mut icon: String, mut smallIcon: String) -> Option<Rc<RefCell<Self>>> {
        Some(Rc::new(RefCell::new(Self::new_struct(extensionNamespace, name, fullname, description, sentence, group, icon, smallIcon))))
    }
    

    pub fn addParameter(&mut self, mut r#type: String, mut description: String, mut optionalObjectType: String, mut parameterIsOptional: bool) -> &mut Self {
        let mut supplementaryInformation: String = (if (({ let java_value = jcall!(self.parameterFactory).isObject(r#type.clone()); java_value }) || jcall!(self.parameterFactory).isBehavior(r#type.clone())) { ((if optionalObjectType.is_empty() { ({ let java_field = jcall!(self.stringUtil).EMPTY_STRING.clone(); java_field }).clone() } else { format!("{}{}", self.extensionNamespace, optionalObjectType) })) } else { optionalObjectType.clone() });
        let mut parameterMetadata: Option<Rc<RefCell<GDParameterMetadata>>> = GDParameterMetadata::new(r#type.clone(), supplementaryInformation.clone(), parameterIsOptional.clone(), description.clone(), false);
        jcall!(self.parameterList).add(crate::java::lang::JavaSelf::java_box_reference(parameterMetadata.clone()));
        return self;
    }
    

    pub fn addCodeOnlyParameter(&mut self, mut r#type: String, mut supplementaryInformation: String) -> &mut Self {
        let mut parameterMetadata: Option<Rc<RefCell<GDParameterMetadata>>> = GDParameterMetadata::new(r#type.clone(), supplementaryInformation.clone(), false, ({ let java_field = jcall!(self.stringUtil).EMPTY_STRING.clone(); java_field }).clone(), false);
        jcall!(self.parameterList).add(crate::java::lang::JavaSelf::java_box_reference(parameterMetadata.clone()));
        return self;
    }
    

    pub fn useStandardRelationalOperatorParameters(&mut self, mut r#type: String) -> &mut Self {
        jcall!(self.codeExtraInformation).setManipulatedType(r#type.clone());
        { let java_arguments = (({ let java_field = jcall!(self.parameterFactory).RELATIONAL_OPERATOR.clone(); java_field }).clone(), String::from("Sign of the test"), ({ let java_field = jcall!(StringUtil::getInstance()).NULL_STRING.clone(); java_field }).clone(), false,); self.addParameter(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) };
        { let java_arguments = ((if r#type == ({ let java_field = jcall!(self.parameterFactory).NUMBER.clone(); java_field }) { ({ let java_field = jcall!(self.parameterFactory).EXPRESSION.clone(); java_field }).clone() } else { r#type.clone() }), String::from("Value to compare"), ({ let java_field = jcall!(StringUtil::getInstance()).NULL_STRING.clone(); java_field }).clone(), false,); self.addParameter(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) };
        let mut operatorParamIndex: i32 = jcall!(self.parameterList).size() - 2;
        let mut valueParamIndex: i32 = jcall!(self.parameterList).size() - 1;
        if self.objectInstruction || self.behaviorInstruction {
            let mut stringBuilder: String = String::new();
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", self.sentence)); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", GDInstructionMetadata__OF_PARAM0_.with(Clone::clone))); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", GDInstructionMetadata__PARAM.with(Clone::clone))); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", operatorParamIndex)); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", ({ let java_field = jcall!(self.commonSeps).UNDERSCORE.clone(); java_field }))); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", ({ let java_field = jcall!(self.commonSeps).SPACE.clone(); java_field }))); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", GDInstructionMetadata__PARAM.with(Clone::clone))); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", valueParamIndex)); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", ({ let java_field = jcall!(self.commonSeps).UNDERSCORE.clone(); java_field }))); };
            self.sentence = { let java_value = ((stringBuilder).clone()).clone(); java_value };
        } else {
            let mut stringBuilder: String = String::new();
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", self.sentence)); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", ({ let java_field = jcall!(self.commonSeps).SPACE.clone(); java_field }))); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", GDInstructionMetadata__PARAM.with(Clone::clone))); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", operatorParamIndex)); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", ({ let java_field = jcall!(self.commonSeps).UNDERSCORE.clone(); java_field }))); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", ({ let java_field = jcall!(self.commonSeps).SPACE.clone(); java_field }))); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", GDInstructionMetadata__PARAM.with(Clone::clone))); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", valueParamIndex)); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", ({ let java_field = jcall!(self.commonSeps).UNDERSCORE.clone(); java_field }))); };
            self.sentence = { let java_value = ((stringBuilder).clone()).clone(); java_value };
        }
        return self;
    }
    

    pub fn setParameterLongDescription(&mut self, mut longDescription: String) -> &mut Self {
        if jcall!(self.parameterList).size() > 0 {
            let mut gdParameterMetadata: Option<Rc<RefCell<GDParameterMetadata>>> = { let java_object = ({ let java_receiver = self.parameterList.clone(); let java_arguments = (jcall!(self.parameterList).size() - 1,); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::<Option<Rc<RefCell<GDParameterMetadata>>>>().expect("ClassCastException").clone() }) };
            jcall!(gdParameterMetadata).setLongDescription(longDescription.clone());
        }
        return self;
    }
    

    pub fn setDefaultValue(&mut self, mut defaultValue: String) -> &mut Self {
        if jcall!(self.parameterList).size() > 0 {
            let mut gdParameterMetadata: Option<Rc<RefCell<GDParameterMetadata>>> = { let java_object = ({ let java_receiver = self.parameterList.clone(); let java_arguments = (jcall!(self.parameterList).size() - 1,); let java_result = jcall!(java_receiver).get(java_arguments.0); java_result }).clone(); java_object.as_ref().and_then(|object| { let boxed = object.borrow(); boxed.downcast_ref::<Option<Rc<RefCell<GDParameterMetadata>>>>().expect("ClassCastException").clone() }) };
            jcall!(gdParameterMetadata).setDefaultValue(defaultValue.clone());
        }
        return self;
    }
    

    pub fn setHidden(&mut self) -> &mut Self {
        self.hidden = true;
        return self;
    }
    

    pub fn useStandardOperatorParameters(&mut self, mut r#type: String) -> &mut Self {
        jcall!(self.codeExtraInformation).setManipulatedType(r#type.clone());
        { let java_arguments = (({ let java_field = jcall!(self.parameterFactory).OPERATOR.clone(); java_field }).clone(), String::from("Modification's sign"), ({ let java_field = jcall!(StringUtil::getInstance()).NULL_STRING.clone(); java_field }).clone(), false,); self.addParameter(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) };
        { let java_arguments = ((if r#type == ({ let java_field = jcall!(self.parameterFactory).NUMBER.clone(); java_field }) { ({ let java_field = jcall!(self.parameterFactory).EXPRESSION.clone(); java_field }).clone() } else { r#type.clone() }), String::from("Value"), ({ let java_field = jcall!(StringUtil::getInstance()).NULL_STRING.clone(); java_field }).clone(), false,); self.addParameter(java_arguments.0, java_arguments.1, java_arguments.2, java_arguments.3) };
        let mut operatorParamIndex: i32 = jcall!(self.parameterList).size() - 2;
        let mut valueParamIndex: i32 = jcall!(self.parameterList).size() - 1;
        if self.objectInstruction || self.behaviorInstruction {
            let mut stringBuilder: String = String::new();
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", String::from("Change "))); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", self.sentence)); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", String::from(" of _PARAM0_: "))); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", GDInstructionMetadata__PARAM.with(Clone::clone))); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", operatorParamIndex)); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", ({ let java_field = jcall!(self.commonSeps).UNDERSCORE.clone(); java_field }))); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", ({ let java_field = jcall!(self.commonSeps).SPACE.clone(); java_field }))); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", GDInstructionMetadata__PARAM.with(Clone::clone))); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", valueParamIndex)); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", ({ let java_field = jcall!(self.commonSeps).UNDERSCORE.clone(); java_field }))); };
            self.sentence = { let java_value = ((stringBuilder).clone()).clone(); java_value };
        } else {
            let mut stringBuilder: String = String::new();
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", String::from("Change "))); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", self.sentence)); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", String::from(": "))); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", GDInstructionMetadata__PARAM.with(Clone::clone))); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", operatorParamIndex)); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", ({ let java_field = jcall!(self.commonSeps).UNDERSCORE.clone(); java_field }))); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", ({ let java_field = jcall!(self.commonSeps).SPACE.clone(); java_field }))); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", GDInstructionMetadata__PARAM.with(Clone::clone))); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", valueParamIndex)); };
            { let java_builder = &mut stringBuilder; java_builder.push_str(&format!("{}", ({ let java_field = jcall!(self.commonSeps).UNDERSCORE.clone(); java_field }))); };
            self.sentence = { let java_value = ((stringBuilder).clone()).clone(); java_value };
        }
        return self;
    }
    

    pub fn markAsSimple(&mut self) -> &mut Self {
        self.usageComplexity = 2;
        return self;
    }
    

    pub fn markAsAdvanced(&mut self) -> &mut Self {
        self.usageComplexity = 7;
        return self;
    }
    

    pub fn markAsComplex(&mut self) -> &mut Self {
        self.usageComplexity = 9;
        return self;
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -> Self {
        Self {
            parameterFactory: None,
            commonSeps: None,
            stringUtil: None,
            name: String::new(),
            fullname: String::new(),
            description: String::new(),
            sentence: String::new(),
            group: String::new(),
            icon: String::new(),
            smallIcon: String::new(),
            extensionNamespace: String::new(),
            helpPath: String::new(),
            canHaveSubInstructions: false,
            isPrivate: false,
            objectInstruction: false,
            behaviorInstruction: false,
            codeExtraInformation: None,
            parameterList: None,
            hidden: false,
            usageComplexity: 0,
        }
    }
}

