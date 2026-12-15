<?xml version="1.0" encoding="UTF-8"?>
<!--
AllBinary Open License Version 1
Copyright (c) 2011 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />
    <xsl:param name="GD_CURRENT_INDEX" select="0" />
    <xsl:param name="external" select="false()" />
    <xsl:variable name="prefix"><xsl:if test="$external">External</xsl:if></xsl:variable>

    <xsl:template match="/game">
        <xsl:for-each select="layouts[position() = number($GD_CURRENT_INDEX) + 1]">
            <xsl:variable name="layoutIndex" select="number($GD_CURRENT_INDEX)" />
            <xsl:variable name="layoutName" select="name" />
            <xsl:variable name="externalEvents" select="../externalEvents[associatedLayout = $layoutName]" />
            <xsl:variable name="externalLayouts" select="../externalLayouts[associatedLayout = $layoutName]" />
            <xsl:variable name="className" select="concat('GD', $layoutIndex, 'SpecialAnimation', $prefix, 'ActionGDNodes')" />
<xsl:text>// Generated Code Do Not Modify
using System;
using AnimationBehavior = org.allbinary.animation.AnimationBehavior;
using SpecialAnimation = org.allbinary.animation.special.SpecialAnimation;
using GDConfig = org.allbinary.game.layout.GDConfig;
using GDUtil = org.allbinary.game.layout.GDUtil;
using NullUtil = org.allbinary.logic.NullUtil;
using AbeClientInformationInterface = org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
</xsl:text>
            <xsl:if test="($external and ($externalEvents/descendant::events/actions or $externalLayouts/descendant::events/actions)) or (not($external) and descendant::events/actions)">
                <xsl:text>using org.allbinary.game.canvas.node.action;
</xsl:text>
            </xsl:if>
<xsl:text>
namespace org.allbinary.game.canvas;

public class </xsl:text><xsl:value-of select="$className" /><xsl:text> : SpecialAnimation
{
    private static object instance = NullUtil.getInstance().NULL_OBJECT;

    public new static </xsl:text><xsl:value-of select="$className" /><xsl:text> getInstance()
    {
        if (instance == NullUtil.getInstance().NULL_OBJECT)
        {
            instance = new </xsl:text><xsl:value-of select="$className" /><xsl:text>();
        }
        return (</xsl:text><xsl:value-of select="$className" /><xsl:text>) instance;
    }

    private readonly GDUtil gdUtil = GDUtil.getInstance();
    private readonly GDGameGlobals gameGlobals = GDGameGlobals.getInstance();
    private readonly GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    private readonly AbeClientInformationInterface abeClientInformation =
        (AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION;

    private </xsl:text><xsl:value-of select="$className" /><xsl:text>() : base(AnimationBehavior.getInstance())
    {
        try
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            float scale = GD</xsl:text><xsl:value-of select="$layoutIndex" /><xsl:text>LayoutUtil.getInstance().scale;
            int scaleLayout = </xsl:text>
            <xsl:choose>
                <xsl:when test="contains(name, 'Scaled')"><xsl:text>2</xsl:text></xsl:when>
                <xsl:otherwise><xsl:text>1</xsl:text></xsl:otherwise>
            </xsl:choose>
            <xsl:text>;
            float scaleTouchButtons = </xsl:text>
            <xsl:choose>
                <xsl:when test="$layoutIndex = 1">
                    <xsl:text>GDConfig.getInstance().getGameScale(</xsl:text><xsl:value-of select="/game/properties/scale/android" />
                    <xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/html" />
                    <xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/j2se" /><xsl:text>)</xsl:text>
                </xsl:when>
                <xsl:otherwise><xsl:text>1.0f</xsl:text></xsl:otherwise>
            </xsl:choose>
<xsl:text>;
</xsl:text>
            <xsl:choose>
                <xsl:when test="$external">
                    <xsl:apply-templates select="$externalEvents/events" mode="register-actions">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex" />
                    </xsl:apply-templates>
                    <xsl:apply-templates select="$externalLayouts/events" mode="register-actions">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex" />
                    </xsl:apply-templates>
                </xsl:when>
                <xsl:otherwise>
<xsl:text>            GDGlobalSpecialAnimationImageResources globalImageResources =
                GDGlobalSpecialAnimationImageResources.getInstanceOrCreate();

</xsl:text>
                    <xsl:apply-templates select="events" mode="register-actions">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex" />
                    </xsl:apply-templates>
                </xsl:otherwise>
            </xsl:choose>
<xsl:text>            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        }
        catch (Exception e)
        {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }
}
</xsl:text>
        </xsl:for-each>
    </xsl:template>

    <xsl:template match="events" mode="register-actions">
        <xsl:param name="layoutIndex" />
        <xsl:for-each select="actions">
            <xsl:variable name="nodeId" select="number(substring(generate-id(), 2)) - 65536" />
            <xsl:variable name="lastDigit" select="$nodeId mod 10" />
            <xsl:variable name="partition" select="floor($lastDigit div 5)" />
            <xsl:variable name="nodeIndex" select="concat('this.gameGlobals.nodeArray[this.gameGlobals.NODE_', $nodeId, ']')" />
            <xsl:variable name="nodeOwner" select="concat('GD', $layoutIndex, $prefix, 'Action', $partition, 'GDNodes')" />
            <xsl:text>            if (</xsl:text><xsl:value-of select="$nodeIndex" /><xsl:text> != null)
            {
                throw new SystemException("</xsl:text><xsl:value-of select="$nodeId" /><xsl:text>");
            }
            </xsl:text><xsl:value-of select="$nodeIndex" /><xsl:text> = </xsl:text><xsl:value-of select="$nodeOwner" />
            <xsl:text>.getInstance().NODE_</xsl:text><xsl:value-of select="$nodeId" /><xsl:text>;
</xsl:text>
        </xsl:for-each>
        <xsl:apply-templates select="events" mode="register-actions">
            <xsl:with-param name="layoutIndex" select="$layoutIndex" />
        </xsl:apply-templates>
    </xsl:template>
</xsl:stylesheet>
