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
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneCommonAngelScript.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDGlobalsStateAngelScript.xsl" />
    <xsl:template match="/game">
        <xsl:variable name="class" select="'GDGameGlobals'" />
        <xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters" />
        <xsl:variable name="count" select="count(//objectsGroups | //objects)" />
        <xsl:text>// Generated Code Do Not Modify
class GDGameGlobals : GDGlobals
{
    LogUtil@ logUtil;
    StringUtil@ stringUtil;
    BasicColorUtil@ basicColorUtil;
    SmallBasicColorCacheFactory@ smallBasicColorCacheFactory;
    GDGameLayerStrings@ gameLayerStrings;
    HighScoresHelperBase@ highScoresHelper;
</xsl:text>
        <xsl:for-each select="$nodes">
            <xsl:text>    int </xsl:text><xsl:call-template name="node-field" /><xsl:text>;&#10;</xsl:text>
        </xsl:for-each>
        <xsl:text>    int MAX_NODES;
    GDNode@[]@ nodeArray;
    BasicArrayList@[]@ channelSoundArray;
</xsl:text>
        <xsl:call-template name="globals-fields" />
        <xsl:text>    GDMotionGestureEventListener@ eventListenerInterfaceLastPoint;
</xsl:text>
        <xsl:call-template name="as-variables"><xsl:with-param name="declare" select="true()" /></xsl:call-template>
        <xsl:text>    GDGameLayer@[]@ tempGameLayerArray;
    int[]@ creationIndex;
    LayerManagerEventListener@ layerManagerEventListener;

    GDGameGlobals@ jinit_GDGameGlobals()
    {
        this.jinit_GDGlobals();
        @this.logUtil = LogUtil::getInstance();
        @this.stringUtil = StringUtil::getInstance();
        @this.basicColorUtil = BasicColorUtil::getInstance();
        @this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory::getInstance();
        @this.gameLayerStrings = GDGameLayerStrings::getInstance();
        @this.highScoresHelper = HighScoresHelper2().jinit_HighScoresHelper2();
</xsl:text>
        <xsl:for-each select="$nodes">
            <xsl:variable name="ordinal" select="count(preceding::externalEvents) + count(ancestor::externalEvents) + count(preceding::externalLayouts) + count(ancestor::externalLayouts) + count(preceding::events) + count(ancestor::events) + count(preceding::conditions) + count(ancestor::conditions) + count(preceding::subInstructions) + count(ancestor::subInstructions) + count(preceding::whileConditions) + count(ancestor::whileConditions) + count(preceding::actions) + count(ancestor::actions) + count(preceding::parameters[parent::actions]) + count(ancestor::parameters[parent::actions])" />
            <xsl:text>        this.</xsl:text><xsl:call-template name="node-field" /><xsl:text> = </xsl:text><xsl:value-of select="$ordinal" /><xsl:text>;&#10;</xsl:text>
        </xsl:for-each>
        <xsl:text>        this.MAX_NODES = </xsl:text><xsl:value-of select="count($nodes)" /><xsl:text>;
        @this.nodeArray = array&lt;GDNode@>(this.MAX_NODES);
        @this.channelSoundArray = array&lt;BasicArrayList@>(16);
        for (int i = 0; i &lt; 16; ++i) @this.channelSoundArray[i] = BasicArrayListD().jinit_BasicArrayListD();
</xsl:text>
        <xsl:call-template name="globals-init" />
        <xsl:call-template name="as-variables" />
        <xsl:text>        @this.tempGameLayerArray = array&lt;GDGameLayer@>(</xsl:text><xsl:value-of select="2 * $count + 1" /><xsl:text>);
        @this.creationIndex = array&lt;int>(</xsl:text><xsl:value-of select="$count + 1" /><xsl:text>);
        @this.layerManagerEventListener = GDGameGlobals_LayerListener().bind(this);
        LayerManagerEventHandler::getInstance().addListener(this.layerManagerEventListener);
        return this;
    }

    void reset()
    {
</xsl:text>
        <xsl:for-each select="variables[name = 'RandomDungeon' and type = 'boolean']">
        <xsl:text>        this.RandomDungeon = true;
</xsl:text>
        </xsl:for-each>
        <xsl:text>    }

    string VariableString(string value)
    {
        return value;
    }
</xsl:text>
        <xsl:call-template name="globals-listener"><xsl:with-param name="class" select="$class" /></xsl:call-template>
        <xsl:call-template name="as-singleton"><xsl:with-param name="class" select="$class" /><xsl:with-param name="eager" select="true()" /></xsl:call-template>
    </xsl:template>
    <xsl:template name="node-field">
        <xsl:if test="self::parameters">PARAM_</xsl:if>
        <xsl:text>NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" />
    </xsl:template>
</xsl:stylesheet>
