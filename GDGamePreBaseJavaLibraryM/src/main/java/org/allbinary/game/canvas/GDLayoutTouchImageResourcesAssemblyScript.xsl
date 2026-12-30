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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutTouchImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Image
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.gd.resource.GDResources
// import org.allbinary.graphics.PointFactory
// import org.allbinary.graphics.Rectangle
// import org.allbinary.image.ImageCache
// import org.allbinary.image.ImageCacheFactory
// import org.allbinary.image.opengles.OpenGLImageCacheFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.system.PlatformAssetManager
// import org.allbinary.media.image.ImageCopyUtil
// import org.allbinary.media.image.ImageScaleUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.util.ABHashtable
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.logic.NullUtil

//Layout name=Phase1
@global export class GD0SpecialAnimationTouchImageResources extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationTouchImageResources";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0SpecialAnimationTouchImageResources.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0SpecialAnimationTouchImageResources.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0SpecialAnimationTouchImageResources.jclinitDone = true;
        GD0SpecialAnimationTouchImageResources.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0SpecialAnimationTouchImageResources.jclinit();
        return GD0SpecialAnimationTouchImageResources.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0SpecialAnimationTouchImageResources.jclinit();
        GD0SpecialAnimationTouchImageResources.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0SpecialAnimationTouchImageResources.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    imageCopyUtil: ImageCopyUtil | null = null;
    imageScaleUtil: ImageScaleUtil | null = null;
    imageCache: ImageCache | null = null;
    gdResources: GDResources | null = null;
    animationInterfaceFactoryInterfaceFactory: GD0SpecialAnimationResources | null = null;

    jfields_GD0SpecialAnimationTouchImageResources(): void {
    this.imageCopyUtil = ImageCopyUtil.getInstance();
    this.imageScaleUtil = ImageScaleUtil.getInstance();
    this.imageCache = ImageCacheFactory.getInstance();
    this.gdResources = GDResources.getInstance();
    this.animationInterfaceFactoryInterfaceFactory = GD0SpecialAnimationResources.getInstance();
    }
    

    static getInstanceOrCreate(): GD0SpecialAnimationTouchImageResources | null {
        if (JThrowable.pending !== null) return null;
        if (GD0SpecialAnimationTouchImageResources.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0SpecialAnimationTouchImageResources().jinit_GD0SpecialAnimationTouchImageResources_0(); if (JThrowable.pending !== null) return null; GD0SpecialAnimationTouchImageResources.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0SpecialAnimationTouchImageResources | null&gt;(GD0SpecialAnimationTouchImageResources.instance);
    }
    

    static getInstance(): GD0SpecialAnimationTouchImageResources | null {
        return changetype&lt;GD0SpecialAnimationTouchImageResources | null&gt;(GD0SpecialAnimationTouchImageResources.instance);
    }
    

    jinit_GD0SpecialAnimationTouchImageResources_0(): GD0SpecialAnimationTouchImageResources {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance());
        this.jfields_GD0SpecialAnimationTouchImageResources(); if (JThrowable.pending !== null) return this;
        this.logUtil!.putF(this.commonStrings!.CONSTRUCTOR, this, this.commonStrings!.CONSTRUCTOR); if (JThrowable.pending !== null) return this;
        let pointFactory: PointFactory | null = PointFactory.getInstance(); if (JThrowable.pending !== null) return this;
        let hashTable: ABHashtable | null = this.imageCache!.getHashtableP(); if (JThrowable.pending !== null) return this;
        let scale: f32 = jnp&lt;GD0LayoutUtil | null&gt;(GD0LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) return this;
        let scaleLayout: i32 = 1;
        let scaleTouchButtons: f32 = (&lt;f32&gt;1.0);
        let size: i32 = 0;
        return this;
    }
    

    validateSprites(name: string | null, resourceArray: StaticArray&lt;string | null&gt; | null, imageArray: StaticArray&lt;Image | null&gt; | null): void {
        if (JThrowable.pending !== null) return;
        let commonSeps: CommonSeps | null = CommonSeps.getInstance(); if (JThrowable.pending !== null) return;
        let size: i32 = imageArray!.length;
        let image: Image | null = null;
        for (let index: i32 = 0; index &lt; size; index++) {
            image = JArrays.get(imageArray, index); if (JThrowable.pending !== null) return;
            if (image!.getWidth() &gt; image!.getHeight() &amp;&amp; jirem(&lt;i32&gt;(image!.getWidth()), &lt;i32&gt;(image!.getHeight())) != 0) { if (JThrowable.pending !== null) return;
                this.logUtil!.put(JObject.jtoString(jnp(jnp(jnp(jnp(new StringMaker().jinit_StringMaker_0()!.appendint(index)).append(name)).appendint(image!.getWidth())).append(commonSeps!.COLON)).appendint(image!.getHeight())), this, this.commonStrings!.PROCESS, new JException().jinit_JException_0()); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>/*
 *instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Image
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.gd.resource.GDResources
// import org.allbinary.graphics.PointFactory
// import org.allbinary.graphics.Rectangle
// import org.allbinary.image.ImageCache
// import org.allbinary.image.ImageCacheFactory
// import org.allbinary.image.opengles.OpenGLImageCacheFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.system.PlatformAssetManager
// import org.allbinary.media.image.ImageCopyUtil
// import org.allbinary.media.image.ImageScaleUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.util.ABHashtable
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.logic.NullUtil

//Layout name=Title
@global export class GD1SpecialAnimationTouchImageResources extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1SpecialAnimationTouchImageResources";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD1SpecialAnimationTouchImageResources.jclinitDone) return;
        const jsaved = JThrowable.take(); GD1SpecialAnimationTouchImageResources.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD1SpecialAnimationTouchImageResources.jclinitDone = true;
        GD1SpecialAnimationTouchImageResources.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD1SpecialAnimationTouchImageResources.jclinit();
        return GD1SpecialAnimationTouchImageResources.jv_instance;
    }
    static set instance(value: Object | null) {
        GD1SpecialAnimationTouchImageResources.jclinit();
        GD1SpecialAnimationTouchImageResources.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD1SpecialAnimationTouchImageResources.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    imageCopyUtil: ImageCopyUtil | null = null;
    imageScaleUtil: ImageScaleUtil | null = null;
    imageCache: ImageCache | null = null;
    gdResources: GDResources | null = null;
    animationInterfaceFactoryInterfaceFactory: GD1SpecialAnimationResources | null = null;

    jfields_GD1SpecialAnimationTouchImageResources(): void {
    this.imageCopyUtil = ImageCopyUtil.getInstance();
    this.imageScaleUtil = ImageScaleUtil.getInstance();
    this.imageCache = ImageCacheFactory.getInstance();
    this.gdResources = GDResources.getInstance();
    this.animationInterfaceFactoryInterfaceFactory = GD1SpecialAnimationResources.getInstance();
    }
    

    static getInstanceOrCreate(): GD1SpecialAnimationTouchImageResources | null {
        if (JThrowable.pending !== null) return null;
        if (GD1SpecialAnimationTouchImageResources.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD1SpecialAnimationTouchImageResources().jinit_GD1SpecialAnimationTouchImageResources_0(); if (JThrowable.pending !== null) return null; GD1SpecialAnimationTouchImageResources.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD1SpecialAnimationTouchImageResources | null&gt;(GD1SpecialAnimationTouchImageResources.instance);
    }
    

    static getInstance(): GD1SpecialAnimationTouchImageResources | null {
        return changetype&lt;GD1SpecialAnimationTouchImageResources | null&gt;(GD1SpecialAnimationTouchImageResources.instance);
    }
    

    jinit_GD1SpecialAnimationTouchImageResources_0(): GD1SpecialAnimationTouchImageResources {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance());
        this.jfields_GD1SpecialAnimationTouchImageResources(); if (JThrowable.pending !== null) return this;
        this.logUtil!.putF(this.commonStrings!.CONSTRUCTOR, this, this.commonStrings!.CONSTRUCTOR); if (JThrowable.pending !== null) return this;
        let pointFactory: PointFactory | null = PointFactory.getInstance(); if (JThrowable.pending !== null) return this;
        let hashTable: ABHashtable | null = this.imageCache!.getHashtableP(); if (JThrowable.pending !== null) return this;
        let scale: f32 = jnp&lt;GD1LayoutUtil | null&gt;(GD1LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) return this;
        let scaleLayout: i32 = 1;
        let scaleTouchButtons: f32 = jnp&lt;GDConfig | null&gt;(GDConfig.getInstance()).getGameScale((&lt;f32&gt;1.0), (&lt;f32&gt;1.0), (&lt;f32&gt;1.0)); if (JThrowable.pending !== null) return this;
        let size: i32 = 0;
        return this;
    }
    

    validateSprites(name: string | null, resourceArray: StaticArray&lt;string | null&gt; | null, imageArray: StaticArray&lt;Image | null&gt; | null): void {
        if (JThrowable.pending !== null) return;
        let commonSeps: CommonSeps | null = CommonSeps.getInstance(); if (JThrowable.pending !== null) return;
        let size: i32 = imageArray!.length;
        let image: Image | null = null;
        for (let index: i32 = 0; index &lt; size; index++) {
            image = JArrays.get(imageArray, index); if (JThrowable.pending !== null) return;
            if (image!.getWidth() &gt; image!.getHeight() &amp;&amp; jirem(&lt;i32&gt;(image!.getWidth()), &lt;i32&gt;(image!.getHeight())) != 0) { if (JThrowable.pending !== null) return;
                this.logUtil!.put(JObject.jtoString(jnp(jnp(jnp(jnp(new StringMaker().jinit_StringMaker_0()!.appendint(index)).append(name)).appendint(image!.getWidth())).append(commonSeps!.COLON)).appendint(image!.getHeight())), this, this.commonStrings!.PROCESS, new JException().jinit_JException_0()); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
