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
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_new_inner
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.game.layout.GDObject import GDObject


class GDGlobalsGDObjectsFactory:
    instance: GDGlobalsGDObjectsFactory = None
    #ObjectsGroups - GDObject
    @java_inherited_overloads
    class Enemy(GDObject):
        def _java_defaults(self):
            vars(self).setdefault("stringUtil", None)
            vars(self).setdefault("tsUtil", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.logic.string.StringUtil import StringUtil
            from org.allbinary.TsUtil import TsUtil
            self.stringUtil: StringUtil = StringUtil.getInstance()
            self.tsUtil: TsUtil = TsUtil.getInstance()
        

        def __init__(self, width: int, height: int, name: str, type_: str) -&gt; None:
            __class__._java_defaults(self)
            super().__init__(width, height, name, type_)
            __class__._init_fields(self)
        

        def reset(self) -&gt; None:
            self.initialVariables.reset()

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
        from org.allbinary.game.layer.behavior.GDBehaviorUtil import GDBehaviorUtil
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.logic.string.StringUtil import StringUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.gdBehaviorUtil: GDBehaviorUtil = GDBehaviorUtil.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
    

    @staticmethod
    def getInstanceOrCreate() -&gt; GDGlobalsGDObjectsFactory:
        return GDGlobalsGDObjectsFactory.instance
    

    @staticmethod
    def getInstance() -&gt; GDGlobalsGDObjectsFactory:
        return GDGlobalsGDObjectsFactory.instance
    

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.layer.SWTUtil import SWTUtil
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.behavior.GDBehaviorUtil import GDBehaviorUtil
# from org.allbinary.game.layout.GDObjectFactory import GDObjectFactory
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.io.file.FileSystem import FileSystem
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals


def _GDGlobalsGDObjectsFactory_instance() -&gt; object:
    return GDGlobalsGDObjectsFactory()

lazy_static(GDGlobalsGDObjectsFactory, "instance", _GDGlobalsGDObjectsFactory_instance)

</xsl:text>
</xsl:template>
</xsl:stylesheet>
