<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />
    <xsl:param name="GD_CURRENT_INDEX" select="0" />
    <xsl:param name="GD_NODE_IDS" />
    <xsl:variable name="index" select="number($GD_CURRENT_INDEX)" />
    <xsl:variable name="scene" select="/game/layouts[position() = $index + 1]" />
    <xsl:variable name="gd" select="concat('GD', $index)" />
    <xsl:variable name="prefix" select="concat($gd, 'SpecialAnimation')" />
    <xsl:variable name="externals" select="/game/externalLayouts[associatedLayout = $scene/name]" />
    <xsl:variable name="externalEvents" select="/game/externalEvents[associatedLayout = $scene/name]" />
    <xsl:variable name="lower" select="'abcdefghijklmnopqrstuvwxyz'" />
    <xsl:variable name="upper" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ'" />

    <xsl:template name="dart-import">
        <xsl:param name="type" />
        <xsl:param name="folder" select="'org/allbinary/game/canvas'" />
<xsl:text>import 'package:allbinary/</xsl:text><xsl:value-of select="$folder" />/<xsl:value-of select="$type" />.dart' show <xsl:value-of select="$type" />;
</xsl:template>

    <xsl:template name="dart-class">
        <xsl:param name="class" />
        <xsl:param name="package" select="'org.allbinary.game.canvas'" />
        <xsl:param name="base" select="'Object'" />
        <xsl:param name="imports" />
        <xsl:param name="fields" />
        <xsl:param name="setup" />
        <xsl:param name="body" />
<xsl:text>// Generated Code Do Not Modify
// package </xsl:text><xsl:value-of select="$package" /><xsl:text>
// ignore_for_file: unused_import, unused_local_variable, unnecessary_non_null_assertion, unnecessary_cast

import 'package:allbinary/allbinary_java.dart';
</xsl:text>
        <xsl:if test="$base='SpecialAnimation'">
<xsl:text>import 'package:allbinary/org/allbinary/animation/AnimationBehavior.dart';
import 'package:allbinary/org/allbinary/animation/special/SpecialAnimation.dart';
</xsl:text>
        </xsl:if>
        <xsl:value-of select="$imports" />
<xsl:text>
class </xsl:text><xsl:value-of select="$class" /><xsl:if test="$base!='Object'"> extends <xsl:value-of select="$base" /></xsl:if> {
    static final <xsl:value-of select="$class" /> instance = <xsl:value-of select="$class" />();
    static <xsl:value-of select="$class" /> getInstance() =&gt; instance;
<xsl:value-of select="$fields" />
<xsl:text>    </xsl:text><xsl:value-of select="$class" />()<xsl:if test="$base='SpecialAnimation'"> : super(AnimationBehavior.getInstance())</xsl:if> {
<xsl:value-of select="$setup" />
    }
<xsl:value-of select="$body" />
}
    </xsl:template>
    <xsl:template name="node-ref">
        <xsl:param name="id" select="number(substring(generate-id(),2)) - 65536" />
        <xsl:text>game.nodeArray[game.NODE_</xsl:text><xsl:value-of select="$id" /><xsl:text>]!</xsl:text>
    </xsl:template>
    <xsl:template name="slot">
        <xsl:param name="name" />
        <xsl:variable name="target" select="($scene/objects | $scene/objectsGroups)[name = $name]" />
        <xsl:if test="count($target) != 1">
            <xsl:message terminate="yes">Unknown Dart scene object <xsl:value-of select="$name" />.</xsl:message>
        </xsl:if>
        <xsl:value-of select="count($target/preceding::objects | $target/preceding::objectsGroups)" />
    </xsl:template>
</xsl:stylesheet>
