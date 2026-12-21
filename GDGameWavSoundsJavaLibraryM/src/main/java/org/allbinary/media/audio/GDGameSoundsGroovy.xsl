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
<xsl:when test="true()"><xsl:text>//game
/* Generated Code Do Not Modify */
package org.allbinary.media.audio;

import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

@groovy.transform.CompileStatic
public class GDGameSounds extends </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>SoundsFactory {
    private Sound[] soundInterfaceArray = new Sound[0];

    @Override
    public void init() {
        //soundInterfaceArray = new Sound[1];
        int index = 0;
        final BasicArrayList list = new BasicArrayListD();
        list.add(SelectSound.getInstance());
        list.add(ErrorSound.getInstance());
        final GD0GameMusicFactory gd0GameMusicFactory = GD0GameMusicFactory.getInstance();
        list.addAllList(gd0GameMusicFactory.@soundList);
        final GD0GameSoundsFactory gd0GameSoundsFactory = GD0GameSoundsFactory.getInstance();
        list.addAllList(gd0GameSoundsFactory.@soundList);
        final GD1GameMusicFactory gd1GameMusicFactory = GD1GameMusicFactory.getInstance();
        list.addAllList(gd1GameMusicFactory.@soundList);
        final GD1GameSoundsFactory gd1GameSoundsFactory = GD1GameSoundsFactory.getInstance();
        list.addAllList(gd1GameSoundsFactory.@soundList);
        //soundInterfaceArray = (Sound[]) list.toArrayType(new Sound[list.size()]);
        final int size = list.size();
        this.@soundInterfaceArray = new Sound[size];
        for (int index2 = 0; index2 &lt; size; index2++) {
            this.soundInterfaceArray[index2] = ((Sound) list.get(index2));
        }
    }

    @Override
    public Sound[] getSoundInterfaceArray() throws Exception {
        return this.soundInterfaceArray;
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDGameSounds</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
