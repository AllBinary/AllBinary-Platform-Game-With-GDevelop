<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:param name="GDNAME"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:output method="text"/>
<xsl:template match="/">
<xsl:text>// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.gd.resource

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/media/audio/Sound.dart';
import 'package:allbinary/org/allbinary/media/audio/CompositeSound.dart';

class GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound extends CompositeSound {
    static Sound soundInterface = GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound();
    

    GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound() : super("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav") {
        
    }
    

    static Sound getInstance() {
        return GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.soundInterface;
    }
    

    @override
    int getDuration() {
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
