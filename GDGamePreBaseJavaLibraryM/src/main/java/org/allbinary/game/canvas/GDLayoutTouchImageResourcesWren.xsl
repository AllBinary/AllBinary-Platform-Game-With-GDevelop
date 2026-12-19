<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>/*
 *instancesAsString=,:</xsl:text><xsl:value-of select="$name0"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name1"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name2"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name3"/><xsl:text>,:</xsl:text><xsl:value-of select="$name4"/><xsl:text>,:</xsl:text><xsl:value-of select="$name5"/><xsl:text>,:</xsl:text><xsl:value-of select="$name6"/><xsl:text>,:</xsl:text><xsl:value-of select="$name7"/><xsl:text>,Below:</xsl:text><xsl:value-of select="$name8"/><xsl:text>,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/animation/special/SpecialAnimation" for SpecialAnimation

//Layout name=Phase1
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources is SpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = NullUtil.getInstance().NULL_OBJECT
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  imageCopyUtil { _imageCopyUtil }
  imageCopyUtil=(value) { _imageCopyUtil = value }
  imageScaleUtil { _imageScaleUtil }
  imageScaleUtil=(value) { _imageScaleUtil = value }
  imageCache { _imageCache }
  imageCache=(value) { _imageCache = value }
  gdResources { _gdResources }
  gdResources=(value) { _gdResources = value }
  animationInterfaceFactoryInterfaceFactory { _animationInterfaceFactoryInterfaceFactory }
  animationInterfaceFactoryInterfaceFactory=(value) { _animationInterfaceFactoryInterfaceFactory = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources() {
    _imageCopyUtil = null
    _imageScaleUtil = null
    _imageCache = null
    _gdResources = null
    _animationInterfaceFactoryInterfaceFactory = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources() {
        _imageCopyUtil = ImageCopyUtil.getInstance()
        _imageScaleUtil = ImageScaleUtil.getInstance()
        _imageCache = ImageCacheFactory.getInstance()
        _gdResources = GDResources.getInstance()
        _animationInterfaceFactoryInterfaceFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance()
  }
    

    static getInstanceOrCreate() {
        if ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.new()
        }
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.instance
    }
    

    static getInstance() {
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.instance
    }
    
    construct new() {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources()
        super(AnimationBehavior.getInstance())
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources()
        this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR)
        var pointFactory = PointFactory.getInstance()
        var hashTable = _imageCache.getHashtableP()
        var scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
        var scaleLayout = 1
        var scaleTouchButtons = 1.0
        var size = 0
    }
    

    validateSprites(name, resourceArray, imageArray) {
        var commonSeps = CommonSeps.getInstance()
        var size = imageArray.count
        var image = null
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index &lt; size))) break
            image = imageArray[index]
            if (((image.getWidth() &gt; image.getHeight()) &amp;&amp; ((image.getWidth() % image.getHeight()) != 0))) {
                this.logUtil.put(JR.objectString(StringMaker.new().appendint(index).append(name).appendint(JR.i32(image.getWidth())).append(commonSeps.COLON).appendint(JR.i32(image.getHeight()))), this, this.commonStrings.PROCESS, JR.exception("Exception", ""))
            }
            }
        }
    }
}

import "../../../../org/allbinary/animation/AnimationBehavior" for AnimationBehavior
import "../../../../org/allbinary/game/gd/resource/GDResources" for GDResources
import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/image/ImageCacheFactory" for ImageCacheFactory
import "../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/media/image/ImageCopyUtil" for ImageCopyUtil
import "../../../../org/allbinary/media/image/ImageScaleUtil" for ImageScaleUtil
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>/*
 *instancesAsString=,:</xsl:text><xsl:value-of select="$name9"/><xsl:text>,:</xsl:text><xsl:value-of select="$name0"/><xsl:text>,:</xsl:text><xsl:value-of select="$name10"/><xsl:text>,:</xsl:text><xsl:value-of select="$name11"/><xsl:text>,:</xsl:text><xsl:value-of select="$name8"/><xsl:text>,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/animation/special/SpecialAnimation" for SpecialAnimation

//Layout name=</xsl:text><xsl:value-of select="$name9"/><xsl:text>
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources is SpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = NullUtil.getInstance().NULL_OBJECT
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  imageCopyUtil { _imageCopyUtil }
  imageCopyUtil=(value) { _imageCopyUtil = value }
  imageScaleUtil { _imageScaleUtil }
  imageScaleUtil=(value) { _imageScaleUtil = value }
  imageCache { _imageCache }
  imageCache=(value) { _imageCache = value }
  gdResources { _gdResources }
  gdResources=(value) { _gdResources = value }
  animationInterfaceFactoryInterfaceFactory { _animationInterfaceFactoryInterfaceFactory }
  animationInterfaceFactoryInterfaceFactory=(value) { _animationInterfaceFactoryInterfaceFactory = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources() {
    _imageCopyUtil = null
    _imageScaleUtil = null
    _imageCache = null
    _gdResources = null
    _animationInterfaceFactoryInterfaceFactory = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources() {
        _imageCopyUtil = ImageCopyUtil.getInstance()
        _imageScaleUtil = ImageScaleUtil.getInstance()
        _imageCache = ImageCacheFactory.getInstance()
        _gdResources = GDResources.getInstance()
        _animationInterfaceFactoryInterfaceFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance()
  }
    

    static getInstanceOrCreate() {
        if ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.new()
        }
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.instance
    }
    

    static getInstance() {
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.instance
    }
    
    construct new() {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources()
        super(AnimationBehavior.getInstance())
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources()
        this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR)
        var pointFactory = PointFactory.getInstance()
        var hashTable = _imageCache.getHashtableP()
        var scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
        var scaleLayout = 1
        var scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
        var size = 0
    }
    

    validateSprites(name, resourceArray, imageArray) {
        var commonSeps = CommonSeps.getInstance()
        var size = imageArray.count
        var image = null
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index &lt; size))) break
            image = imageArray[index]
            if (((image.getWidth() &gt; image.getHeight()) &amp;&amp; ((image.getWidth() % image.getHeight()) != 0))) {
                this.logUtil.put(JR.objectString(StringMaker.new().appendint(index).append(name).appendint(JR.i32(image.getWidth())).append(commonSeps.COLON).appendint(JR.i32(image.getHeight()))), this, this.commonStrings.PROCESS, JR.exception("Exception", ""))
            }
            }
        }
    }
}

import "../../../../org/allbinary/animation/AnimationBehavior" for AnimationBehavior
import "../../../../org/allbinary/game/gd/resource/GDResources" for GDResources
import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/image/ImageCacheFactory" for ImageCacheFactory
import "../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/media/image/ImageCopyUtil" for ImageCopyUtil
import "../../../../org/allbinary/media/image/ImageScaleUtil" for ImageScaleUtil
import "../../../../org/allbinary/game/layout/GDConfig" for GDConfig
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil

</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objects[4]/name"/>
<xsl:variable name="name1" select="$scene/objects[7]/name"/>
<xsl:variable name="name2" select="$scene/objects[8]/name"/>
<xsl:variable name="name3" select="$scene/objects[9]/name"/>
<xsl:variable name="name4" select="$scene/objects[14]/name"/>
<xsl:variable name="name5" select="$scene/objects[11]/name"/>
<xsl:variable name="name6" select="$scene/objects[10]/name"/>
<xsl:variable name="name7" select="$scene/objects[15]/name"/>
<xsl:variable name="name8" select="$scene/objects[5]/name"/>
<xsl:variable name="name9" select="$scene/objects[2]/name"/>
<xsl:variable name="name10" select="$scene/objects[1]/name"/>
<xsl:variable name="name11" select="$scene/objects[3]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
