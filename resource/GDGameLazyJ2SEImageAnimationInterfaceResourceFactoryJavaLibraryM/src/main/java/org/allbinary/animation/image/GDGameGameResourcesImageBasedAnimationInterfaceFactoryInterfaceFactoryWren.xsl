<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="scene" select="/game/layouts[position()=number($GD_CURRENT_INDEX)+1]"/>
<xsl:template match="/game">
<xsl:if test="number($GD_CURRENT_INDEX)=0">
<xsl:variable name="o1" select="$scene/objects[1]/name"/>
<xsl:variable name="o2" select="$scene/objects[2]/name"/>
<xsl:variable name="o3" select="$scene/objects[3]/name"/>
<xsl:variable name="o4" select="$scene/objects[4]/name"/>
<xsl:variable name="o5" select="$scene/objects[5]/name"/>
<xsl:variable name="o6" select="$scene/objects[6]/name"/>
<xsl:variable name="o7" select="$scene/objects[7]/name"/>
<xsl:variable name="o8" select="$scene/objects[8]/name"/>
<xsl:variable name="o9" select="$scene/objects[9]/name"/>
<xsl:variable name="o10" select="$scene/objects[10]/name"/>
<xsl:variable name="o11" select="$scene/objects[11]/name"/>
<xsl:variable name="o12" select="$scene/objects[12]/name"/>
<xsl:variable name="o13" select="$scene/objects[13]/name"/>
<xsl:variable name="o14" select="$scene/objects[14]/name"/>
<xsl:variable name="o15" select="$scene/objects[15]/name"/>
<xsl:variable name="o16" select="$scene/objects[16]/name"/>
<xsl:text>/*
 *instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
 */
// Generated Code Do Not Modify
// package org.allbinary.animation.image

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory" for BaseResourceAnimationInterfaceFactoryInterfaceFactory

class GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationI71aceFactory is BaseResourceAnimationInterfaceFactoryInterfaceFactory {
  javaClassName { "org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationI71aceFactory" }

  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }
  specialAnimationResources { _specialAnimationResources }
  specialAnimationResources=(value) { _specialAnimationResources = value }
  scale { _scale }
  scale=(value) { _scale = value }
  halfScale { _halfScale }
  halfScale=(value) { _halfScale = value }
  scaleTouchButtons { _scaleTouchButtons }
  scaleTouchButtons=(value) { _scaleTouchButtons = value }
  animationScale { _animationScale }
  animationScale=(value) { _animationScale = value }
  NaN { _NaN }
  NaN=(value) { _NaN = value }
  angleIncrement { _angleIncrement }
  angleIncrement=(value) { _angleIncrement = value }
  sequenceArray { _sequenceArray }
  sequenceArray=(value) { _sequenceArray = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationI71aceFactory() {
    _stringUtil = null
    _pointFactory = null
    _specialAnimationResources = null
    _scale = 0.0
    _halfScale = 0.0
    _scaleTouchButtons = 0.0
    _animationScale = 0
    _NaN = 0
    _angleIncrement = 0
    _sequenceArray = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationI71aceFactory() {
        _stringUtil = StringUtil.getInstance()
        _pointFactory = PointFactory.getInstance()
        _specialAnimationResources = GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources.getInstance()
        _scale = GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil.getInstance().scale
        _halfScale = ((_scale) / 2)
        _scaleTouchButtons = 1
        _animationScale = 1
        _NaN = 0
        _angleIncrement = 1
        _sequenceArray = [-1]
  }
    
    construct new() {
    initZeroes_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationI71aceFactory()
        super("Game Image Animations", StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable())
        initFields_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationI71aceFactory()
    }
    

    init(level) {
        this.init(ImageCacheFactory.getInstance(), level)
    }
    

    init(imageCache, level) {
        if (this.isInitialized()) {
            return
        }
        var jerror0 = Fiber.new {
            var gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
            this.add</xsl:text><xsl:value-of select="$o1"/><xsl:text>SpriteAnimations(imageCache)
            this.add</xsl:text><xsl:value-of select="$o2"/><xsl:text>SpriteAnimations(imageCache)
            this.add</xsl:text><xsl:value-of select="$o3"/><xsl:text>SpriteAnimations(imageCache)
            this.add</xsl:text><xsl:value-of select="$o4"/><xsl:text>SpriteAnimations(imageCache)
            this.add</xsl:text><xsl:value-of select="$o5"/><xsl:text>SpriteAnimations(imageCache)
            this.add</xsl:text><xsl:value-of select="$o6"/><xsl:text>SpriteAnimations(imageCache)
            this.add</xsl:text><xsl:value-of select="$o7"/><xsl:text>SpriteAnimations(imageCache)
            this.add</xsl:text><xsl:value-of select="$o8"/><xsl:text>SpriteAnimations(imageCache)
            this.add</xsl:text><xsl:value-of select="$o9"/><xsl:text>SpriteAnimations(imageCache)
            this.add</xsl:text><xsl:value-of select="$o10"/><xsl:text>TextObjectAnimations(imageCache)
            this.add</xsl:text><xsl:value-of select="$o11"/><xsl:text>TextObjectAnimations(imageCache)
            this.add</xsl:text><xsl:value-of select="$o12"/><xsl:text>SpriteAnimations(imageCache)
            this.add</xsl:text><xsl:value-of select="$o13"/><xsl:text>SpriteAnimations(imageCache)
            this.add</xsl:text><xsl:value-of select="$o14"/><xsl:text>TextObjectAnimations(imageCache)
            this.add</xsl:text><xsl:value-of select="$o15"/><xsl:text>TextObjectAnimations(imageCache)
            this.add</xsl:text><xsl:value-of select="$o16"/><xsl:text>SpriteAnimations(imageCache)
            GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnima76aceFactory.new(this.getHashtable(), this.getRectangleHashtable(), this.getRectangleArrayOfArraysHashtable()).init(-1)
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        }
        super.init(level)
    }
    

    add</xsl:text><xsl:value-of select="$o1"/><xsl:text>SpriteAnimations(imageCache) {
        var </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray = imageCache.getHashtableP().get(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)
        if ((</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray == null)) {
            Fiber.abort(JR.exception("Exception", "</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))
        } else {
            this.logUtil.putF("</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray found", this, this.commonStrings.INIT)
        }
        var </xsl:text><xsl:value-of select="$o1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = [LazyImageRotationAnimationFactory.new(1, 0, AllBinaryJ2SEImageRotationAnimationFactory.new(</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray[0], </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray[0].getWidth(), </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray[0].getHeight(), _angleIncrement, IndexedAnimationBehaviorFactory.new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[1]/animations[1]/directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[1]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))]
        var </xsl:text><xsl:value-of select="$o1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = List.filled(0, null)
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        var </xsl:text><xsl:value-of select="$o1"/><xsl:text>LayerInfo = Rectangle.new(_pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray[0].getHeight(), </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray[0].getHeight())
        this.addRectangle(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o1"/><xsl:text>LayerInfo)
    }
    

    add</xsl:text><xsl:value-of select="$o2"/><xsl:text>SpriteAnimations(imageCache) {
        var </xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray = imageCache.getHashtableP().get(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)
        if ((</xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray == null)) {
            Fiber.abort(JR.exception("Exception", "</xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))
        } else {
            this.logUtil.putF("</xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray found", this, this.commonStrings.INIT)
        }
        var </xsl:text><xsl:value-of select="$o2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = [LazyImageRotationAnimationFactory.new(1, 1, AllBinaryJ2SEImageRotationAnimationFactory.new(</xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray[0], </xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray[0].getWidth(), </xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray[0].getHeight(), _angleIncrement, IndexedAnimationBehaviorFactory.new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[2]/animations[1]/directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[2]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))]
        var </xsl:text><xsl:value-of select="$o2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = List.filled(0, null)
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        var </xsl:text><xsl:value-of select="$o2"/><xsl:text>LayerInfo = Rectangle.new(_pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray[0].getHeight(), </xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray[0].getHeight())
        this.addRectangle(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o2"/><xsl:text>LayerInfo)
        var rectangleArrayOfArrays = JR.listOf(1, Fn.new { List.filled(360, null) })
        var hackScale = _scale
        var Invader21CollisionMask = Rectangle.new(_pointFactory.createXY(JR.i32(JR.d2i(((0 * hackScale)))), JR.i32(JR.d2i(((0 * hackScale))))), JR.i32(JR.d2i((((JR.i32(48 - 0)) * hackScale)))), JR.i32(JR.d2i((((JR.i32(48 - 0)) * hackScale)))))
        if (true) {
            var index2 = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index2 = JR.i32(index2 + 1)
                }
                jfirst = false
                if (!((index2 &lt; 1))) break
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; 360))) break
                rectangleArrayOfArrays[index2][index] = Invader21CollisionMask
                }
            }
            }
        }
        this.addRectangleArrayOfArrays(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
    }
    

    add</xsl:text><xsl:value-of select="$o3"/><xsl:text>SpriteAnimations(imageCache) {
        var </xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray = imageCache.getHashtableP().get(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)
        if ((</xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray == null)) {
            Fiber.abort(JR.exception("Exception", "</xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))
        } else {
            this.logUtil.putF("</xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray found", this, this.commonStrings.INIT)
        }
        var </xsl:text><xsl:value-of select="$o3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = [LazyImageRotationAnimationFactory.new(1, 2, AllBinaryJ2SEImageRotationAnimationFactory.new(</xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray[0], </xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray[0].getWidth(), </xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray[0].getHeight(), _angleIncrement, IndexedAnimationBehaviorFactory.new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[3]/animations[1]/directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[3]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))]
        var </xsl:text><xsl:value-of select="$o3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = List.filled(0, null)
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        var </xsl:text><xsl:value-of select="$o3"/><xsl:text>LayerInfo = Rectangle.new(_pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray[0].getHeight(), </xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray[0].getHeight())
        this.addRectangle(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o3"/><xsl:text>LayerInfo)
        var rectangleArrayOfArrays = JR.listOf(1, Fn.new { List.filled(360, null) })
        var hackScale = _scale
        var Invader31CollisionMask = Rectangle.new(_pointFactory.createXY(JR.i32(JR.d2i(((0 * hackScale)))), JR.i32(JR.d2i(((0 * hackScale))))), JR.i32(JR.d2i((((JR.i32(48 - 0)) * hackScale)))), JR.i32(JR.d2i((((JR.i32(48 - 0)) * hackScale)))))
        if (true) {
            var index2 = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index2 = JR.i32(index2 + 1)
                }
                jfirst = false
                if (!((index2 &lt; 1))) break
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; 360))) break
                rectangleArrayOfArrays[index2][index] = Invader31CollisionMask
                }
            }
            }
        }
        this.addRectangleArrayOfArrays(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
    }
    

    add</xsl:text><xsl:value-of select="$o4"/><xsl:text>SpriteAnimations(imageCache) {
        var </xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray = imageCache.getHashtableP().get(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o4,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)
        if ((</xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray == null)) {
            Fiber.abort(JR.exception("Exception", "</xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))
        } else {
            this.logUtil.putF("</xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray found", this, this.commonStrings.INIT)
        }
        var </xsl:text><xsl:value-of select="$o4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = [LazyImageRotationAnimationFactory.new(1, 3, AllBinaryJ2SEImageRotationAnimationFactory.new(</xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray[0], </xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray[0].getWidth(), </xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray[0].getHeight(), _angleIncrement, IndexedAnimationBehaviorFactory.new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[4]/animations[1]/directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[4]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))]
        var </xsl:text><xsl:value-of select="$o4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = List.filled(0, null)
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o4,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o4,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        var </xsl:text><xsl:value-of select="$o4"/><xsl:text>LayerInfo = Rectangle.new(_pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray[0].getWidth(), </xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray[0].getHeight())
        this.addRectangle(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o4,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o4"/><xsl:text>LayerInfo)
    }
    

    add</xsl:text><xsl:value-of select="$o5"/><xsl:text>SpriteAnimations(imageCache) {
        var </xsl:text><xsl:value-of select="$o5"/><xsl:text>ImageArray = imageCache.getHashtableP().get(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)
        if ((</xsl:text><xsl:value-of select="$o5"/><xsl:text>ImageArray == null)) {
            Fiber.abort(JR.exception("Exception", "</xsl:text><xsl:value-of select="$o5"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))
        } else {
            this.logUtil.putF("</xsl:text><xsl:value-of select="$o5"/><xsl:text>ImageArray found", this, this.commonStrings.INIT)
        }
        var </xsl:text><xsl:value-of select="$o5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = [GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationI180x53a6bf40imations_1.new(1, 4, AllBinaryJ2SEImageRotationAnimationFactory.new(</xsl:text><xsl:value-of select="$o5"/><xsl:text>ImageArray[0], </xsl:text><xsl:value-of select="$o5"/><xsl:text>ImageArray[0].getWidth(), </xsl:text><xsl:value-of select="$o5"/><xsl:text>ImageArray[0].getHeight(), _angleIncrement, IndexedAnimationBehaviorFactory.new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[5]/animations[1]/directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[5]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))]
        var </xsl:text><xsl:value-of select="$o5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = List.filled(0, null)
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        var </xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo = Rectangle.new(_pointFactory.createXY(0, 0), 1000, 600)
        this.addRectangle(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo)
        var rectangleArrayOfArrays = JR.listOf(1, Fn.new { List.filled(360, null) })
        var autoScale = 1.0
        var newX = ((((</xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo.getWidth() * 1.44) - </xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo.getWidth())) / 2)
        var newY = ((((</xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo.getHeight() * 1.44) - </xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo.getHeight())) / 2)
        var BackgroundRotationCollisionMask = Rectangle.new(_pointFactory.createXY(JR.i32(JR.d2i((((newX * 3) * autoScale)))), JR.i32(JR.d2i((((newY * 3) * autoScale))))), JR.i32((((</xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo.getWidth() * 3) * autoScale))), JR.i32((((</xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo.getHeight() * 3) * autoScale))))
        if (true) {
            var index2 = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index2 = JR.i32(index2 + 1)
                }
                jfirst = false
                if (!((index2 &lt; 1))) break
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; 360))) break
                rectangleArrayOfArrays[index2][index] = BackgroundRotationCollisionMask
                }
            }
            }
        }
        this.addRectangleArrayOfArrays(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
    }
    

    add</xsl:text><xsl:value-of select="$o6"/><xsl:text>SpriteAnimations(imageCache) {
        var </xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray = imageCache.getHashtableP().get(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o6,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)
        if ((</xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray == null)) {
            Fiber.abort(JR.exception("Exception", "</xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))
        } else {
            this.logUtil.putF("</xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray found", this, this.commonStrings.INIT)
        }
        var </xsl:text><xsl:value-of select="$o6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = [LazyImageRotationAnimationFactory.new(1, 5, AllBinaryJ2SEImageRotationAnimationFactory.new(</xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray[0], </xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray[0].getWidth(), </xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray[0].getHeight(), _angleIncrement, IndexedAnimationBehaviorFactory.new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[6]/animations[1]/directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[6]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))]
        var </xsl:text><xsl:value-of select="$o6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = List.filled(0, null)
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o6,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o6,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        var </xsl:text><xsl:value-of select="$o6"/><xsl:text>LayerInfo = Rectangle.new(_pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray[0].getHeight(), </xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray[0].getHeight())
        this.addRectangle(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o6,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o6"/><xsl:text>LayerInfo)
        var rectangleArrayOfArrays = JR.listOf(1, Fn.new { List.filled(360, null) })
        var hackScale = _scale
        var Bullet1CollisionMask = Rectangle.new(_pointFactory.createXY(JR.i32(JR.d2i(((0 * hackScale)))), JR.i32(JR.d2i(((0 * hackScale))))), JR.i32(JR.d2i((((JR.i32(8 - 0)) * hackScale)))), JR.i32(JR.d2i((((JR.i32(8 - 0)) * hackScale)))))
        if (true) {
            var index2 = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index2 = JR.i32(index2 + 1)
                }
                jfirst = false
                if (!((index2 &lt; 1))) break
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; 360))) break
                rectangleArrayOfArrays[index2][index] = Bullet1CollisionMask
                }
            }
            }
        }
        this.addRectangleArrayOfArrays(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o6,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
    }
    

    add</xsl:text><xsl:value-of select="$o7"/><xsl:text>SpriteAnimations(imageCache) {
        var </xsl:text><xsl:value-of select="$o7"/><xsl:text>ImageArray = imageCache.getHashtableP().get(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o7,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)
        if ((</xsl:text><xsl:value-of select="$o7"/><xsl:text>ImageArray == null)) {
            Fiber.abort(JR.exception("Exception", "</xsl:text><xsl:value-of select="$o7"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))
        } else {
            this.logUtil.putF("</xsl:text><xsl:value-of select="$o7"/><xsl:text>ImageArray found", this, this.commonStrings.INIT)
        }
        var </xsl:text><xsl:value-of select="$o7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = [LazyImageRotationAnimationFactory.new(1, 6, AllBinaryJ2SEImageRotationAnimationFactory.new(</xsl:text><xsl:value-of select="$o7"/><xsl:text>ImageArray[0], </xsl:text><xsl:value-of select="$o7"/><xsl:text>ImageArray[0].getWidth(), </xsl:text><xsl:value-of select="$o7"/><xsl:text>ImageArray[0].getHeight(), _angleIncrement, IndexedAnimationBehaviorFactory.new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[7]/animations[1]/directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[7]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))]
        var </xsl:text><xsl:value-of select="$o7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = List.filled(0, null)
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o7,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o7,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        var </xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo = Rectangle.new(_pointFactory.createXY(0, 0), 128, 128)
        this.addRectangle(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o7,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo)
        var rectangleArrayOfArrays = JR.listOf(1, Fn.new { List.filled(360, null) })
        var autoScale = 1.0
        var newX = ((((</xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo.getWidth() * 1.44) - </xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo.getWidth())) / 2)
        var newY = ((((</xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo.getHeight() * 1.44) - </xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo.getHeight())) / 2)
        var LeftRotationCollisionMask = Rectangle.new(_pointFactory.createXY(JR.i32(JR.d2i((((newX * 3) * autoScale)))), JR.i32(JR.d2i((((newY * 3) * autoScale))))), JR.i32((((</xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo.getWidth() * 3) * autoScale))), JR.i32((((</xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo.getHeight() * 3) * autoScale))))
        if (true) {
            var index2 = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index2 = JR.i32(index2 + 1)
                }
                jfirst = false
                if (!((index2 &lt; 1))) break
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; 360))) break
                rectangleArrayOfArrays[index2][index] = LeftRotationCollisionMask
                }
            }
            }
        }
        this.addRectangleArrayOfArrays(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o7,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
    }
    

    add</xsl:text><xsl:value-of select="$o8"/><xsl:text>SpriteAnimations(imageCache) {
        var </xsl:text><xsl:value-of select="$o8"/><xsl:text>ImageArray = imageCache.getHashtableP().get(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o8,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)
        if ((</xsl:text><xsl:value-of select="$o8"/><xsl:text>ImageArray == null)) {
            Fiber.abort(JR.exception("Exception", "</xsl:text><xsl:value-of select="$o8"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))
        } else {
            this.logUtil.putF("</xsl:text><xsl:value-of select="$o8"/><xsl:text>ImageArray found", this, this.commonStrings.INIT)
        }
        var </xsl:text><xsl:value-of select="$o8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = [LazyImageRotationAnimationFactory.new(1, 7, AllBinaryJ2SEImageRotationAnimationFactory.new(</xsl:text><xsl:value-of select="$o8"/><xsl:text>ImageArray[0], </xsl:text><xsl:value-of select="$o8"/><xsl:text>ImageArray[0].getWidth(), </xsl:text><xsl:value-of select="$o8"/><xsl:text>ImageArray[0].getHeight(), _angleIncrement, IndexedAnimationBehaviorFactory.new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[8]/animations[1]/directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[8]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))]
        var </xsl:text><xsl:value-of select="$o8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = List.filled(0, null)
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o8,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o8,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        var </xsl:text><xsl:value-of select="$o8"/><xsl:text>LayerInfo = Rectangle.new(_pointFactory.createXY(0, 0), 128, 128)
        this.addRectangle(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o8,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o8"/><xsl:text>LayerInfo)
        var rectangleArrayOfArrays = JR.listOf(1, Fn.new { List.filled(360, null) })
        var hackScale = _scale
        var Right1CollisionMask = Rectangle.new(_pointFactory.createXY(JR.i32(JR.d2i(((0 * hackScale)))), JR.i32(JR.d2i(((0 * hackScale))))), JR.i32(JR.d2i((((JR.i32(512 - 0)) * hackScale)))), JR.i32(JR.d2i((((JR.i32(512 - 0)) * hackScale)))))
        if (true) {
            var index2 = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index2 = JR.i32(index2 + 1)
                }
                jfirst = false
                if (!((index2 &lt; 1))) break
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; 360))) break
                rectangleArrayOfArrays[index2][index] = Right1CollisionMask
                }
            }
            }
        }
        this.addRectangleArrayOfArrays(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o8,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
    }
    

    add</xsl:text><xsl:value-of select="$o9"/><xsl:text>SpriteAnimations(imageCache) {
        var </xsl:text><xsl:value-of select="$o9"/><xsl:text>ImageArray = imageCache.getHashtableP().get(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o9,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)
        if ((</xsl:text><xsl:value-of select="$o9"/><xsl:text>ImageArray == null)) {
            Fiber.abort(JR.exception("Exception", "</xsl:text><xsl:value-of select="$o9"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))
        } else {
            this.logUtil.putF("</xsl:text><xsl:value-of select="$o9"/><xsl:text>ImageArray found", this, this.commonStrings.INIT)
        }
        var </xsl:text><xsl:value-of select="$o9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = [LazyImageRotationAnimationFactory.new(1, 8, AllBinaryJ2SEImageRotationAnimationFactory.new(</xsl:text><xsl:value-of select="$o9"/><xsl:text>ImageArray[0], </xsl:text><xsl:value-of select="$o9"/><xsl:text>ImageArray[0].getWidth(), </xsl:text><xsl:value-of select="$o9"/><xsl:text>ImageArray[0].getHeight(), _angleIncrement, IndexedAnimationBehaviorFactory.new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[9]/animations[1]/directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[9]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))]
        var </xsl:text><xsl:value-of select="$o9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = List.filled(0, null)
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o9,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o9,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        var </xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo = Rectangle.new(_pointFactory.createXY(0, 0), 128, 128)
        this.addRectangle(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o9,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo)
        var rectangleArrayOfArrays = JR.listOf(1, Fn.new { List.filled(360, null) })
        var autoScale = 1.0
        var newX = ((((</xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo.getWidth() * 1.44) - </xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo.getWidth())) / 2)
        var newY = ((((</xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo.getHeight() * 1.44) - </xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo.getHeight())) / 2)
        var FireRotationCollisionMask = Rectangle.new(_pointFactory.createXY(JR.i32(JR.d2i((((newX * 3) * autoScale)))), JR.i32(JR.d2i((((newY * 3) * autoScale))))), JR.i32((((</xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo.getWidth() * 3) * autoScale))), JR.i32((((</xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo.getHeight() * 3) * autoScale))))
        if (true) {
            var index2 = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index2 = JR.i32(index2 + 1)
                }
                jfirst = false
                if (!((index2 &lt; 1))) break
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; 360))) break
                rectangleArrayOfArrays[index2][index] = FireRotationCollisionMask
                }
            }
            }
        }
        this.addRectangleArrayOfArrays(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o9,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
    }
    

    add</xsl:text><xsl:value-of select="$o10"/><xsl:text>TextObjectAnimations(imageCache) {
        var </xsl:text><xsl:value-of select="$o10"/><xsl:text>TextAnimationSize = (JR.idiv(JR.i32(20 * 3), 2))
        var </xsl:text><xsl:value-of select="$o10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = [CustomTextAnimationFactory.new("SCORE:", </xsl:text><xsl:value-of select="$o10"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())]
        var </xsl:text><xsl:value-of select="$o10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = List.filled(0, null)
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o10,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o10,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        var </xsl:text><xsl:value-of select="$o10"/><xsl:text>LayerInfo = Rectangle.new(_pointFactory.createXY(0, 0), JR.i32(</xsl:text><xsl:value-of select="$o10"/><xsl:text>TextAnimationSize * (JR.i32(12 - 1))), </xsl:text><xsl:value-of select="$o10"/><xsl:text>TextAnimationSize)
        this.addRectangle(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o10,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o10"/><xsl:text>LayerInfo)
    }
    

    add</xsl:text><xsl:value-of select="$o11"/><xsl:text>TextObjectAnimations(imageCache) {
        var </xsl:text><xsl:value-of select="$o11"/><xsl:text>TextAnimationSize = (JR.idiv(JR.i32(20 * 3), 2))
        var </xsl:text><xsl:value-of select="$o11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = [CustomTextAnimationFactory.new("00000", </xsl:text><xsl:value-of select="$o11"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())]
        var </xsl:text><xsl:value-of select="$o11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = List.filled(0, null)
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o11,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o11,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        var </xsl:text><xsl:value-of select="$o11"/><xsl:text>LayerInfo = Rectangle.new(_pointFactory.createXY(0, 0), JR.i32(</xsl:text><xsl:value-of select="$o11"/><xsl:text>TextAnimationSize * (JR.i32(12 - 1))), </xsl:text><xsl:value-of select="$o11"/><xsl:text>TextAnimationSize)
        this.addRectangle(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o11,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o11"/><xsl:text>LayerInfo)
    }
    

    add</xsl:text><xsl:value-of select="$o12"/><xsl:text>SpriteAnimations(imageCache) {
        var </xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray = imageCache.getHashtableP().get(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o12,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)
        if ((</xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray == null)) {
            Fiber.abort(JR.exception("Exception", "</xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))
        } else {
            this.logUtil.putF("</xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray found", this, this.commonStrings.INIT)
        }
        var </xsl:text><xsl:value-of select="$o12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = [LazyImageRotationAnimationFactory.new(1, 11, AllBinaryJ2SEImageRotationAnimationFactory.new(</xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray[0], </xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray[0].getWidth(), </xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray[0].getHeight(), _angleIncrement, IndexedAnimationBehaviorFactory.new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[12]/animations[1]/directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[12]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))]
        var </xsl:text><xsl:value-of select="$o12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = List.filled(0, null)
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o12,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o12,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        var </xsl:text><xsl:value-of select="$o12"/><xsl:text>LayerInfo = Rectangle.new(_pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray[0].getHeight(), </xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray[0].getHeight())
        this.addRectangle(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o12,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o12"/><xsl:text>LayerInfo)
        var rectangleArrayOfArrays = JR.listOf(1, Fn.new { List.filled(360, null) })
        var hackScale = _scale
        var UFO1CollisionMask = Rectangle.new(_pointFactory.createXY(JR.i32(JR.d2i(((0 * hackScale)))), JR.i32(JR.d2i(((0 * hackScale))))), JR.i32(JR.d2i((((JR.i32(64 - 0)) * hackScale)))), JR.i32(JR.d2i((((JR.i32(64 - 0)) * hackScale)))))
        if (true) {
            var index2 = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index2 = JR.i32(index2 + 1)
                }
                jfirst = false
                if (!((index2 &lt; 1))) break
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; 360))) break
                rectangleArrayOfArrays[index2][index] = UFO1CollisionMask
                }
            }
            }
        }
        this.addRectangleArrayOfArrays(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o12,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
    }
    

    add</xsl:text><xsl:value-of select="$o13"/><xsl:text>SpriteAnimations(imageCache) {
        var </xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray = imageCache.getHashtableP().get(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o13,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)
        if ((</xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray == null)) {
            Fiber.abort(JR.exception("Exception", "</xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))
        } else {
            this.logUtil.putF("</xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray found", this, this.commonStrings.INIT)
        }
        var </xsl:text><xsl:value-of select="$o13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = [LazyImageRotationAnimationFactory.new(1, 12, AllBinaryJ2SEImageRotationAnimationFactory.new(</xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray[0], </xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray[0].getWidth(), </xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray[0].getHeight(), _angleIncrement, IndexedAnimationBehaviorFactory.new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[13]/animations[1]/directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[13]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))]
        var </xsl:text><xsl:value-of select="$o13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = List.filled(0, null)
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o13,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o13,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        var </xsl:text><xsl:value-of select="$o13"/><xsl:text>LayerInfo = Rectangle.new(_pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray[0].getHeight(), </xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray[0].getHeight())
        this.addRectangle(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o13,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o13"/><xsl:text>LayerInfo)
        var rectangleArrayOfArrays = JR.listOf(1, Fn.new { List.filled(360, null) })
        var hackScale = _scale
        var Bomb1CollisionMask = Rectangle.new(_pointFactory.createXY(JR.i32(JR.d2i(((0 * hackScale)))), JR.i32(JR.d2i(((0 * hackScale))))), JR.i32(JR.d2i((((JR.i32(16 - 0)) * hackScale)))), JR.i32(JR.d2i((((JR.i32(16 - 0)) * hackScale)))))
        if (true) {
            var index2 = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index2 = JR.i32(index2 + 1)
                }
                jfirst = false
                if (!((index2 &lt; 1))) break
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; 360))) break
                rectangleArrayOfArrays[index2][index] = Bomb1CollisionMask
                }
            }
            }
        }
        this.addRectangleArrayOfArrays(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o13,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
    }
    

    add</xsl:text><xsl:value-of select="$o14"/><xsl:text>TextObjectAnimations(imageCache) {
        var </xsl:text><xsl:value-of select="$o14"/><xsl:text>TextAnimationSize = (JR.idiv(JR.i32(20 * 3), 2))
        var </xsl:text><xsl:value-of select="$o14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = [CustomTextAnimationFactory.new("24", </xsl:text><xsl:value-of select="$o14"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())]
        var </xsl:text><xsl:value-of select="$o14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = List.filled(0, null)
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o14,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o14,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        var </xsl:text><xsl:value-of select="$o14"/><xsl:text>LayerInfo = Rectangle.new(_pointFactory.createXY(0, 0), JR.i32(</xsl:text><xsl:value-of select="$o14"/><xsl:text>TextAnimationSize * (JR.i32(12 - 1))), </xsl:text><xsl:value-of select="$o14"/><xsl:text>TextAnimationSize)
        this.addRectangle(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o14,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o14"/><xsl:text>LayerInfo)
    }
    

    add</xsl:text><xsl:value-of select="$o15"/><xsl:text>TextObjectAnimations(imageCache) {
        var </xsl:text><xsl:value-of select="$o15"/><xsl:text>TextAnimationSize = (JR.idiv(JR.i32(20 * 3), 2))
        var </xsl:text><xsl:value-of select="$o15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = [CustomTextAnimationFactory.new("Text", </xsl:text><xsl:value-of select="$o15"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())]
        var </xsl:text><xsl:value-of select="$o15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = List.filled(0, null)
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o15,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o15,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        var </xsl:text><xsl:value-of select="$o15"/><xsl:text>LayerInfo = Rectangle.new(_pointFactory.createXY(0, 0), JR.i32(</xsl:text><xsl:value-of select="$o15"/><xsl:text>TextAnimationSize * (JR.i32(12 - 1))), </xsl:text><xsl:value-of select="$o15"/><xsl:text>TextAnimationSize)
        this.addRectangle(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o15,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o15"/><xsl:text>LayerInfo)
    }
    

    add</xsl:text><xsl:value-of select="$o16"/><xsl:text>SpriteAnimations(imageCache) {
        var </xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray = imageCache.getHashtableP().get(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o16,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)
        if ((</xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray == null)) {
            Fiber.abort(JR.exception("Exception", "</xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))
        } else {
            this.logUtil.putF("</xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray found", this, this.commonStrings.INIT)
        }
        var </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = [LazyImageRotationAnimationFactory.new(1, 15, AllBinaryJ2SEImageRotationAnimationFactory.new(</xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray[0], </xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray[0].getWidth(), </xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray[0].getHeight(), _angleIncrement, IndexedAnimationBehaviorFactory.new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[16]/animations[1]/directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[16]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))]
        var </xsl:text><xsl:value-of select="$o16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = List.filled(0, null)
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o16,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o16,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        var </xsl:text><xsl:value-of select="$o16"/><xsl:text>LayerInfo = Rectangle.new(_pointFactory.createXY(0, 0), </xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray[0].getHeight(), </xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray[0].getHeight())
        this.addRectangle(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o16,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o16"/><xsl:text>LayerInfo)
        var rectangleArrayOfArrays = JR.listOf(1, Fn.new { List.filled(360, null) })
        var hackScale = _scale
        var Base1CollisionMask = Rectangle.new(_pointFactory.createXY(JR.i32(JR.d2i(((0 * hackScale)))), JR.i32(JR.d2i(((0 * hackScale))))), JR.i32(JR.d2i((((JR.i32(5 - 0)) * hackScale)))), JR.i32(JR.d2i((((JR.i32(8 - 0)) * hackScale)))))
        if (true) {
            var index2 = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index2 = JR.i32(index2 + 1)
                }
                jfirst = false
                if (!((index2 &lt; 1))) break
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; 360))) break
                rectangleArrayOfArrays[index2][index] = Base1CollisionMask
                }
            }
            }
        }
        this.addRectangleArrayOfArrays(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o16,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
    }
    

    isLoadingLevel(level) {
        if ((level == ResourceLoadingLevelFactory.getInstance().LOAD_GAME.getLevel())) {
            return true
        } else {
            return super.isLoadingLevel(level)
        }
    }
    

    isFeature() {
        var features = Features.getInstance()
        if (((features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) &amp;&amp; features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS)) &amp;&amp; !features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL))) {
            return true
        } else {
            return false
        }
    }
    

    addRectangles() {
    }
}

