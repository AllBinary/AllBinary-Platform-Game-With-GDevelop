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
<xsl:when test="true()"><xsl:text>//instancesAsString=,
/* Generated Code Do Not Modify */
package org.allbinary.animation.image;

import javax.microedition.lcdui.Image;
import javax.microedition.lcdui.Font;
import org.allbinary.animation.AnimationBehaviorFactory;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.IndexedAnimationBehaviorFactory;
import org.allbinary.animation.NullRotationAnimationFactory;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.compound.SliderAnimationInterfaceFactory;
import org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory;
import org.allbinary.animation.resource.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory;
import org.allbinary.animation.image.LazyImageRotationAnimationFactory;
import org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory;
import org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory;
import org.allbinary.animation.text.CustomTextAnimationFactory;
import org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory;
import org.allbinary.game.canvas.GDGlobalSpecialAnimationResources;
import org.allbinary.game.resource.ResourceLoadingLevelFactory;
import org.allbinary.graphics.opengles.OpenGLFeatureFactory;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.feature.GraphicsFeatureFactory;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.image.ImageCache;
import org.allbinary.image.ImageCacheFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.math.PrimitiveIntUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.StdUtil;
import org.allbinary.util.ABHashtable;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;

@groovy.transform.CompileStatic
public class GDGameGlobalGameResourcesImage</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>dAnimationInterfaceFactoryInterfaceFactory extends </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory {
    private final PointFactory pointFactory = PointFactory.getInstance();

    private final GDGlobalSpecialAnimationResources specialAnimationResources = GDGlobalSpecialAnimationResources.getInstance();

    //$layoutIndex != 1
    public final float scale = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f);

    public GDGameGlobalGameResourcesImage</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>dAnimationInterfaceFactoryInterfaceFactory() {
        super('Game Image Animations', StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable());
    }

    public void init(int level) throws Exception {
        this.init(ImageCacheFactory.getInstance(), level);
    }

    protected void init(ImageCache imageCache, int level) throws Exception {
        if (this.isInitialized()) {
            return;
        }
        //  ProgressCanvasFactory.getInstance();
        try {
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.CONSTRUCTOR, e);
        }
        super.init(level);
    }

    //objectsAssign - j2seAnimationFactory - START
    @groovy.transform.PackageScope final int NaN = 0;

    private final short angleIncrement = ((short) (1));

    private final int[] sequenceArray = new int[] {-1};

    //objectsAssign - j2seAnimationFactory - END
    public boolean isLoadingLevel(int level) {
        if (level == ResourceLoadingLevelFactory.getInstance().@LOAD_GAME.getLevel()) {
            return true;
        } else {
            return super.isLoadingLevel(level);
        }
    }

    public boolean isFeature() {
        Features features = Features.getInstance();
        if (features.isFeature(GraphicsFeatureFactory.getInstance().@IMAGE_GRAPHICS) &amp;&amp; features.isFeature(GraphicsFeatureFactory.getInstance().@IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; !features.isDefault(OpenGLFeatureFactory.getInstance().@OPENGL)) {
            return true;
        } else {
            return false;
        }
    }

    private void addRectangles() throws Exception {
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
