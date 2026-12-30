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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *instancesAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.animation.image
// import javax.microedition.lcdui.Image
// import javax.microedition.lcdui.Font
// import org.allbinary.animation.AnimationBehaviorFactory
// import org.allbinary.animation.AnimationInterfaceFactoryInterface
// import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
// import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
// import org.allbinary.animation.IndexedAnimationBehaviorFactory
// import org.allbinary.animation.NullRotationAnimationFactory
// import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
// import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
// import org.allbinary.animation.compound.SliderAnimationInterfaceFactory
// import org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory
// import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
// import org.allbinary.animation.image.LazyImageRotationAnimationFactory
// import org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory
// import org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory
// import org.allbinary.animation.text.CustomTextAnimationFactory
// import org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory
// import org.allbinary.game.canvas.GDGlobalSpecialAnimationResources
// import org.allbinary.game.resource.ResourceLoadingLevelFactory
// import org.allbinary.graphics.opengles.OpenGLFeatureFactory
// import org.allbinary.game.configuration.feature.Features
// import org.allbinary.game.configuration.feature.GraphicsFeatureFactory
// import org.allbinary.game.layer.special.GDConditionWithGroupActions
// import org.allbinary.graphics.PointFactory
// import org.allbinary.graphics.Rectangle
// import org.allbinary.image.ImageCache
// import org.allbinary.image.ImageCacheFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.math.PrimitiveIntUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.communication.log.LogFactory
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.StdUtil
// import org.allbinary.util.ABHashtable
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig

@global export class GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory {

    jclassName(): string {
        return "org.allbinary.animation.image.GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory";
    }
    pointFactory: PointFactory | null = null;
    specialAnimationResources: GDGlobalSpecialAnimationResources | null = null;
    scale: f32 = 0.0;
    NaN: i32 = 0;
    angleIncrement: i16 = 0;
    sequenceArray: StaticArray&lt;i32&gt; | null = null;

    jfields_GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(): void {
    this.pointFactory = PointFactory.getInstance();
    this.specialAnimationResources = GDGlobalSpecialAnimationResources.getInstance();
    this.scale = jnp&lt;GDConfig | null&gt;(GDConfig.getInstance()).getGameScale((&lt;f32&gt;1.0), (&lt;f32&gt;1.0), (&lt;f32&gt;1.0));
    this.NaN = 0;
    this.angleIncrement = 1;
    this.sequenceArray = StaticArray.fromArray&lt;i32&gt;([-1]);
    }
    

    jinit_GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_0(): GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
        if (JThrowable.pending !== null) return this;
        super.jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4("Game Image Animations", jnp(StdUtil.getInstance()).createHashtable(), jnp(StdUtil.getInstance()).createHashtable(), jnp(StdUtil.getInstance()).createHashtable());
        this.jfields_GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    init_1(level: i32): void {
        if (JThrowable.pending !== null) return;
        this.init_2(ImageCacheFactory.getInstance(), level); if (JThrowable.pending !== null) return;
    }
    

    init_2(imageCache: ImageCache | null, level: i32): void {
        if (JThrowable.pending !== null) return;
        if (this.isInitialized()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        do {
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        super.init(level); if (JThrowable.pending !== null) return;
    }
    

    isLoadingLevel(level: i32): bool {
        if (JThrowable.pending !== null) return false;
        if (level == jnp(ResourceLoadingLevelFactory.getInstance()).LOAD_GAME!.getLevel()) { if (JThrowable.pending !== null) return false;
            return true;
        } else { if (JThrowable.pending !== null) return false;
            return super.isLoadingLevel(level);
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    isFeature(): bool {
        if (JThrowable.pending !== null) return false;
        let features: Features | null = Features.getInstance(); if (JThrowable.pending !== null) return false;
        if (features!.isFeature(jnp(GraphicsFeatureFactory.getInstance()).IMAGE_GRAPHICS) &amp;&amp; features!.isFeature(jnp(GraphicsFeatureFactory.getInstance()).IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; !features!.isDefault(jnp(OpenGLFeatureFactory.getInstance()).OPENGL)) { if (JThrowable.pending !== null) return false;
            return true;
        } else { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    addRectangles(): void {
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
