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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GameMusicFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

//Layout name=Phase1
@global export class GD0GameMusicFactory extends JObject {

    jclassName(): string {
        return "org.allbinary.media.audio.GD0GameMusicFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0GameMusicFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0GameMusicFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0GameMusicFactory.jclinitDone = true;
        GD0GameMusicFactory.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GD0GameMusicFactory | null = null;
    static get instance(): GD0GameMusicFactory | null {
        GD0GameMusicFactory.jclinit();
        return GD0GameMusicFactory.jv_instance;
    }
    static set instance(value: GD0GameMusicFactory | null) {
        GD0GameMusicFactory.jclinit();
        GD0GameMusicFactory.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0GameMusicFactory.jv_instance = new GD0GameMusicFactory().jinit_GD0GameMusicFactory_0();
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    soundList: BasicArrayList | null = null;

    jfields_GD0GameMusicFactory(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.soundList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    static getInstance(): GD0GameMusicFactory | null {
        return GD0GameMusicFactory.instance;
    }
    

    jinit_GD0GameMusicFactory_0(): GD0GameMusicFactory {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD0GameMusicFactory();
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
@global export class GD1GameMusicFactory extends JObject {

    jclassName(): string {
        return "org.allbinary.media.audio.GD1GameMusicFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD1GameMusicFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); GD1GameMusicFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD1GameMusicFactory.jclinitDone = true;
        GD1GameMusicFactory.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GD1GameMusicFactory | null = null;
    static get instance(): GD1GameMusicFactory | null {
        GD1GameMusicFactory.jclinit();
        return GD1GameMusicFactory.jv_instance;
    }
    static set instance(value: GD1GameMusicFactory | null) {
        GD1GameMusicFactory.jclinit();
        GD1GameMusicFactory.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD1GameMusicFactory.jv_instance = new GD1GameMusicFactory().jinit_GD1GameMusicFactory_0();
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    soundList: BasicArrayList | null = null;

    jfields_GD1GameMusicFactory(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.soundList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    static getInstance(): GD1GameMusicFactory | null {
        return GD1GameMusicFactory.instance;
    }
    

    jinit_GD1GameMusicFactory_0(): GD1GameMusicFactory {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD1GameMusicFactory();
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
