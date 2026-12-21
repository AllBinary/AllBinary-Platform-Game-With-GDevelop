<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:template match="/game">
<xsl:variable name="scene" select="layouts[position() = $GD_CURRENT_INDEX + 1]"/>
<xsl:variable name="external" select="externalLayouts[associatedLayout = $scene/name][last()]"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:variable name="symbolBase" select="(//objects)[19]/name"/>
<xsl:choose>
<xsl:when test="true()"><xsl:text>//objectsGroupsAsString=,
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.NullAnimationFactory;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.animation.RotationAnimationFactory;
import org.allbinary.animation.image.GDGameGlobalGameResourcesImage</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>dAnimationInterfaceFactoryInterfaceFactory;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.animation.text.CustomTextAnimationFactory;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.identification.Group;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layer.GDCustomGameLayerFactory;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory;
import org.allbinary.game.layer.GDAnimationBehavior</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>;
import org.allbinary.game.layer.GDAnimationBehavior</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Factory;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layout.GDObject;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.game.layer.GDRotationBehaviorFactory;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.graphics.opengles.OpenGLFeatureFactory;
import org.allbinary.logic.NullUtil;

@groovy.transform.CompileStatic
public class GDGlobalsGDResources extends SpecialAnimation {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GDGlobalsGDResources getInstanceOrCreate() throws Exception {
        if (GDGlobalsGDResources.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GDGlobalsGDResources.instance = new GDGlobalsGDResources();
        }
        return ((GDGlobalsGDResources) GDGlobalsGDResources.instance);
    }

    public static GDGlobalsGDResources getInstance() {
        return ((GDGlobalsGDResources) GDGlobalsGDResources.instance);
    }

    private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

    private final PointFactory pointFactory = PointFactory.getInstance();

    private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    private final GDGlobalSpecialAnimationResources specialAnimationResources = GDGlobalSpecialAnimationResources.getInstance();

    private final GDGameGlobalGameResourcesImage</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>dAnimationInterfaceFactoryInterfaceFactory animationInterfaceFactoryInterfaceFactory = new GDGameGlobalGameResourcesImage</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>dAnimationInterfaceFactoryInterfaceFactory();

    //objects - all - //resources - properties
    private GDGlobalsGDResources() throws Exception {
        super(AnimationBehavior.getInstance());
        //try {
        this.@logUtil.putF(this.@commonStrings.START, this, this.@commonStrings.CONSTRUCTOR);
        final Features features = Features.getInstance();
        final OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        boolean isThreed = false;
        if (features.isFeature(openGLFeatureFactory.@OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.@OPENGL_3D)) {
            isThreed = true;
        }
        this.animationInterfaceFactoryInterfaceFactory.init(-1);
        //$layoutIndex != 1
        final float scale = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f);
        int colorAsInt = 0;
        BasicColor basicColor;
        int size = 0;
        //objectsGroups - END
        this.@logUtil.putF(this.@commonStrings.END, this, this.@commonStrings.CONSTRUCTOR);
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDGlobalsGDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
