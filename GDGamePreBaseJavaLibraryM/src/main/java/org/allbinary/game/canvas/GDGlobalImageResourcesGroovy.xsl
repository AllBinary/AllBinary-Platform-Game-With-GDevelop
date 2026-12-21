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
<xsl:choose>
<xsl:when test="true()"><xsl:text>//instancesAsString=,
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Image;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.canvas.GDGlobalSpecialAnimationResources;
import org.allbinary.game.gd.resource.GDResources;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.image.ImageCache;
import org.allbinary.image.ImageCacheFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.system.PlatformAssetManager;
import org.allbinary.media.image.ImageCopyUtil;
import org.allbinary.media.image.ImageScaleUtil;
import org.allbinary.util.ABHashtable;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.logic.NullUtil;

//Game name=</xsl:text><xsl:value-of select="properties/name"/><xsl:text>
@groovy.transform.CompileStatic
public class GDGlobalSpecialAnimationImageResources extends SpecialAnimation {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GDGlobalSpecialAnimationImageResources getInstanceOrCreate() throws Exception {
        if (GDGlobalSpecialAnimationImageResources.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GDGlobalSpecialAnimationImageResources.instance = new GDGlobalSpecialAnimationImageResources();
        }
        return ((GDGlobalSpecialAnimationImageResources) GDGlobalSpecialAnimationImageResources.instance);
    }

    public static GDGlobalSpecialAnimationImageResources getInstance() {
        return ((GDGlobalSpecialAnimationImageResources) GDGlobalSpecialAnimationImageResources.instance);
    }

    private final ImageCopyUtil imageCopyUtil = ImageCopyUtil.getInstance();

    private final ImageScaleUtil imageScaleUtil = ImageScaleUtil.getInstance();

    private final ImageCache imageCache = ImageCacheFactory.getInstance();

    private final GDResources gdResources = GDResources.getInstance();

    private final GDGlobalSpecialAnimationResources animationInterfaceFactoryInterfaceFactory = GDGlobalSpecialAnimationResources.getInstance();

    private final PlatformAssetManager platformAssetManager = PlatformAssetManager.getInstance();

    //objects - all - touch - END
    public GDGlobalSpecialAnimationImageResources() throws Exception {
        super(AnimationBehavior.getInstance());
        //try {
        this.@logUtil.putF(this.@commonStrings.CONSTRUCTOR, this, this.@commonStrings.CONSTRUCTOR);
        final PointFactory pointFactory = PointFactory.getInstance();
        final ABHashtable&lt;Object, Object&gt; hashTable = this.imageCache.getHashtableP();
        //$layoutIndex != 1
        final float scale = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f);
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
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDGlobalImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
