<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:if test="objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite' or behaviors/type = 'PathfindingBehavior::PathfindingBehavior']">
    <xsl:message terminate="yes">GDScript desktop rendering requires a non-tiled layout without pathfinding.</xsl:message>
</xsl:if>
<xsl:variable name="layoutName">
    <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
</xsl:variable>
<xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:variable name="layoutIndex" select="position() - 1"/>
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.midlet
class_name GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable
extends JObject

const jinterfaces_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable = " Runnable "
const jclassname_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable = "org.allbinary.game.midlet.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable"
var logUtil = null
var commonStrings_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable = null
var demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable = null
var hashtable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable = null
var startGameMidletEvent_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable = null

func jfields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable = CommonStrings.getInstance_0()
    return self

func jinit_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable_2(demoGameMidlet, hashtable):
    super.jinit_JObject_0()
    self.jfields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable()
    self.demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable = demoGameMidlet
    self.hashtable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable = hashtable
    self.startGameMidletEvent_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable = DemoGameMidletEvent.new().jinit_DemoGameMidletEvent_2(self, DemoGameMidletStateFactory.getInstance_0().START_GAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func run_0():
    while true:
        self.logUtil.putF_3(self.commonStrings_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.START_RUNNABLE, self, self.commonStrings_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.commandAction_2(MyCommandsFactory.getInstance_0().SET_DISPLAYABLE, ProgressCanvasFactory.getInstance_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.stopGameCanvasRunnableInterface_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.setGameCanvasRunnableInterface_1(self.demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.createGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnableInterface_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.getGameCanvasRunnableInterface_0().setLoadStateHashtable_1(self.hashtable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.demoGameMidlet_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.startGameCanvasRunnableInterface_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        DemoGameMidletEventHandler.getInstance_0().fireEvent_1(self.startGameMidletEvent_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3(self.commonStrings_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.END_RUNNABLE, self, self.commonStrings_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.EXCEPTION, self, self.commonStrings_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable.RUN, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
