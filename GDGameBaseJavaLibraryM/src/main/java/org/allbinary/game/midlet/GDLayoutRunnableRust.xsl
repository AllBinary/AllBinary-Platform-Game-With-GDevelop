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
    pub demoGameMidlet: Option&lt;Rc&lt;RefCell&lt;GDGameMIDlet&gt;&gt;&gt;,
    pub hashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;, Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;,
    pub startGameMidletEvent: Option&lt;Rc&lt;RefCell&lt;DemoGameMidletEvent&gt;&gt;&gt;,
}

impl Runnable for GDGamePhase1CanvasRunnable {
    fn run(&amp;mut self) { Self::run(self) }
}

impl GDGamePhase1CanvasRunnable {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn new_struct(mut demoGameMidlet: Option&lt;Rc&lt;RefCell&lt;DemoGameMidlet&gt;&gt;&gt;, mut hashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;, Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            logUtil: None,
            commonStrings: None,
            demoGameMidlet: None,
            hashtable: None,
            startGameMidletEvent: None,
        };
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.demoGameMidlet = (demoGameMidlet).clone();
        this.hashtable = hashtable.clone();
        this
    }

    pub fn new(mut demoGameMidlet: Option&lt;Rc&lt;RefCell&lt;DemoGameMidlet&gt;&gt;&gt;, mut hashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;, Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Some(Rc::new(RefCell::new(Self::new_struct(demoGameMidlet.clone(), hashtable.clone()))));
            jcall!(this).startGameMidletEvent = { let java_value = (DemoGameMidletEvent::new((|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(DemoGameMidletStateFactory::DemoGameMidletStateFactory::getInstance()).START_GAME.clone(); java_field }).clone())).clone(); java_value };
        this
    }
    

    pub fn run(&amp;mut self) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).START_RUNNABLE.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).RUN.clone(); java_field }).clone());
            { let java_receiver = self.demoGameMidlet.clone(); let java_arguments = (({ let java_field = jcall!(MyCommandsFactory::getInstance()).SET_DISPLAYABLE.clone(); java_field }).clone(), ProgressCanvasFactory::getInstance(),); jcall!(java_receiver).commandAction(java_arguments.0, java_arguments.1); };
            jcall!(self.demoGameMidlet).stopGameCanvasRunnableInterface();
            { let java_receiver = self.demoGameMidlet.clone(); let java_arguments = (jcall!(self.demoGameMidlet).createGDGamePhase1CanvasRunnableInterface(),); jcall!(java_receiver).setGameCanvasRunnableInterface(java_arguments.0); };
            jcall!(jcall!(self.demoGameMidlet).getGameCanvasRunnableInterface()).setLoadStateHashtable(self.hashtable.clone());
            jcall!(self.demoGameMidlet).startGameCanvasRunnableInterface();
            jcall!(DemoGameMidletEventHandler::DemoGameMidletEventHandler::getInstance()).fireEvent(self.startGameMidletEvent.clone());
            jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).END_RUNNABLE.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).RUN.clone(); java_field }).clone());
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).RUN.clone(); java_field }).clone(), e.clone());
            }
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
    pub demoGameMidlet: Option&lt;Rc&lt;RefCell&lt;GDGameMIDlet&gt;&gt;&gt;,
    pub hashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;, Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;,
    pub startGameMidletEvent: Option&lt;Rc&lt;RefCell&lt;DemoGameMidletEvent&gt;&gt;&gt;,
}

impl Runnable for GDGameTitleCanvasRunnable {
    fn run(&amp;mut self) { Self::run(self) }
}

impl GDGameTitleCanvasRunnable {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }
    

    pub fn new_struct(mut demoGameMidlet: Option&lt;Rc&lt;RefCell&lt;DemoGameMidlet&gt;&gt;&gt;, mut hashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;, Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;) -&gt; Self {
        let mut this = Self {
            logUtil: None,
            commonStrings: None,
            demoGameMidlet: None,
            hashtable: None,
            startGameMidletEvent: None,
        };
        this.logUtil = LogUtil::getInstance();
        this.commonStrings = CommonStrings::getInstance();
        this.demoGameMidlet = (demoGameMidlet).clone();
        this.hashtable = hashtable.clone();
        this
    }

    pub fn new(mut demoGameMidlet: Option&lt;Rc&lt;RefCell&lt;DemoGameMidlet&gt;&gt;&gt;, mut hashtable: Option&lt;Rc&lt;RefCell&lt;ABHashtable&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;, Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        let this = Some(Rc::new(RefCell::new(Self::new_struct(demoGameMidlet.clone(), hashtable.clone()))));
            jcall!(this).startGameMidletEvent = { let java_value = (DemoGameMidletEvent::new((|java_value: Option&lt;Rc&lt;RefCell&lt;_&gt;&gt;&gt;| java_value.map(|reference| Rc::new(RefCell::new(Box::new(Some(reference)) as Box&lt;dyn std::any::Any&gt;))))(this.clone()), ({ let java_field = jcall!(DemoGameMidletStateFactory::DemoGameMidletStateFactory::getInstance()).START_GAME.clone(); java_field }).clone())).clone(); java_value };
        this
    }
    

    pub fn run(&amp;mut self) {
        match std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {
            jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).START_RUNNABLE.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).RUN.clone(); java_field }).clone());
            { let java_receiver = self.demoGameMidlet.clone(); let java_arguments = (({ let java_field = jcall!(MyCommandsFactory::getInstance()).SET_DISPLAYABLE.clone(); java_field }).clone(), ProgressCanvasFactory::getInstance(),); jcall!(java_receiver).commandAction(java_arguments.0, java_arguments.1); };
            jcall!(self.demoGameMidlet).stopGameCanvasRunnableInterface();
            { let java_receiver = self.demoGameMidlet.clone(); let java_arguments = (jcall!(self.demoGameMidlet).createGDGameTitleCanvasRunnableInterface(),); jcall!(java_receiver).setGameCanvasRunnableInterface(java_arguments.0); };
            jcall!(jcall!(self.demoGameMidlet).getGameCanvasRunnableInterface()).setLoadStateHashtable(self.hashtable.clone());
            jcall!(self.demoGameMidlet).startGameCanvasRunnableInterface();
            jcall!(DemoGameMidletEventHandler::DemoGameMidletEventHandler::getInstance()).fireEvent(self.startGameMidletEvent.clone());
            jcall!(self.logUtil).putF(({ let java_field = jcall!(self.commonStrings).END_RUNNABLE.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).RUN.clone(); java_field }).clone());
        })) {
            Ok(_) =&gt; {}
            Err(e) =&gt; {
            let e: String = crate::java::lang::Exception::java_panic_message(&amp;e);

            jcall!(self.logUtil).put(({ let java_field = jcall!(self.commonStrings).EXCEPTION.clone(); java_field }).clone(), crate::java_into_object(String::from(std::any::type_name::&lt;Self&gt;())), ({ let java_field = jcall!(self.commonStrings).RUN.clone(); java_field }).clone(), e.clone());
            }
        }
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
