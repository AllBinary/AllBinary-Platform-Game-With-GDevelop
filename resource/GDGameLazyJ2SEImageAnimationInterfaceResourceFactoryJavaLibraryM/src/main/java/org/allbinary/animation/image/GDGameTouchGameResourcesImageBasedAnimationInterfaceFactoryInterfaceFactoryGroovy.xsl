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
<xsl:variable name="symbolBackground" select="(//objects)[8]/name"/>
<xsl:variable name="symbolBase" select="(//objects)[19]/name"/>
<xsl:variable name="symbolBomb" select="(//objects)[16]/name"/>
<xsl:variable name="symbolCount" select="(//objects)[17]/name"/>
<xsl:variable name="symbolFire" select="(//objects)[12]/name"/>
<xsl:variable name="symbolInstruction1" select="(//objects)[22]/name"/>
<xsl:variable name="symbolInstruction2" select="(//objects)[23]/name"/>
<xsl:variable name="symbolLeft" select="(//objects)[10]/name"/>
<xsl:variable name="symbolRight" select="(//objects)[11]/name"/>
<xsl:variable name="symbolScoreNUM" select="(//objects)[14]/name"/>
<xsl:variable name="symbolScoreTEXT" select="(//objects)[13]/name"/>
<xsl:variable name="symbolShip" select="(//objects)[7]/name"/>
<xsl:variable name="symbolTitle" select="(//objects)[21]/name"/>
<xsl:choose>
<xsl:when test="$GD_CURRENT_INDEX = 0"><xsl:text>//instancesAsString=,:</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM,Below:</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>,
/* Generated Code Do Not Modify */
package org.allbinary.animation.image;

import javax.microedition.lcdui.Image;
import org.allbinary.animation.AnimationBehaviorFactory;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.IndexedAnimationBehaviorFactory;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.image.LazyImageRotationAnimationFactory;
import org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory;
import org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory;
import org.allbinary.animation.resource.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0SpecialAnimationResources;
import org.allbinary.graphics.opengles.OpenGLFeatureFactory;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.feature.GraphicsFeatureFactory;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.image.ImageCache;
import org.allbinary.image.ImageCacheFactory;
import org.allbinary.image.opengles.OpenGLImageCacheFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.math.PrimitiveIntUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.media.ScaleProperties;
import org.allbinary.logic.StdUtil;
import org.allbinary.util.ABHashtable;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;

@groovy.transform.CompileStatic
public class GD0GameTouchGameResourcesImage</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>dAnimationInterfaceFactoryInterfaceFactory extends </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory {
    private final PointFactory pointFactory = PointFactory.getInstance();

    private final GD0SpecialAnimationResources specialAnimationResources = GD0SpecialAnimationResources.getInstance();

    //scaleProperty
    private final float scale = GD0LayoutUtil.getInstance().@scale;

    private final float halfScale = ((float) ((((float) this.scale)) / 2));

    //same as AndroidUtil.isAndroid ? scale : scale / 2.0f;
    private final float scaleTouchButtons = 1;

    private final int animationScale = 1;

    public GD0GameTouchGameResourcesImage</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>dAnimationInterfaceFactoryInterfaceFactory(final ABHashtable&lt;Object, Object&gt; hashtable, final ABHashtable&lt;Object, Object&gt; rectangleHashtable, final ABHashtable&lt;Object, Object&gt; rectangleArrayHashtable) {
        super('Game Image Animations', hashtable, rectangleHashtable, rectangleArrayHashtable);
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
            //objectsAssign - touchAnimationFactory - START
            final int NaN = 0;
            final short angleIncrement = ((short) (1));
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.CONSTRUCTOR, e);
        }
        super.init(level);
    }

    public boolean isLoadingLevel(int level) {
        if (level == 1) {
            return true;
        }
        //}
        return false;
    }

    public boolean isFeature() {
        final Features features = Features.getInstance();
        final GraphicsFeatureFactory graphicsFeatureFactory = GraphicsFeatureFactory.getInstance();
        final OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        if (features.isFeature(graphicsFeatureFactory.@IMAGE_GRAPHICS) &amp;&amp; features.isFeature(graphicsFeatureFactory.@IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; features.isDefault(openGLFeatureFactory.@OPENGL) &amp;&amp; (features.isFeature(openGLFeatureFactory.@OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.@OPENGL_3D))) {
            return true;
        } else {
            return false;
        }
    }

    private void addRectangles() throws Exception {
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 1"><xsl:text>//instancesAsString=,:</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b,
/* Generated Code Do Not Modify */
package org.allbinary.animation.image;

import javax.microedition.lcdui.Image;
import org.allbinary.animation.AnimationBehaviorFactory;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite;
import org.allbinary.animation.IndexedAnimationBehaviorFactory;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.image.LazyImageRotationAnimationFactory;
import org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory;
import org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory;
import org.allbinary.animation.resource.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory;
import org.allbinary.game.canvas.GD1LayoutUtil;
import org.allbinary.game.canvas.GD1SpecialAnimationResources;
import org.allbinary.graphics.opengles.OpenGLFeatureFactory;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.feature.GraphicsFeatureFactory;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.image.ImageCache;
import org.allbinary.image.ImageCacheFactory;
import org.allbinary.image.opengles.OpenGLImageCacheFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.math.PrimitiveIntUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.media.ScaleProperties;
import org.allbinary.logic.StdUtil;
import org.allbinary.util.ABHashtable;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;

@groovy.transform.CompileStatic
public class GD1GameTouchGameResourcesImage</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>dAnimationInterfaceFactoryInterfaceFactory extends </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory {
    private final PointFactory pointFactory = PointFactory.getInstance();

    private final GD1SpecialAnimationResources specialAnimationResources = GD1SpecialAnimationResources.getInstance();

    //scaleProperty
    private final float scale = GD1LayoutUtil.getInstance().@scale;

    private final float halfScale = ((float) ((((float) this.scale)) / 2));

    private final float scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f);

    private final int animationScale = 1;

    public GD1GameTouchGameResourcesImage</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>dAnimationInterfaceFactoryInterfaceFactory(final ABHashtable&lt;Object, Object&gt; hashtable, final ABHashtable&lt;Object, Object&gt; rectangleHashtable, final ABHashtable&lt;Object, Object&gt; rectangleArrayHashtable) {
        super('Game Image Animations', hashtable, rectangleHashtable, rectangleArrayHashtable);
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
            //objectsAssign - touchAnimationFactory - START
            final int NaN = 0;
            final short angleIncrement = ((short) (1));
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.CONSTRUCTOR, e);
        }
        super.init(level);
    }

    public boolean isLoadingLevel(int level) {
        if (level == 1) {
            return true;
        }
        //}
        return false;
    }

    public boolean isFeature() {
        final Features features = Features.getInstance();
        final GraphicsFeatureFactory graphicsFeatureFactory = GraphicsFeatureFactory.getInstance();
        final OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        if (features.isFeature(graphicsFeatureFactory.@IMAGE_GRAPHICS) &amp;&amp; features.isFeature(graphicsFeatureFactory.@IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; features.isDefault(openGLFeatureFactory.@OPENGL) &amp;&amp; (features.isFeature(openGLFeatureFactory.@OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.@OPENGL_3D))) {
            return true;
        } else {
            return false;
        }
    }

    private void addRectangles() throws Exception {
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDGameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
