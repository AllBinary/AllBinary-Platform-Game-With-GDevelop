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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GameSoundsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *game
 */
// Generated Code Do Not Modify
// package org.allbinary.media.audio
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogFactory
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.util.ArrayUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.game.gd.resource.GDLowrandomSound
// import org.allbinary.game.gd.resource.GDLaserretro004Sound
// import org.allbinary.game.gd.resource.GDBombLaserretro003Sound
// import org.allbinary.game.gd.resource.GDTwotone2Sound
// import org.allbinary.game.gd.resource.GDRetroExplosionShort07Sound
// import org.allbinary.game.gd.resource.GDRetroExplosionShort08Sound
// import org.allbinary.game.gd.resource.GDRetroExplosionShort10Sound

//Layout name=Phase1
@global export class GD0GameSoundsFactory extends JObject {

    jclassName(): string {
        return "org.allbinary.media.audio.GD0GameSoundsFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0GameSoundsFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0GameSoundsFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0GameSoundsFactory.jclinitDone = true;
        GD0GameSoundsFactory.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GD0GameSoundsFactory | null = null;
    static get instance(): GD0GameSoundsFactory | null {
        GD0GameSoundsFactory.jclinit();
        return GD0GameSoundsFactory.jv_instance;
    }
    static set instance(value: GD0GameSoundsFactory | null) {
        GD0GameSoundsFactory.jclinit();
        GD0GameSoundsFactory.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0GameSoundsFactory.jv_instance = new GD0GameSoundsFactory().jinit_GD0GameSoundsFactory_0();
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    soundList: BasicArrayList | null = null;

    jfields_GD0GameSoundsFactory(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.soundList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    static getInstance(): GD0GameSoundsFactory | null {
        return GD0GameSoundsFactory.instance;
    }
    

    jinit_GD0GameSoundsFactory_0(): GD0GameSoundsFactory {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD0GameSoundsFactory();
        do {
            jnn(this.logUtil).putF(jnn(this.commonStrings).CONSTRUCTOR, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
            { const jarg1 = GDLowrandomSound.getInstance(); if (JThrowable.pending !== null) break; jnn(this.soundList).add(jarg1); } if (JThrowable.pending !== null) break;
            { const jarg1 = GDLaserretro004Sound.getInstance(); if (JThrowable.pending !== null) break; jnn(this.soundList).add(jarg1); } if (JThrowable.pending !== null) break;
            { const jarg1 = GDBombLaserretro003Sound.getInstance(); if (JThrowable.pending !== null) break; jnn(this.soundList).add(jarg1); } if (JThrowable.pending !== null) break;
            { const jarg1 = GDTwotone2Sound.getInstance(); if (JThrowable.pending !== null) break; jnn(this.soundList).add(jarg1); } if (JThrowable.pending !== null) break;
            { const jarg1 = GDRetroExplosionShort07Sound.getInstance(); if (JThrowable.pending !== null) break; jnn(this.soundList).add(jarg1); } if (JThrowable.pending !== null) break;
            { const jarg1 = GDRetroExplosionShort08Sound.getInstance(); if (JThrowable.pending !== null) break; jnn(this.soundList).add(jarg1); } if (JThrowable.pending !== null) break;
            { const jarg1 = GDRetroExplosionShort10Sound.getInstance(); if (JThrowable.pending !== null) break; jnn(this.soundList).add(jarg1); } if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        return this;
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>/*
 *game
 */
// Generated Code Do Not Modify
// package org.allbinary.media.audio
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogFactory
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.util.ArrayUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD

//Layout name=Title
@global export class GD1GameSoundsFactory extends JObject {

    jclassName(): string {
        return "org.allbinary.media.audio.GD1GameSoundsFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD1GameSoundsFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); GD1GameSoundsFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD1GameSoundsFactory.jclinitDone = true;
        GD1GameSoundsFactory.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GD1GameSoundsFactory | null = null;
    static get instance(): GD1GameSoundsFactory | null {
        GD1GameSoundsFactory.jclinit();
        return GD1GameSoundsFactory.jv_instance;
    }
    static set instance(value: GD1GameSoundsFactory | null) {
        GD1GameSoundsFactory.jclinit();
        GD1GameSoundsFactory.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD1GameSoundsFactory.jv_instance = new GD1GameSoundsFactory().jinit_GD1GameSoundsFactory_0();
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    soundList: BasicArrayList | null = null;

    jfields_GD1GameSoundsFactory(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.soundList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    static getInstance(): GD1GameSoundsFactory | null {
        return GD1GameSoundsFactory.instance;
    }
    

    jinit_GD1GameSoundsFactory_0(): GD1GameSoundsFactory {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD1GameSoundsFactory();
        do {
            jnn(this.logUtil).putF(jnn(this.commonStrings).CONSTRUCTOR, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        return this;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
