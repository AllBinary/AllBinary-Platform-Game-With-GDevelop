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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutTouchImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation


#Layout name=Phase1
@java_inherited_overloads
class GD0SpecialAnimationTouchImageResources(SpecialAnimation):
    instance: object = None
    def _java_defaults(self):
        vars(self).setdefault("imageCopyUtil", None)
        vars(self).setdefault("imageScaleUtil", None)
        vars(self).setdefault("imageCache", None)
        vars(self).setdefault("gdResources", None)
        vars(self).setdefault("animationInterfaceFactoryInterfaceFactory", None)

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.gd.resource.GDResources import GDResources
        from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
        from org.allbinary.media.image.ImageCopyUtil import ImageCopyUtil
        from org.allbinary.media.image.ImageScaleUtil import ImageScaleUtil
        self.imageCopyUtil: ImageCopyUtil = ImageCopyUtil.getInstance()
        self.imageScaleUtil: ImageScaleUtil = ImageScaleUtil.getInstance()
        self.imageCache: ImageCache = ImageCacheFactory.getInstance()
        self.gdResources: GDResources = GDResources.getInstance()
        self.animationInterfaceFactoryInterfaceFactory: GD0SpecialAnimationResources = GD0SpecialAnimationResources.getInstance()
    

    # throws Exception
    @staticmethod
    def getInstanceOrCreate() -&gt; GD0SpecialAnimationTouchImageResources:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD0SpecialAnimationTouchImageResources.instance is NullUtil.getInstance().NULL_OBJECT:
            GD0SpecialAnimationTouchImageResources.instance = GD0SpecialAnimationTouchImageResources()
        return GD0SpecialAnimationTouchImageResources.instance
    

    @staticmethod
    def getInstance() -&gt; GD0SpecialAnimationTouchImageResources:
        return GD0SpecialAnimationTouchImageResources.instance
    

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
        from org.allbinary.animation.AnimationBehavior import AnimationBehavior
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.allbinary.util.ABHashtable import ABHashtable
        super().__init__(AnimationBehavior.getInstance())
        __class__._init_fields(self)
        self.logUtil.putF(self.commonStrings.CONSTRUCTOR, self, self.commonStrings.CONSTRUCTOR)
        pointFactory: PointFactory = PointFactory.getInstance()
        hashTable: ABHashtable[object, object] = self.imageCache.getHashtableP()
        scale: float = GD0LayoutUtil.getInstance().scale
        scaleLayout: int = 1
        scaleTouchButtons: float = 1.0
        size: int = 0
    

    def validateSprites(self, name: str, resourceArray: list[str], imageArray: list[Image]) -&gt; None:
        from javax.microedition.lcdui.Image import Image
        from org.allbinary.string.CommonSeps import CommonSeps
        from org.allbinary.logic.string.StringMaker import StringMaker
        commonSeps: CommonSeps = CommonSeps.getInstance()
        size: int = len(imageArray)
        image: Image = None
        for index in range(0, size):
            image = imageArray[index]
            if image.getWidth() &gt; image.getHeight() and image.getWidth() % image.getHeight() != 0:
                self.logUtil.put(str(StringMaker().appendint(index).append(name).appendint(int(image.getWidth())).append(commonSeps.COLON).appendint(int(image.getHeight()))), self, self.commonStrings.PROCESS, Exception())
# from javax.microedition.lcdui.Image import Image
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.game.gd.resource.GDResources import GDResources
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.image.ImageCache import ImageCache
# from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
# from org.allbinary.image.opengles.OpenGLImageCacheFactory import OpenGLImageCacheFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.system.PlatformAssetManager import PlatformAssetManager
# from org.allbinary.media.image.ImageCopyUtil import ImageCopyUtil
# from org.allbinary.media.image.ImageScaleUtil import ImageScaleUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.util.ABHashtable import ABHashtable
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.logic.NullUtil import NullUtil
from org.allbinary.game.canvas.GD0SpecialAnimationResources import GD0SpecialAnimationResources


def _GD0SpecialAnimationTouchImageResources_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD0SpecialAnimationTouchImageResources, "instance", _GD0SpecialAnimationTouchImageResources_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation


