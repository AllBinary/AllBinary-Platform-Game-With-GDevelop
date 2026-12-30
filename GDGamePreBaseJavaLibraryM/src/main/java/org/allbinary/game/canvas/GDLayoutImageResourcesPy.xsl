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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,Enemy,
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
class GD0SpecialAnimationImageResources(SpecialAnimation):
    instance: object = None
    def _java_defaults(self):
        vars(self).setdefault("imageCopyUtil", None)
        vars(self).setdefault("imageScaleUtil", None)
        vars(self).setdefault("imageCache", None)
        vars(self).setdefault("gdResources", None)
        vars(self).setdefault("platformAssetManager", None)
        vars(self).setdefault("animationInterfaceFactoryInterfaceFactory", None)
        vars(self).setdefault("EnemyImageArrayList", None)
        vars(self).setdefault("Invader1Rectangle", None)
        vars(self).setdefault("Invader1ImageArray", None)
        vars(self).setdefault("Invader1ResourceArray", None)
        vars(self).setdefault("Invader2Rectangle", None)
        vars(self).setdefault("Invader2ImageArray", None)
        vars(self).setdefault("Invader2ResourceArray", None)
        vars(self).setdefault("Invader3Rectangle", None)
        vars(self).setdefault("Invader3ImageArray", None)
        vars(self).setdefault("Invader3ResourceArray", None)
        vars(self).setdefault("ShipRectangle", None)
        vars(self).setdefault("ShipImageArray", None)
        vars(self).setdefault("ShipResourceArray", None)
        vars(self).setdefault("BackgroundRectangle", None)
        vars(self).setdefault("BackgroundImageArray", None)
        vars(self).setdefault("BackgroundResourceArray", None)
        vars(self).setdefault("BulletRectangle", None)
        vars(self).setdefault("BulletImageArray", None)
        vars(self).setdefault("BulletResourceArray", None)
        vars(self).setdefault("LeftRectangle", None)
        vars(self).setdefault("LeftImageArray", None)
        vars(self).setdefault("LeftResourceArray", None)
        vars(self).setdefault("RightRectangle", None)
        vars(self).setdefault("RightImageArray", None)
        vars(self).setdefault("RightResourceArray", None)
        vars(self).setdefault("FireRectangle", None)
        vars(self).setdefault("FireImageArray", None)
        vars(self).setdefault("FireResourceArray", None)
        vars(self).setdefault("ScoreTEXTRectangle", None)
        vars(self).setdefault("ScoreNUMRectangle", None)
        vars(self).setdefault("UFORectangle", None)
        vars(self).setdefault("UFOImageArray", None)
        vars(self).setdefault("UFOResourceArray", None)
        vars(self).setdefault("BombRectangle", None)
        vars(self).setdefault("BombImageArray", None)
        vars(self).setdefault("BombResourceArray", None)
        vars(self).setdefault("CountRectangle", None)
        vars(self).setdefault("BombTextNUMRectangle", None)
        vars(self).setdefault("BaseRectangle", None)
        vars(self).setdefault("BaseImageArray", None)
        vars(self).setdefault("BaseResourceArray", None)

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.canvas.GD0SpecialAnimationResources import GD0SpecialAnimationResources
        from org.allbinary.game.gd.resource.GDResources import GDResources
        from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
        from org.allbinary.logic.system.PlatformAssetManager import PlatformAssetManager
        from org.allbinary.media.image.ImageCopyUtil import ImageCopyUtil
        from org.allbinary.media.image.ImageScaleUtil import ImageScaleUtil
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        self.imageCopyUtil: ImageCopyUtil = ImageCopyUtil.getInstance()
        self.imageScaleUtil: ImageScaleUtil = ImageScaleUtil.getInstance()
        self.imageCache: ImageCache = ImageCacheFactory.getInstance()
        self.gdResources: GDResources = GDResources.getInstance()
        self.platformAssetManager: PlatformAssetManager = PlatformAssetManager.getInstance()
        self.animationInterfaceFactoryInterfaceFactory: GD0SpecialAnimationResources = GD0SpecialAnimationResources.getInstance()
        self.EnemyImageArrayList: BasicArrayList = BasicArrayListD()
        if "Invader1Rectangle" not in vars(self): self.Invader1Rectangle: Rectangle = None
        if "Invader1ImageArray" not in vars(self): self.Invader1ImageArray: list[Image] = None
        if "Invader1ResourceArray" not in vars(self): self.Invader1ResourceArray: list[str] = None
        if "Invader2Rectangle" not in vars(self): self.Invader2Rectangle: Rectangle = None
        if "Invader2ImageArray" not in vars(self): self.Invader2ImageArray: list[Image] = None
        if "Invader2ResourceArray" not in vars(self): self.Invader2ResourceArray: list[str] = None
        if "Invader3Rectangle" not in vars(self): self.Invader3Rectangle: Rectangle = None
        if "Invader3ImageArray" not in vars(self): self.Invader3ImageArray: list[Image] = None
        if "Invader3ResourceArray" not in vars(self): self.Invader3ResourceArray: list[str] = None
        if "ShipRectangle" not in vars(self): self.ShipRectangle: Rectangle = None
        if "ShipImageArray" not in vars(self): self.ShipImageArray: list[Image] = None
        if "ShipResourceArray" not in vars(self): self.ShipResourceArray: list[str] = None
        if "BackgroundRectangle" not in vars(self): self.BackgroundRectangle: Rectangle = None
        if "BackgroundImageArray" not in vars(self): self.BackgroundImageArray: list[Image] = None
        if "BackgroundResourceArray" not in vars(self): self.BackgroundResourceArray: list[str] = None
        if "BulletRectangle" not in vars(self): self.BulletRectangle: Rectangle = None
        if "BulletImageArray" not in vars(self): self.BulletImageArray: list[Image] = None
        if "BulletResourceArray" not in vars(self): self.BulletResourceArray: list[str] = None
        if "LeftRectangle" not in vars(self): self.LeftRectangle: Rectangle = None
        if "LeftImageArray" not in vars(self): self.LeftImageArray: list[Image] = None
        if "LeftResourceArray" not in vars(self): self.LeftResourceArray: list[str] = None
        if "RightRectangle" not in vars(self): self.RightRectangle: Rectangle = None
        if "RightImageArray" not in vars(self): self.RightImageArray: list[Image] = None
        if "RightResourceArray" not in vars(self): self.RightResourceArray: list[str] = None
        if "FireRectangle" not in vars(self): self.FireRectangle: Rectangle = None
        if "FireImageArray" not in vars(self): self.FireImageArray: list[Image] = None
        if "FireResourceArray" not in vars(self): self.FireResourceArray: list[str] = None
        if "ScoreTEXTRectangle" not in vars(self): self.ScoreTEXTRectangle: Rectangle = None
        if "ScoreNUMRectangle" not in vars(self): self.ScoreNUMRectangle: Rectangle = None
        if "UFORectangle" not in vars(self): self.UFORectangle: Rectangle = None
        if "UFOImageArray" not in vars(self): self.UFOImageArray: list[Image] = None
        if "UFOResourceArray" not in vars(self): self.UFOResourceArray: list[str] = None
        if "BombRectangle" not in vars(self): self.BombRectangle: Rectangle = None
        if "BombImageArray" not in vars(self): self.BombImageArray: list[Image] = None
        if "BombResourceArray" not in vars(self): self.BombResourceArray: list[str] = None
        if "CountRectangle" not in vars(self): self.CountRectangle: Rectangle = None
        if "BombTextNUMRectangle" not in vars(self): self.BombTextNUMRectangle: Rectangle = None
        if "BaseRectangle" not in vars(self): self.BaseRectangle: Rectangle = None
        if "BaseImageArray" not in vars(self): self.BaseImageArray: list[Image] = None
        if "BaseResourceArray" not in vars(self): self.BaseResourceArray: list[str] = None
    

    # throws Exception
    @staticmethod
    def getInstanceOrCreate() -&gt; GD0SpecialAnimationImageResources:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD0SpecialAnimationImageResources.instance is NullUtil.getInstance().NULL_OBJECT:
            GD0SpecialAnimationImageResources.instance = GD0SpecialAnimationImageResources()
        return GD0SpecialAnimationImageResources.instance
    

    @staticmethod
    def getInstance() -&gt; GD0SpecialAnimationImageResources:
        return GD0SpecialAnimationImageResources.instance
    

    def getEnemyWidth(self, createIndex: int) -&gt; int:
        from javax.microedition.lcdui.Image import Image
        return int(((self.EnemyImageArrayList.get(createIndex))[0].getWidth()))
    

    def getEnemyHeight(self, createIndex: int) -&gt; int:
        from javax.microedition.lcdui.Image import Image
        return int(((self.EnemyImageArrayList.get(createIndex))[0].getHeight()))
    

    def Invader1Width(self, index: int) -&gt; int:
        return self.Invader1ImageArray[index].getWidth()
    

    def Invader1Height(self, index: int) -&gt; int:
        return self.Invader1ImageArray[index].getHeight()
    

    def Invader2Width(self, index: int) -&gt; int:
        return self.Invader2ImageArray[index].getWidth()
    

    def Invader2Height(self, index: int) -&gt; int:
        return self.Invader2ImageArray[index].getHeight()
    

    def Invader3Width(self, index: int) -&gt; int:
        return self.Invader3ImageArray[index].getWidth()
    

    def Invader3Height(self, index: int) -&gt; int:
        return self.Invader3ImageArray[index].getHeight()
    

    def ShipWidth(self, index: int) -&gt; int:
        return self.ShipImageArray[index].getWidth()
    

    def ShipHeight(self, index: int) -&gt; int:
        return self.ShipImageArray[index].getHeight()
    

    def BackgroundWidth(self, index: int) -&gt; int:
        return self.BackgroundImageArray[index].getWidth()
    

    def BackgroundHeight(self, index: int) -&gt; int:
        return self.BackgroundImageArray[index].getHeight()
    

    def BulletWidth(self, index: int) -&gt; int:
        return self.BulletImageArray[index].getWidth()
    

    def BulletHeight(self, index: int) -&gt; int:
        return self.BulletImageArray[index].getHeight()
    

    def LeftWidth(self, index: int) -&gt; int:
        return self.LeftImageArray[index].getWidth()
    

    def LeftHeight(self, index: int) -&gt; int:
        return self.LeftImageArray[index].getHeight()
    

    def RightWidth(self, index: int) -&gt; int:
        return self.RightImageArray[index].getWidth()
    
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>
    def RightHeight(self, index: int) -&gt; int:
        return self.RightImageArray[index].getHeight()
    

    def FireWidth(self, index: int) -&gt; int:
        return self.FireImageArray[index].getWidth()
    

    def FireHeight(self, index: int) -&gt; int:
        return self.FireImageArray[index].getHeight()
    

    def UFOWidth(self, index: int) -&gt; int:
        return self.UFOImageArray[index].getWidth()
    

    def UFOHeight(self, index: int) -&gt; int:
        return self.UFOImageArray[index].getHeight()
    

    def BombWidth(self, index: int) -&gt; int:
        return self.BombImageArray[index].getWidth()
    

    def BombHeight(self, index: int) -&gt; int:
        return self.BombImageArray[index].getHeight()
    

    def BaseWidth(self, index: int) -&gt; int:
        return self.BaseImageArray[index].getWidth()
    

    def BaseHeight(self, index: int) -&gt; int:
        return self.BaseImageArray[index].getHeight()
    

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        from javax.microedition.lcdui.Image import Image
        from org.allbinary.animation.AnimationBehavior import AnimationBehavior
        from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.allbinary.graphics.Rectangle import Rectangle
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
        self.Invader1ResourceArray = [self.gdResources.A18_25_SPACE_SHIPS_05]
        Invader1Image0: Image = self.imageCache.getWithKey(self.Invader1ResourceArray[0])
        self.Invader1ImageArray = [Invader1Image0]
        hashTable.put(self.animationInterfaceFactoryInterfaceFactory.INVADER1_IMAGE_ARRAY_NAME, self.Invader1ImageArray)
        self.Invader1Rectangle = Rectangle(pointFactory.ZERO_ZERO, self.Invader1ImageArray[0].getWidth(), self.Invader1ImageArray[0].getHeight())
        self.Invader2ResourceArray = [self.gdResources.A18_25_SPACE_SHIPS_29]
        Invader2Image0: Image = self.imageCache.getWithKey(self.Invader2ResourceArray[0])
        self.Invader2ImageArray = [Invader2Image0]
        hashTable.put(self.animationInterfaceFactoryInterfaceFactory.INVADER2_IMAGE_ARRAY_NAME, self.Invader2ImageArray)
        self.Invader2Rectangle = Rectangle(pointFactory.ZERO_ZERO, self.Invader2ImageArray[0].getWidth(), self.Invader2ImageArray[0].getHeight())
        self.Invader3ResourceArray = [self.gdResources.A18_25_SPACE_SHIPS_44]
        Invader3Image0: Image = self.imageCache.getWithKey(self.Invader3ResourceArray[0])
        self.Invader3ImageArray = [Invader3Image0]
        hashTable.put(self.animationInterfaceFactoryInterfaceFactory.INVADER3_IMAGE_ARRAY_NAME, self.Invader3ImageArray)
        self.Invader3Rectangle = Rectangle(pointFactory.ZERO_ZERO, self.Invader3ImageArray[0].getWidth(), self.Invader3ImageArray[0].getHeight())
        self.ShipResourceArray = [self.gdResources.PLAYER_18_25_SPACE_SHIPS_46]
        ShipImage0: Image = self.imageCache.getWithKey(self.ShipResourceArray[0])
        self.ShipImageArray = [ShipImage0]
        hashTable.put(self.animationInterfaceFactoryInterfaceFactory.SHIP_IMAGE_ARRAY_NAME, self.ShipImageArray)
        self.ShipRectangle = Rectangle(pointFactory.ZERO_ZERO, self.ShipImageArray[0].getWidth(), self.ShipImageArray[0].getHeight())
        self.BackgroundResourceArray = [self.gdResources.BG_2]
        BackgroundImage0: Image = self.imageCache.getWithKey(self.BackgroundResourceArray[0])
        self.BackgroundImageArray = [BackgroundImage0]
        hashTable.put(self.animationInterfaceFactoryInterfaceFactory.BACKGROUND_IMAGE_ARRAY_NAME, self.BackgroundImageArray)
        self.BackgroundRectangle = Rectangle(pointFactory.ZERO_ZERO, self.BackgroundImageArray[0].getWidth(), self.BackgroundImageArray[0].getHeight())
        self.BulletResourceArray = [self.gdResources.LASER]
        BulletImage0: Image = self.imageCache.getWithKey(self.BulletResourceArray[0])
        self.BulletImageArray = [BulletImage0]
        hashTable.put(self.animationInterfaceFactoryInterfaceFactory.BULLET_IMAGE_ARRAY_NAME, self.BulletImageArray)
        self.BulletRectangle = Rectangle(pointFactory.ZERO_ZERO, self.BulletImageArray[0].getWidth(), self.BulletImageArray[0].getHeight())
        self.LeftResourceArray = [self.gdResources.LEFT]
        LeftImage0: Image = self.imageCache.getWithKey(self.LeftResourceArray[0])
        self.LeftImageArray = [LeftImage0]
        hashTable.put(self.animationInterfaceFactoryInterfaceFactory.LEFT_IMAGE_ARRAY_NAME, self.LeftImageArray)
        self.LeftRectangle = Rectangle(pointFactory.ZERO_ZERO, self.LeftImageArray[0].getWidth(), self.LeftImageArray[0].getHeight())
        self.RightResourceArray = [self.gdResources.RIGHT]
        RightImage0: Image = self.imageCache.getWithKey(self.RightResourceArray[0])
        self.RightImageArray = [RightImage0]
        hashTable.put(self.animationInterfaceFactoryInterfaceFactory.RIGHT_IMAGE_ARRAY_NAME, self.RightImageArray)
        self.RightRectangle = Rectangle(pointFactory.ZERO_ZERO, self.RightImageArray[0].getWidth(), self.RightImageArray[0].getHeight())
        self.FireResourceArray = [self.gdResources.FIRE]
        FireImage0: Image = self.imageCache.getWithKey(self.FireResourceArray[0])
        self.FireImageArray = [FireImage0]
        hashTable.put(self.animationInterfaceFactoryInterfaceFactory.FIRE_IMAGE_ARRAY_NAME, self.FireImageArray)
        self.FireRectangle = Rectangle(pointFactory.ZERO_ZERO, self.FireImageArray[0].getWidth(), self.FireImageArray[0].getHeight())
        self.ScoreTEXTRectangle = Rectangle(pointFactory.ZERO_ZERO, 0, 0)
        self.ScoreNUMRectangle = Rectangle(pointFactory.ZERO_ZERO, 0, 0)
        self.UFOResourceArray = [self.gdResources.SPACESTATION_002]
        UFOImage0: Image = self.imageCache.getWithKey(self.UFOResourceArray[0])
        self.UFOImageArray = [UFOImage0]
        hashTable.put(self.animationInterfaceFactoryInterfaceFactory.UFO_IMAGE_ARRAY_NAME, self.UFOImageArray)
        self.UFORectangle = Rectangle(pointFactory.ZERO_ZERO, self.UFOImageArray[0].getWidth(), self.UFOImageArray[0].getHeight())
        self.BombResourceArray = [self.gdResources.BOMB]
        BombImage0: Image = self.imageCache.getWithKey(self.BombResourceArray[0])
        self.BombImageArray = [BombImage0]
        hashTable.put(self.animationInterfaceFactoryInterfaceFactory.BOMB_IMAGE_ARRAY_NAME, self.BombImageArray)
        self.BombRectangle = Rectangle(pointFactory.ZERO_ZERO, self.BombImageArray[0].getWidth(), self.BombImageArray[0].getHeight())
        self.CountRectangle = Rectangle(pointFactory.ZERO_ZERO, 0, 0)
        self.BombTextNUMRectangle = Rectangle(pointFactory.ZERO_ZERO, 0, 0)
        self.BaseResourceArray = [self.gdResources.BASE]
        BaseImage0: Image = self.imageCache.getWithKey(self.BaseResourceArray[0])
        self.BaseImageArray = [BaseImage0]
        hashTable.put(self.animationInterfaceFactoryInterfaceFactory.BASE_IMAGE_ARRAY_NAME, self.BaseImageArray)
        self.BaseRectangle = Rectangle(pointFactory.ZERO_ZERO, self.BaseImageArray[0].getWidth(), self.BaseImageArray[0].getHeight())
        self.EnemyImageArrayList.add(self.Invader1ImageArray)
        self.EnemyImageArrayList.add(self.Invader2ImageArray)
        self.EnemyImageArrayList.add(self.Invader3ImageArray)
    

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
# from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
# from org.allbinary.game.canvas.GD0SpecialAnimationResources import GD0SpecialAnimationResources
# from org.allbinary.game.gd.resource.GDResources import GDResources
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.image.ImageCache import ImageCache
# from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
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


