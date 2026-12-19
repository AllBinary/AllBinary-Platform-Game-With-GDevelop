<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>/*
 *objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/animation/special/SpecialAnimation" for SpecialAnimation

//Layout name=Phase1
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources is SpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources" }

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
  platformAssetManager { _platformAssetManager }
  platformAssetManager=(value) { _platformAssetManager = value }
  animationInterfaceFactoryInterfaceFactory { _animationInterfaceFactoryInterfaceFactory }
  animationInterfaceFactoryInterfaceFactory=(value) { _animationInterfaceFactoryInterfaceFactory = value }
  </xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList { _</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList }
  </xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList=(value) { _</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray = value }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle=(value) { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle = value }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray=(value) { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray = value }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray=(value) { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray = value }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>Rectangle { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>Rectangle }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>Rectangle=(value) { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>Rectangle = value }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray=(value) { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray = value }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray=(value) { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray = value }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>Rectangle { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>Rectangle }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>Rectangle=(value) { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>Rectangle = value }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray=(value) { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray = value }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray=(value) { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray = value }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle=(value) { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle = value }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray=(value) { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray = value }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray=(value) { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray = value }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle=(value) { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle = value }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle=(value) { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle = value }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>Rectangle { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>Rectangle }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>Rectangle=(value) { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>Rectangle = value }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray=(value) { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray = value }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray=(value) { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray = value }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>Rectangle { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>Rectangle }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>Rectangle=(value) { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>Rectangle = value }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray=(value) { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray = value }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>ResourceArray { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>ResourceArray }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>ResourceArray=(value) { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>ResourceArray = value }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle=(value) { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle = value }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle=(value) { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle = value }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>Rectangle { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>Rectangle }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>Rectangle=(value) { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>Rectangle = value }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray=(value) { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray = value }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>ResourceArray { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>ResourceArray }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>ResourceArray=(value) { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>ResourceArray = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources() {
    _imageCopyUtil = null
    _imageScaleUtil = null
    _imageCache = null
    _gdResources = null
    _platformAssetManager = null
    _animationInterfaceFactoryInterfaceFactory = null
    _</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray = null
    _</xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle = null
    _</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray = null
    _</xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray = null
    _</xsl:text><xsl:value-of select="$name7"/><xsl:text>Rectangle = null
    _</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray = null
    _</xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray = null
    _</xsl:text><xsl:value-of select="$name8"/><xsl:text>Rectangle = null
    _</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray = null
    _</xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray = null
    _</xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle = null
    _</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray = null
    _</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray = null
    _</xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle = null
    _</xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle = null
    _</xsl:text><xsl:value-of select="$name12"/><xsl:text>Rectangle = null
    _</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray = null
    _</xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray = null
    _</xsl:text><xsl:value-of select="$name13"/><xsl:text>Rectangle = null
    _</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray = null
    _</xsl:text><xsl:value-of select="$name13"/><xsl:text>ResourceArray = null
    _</xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle = null
    _</xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle = null
    _</xsl:text><xsl:value-of select="$name16"/><xsl:text>Rectangle = null
    _</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray = null
    _</xsl:text><xsl:value-of select="$name16"/><xsl:text>ResourceArray = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources() {
        _imageCopyUtil = ImageCopyUtil.getInstance()
        _imageScaleUtil = ImageScaleUtil.getInstance()
        _imageCache = ImageCacheFactory.getInstance()
        _gdResources = GDResources.getInstance()
        _platformAssetManager = PlatformAssetManager.getInstance()
        _animationInterfaceFactoryInterfaceFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance()
        _</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList = BasicArrayListD.new()
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
  }
    

    static getInstanceOrCreate() {
        if ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.new()
        }
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance
    }
    

    static getInstance() {
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance
    }
    

    getEnemyWidth(createIndex) {
        return JR.i32(((_</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList.get(createIndex))[0].getWidth()))
    }
    

    getEnemyHeight(createIndex) {
        return JR.i32(((_</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList.get(createIndex))[0].getHeight()))
    }
    

    </xsl:text><xsl:value-of select="$name1"/><xsl:text>Width(index) {
        return _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray[index].getWidth()
    }
    

    </xsl:text><xsl:value-of select="$name1"/><xsl:text>Height(index) {
        return _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray[index].getHeight()
    }
    

    </xsl:text><xsl:value-of select="$name2"/><xsl:text>Width(index) {
        return _</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray[index].getWidth()
    }
    

    </xsl:text><xsl:value-of select="$name2"/><xsl:text>Height(index) {
        return _</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray[index].getHeight()
    }
    

    </xsl:text><xsl:value-of select="$name3"/><xsl:text>Width(index) {
        return _</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray[index].getWidth()
    }
    

    </xsl:text><xsl:value-of select="$name3"/><xsl:text>Height(index) {
        return _</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray[index].getHeight()
    }
    

    </xsl:text><xsl:value-of select="$name4"/><xsl:text>Width(index) {
        return _</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray[index].getWidth()
    }
    

    </xsl:text><xsl:value-of select="$name4"/><xsl:text>Height(index) {
        return _</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray[index].getHeight()
    }
    

    </xsl:text><xsl:value-of select="$name5"/><xsl:text>Width(index) {
        return _</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray[index].getWidth()
    }
    

    </xsl:text><xsl:value-of select="$name5"/><xsl:text>Height(index) {
        return _</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray[index].getHeight()
    }
    

    </xsl:text><xsl:value-of select="$name6"/><xsl:text>Width(index) {
        return _</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray[index].getWidth()
    }
    

    </xsl:text><xsl:value-of select="$name6"/><xsl:text>Height(index) {
        return _</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray[index].getHeight()
    }
    

    </xsl:text><xsl:value-of select="$name7"/><xsl:text>Width(index) {
        return _</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray[index].getWidth()
    }
    

    </xsl:text><xsl:value-of select="$name7"/><xsl:text>Height(index) {
        return _</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray[index].getHeight()
    }
    

    </xsl:text><xsl:value-of select="$name8"/><xsl:text>Width(index) {
        return _</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray[index].getWidth()
    }
    

    </xsl:text><xsl:value-of select="$name8"/><xsl:text>Height(index) {
        return _</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray[index].getHeight()
    }
    

    </xsl:text><xsl:value-of select="$name9"/><xsl:text>Width(index) {
        return _</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray[index].getWidth()
    }
    

    </xsl:text><xsl:value-of select="$name9"/><xsl:text>Height(index) {
        return _</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray[index].getHeight()
    }
    

    </xsl:text><xsl:value-of select="$name12"/><xsl:text>Width(index) {
        return _</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray[index].getWidth()
    }
    

    </xsl:text><xsl:value-of select="$name12"/><xsl:text>Height(index) {
        return _</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray[index].getHeight()
    }
    

    </xsl:text><xsl:value-of select="$name13"/><xsl:text>Width(index) {
        return _</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray[index].getWidth()
    }
    

    </xsl:text><xsl:value-of select="$name13"/><xsl:text>Height(index) {
        return _</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray[index].getHeight()
    }
    

    </xsl:text><xsl:value-of select="$name16"/><xsl:text>Width(index) {
        return _</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray[index].getWidth()
    }
    

    </xsl:text><xsl:value-of select="$name16"/><xsl:text>Height(index) {
        return _</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray[index].getHeight()
    }
    
    construct new() {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources()
        super(AnimationBehavior.getInstance())
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources()
        this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR)
        var pointFactory = PointFactory.getInstance()
        var hashTable = _imageCache.getHashtableP()
        var scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
        var scaleLayout = 1
        var scaleTouchButtons = 1.0
        var size = 0
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray = [_gdResources.A18_25_SPACE_SHIPS_05]
        var </xsl:text><xsl:value-of select="$name1"/><xsl:text>Image0 = _imageCache.getWithKey(_</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray[0])
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray = [</xsl:text><xsl:value-of select="$name1"/><xsl:text>Image0]
        hashTable.put(_animationInterfaceFactoryInterfaceFactory.INVADER1_IMAGE_ARRAY_NAME, _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray)
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray[0].getWidth(), _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray[0].getHeight())
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray = [_gdResources.A18_25_SPACE_SHIPS_29]
        var </xsl:text><xsl:value-of select="$name2"/><xsl:text>Image0 = _imageCache.getWithKey(_</xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray[0])
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray = [</xsl:text><xsl:value-of select="$name2"/><xsl:text>Image0]
        hashTable.put(_animationInterfaceFactoryInterfaceFactory.INVADER2_IMAGE_ARRAY_NAME, _</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray)
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, _</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray[0].getWidth(), _</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray[0].getHeight())
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray = [_gdResources.A18_25_SPACE_SHIPS_44]
        var </xsl:text><xsl:value-of select="$name3"/><xsl:text>Image0 = _imageCache.getWithKey(_</xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray[0])
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray = [</xsl:text><xsl:value-of select="$name3"/><xsl:text>Image0]
        hashTable.put(_animationInterfaceFactoryInterfaceFactory.INVADER3_IMAGE_ARRAY_NAME, _</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray)
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, _</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray[0].getWidth(), _</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray[0].getHeight())
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray = [_gdResources.PLAYER_18_25_SPACE_SHIPS_46]
        var </xsl:text><xsl:value-of select="$name4"/><xsl:text>Image0 = _imageCache.getWithKey(_</xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray[0])
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray = [</xsl:text><xsl:value-of select="$name4"/><xsl:text>Image0]
        hashTable.put(_animationInterfaceFactoryInterfaceFactory.SHIP_IMAGE_ARRAY_NAME, _</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray)
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, _</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray[0].getWidth(), _</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray[0].getHeight())
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray = [_gdResources.BG_2]
        var </xsl:text><xsl:value-of select="$name5"/><xsl:text>Image0 = _imageCache.getWithKey(_</xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray[0])
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray = [</xsl:text><xsl:value-of select="$name5"/><xsl:text>Image0]
        hashTable.put(_animationInterfaceFactoryInterfaceFactory.BACKGROUND_IMAGE_ARRAY_NAME, _</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray)
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, _</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray[0].getWidth(), _</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray[0].getHeight())
        _</xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray = [_gdResources.LASER]
        var </xsl:text><xsl:value-of select="$name6"/><xsl:text>Image0 = _imageCache.getWithKey(_</xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray[0])
        _</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray = [</xsl:text><xsl:value-of select="$name6"/><xsl:text>Image0]
        hashTable.put(_animationInterfaceFactoryInterfaceFactory.BULLET_IMAGE_ARRAY_NAME, _</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray)
        _</xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, _</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray[0].getWidth(), _</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray[0].getHeight())
        _</xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray = [_gdResources.LEFT]
        var </xsl:text><xsl:value-of select="$name7"/><xsl:text>Image0 = _imageCache.getWithKey(_</xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray[0])
        _</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray = [</xsl:text><xsl:value-of select="$name7"/><xsl:text>Image0]
        hashTable.put(_animationInterfaceFactoryInterfaceFactory.LEFT_IMAGE_ARRAY_NAME, _</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray)
        _</xsl:text><xsl:value-of select="$name7"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, _</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray[0].getWidth(), _</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray[0].getHeight())
        _</xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray = [_gdResources.RIGHT]
        var </xsl:text><xsl:value-of select="$name8"/><xsl:text>Image0 = _imageCache.getWithKey(_</xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray[0])
        _</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray = [</xsl:text><xsl:value-of select="$name8"/><xsl:text>Image0]
        hashTable.put(_animationInterfaceFactoryInterfaceFactory.RIGHT_IMAGE_ARRAY_NAME, _</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray)
        _</xsl:text><xsl:value-of select="$name8"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, _</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray[0].getWidth(), _</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray[0].getHeight())
        _</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray = [_gdResources.FIRE]
        var </xsl:text><xsl:value-of select="$name9"/><xsl:text>Image0 = _imageCache.getWithKey(_</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray[0])
        _</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray = [</xsl:text><xsl:value-of select="$name9"/><xsl:text>Image0]
        hashTable.put(_animationInterfaceFactoryInterfaceFactory.FIRE_IMAGE_ARRAY_NAME, _</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray)
        _</xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, _</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray[0].getWidth(), _</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray[0].getHeight())
        _</xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, 0, 0)
        _</xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, 0, 0)
        _</xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray = [_gdResources.SPACESTATION_002]
        var </xsl:text><xsl:value-of select="$name12"/><xsl:text>Image0 = _imageCache.getWithKey(_</xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray[0])
        _</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray = [</xsl:text><xsl:value-of select="$name12"/><xsl:text>Image0]
        hashTable.put(_animationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="$name12"/><xsl:text>_IMAGE_ARRAY_NAME, _</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray)
        _</xsl:text><xsl:value-of select="$name12"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, _</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray[0].getWidth(), _</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray[0].getHeight())
        _</xsl:text><xsl:value-of select="$name13"/><xsl:text>ResourceArray = [_gdResources.BOMB]
        var </xsl:text><xsl:value-of select="$name13"/><xsl:text>Image0 = _imageCache.getWithKey(_</xsl:text><xsl:value-of select="$name13"/><xsl:text>ResourceArray[0])
        _</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray = [</xsl:text><xsl:value-of select="$name13"/><xsl:text>Image0]
        hashTable.put(_animationInterfaceFactoryInterfaceFactory.BOMB_IMAGE_ARRAY_NAME, _</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray)
        _</xsl:text><xsl:value-of select="$name13"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, _</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray[0].getWidth(), _</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray[0].getHeight())
        _</xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, 0, 0)
        _</xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, 0, 0)
        _</xsl:text><xsl:value-of select="$name16"/><xsl:text>ResourceArray = [_gdResources.BASE]
        var </xsl:text><xsl:value-of select="$name16"/><xsl:text>Image0 = _imageCache.getWithKey(_</xsl:text><xsl:value-of select="$name16"/><xsl:text>ResourceArray[0])
        _</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray = [</xsl:text><xsl:value-of select="$name16"/><xsl:text>Image0]
        hashTable.put(_animationInterfaceFactoryInterfaceFactory.BASE_IMAGE_ARRAY_NAME, _</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray)
        _</xsl:text><xsl:value-of select="$name16"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, _</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray[0].getWidth(), _</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray[0].getHeight())
        _</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList.add(_</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray)
        _</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList.add(_</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray)
        _</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList.add(_</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray)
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
import "../../../../org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil
import "../../../../org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
import "../../../../org/allbinary/game/gd/resource/GDResources" for GDResources
import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/graphics/Rectangle" for Rectangle
import "../../../../org/allbinary/image/ImageCacheFactory" for ImageCacheFactory
import "../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/logic/system/PlatformAssetManager" for PlatformAssetManager
import "../../../../org/allbinary/media/image/ImageCopyUtil" for ImageCopyUtil
import "../../../../org/allbinary/media/image/ImageScaleUtil" for ImageScaleUtil
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../org/allbinary/logic/NullUtil" for NullUtil

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/animation/special/SpecialAnimation" for SpecialAnimation

//Layout name=</xsl:text><xsl:value-of select="$name2"/><xsl:text>
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources is SpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources" }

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
  platformAssetManager { _platformAssetManager }
  platformAssetManager=(value) { _platformAssetManager = value }
  animationInterfaceFactoryInterfaceFactory { _animationInterfaceFactoryInterfaceFactory }
  animationInterfaceFactoryInterfaceFactory=(value) { _animationInterfaceFactoryInterfaceFactory = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources() {
    _imageCopyUtil = null
    _imageScaleUtil = null
    _imageCache = null
    _gdResources = null
    _platformAssetManager = null
    _animationInterfaceFactoryInterfaceFactory = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources() {
        _imageCopyUtil = ImageCopyUtil.getInstance()
        _imageScaleUtil = ImageScaleUtil.getInstance()
        _imageCache = ImageCacheFactory.getInstance()
        _gdResources = GDResources.getInstance()
        _platformAssetManager = PlatformAssetManager.getInstance()
        _animationInterfaceFactoryInterfaceFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance()
        
        
        
        
        
        
        
  }
    

    static getInstanceOrCreate() {
        if ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.new()
        }
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance
    }
    

    static getInstance() {
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance
    }
    

    </xsl:text><xsl:value-of select="$name1"/><xsl:text>Width(index) {
        return _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray[index].getWidth()
    }
    

    </xsl:text><xsl:value-of select="$name1"/><xsl:text>Height(index) {
        return _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray[index].getHeight()
    }
    
    construct new() {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources()
        super(AnimationBehavior.getInstance())
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources()
        this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR)
        var pointFactory = PointFactory.getInstance()
        var hashTable = _imageCache.getHashtableP()
        var scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
        var scaleLayout = 1
        var scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
        var size = 0
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray = [_gdResources.BG_2]
        var </xsl:text><xsl:value-of select="$name1"/><xsl:text>Image0 = _imageCache.getWithKey(_</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray[0])
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray = [</xsl:text><xsl:value-of select="$name1"/><xsl:text>Image0]
        hashTable.put(_animationInterfaceFactoryInterfaceFactory.BACKGROUND_IMAGE_ARRAY_NAME, _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray)
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray[0].getWidth(), _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray[0].getHeight())
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, 0, 0)
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, 0, 0)
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, 0, 0)
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle = Rectangle.new(pointFactory.ZERO_ZERO, 0, 0)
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
import "../../../../org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil
import "../../../../org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
import "../../../../org/allbinary/game/gd/resource/GDResources" for GDResources
import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/graphics/Rectangle" for Rectangle
import "../../../../org/allbinary/image/ImageCacheFactory" for ImageCacheFactory
import "../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/logic/system/PlatformAssetManager" for PlatformAssetManager
import "../../../../org/allbinary/media/image/ImageCopyUtil" for ImageCopyUtil
import "../../../../org/allbinary/media/image/ImageScaleUtil" for ImageScaleUtil
import "../../../../org/allbinary/game/layout/GDConfig" for GDConfig
import "../../../../org/allbinary/logic/NullUtil" for NullUtil

</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name1" select="$scene/objects[1]/name"/>
<xsl:variable name="name2" select="$scene/objects[2]/name"/>
<xsl:variable name="name3" select="$scene/objects[3]/name"/>
<xsl:variable name="name4" select="$scene/objects[4]/name"/>
<xsl:variable name="name5" select="$scene/objects[5]/name"/>
<xsl:variable name="name6" select="$scene/objects[6]/name"/>
<xsl:variable name="name7" select="$scene/objects[7]/name"/>
<xsl:variable name="name8" select="$scene/objects[8]/name"/>
<xsl:variable name="name9" select="$scene/objects[9]/name"/>
<xsl:variable name="name10" select="$scene/objects[10]/name"/>
<xsl:variable name="name11" select="$scene/objects[11]/name"/>
<xsl:variable name="name12" select="$scene/objects[12]/name"/>
<xsl:variable name="name13" select="$scene/objects[13]/name"/>
<xsl:variable name="name14" select="$scene/objects[14]/name"/>
<xsl:variable name="name15" select="$scene/objects[15]/name"/>
<xsl:variable name="name16" select="$scene/objects[16]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
