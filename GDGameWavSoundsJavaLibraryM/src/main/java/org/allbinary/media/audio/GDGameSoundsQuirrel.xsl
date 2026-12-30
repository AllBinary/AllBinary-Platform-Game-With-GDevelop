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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameSounds</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *game
 */
// Generated Code Do Not Modify
// package org.allbinary.media.audio

::GDGameSounds &lt;- class(::BaseSoundsFactory) {
    static jclassname = "GDGameSounds";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    soundInterfaceArray = null;

    function initFields_GDGameSounds() {
        this.soundInterfaceArray = ::jnewarray(0, null);
    }

    function jinit_GDGameSounds_0() {
        ::BaseSoundsFactory.jinit_BaseSoundsFactory_0.call(this);
        this.initFields_GDGameSounds();
        return this;
    }
    

    function init_0() {
        local index = 0;
        local list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        list.add_1(::SelectSound.getInstance_0());
        list.add_1(::ErrorSound.getInstance_0());
        local gd0GameMusicFactory = ::GD0GameMusicFactory.getInstance_0();
        list.addAllList_1(gd0GameMusicFactory.soundList);
        local gd0GameSoundsFactory = ::GD0GameSoundsFactory.getInstance_0();
        list.addAllList_1(gd0GameSoundsFactory.soundList);
        local gd1GameMusicFactory = ::GD1GameMusicFactory.getInstance_0();
        list.addAllList_1(gd1GameMusicFactory.soundList);
        local gd1GameSoundsFactory = ::GD1GameSoundsFactory.getInstance_0();
        list.addAllList_1(gd1GameSoundsFactory.soundList);
        local size = list.size_0();
        this.soundInterfaceArray = ::jnewarray(size, null);
        for (local index2 = 0; (index2 &lt; size); index2++) {
            this.soundInterfaceArray[index2] = list.get_1(index2);
        }
    }
    

    function getSoundInterfaceArray_0() {
        return this.soundInterfaceArray;
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
