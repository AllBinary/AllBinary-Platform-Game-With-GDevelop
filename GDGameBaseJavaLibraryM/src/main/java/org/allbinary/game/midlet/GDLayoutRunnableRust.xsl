<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutRunnable</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>//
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
// package org.allbinary.game.midlet
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use crate::Runnable;
use super::*;
use crate::org::allbinary::game::GDGameMIDlet::GDGameMIDlet;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory::ProgressCanvasFactory;
use crate::org::allbinary::graphics::displayable::command::MyCommandsFactory::MyCommandsFactory;
use crate::org::allbinary::util::ABHashtable::ABHashtable;
use crate::java::lang::Exception::*;
use super::DemoGameMidletEvent::DemoGameMidletEvent;
use super::DemoGameMidlet::DemoGameMidlet;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDGamePhase1CanvasRunnable {
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub demoGameMidlet: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn&gt;&gt;&gt;,
    pub hashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;crate::JavaObject, crate::JavaObject&gt;&gt;&gt;&gt;,
    pub startGameMidletEvent: Option&lt;Rc&lt;RefCell&lt;DemoGameMidletEvent&gt;&gt;&gt;,
}

impl Runnable for GDGamePhase1CanvasRunnable {
    fn run(&amp;mut self) { Self::run(self) }
}

impl GDGamePhase1CanvasRunnable {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn new_struct(mut demoGameMidlet: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn&gt;&gt;&gt;, mut hashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;crate::JavaObject, crate::JavaObject&gt;&gt;&gt;&gt;) -&gt; Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct(demoGameMidlet, hashtable);
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&amp;mut self, mut demoGameMidlet: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn&gt;&gt;&gt;, mut hashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;crate::JavaObject, crate::JavaObject&gt;&gt;&gt;&gt;) {
        let this: &amp;mut Self = self;
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.demoGameMidlet = (demoGameMidlet).clone().map(|reference| crate::java::lang::JavaSelf::java_self::&lt;dyn crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn&gt;(reference.as_ref().as_ptr() as *mut () as usize).expect("ClassCastException: incompatible Java class"));
        this.hashtable = hashtable.clone();
        this.startGameMidletEvent = { let java_value = (DemoGameMidletEvent::new(crate::java::lang::JavaSelf::java_box_reference(crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::midlet::GDGamePhase1CanvasRunnable::GDGamePhase1CanvasRunnable&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))), { let java_argument = ({ let java_field = jcall!(DemoGameMidletStateFactory::DemoGameMidletStateFactory::getInstance()).START_GAME.clone(); java_field }).clone(); java_argument })).clone(); java_value };
    }

    pub fn new(mut demoGameMidlet: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn&gt;&gt;&gt;, mut hashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;crate::JavaObject, crate::JavaObject&gt;&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
        unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(demoGameMidlet, hashtable);
        this
    }
    

    pub fn run(&amp;mut self) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).START_RUNNABLE.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).RUN.clone(); java_field }).clone());
            { let java_arguments = ({ let java_argument = ({ let java_field = jcall!(MyCommandsFactory::getInstance()).SET_DISPLAYABLE.clone(); java_field }).clone(); java_argument }, { let java_argument = ProgressCanvasFactory::getInstance().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;&gt;); java_argument },); crate::javax::microedition::lcdui::CommandListener::CommandListener::commandAction(jcall!(self.demoGameMidlet), java_arguments.0, java_arguments.1) };
            jcall!(self.demoGameMidlet).stopGameCanvasRunnableInterface();
            { let java_receiver = self.demoGameMidlet.clone(); let java_arguments = (jcall!(self.demoGameMidlet).createGDGamePhase1CanvasRunnableInterface(),); jcall!(java_receiver).setGameCanvasRunnableInterface(java_arguments.0); };
            jcall!({ let receiver = jcall!(self.demoGameMidlet).getGameCanvasRunnableInterface(); receiver }).setLoadStateHashtable(self.hashtable.clone());
            jcall!(self.demoGameMidlet).startGameCanvasRunnableInterface();
            { let java_arguments = (self.startGameMidletEvent.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObjectDyn&gt;&gt;),); crate::org::allbinary::logic::util::event::handler::BasicEventHandlerInterface::BasicEventHandlerInterface::fireEvent(jcall!(DemoGameMidletEventHandler::DemoGameMidletEventHandler::getInstance()), java_arguments.0) };
            jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).END_RUNNABLE.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).RUN.clone(); java_field }).clone());
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).RUN.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
            }
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDGamePhase1CanvasRunnable ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            logUtil: None,
            commonStrings: None,
            demoGameMidlet: None,
            hashtable: None,
            startGameMidletEvent: None,
        }
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>//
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
// package org.allbinary.game.midlet
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use crate::Runnable;
use super::*;
use crate::org::allbinary::game::GDGameMIDlet::GDGameMIDlet;
use crate::org::allbinary::string::CommonStrings::CommonStrings;
use crate::org::allbinary::logic::communication::log::LogUtil::LogUtil;
use crate::org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory::ProgressCanvasFactory;
use crate::org::allbinary::graphics::displayable::command::MyCommandsFactory::MyCommandsFactory;
use crate::org::allbinary::util::ABHashtable::ABHashtable;
use crate::java::lang::Exception::*;
use super::DemoGameMidletEvent::DemoGameMidletEvent;
use super::DemoGameMidlet::DemoGameMidlet;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDGameTitleCanvasRunnable {
    pub logUtil: Option&lt;Rc&lt;RefCell&lt;LogUtil&gt;&gt;&gt;,
    pub commonStrings: Option&lt;Rc&lt;RefCell&lt;CommonStrings&gt;&gt;&gt;,
    pub demoGameMidlet: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn&gt;&gt;&gt;,
    pub hashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;crate::JavaObject, crate::JavaObject&gt;&gt;&gt;&gt;,
    pub startGameMidletEvent: Option&lt;Rc&lt;RefCell&lt;DemoGameMidletEvent&gt;&gt;&gt;,
}

