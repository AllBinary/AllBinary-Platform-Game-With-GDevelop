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
package org.allbinary.media.audio;

import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

class GDGameSounds extends BaseSoundsFactory {
    private var soundInterfaceArray : haxe.ds.Vector&lt;Sound&gt;;
    public override function init() : Void {
        var index : Int = 0;
        final list : BasicArrayList = new BasicArrayListD();
        list.add(SelectSound.getInstance());
        list.add(ErrorSound.getInstance());
        final gd0GameMusicFactory : GD0GameMusicFactory = GD0GameMusicFactory.getInstance();
        list.addAllList(gd0GameMusicFactory.soundList);
        final gd0GameSoundsFactory : GD0GameSoundsFactory = GD0GameSoundsFactory.getInstance();
        list.addAllList(gd0GameSoundsFactory.soundList);
        final gd1GameMusicFactory : GD1GameMusicFactory = GD1GameMusicFactory.getInstance();
        list.addAllList(gd1GameMusicFactory.soundList);
        final gd1GameSoundsFactory : GD1GameSoundsFactory = GD1GameSoundsFactory.getInstance();
        list.addAllList(gd1GameSoundsFactory.soundList);
        final size : Int = list.size();
        this.soundInterfaceArray = haxe.ds.Vector.fromArrayCopy([for (index in 0...size) null]);
        for (index2 in 0...size) {
            this.soundInterfaceArray[index2] = (cast list.get(index2) : Sound);
        }
    }

    // throws Exception
    public override function getSoundInterfaceArray() : haxe.ds.Vector&lt;Sound&gt; {
        return this.soundInterfaceArray;
    }

    public function new() {
        super();
        this.soundInterfaceArray = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    }
}</xsl:text>
</xsl:template>
</xsl:stylesheet>
