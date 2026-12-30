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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_new_inner
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.game.layout.GDObject import GDObject
from org.allbinary.game.layout.GDObjectFactory import GDObjectFactory


#LayoutGDObjects name=Phase1
class GD0GDObjectsFactory:
    instance: object = None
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
    @java_inherited_overloads
    class Invader1GDObjectClassGDObjectFactory(GDObjectFactory):

        def __init__(self) -&gt; None:
            super().__init__()
        

        def get(self, width: int, height: int, name: str) -&gt; GDObject:
            return java_new_inner(self._java_outer, GD0GDObjectsFactory.Invader1, width, height, name)
    @java_inherited_overloads
    class Invader2GDObjectClassGDObjectFactory(GDObjectFactory):

        def __init__(self) -&gt; None:
            super().__init__()
        

        def get(self, width: int, height: int, name: str) -&gt; GDObject:
            return java_new_inner(self._java_outer, GD0GDObjectsFactory.Invader2, width, height, name)
    @java_inherited_overloads
    class Invader3GDObjectClassGDObjectFactory(GDObjectFactory):

        def __init__(self) -&gt; None:
            super().__init__()
        

        def get(self, width: int, height: int, name: str) -&gt; GDObject:
            return java_new_inner(self._java_outer, GD0GDObjectsFactory.Invader3, width, height, name)
    #Generic GDObject
    @java_inherited_overloads
    class Ship(GDObject):
        def _java_defaults(self):
            vars(self).setdefault("globals", None)
            vars(self).setdefault("stringUtil", None)
            vars(self).setdefault("tsUtil", None)
            vars(self).setdefault("ANIMATION_NAMES", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.logic.string.StringUtil import StringUtil
            from org.allbinary.TsUtil import TsUtil
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.stringUtil: StringUtil = StringUtil.getInstance()
            self.tsUtil: TsUtil = TsUtil.getInstance()
            self.ANIMATION_NAMES: list[str] = [self.globals.SHIP]
        

        def reset(self) -&gt; None:
            self.initialVariables.reset()
        

        def __init__(self, width: int, height: int, name: str) -&gt; None:
            __class__._java_defaults(self)
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            super().__init__(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE)
            __class__._init_fields(self)
        

        def getAnimationFromIndex(self, index: int) -&gt; str:
            return self.ANIMATION_NAMES[index]
        

        def getAnimation(self, animationName: str) -&gt; str:
            size: int = len(self.ANIMATION_NAMES)
            for index in range(0, size):
                if self.ANIMATION_NAMES[index] == animationName:
                    return self.ANIMATION_NAMES[index]
            for index in range(0, size):
                if ((self.ANIMATION_NAMES[index] &gt; animationName) - (self.ANIMATION_NAMES[index] &lt; animationName)) == 0:
                    return self.ANIMATION_NAMES[index]
            raise RuntimeError(animationName)
        

        def setAnimation(self, animationName: str) -&gt; bool:
            size: int = len(self.ANIMATION_NAMES)
            for index in range(0, size):
                if self.ANIMATION_NAMES[index] == animationName:
                    if self.animation != index:
                        self.animation = index
                        return True
                    elif len(self.ANIMATION_NAMES) == 1:
                        return True
                    else:
                        return False
            return False
    @java_inherited_overloads
    class ShipGDObjectClassGDObjectFactory(GDObjectFactory):

        def __init__(self) -&gt; None:
            super().__init__()
        

        def get(self, width: int, height: int, name: str) -&gt; GDObject:
            return java_new_inner(self._java_outer, GD0GDObjectsFactory.Ship, width, height, name)
    #Generic GDObject
    @java_inherited_overloads
    class Background(GDObject):
        def _java_defaults(self):
            vars(self).setdefault("globals", None)
            vars(self).setdefault("stringUtil", None)
            vars(self).setdefault("tsUtil", None)
            vars(self).setdefault("ANIMATION_NAMES", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.logic.string.StringUtil import StringUtil
            from org.allbinary.TsUtil import TsUtil
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.stringUtil: StringUtil = StringUtil.getInstance()
            self.tsUtil: TsUtil = TsUtil.getInstance()
            self.ANIMATION_NAMES: list[str] = []
        

        def reset(self) -&gt; None:
            self.initialVariables.reset()
        

        def __init__(self, width: int, height: int, name: str) -&gt; None:
            __class__._java_defaults(self)
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            super().__init__(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE)
            __class__._init_fields(self)
        

        def getAnimationFromIndex(self, index: int) -&gt; str:
            return self.stringUtil.EMPTY_STRING
        

        def getAnimation(self, animationName: str) -&gt; str:
            size: int = len(self.ANIMATION_NAMES)
            for index in range(0, size):
                if self.ANIMATION_NAMES[index] == animationName:
                    return self.ANIMATION_NAMES[index]
            for index in range(0, size):
                if ((self.ANIMATION_NAMES[index] &gt; animationName) - (self.ANIMATION_NAMES[index] &lt; animationName)) == 0:
                    return self.ANIMATION_NAMES[index]
            raise RuntimeError(animationName)
        

        def setAnimation(self, animationName: str) -&gt; bool:
            size: int = len(self.ANIMATION_NAMES)
            for index in range(0, size):
                if self.ANIMATION_NAMES[index] == animationName:
                    if self.animation != index:
                        self.animation = index
                        return True
                    elif len(self.ANIMATION_NAMES) == 1:
                        return True
                    else:
                        return False
            return False
    @java_inherited_overloads
    class BackgroundGDObjectClassGDObjectFactory(GDObjectFactory):

        def __init__(self) -&gt; None:
            super().__init__()
        

        def get(self, width: int, height: int, name: str) -&gt; GDObject:
            return java_new_inner(self._java_outer, GD0GDObjectsFactory.Background, width, height, name)
    #Generic GDObject
    @java_inherited_overloads
    class Bullet(GDObject):
        def _java_defaults(self):
            vars(self).setdefault("globals", None)
            vars(self).setdefault("stringUtil", None)
            vars(self).setdefault("tsUtil", None)
            vars(self).setdefault("ANIMATION_NAMES", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.logic.string.StringUtil import StringUtil
            from org.allbinary.TsUtil import TsUtil
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.stringUtil: StringUtil = StringUtil.getInstance()
            self.tsUtil: TsUtil = TsUtil.getInstance()
            self.ANIMATION_NAMES: list[str] = []
        

        def reset(self) -&gt; None:
            self.initialVariables.reset()
        

        def __init__(self, width: int, height: int, name: str) -&gt; None:
            __class__._java_defaults(self)
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            super().__init__(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE)
            __class__._init_fields(self)
        

        def getAnimationFromIndex(self, index: int) -&gt; str:
            return self.stringUtil.EMPTY_STRING
        

        def getAnimation(self, animationName: str) -&gt; str:
            size: int = len(self.ANIMATION_NAMES)
            for index in range(0, size):
                if self.ANIMATION_NAMES[index] == animationName:
                    return self.ANIMATION_NAMES[index]
            for index in range(0, size):
                if ((self.ANIMATION_NAMES[index] &gt; animationName) - (self.ANIMATION_NAMES[index] &lt; animationName)) == 0:
                    return self.ANIMATION_NAMES[index]
            raise RuntimeError(animationName)
        

        def setAnimation(self, animationName: str) -&gt; bool:
            size: int = len(self.ANIMATION_NAMES)
            for index in range(0, size):
                if self.ANIMATION_NAMES[index] == animationName:
                    if self.animation != index:
                        self.animation = index
                        return True
                    elif len(self.ANIMATION_NAMES) == 1:
                        return True
                    else:
                        return False
            return False
    @java_inherited_overloads
    class BulletGDObjectClassGDObjectFactory(GDObjectFactory):

        def __init__(self) -&gt; None:
            super().__init__()
        

        def get(self, width: int, height: int, name: str) -&gt; GDObject:
            return java_new_inner(self._java_outer, GD0GDObjectsFactory.Bullet, width, height, name)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    #Generic GDObject
    @java_inherited_overloads
    class Left(GDObject):
        def _java_defaults(self):
            vars(self).setdefault("globals", None)
            vars(self).setdefault("stringUtil", None)
            vars(self).setdefault("tsUtil", None)
            vars(self).setdefault("ANIMATION_NAMES", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.logic.string.StringUtil import StringUtil
            from org.allbinary.TsUtil import TsUtil
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.stringUtil: StringUtil = StringUtil.getInstance()
            self.tsUtil: TsUtil = TsUtil.getInstance()
            self.ANIMATION_NAMES: list[str] = []
        

        def reset(self) -&gt; None:
            self.initialVariables.reset()
        

        def __init__(self, width: int, height: int, name: str) -&gt; None:
            __class__._java_defaults(self)
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            super().__init__(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE)
            __class__._init_fields(self)
        

        def getAnimationFromIndex(self, index: int) -&gt; str:
            return self.stringUtil.EMPTY_STRING
        

        def getAnimation(self, animationName: str) -&gt; str:
            size: int = len(self.ANIMATION_NAMES)
            for index in range(0, size):
                if self.ANIMATION_NAMES[index] == animationName:
                    return self.ANIMATION_NAMES[index]
            for index in range(0, size):
                if ((self.ANIMATION_NAMES[index] &gt; animationName) - (self.ANIMATION_NAMES[index] &lt; animationName)) == 0:
                    return self.ANIMATION_NAMES[index]
            raise RuntimeError(animationName)
        

        def setAnimation(self, animationName: str) -&gt; bool:
            size: int = len(self.ANIMATION_NAMES)
            for index in range(0, size):
                if self.ANIMATION_NAMES[index] == animationName:
                    if self.animation != index:
                        self.animation = index
                        return True
                    elif len(self.ANIMATION_NAMES) == 1:
                        return True
                    else:
                        return False
            return False
    @java_inherited_overloads
    class LeftGDObjectClassGDObjectFactory(GDObjectFactory):

        def __init__(self) -&gt; None:
            super().__init__()
        

        def get(self, width: int, height: int, name: str) -&gt; GDObject:
            return java_new_inner(self._java_outer, GD0GDObjectsFactory.Left, width, height, name)
    #Generic GDObject
    @java_inherited_overloads
    class Right(GDObject):
        def _java_defaults(self):
            vars(self).setdefault("globals", None)
            vars(self).setdefault("stringUtil", None)
            vars(self).setdefault("tsUtil", None)
            vars(self).setdefault("ANIMATION_NAMES", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.logic.string.StringUtil import StringUtil
            from org.allbinary.TsUtil import TsUtil
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.stringUtil: StringUtil = StringUtil.getInstance()
            self.tsUtil: TsUtil = TsUtil.getInstance()
            self.ANIMATION_NAMES: list[str] = []
        

        def reset(self) -&gt; None:
            self.initialVariables.reset()
        

        def __init__(self, width: int, height: int, name: str) -&gt; None:
            __class__._java_defaults(self)
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            super().__init__(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE)
            __class__._init_fields(self)
        

        def getAnimationFromIndex(self, index: int) -&gt; str:
            return self.stringUtil.EMPTY_STRING
        

        def getAnimation(self, animationName: str) -&gt; str:
            size: int = len(self.ANIMATION_NAMES)
            for index in range(0, size):
                if self.ANIMATION_NAMES[index] == animationName:
                    return self.ANIMATION_NAMES[index]
            for index in range(0, size):
                if ((self.ANIMATION_NAMES[index] &gt; animationName) - (self.ANIMATION_NAMES[index] &lt; animationName)) == 0:
                    return self.ANIMATION_NAMES[index]
            raise RuntimeError(animationName)
        

        def setAnimation(self, animationName: str) -&gt; bool:
            size: int = len(self.ANIMATION_NAMES)
            for index in range(0, size):
                if self.ANIMATION_NAMES[index] == animationName:
                    if self.animation != index:
                        self.animation = index
                        return True
                    elif len(self.ANIMATION_NAMES) == 1:
                        return True
                    else:
                        return False
            return False
    @java_inherited_overloads
    class RightGDObjectClassGDObjectFactory(GDObjectFactory):

        def __init__(self) -&gt; None:
            super().__init__()
        

        def get(self, width: int, height: int, name: str) -&gt; GDObject:
            return java_new_inner(self._java_outer, GD0GDObjectsFactory.Right, width, height, name)
    #Generic GDObject
    @java_inherited_overloads
    class Fire(GDObject):
        def _java_defaults(self):
            vars(self).setdefault("globals", None)
            vars(self).setdefault("stringUtil", None)
            vars(self).setdefault("tsUtil", None)
            vars(self).setdefault("ANIMATION_NAMES", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.logic.string.StringUtil import StringUtil
            from org.allbinary.TsUtil import TsUtil
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.stringUtil: StringUtil = StringUtil.getInstance()
            self.tsUtil: TsUtil = TsUtil.getInstance()
            self.ANIMATION_NAMES: list[str] = []
        

        def reset(self) -&gt; None:
            self.initialVariables.reset()
        

        def __init__(self, width: int, height: int, name: str) -&gt; None:
            __class__._java_defaults(self)
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            super().__init__(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE)
            __class__._init_fields(self)
        

        def getAnimationFromIndex(self, index: int) -&gt; str:
            return self.stringUtil.EMPTY_STRING
        

        def getAnimation(self, animationName: str) -&gt; str:
            size: int = len(self.ANIMATION_NAMES)
            for index in range(0, size):
                if self.ANIMATION_NAMES[index] == animationName:
                    return self.ANIMATION_NAMES[index]
            for index in range(0, size):
                if ((self.ANIMATION_NAMES[index] &gt; animationName) - (self.ANIMATION_NAMES[index] &lt; animationName)) == 0:
                    return self.ANIMATION_NAMES[index]
            raise RuntimeError(animationName)
        

        def setAnimation(self, animationName: str) -&gt; bool:
            size: int = len(self.ANIMATION_NAMES)
            for index in range(0, size):
                if self.ANIMATION_NAMES[index] == animationName:
                    if self.animation != index:
                        self.animation = index
                        return True
                    elif len(self.ANIMATION_NAMES) == 1:
                        return True
                    else:
                        return False
            return False
    @java_inherited_overloads
    class FireGDObjectClassGDObjectFactory(GDObjectFactory):

        def __init__(self) -&gt; None:
            super().__init__()
        

        def get(self, width: int, height: int, name: str) -&gt; GDObject:
            return java_new_inner(self._java_outer, GD0GDObjectsFactory.Fire, width, height, name)
    #Generic GDObject
    @java_inherited_overloads
    class ScoreTEXT(GDObject):
        def _java_defaults(self):
            vars(self).setdefault("globals", None)
            vars(self).setdefault("stringUtil", None)
            vars(self).setdefault("tsUtil", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.logic.string.StringUtil import StringUtil
            from org.allbinary.TsUtil import TsUtil
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.stringUtil: StringUtil = StringUtil.getInstance()
            self.tsUtil: TsUtil = TsUtil.getInstance()
        

        def reset(self) -&gt; None:
            self.initialVariables.reset()
        

        def __init__(self, width: int, height: int, name: str) -&gt; None:
            __class__._java_defaults(self)
            from org.allbinary.logic.string.StringUtil import StringUtil
            super().__init__(width, height, name, StringUtil.getInstance().EMPTY_STRING)
            __class__._init_fields(self)
    @java_inherited_overloads
    class ScoreTEXTGDObjectClassGDObjectFactory(GDObjectFactory):

        def __init__(self) -&gt; None:
            super().__init__()
        

        def get(self, width: int, height: int, name: str) -&gt; GDObject:
            return java_new_inner(self._java_outer, GD0GDObjectsFactory.ScoreTEXT, width, height, name)
    #Generic GDObject
    @java_inherited_overloads
    class ScoreNUM(GDObject):
        def _java_defaults(self):
            vars(self).setdefault("globals", None)
            vars(self).setdefault("stringUtil", None)
            vars(self).setdefault("tsUtil", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.logic.string.StringUtil import StringUtil
            from org.allbinary.TsUtil import TsUtil
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.stringUtil: StringUtil = StringUtil.getInstance()
            self.tsUtil: TsUtil = TsUtil.getInstance()
        

        def reset(self) -&gt; None:
            self.initialVariables.reset()
        

        def __init__(self, width: int, height: int, name: str) -&gt; None:
            __class__._java_defaults(self)
            from org.allbinary.logic.string.StringUtil import StringUtil
            super().__init__(width, height, name, StringUtil.getInstance().EMPTY_STRING)
            __class__._init_fields(self)
    @java_inherited_overloads
    class ScoreNUMGDObjectClassGDObjectFactory(GDObjectFactory):

        def __init__(self) -&gt; None:
            super().__init__()
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        

        def get(self, width: int, height: int, name: str) -&gt; GDObject:
            return java_new_inner(self._java_outer, GD0GDObjectsFactory.ScoreNUM, width, height, name)
    #Generic GDObject
    @java_inherited_overloads
    class UFO(GDObject):
        def _java_defaults(self):
            vars(self).setdefault("globals", None)
            vars(self).setdefault("stringUtil", None)
            vars(self).setdefault("tsUtil", None)
            vars(self).setdefault("ANIMATION_NAMES", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.logic.string.StringUtil import StringUtil
            from org.allbinary.TsUtil import TsUtil
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.stringUtil: StringUtil = StringUtil.getInstance()
            self.tsUtil: TsUtil = TsUtil.getInstance()
            self.ANIMATION_NAMES: list[str] = []
        

        def reset(self) -&gt; None:
            self.initialVariables.reset()
        

        def __init__(self, width: int, height: int, name: str) -&gt; None:
            __class__._java_defaults(self)
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            super().__init__(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE)
            __class__._init_fields(self)
        

        def getAnimationFromIndex(self, index: int) -&gt; str:
            return self.stringUtil.EMPTY_STRING
        

        def getAnimation(self, animationName: str) -&gt; str:
            size: int = len(self.ANIMATION_NAMES)
            for index in range(0, size):
                if self.ANIMATION_NAMES[index] == animationName:
                    return self.ANIMATION_NAMES[index]
            for index in range(0, size):
                if ((self.ANIMATION_NAMES[index] &gt; animationName) - (self.ANIMATION_NAMES[index] &lt; animationName)) == 0:
                    return self.ANIMATION_NAMES[index]
            raise RuntimeError(animationName)
        

        def setAnimation(self, animationName: str) -&gt; bool:
            size: int = len(self.ANIMATION_NAMES)
            for index in range(0, size):
                if self.ANIMATION_NAMES[index] == animationName:
                    if self.animation != index:
                        self.animation = index
                        return True
                    elif len(self.ANIMATION_NAMES) == 1:
                        return True
                    else:
                        return False
            return False
    @java_inherited_overloads
    class UFOGDObjectClassGDObjectFactory(GDObjectFactory):

        def __init__(self) -&gt; None:
            super().__init__()
        

        def get(self, width: int, height: int, name: str) -&gt; GDObject:
            return java_new_inner(self._java_outer, GD0GDObjectsFactory.UFO, width, height, name)
    #Generic GDObject
    @java_inherited_overloads
    class Bomb(GDObject):
        def _java_defaults(self):
            vars(self).setdefault("globals", None)
            vars(self).setdefault("stringUtil", None)
            vars(self).setdefault("tsUtil", None)
            vars(self).setdefault("ANIMATION_NAMES", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.logic.string.StringUtil import StringUtil
            from org.allbinary.TsUtil import TsUtil
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.stringUtil: StringUtil = StringUtil.getInstance()
            self.tsUtil: TsUtil = TsUtil.getInstance()
            self.ANIMATION_NAMES: list[str] = []
        

        def reset(self) -&gt; None:
            self.initialVariables.reset()
        

        def __init__(self, width: int, height: int, name: str) -&gt; None:
            __class__._java_defaults(self)
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            super().__init__(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE)
            __class__._init_fields(self)
        

        def getAnimationFromIndex(self, index: int) -&gt; str:
            return self.stringUtil.EMPTY_STRING
        

        def getAnimation(self, animationName: str) -&gt; str:
            size: int = len(self.ANIMATION_NAMES)
            for index in range(0, size):
                if self.ANIMATION_NAMES[index] == animationName:
                    return self.ANIMATION_NAMES[index]
            for index in range(0, size):
                if ((self.ANIMATION_NAMES[index] &gt; animationName) - (self.ANIMATION_NAMES[index] &lt; animationName)) == 0:
                    return self.ANIMATION_NAMES[index]
            raise RuntimeError(animationName)
        

        def setAnimation(self, animationName: str) -&gt; bool:
            size: int = len(self.ANIMATION_NAMES)
            for index in range(0, size):
                if self.ANIMATION_NAMES[index] == animationName:
                    if self.animation != index:
                        self.animation = index
                        return True
                    elif len(self.ANIMATION_NAMES) == 1:
                        return True
                    else:
                        return False
            return False
    @java_inherited_overloads
    class BombGDObjectClassGDObjectFactory(GDObjectFactory):

        def __init__(self) -&gt; None:
            super().__init__()
        

        def get(self, width: int, height: int, name: str) -&gt; GDObject:
            return java_new_inner(self._java_outer, GD0GDObjectsFactory.Bomb, width, height, name)
    #Generic GDObject
    @java_inherited_overloads
    class Count(GDObject):
        def _java_defaults(self):
            vars(self).setdefault("globals", None)
            vars(self).setdefault("stringUtil", None)
            vars(self).setdefault("tsUtil", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.logic.string.StringUtil import StringUtil
            from org.allbinary.TsUtil import TsUtil
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.stringUtil: StringUtil = StringUtil.getInstance()
            self.tsUtil: TsUtil = TsUtil.getInstance()
        

        def reset(self) -&gt; None:
            self.initialVariables.reset()
        

        def __init__(self, width: int, height: int, name: str) -&gt; None:
            __class__._java_defaults(self)
            from org.allbinary.logic.string.StringUtil import StringUtil
            super().__init__(width, height, name, StringUtil.getInstance().EMPTY_STRING)
            __class__._init_fields(self)
    @java_inherited_overloads
    class CountGDObjectClassGDObjectFactory(GDObjectFactory):

        def __init__(self) -&gt; None:
            super().__init__()
        

        def get(self, width: int, height: int, name: str) -&gt; GDObject:
            return java_new_inner(self._java_outer, GD0GDObjectsFactory.Count, width, height, name)
    #Generic GDObject
    @java_inherited_overloads
    class BombTextNUM(GDObject):
        def _java_defaults(self):
            vars(self).setdefault("globals", None)
            vars(self).setdefault("stringUtil", None)
            vars(self).setdefault("tsUtil", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.logic.string.StringUtil import StringUtil
            from org.allbinary.TsUtil import TsUtil
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.stringUtil: StringUtil = StringUtil.getInstance()
            self.tsUtil: TsUtil = TsUtil.getInstance()
        

        def reset(self) -&gt; None:
            self.initialVariables.reset()
        

        def __init__(self, width: int, height: int, name: str) -&gt; None:
            __class__._java_defaults(self)
            from org.allbinary.logic.string.StringUtil import StringUtil
            super().__init__(width, height, name, StringUtil.getInstance().EMPTY_STRING)
            __class__._init_fields(self)
    @java_inherited_overloads
    class BombTextNUMGDObjectClassGDObjectFactory(GDObjectFactory):

        def __init__(self) -&gt; None:
            super().__init__()
        

        def get(self, width: int, height: int, name: str) -&gt; GDObject:
            return java_new_inner(self._java_outer, GD0GDObjectsFactory.BombTextNUM, width, height, name)
    #Generic GDObject
    @java_inherited_overloads
    class Base(GDObject):
        def _java_defaults(self):
            vars(self).setdefault("globals", None)
            vars(self).setdefault("stringUtil", None)
            vars(self).setdefault("tsUtil", None)
            vars(self).setdefault("ANIMATION_NAMES", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.logic.string.StringUtil import StringUtil
            from org.allbinary.TsUtil import TsUtil
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.stringUtil: StringUtil = StringUtil.getInstance()
            self.tsUtil: TsUtil = TsUtil.getInstance()
            self.ANIMATION_NAMES: list[str] = []
        

        def reset(self) -&gt; None:
            self.initialVariables.reset()
        

        def __init__(self, width: int, height: int, name: str) -&gt; None:
            __class__._java_defaults(self)
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            super().__init__(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE)
            __class__._init_fields(self)
        

        def getAnimationFromIndex(self, index: int) -&gt; str:
            return self.stringUtil.EMPTY_STRING
        

        def getAnimation(self, animationName: str) -&gt; str:
            size: int = len(self.ANIMATION_NAMES)
            for index in range(0, size):
                if self.ANIMATION_NAMES[index] == animationName:
                    return self.ANIMATION_NAMES[index]
            for index in range(0, size):
                if ((self.ANIMATION_NAMES[index] &gt; animationName) - (self.ANIMATION_NAMES[index] &lt; animationName)) == 0:
                    return self.ANIMATION_NAMES[index]
            raise RuntimeError(animationName)
        

        def setAnimation(self, animationName: str) -&gt; bool:
            size: int = len(self.ANIMATION_NAMES)
            for index in range(0, size):
                if self.ANIMATION_NAMES[index] == animationName:
                    if self.animation != index:
                        self.animation = index
                        return True
                    elif len(self.ANIMATION_NAMES) == 1:
                        return True
                    else:
                        return False
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            return False
    @java_inherited_overloads
    class BaseGDObjectClassGDObjectFactory(GDObjectFactory):

        def __init__(self) -&gt; None:
            super().__init__()
        

        def get(self, width: int, height: int, name: str) -&gt; GDObject:
            return java_new_inner(self._java_outer, GD0GDObjectsFactory.Base, width, height, name)
    #Generic GDObject
    @java_inherited_overloads
    class Invader1(Enemy):
        def _java_defaults(self):
            vars(self).setdefault("globals", None)
            vars(self).setdefault("stringUtil", None)
            vars(self).setdefault("tsUtil", None)
            vars(self).setdefault("ANIMATION_NAMES", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.logic.string.StringUtil import StringUtil
            from org.allbinary.TsUtil import TsUtil
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.stringUtil: StringUtil = StringUtil.getInstance()
            self.tsUtil: TsUtil = TsUtil.getInstance()
            self.ANIMATION_NAMES: list[str] = [self.globals.INVADER]
        

        def __init__(self, width: int, height: int, name: str) -&gt; None:
            __class__._java_defaults(self)
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            super().__init__(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE)
            __class__._init_fields(self)
        

        def getAnimationFromIndex(self, index: int) -&gt; str:
            return self.ANIMATION_NAMES[index]
        

        def getAnimation(self, animationName: str) -&gt; str:
            size: int = len(self.ANIMATION_NAMES)
            for index in range(0, size):
                if self.ANIMATION_NAMES[index] == animationName:
                    return self.ANIMATION_NAMES[index]
            for index in range(0, size):
                if ((self.ANIMATION_NAMES[index] &gt; animationName) - (self.ANIMATION_NAMES[index] &lt; animationName)) == 0:
                    return self.ANIMATION_NAMES[index]
            raise RuntimeError(animationName)
        

        def setAnimation(self, animationName: str) -&gt; bool:
            size: int = len(self.ANIMATION_NAMES)
            for index in range(0, size):
                if self.ANIMATION_NAMES[index] == animationName:
                    if self.animation != index:
                        self.animation = index
                        return True
                    elif len(self.ANIMATION_NAMES) == 1:
                        return True
                    else:
                        return False
            return False
    #Generic GDObject
    @java_inherited_overloads
    class Invader2(Enemy):
        def _java_defaults(self):
            vars(self).setdefault("globals", None)
            vars(self).setdefault("stringUtil", None)
            vars(self).setdefault("tsUtil", None)
            vars(self).setdefault("ANIMATION_NAMES", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.logic.string.StringUtil import StringUtil
            from org.allbinary.TsUtil import TsUtil
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.stringUtil: StringUtil = StringUtil.getInstance()
            self.tsUtil: TsUtil = TsUtil.getInstance()
            self.ANIMATION_NAMES: list[str] = []
        

        def __init__(self, width: int, height: int, name: str) -&gt; None:
            __class__._java_defaults(self)
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            super().__init__(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE)
            __class__._init_fields(self)
        

        def getAnimationFromIndex(self, index: int) -&gt; str:
            return self.stringUtil.EMPTY_STRING
        

        def getAnimation(self, animationName: str) -&gt; str:
            size: int = len(self.ANIMATION_NAMES)
            for index in range(0, size):
                if self.ANIMATION_NAMES[index] == animationName:
                    return self.ANIMATION_NAMES[index]
            for index in range(0, size):
                if ((self.ANIMATION_NAMES[index] &gt; animationName) - (self.ANIMATION_NAMES[index] &lt; animationName)) == 0:
                    return self.ANIMATION_NAMES[index]
            raise RuntimeError(animationName)
        

        def setAnimation(self, animationName: str) -&gt; bool:
            size: int = len(self.ANIMATION_NAMES)
            for index in range(0, size):
                if self.ANIMATION_NAMES[index] == animationName:
                    if self.animation != index:
                        self.animation = index
                        return True
                    elif len(self.ANIMATION_NAMES) == 1:
                        return True
                    else:
                        return False
            return False
    #Generic GDObject
    @java_inherited_overloads
    class Invader3(Enemy):
        def _java_defaults(self):
            vars(self).setdefault("globals", None)
            vars(self).setdefault("stringUtil", None)
            vars(self).setdefault("tsUtil", None)
            vars(self).setdefault("ANIMATION_NAMES", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.logic.string.StringUtil import StringUtil
            from org.allbinary.TsUtil import TsUtil
            self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
            self.stringUtil: StringUtil = StringUtil.getInstance()
            self.tsUtil: TsUtil = TsUtil.getInstance()
            self.ANIMATION_NAMES: list[str] = []
        

        def __init__(self, width: int, height: int, name: str) -&gt; None:
            __class__._java_defaults(self)
            from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
            super().__init__(width, height, name, GD0SpecialAnimationGlobals.getInstance().SPRITE)
            __class__._init_fields(self)
        

        def getAnimationFromIndex(self, index: int) -&gt; str:
            return self.stringUtil.EMPTY_STRING
        

        def getAnimation(self, animationName: str) -&gt; str:
            size: int = len(self.ANIMATION_NAMES)
            for index in range(0, size):
                if self.ANIMATION_NAMES[index] == animationName:
                    return self.ANIMATION_NAMES[index]
            for index in range(0, size):
                if ((self.ANIMATION_NAMES[index] &gt; animationName) - (self.ANIMATION_NAMES[index] &lt; animationName)) == 0:
                    return self.ANIMATION_NAMES[index]
            raise RuntimeError(animationName)
        

        def setAnimation(self, animationName: str) -&gt; bool:
            size: int = len(self.ANIMATION_NAMES)
            for index in range(0, size):
                if self.ANIMATION_NAMES[index] == animationName:
                    if self.animation != index:
                        self.animation = index
                        return True
                    elif len(self.ANIMATION_NAMES) == 1:
                        return True
                    else:
                        return False
            return False

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
        from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        from org.allbinary.game.layer.behavior.GDBehaviorUtil import GDBehaviorUtil
        from org.allbinary.graphics.PointFactory import PointFactory
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.pointFactory: PointFactory = PointFactory.getInstance()
        self.basicColorUtil: BasicColorUtil = BasicColorUtil.getInstance()
        self.gdBehaviorUtil: GDBehaviorUtil = GDBehaviorUtil.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
        self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        self.Invader1GDObjectFactory: GDObjectFactory = java_new_inner(self, GD0GDObjectsFactory.Invader1GDObjectClassGDObjectFactory)
        self.Invader2GDObjectFactory: GDObjectFactory = java_new_inner(self, GD0GDObjectsFactory.Invader2GDObjectClassGDObjectFactory)
        self.Invader3GDObjectFactory: GDObjectFactory = java_new_inner(self, GD0GDObjectsFactory.Invader3GDObjectClassGDObjectFactory)
        self.ShipGDObjectFactory: GDObjectFactory = java_new_inner(self, GD0GDObjectsFactory.ShipGDObjectClassGDObjectFactory)
        self.BackgroundGDObjectFactory: GDObjectFactory = java_new_inner(self, GD0GDObjectsFactory.BackgroundGDObjectClassGDObjectFactory)
        self.BulletGDObjectFactory: GDObjectFactory = java_new_inner(self, GD0GDObjectsFactory.BulletGDObjectClassGDObjectFactory)
        self.LeftGDObjectFactory: GDObjectFactory = java_new_inner(self, GD0GDObjectsFactory.LeftGDObjectClassGDObjectFactory)
        self.RightGDObjectFactory: GDObjectFactory = java_new_inner(self, GD0GDObjectsFactory.RightGDObjectClassGDObjectFactory)
        self.FireGDObjectFactory: GDObjectFactory = java_new_inner(self, GD0GDObjectsFactory.FireGDObjectClassGDObjectFactory)
        self.ScoreTEXTGDObjectFactory: GDObjectFactory = java_new_inner(self, GD0GDObjectsFactory.ScoreTEXTGDObjectClassGDObjectFactory)
        self.ScoreNUMGDObjectFactory: GDObjectFactory = java_new_inner(self, GD0GDObjectsFactory.ScoreNUMGDObjectClassGDObjectFactory)
        self.UFOGDObjectFactory: GDObjectFactory = java_new_inner(self, GD0GDObjectsFactory.UFOGDObjectClassGDObjectFactory)
        self.BombGDObjectFactory: GDObjectFactory = java_new_inner(self, GD0GDObjectsFactory.BombGDObjectClassGDObjectFactory)
        self.CountGDObjectFactory: GDObjectFactory = java_new_inner(self, GD0GDObjectsFactory.CountGDObjectClassGDObjectFactory)
        self.BombTextNUMGDObjectFactory: GDObjectFactory = java_new_inner(self, GD0GDObjectsFactory.BombTextNUMGDObjectClassGDObjectFactory)
        self.BaseGDObjectFactory: GDObjectFactory = java_new_inner(self, GD0GDObjectsFactory.BaseGDObjectClassGDObjectFactory)
        self.EnemyGDObjectFactoryList: BasicArrayList = BasicArrayListD()
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    

    @staticmethod
    def getInstanceOrCreate() -&gt; GD0GDObjectsFactory:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD0GDObjectsFactory.instance is NullUtil.getInstance().NULL_OBJECT:
            GD0GDObjectsFactory.instance = GD0GDObjectsFactory()
        return GD0GDObjectsFactory.instance
    

    @staticmethod
    def getInstance() -&gt; GD0GDObjectsFactory:
        return GD0GDObjectsFactory.instance
    

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
        self.logUtil.putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        self.EnemyGDObjectFactoryList.add(self.Invader1GDObjectFactory)
        self.EnemyGDObjectFactoryList.add(self.Invader2GDObjectFactory)
        self.EnemyGDObjectFactoryList.add(self.Invader3GDObjectFactory)
        self.logUtil.putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
    

    def getEnemyIndex(self, name: str) -&gt; int:
        if name == self.globals.INVADER1_OBJECT_NAME:
            return 0
        elif name == self.globals.INVADER2_OBJECT_NAME:
            return 1
        elif name == self.globals.INVADER3_OBJECT_NAME:
            return 2
        raise RuntimeError("Missing index for Name: " + (name if name is not None else "null"))
    

    def getEnemyName(self, name: str) -&gt; str:
        if name == self.globals.INVADER1_OBJECT_NAME:
            return self.globals.INVADER1_OBJECT_NAME
        elif name == self.globals.INVADER2_OBJECT_NAME:
            return self.globals.INVADER2_OBJECT_NAME
        elif name == self.globals.INVADER3_OBJECT_NAME:
            return self.globals.INVADER3_OBJECT_NAME
        elif java_equals(name, self.globals.INVADER1_OBJECT_NAME):
            return self.globals.INVADER1_OBJECT_NAME
        elif java_equals(name, self.globals.INVADER2_OBJECT_NAME):
            return self.globals.INVADER2_OBJECT_NAME
        elif java_equals(name, self.globals.INVADER3_OBJECT_NAME):
            return self.globals.INVADER3_OBJECT_NAME
        raise RuntimeError("Missing Name: " + (name if name is not None else "null"))
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.layer.SoftJoystickInterface import SoftJoystickInterface
# from org.allbinary.game.layer.SWTUtil import SWTUtil
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
# from org.allbinary.game.layer.behavior.GDBehaviorUtil import GDBehaviorUtil
# from org.allbinary.graphics.GPoint import GPoint
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.logic.NullUtil import NullUtil
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals


def _GD0GDObjectsFactory_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD0GDObjectsFactory, "instance", _GD0GDObjectsFactory_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_new_inner
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.game.layout.GDObject import GDObject
from org.allbinary.game.layout.GDObjectFactory import GDObjectFactory


#LayoutGDObjects name=Title
class GD1GDObjectsFactory:
    instance: object = None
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
    #Generic GDObject
    @java_inherited_overloads
    class Background(GDObject):
        def _java_defaults(self):
            vars(self).setdefault("globals", None)
            vars(self).setdefault("stringUtil", None)
            vars(self).setdefault("tsUtil", None)
            vars(self).setdefault("ANIMATION_NAMES", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.logic.string.StringUtil import StringUtil
            from org.allbinary.TsUtil import TsUtil
            self.globals: GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance()
            self.stringUtil: StringUtil = StringUtil.getInstance()
            self.tsUtil: TsUtil = TsUtil.getInstance()
            self.ANIMATION_NAMES: list[str] = []
        

        def reset(self) -&gt; None:
            self.initialVariables.reset()
        

        def __init__(self, width: int, height: int, name: str) -&gt; None:
            __class__._java_defaults(self)
            from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
            super().__init__(width, height, name, GD1SpecialAnimationGlobals.getInstance().SPRITE)
            __class__._init_fields(self)
        

        def getAnimationFromIndex(self, index: int) -&gt; str:
            return self.stringUtil.EMPTY_STRING
        

        def getAnimation(self, animationName: str) -&gt; str:
            size: int = len(self.ANIMATION_NAMES)
            for index in range(0, size):
                if self.ANIMATION_NAMES[index] == animationName:
                    return self.ANIMATION_NAMES[index]
            for index in range(0, size):
                if ((self.ANIMATION_NAMES[index] &gt; animationName) - (self.ANIMATION_NAMES[index] &lt; animationName)) == 0:
                    return self.ANIMATION_NAMES[index]
            raise RuntimeError(animationName)
        

        def setAnimation(self, animationName: str) -&gt; bool:
            size: int = len(self.ANIMATION_NAMES)
            for index in range(0, size):
                if self.ANIMATION_NAMES[index] == animationName:
                    if self.animation != index:
                        self.animation = index
                        return True
                    elif len(self.ANIMATION_NAMES) == 1:
                        return True
                    else:
                        return False
            return False
    @java_inherited_overloads
    class BackgroundGDObjectClassGDObjectFactory(GDObjectFactory):

        def __init__(self) -&gt; None:
            super().__init__()
        

        def get(self, width: int, height: int, name: str) -&gt; GDObject:
            return java_new_inner(self._java_outer, GD1GDObjectsFactory.Background, width, height, name)
    #Generic GDObject
    @java_inherited_overloads
    class Title(GDObject):
        def _java_defaults(self):
            vars(self).setdefault("globals", None)
            vars(self).setdefault("stringUtil", None)
            vars(self).setdefault("tsUtil", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.logic.string.StringUtil import StringUtil
            from org.allbinary.TsUtil import TsUtil
            self.globals: GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance()
            self.stringUtil: StringUtil = StringUtil.getInstance()
            self.tsUtil: TsUtil = TsUtil.getInstance()
        

        def reset(self) -&gt; None:
            self.initialVariables.reset()
        

        def __init__(self, width: int, height: int, name: str) -&gt; None:
            __class__._java_defaults(self)
            from org.allbinary.logic.string.StringUtil import StringUtil
            super().__init__(width, height, name, StringUtil.getInstance().EMPTY_STRING)
            __class__._init_fields(self)
    @java_inherited_overloads
    class TitleGDObjectClassGDObjectFactory(GDObjectFactory):

        def __init__(self) -&gt; None:
            super().__init__()
        

        def get(self, width: int, height: int, name: str) -&gt; GDObject:
            return java_new_inner(self._java_outer, GD1GDObjectsFactory.Title, width, height, name)
    #Generic GDObject
    @java_inherited_overloads
    class Instruction1(GDObject):
        def _java_defaults(self):
            vars(self).setdefault("globals", None)
            vars(self).setdefault("stringUtil", None)
            vars(self).setdefault("tsUtil", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.logic.string.StringUtil import StringUtil
            from org.allbinary.TsUtil import TsUtil
            self.globals: GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance()
            self.stringUtil: StringUtil = StringUtil.getInstance()
            self.tsUtil: TsUtil = TsUtil.getInstance()
        

        def reset(self) -&gt; None:
            self.initialVariables.reset()
        

        def __init__(self, width: int, height: int, name: str) -&gt; None:
            __class__._java_defaults(self)
            from org.allbinary.logic.string.StringUtil import StringUtil
            super().__init__(width, height, name, StringUtil.getInstance().EMPTY_STRING)
            __class__._init_fields(self)
    @java_inherited_overloads
    class Instruction1GDObjectClassGDObjectFactory(GDObjectFactory):

        def __init__(self) -&gt; None:
            super().__init__()
        

        def get(self, width: int, height: int, name: str) -&gt; GDObject:
            return java_new_inner(self._java_outer, GD1GDObjectsFactory.Instruction1, width, height, name)
    #Generic GDObject
    @java_inherited_overloads
    class Instruction2(GDObject):
        def _java_defaults(self):
            vars(self).setdefault("globals", None)
            vars(self).setdefault("stringUtil", None)
            vars(self).setdefault("tsUtil", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.logic.string.StringUtil import StringUtil
            from org.allbinary.TsUtil import TsUtil
            self.globals: GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance()
            self.stringUtil: StringUtil = StringUtil.getInstance()
            self.tsUtil: TsUtil = TsUtil.getInstance()
        

        def reset(self) -&gt; None:
            self.initialVariables.reset()
        

        def __init__(self, width: int, height: int, name: str) -&gt; None:
            __class__._java_defaults(self)
            from org.allbinary.logic.string.StringUtil import StringUtil
            super().__init__(width, height, name, StringUtil.getInstance().EMPTY_STRING)
            __class__._init_fields(self)
    @java_inherited_overloads
    class Instruction2GDObjectClassGDObjectFactory(GDObjectFactory):

        def __init__(self) -&gt; None:
            super().__init__()
        

        def get(self, width: int, height: int, name: str) -&gt; GDObject:
            return java_new_inner(self._java_outer, GD1GDObjectsFactory.Instruction2, width, height, name)
    #Generic GDObject
    @java_inherited_overloads
    class Instruction1b(GDObject):
        def _java_defaults(self):
            vars(self).setdefault("globals", None)
            vars(self).setdefault("stringUtil", None)
            vars(self).setdefault("tsUtil", None)

        def _init_fields(self) -&gt; None:
            from org.allbinary.logic.string.StringUtil import StringUtil
            from org.allbinary.TsUtil import TsUtil
            self.globals: GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance()
            self.stringUtil: StringUtil = StringUtil.getInstance()
            self.tsUtil: TsUtil = TsUtil.getInstance()
        

        def reset(self) -&gt; None:
            self.initialVariables.reset()
        

        def __init__(self, width: int, height: int, name: str) -&gt; None:
            __class__._java_defaults(self)
            from org.allbinary.logic.string.StringUtil import StringUtil
            super().__init__(width, height, name, StringUtil.getInstance().EMPTY_STRING)
            __class__._init_fields(self)
    @java_inherited_overloads
    class Instruction1bGDObjectClassGDObjectFactory(GDObjectFactory):

        def __init__(self) -&gt; None:
            super().__init__()
        

        def get(self, width: int, height: int, name: str) -&gt; GDObject:
            return java_new_inner(self._java_outer, GD1GDObjectsFactory.Instruction1b, width, height, name)

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
        from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.game.layer.behavior.GDBehaviorUtil import GDBehaviorUtil
        from org.allbinary.graphics.PointFactory import PointFactory
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.pointFactory: PointFactory = PointFactory.getInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        self.basicColorUtil: BasicColorUtil = BasicColorUtil.getInstance()
        self.gdBehaviorUtil: GDBehaviorUtil = GDBehaviorUtil.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
        self.globals: GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance()
        self.BackgroundGDObjectFactory: GDObjectFactory = java_new_inner(self, GD1GDObjectsFactory.BackgroundGDObjectClassGDObjectFactory)
        self.TitleGDObjectFactory: GDObjectFactory = java_new_inner(self, GD1GDObjectsFactory.TitleGDObjectClassGDObjectFactory)
        self.Instruction1GDObjectFactory: GDObjectFactory = java_new_inner(self, GD1GDObjectsFactory.Instruction1GDObjectClassGDObjectFactory)
        self.Instruction2GDObjectFactory: GDObjectFactory = java_new_inner(self, GD1GDObjectsFactory.Instruction2GDObjectClassGDObjectFactory)
        self.Instruction1bGDObjectFactory: GDObjectFactory = java_new_inner(self, GD1GDObjectsFactory.Instruction1bGDObjectClassGDObjectFactory)
    

    @staticmethod
    def getInstanceOrCreate() -&gt; GD1GDObjectsFactory:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD1GDObjectsFactory.instance is NullUtil.getInstance().NULL_OBJECT:
            GD1GDObjectsFactory.instance = GD1GDObjectsFactory()
        return GD1GDObjectsFactory.instance
    

    @staticmethod
    def getInstance() -&gt; GD1GDObjectsFactory:
        return GD1GDObjectsFactory.instance
    

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
        self.logUtil.putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        self.logUtil.putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.layer.SoftJoystickInterface import SoftJoystickInterface
# from org.allbinary.game.layer.SWTUtil import SWTUtil
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
# from org.allbinary.game.layer.behavior.GDBehaviorUtil import GDBehaviorUtil
# from org.allbinary.graphics.GPoint import GPoint
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.logic.NullUtil import NullUtil
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals


def _GD1GDObjectsFactory_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD1GDObjectsFactory, "instance", _GD1GDObjectsFactory_instance)

</xsl:text>
</xsl:template>
</xsl:stylesheet>
