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
<xsl:variable name="symbolBomb" select="(//objects)[16]/name"/>
<xsl:variable name="symbolPhase1" select="(//layouts)[1]/name"/>
<xsl:variable name="symbolTitle" select="(//objects)[21]/name"/>
<xsl:choose>
<xsl:when test="$GD_CURRENT_INDEX = 0"><xsl:text>//game
/* Generated Code Do Not Modify */
package org.allbinary.media.audio;

import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.game.gd.resource.GDLowrandomSound;
import org.allbinary.game.gd.resource.GDLaserretro004Sound;
import org.allbinary.game.gd.resource.GD</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Laserretro003Sound;
import org.allbinary.game.gd.resource.GDTwotone2Sound;
import org.allbinary.game.gd.resource.GDRetroExplosionShort07Sound;
import org.allbinary.game.gd.resource.GDRetroExplosionShort08Sound;
import org.allbinary.game.gd.resource.GDRetroExplosionShort10Sound;

//Layout name=</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>
@groovy.transform.CompileStatic
public class GD0GameSoundsFactory {
    private static final GD0GameSoundsFactory instance = new GD0GameSoundsFactory();

    public static GD0GameSoundsFactory getInstance() {
        return GD0GameSoundsFactory.instance;
    }

    private final LogUtil logUtil = LogUtil.getInstance();

    private final CommonStrings commonStrings = CommonStrings.getInstance();

    public final BasicArrayList soundList = new BasicArrayListD();

    public GD0GameSoundsFactory() {
        try {
            this.logUtil.putF(this.commonStrings.@CONSTRUCTOR, this, this.commonStrings.@CONSTRUCTOR);
            //Audio File with Action - lowrandom.ogg
            this.soundList.add(GDLowrandomSound.getInstance());
            //Audio File with Action - laserretro_004.ogg
            this.soundList.add(GDLaserretro004Sound.getInstance());
            //Audio File with Action - bomb_laserretro_003.ogg
            this.soundList.add(GD</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>Laserretro003Sound.getInstance());
            //Audio File with Action - twotone2.ogg
            this.soundList.add(GDTwotone2Sound.getInstance());
            //Audio File with Action - retro_explosion_short_07.ogg
            this.soundList.add(GDRetroExplosionShort07Sound.getInstance());
            //Audio File with Action - retro_explosion_short_08.ogg
            this.soundList.add(GDRetroExplosionShort08Sound.getInstance());
            //Audio File with Action - retro_explosion_short_10.ogg
            this.soundList.add(GDRetroExplosionShort10Sound.getInstance());
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.@EXCEPTION, this, this.commonStrings.@CONSTRUCTOR, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 1"><xsl:text>//game
/* Generated Code Do Not Modify */
package org.allbinary.media.audio;

import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

//Layout name=</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>
@groovy.transform.CompileStatic
public class GD1GameSoundsFactory {
    private static final GD1GameSoundsFactory instance = new GD1GameSoundsFactory();

    public static GD1GameSoundsFactory getInstance() {
        return GD1GameSoundsFactory.instance;
    }

    private final LogUtil logUtil = LogUtil.getInstance();

    private final CommonStrings commonStrings = CommonStrings.getInstance();

    public final BasicArrayList soundList = new BasicArrayListD();

    public GD1GameSoundsFactory() {
        try {
            this.logUtil.putF(this.commonStrings.@CONSTRUCTOR, this, this.commonStrings.@CONSTRUCTOR);
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.@EXCEPTION, this, this.commonStrings.@CONSTRUCTOR, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GameSoundsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
