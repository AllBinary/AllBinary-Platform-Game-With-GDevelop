<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>/*
 *instancesAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/animation/special/SpecialAnimation" for SpecialAnimation

//Game name=Mini Space invaders
class GDGlobalSpecialAnimationImageResources is SpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GDGlobalSpecialAnimationImageResources" }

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
  platformAssetManager { _platformAssetManager }
  platformAssetManager=(value) { _platformAssetManager = value }

  initZeroes_GDGlobalSpecialAnimationImageResources() {
    _imageCopyUtil = null
    _imageScaleUtil = null
    _imageCache = null
    _gdResources = null
    _animationInterfaceFactoryInterfaceFactory = null
    _platformAssetManager = null
  }
  initFields_GDGlobalSpecialAnimationImageResources() {
        _imageCopyUtil = ImageCopyUtil.getInstance()
        _imageScaleUtil = ImageScaleUtil.getInstance()
        _imageCache = ImageCacheFactory.getInstance()
        _gdResources = GDResources.getInstance()
        _animationInterfaceFactoryInterfaceFactory = GDGlobalSpecialAnimationResources.getInstance()
        _platformAssetManager = PlatformAssetManager.getInstance()
  }
    

    static getInstanceOrCreate() {
        if ((GDGlobalSpecialAnimationImageResources.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GDGlobalSpecialAnimationImageResources.instance = GDGlobalSpecialAnimationImageResources.new()
        }
        return GDGlobalSpecialAnimationImageResources.instance
    }
    

    static getInstance() {
        return GDGlobalSpecialAnimationImageResources.instance
    }
    
    construct new() {
    initZeroes_GDGlobalSpecialAnimationImageResources()
        super(AnimationBehavior.getInstance())
        initFields_GDGlobalSpecialAnimationImageResources()
        this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR)
        var pointFactory = PointFactory.getInstance()
        var hashTable = _imageCache.getHashtableP()
        var scale = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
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
import "../../../../org/allbinary/game/canvas/GDGlobalSpecialAnimationResources" for GDGlobalSpecialAnimationResources
import "../../../../org/allbinary/game/gd/resource/GDResources" for GDResources
import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/image/ImageCacheFactory" for ImageCacheFactory
import "../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/logic/system/PlatformAssetManager" for PlatformAssetManager
import "../../../../org/allbinary/media/image/ImageCopyUtil" for ImageCopyUtil
import "../../../../org/allbinary/media/image/ImageScaleUtil" for ImageScaleUtil
import "../../../../org/allbinary/game/layout/GDConfig" for GDConfig
import "../../../../org/allbinary/logic/NullUtil" for NullUtil

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
