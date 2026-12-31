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
<xsl:when test="$GDNAME='BombLaserretro003'"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$GDNAME='Laserretro004'"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$GDNAME='Lowrandom'"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort07'"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort08'"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort10'"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$GDNAME='Twotone2'"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDSound</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::media::audio::Sound::Sound;
use crate::org::allbinary::media::audio::CompositeSound::CompositeSound;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDBombLaserretro003Sound {
    pub base: CompositeSound,
}

pub static mut GDBombLaserretro003Sound_soundInterface: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| GDBombLaserretro003Sound::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;));

impl GDBombLaserretro003Sound {
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: CompositeSound::new_struct(String::from("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")),
        };
        // super(...) is in the struct literal above
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;&gt; {
        return unsafe { GDBombLaserretro003Sound_soundInterface.clone() }.clone();
    }
    

    pub fn getDuration(&amp;mut self) -&gt; i32 {
        return 0;
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::SoundInterface::SoundInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::SoundInterface::SoundInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::Runnable&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::Runnable&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDBombLaserretro003Sound CompositeSound Sound ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDBombLaserretro003Sound CompositeSound Sound ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDBombLaserretro003Sound CompositeSound Sound ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for GDBombLaserretro003Sound {
    type Target = CompositeSound;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDBombLaserretro003Sound {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::media::audio::Sound::SoundDyn for GDBombLaserretro003Sound {
    fn as_Sound(&amp;self) -&gt; &amp;crate::org::allbinary::media::audio::Sound::Sound { &amp;self.base.base }
    fn as_Sound_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::media::audio::Sound::Sound { &amp;mut self.base.base }
    fn getDuration(&amp;mut self) -&gt; i32 { Self::getDuration(self) }
}
impl crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn for GDBombLaserretro003Sound {
    fn as_CompositeSound(&amp;self) -&gt; &amp;crate::org::allbinary::media::audio::CompositeSound::CompositeSound { &amp;self.base }
    fn as_CompositeSound_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::media::audio::CompositeSound::CompositeSound { &amp;mut self.base }
}
impl crate::org::allbinary::media::audio::SoundInterface::SoundInterface for GDBombLaserretro003Sound {
    fn getResource(&amp;mut self) -&gt; String { crate::org::allbinary::media::audio::Sound::Sound::getResource(crate::org::allbinary::media::audio::Sound::SoundDyn::as_Sound_mut(self)) }
    fn getPlayerP(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::media::Player::Player&gt;&gt;&gt; { crate::org::allbinary::media::audio::Sound::Sound::getPlayerP(crate::org::allbinary::media::audio::Sound::SoundDyn::as_Sound_mut(self)) }
    fn init(&amp;mut self) { crate::org::allbinary::media::audio::CompositeSound::CompositeSound::init(crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn::as_CompositeSound_mut(self)) }
}
impl crate::Runnable for GDBombLaserretro003Sound {
    fn run(&amp;mut self) { crate::org::allbinary::media::audio::Sound::Sound::run(crate::org::allbinary::media::audio::Sound::SoundDyn::as_Sound_mut(self)) }
}



</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::media::audio::Sound::Sound;
use crate::org::allbinary::media::audio::CompositeSound::CompositeSound;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDLaserretro004Sound {
    pub base: CompositeSound,
}

pub static mut GDLaserretro004Sound_soundInterface: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| GDLaserretro004Sound::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;));

impl GDLaserretro004Sound {
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: CompositeSound::new_struct(String::from("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")),
        };
        // super(...) is in the struct literal above
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;&gt; {
        return unsafe { GDLaserretro004Sound_soundInterface.clone() }.clone();
    }
    

    pub fn getDuration(&amp;mut self) -&gt; i32 {
        return 0;
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::SoundInterface::SoundInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::SoundInterface::SoundInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::Runnable&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::Runnable&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDLaserretro004Sound CompositeSound Sound ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDLaserretro004Sound CompositeSound Sound ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDLaserretro004Sound CompositeSound Sound ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for GDLaserretro004Sound {
    type Target = CompositeSound;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDLaserretro004Sound {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::media::audio::Sound::SoundDyn for GDLaserretro004Sound {
    fn as_Sound(&amp;self) -&gt; &amp;crate::org::allbinary::media::audio::Sound::Sound { &amp;self.base.base }
    fn as_Sound_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::media::audio::Sound::Sound { &amp;mut self.base.base }
    fn getDuration(&amp;mut self) -&gt; i32 { Self::getDuration(self) }
}
impl crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn for GDLaserretro004Sound {
    fn as_CompositeSound(&amp;self) -&gt; &amp;crate::org::allbinary::media::audio::CompositeSound::CompositeSound { &amp;self.base }
    fn as_CompositeSound_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::media::audio::CompositeSound::CompositeSound { &amp;mut self.base }
}
impl crate::org::allbinary::media::audio::SoundInterface::SoundInterface for GDLaserretro004Sound {
    fn getResource(&amp;mut self) -&gt; String { crate::org::allbinary::media::audio::Sound::Sound::getResource(crate::org::allbinary::media::audio::Sound::SoundDyn::as_Sound_mut(self)) }
    fn getPlayerP(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::media::Player::Player&gt;&gt;&gt; { crate::org::allbinary::media::audio::Sound::Sound::getPlayerP(crate::org::allbinary::media::audio::Sound::SoundDyn::as_Sound_mut(self)) }
    fn init(&amp;mut self) { crate::org::allbinary::media::audio::CompositeSound::CompositeSound::init(crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn::as_CompositeSound_mut(self)) }
}
impl crate::Runnable for GDLaserretro004Sound {
    fn run(&amp;mut self) { crate::org::allbinary::media::audio::Sound::Sound::run(crate::org::allbinary::media::audio::Sound::SoundDyn::as_Sound_mut(self)) }
}



</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::media::audio::Sound::Sound;
use crate::org::allbinary::media::audio::CompositeSound::CompositeSound;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDLowrandomSound {
    pub base: CompositeSound,
}

pub static mut GDLowrandomSound_soundInterface: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| GDLowrandomSound::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;));

impl GDLowrandomSound {
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: CompositeSound::new_struct(String::from("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")),
        };
        // super(...) is in the struct literal above
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;&gt; {
        return unsafe { GDLowrandomSound_soundInterface.clone() }.clone();
    }
    

    pub fn getDuration(&amp;mut self) -&gt; i32 {
        return 0;
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::SoundInterface::SoundInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::SoundInterface::SoundInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::Runnable&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::Runnable&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDLowrandomSound CompositeSound Sound ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDLowrandomSound CompositeSound Sound ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDLowrandomSound CompositeSound Sound ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for GDLowrandomSound {
    type Target = CompositeSound;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDLowrandomSound {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::media::audio::Sound::SoundDyn for GDLowrandomSound {
    fn as_Sound(&amp;self) -&gt; &amp;crate::org::allbinary::media::audio::Sound::Sound { &amp;self.base.base }
    fn as_Sound_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::media::audio::Sound::Sound { &amp;mut self.base.base }
    fn getDuration(&amp;mut self) -&gt; i32 { Self::getDuration(self) }
}
impl crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn for GDLowrandomSound {
    fn as_CompositeSound(&amp;self) -&gt; &amp;crate::org::allbinary::media::audio::CompositeSound::CompositeSound { &amp;self.base }
    fn as_CompositeSound_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::media::audio::CompositeSound::CompositeSound { &amp;mut self.base }
}
impl crate::org::allbinary::media::audio::SoundInterface::SoundInterface for GDLowrandomSound {
    fn getResource(&amp;mut self) -&gt; String { crate::org::allbinary::media::audio::Sound::Sound::getResource(crate::org::allbinary::media::audio::Sound::SoundDyn::as_Sound_mut(self)) }
    fn getPlayerP(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::media::Player::Player&gt;&gt;&gt; { crate::org::allbinary::media::audio::Sound::Sound::getPlayerP(crate::org::allbinary::media::audio::Sound::SoundDyn::as_Sound_mut(self)) }
    fn init(&amp;mut self) { crate::org::allbinary::media::audio::CompositeSound::CompositeSound::init(crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn::as_CompositeSound_mut(self)) }
}
impl crate::Runnable for GDLowrandomSound {
    fn run(&amp;mut self) { crate::org::allbinary::media::audio::Sound::Sound::run(crate::org::allbinary::media::audio::Sound::SoundDyn::as_Sound_mut(self)) }
}



</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::media::audio::Sound::Sound;
use crate::org::allbinary::media::audio::CompositeSound::CompositeSound;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDRetroExplosionShort07Sound {
    pub base: CompositeSound,
}

pub static mut GDRetroExplosionShort07Sound_soundInterface: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| GDRetroExplosionShort07Sound::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;));

impl GDRetroExplosionShort07Sound {
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: CompositeSound::new_struct(String::from("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")),
        };
        // super(...) is in the struct literal above
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;&gt; {
        return unsafe { GDRetroExplosionShort07Sound_soundInterface.clone() }.clone();
    }
    

    pub fn getDuration(&amp;mut self) -&gt; i32 {
        return 0;
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::SoundInterface::SoundInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::SoundInterface::SoundInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::Runnable&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::Runnable&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDRetroExplosionShort07Sound CompositeSound Sound ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDRetroExplosionShort07Sound CompositeSound Sound ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDRetroExplosionShort07Sound CompositeSound Sound ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for GDRetroExplosionShort07Sound {
    type Target = CompositeSound;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDRetroExplosionShort07Sound {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::media::audio::Sound::SoundDyn for GDRetroExplosionShort07Sound {
    fn as_Sound(&amp;self) -&gt; &amp;crate::org::allbinary::media::audio::Sound::Sound { &amp;self.base.base }
    fn as_Sound_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::media::audio::Sound::Sound { &amp;mut self.base.base }
    fn getDuration(&amp;mut self) -&gt; i32 { Self::getDuration(self) }
}
impl crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn for GDRetroExplosionShort07Sound {
    fn as_CompositeSound(&amp;self) -&gt; &amp;crate::org::allbinary::media::audio::CompositeSound::CompositeSound { &amp;self.base }
    fn as_CompositeSound_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::media::audio::CompositeSound::CompositeSound { &amp;mut self.base }
}
impl crate::org::allbinary::media::audio::SoundInterface::SoundInterface for GDRetroExplosionShort07Sound {
    fn getResource(&amp;mut self) -&gt; String { crate::org::allbinary::media::audio::Sound::Sound::getResource(crate::org::allbinary::media::audio::Sound::SoundDyn::as_Sound_mut(self)) }
    fn getPlayerP(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::media::Player::Player&gt;&gt;&gt; { crate::org::allbinary::media::audio::Sound::Sound::getPlayerP(crate::org::allbinary::media::audio::Sound::SoundDyn::as_Sound_mut(self)) }
    fn init(&amp;mut self) { crate::org::allbinary::media::audio::CompositeSound::CompositeSound::init(crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn::as_CompositeSound_mut(self)) }
}
impl crate::Runnable for GDRetroExplosionShort07Sound {
    fn run(&amp;mut self) { crate::org::allbinary::media::audio::Sound::Sound::run(crate::org::allbinary::media::audio::Sound::SoundDyn::as_Sound_mut(self)) }
}



</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::media::audio::Sound::Sound;
use crate::org::allbinary::media::audio::CompositeSound::CompositeSound;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDRetroExplosionShort08Sound {
    pub base: CompositeSound,
}

pub static mut GDRetroExplosionShort08Sound_soundInterface: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| GDRetroExplosionShort08Sound::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;));

impl GDRetroExplosionShort08Sound {
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: CompositeSound::new_struct(String::from("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")),
        };
        // super(...) is in the struct literal above
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;&gt; {
        return unsafe { GDRetroExplosionShort08Sound_soundInterface.clone() }.clone();
    }
    

    pub fn getDuration(&amp;mut self) -&gt; i32 {
        return 0;
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::SoundInterface::SoundInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::SoundInterface::SoundInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::Runnable&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::Runnable&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDRetroExplosionShort08Sound CompositeSound Sound ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDRetroExplosionShort08Sound CompositeSound Sound ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDRetroExplosionShort08Sound CompositeSound Sound ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for GDRetroExplosionShort08Sound {
    type Target = CompositeSound;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDRetroExplosionShort08Sound {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::media::audio::Sound::SoundDyn for GDRetroExplosionShort08Sound {
    fn as_Sound(&amp;self) -&gt; &amp;crate::org::allbinary::media::audio::Sound::Sound { &amp;self.base.base }
    fn as_Sound_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::media::audio::Sound::Sound { &amp;mut self.base.base }
    fn getDuration(&amp;mut self) -&gt; i32 { Self::getDuration(self) }
}
impl crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn for GDRetroExplosionShort08Sound {
    fn as_CompositeSound(&amp;self) -&gt; &amp;crate::org::allbinary::media::audio::CompositeSound::CompositeSound { &amp;self.base }
    fn as_CompositeSound_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::media::audio::CompositeSound::CompositeSound { &amp;mut self.base }
}
impl crate::org::allbinary::media::audio::SoundInterface::SoundInterface for GDRetroExplosionShort08Sound {
    fn getResource(&amp;mut self) -&gt; String { crate::org::allbinary::media::audio::Sound::Sound::getResource(crate::org::allbinary::media::audio::Sound::SoundDyn::as_Sound_mut(self)) }
    fn getPlayerP(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::media::Player::Player&gt;&gt;&gt; { crate::org::allbinary::media::audio::Sound::Sound::getPlayerP(crate::org::allbinary::media::audio::Sound::SoundDyn::as_Sound_mut(self)) }
    fn init(&amp;mut self) { crate::org::allbinary::media::audio::CompositeSound::CompositeSound::init(crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn::as_CompositeSound_mut(self)) }
}
impl crate::Runnable for GDRetroExplosionShort08Sound {
    fn run(&amp;mut self) { crate::org::allbinary::media::audio::Sound::Sound::run(crate::org::allbinary::media::audio::Sound::SoundDyn::as_Sound_mut(self)) }
}



</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::media::audio::Sound::Sound;
use crate::org::allbinary::media::audio::CompositeSound::CompositeSound;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDRetroExplosionShort10Sound {
    pub base: CompositeSound,
}

pub static mut GDRetroExplosionShort10Sound_soundInterface: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| GDRetroExplosionShort10Sound::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;));

impl GDRetroExplosionShort10Sound {
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: CompositeSound::new_struct(String::from("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")),
        };
        // super(...) is in the struct literal above
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;&gt; {
        return unsafe { GDRetroExplosionShort10Sound_soundInterface.clone() }.clone();
    }
    

    pub fn getDuration(&amp;mut self) -&gt; i32 {
        return 0;
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::SoundInterface::SoundInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::SoundInterface::SoundInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::Runnable&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::Runnable&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDRetroExplosionShort10Sound CompositeSound Sound ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDRetroExplosionShort10Sound CompositeSound Sound ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDRetroExplosionShort10Sound CompositeSound Sound ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for GDRetroExplosionShort10Sound {
    type Target = CompositeSound;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDRetroExplosionShort10Sound {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::media::audio::Sound::SoundDyn for GDRetroExplosionShort10Sound {
    fn as_Sound(&amp;self) -&gt; &amp;crate::org::allbinary::media::audio::Sound::Sound { &amp;self.base.base }
    fn as_Sound_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::media::audio::Sound::Sound { &amp;mut self.base.base }
    fn getDuration(&amp;mut self) -&gt; i32 { Self::getDuration(self) }
}
impl crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn for GDRetroExplosionShort10Sound {
    fn as_CompositeSound(&amp;self) -&gt; &amp;crate::org::allbinary::media::audio::CompositeSound::CompositeSound { &amp;self.base }
    fn as_CompositeSound_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::media::audio::CompositeSound::CompositeSound { &amp;mut self.base }
}
impl crate::org::allbinary::media::audio::SoundInterface::SoundInterface for GDRetroExplosionShort10Sound {
    fn getResource(&amp;mut self) -&gt; String { crate::org::allbinary::media::audio::Sound::Sound::getResource(crate::org::allbinary::media::audio::Sound::SoundDyn::as_Sound_mut(self)) }
    fn getPlayerP(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::media::Player::Player&gt;&gt;&gt; { crate::org::allbinary::media::audio::Sound::Sound::getPlayerP(crate::org::allbinary::media::audio::Sound::SoundDyn::as_Sound_mut(self)) }
    fn init(&amp;mut self) { crate::org::allbinary::media::audio::CompositeSound::CompositeSound::init(crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn::as_CompositeSound_mut(self)) }
}
impl crate::Runnable for GDRetroExplosionShort10Sound {
    fn run(&amp;mut self) { crate::org::allbinary::media::audio::Sound::Sound::run(crate::org::allbinary::media::audio::Sound::SoundDyn::as_Sound_mut(self)) }
}



</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::media::audio::Sound::Sound;
use crate::org::allbinary::media::audio::CompositeSound::CompositeSound;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDTwotone2Sound {
    pub base: CompositeSound,
}

pub static mut GDTwotone2Sound_soundInterface: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| GDTwotone2Sound::new().map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;).map(|reference| reference as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;));

impl GDTwotone2Sound {
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: CompositeSound::new_struct(String::from("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")),
        };
        // super(...) is in the struct literal above
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Self::java_self_new(Some(Rc::new(RefCell::new(Self::new_struct()))))
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;&gt; {
        return unsafe { GDTwotone2Sound_soundInterface.clone() }.clone();
    }
    

    pub fn getDuration(&amp;mut self) -&gt; i32 {
        return 0;
    }

    // Java this of the methods of a new object (java/lang/JavaSelf.rs)
    pub fn java_self_new(this: Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt;) -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        if let Some(reference) = &amp;this {
            let value: &amp;Self = unsafe { &amp;*reference.as_ptr() };
            crate::java::lang::JavaSelf::java_self_register::&lt;Self&gt;(crate::java::lang::JavaSelf::java_self_address(value), reference);
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::SoundInterface::SoundInterface&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::SoundInterface::SoundInterface&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::Runnable&gt;(crate::java::lang::JavaSelf::java_self_address(value), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::Runnable&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), crate::java::lang::JavaSelf::java_self_address(value), " GDTwotone2Sound CompositeSound Sound ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value)), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), crate::java::lang::JavaSelf::java_self_address(value), " GDTwotone2Sound CompositeSound Sound ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;));
            crate::java::lang::JavaSelf::java_self_chain_register(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), crate::java::lang::JavaSelf::java_self_address(value), " GDTwotone2Sound CompositeSound Sound ");
            crate::java::lang::JavaSelf::java_self_register::&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;(crate::java::lang::JavaSelf::java_self_address(&amp;(*value).base.base), &amp;(reference.clone() as Rc&lt;RefCell&lt;dyn crate::org::allbinary::media::audio::Sound::SoundDyn&gt;&gt;));
        }
        this
    }
}
impl std::ops::Deref for GDTwotone2Sound {
    type Target = CompositeSound;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDTwotone2Sound {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}

impl crate::org::allbinary::media::audio::Sound::SoundDyn for GDTwotone2Sound {
    fn as_Sound(&amp;self) -&gt; &amp;crate::org::allbinary::media::audio::Sound::Sound { &amp;self.base.base }
    fn as_Sound_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::media::audio::Sound::Sound { &amp;mut self.base.base }
    fn getDuration(&amp;mut self) -&gt; i32 { Self::getDuration(self) }
}
impl crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn for GDTwotone2Sound {
    fn as_CompositeSound(&amp;self) -&gt; &amp;crate::org::allbinary::media::audio::CompositeSound::CompositeSound { &amp;self.base }
    fn as_CompositeSound_mut(&amp;mut self) -&gt; &amp;mut crate::org::allbinary::media::audio::CompositeSound::CompositeSound { &amp;mut self.base }
}
impl crate::org::allbinary::media::audio::SoundInterface::SoundInterface for GDTwotone2Sound {
    fn getResource(&amp;mut self) -&gt; String { crate::org::allbinary::media::audio::Sound::Sound::getResource(crate::org::allbinary::media::audio::Sound::SoundDyn::as_Sound_mut(self)) }
    fn getPlayerP(&amp;mut self) -&gt; Option&lt;Rc&lt;RefCell&lt;dyn crate::javax::microedition::media::Player::Player&gt;&gt;&gt; { crate::org::allbinary::media::audio::Sound::Sound::getPlayerP(crate::org::allbinary::media::audio::Sound::SoundDyn::as_Sound_mut(self)) }
    fn init(&amp;mut self) { crate::org::allbinary::media::audio::CompositeSound::CompositeSound::init(crate::org::allbinary::media::audio::CompositeSound::CompositeSoundDyn::as_CompositeSound_mut(self)) }
}
impl crate::Runnable for GDTwotone2Sound {
    fn run(&amp;mut self) { crate::org::allbinary::media::audio::Sound::Sound::run(crate::org::allbinary::media::audio::Sound::SoundDyn::as_Sound_mut(self)) }
}



</xsl:text>
</xsl:template>
</xsl:stylesheet>
