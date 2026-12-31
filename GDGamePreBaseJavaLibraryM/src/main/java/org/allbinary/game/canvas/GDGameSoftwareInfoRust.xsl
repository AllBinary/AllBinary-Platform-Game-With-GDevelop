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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameSoftwareInfo</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::logic::NullUtil::NullUtil;
use crate::org::allbinary::logic::system::SoftwareInformation::SoftwareInformation;
use crate::org::allbinary::logic::system::security::licensing::ClientInformation::ClientInformation;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDGameSoftwareInfo {
}

pub static GDGameSoftwareInfo_USES_RIGHT_MOUSE_BUTTON: crate::JavaStatic&lt;bool&gt; = crate::JavaStatic::new(|| false);
pub static mut GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION: std::cell::LazyCell&lt;Option&lt;Rc&lt;RefCell&lt;Box&lt;dyn std::any::Any&gt;&gt;&gt;&gt;&gt; = std::cell::LazyCell::new(|| ({ let java_field = jcall!(NullUtil::getInstance()).NULL_OBJECT.clone(); java_field }).clone());
pub static GDGameSoftwareInfo_SINGLETON: crate::JavaStatic&lt;Option&lt;Rc&lt;RefCell&lt;SoftwareInformation&gt;&gt;&gt;&gt; = crate::JavaStatic::new(|| SoftwareInformation::new(String::from("</xsl:text><xsl:value-of select="/game/properties/packageName"/><xsl:text>.GDGame"), String::from("1.2.0"), String::from("invaders")));

impl GDGameSoftwareInfo {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
        };
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn setTempClientInformation(mut clientInformation: Option&lt;Rc&lt;RefCell&lt;dyn crate::org::allbinary::logic::system::security::licensing::ClientInformation::ClientInformationDyn&gt;&gt;&gt;) {
        unsafe { *GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION = crate::java::lang::JavaSelf::java_box_reference(clientInformation.clone()) };
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;SoftwareInformation&gt;&gt;&gt; {
        return GDGameSoftwareInfo_SINGLETON.with(Clone::clone).clone();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
        }
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
