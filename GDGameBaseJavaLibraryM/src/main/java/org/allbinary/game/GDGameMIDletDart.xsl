<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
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
import 'package:allbinary/javax/microedition/lcdui/Displayable.dart';
</xsl:text>
<xsl:for-each select="layouts">
    <xsl:variable name="layoutName">
        <xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(name, '_', ' ')"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="commandName">
        <xsl:call-template name="upper-case">
            <xsl:with-param name="text" select="translate(name, ' ', '_')"/>
        </xsl:call-template>
    </xsl:variable>
<xsl:text>import 'package:allbinary/org/allbinary/game/canvas/GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas.dart';
import 'package:allbinary/org/allbinary/game/midlet/GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnable.dart';
</xsl:text>
</xsl:for-each>
<xsl:text>import 'package:allbinary/org/allbinary/canvas/RunnableCanvas.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGameInputMappingHelpPaintable.dart';
import 'package:allbinary/org/allbinary/game/commands/GameCommandsFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayerManager.dart';
import 'package:allbinary/org/allbinary/media/audio/GDGameSoundsFactory.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/PreLogUtil.dart';
import 'package:allbinary/org/allbinary/canvas/GameGlobalsFactory.dart';
import 'package:allbinary/org/allbinary/game/GameInfo.dart';
import 'package:allbinary/org/allbinary/game/GameMode.dart';
import 'package:allbinary/org/allbinary/game/GameTypeFactory.dart';
import 'package:allbinary/org/allbinary/game/midlet/LicenseCheckRunnableFactory.dart';
import 'package:allbinary/org/allbinary/game/midlet/LicensedDemoSetupFactory.dart';
import 'package:allbinary/org/allbinary/game/PlayerTypesFactory.dart';
import 'package:allbinary/org/allbinary/game/score/HighScoresCanvasNoInputProcessorFactory.dart';
import 'package:allbinary/org/allbinary/game/displayable/canvas/GameCanvasRunnableInterface.dart';
import 'package:allbinary/org/allbinary/game/identification/GroupFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/identification/GroupLayerManagerListener.dart';
import 'package:allbinary/org/allbinary/game/midlet/LicenseLevelUtil.dart';
import 'package:allbinary/org/allbinary/game/midlet/LicenseLoadingTypeFactory.dart';
import 'package:allbinary/org/allbinary/game/midlet/SpecialDemoGameMidlet.dart';
import 'package:allbinary/org/allbinary/game/paint/help/HelpPaintable.dart';
import 'package:allbinary/org/allbinary/game/score/NoHighScoresFactory.dart';
import 'package:allbinary/org/allbinary/game/score/HighScoresPaintable.dart';
import 'package:allbinary/org/allbinary/game/score/displayable/HighScoresCanvas.dart';
import 'package:allbinary/org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/image/opengles/OpenGLESImageExclusionUtil.dart';
import 'package:allbinary/org/allbinary/logic/StdUtil.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/system/security/licensing/ClientInformationFactory.dart';
import 'package:allbinary/org/allbinary/media/audio/AllBinaryMediaManagerShutdown.dart';
import 'package:allbinary/org/allbinary/media/audio/EarlySoundsFactory.dart';
import 'package:allbinary/org/allbinary/midlet/MidletStrings.dart';
import 'package:allbinary/org/allbinary/thread/PrimaryThreadPool.dart';
import 'package:allbinary/org/allbinary/time/GameTickTimeDelayHelper.dart';
import 'package:allbinary/org/allbinary/time/GameTickTimeDelayHelperFactory.dart';
import 'package:allbinary/org/allbinary/util/ABHashtable.dart';
import 'package:allbinary/org/allbinary/game/GDGameCommandFactory.dart';

class GDGameMIDlet extends SpecialDemoGameMidlet {
    late GameTickTimeDelayHelper gameTickTimeDelayHelper;
    late GameGlobalsFactory gameGlobalsFactory;

    // Java field initializers run after the base constructor
    void initFieldsGDGameMIDlet() {
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
    this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
    }
    

    GDGameMIDlet(ClientInformationFactory clientInformationFactory) : super(clientInformationFactory, LicenseLoadingTypeFactory.getIntance().OTHER, LicensedDemoSetupFactory(), LicenseCheckRunnableFactory()) {
        this.initFieldsGDGameMIDlet();
        
        final int SIZE = </xsl:text><xsl:value-of select="count(//objectsGroups) + count(//objects) + 1"/><xsl:text>;
        final List&lt;String?&gt; groupNames = List&lt;String?&gt;.filled(SIZE, null);
        final String GROUP_ = "Group ";
        final StringMaker stringBuilder = StringMaker();
        for (int index = 0; index &lt; SIZE; index++) {
            stringBuilder.delete(0, stringBuilder.length());
            groupNames[index] = stringBuilder.append(GROUP_).appendint(index).toString();
        }
        GroupFactory.getInstance().init((SIZE).toSigned(16), groupNames);
        GroupLayerManagerListener.getInstance().init(SIZE);
        final OpenGLESImageExclusionUtil openGLESImageExclusionUtil = OpenGLESImageExclusionUtil.getInstance();
</xsl:text>
<xsl:for-each select="properties/custom[custom_scale]"><xsl:text>        openGLESImageExclusionUtil.list.add("</xsl:text><xsl:value-of select="name"/><xsl:text>");
</xsl:text></xsl:for-each>
<xsl:text>    }
    

