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
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneCommonDart.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneAnimationDart.xsl" />
    <xsl:template match="/game">
        <xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDSpecialAnimation.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGameGlobals.dart';
import 'package:allbinary/org/allbinary/logic/NullUtil.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorSetUtil.dart';
</xsl:text>
        <xsl:if test="objects">
        <xsl:text>import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
</xsl:text>
        </xsl:if>
        <xsl:text>
class GDGlobalsSpecialAnimation extends GDSpecialAnimation {
    static final GDGlobalsSpecialAnimation instance = GDGlobalsSpecialAnimation();
    static GDGlobalsSpecialAnimation getInstance() => instance;

    final nullUtil = NullUtil.getInstance();
    final gameGlobals = GDGameGlobals.getInstance();

    @override
    void process([dynamic timeDelta = jnone]) {
        if (identical(timeDelta, jnone)) return super.process();
</xsl:text>
        <xsl:call-template name="animation-objects"><xsl:with-param name="state" select="'gameGlobals'" /></xsl:call-template>
        <xsl:text>    }

    void paint(dynamic graphics, int x, int y) {
</xsl:text>
        <xsl:call-template name="animation-color" />
        <xsl:text>    }
}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
