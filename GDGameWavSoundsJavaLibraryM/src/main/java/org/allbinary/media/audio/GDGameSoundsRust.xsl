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
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameSounds</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>//game
// Generated Code Do Not Modify
// package org.allbinary.media.audio
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::util::BasicArrayList::BasicArrayList;
use crate::org::allbinary::util::BasicArrayListD::BasicArrayListD;
use crate::java::lang::Exception::*;
use super::BaseSoundsFactory::BaseSoundsFactory;
use super::Sound::Sound;
use super::GD0GameMusicFactory::GD0GameMusicFactory;
use super::GD0GameSoundsFactory::GD0GameSoundsFactory;
use super::GD1GameMusicFactory::GD1GameMusicFactory;
use super::GD1GameSoundsFactory::GD1GameSoundsFactory;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDGameSounds {
    pub base: BaseSoundsFactory,
    pub soundInterfaceArray: Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;&gt;&gt;,
}


impl GDGameSounds {

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: BaseSoundsFactory::new_struct(),
            soundInterfaceArray: Vec::new(),
        };
        this.soundInterfaceArray = vec![None; (0) as usize];
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn init(&amp;mut self) {
        let mut index: i32 = 0;
        let mut list: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;&gt; = BasicArrayListD::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn&gt;&gt;);
        { let java_arguments = ({ let java_argument = crate::java::lang::JavaSelf::java_box_reference(SelectSound::SelectSound::getInstance()); java_argument },); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(list), java_arguments.0) };
        { let java_arguments = ({ let java_argument = crate::java::lang::JavaSelf::java_box_reference(ErrorSound::ErrorSound::getInstance()); java_argument },); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::add(jcall!(list), java_arguments.0) };
        let mut gd0GameMusicFactory: Option&lt;Rc&lt;RefCell&lt;GD0GameMusicFactory&gt;&gt;&gt; = GD0GameMusicFactory::getInstance();
        jcall!(list).addAllList(({ let java_field = jcall!(gd0GameMusicFactory).soundList.clone(); java_field }).clone());
        let mut gd0GameSoundsFactory: Option&lt;Rc&lt;RefCell&lt;GD0GameSoundsFactory&gt;&gt;&gt; = GD0GameSoundsFactory::getInstance();
        jcall!(list).addAllList(({ let java_field = jcall!(gd0GameSoundsFactory).soundList.clone(); java_field }).clone());
        let mut gd1GameMusicFactory: Option&lt;Rc&lt;RefCell&lt;GD1GameMusicFactory&gt;&gt;&gt; = GD1GameMusicFactory::getInstance();
        jcall!(list).addAllList(({ let java_field = jcall!(gd1GameMusicFactory).soundList.clone(); java_field }).clone());
        let mut gd1GameSoundsFactory: Option&lt;Rc&lt;RefCell&lt;GD1GameSoundsFactory&gt;&gt;&gt; = GD1GameSoundsFactory::getInstance();
        jcall!(list).addAllList(({ let java_field = jcall!(gd1GameSoundsFactory).soundList.clone(); java_field }).clone());
        let mut size: i32 = { let java_arguments = (); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::size(jcall!(list)) };
        self.soundInterfaceArray = vec![None; (size) as usize];
        for index2 in (0..size) {
            { let java_index = (index2) as usize; self.soundInterfaceArray[java_index] = { let erased = ({ let java_arguments = (index2.clone(),); crate::org::allbinary::util::BasicArrayList::BasicArrayListDyn::get(jcall!(list), java_arguments.0) }).clone(); erased.as_ref().and_then(|object| { if let Some(view) = crate::java::lang::JavaSelf::java_unbox_reference(object) { return Some(view); } let boxed = object.borrow(); if let Some(view) = boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;&gt;&gt;() { return view.clone(); } boxed.downcast_ref::&lt;Option&lt;Rc&lt;RefCell&lt;crate::org::allbinary::media::audio::Sound::Sound&gt;&gt;&gt;&gt;().expect("ClassCastException").clone().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;) }) }; };
        }
    }
    

    // throws Exception
    pub fn getSoundInterfaceArray(&amp;mut self) -&gt; Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;&gt;&gt; {
        return self.soundInterfaceArray.clone();
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::SoundsFactoryInterface::SoundsFactoryInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::SoundsFactoryInterface::SoundsFactoryInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDGameSounds BaseSoundsFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::BaseSoundsFactory::BaseSoundsFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::BaseSoundsFactory::BaseSoundsFactoryDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDGameSounds BaseSoundsFactory ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::BaseSoundsFactory::BaseSoundsFactoryDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::BaseSoundsFactory::BaseSoundsFactoryDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for GDGameSounds {
    type Target = BaseSoundsFactory;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDGameSounds {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::media::audio::BaseSoundsFactory::BaseSoundsFactoryDyn for GDGameSounds {
    fn as_BaseSoundsFactory(&amp;self) -&gt; &amp;crate::org::allbinary::media::audio::BaseSoundsFactory::BaseSoundsFactory { &amp;self.base }
    fn as_BaseSoundsFactory_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::media::audio::BaseSoundsFactory::BaseSoundsFactory { &amp;mut self.base }
}
impl crate::org::allbinary::media::audio::SoundsFactoryInterface::SoundsFactoryInterface for GDGameSounds {
    fn init(&amp;mut self) { Self::init(self) }
    fn getSoundInterfaceArray(&amp;mut self) -&gt; Vec&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;&gt;&gt; { Self::getSoundInterfaceArray(self) }
    fn setInitialized(&amp;mut self, p1: bool) { crate::org::allbinary::media::audio::BaseSoundsFactory::BaseSoundsFactory::setInitialized(crate::org::allbinary::media::audio::BaseSoundsFactory::BaseSoundsFactoryDyn::as_BaseSoundsFactory_mut(self), p1) }
    fn isInitialized(&amp;mut self) -&gt; bool { crate::org::allbinary::media::audio::BaseSoundsFactory::BaseSoundsFactory::isInitialized(crate::org::allbinary::media::audio::BaseSoundsFactory::BaseSoundsFactoryDyn::as_BaseSoundsFactory_mut(self)) }
}



</xsl:text>
</xsl:template>
</xsl:stylesheet>
