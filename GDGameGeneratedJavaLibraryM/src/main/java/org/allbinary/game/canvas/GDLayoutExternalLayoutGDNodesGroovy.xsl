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
<xsl:variable name="symbolPhase1" select="(//layouts)[1]/name"/>
<xsl:variable name="symbolTitle" select="(//objects)[21]/name"/>
<xsl:choose>
<xsl:when test="$GD_CURRENT_INDEX = 0"><xsl:text>/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

//LayoutExternalEvent name=</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>
@groovy.transform.CompileStatic
public class GD0SpecialAnimationExternalLayoutGDNodes extends SpecialAnimation {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD0SpecialAnimationExternalLayoutGDNodes getInstance() {
        if (GD0SpecialAnimationExternalLayoutGDNodes.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0SpecialAnimationExternalLayoutGDNodes.instance = new GD0SpecialAnimationExternalLayoutGDNodes();
        }
        return ((GD0SpecialAnimationExternalLayoutGDNodes) GD0SpecialAnimationExternalLayoutGDNodes.instance);
    }

    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

    public final BasicArrayList layoutNameList = new BasicArrayListD();

    public final BasicArrayList layoutGDNodeList = new BasicArrayListD();

    private GD0SpecialAnimationImageResources createSpecialAnimationImageResources() {
        try {
            return GD0SpecialAnimationImageResources.getInstanceOrCreate();
        } catch (Exception e) {
            this.@logUtil.put(String.valueOf(this.@commonStrings.EXCEPTION_LABEL) + 'GD0SpecialAnimationImageResources', this, this.@commonStrings.CONSTRUCTOR, e);
        }
        return null;
    }

    private GD0SpecialAnimationGDResources createSpecialAnimationGDResources() {
        try {
            return GD0SpecialAnimationGDResources.getInstanceOrCreate();
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.CONSTRUCTOR, e);
        }
        return null;
    }

    private GD0SpecialAnimationExternalLayoutGDNodes() {
        super(AnimationBehavior.getInstance());
        try {
            this.@logUtil.putF(this.@commonStrings.START, this, this.@commonStrings.CONSTRUCTOR);
            final GD0SpecialAnimationImageResources imageResources = this.createSpecialAnimationImageResources();
            final GD0SpecialAnimationGDResources resources = this.createSpecialAnimationGDResources();
            //externalLayouts - externalLayoutsGDNodes
            GD0Game0ExternalLinkLayoutGDNode.getInstance().init(imageResources, resources);
            this.layoutNameList.add('Landscape</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>s');
            this.layoutGDNodeList.add(this.globals.@Landscape</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>sGDNode);
            //externalLayouts - externalLayoutsGDNodes
            GD0Game1ExternalLinkLayoutGDNode.getInstance().init(imageResources, resources);
            this.layoutNameList.add('Portrait</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>s');
            this.layoutGDNodeList.add(this.globals.@Portrait</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>sGDNode);
            this.@logUtil.putF(this.@commonStrings.END, this, this.@commonStrings.CONSTRUCTOR);
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.CONSTRUCTOR, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 1"><xsl:text>/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

//LayoutExternalEvent name=</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>
@groovy.transform.CompileStatic
public class GD1SpecialAnimationExternalLayoutGDNodes extends SpecialAnimation {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD1SpecialAnimationExternalLayoutGDNodes getInstance() {
        if (GD1SpecialAnimationExternalLayoutGDNodes.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD1SpecialAnimationExternalLayoutGDNodes.instance = new GD1SpecialAnimationExternalLayoutGDNodes();
        }
        return ((GD1SpecialAnimationExternalLayoutGDNodes) GD1SpecialAnimationExternalLayoutGDNodes.instance);
    }

    private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

    public final BasicArrayList layoutNameList = new BasicArrayListD();

    public final BasicArrayList layoutGDNodeList = new BasicArrayListD();

    private GD1SpecialAnimationImageResources createSpecialAnimationImageResources() {
        try {
            return GD1SpecialAnimationImageResources.getInstanceOrCreate();
        } catch (Exception e) {
            this.@logUtil.put(String.valueOf(this.@commonStrings.EXCEPTION_LABEL) + 'GD1SpecialAnimationImageResources', this, this.@commonStrings.CONSTRUCTOR, e);
        }
        return null;
    }

    private GD1SpecialAnimationGDResources createSpecialAnimationGDResources() {
        try {
            return GD1SpecialAnimationGDResources.getInstanceOrCreate();
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.CONSTRUCTOR, e);
        }
        return null;
    }

    private GD1SpecialAnimationExternalLayoutGDNodes() {
        super(AnimationBehavior.getInstance());
        try {
            this.@logUtil.putF(this.@commonStrings.START, this, this.@commonStrings.CONSTRUCTOR);
            final GD1SpecialAnimationImageResources imageResources = this.createSpecialAnimationImageResources();
            final GD1SpecialAnimationGDResources resources = this.createSpecialAnimationGDResources();
            this.@logUtil.putF(this.@commonStrings.END, this, this.@commonStrings.CONSTRUCTOR);
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.CONSTRUCTOR, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDLayoutExternalLayoutGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
