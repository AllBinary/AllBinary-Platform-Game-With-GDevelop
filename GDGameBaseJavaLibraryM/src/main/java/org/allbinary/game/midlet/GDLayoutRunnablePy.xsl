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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutRunnable</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.game.midlet

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


class GDGamePhase1CanvasRunnable(object):

    def _init_fields(self) -&gt; None:
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        if "demoGameMidlet" not in vars(self): self.demoGameMidlet: GDGameMIDlet = None
        if "hashtable" not in vars(self): self.hashtable: ABHashtable[object, object] = None
        if "startGameMidletEvent" not in vars(self): self.startGameMidletEvent: DemoGameMidletEvent = None
    

    def __init__(self, demoGameMidlet: DemoGameMidlet, hashtable: ABHashtable[object, object]) -&gt; None:
        from org.allbinary.game.midlet.DemoGameMidletEvent import DemoGameMidletEvent
        from org.allbinary.game.midlet.DemoGameMidletStateFactory import DemoGameMidletStateFactory
        from org.allbinary.game.GDGameMIDlet import GDGameMIDlet
        from org.allbinary.util.ABHashtable import ABHashtable
        __class__._init_fields(self)
        self.demoGameMidlet = demoGameMidlet
        self.hashtable = hashtable
        self.startGameMidletEvent = DemoGameMidletEvent(self, DemoGameMidletStateFactory.getInstance().START_GAME)
    

    def run(self) -&gt; None:
        from org.allbinary.game.midlet.DemoGameMidletEventHandler import DemoGameMidletEventHandler
        from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
        from org.allbinary.graphics.displayable.command.MyCommandsFactory import MyCommandsFactory
        try:
            self.logUtil.putF(self.commonStrings.START_RUNNABLE, self, self.commonStrings.RUN)
            self.demoGameMidlet.commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, ProgressCanvasFactory.getInstance())
            self.demoGameMidlet.stopGameCanvasRunnableInterface()
            self.demoGameMidlet.setGameCanvasRunnableInterface(self.demoGameMidlet.createGDGamePhase1CanvasRunnableInterface())
            self.demoGameMidlet.getGameCanvasRunnableInterface().setLoadStateHashtable(self.hashtable)
            self.demoGameMidlet.startGameCanvasRunnableInterface()
            DemoGameMidletEventHandler.getInstance().fireEvent(self.startGameMidletEvent)
            self.logUtil.putF(self.commonStrings.END_RUNNABLE, self, self.commonStrings.RUN)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.RUN, e)
# from org.allbinary.game.GDGameMIDlet import GDGameMIDlet
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
# from org.allbinary.graphics.displayable.command.MyCommandsFactory import MyCommandsFactory
# from org.allbinary.util.ABHashtable import ABHashtable


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.game.midlet

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


class GDGameTitleCanvasRunnable(object):

    def _init_fields(self) -&gt; None:
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        if "demoGameMidlet" not in vars(self): self.demoGameMidlet: GDGameMIDlet = None
        if "hashtable" not in vars(self): self.hashtable: ABHashtable[object, object] = None
        if "startGameMidletEvent" not in vars(self): self.startGameMidletEvent: DemoGameMidletEvent = None
    

    def __init__(self, demoGameMidlet: DemoGameMidlet, hashtable: ABHashtable[object, object]) -&gt; None:
        from org.allbinary.game.midlet.DemoGameMidletEvent import DemoGameMidletEvent
        from org.allbinary.game.midlet.DemoGameMidletStateFactory import DemoGameMidletStateFactory
        from org.allbinary.game.GDGameMIDlet import GDGameMIDlet
        from org.allbinary.util.ABHashtable import ABHashtable
        __class__._init_fields(self)
        self.demoGameMidlet = demoGameMidlet
        self.hashtable = hashtable
        self.startGameMidletEvent = DemoGameMidletEvent(self, DemoGameMidletStateFactory.getInstance().START_GAME)
    

    def run(self) -&gt; None:
        from org.allbinary.game.midlet.DemoGameMidletEventHandler import DemoGameMidletEventHandler
        from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
        from org.allbinary.graphics.displayable.command.MyCommandsFactory import MyCommandsFactory
        try:
            self.logUtil.putF(self.commonStrings.START_RUNNABLE, self, self.commonStrings.RUN)
            self.demoGameMidlet.commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, ProgressCanvasFactory.getInstance())
            self.demoGameMidlet.stopGameCanvasRunnableInterface()
            self.demoGameMidlet.setGameCanvasRunnableInterface(self.demoGameMidlet.createGDGameTitleCanvasRunnableInterface())
            self.demoGameMidlet.getGameCanvasRunnableInterface().setLoadStateHashtable(self.hashtable)
            self.demoGameMidlet.startGameCanvasRunnableInterface()
            DemoGameMidletEventHandler.getInstance().fireEvent(self.startGameMidletEvent)
            self.logUtil.putF(self.commonStrings.END_RUNNABLE, self, self.commonStrings.RUN)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.RUN, e)
# from org.allbinary.game.GDGameMIDlet import GDGameMIDlet
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
# from org.allbinary.graphics.displayable.command.MyCommandsFactory import MyCommandsFactory
# from org.allbinary.util.ABHashtable import ABHashtable


</xsl:text>
</xsl:template>
</xsl:stylesheet>