import "../../../../javax/microedition/lcdui/Image" for Image
import "../../../../org/allbinary/animation/AnimationBehaviorFactory" for AnimationBehaviorFactory
import "../../../../org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite" for AnimationInterfaceFactoryInterfaceComposite
import "../../../../org/allbinary/animation/</xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite" for </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite
import "../../../../org/allbinary/animation/IndexedAnimationBehaviorFactory" for IndexedAnimationBehaviorFactory
import "../../../../org/allbinary/animation/image/LazyImageRotationAnimationFactory" for LazyImageRotationAnimationFactory
import "../../../../org/allbinary/animation/image/AllBinaryJ2SEImageRotationAnimationFactory" for AllBinaryJ2SEImageRotationAnimationFactory
import "../../../../org/allbinary/animation/text/CustomTextAnimationFactory" for CustomTextAnimationFactory
import "../../../../org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil" for GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil
import "../../../../org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources" for GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources
import "../../../../org/allbinary/game/resource/ResourceLoadingLevelFactory" for ResourceLoadingLevelFactory
import "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" for OpenGLFeatureFactory
import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../org/allbinary/game/configuration/feature/GraphicsFeatureFactory" for GraphicsFeatureFactory
import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/graphics/Rectangle" for Rectangle
import "../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" for GameTickDisplayInfoSingleton
import "../../../../org/allbinary/image/ImageCacheFactory" for ImageCacheFactory
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/media/ScaleProperties" for ScaleProperties
import "../../../../org/allbinary/logic/StdUtil" for StdUtil
import "./GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnima76aceFactory" for GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnima76aceFactory

class GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationI180x53a6bf40imations_1 is LazyImageRotationAnimationFactory {
  javaClassName { "org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationI180x53a6bf40imations_1" }


  initZeroes_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationI62imations_1() {
  }
  initFields_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationI62imations_1() {
  }
        
        construct new(jarg0, jarg1, jarg2) {
    initZeroes_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationI62imations_1()
            super(jarg0, jarg1, jarg2)
        }
        

        setInitialScale(scaleProperties) {
            var scaleProperties1 = ScaleProperties.new()
            scaleProperties1.shouldScale = scaleProperties.shouldScale
            scaleProperties1.scaleX = ((scaleProperties.scaleX * 116) / 100)
            scaleProperties1.scaleY = ((scaleProperties.scaleY * 116) / 100)
            scaleProperties1.scaleWidth = ((scaleProperties.scaleWidth * 116) / 100)
            scaleProperties1.scaleHeight = ((scaleProperties.scaleHeight * 116) / 100)
            super.setInitialScale(scaleProperties1)
        }
}</xsl:text>
</xsl:if>
<xsl:if test="number($GD_CURRENT_INDEX)=1">
<xsl:variable name="o1" select="$scene/objects[1]/name"/>
<xsl:variable name="o2" select="$scene/objects[2]/name"/>
<xsl:variable name="o3" select="$scene/objects[3]/name"/>
<xsl:variable name="o4" select="$scene/objects[4]/name"/>
<xsl:variable name="o5" select="$scene/objects[5]/name"/>
<xsl:text>/*
 *instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
 */