    @override
    HelpPaintable getHelpPaintable() {
        return GDGameInputMappingHelpPaintable.getInstance();
    }
    

</xsl:text>
<xsl:for-each select="layouts">
    <xsl:variable name="layoutName">
        <xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(name, '_', ' ')"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="commandName">
        <xsl:call-template name="upper-case">
            <xsl:with-param name="text" select="translate(name, ' ', '_')"/>
        </xsl:call-template>
    </xsl:variable>
<xsl:text></xsl:text>
<xsl:if test="position() = 1"><xsl:text>    @override
    GameCanvasRunnableInterface createDemoGameCanvasRunnableInterface() {
        return this.createGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface();
    }
    

</xsl:text></xsl:if>
<xsl:text></xsl:text>
<xsl:if test="position() = 2 or last() = 1"><xsl:text>    @override
    GameCanvasRunnableInterface createGameCanvasRunnable(covariant AllBinaryGameLayerManager allBinaryGameLayerManager) {
        return this.createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface(allBinaryGameLayerManager);
    }
    

</xsl:text></xsl:if>
<xsl:text>    GameCanvasRunnableInterface createGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface([dynamic p0 = jnone]) {
        if (identical(p0, jnone)) {
            return this.createGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface$0();
        }
        if (!identical(p0, jnone) &amp;&amp; jMatchesJavaReference&lt;AllBinaryGameLayerManager&gt;(p0)) {
            return this.createGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface$1(p0);
        }
        throw JException('NoSuchMethodError', 'createGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface');
    }

    GameCanvasRunnableInterface createGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface$0() {
        return GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas(this.abeClientInformation, this, this.createGameLayerManager());
    }
    

    GameCanvasRunnableInterface createGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface$1(AllBinaryGameLayerManager allBinaryGameLayerManager) {
        return GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas(this.abeClientInformation, this, allBinaryGameLayerManager);
    }
    

    void setGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface() {
        this.logUtil.putF(this.commonStrings.START, this, "setGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas");
        ProgressCanvasFactory.getInstance().start();
        final dynamic hashtable = this.getStartStateHashtable();
        this.setStartStateHashtable(StdUtil.getInstance().NULL_TABLE);
        PrimaryThreadPool.getInstance().runTask(GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnable(this, hashtable));
    }
    

</xsl:text>
</xsl:for-each>
<xsl:text>    @override
    HighScoresCanvas createHighScoresCanvas() {
        final AllBinaryGameLayerManager layerManager = this.createGameLayerManager();
        return HighScoresCanvas(this, layerManager, layerManager.getGameInfo(), HighScoresPaintable(), NoHighScoresFactory.getInstance(), HighScoresCanvasNoInputProcessorFactory());
    }
    

    @override
    int getHighestLevel() {
        PreLogUtil.put("******************Demo Level Limited To: 6", this, "getMaxLevel");
        return LicenseLevelUtil.getInstance().getMaxLevel(GDGameLayerManager.MAX_LEVEL, 6);
    }
    

    @override
    AllBinaryGameLayerManager createGameLayerManager() {
        final GameInfo gameInfo = GameInfo(GameTypeFactory.getInstance().SINGLE_PLAYER, GameMode.SERVER, PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, this.getHighestLevel(), </xsl:text><xsl:choose><xsl:when test="//variables[name = 'level']">GDGameGlobals.getInstance().level</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>);
        final BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        final BasicColor backgroundBasicColor = basicColorFactory.BLACK;
        final BasicColor foregroundBasicColor = basicColorFactory.WHITE;
        return GDGameLayerManager(backgroundBasicColor, foregroundBasicColor, gameInfo);
    }
    

    @override
    void mediaShutdown() {
        this.logUtil.putF(this.commonStrings.START, this, "mediaShutdown - postStopGameCanvasRunnableInterface");
        AllBinaryMediaManagerShutdown.shutdown(EarlySoundsFactory.getInstance());
        AllBinaryMediaManagerShutdown.shutdown(GDGameSoundsFactory.getInstance());
        this.logUtil.putF(this.commonStrings.END, this, "mediaShutdown - postStopGameCanvasRunnableInterface");
    }
    

    @override
    void setDisplay(dynamic newDisplay) {
        this.gameGlobalsFactory.newDisplaybleTime = JSystem.currentTimeMillis();
        super.setDisplay(newDisplay);
    }
    

    @override
    void startGameCanvasRunnableInterface() {
        this.gameGlobalsFactory.newCanvas = true;
        super.startGameCanvasRunnableInterface();
    }
    

    @override
    void commandAction(dynamic command, dynamic displayable2) {
        try {
            final GDGameCommandFactory gdGameCommandFactory = GDGameCommandFactory.getInstance();
            final Displayable displayable = this.getCurrentDisplayable();
            if ((displayable is RunnableCanvas)) {
                final RunnableCanvas runnableCanvas = displayable;
                runnableCanvas.end2();
            }
            </xsl:text>
<xsl:for-each select="layouts">
    <xsl:variable name="layoutName">
        <xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(name, '_', ' ')"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="commandName">
        <xsl:call-template name="upper-case">
            <xsl:with-param name="text" select="translate(name, ' ', '_')"/>
        </xsl:call-template>
    </xsl:variable>
<xsl:text>if (jObjectEquals(command, gdGameCommandFactory.</xsl:text><xsl:value-of select="$commandName"/><xsl:text>_GD_LAYOUT)) {
                if (this.gameStartTimeHelper.isTimeTNT()) {
                    this.setGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface();
                } else {
                    this.logUtil.putF("Starting Game Too Often", this, MidletStrings.getInstance().COMMAND_ACTION);
                }
            } else </xsl:text>
</xsl:for-each>
<xsl:text>{
                super.commandAction(command, displayable2);
            }
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, MidletStrings.getInstance().COMMAND_ACTION, e);
            if (command != GameCommandsFactory.getInstance().EXIT_COMMAND) {
                this.exitProgress(false);
            }
            }
        }
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
