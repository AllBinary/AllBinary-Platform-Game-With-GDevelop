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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsAnimation</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.game.canvas.GDSpecialAnimation import GDSpecialAnimation


#Game name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
@java_inherited_overloads
class GDGlobalsSpecialAnimation(GDSpecialAnimation):
    instance: GDGlobalsSpecialAnimation = None
    def _java_defaults(self):
        vars(self).setdefault("nullUtil", None)
        vars(self).setdefault("arrayUtil", None)
        vars(self).setdefault("pointFactory", None)
        vars(self).setdefault("gdUtil", None)
        vars(self).setdefault("gameGlobals", None)
        vars(self).setdefault("gdExtensionGDNodes", None)

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.pointFactory: PointFactory = PointFactory.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
    

    @staticmethod
    def getInstance() -&gt; GDGlobalsSpecialAnimation:
        return GDGlobalsSpecialAnimation.instance
    

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        super().__init__()
        __class__._init_fields(self)
        self.logUtil.putF(self.commonStrings.CONSTRUCTOR, self, self.commonStrings.CONSTRUCTOR)
    

    def process(self, timeDelta: long) -&gt; None:
        try:
            size: int = 0
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
    

    def paint(self, graphics: Graphics, x: int, y: int) -&gt; None:
        from javax.microedition.lcdui.Graphics import Graphics
        from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
        from org.allbinary.graphics.color.BasicColorSetUtil import BasicColorSetUtil
        basicColorUtil: BasicColorSetUtil = BasicColorSetUtil.getInstance()
        basicColorUtil.setBasicColorP3(graphics, BasicColorFactory.getInstance().RED, int(BasicColorFactory.getInstance().RED))
# from javax.microedition.lcdui.Graphics import Graphics
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
# from org.allbinary.graphics.color.BasicColorSetUtil import BasicColorSetUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.io.file.FileSystem import FileSystem
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals


def _GDGlobalsSpecialAnimation_instance() -&gt; object:
    return GDGlobalsSpecialAnimation()

lazy_static(GDGlobalsSpecialAnimation, "instance", _GDGlobalsSpecialAnimation_instance)

</xsl:text>
</xsl:template>
</xsl:stylesheet>
