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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

pub struct GDResources {
    pub currentLayoutRequiredTotal: i32,
    pub BLANK: String,
    pub BASE: String,
    pub LEFT: String,
    pub RIGHT: String,
    pub FIRE: String,
    pub BG_2: String,
    pub SPACESTATION_002: String,
    pub BALACTIC_BACKGROUND_H_01_VH: String,
    pub PLAYER_18_25_SPACE_SHIPS_46: String,
    pub LASER: String,
    pub BOMB: String,
    pub A18_25_SPACE_SHIPS_05: String,
    pub A18_25_SPACE_SHIPS_29: String,
    pub A18_25_SPACE_SHIPS_44: String,
    pub resourceStringArray: Vec&lt;String&gt;,
}

pub static GDResources_instance: crate::JavaStatic&lt;Option&lt;Rc&lt;RefCell&lt;GDResources&gt;&gt;&gt;&gt; = crate::JavaStatic::new(|| GDResources::new());

impl GDResources {

    pub fn toString(&amp;mut self) -&gt; String {
        String::from(std::any::type_name::&lt;Self&gt;())
    }

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            currentLayoutRequiredTotal: 0,
            BLANK: String::new(),
            BASE: String::new(),
            LEFT: String::new(),
            RIGHT: String::new(),
            FIRE: String::new(),
            BG_2: String::new(),
            SPACESTATION_002: String::new(),
            BALACTIC_BACKGROUND_H_01_VH: String::new(),
            PLAYER_18_25_SPACE_SHIPS_46: String::new(),
            LASER: String::new(),
            BOMB: String::new(),
            A18_25_SPACE_SHIPS_05: String::new(),
            A18_25_SPACE_SHIPS_29: String::new(),
            A18_25_SPACE_SHIPS_44: String::new(),
            resourceStringArray: Vec::new(),
        };
        this.BLANK = String::from("blank.png");
        this.BASE = String::from("base.png");
        this.LEFT = String::from("left.png");
        this.RIGHT = String::from("right.png");
        this.FIRE = String::from("fire.png");
        this.BG_2 = String::from("bg_2.png");
        this.SPACESTATION_002 = String::from("spacestation_002.png");
        this.BALACTIC_BACKGROUND_H_01_VH = String::from("balactic_background_h_01_vh.png");
        this.PLAYER_18_25_SPACE_SHIPS_46 = String::from("player_18_25_space_ships_46.png");
        this.LASER = String::from("laser.png");
        this.BOMB = String::from("bomb.png");
        this.A18_25_SPACE_SHIPS_05 = String::from("a18_25_space_ships_05.png");
        this.A18_25_SPACE_SHIPS_29 = String::from("a18_25_space_ships_29.png");
        this.A18_25_SPACE_SHIPS_44 = String::from("a18_25_space_ships_44.png");
        this.resourceStringArray = vec![this.BLANK.clone(), this.BASE.clone(), this.LEFT.clone(), this.RIGHT.clone(), this.FIRE.clone(), this.BG_2.clone(), this.SPACESTATION_002.clone(), this.BALACTIC_BACKGROUND_H_01_VH.clone(), this.PLAYER_18_25_SPACE_SHIPS_46.clone(), this.LASER.clone(), this.BOMB.clone(), this.A18_25_SPACE_SHIPS_05.clone(), this.A18_25_SPACE_SHIPS_29.clone(), this.A18_25_SPACE_SHIPS_44.clone()];
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GDResources&gt;&gt;&gt; {
        return GDResources_instance.with(Clone::clone).clone();
    }

    // The object before its constructor runs (two-phase construction, see new)
    pub fn default_struct() -&gt; Self {
        Self {
            currentLayoutRequiredTotal: 0,
            BLANK: String::new(),
            BASE: String::new(),
            LEFT: String::new(),
            RIGHT: String::new(),
            FIRE: String::new(),
            BG_2: String::new(),
            SPACESTATION_002: String::new(),
            BALACTIC_BACKGROUND_H_01_VH: String::new(),
            PLAYER_18_25_SPACE_SHIPS_46: String::new(),
            LASER: String::new(),
            BOMB: String::new(),
            A18_25_SPACE_SHIPS_05: String::new(),
            A18_25_SPACE_SHIPS_29: String::new(),
            A18_25_SPACE_SHIPS_44: String::new(),
            resourceStringArray: Vec::new(),
        }
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