def _GD0SpecialAnimationImageResources_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD0SpecialAnimationImageResources, "instance", _GD0SpecialAnimationImageResources_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>#objectsGroupsAsString=,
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
class GD1SpecialAnimationImageResources(SpecialAnimation):
    instance: object = None
    def _java_defaults(self):
        vars(self).setdefault("imageCopyUtil", None)
        vars(self).setdefault("imageScaleUtil", None)
        vars(self).setdefault("imageCache", None)
        vars(self).setdefault("gdResources", None)
        vars(self).setdefault("platformAssetManager", None)
        vars(self).setdefault("animationInterfaceFactoryInterfaceFactory", None)
        vars(self).setdefault("BackgroundRectangle", None)
        vars(self).setdefault("BackgroundImageArray", None)
        vars(self).setdefault("BackgroundResourceArray", None)
        vars(self).setdefault("TitleRectangle", None)
        vars(self).setdefault("Instruction1Rectangle", None)
        vars(self).setdefault("Instruction2Rectangle", None)
        vars(self).setdefault("Instruction1bRectangle", None)

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.canvas.GD1SpecialAnimationResources import GD1SpecialAnimationResources
        from org.allbinary.game.gd.resource.GDResources import GDResources
        from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
        from org.allbinary.logic.system.PlatformAssetManager import PlatformAssetManager
        from org.allbinary.media.image.ImageCopyUtil import ImageCopyUtil
        from org.allbinary.media.image.ImageScaleUtil import ImageScaleUtil
        self.imageCopyUtil: ImageCopyUtil = ImageCopyUtil.getInstance()
        self.imageScaleUtil: ImageScaleUtil = ImageScaleUtil.getInstance()
        self.imageCache: ImageCache = ImageCacheFactory.getInstance()
        self.gdResources: GDResources = GDResources.getInstance()
        self.platformAssetManager: PlatformAssetManager = PlatformAssetManager.getInstance()
        self.animationInterfaceFactoryInterfaceFactory: GD1SpecialAnimationResources = GD1SpecialAnimationResources.getInstance()
        if "BackgroundRectangle" not in vars(self): self.BackgroundRectangle: Rectangle = None
        if "BackgroundImageArray" not in vars(self): self.BackgroundImageArray: list[Image] = None
        if "BackgroundResourceArray" not in vars(self): self.BackgroundResourceArray: list[str] = None
        if "TitleRectangle" not in vars(self): self.TitleRectangle: Rectangle = None
        if "Instruction1Rectangle" not in vars(self): self.Instruction1Rectangle: Rectangle = None
        if "Instruction2Rectangle" not in vars(self): self.Instruction2Rectangle: Rectangle = None
        if "Instruction1bRectangle" not in vars(self): self.Instruction1bRectangle: Rectangle = None
    

    # throws Exception
    @staticmethod
    def getInstanceOrCreate() -&gt; GD1SpecialAnimationImageResources:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD1SpecialAnimationImageResources.instance is NullUtil.getInstance().NULL_OBJECT:
            GD1SpecialAnimationImageResources.instance = GD1SpecialAnimationImageResources()
        return GD1SpecialAnimationImageResources.instance
    

    @staticmethod
    def getInstance() -&gt; GD1SpecialAnimationImageResources:
        return GD1SpecialAnimationImageResources.instance
    

    def BackgroundWidth(self, index: int) -&gt; int:
        return self.BackgroundImageArray[index].getWidth()
    

    def BackgroundHeight(self, index: int) -&gt; int:
        return self.BackgroundImageArray[index].getHeight()
    

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        from javax.microedition.lcdui.Image import Image
        from org.allbinary.animation.AnimationBehavior import AnimationBehavior
        from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.allbinary.graphics.Rectangle import Rectangle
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
        self.BackgroundResourceArray = [self.gdResources.BG_2]
        BackgroundImage0: Image = self.imageCache.getWithKey(self.BackgroundResourceArray[0])
        self.BackgroundImageArray = [BackgroundImage0]
        hashTable.put(self.animationInterfaceFactoryInterfaceFactory.BACKGROUND_IMAGE_ARRAY_NAME, self.BackgroundImageArray)
        self.BackgroundRectangle = Rectangle(pointFactory.ZERO_ZERO, self.BackgroundImageArray[0].getWidth(), self.BackgroundImageArray[0].getHeight())
        self.TitleRectangle = Rectangle(pointFactory.ZERO_ZERO, 0, 0)
        self.Instruction1Rectangle = Rectangle(pointFactory.ZERO_ZERO, 0, 0)
        self.Instruction2Rectangle = Rectangle(pointFactory.ZERO_ZERO, 0, 0)
        self.Instruction1bRectangle = Rectangle(pointFactory.ZERO_ZERO, 0, 0)
    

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
# from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
# from org.allbinary.game.canvas.GD1SpecialAnimationResources import GD1SpecialAnimationResources
# from org.allbinary.game.gd.resource.GDResources import GDResources
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.image.ImageCache import ImageCache
# from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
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


def _GD1SpecialAnimationImageResources_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD1SpecialAnimationImageResources, "instance", _GD1SpecialAnimationImageResources_instance)

</xsl:text>
</xsl:template>
</xsl:stylesheet>
