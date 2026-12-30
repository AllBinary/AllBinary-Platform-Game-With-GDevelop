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
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD

@global export class GDGameSounds extends BaseSoundsFactory {

    jclassName(): string {
        return "org.allbinary.media.audio.GDGameSounds";
    }
    soundInterfaceArray: StaticArray&lt;Sound | null&gt; | null = null;

    jfields_GDGameSounds(): void {
    this.soundInterfaceArray = new StaticArray&lt;Sound | null&gt;(0);
    }

    jinit_GDGameSounds_0(): GDGameSounds {
        super.jinit_BaseSoundsFactory_0();
        this.jfields_GDGameSounds();
        return this;
    }
    

    init(): void {
        if (JThrowable.pending !== null) return;
        let index: i32 = 0;
        let list: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return;
        list!.add(SelectSound.getInstance()); if (JThrowable.pending !== null) return;
        list!.add(ErrorSound.getInstance()); if (JThrowable.pending !== null) return;
        let gd0GameMusicFactory: GD0GameMusicFactory | null = GD0GameMusicFactory.getInstance(); if (JThrowable.pending !== null) return;
        list!.addAllList(gd0GameMusicFactory!.soundList); if (JThrowable.pending !== null) return;
        let gd0GameSoundsFactory: GD0GameSoundsFactory | null = GD0GameSoundsFactory.getInstance(); if (JThrowable.pending !== null) return;
        list!.addAllList(gd0GameSoundsFactory!.soundList); if (JThrowable.pending !== null) return;
        let gd1GameMusicFactory: GD1GameMusicFactory | null = GD1GameMusicFactory.getInstance(); if (JThrowable.pending !== null) return;
        list!.addAllList(gd1GameMusicFactory!.soundList); if (JThrowable.pending !== null) return;
        let gd1GameSoundsFactory: GD1GameSoundsFactory | null = GD1GameSoundsFactory.getInstance(); if (JThrowable.pending !== null) return;
        list!.addAllList(gd1GameSoundsFactory!.soundList); if (JThrowable.pending !== null) return;
        let size: i32 = list!.size(); if (JThrowable.pending !== null) return;
        this.soundInterfaceArray = new StaticArray&lt;Sound | null&gt;(size);
        for (let index2: i32 = 0; index2 &lt; size; index2++) {
            JArrays.put(this.soundInterfaceArray, index2, changetype&lt;Sound | null&gt;(list!.get(index2))); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    getSoundInterfaceArray(): StaticArray&lt;Sound | null&gt; | null {
        return this.soundInterfaceArray;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
