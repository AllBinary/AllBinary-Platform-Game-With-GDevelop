<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 *
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 *
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 *
 * Created By: Travis Berthelot
 * 
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Command.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';

class GDGameCommandFactory {
    static final GDGameCommandFactory instance = GDGameCommandFactory();
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>    late Command </xsl:text><xsl:value-of select="translate(name, 'abcdefghijklmnopqrstuvwxyz ', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT;
</xsl:text></xsl:for-each>
<xsl:text>    // Java field initializers run after the base constructor
    void initFieldsGDGameCommandFactory() {
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>    this.</xsl:text><xsl:value-of select="translate(name, 'abcdefghijklmnopqrstuvwxyz ', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT = Command.with4("</xsl:text><xsl:value-of select="name"/><xsl:text>", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1);
</xsl:text></xsl:for-each>
<xsl:text>
    }

    GDGameCommandFactory() {
        this.initFieldsGDGameCommandFactory();
    }
    

    static GDGameCommandFactory getInstance() {
        return GDGameCommandFactory.instance;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
