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

pub static mut GDBombLaserretro003Sound_soundInterface: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Sound&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| GDBombLaserretro003Sound::new());

impl GDBombLaserretro003Sound {
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: CompositeSound::new_struct1(String::from("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")),
        };
        // super(...) is in the struct literal above
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;Sound&gt;&gt;&gt; {
        return unsafe { GDBombLaserretro003Sound_soundInterface.clone() }.clone();
    }
    

    pub fn getDuration(&amp;mut self) -&gt; i32 {
        return 0;
    }
}
impl std::ops::Deref for GDBombLaserretro003Sound {
    type Target = CompositeSound;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDBombLaserretro003Sound {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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

pub static mut GDLaserretro004Sound_soundInterface: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Sound&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| GDLaserretro004Sound::new());

impl GDLaserretro004Sound {
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: CompositeSound::new_struct1(String::from("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")),
        };
        // super(...) is in the struct literal above
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;Sound&gt;&gt;&gt; {
        return unsafe { GDLaserretro004Sound_soundInterface.clone() }.clone();
    }
    

    pub fn getDuration(&amp;mut self) -&gt; i32 {
        return 0;
    }
}
impl std::ops::Deref for GDLaserretro004Sound {
    type Target = CompositeSound;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDLaserretro004Sound {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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

pub static mut GDLowrandomSound_soundInterface: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Sound&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| GDLowrandomSound::new());

impl GDLowrandomSound {
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: CompositeSound::new_struct1(String::from("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")),
        };
        // super(...) is in the struct literal above
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;Sound&gt;&gt;&gt; {
        return unsafe { GDLowrandomSound_soundInterface.clone() }.clone();
    }
    

    pub fn getDuration(&amp;mut self) -&gt; i32 {
        return 0;
    }
}
impl std::ops::Deref for GDLowrandomSound {
    type Target = CompositeSound;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDLowrandomSound {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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

pub static mut GDRetroExplosionShort07Sound_soundInterface: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Sound&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| GDRetroExplosionShort07Sound::new());

impl GDRetroExplosionShort07Sound {
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: CompositeSound::new_struct1(String::from("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")),
        };
        // super(...) is in the struct literal above
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;Sound&gt;&gt;&gt; {
        return unsafe { GDRetroExplosionShort07Sound_soundInterface.clone() }.clone();
    }
    

    pub fn getDuration(&amp;mut self) -&gt; i32 {
        return 0;
    }
}
impl std::ops::Deref for GDRetroExplosionShort07Sound {
    type Target = CompositeSound;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDRetroExplosionShort07Sound {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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

pub static mut GDRetroExplosionShort08Sound_soundInterface: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Sound&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| GDRetroExplosionShort08Sound::new());

impl GDRetroExplosionShort08Sound {
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: CompositeSound::new_struct1(String::from("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")),
        };
        // super(...) is in the struct literal above
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;Sound&gt;&gt;&gt; {
        return unsafe { GDRetroExplosionShort08Sound_soundInterface.clone() }.clone();
    }
    

    pub fn getDuration(&amp;mut self) -&gt; i32 {
        return 0;
    }
}
impl std::ops::Deref for GDRetroExplosionShort08Sound {
    type Target = CompositeSound;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDRetroExplosionShort08Sound {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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

pub static mut GDRetroExplosionShort10Sound_soundInterface: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Sound&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| GDRetroExplosionShort10Sound::new());

impl GDRetroExplosionShort10Sound {
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: CompositeSound::new_struct1(String::from("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")),
        };
        // super(...) is in the struct literal above
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;Sound&gt;&gt;&gt; {
        return unsafe { GDRetroExplosionShort10Sound_soundInterface.clone() }.clone();
    }
    

    pub fn getDuration(&amp;mut self) -&gt; i32 {
        return 0;
    }
}
impl std::ops::Deref for GDRetroExplosionShort10Sound {
    type Target = CompositeSound;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDRetroExplosionShort10Sound {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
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

pub static mut GDTwotone2Sound_soundInterface: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Sound&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| GDTwotone2Sound::new());

impl GDTwotone2Sound {
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: CompositeSound::new_struct1(String::from("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")),
        };
        // super(...) is in the struct literal above
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;Sound&gt;&gt;&gt; {
        return unsafe { GDTwotone2Sound_soundInterface.clone() }.clone();
    }
    

    pub fn getDuration(&amp;mut self) -&gt; i32 {
        return 0;
    }
}
impl std::ops::Deref for GDTwotone2Sound {
    type Target = CompositeSound;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GDTwotone2Sound {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



</xsl:text>
</xsl:template>
</xsl:stylesheet>
