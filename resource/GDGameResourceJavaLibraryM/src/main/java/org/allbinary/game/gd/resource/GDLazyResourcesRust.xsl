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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLazyResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use super::GDResources::GDResources;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDLazyResources {
    pub gdResources: Option&lt;Rc&lt;RefCell&lt;GDResources&gt;&gt;&gt;,
    pub imageResourceWidthArray: Vec&lt;i32&gt;,
    pub imageResourceHeightArray: Vec&lt;i32&gt;,
    pub requiredResourcesBeforeLoadingArray: Vec&lt;String&gt;,
}

pub static GDLazyResources_instance: crate::JavaStatic&lt;Option&lt;Rc&lt;RefCell&lt;GDLazyResources&gt;&gt;&gt;&gt; = crate::JavaStatic::new(|| GDLazyResources::new());

impl GDLazyResources {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            gdResources: None,
            imageResourceWidthArray: Vec::new(),
            imageResourceHeightArray: Vec::new(),
            requiredResourcesBeforeLoadingArray: Vec::new(),
        };
        this.gdResources = GDResources::getInstance();
        this.imageResourceWidthArray = vec![32, 5, 512, 512, 512, 2048, 64, 2048, 48, 8, 16, 48, 48, 48];
        this.imageResourceHeightArray = vec![32, 8, 512, 512, 512, 1365, 64, 1583, 48, 8, 16, 48, 48, 48];
        this.requiredResourcesBeforeLoadingArray = vec![];
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GDLazyResources&gt;&gt;&gt; {
        return GDLazyResources_instance.with(Clone::clone).clone();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            gdResources: None,
            imageResourceWidthArray: Vec::new(),
            imageResourceHeightArray: Vec::new(),
            requiredResourcesBeforeLoadingArray: Vec::new(),
        }
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
