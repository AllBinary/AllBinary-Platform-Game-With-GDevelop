<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:variable name="used" select=".//events/actions[type/value = 'PlayMusic' or type/value = 'PlayMusicCanal']/parameters[2]"/>
<xsl:text>/*
 *game
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.media.audio

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';

</xsl:text>
<xsl:for-each select="/game/resources/resources[file = $used and (contains(file, '.ogg') or contains(file, '.wav') or contains(file, '.mp3'))]">
    <xsl:variable name="fileName">
        <xsl:call-template name="after-lastIndexOf">
            <xsl:with-param name="string" select="file"/>
            <xsl:with-param name="char" select="'/'"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="camel">
        <xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(substring-before($fileName, '.'), '_', ' ')"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="sound" select="translate($camel, ' ', '')"/>
    <xsl:if test="$sound != 'Select' and $sound != 'Error'">
        <xsl:text>import 'package:allbinary/org/allbinary/game/gd/resource/GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound.dart';
</xsl:text>
    </xsl:if>
</xsl:for-each>
<xsl:text>class GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory {
    static final GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory instance = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory();
    late LogUtil logUtil;
    late CommonStrings commonStrings;
    late BasicArrayList soundList;

    // Java field initializers run after the base constructor
    void initFieldsGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory() {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.soundList = BasicArrayListD();
    }
    

    static GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory getInstance() {
        return GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.instance;
    }
    

    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory() {
        this.initFieldsGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory();
        try {
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
</xsl:text>
<xsl:for-each select="/game/resources/resources[file = $used and (contains(file, '.ogg') or contains(file, '.wav') or contains(file, '.mp3'))]">
    <xsl:variable name="fileName">
        <xsl:call-template name="after-lastIndexOf">
            <xsl:with-param name="string" select="file"/>
            <xsl:with-param name="char" select="'/'"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="camel">
        <xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(substring-before($fileName, '.'), '_', ' ')"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="sound" select="translate($camel, ' ', '')"/>
    <xsl:if test="$sound != 'Select' and $sound != 'Error'">
        <xsl:text>            if (!this.soundList.contains(GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound.getInstance())) {
                this.soundList.add(GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound.getInstance());
            }
</xsl:text>
    </xsl:if>
</xsl:for-each>
<xsl:text>        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
        }
    }
}

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
