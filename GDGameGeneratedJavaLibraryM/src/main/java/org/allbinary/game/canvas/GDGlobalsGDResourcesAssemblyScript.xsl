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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsGDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.AnimationInterfaceFactoryInterface
// import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
// import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
// import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
// import org.allbinary.animation.NullAnimationFactory
// import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
// import org.allbinary.animation.RotationAnimationFactory
// import org.allbinary.animation.image.GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.animation.text.CustomTextAnimationFactory
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.identification.Group
// import org.allbinary.game.layer.GDGameLayerFactory
// import org.allbinary.game.layer.GDCustomGameLayerFactory
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory
// import org.allbinary.game.layer.GDAnimationBehaviorBase
// import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory
// import org.allbinary.game.layer.special.GDConditionWithGroupActions
// import org.allbinary.game.layout.GDObject
// import org.allbinary.graphics.GPoint
// import org.allbinary.graphics.PointFactory
// import org.allbinary.graphics.Rectangle
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.graphics.color.BasicColorUtil
// import org.allbinary.graphics.color.SmallBasicColorCacheFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.game.layer.GDRotationBehaviorFactory
// import org.allbinary.game.configuration.feature.Features
// import org.allbinary.graphics.opengles.OpenGLFeatureFactory
// import org.allbinary.logic.NullUtil

@global export class GDGlobalsGDResources extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDGlobalsGDResources";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDGlobalsGDResources.jclinitDone) return;
        const jsaved = JThrowable.take(); GDGlobalsGDResources.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDGlobalsGDResources.jclinitDone = true;
        GDGlobalsGDResources.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GDGlobalsGDResources.jclinit();
        return GDGlobalsGDResources.jv_instance;
    }
    static set instance(value: Object | null) {
        GDGlobalsGDResources.jclinit();
        GDGlobalsGDResources.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDGlobalsGDResources.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    basicColorUtil: BasicColorUtil | null = null;
    pointFactory: PointFactory | null = null;
    smallBasicColorCacheFactory: SmallBasicColorCacheFactory | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    specialAnimationResources: GDGlobalSpecialAnimationResources | null = null;
    animationInterfaceFactoryInterfaceFactory: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory | null = null;

    jfields_GDGlobalsGDResources(): void {
    this.basicColorUtil = BasicColorUtil.getInstance();
    this.pointFactory = PointFactory.getInstance();
    this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    this.specialAnimationResources = GDGlobalSpecialAnimationResources.getInstance();
    this.animationInterfaceFactoryInterfaceFactory = new GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory().jinit_GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_0();
    }
    

    static getInstanceOrCreate(): GDGlobalsGDResources | null {
        if (JThrowable.pending !== null) return null;
        if (GDGlobalsGDResources.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GDGlobalsGDResources().jinit_GDGlobalsGDResources_0(); if (JThrowable.pending !== null) return null; GDGlobalsGDResources.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GDGlobalsGDResources | null&gt;(GDGlobalsGDResources.instance);
    }
    

    static getInstance(): GDGlobalsGDResources | null {
        return changetype&lt;GDGlobalsGDResources | null&gt;(GDGlobalsGDResources.instance);
    }
    

    jinit_GDGlobalsGDResources_0(): GDGlobalsGDResources {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance());
        this.jfields_GDGlobalsGDResources(); if (JThrowable.pending !== null) return this;
        this.logUtil!.putF(this.commonStrings!.START, this, this.commonStrings!.CONSTRUCTOR); if (JThrowable.pending !== null) return this;
        let features: Features | null = Features.getInstance(); if (JThrowable.pending !== null) return this;
        let openGLFeatureFactory: OpenGLFeatureFactory | null = OpenGLFeatureFactory.getInstance(); if (JThrowable.pending !== null) return this;
        let isThreed: bool = false;
        if (features!.isFeature(openGLFeatureFactory!.OPENGL_2D_AND_3D) || features!.isFeature(openGLFeatureFactory!.OPENGL_3D)) { if (JThrowable.pending !== null) return this;
            isThreed = true;
        } if (JThrowable.pending !== null) return this;
        this.animationInterfaceFactoryInterfaceFactory!.init_1(-1); if (JThrowable.pending !== null) return this;
        let scale: f32 = jnp&lt;GDConfig | null&gt;(GDConfig.getInstance()).getGameScale((&lt;f32&gt;1.0), (&lt;f32&gt;1.0), (&lt;f32&gt;1.0)); if (JThrowable.pending !== null) return this;
        let colorAsInt: i32 = 0;
        let basicColor: BasicColor | null = null;
        let size: i32 = 0;
        this.logUtil!.putF(this.commonStrings!.END, this, this.commonStrings!.CONSTRUCTOR); if (JThrowable.pending !== null) return this;
        return this;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
