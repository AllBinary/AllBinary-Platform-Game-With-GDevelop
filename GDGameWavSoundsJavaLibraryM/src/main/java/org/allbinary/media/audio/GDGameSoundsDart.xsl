<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>/*
 *game
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.media.audio

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/media/audio/BaseSoundsFactory.dart';
import 'package:allbinary/org/allbinary/media/audio/Sound.dart';
import 'package:allbinary/org/allbinary/media/audio/SelectSound.dart';
import 'package:allbinary/org/allbinary/media/audio/ErrorSound.dart';

</xsl:text>
<xsl:for-each select="layouts"><xsl:text>import 'package:allbinary/org/allbinary/media/audio/GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory.dart';
import 'package:allbinary/org/allbinary/media/audio/GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory.dart';
</xsl:text></xsl:for-each>
<xsl:text>class GDGameSounds extends BaseSoundsFactory {
    late List&lt;Sound?&gt; soundInterfaceArray;

    // Java field initializers run after the base constructor
    void initFieldsGDGameSounds() {
    this.soundInterfaceArray = List&lt;Sound?&gt;.filled(0, null);
    }

    GDGameSounds() {
        this.initFieldsGDGameSounds();
    }
    

    @override
    void init() {
        int index = 0;
        final BasicArrayList list = BasicArrayListD();
        list.add(SelectSound.getInstance());
        list.add(ErrorSound.getInstance());
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>        final GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.getInstance();
        list.addAllList(gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.soundList);
        final GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.getInstance();
        list.addAllList(gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.soundList);
</xsl:text></xsl:for-each>
<xsl:text>        final int size = list.size();
        this.soundInterfaceArray = List&lt;Sound?&gt;.filled(size, null);
        for (int index2 = 0; index2 &lt; size; index2++) {
            this.soundInterfaceArray[index2] = jJavaCast&lt;Sound&gt;(list.get(index2));
        }
    }
    

    @override
    List&lt;Sound?&gt; getSoundInterfaceArray() {
        return this.soundInterfaceArray;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
