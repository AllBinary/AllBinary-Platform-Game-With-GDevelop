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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalLayoutGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.NullUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil

//LayoutExternalEvent name=Phase1
@global export class GD0SpecialAnimationExternalLayoutGDNodes extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationExternalLayoutGDNodes";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0SpecialAnimationExternalLayoutGDNodes.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0SpecialAnimationExternalLayoutGDNodes.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0SpecialAnimationExternalLayoutGDNodes.jclinitDone = true;
        GD0SpecialAnimationExternalLayoutGDNodes.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0SpecialAnimationExternalLayoutGDNodes.jclinit();
        return GD0SpecialAnimationExternalLayoutGDNodes.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0SpecialAnimationExternalLayoutGDNodes.jclinit();
        GD0SpecialAnimationExternalLayoutGDNodes.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0SpecialAnimationExternalLayoutGDNodes.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    globals: GD0SpecialAnimationGlobals | null = null;
    layoutNameList: BasicArrayList | null = null;
    layoutGDNodeList: BasicArrayList | null = null;

    jfields_GD0SpecialAnimationExternalLayoutGDNodes(): void {
    this.globals = GD0SpecialAnimationGlobals.getInstance();
    this.layoutNameList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.layoutGDNodeList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    static getInstance(): GD0SpecialAnimationExternalLayoutGDNodes | null {
        if (JThrowable.pending !== null) return null;
        if (GD0SpecialAnimationExternalLayoutGDNodes.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0SpecialAnimationExternalLayoutGDNodes().jinit_GD0SpecialAnimationExternalLayoutGDNodes_0(); if (JThrowable.pending !== null) return null; GD0SpecialAnimationExternalLayoutGDNodes.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0SpecialAnimationExternalLayoutGDNodes | null&gt;(GD0SpecialAnimationExternalLayoutGDNodes.instance);
    }
    

    createSpecialAnimationImageResources(): GD0SpecialAnimationImageResources | null {
        if (JThrowable.pending !== null) return null;
        do {
            { const jrv = GD0SpecialAnimationImageResources.getInstanceOrCreate(); if (JThrowable.pending !== null) break; return jrv; }
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr("GD0SpecialAnimationImageResources"), this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return null;
    }
    

    createSpecialAnimationGDResources(): GD0SpecialAnimationGDResources | null {
        if (JThrowable.pending !== null) return null;
        do {
            { const jrv = GD0SpecialAnimationGDResources.getInstanceOrCreate(); if (JThrowable.pending !== null) break; return jrv; }
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return null;
    }
    

    jinit_GD0SpecialAnimationExternalLayoutGDNodes_0(): GD0SpecialAnimationExternalLayoutGDNodes {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance());
        this.jfields_GD0SpecialAnimationExternalLayoutGDNodes(); if (JThrowable.pending !== null) return this;
        do {
            jnn(this.logUtil).putF(jnn(this.commonStrings).START, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
            let imageResources: GD0SpecialAnimationImageResources | null = this.createSpecialAnimationImageResources(); if (JThrowable.pending !== null) break;
            let resources: GD0SpecialAnimationGDResources | null = this.createSpecialAnimationGDResources(); if (JThrowable.pending !== null) break;
            jnn(GD0Game0ExternalLinkLayoutGDNode.getInstance()).init(imageResources, resources); if (JThrowable.pending !== null) break;
            jnn(this.layoutNameList).add("LandscapeBases"); if (JThrowable.pending !== null) break;
            jnn(this.layoutGDNodeList).add(jnn(this.globals).LandscapeBasesGDNode); if (JThrowable.pending !== null) break;
            jnn(GD0Game1ExternalLinkLayoutGDNode.getInstance()).init(imageResources, resources); if (JThrowable.pending !== null) break;
            jnn(this.layoutNameList).add("PortraitBases"); if (JThrowable.pending !== null) break;
            jnn(this.layoutGDNodeList).add(jnn(this.globals).PortraitBasesGDNode); if (JThrowable.pending !== null) break;
            jnn(this.logUtil).putF(jnn(this.commonStrings).END, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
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
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.NullUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil

//LayoutExternalEvent name=Title
@global export class GD1SpecialAnimationExternalLayoutGDNodes extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1SpecialAnimationExternalLayoutGDNodes";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD1SpecialAnimationExternalLayoutGDNodes.jclinitDone) return;
        const jsaved = JThrowable.take(); GD1SpecialAnimationExternalLayoutGDNodes.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD1SpecialAnimationExternalLayoutGDNodes.jclinitDone = true;
        GD1SpecialAnimationExternalLayoutGDNodes.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD1SpecialAnimationExternalLayoutGDNodes.jclinit();
        return GD1SpecialAnimationExternalLayoutGDNodes.jv_instance;
    }
    static set instance(value: Object | null) {
        GD1SpecialAnimationExternalLayoutGDNodes.jclinit();
        GD1SpecialAnimationExternalLayoutGDNodes.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD1SpecialAnimationExternalLayoutGDNodes.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    globals: GD1SpecialAnimationGlobals | null = null;
    layoutNameList: BasicArrayList | null = null;
    layoutGDNodeList: BasicArrayList | null = null;

    jfields_GD1SpecialAnimationExternalLayoutGDNodes(): void {
    this.globals = GD1SpecialAnimationGlobals.getInstance();
    this.layoutNameList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.layoutGDNodeList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    static getInstance(): GD1SpecialAnimationExternalLayoutGDNodes | null {
        if (JThrowable.pending !== null) return null;
        if (GD1SpecialAnimationExternalLayoutGDNodes.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD1SpecialAnimationExternalLayoutGDNodes().jinit_GD1SpecialAnimationExternalLayoutGDNodes_0(); if (JThrowable.pending !== null) return null; GD1SpecialAnimationExternalLayoutGDNodes.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD1SpecialAnimationExternalLayoutGDNodes | null&gt;(GD1SpecialAnimationExternalLayoutGDNodes.instance);
    }
    

    createSpecialAnimationImageResources(): GD1SpecialAnimationImageResources | null {
        if (JThrowable.pending !== null) return null;
        do {
            { const jrv = GD1SpecialAnimationImageResources.getInstanceOrCreate(); if (JThrowable.pending !== null) break; return jrv; }
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(jstr(this.commonStrings!.EXCEPTION_LABEL) + jstr("GD1SpecialAnimationImageResources"), this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return null;
    }
    

    createSpecialAnimationGDResources(): GD1SpecialAnimationGDResources | null {
        if (JThrowable.pending !== null) return null;
        do {
            { const jrv = GD1SpecialAnimationGDResources.getInstanceOrCreate(); if (JThrowable.pending !== null) break; return jrv; }
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return null;
    }
    

    jinit_GD1SpecialAnimationExternalLayoutGDNodes_0(): GD1SpecialAnimationExternalLayoutGDNodes {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance());
        this.jfields_GD1SpecialAnimationExternalLayoutGDNodes(); if (JThrowable.pending !== null) return this;
        do {
            jnn(this.logUtil).putF(jnn(this.commonStrings).START, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
            let imageResources: GD1SpecialAnimationImageResources | null = this.createSpecialAnimationImageResources(); if (JThrowable.pending !== null) break;
            let resources: GD1SpecialAnimationGDResources | null = this.createSpecialAnimationGDResources(); if (JThrowable.pending !== null) break;
            jnn(this.logUtil).putF(jnn(this.commonStrings).END, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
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