// Generated Code Do Not Modify
// package org.allbinary.animation.image

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory" for BaseResourceAnimationInterfaceFactoryInterfaceFactory

class GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationI71aceFactory is BaseResourceAnimationInterfaceFactoryInterfaceFactory {
  javaClassName { "org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationI71aceFactory" }

  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }
  specialAnimationResources { _specialAnimationResources }
  specialAnimationResources=(value) { _specialAnimationResources = value }
  scale { _scale }
  scale=(value) { _scale = value }
  halfScale { _halfScale }
  halfScale=(value) { _halfScale = value }
  scaleTouchButtons { _scaleTouchButtons }
  scaleTouchButtons=(value) { _scaleTouchButtons = value }
  animationScale { _animationScale }
  animationScale=(value) { _animationScale = value }
  NaN { _NaN }
  NaN=(value) { _NaN = value }
  angleIncrement { _angleIncrement }
  angleIncrement=(value) { _angleIncrement = value }
  sequenceArray { _sequenceArray }
  sequenceArray=(value) { _sequenceArray = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationI71aceFactory() {
    _stringUtil = null
    _pointFactory = null
    _specialAnimationResources = null
    _scale = 0.0
    _halfScale = 0.0
    _scaleTouchButtons = 0.0
    _animationScale = 0
    _NaN = 0
    _angleIncrement = 0
    _sequenceArray = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationI71aceFactory() {
        _stringUtil = StringUtil.getInstance()
        _pointFactory = PointFactory.getInstance()
        _specialAnimationResources = GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources.getInstance()
        _scale = GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil.getInstance().scale
        _halfScale = ((_scale) / 2)
        _scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
        _animationScale = 1
        _NaN = 0
        _angleIncrement = 1
        _sequenceArray = [-1]
  }
    
    construct new() {
    initZeroes_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationI71aceFactory()
        super("Game Image Animations", StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable())
        initFields_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationI71aceFactory()
    }
    

    init(level) {
        this.init(ImageCacheFactory.getInstance(), level)
    }
    

    init(imageCache, level) {
        if (this.isInitialized()) {
            return
        }
        var jerror0 = Fiber.new {
            var gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
            this.add</xsl:text><xsl:value-of select="$o1"/><xsl:text>SpriteAnimations(imageCache)
            this.add</xsl:text><xsl:value-of select="$o2"/><xsl:text>TextObjectAnimations(imageCache)
            this.add</xsl:text><xsl:value-of select="$o3"/><xsl:text>TextObjectAnimations(imageCache)
            this.add</xsl:text><xsl:value-of select="$o4"/><xsl:text>TextObjectAnimations(imageCache)
            this.add</xsl:text><xsl:value-of select="$o5"/><xsl:text>TextObjectAnimations(imageCache)
            GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnima76aceFactory.new(this.getHashtable(), this.getRectangleHashtable(), this.getRectangleArrayOfArraysHashtable()).init(-1)
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        }
        super.init(level)
    }
    

    add</xsl:text><xsl:value-of select="$o1"/><xsl:text>SpriteAnimations(imageCache) {
        var </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray = imageCache.getHashtableP().get(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME)
        if ((</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray == null)) {
            Fiber.abort(JR.exception("Exception", "</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))
        } else {
            this.logUtil.putF("</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray found", this, this.commonStrings.INIT)
        }
        var </xsl:text><xsl:value-of select="$o1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = [GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationI180x67c327eimations_1.new(2, 0, AllBinaryJ2SEImageRotationAnimationFactory.new(</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray[0], </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray[0].getWidth(), </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray[0].getHeight(), _angleIncrement, IndexedAnimationBehaviorFactory.new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[1]/animations[1]/directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[1]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))]
        var </xsl:text><xsl:value-of select="$o1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = List.filled(0, null)
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        var </xsl:text><xsl:value-of select="$o1"/><xsl:text>LayerInfo = Rectangle.new(_pointFactory.createXY(0, 0), 1077, 557)
        this.addRectangle(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o1"/><xsl:text>LayerInfo)
        var rectangleArrayOfArrays = JR.listOf(1, Fn.new { List.filled(360, null) })
        var hackScale = _scale
        var Background1CollisionMask = Rectangle.new(_pointFactory.createXY(JR.i32(JR.d2i(((0 * hackScale)))), JR.i32(JR.d2i(((0 * hackScale))))), JR.i32(JR.d2i((((JR.i32(2250 - 0)) * hackScale)))), JR.i32(JR.d2i((((JR.i32(1500 - 0)) * hackScale)))))
        if (true) {
            var index2 = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index2 = JR.i32(index2 + 1)
                }
                jfirst = false
                if (!((index2 &lt; 1))) break
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; 360))) break
                rectangleArrayOfArrays[index2][index] = Background1CollisionMask
                }
            }
            }
        }
        this.addRectangleArrayOfArrays(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, rectangleArrayOfArrays)
    }
    

    add</xsl:text><xsl:value-of select="$o2"/><xsl:text>TextObjectAnimations(imageCache) {
        var </xsl:text><xsl:value-of select="$o2"/><xsl:text>TextAnimationSize = (JR.idiv(JR.i32(34 * 3), 2))
        var </xsl:text><xsl:value-of select="$o2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = [CustomTextAnimationFactory.new("Mini Space Invaders", </xsl:text><xsl:value-of select="$o2"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())]
        var </xsl:text><xsl:value-of select="$o2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = List.filled(0, null)
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        var </xsl:text><xsl:value-of select="$o2"/><xsl:text>LayerInfo = Rectangle.new(_pointFactory.createXY(0, 0), JR.i32(</xsl:text><xsl:value-of select="$o2"/><xsl:text>TextAnimationSize * (JR.i32(12 - 1))), </xsl:text><xsl:value-of select="$o2"/><xsl:text>TextAnimationSize)
        this.addRectangle(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o2"/><xsl:text>LayerInfo)
    }
    

    add</xsl:text><xsl:value-of select="$o3"/><xsl:text>TextObjectAnimations(imageCache) {
        var </xsl:text><xsl:value-of select="$o3"/><xsl:text>TextAnimationSize = (JR.idiv(JR.i32(20 * 3), 2))
        var </xsl:text><xsl:value-of select="$o3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = [CustomTextAnimationFactory.new("Desktop - Left, Right to move base, Ctrl or Space to Fire. ", </xsl:text><xsl:value-of select="$o3"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())]
        var </xsl:text><xsl:value-of select="$o3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = List.filled(0, null)
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        var </xsl:text><xsl:value-of select="$o3"/><xsl:text>LayerInfo = Rectangle.new(_pointFactory.createXY(0, 0), JR.i32(</xsl:text><xsl:value-of select="$o3"/><xsl:text>TextAnimationSize * (JR.i32(12 - 1))), </xsl:text><xsl:value-of select="$o3"/><xsl:text>TextAnimationSize)
        this.addRectangle(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o3"/><xsl:text>LayerInfo)
    }
    

    add</xsl:text><xsl:value-of select="$o4"/><xsl:text>TextObjectAnimations(imageCache) {
        var </xsl:text><xsl:value-of select="$o4"/><xsl:text>TextAnimationSize = (JR.idiv(JR.i32(28 * 3), 2))
        var </xsl:text><xsl:value-of select="$o4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = [CustomTextAnimationFactory.new("Touch or press any key to start.", </xsl:text><xsl:value-of select="$o4"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())]
        var </xsl:text><xsl:value-of select="$o4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = List.filled(0, null)
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o4,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o4,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        var </xsl:text><xsl:value-of select="$o4"/><xsl:text>LayerInfo = Rectangle.new(_pointFactory.createXY(0, 0), JR.i32(</xsl:text><xsl:value-of select="$o4"/><xsl:text>TextAnimationSize * (JR.i32(12 - 1))), </xsl:text><xsl:value-of select="$o4"/><xsl:text>TextAnimationSize)
        this.addRectangle(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o4,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o4"/><xsl:text>LayerInfo)
    }
    

    add</xsl:text><xsl:value-of select="$o5"/><xsl:text>TextObjectAnimations(imageCache) {
        var </xsl:text><xsl:value-of select="$o5"/><xsl:text>TextAnimationSize = (JR.idiv(JR.i32(20 * 3), 2))
        var </xsl:text><xsl:value-of select="$o5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = [CustomTextAnimationFactory.new("Mobile - Use touch controls", </xsl:text><xsl:value-of select="$o5"/><xsl:text>TextAnimationSize, AnimationBehaviorFactory.getInstance())]
        var </xsl:text><xsl:value-of select="$o5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = List.filled(0, null)
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME, AnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        this.add(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, BaseAnimationInterfaceFactoryInterfaceComposite.new(</xsl:text><xsl:value-of select="$o5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        var </xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo = Rectangle.new(_pointFactory.createXY(0, 0), JR.i32(</xsl:text><xsl:value-of select="$o5"/><xsl:text>TextAnimationSize * (JR.i32(12 - 1))), </xsl:text><xsl:value-of select="$o5"/><xsl:text>TextAnimationSize)
        this.addRectangle(_specialAnimationResources.</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo)
    }
    

    isLoadingLevel(level) {
        if ((level == ResourceLoadingLevelFactory.getInstance().LOAD_GAME.getLevel())) {
            return true
        } else {
            return super.isLoadingLevel(level)
        }
    }
    

    isFeature() {
        var features = Features.getInstance()
        if (((features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) &amp;&amp; features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS)) &amp;&amp; !features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL))) {
            return true
        } else {
            return false
        }
    }
    

    addRectangles() {
    }
}

import "../../../../javax/microedition/lcdui/Image" for Image
import "../../../../org/allbinary/animation/AnimationBehaviorFactory" for AnimationBehaviorFactory
import "../../../../org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite" for AnimationInterfaceFactoryInterfaceComposite
import "../../../../org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite" for BaseAnimationInterfaceFactoryInterfaceComposite
import "../../../../org/allbinary/animation/IndexedAnimationBehaviorFactory" for IndexedAnimationBehaviorFactory
import "../../../../org/allbinary/animation/image/LazyImageRotationAnimationFactory" for LazyImageRotationAnimationFactory
import "../../../../org/allbinary/animation/image/AllBinaryJ2SEImageRotationAnimationFactory" for AllBinaryJ2SEImageRotationAnimationFactory
import "../../../../org/allbinary/animation/text/CustomTextAnimationFactory" for CustomTextAnimationFactory
import "../../../../org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil" for GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil
import "../../../../org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources" for GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources
import "../../../../org/allbinary/game/resource/ResourceLoadingLevelFactory" for ResourceLoadingLevelFactory
import "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" for OpenGLFeatureFactory
import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../org/allbinary/game/configuration/feature/GraphicsFeatureFactory" for GraphicsFeatureFactory
import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/graphics/Rectangle" for Rectangle
import "../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" for GameTickDisplayInfoSingleton
import "../../../../org/allbinary/image/ImageCacheFactory" for ImageCacheFactory
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/media/ScaleProperties" for ScaleProperties
import "../../../../org/allbinary/logic/StdUtil" for StdUtil
import "../../../../org/allbinary/game/layout/GDConfig" for GDConfig
import "./GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnima76aceFactory" for GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnima76aceFactory

class GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationI180x67c327eimations_1 is LazyImageRotationAnimationFactory {
  javaClassName { "org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationI180x67c327eimations_1" }


  initZeroes_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationI61imations_1() {
  }
  initFields_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationI61imations_1() {
  }
        
        construct new(jarg0, jarg1, jarg2) {
    initZeroes_GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationI61imations_1()
            super(jarg0, jarg1, jarg2)
        }
        

        setInitialScale(scaleProperties) {
            var scaleProperties1 = ScaleProperties.new()
            scaleProperties1.shouldScale = scaleProperties.shouldScale
            scaleProperties1.scaleX = ((scaleProperties.scaleX * 116) / 100)
            scaleProperties1.scaleY = ((scaleProperties.scaleY * 116) / 100)
            scaleProperties1.scaleWidth = ((scaleProperties.scaleWidth * 116) / 100)
            scaleProperties1.scaleHeight = ((scaleProperties.scaleHeight * 116) / 100)
            super.setInitialScale(scaleProperties1)
        }
}</xsl:text>
</xsl:if>
</xsl:template>
</xsl:stylesheet>