impl Runnable for GDGameTitleCanvasRunnable {
    fn run(&amp;mut self) { Self::run(self) }
}

impl GDGameTitleCanvasRunnable {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn new_struct(mut demoGameMidlet: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn&gt;&gt;&gt;, mut hashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;crate::JavaObject, crate::JavaObject&gt;&gt;&gt;&gt;) -&gt; Self {
        let mut java_value = Self::default_struct();
        java_value.init_struct(demoGameMidlet, hashtable);
        java_value
    }

    // The Java constructor on the object (two-phase construction: this is registered)
    pub fn init_struct(&amp;mut self, mut demoGameMidlet: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn&gt;&gt;&gt;, mut hashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;crate::JavaObject, crate::JavaObject&gt;&gt;&gt;&gt;) {
        let this: &amp;mut Self = self;
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.demoGameMidlet = (demoGameMidlet).clone().map(|reference| crate::java::lang::JavaSelf::java_self::&lt;dyn crate::org::allbinary::game::GDGameMIDlet::GDGameMIDletDyn&gt;(reference.as_ref().as_ptr() as *mut () as usize).expect("ClassCastException: incompatible Java class"));
        this.hashtable = hashtable.clone();
        this.startGameMidletEvent = { let java_value = (DemoGameMidletEvent::new(crate::java::lang::JavaSelf::java_box_reference(crate::java::lang::JavaSelf::java_self::&lt;crate::org::allbinary::game::midlet::GDGameTitleCanvasRunnable::GDGameTitleCanvasRunnable&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;*this))), { let java_argument = ({ let java_field = jcall!(DemoGameMidletStateFactory::DemoGameMidletStateFactory::getInstance()).START_GAME.clone(); java_field }).clone(); java_argument })).clone(); java_value };
    }

    pub fn new(mut demoGameMidlet: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::game::midlet::DemoGameMidlet::DemoGameMidletDyn&gt;&gt;&gt;, mut hashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;crate::JavaObject, crate::JavaObject&gt;&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Self::java_self_new(Some(Rc::new(RefCell::new(Self::default_struct()))));
        unsafe { &amp;mut *this.as_ref().expect("new object").as_ptr() }.init_struct(demoGameMidlet, hashtable);
        this
    }
    

    pub fn run(&amp;mut self) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).START_RUNNABLE.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).RUN.clone(); java_field }).clone());
            { let java_arguments = ({ let java_argument = ({ let java_field = jcall!(MyCommandsFactory::getInstance()).SET_DISPLAYABLE.clone(); java_field }).clone(); java_argument }, { let java_argument = ProgressCanvasFactory::getInstance().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::javax::microedition::lcdui::Displayable::DisplayableDyn&gt;&gt;); java_argument },); crate::javax::microedition::lcdui::CommandListener::CommandListener::commandAction(jcall!(self.demoGameMidlet), java_arguments.0, java_arguments.1) };
            jcall!(self.demoGameMidlet).stopGameCanvasRunnableInterface();
            { let java_receiver = self.demoGameMidlet.clone(); let java_arguments = (jcall!(self.demoGameMidlet).createGDGameTitleCanvasRunnableInterface(),); jcall!(java_receiver).setGameCanvasRunnableInterface(java_arguments.0); };
            jcall!({ let receiver = jcall!(self.demoGameMidlet).getGameCanvasRunnableInterface(); receiver }).setLoadStateHashtable(self.hashtable.clone());
            jcall!(self.demoGameMidlet).startGameCanvasRunnableInterface();
            { let java_arguments = (self.startGameMidletEvent.clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::util::event::AllBinaryEventObject::AllBinaryEventObjectDyn&gt;&gt;),); crate::org::allbinary::logic::util::event::handler::BasicEventHandlerInterface::BasicEventHandlerInterface::fireEvent(jcall!(DemoGameMidletEventHandler::DemoGameMidletEventHandler::getInstance()), java_arguments.0) };
            jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).END_RUNNABLE.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).RUN.clone(); java_field }).clone());
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).RUN.clone(); java_field }).clone(), crate::java_into_object(e.clone()));
            }
        }
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDGameTitleCanvasRunnable ");
        }
        this
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            logUtil: None,
            commonStrings: None,
            demoGameMidlet: None,
            hashtable: None,
            startGameMidletEvent: None,
        }
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
