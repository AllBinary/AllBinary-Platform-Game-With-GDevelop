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
// import org.allbinary.media.audio.Sound
// import org.allbinary.media.audio.CompositeSound

@global export class GDBombLaserretro003Sound extends CompositeSound {

    jclassName(): string {
        return "org.allbinary.game.gd.resource.GDBombLaserretro003Sound";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDBombLaserretro003Sound.jclinitDone) return;
        const jsaved = JThrowable.take(); GDBombLaserretro003Sound.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDBombLaserretro003Sound.jclinitDone = true;
        GDBombLaserretro003Sound.jclinit_soundInterface(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_soundInterface: Sound | null = null;
    static get soundInterface(): Sound | null {
        GDBombLaserretro003Sound.jclinit();
        return GDBombLaserretro003Sound.jv_soundInterface;
    }
    static set soundInterface(value: Sound | null) {
        GDBombLaserretro003Sound.jclinit();
        GDBombLaserretro003Sound.jv_soundInterface = value;
    }
    static jclinit_soundInterface(): void {
        GDBombLaserretro003Sound.jv_soundInterface = new GDBombLaserretro003Sound().jinit_GDBombLaserretro003Sound_0();
    }
    

    jinit_GDBombLaserretro003Sound_0(): GDBombLaserretro003Sound {
        if (JThrowable.pending !== null) return this;
        super.jinit_CompositeSound_1("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
        return this;
    }
    

    static getInstance(): Sound | null {
        return GDBombLaserretro003Sound.soundInterface;
    }
    

    getDuration(): i32 {
        return 0;
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource
// import org.allbinary.media.audio.Sound
// import org.allbinary.media.audio.CompositeSound

@global export class GDLaserretro004Sound extends CompositeSound {

    jclassName(): string {
        return "org.allbinary.game.gd.resource.GDLaserretro004Sound";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDLaserretro004Sound.jclinitDone) return;
        const jsaved = JThrowable.take(); GDLaserretro004Sound.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDLaserretro004Sound.jclinitDone = true;
        GDLaserretro004Sound.jclinit_soundInterface(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_soundInterface: Sound | null = null;
    static get soundInterface(): Sound | null {
        GDLaserretro004Sound.jclinit();
        return GDLaserretro004Sound.jv_soundInterface;
    }
    static set soundInterface(value: Sound | null) {
        GDLaserretro004Sound.jclinit();
        GDLaserretro004Sound.jv_soundInterface = value;
    }
    static jclinit_soundInterface(): void {
        GDLaserretro004Sound.jv_soundInterface = new GDLaserretro004Sound().jinit_GDLaserretro004Sound_0();
    }
    

    jinit_GDLaserretro004Sound_0(): GDLaserretro004Sound {
        if (JThrowable.pending !== null) return this;
        super.jinit_CompositeSound_1("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
        return this;
    }
    

    static getInstance(): Sound | null {
        return GDLaserretro004Sound.soundInterface;
    }
    

    getDuration(): i32 {
        return 0;
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource
// import org.allbinary.media.audio.Sound
// import org.allbinary.media.audio.CompositeSound

@global export class GDLowrandomSound extends CompositeSound {

    jclassName(): string {
        return "org.allbinary.game.gd.resource.GDLowrandomSound";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDLowrandomSound.jclinitDone) return;
        const jsaved = JThrowable.take(); GDLowrandomSound.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDLowrandomSound.jclinitDone = true;
        GDLowrandomSound.jclinit_soundInterface(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_soundInterface: Sound | null = null;
    static get soundInterface(): Sound | null {
        GDLowrandomSound.jclinit();
        return GDLowrandomSound.jv_soundInterface;
    }
    static set soundInterface(value: Sound | null) {
        GDLowrandomSound.jclinit();
        GDLowrandomSound.jv_soundInterface = value;
    }
    static jclinit_soundInterface(): void {
        GDLowrandomSound.jv_soundInterface = new GDLowrandomSound().jinit_GDLowrandomSound_0();
    }
    

    jinit_GDLowrandomSound_0(): GDLowrandomSound {
        if (JThrowable.pending !== null) return this;
        super.jinit_CompositeSound_1("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
        return this;
    }
    

    static getInstance(): Sound | null {
        return GDLowrandomSound.soundInterface;
    }
    

    getDuration(): i32 {
        return 0;
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource
// import org.allbinary.media.audio.Sound
// import org.allbinary.media.audio.CompositeSound

@global export class GDRetroExplosionShort07Sound extends CompositeSound {

    jclassName(): string {
        return "org.allbinary.game.gd.resource.GDRetroExplosionShort07Sound";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDRetroExplosionShort07Sound.jclinitDone) return;
        const jsaved = JThrowable.take(); GDRetroExplosionShort07Sound.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDRetroExplosionShort07Sound.jclinitDone = true;
        GDRetroExplosionShort07Sound.jclinit_soundInterface(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_soundInterface: Sound | null = null;
    static get soundInterface(): Sound | null {
        GDRetroExplosionShort07Sound.jclinit();
        return GDRetroExplosionShort07Sound.jv_soundInterface;
    }
    static set soundInterface(value: Sound | null) {
        GDRetroExplosionShort07Sound.jclinit();
        GDRetroExplosionShort07Sound.jv_soundInterface = value;
    }
    static jclinit_soundInterface(): void {
        GDRetroExplosionShort07Sound.jv_soundInterface = new GDRetroExplosionShort07Sound().jinit_GDRetroExplosionShort07Sound_0();
    }
    

    jinit_GDRetroExplosionShort07Sound_0(): GDRetroExplosionShort07Sound {
        if (JThrowable.pending !== null) return this;
        super.jinit_CompositeSound_1("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
        return this;
    }
    

    static getInstance(): Sound | null {
        return GDRetroExplosionShort07Sound.soundInterface;
    }
    

    getDuration(): i32 {
        return 0;
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource
// import org.allbinary.media.audio.Sound
// import org.allbinary.media.audio.CompositeSound

@global export class GDRetroExplosionShort08Sound extends CompositeSound {

    jclassName(): string {
        return "org.allbinary.game.gd.resource.GDRetroExplosionShort08Sound";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDRetroExplosionShort08Sound.jclinitDone) return;
        const jsaved = JThrowable.take(); GDRetroExplosionShort08Sound.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDRetroExplosionShort08Sound.jclinitDone = true;
        GDRetroExplosionShort08Sound.jclinit_soundInterface(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_soundInterface: Sound | null = null;
    static get soundInterface(): Sound | null {
        GDRetroExplosionShort08Sound.jclinit();
        return GDRetroExplosionShort08Sound.jv_soundInterface;
    }
    static set soundInterface(value: Sound | null) {
        GDRetroExplosionShort08Sound.jclinit();
        GDRetroExplosionShort08Sound.jv_soundInterface = value;
    }
    static jclinit_soundInterface(): void {
        GDRetroExplosionShort08Sound.jv_soundInterface = new GDRetroExplosionShort08Sound().jinit_GDRetroExplosionShort08Sound_0();
    }
    

    jinit_GDRetroExplosionShort08Sound_0(): GDRetroExplosionShort08Sound {
        if (JThrowable.pending !== null) return this;
        super.jinit_CompositeSound_1("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
        return this;
    }
    

    static getInstance(): Sound | null {
        return GDRetroExplosionShort08Sound.soundInterface;
    }
    

    getDuration(): i32 {
        return 0;
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource
// import org.allbinary.media.audio.Sound
// import org.allbinary.media.audio.CompositeSound

@global export class GDRetroExplosionShort10Sound extends CompositeSound {

    jclassName(): string {
        return "org.allbinary.game.gd.resource.GDRetroExplosionShort10Sound";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDRetroExplosionShort10Sound.jclinitDone) return;
        const jsaved = JThrowable.take(); GDRetroExplosionShort10Sound.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDRetroExplosionShort10Sound.jclinitDone = true;
        GDRetroExplosionShort10Sound.jclinit_soundInterface(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_soundInterface: Sound | null = null;
    static get soundInterface(): Sound | null {
        GDRetroExplosionShort10Sound.jclinit();
        return GDRetroExplosionShort10Sound.jv_soundInterface;
    }
    static set soundInterface(value: Sound | null) {
        GDRetroExplosionShort10Sound.jclinit();
        GDRetroExplosionShort10Sound.jv_soundInterface = value;
    }
    static jclinit_soundInterface(): void {
        GDRetroExplosionShort10Sound.jv_soundInterface = new GDRetroExplosionShort10Sound().jinit_GDRetroExplosionShort10Sound_0();
    }
    

    jinit_GDRetroExplosionShort10Sound_0(): GDRetroExplosionShort10Sound {
        if (JThrowable.pending !== null) return this;
        super.jinit_CompositeSound_1("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
        return this;
    }
    

    static getInstance(): Sound | null {
        return GDRetroExplosionShort10Sound.soundInterface;
    }
    

    getDuration(): i32 {
        return 0;
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource
// import org.allbinary.media.audio.Sound
// import org.allbinary.media.audio.CompositeSound

@global export class GDTwotone2Sound extends CompositeSound {

    jclassName(): string {
        return "org.allbinary.game.gd.resource.GDTwotone2Sound";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDTwotone2Sound.jclinitDone) return;
        const jsaved = JThrowable.take(); GDTwotone2Sound.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDTwotone2Sound.jclinitDone = true;
        GDTwotone2Sound.jclinit_soundInterface(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_soundInterface: Sound | null = null;
    static get soundInterface(): Sound | null {
        GDTwotone2Sound.jclinit();
        return GDTwotone2Sound.jv_soundInterface;
    }
    static set soundInterface(value: Sound | null) {
        GDTwotone2Sound.jclinit();
        GDTwotone2Sound.jv_soundInterface = value;
    }
    static jclinit_soundInterface(): void {
        GDTwotone2Sound.jv_soundInterface = new GDTwotone2Sound().jinit_GDTwotone2Sound_0();
    }
    

    jinit_GDTwotone2Sound_0(): GDTwotone2Sound {
        if (JThrowable.pending !== null) return this;
        super.jinit_CompositeSound_1("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
        return this;
    }
    

    static getInstance(): Sound | null {
        return GDTwotone2Sound.soundInterface;
    }
    

    getDuration(): i32 {
        return 0;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