#Layout name=Title
@java_inherited_overloads
class GD1SpecialAnimationTouchImageResources(SpecialAnimation):
    instance: object = None
    def _java_defaults(self):
        vars(self).setdefault("imageCopyUtil", None)
        vars(self).setdefault("imageScaleUtil", None)
        vars(self).setdefault("imageCache", None)
        vars(self).setdefault("gdResources", None)
        vars(self).setdefault("animationInterfaceFactoryInterfaceFactory", None)

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.gd.resource.GDResources import GDResources
        from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
        from org.allbinary.media.image.ImageCopyUtil import ImageCopyUtil
        from org.allbinary.media.image.ImageScaleUtil import ImageScaleUtil
        self.imageCopyUtil: ImageCopyUtil = ImageCopyUtil.getInstance()
        self.imageScaleUtil: ImageScaleUtil = ImageScaleUtil.getInstance()
        self.imageCache: ImageCache = ImageCacheFactory.getInstance()
        self.gdResources: GDResources = GDResources.getInstance()
        self.animationInterfaceFactoryInterfaceFactory: GD1SpecialAnimationResources = GD1SpecialAnimationResources.getInstance()
    

    # throws Exception
    @staticmethod
    def getInstanceOrCreate() -&gt; GD1SpecialAnimationTouchImageResources:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD1SpecialAnimationTouchImageResources.instance is NullUtil.getInstance().NULL_OBJECT:
            GD1SpecialAnimationTouchImageResources.instance = GD1SpecialAnimationTouchImageResources()
        return GD1SpecialAnimationTouchImageResources.instance
    

    @staticmethod
    def getInstance() -&gt; GD1SpecialAnimationTouchImageResources:
        return GD1SpecialAnimationTouchImageResources.instance
    

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
        from org.allbinary.animation.AnimationBehavior import AnimationBehavior
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.allbinary.util.ABHashtable import ABHashtable
        from org.allbinary.game.layout.GDConfig import GDConfig
        super().__init__(AnimationBehavior.getInstance())
        __class__._init_fields(self)
        self.logUtil.putF(self.commonStrings.CONSTRUCTOR, self, self.commonStrings.CONSTRUCTOR)
        pointFactory: PointFactory = PointFactory.getInstance()
        hashTable: ABHashtable[object, object] = self.imageCache.getHashtableP()
        scale: float = GD1LayoutUtil.getInstance().scale
        scaleLayout: int = 1
        scaleTouchButtons: float = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
        size: int = 0
    

    def validateSprites(self, name: str, resourceArray: list[str], imageArray: list[Image]) -&gt; None:
        from javax.microedition.lcdui.Image import Image
        from org.allbinary.string.CommonSeps import CommonSeps
        from org.allbinary.logic.string.StringMaker import StringMaker
        commonSeps: CommonSeps = CommonSeps.getInstance()
        size: int = len(imageArray)
        image: Image = None
        for index in range(0, size):
            image = imageArray[index]
            if image.getWidth() &gt; image.getHeight() and image.getWidth() % image.getHeight() != 0:
                self.logUtil.put(str(StringMaker().appendint(index).append(name).appendint(int(image.getWidth())).append(commonSeps.COLON).appendint(int(image.getHeight()))), self, self.commonStrings.PROCESS, Exception())
# from javax.microedition.lcdui.Image import Image
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.game.gd.resource.GDResources import GDResources
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.image.ImageCache import ImageCache
# from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
# from org.allbinary.image.opengles.OpenGLImageCacheFactory import OpenGLImageCacheFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.system.PlatformAssetManager import PlatformAssetManager
# from org.allbinary.media.image.ImageCopyUtil import ImageCopyUtil
# from org.allbinary.media.image.ImageScaleUtil import ImageScaleUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.util.ABHashtable import ABHashtable
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.logic.NullUtil import NullUtil
from org.allbinary.game.canvas.GD1SpecialAnimationResources import GD1SpecialAnimationResources


def _GD1SpecialAnimationTouchImageResources_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD1SpecialAnimationTouchImageResources, "instance", _GD1SpecialAnimationTouchImageResources_instance)

</xsl:text>
</xsl:template>
</xsl:stylesheet>
