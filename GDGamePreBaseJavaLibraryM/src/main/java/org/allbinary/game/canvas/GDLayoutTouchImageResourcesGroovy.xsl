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
<xsl:variable name="symbolBomb" select="(//objects)[16]/name"/>
<xsl:variable name="symbolCount" select="(//objects)[17]/name"/>
<xsl:variable name="symbolFire" select="(//objects)[12]/name"/>
<xsl:variable name="symbolInstruction1" select="(//objects)[22]/name"/>
<xsl:variable name="symbolInstruction2" select="(//objects)[23]/name"/>
<xsl:variable name="symbolLeft" select="(//objects)[10]/name"/>
<xsl:variable name="symbolPhase1" select="(//layouts)[1]/name"/>
<xsl:variable name="symbolRight" select="(//objects)[11]/name"/>
<xsl:variable name="symbolScoreNUM" select="(//objects)[14]/name"/>
<xsl:variable name="symbolScoreTEXT" select="(//objects)[13]/name"/>
<xsl:variable name="symbolShip" select="(//objects)[7]/name"/>
<xsl:variable name="symbolTitle" select="(//objects)[21]/name"/>
<xsl:choose>
<xsl:when test="$GD_CURRENT_INDEX = 0"><xsl:text>//instancesAsString=,:</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM,Below:</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>,
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Image;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.gd.resource.GDResources;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.image.ImageCache;
import org.allbinary.image.ImageCacheFactory;
import org.allbinary.image.opengles.OpenGLImageCacheFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.system.PlatformAssetManager;
import org.allbinary.media.image.ImageCopyUtil;
import org.allbinary.media.image.ImageScaleUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.util.ABHashtable;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.logic.NullUtil;

//Layout name=</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>
@groovy.transform.CompileStatic
public class GD0SpecialAnimationTouchImageResources extends SpecialAnimation {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD0SpecialAnimationTouchImageResources getInstanceOrCreate() throws Exception {
        if (GD0SpecialAnimationTouchImageResources.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0SpecialAnimationTouchImageResources.instance = new GD0SpecialAnimationTouchImageResources();
        }
        return ((GD0SpecialAnimationTouchImageResources) GD0SpecialAnimationTouchImageResources.instance);
    }

    public static GD0SpecialAnimationTouchImageResources getInstance() {
        return ((GD0SpecialAnimationTouchImageResources) GD0SpecialAnimationTouchImageResources.instance);
    }

    private final ImageCopyUtil imageCopyUtil = ImageCopyUtil.getInstance();

    private final ImageScaleUtil imageScaleUtil = ImageScaleUtil.getInstance();

    private final ImageCache imageCache = ImageCacheFactory.getInstance();

    private final GDResources gdResources = GDResources.getInstance();

    private final GD0SpecialAnimationResources animationInterfaceFactoryInterfaceFactory = GD0SpecialAnimationResources.getInstance();

    //objects - all - touch - END
    public GD0SpecialAnimationTouchImageResources() throws Exception {
        super(AnimationBehavior.getInstance());
        //try {
        this.@logUtil.putF(this.@commonStrings.CONSTRUCTOR, this, this.@commonStrings.CONSTRUCTOR);
        final PointFactory pointFactory = PointFactory.getInstance();
        final ABHashtable&lt;Object, Object&gt; hashTable = this.imageCache.getHashtableP();
        //final int scale = scale2;
        final float scale = GD0LayoutUtil.getInstance().@scale;
        //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
        final int scaleLayout = 1;
        final float scaleTouchButtons = 1.0f;
        //objects - image - cache - START
        int size;
    }

    public void validateSprites(final String name, final String[] resourceArray, final Image[] imageArray) {
        final CommonSeps commonSeps = CommonSeps.getInstance();
        final int size = imageArray.length;
        Image image;
        for (int index = 0; index &lt; size; index++) {
            image = imageArray[index];
            if (image.getWidth() &gt; image.getHeight() &amp;&amp; image.getWidth() % image.getHeight() != 0) {
                this.@logUtil.put(new StringMaker().appendint(index).append(name).appendint(image.getWidth()).append(commonSeps.@COLON).appendint(image.getHeight()).toString(), this, this.@commonStrings.PROCESS, new Exception());
            }
        }
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 1"><xsl:text>//instancesAsString=,:</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b,
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Image;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.gd.resource.GDResources;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.image.ImageCache;
import org.allbinary.image.ImageCacheFactory;
import org.allbinary.image.opengles.OpenGLImageCacheFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.system.PlatformAssetManager;
import org.allbinary.media.image.ImageCopyUtil;
import org.allbinary.media.image.ImageScaleUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.util.ABHashtable;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.logic.NullUtil;

//Layout name=</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>
@groovy.transform.CompileStatic
public class GD1SpecialAnimationTouchImageResources extends SpecialAnimation {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD1SpecialAnimationTouchImageResources getInstanceOrCreate() throws Exception {
        if (GD1SpecialAnimationTouchImageResources.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD1SpecialAnimationTouchImageResources.instance = new GD1SpecialAnimationTouchImageResources();
        }
        return ((GD1SpecialAnimationTouchImageResources) GD1SpecialAnimationTouchImageResources.instance);
    }

    public static GD1SpecialAnimationTouchImageResources getInstance() {
        return ((GD1SpecialAnimationTouchImageResources) GD1SpecialAnimationTouchImageResources.instance);
    }

    private final ImageCopyUtil imageCopyUtil = ImageCopyUtil.getInstance();

    private final ImageScaleUtil imageScaleUtil = ImageScaleUtil.getInstance();

    private final ImageCache imageCache = ImageCacheFactory.getInstance();

    private final GDResources gdResources = GDResources.getInstance();

    private final GD1SpecialAnimationResources animationInterfaceFactoryInterfaceFactory = GD1SpecialAnimationResources.getInstance();

    //objects - all - touch - END
    public GD1SpecialAnimationTouchImageResources() throws Exception {
        super(AnimationBehavior.getInstance());
        //try {
        this.@logUtil.putF(this.@commonStrings.CONSTRUCTOR, this, this.@commonStrings.CONSTRUCTOR);
        final PointFactory pointFactory = PointFactory.getInstance();
        final ABHashtable&lt;Object, Object&gt; hashTable = this.imageCache.getHashtableP();
        //final int scale = scale2;
        final float scale = GD1LayoutUtil.getInstance().@scale;
        //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
        final int scaleLayout = 1;
        final float scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f);
        //objects - image - cache - START
        int size;
    }

    public void validateSprites(final String name, final String[] resourceArray, final Image[] imageArray) {
        final CommonSeps commonSeps = CommonSeps.getInstance();
        final int size = imageArray.length;
        Image image;
        for (int index = 0; index &lt; size; index++) {
            image = imageArray[index];
            if (image.getWidth() &gt; image.getHeight() &amp;&amp; image.getWidth() % image.getHeight() != 0) {
                this.@logUtil.put(new StringMaker().appendint(index).append(name).appendint(image.getWidth()).append(commonSeps.@COLON).appendint(image.getHeight()).toString(), this, this.@commonStrings.PROCESS, new Exception());
            }
        }
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDLayoutTouchImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
