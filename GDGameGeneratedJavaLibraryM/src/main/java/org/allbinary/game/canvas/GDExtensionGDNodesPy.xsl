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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExtensionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation


#Current exclusion list (Used by RPG) - TextInputVirtualKeyboard, TouchScreen, PanelSpriteSlider, MirrorFillBarExtension, SpriteMultitouchJoystick'
@java_inherited_overloads
class GDExtensionGDNodes(SpecialAnimation):
    instance: GDExtensionGDNodes = None
    def _java_defaults(self):
        vars(self).setdefault("stringUtil", None)
        vars(self).setdefault("nullUtil", None)
        vars(self).setdefault("arrayUtil", None)
        vars(self).setdefault("gdUtil", None)
        vars(self).setdefault("gameGlobals", None)
        vars(self).setdefault("gdNodeStatsFactory", None)

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.gdNodeStatsFactory: BaseGDNodeStats = GDNodeStatsFactory.getInstance()
    

    @staticmethod
    def getInstance() -&gt; GDExtensionGDNodes:
        return GDExtensionGDNodes.instance
    

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.animation.AnimationBehavior import AnimationBehavior
        super().__init__(AnimationBehavior.getInstance())
        __class__._init_fields(self)
        try:
            self.logUtil.putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
            self.logUtil.putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
    

    def mod(self, value: int, mod: int) -&gt; int:
        return java_irem(value, mod)
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def round_j1_1(self, value: int) -&gt; int:
        return value
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def round_j1_2(self, value: long) -&gt; int:
        return value
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def round_j1_3(self, value: float) -&gt; float:
        return float(java_round(value, 32))

    def round(self, *args):
        if len(args) == 1 and True and isinstance(args[0], int) and not isinstance(args[0], bool):
            return __class__.__dict__["round_j1_1"].__get__(self, __class__)(*args)
        if len(args) == 1 and True and isinstance(args[0], int) and not isinstance(args[0], bool):
            return __class__.__dict__["round_j1_2"].__get__(self, __class__)(*args)
        if len(args) == 1:
            return __class__.__dict__["round_j1_3"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("round_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().round(*args)
    

    def GetArgumentAsNumber(self, value: int) -&gt; int:
        return value
# from javax.microedition.lcdui.Graphics import Graphics
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.layout.BaseGDNodeStats import BaseGDNodeStats
# from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
# from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.util.ArrayUtil import ArrayUtil
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals


def _GDExtensionGDNodes_instance() -&gt; object:
    return GDExtensionGDNodes()

lazy_static(GDExtensionGDNodes, "instance", _GDExtensionGDNodes_instance)

</xsl:text>
</xsl:template>
</xsl:stylesheet>
