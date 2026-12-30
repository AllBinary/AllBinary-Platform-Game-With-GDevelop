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
<xsl:when test="$index=1"><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.animation.image

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory"

module ::Org; module Allbinary; module Animation; module Image

class GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory &lt; ::Org::Allbinary::Animation::Resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory
    attr_accessor :stringUtil, :pointFactory, :specialAnimationResources, :scale, :halfScale, :scaleTouchButtons, :animationScale, :NaN, :angleIncrement, :sequenceArray

    def jfields_org_allbinary_animation_image_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
        @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        @pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
        @specialAnimationResources = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationResources.getInstance()
        @scale = ::Org::Allbinary::Game::Canvas::GD0LayoutUtil.getInstance().scale
        @halfScale = (@scale) / 2.0
        @scaleTouchButtons = 1.0
        @animationScale = 1
        @NaN = 0
        @angleIncrement = 1
        @sequenceArray = [-1]
    end
    

    def initialize()
        super("Game Image Animations", ::Org::Allbinary::Logic::StdUtil.getInstance().createHashtable(), ::Org::Allbinary::Logic::StdUtil.getInstance().createHashtable(), ::Org::Allbinary::Logic::StdUtil.getInstance().createHashtable())
        jfields_org_allbinary_animation_image_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
    end
    

    # throws Exception
    def init_j1(level)
        self.init(::Org::Allbinary::Image::ImageCacheFactory.getInstance(), level)
    end
    

    # throws Exception
    def init_j2(imageCache, level)
        if self.isInitialized()
            return
        end
        begin
            gameTickDisplayInfoSingleton = ::Org::Allbinary::Graphics::Displayable::GameTickDisplayInfoSingleton.getInstance()
            self.addInvader1SpriteAnimations(imageCache)
            self.addInvader2SpriteAnimations(imageCache)
            self.addInvader3SpriteAnimations(imageCache)
            self.addShipSpriteAnimations(imageCache)
            self.addBackgroundSpriteAnimations(imageCache)
            self.addBulletSpriteAnimations(imageCache)
            self.addLeftSpriteAnimations(imageCache)
            self.addRightSpriteAnimations(imageCache)
            self.addFireSpriteAnimations(imageCache)
            self.addScoreTEXTTextObjectAnimations(imageCache)
            self.addScoreNUMTextObjectAnimations(imageCache)
            self.addUFOSpriteAnimations(imageCache)
            self.addBombSpriteAnimations(imageCache)
            self.addCountTextObjectAnimations(imageCache)
            self.addBombTextNUMTextObjectAnimations(imageCache)
            self.addBaseSpriteAnimations(imageCache)
            GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.new(self.getHashtable(), self.getRectangleHashtable(), self.getRectangleArrayOfArraysHashtable()).init(-1)
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.CONSTRUCTOR, e)
        end
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.superclass.java_super_method(:init, 1).bind(self).call(level)
    end
    java_overload_classes(:init_j2) { [::Org::Allbinary::Image::ImageCache, nil] }

    def init(*java_overload_args)
        return init_j1(*java_overload_args) if java_overload_args.length == 1
        return init_j2(*java_overload_args) if java_overload_args.length == 2
        return super(*java_overload_args) if defined?(super)
    
        raise ArgumentError, "No method init takes #{java_overload_args.length} arguments"
    end
    

    # throws Exception
    def addInvader1SpriteAnimations(imageCache)
        _Invader1ImageArray = imageCache.getHashtableP().get(@specialAnimationResources.INVADER1_IMAGE_ARRAY_NAME)
        if (_Invader1ImageArray).equal?(nil)
            raise StandardError.new("Invader1ImageArray was null (This happens 1 time during the initial loading)")
        else
            @logUtil.putF("Invader1ImageArray found", self, @commonStrings.INIT)
        end
        _Invader1AnimationInterfaceFactoryInterfaceArray = [::Org::Allbinary::Animation::Image::LazyImageRotationAnimationFactory.new(1, 0, ::Org::Allbinary::Animation::Image::AllBinaryJ2SEImageRotationAnimationFactory.new(_Invader1ImageArray[0], _Invader1ImageArray[0].getWidth(), _Invader1ImageArray[0].getHeight(), @angleIncrement, ::Org::Allbinary::Animation::IndexedAnimationBehaviorFactory.new(-1, 1000), true))]
        _Invader1ProceduralAnimationInterfaceFactoryInterfaceArray = Array.new(0, nil)
        self.add(@specialAnimationResources.INVADER1_ANIMATION_NAME, ::Org::Allbinary::Animation::AnimationInterfaceFactoryInterfaceComposite.new(_Invader1AnimationInterfaceFactoryInterfaceArray))
        self.add(@specialAnimationResources.INVADER1_PROCEDURAL_ANIMATION_NAME, ::Org::Allbinary::Animation::BaseAnimationInterfaceFactoryInterfaceComposite.new(_Invader1ProceduralAnimationInterfaceFactoryInterfaceArray))
        _Invader1LayerInfo = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(0, 0), _Invader1ImageArray[0].getHeight(), _Invader1ImageArray[0].getHeight())
        self.addRectangle(@specialAnimationResources.INVADER1_RECTANGLE_NAME, _Invader1LayerInfo)
    end
    java_overload :addInvader1SpriteAnimations, 1, -&gt; { [::Org::Allbinary::Image::ImageCache] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Image::ImageCache)) end
    

    # throws Exception
    def addInvader2SpriteAnimations(imageCache)
        _Invader2ImageArray = imageCache.getHashtableP().get(@specialAnimationResources.INVADER2_IMAGE_ARRAY_NAME)
        if (_Invader2ImageArray).equal?(nil)
            raise StandardError.new("Invader2ImageArray was null (This happens 1 time during the initial loading)")
        else
            @logUtil.putF("Invader2ImageArray found", self, @commonStrings.INIT)
        end
        _Invader2AnimationInterfaceFactoryInterfaceArray = [::Org::Allbinary::Animation::Image::LazyImageRotationAnimationFactory.new(1, 1, ::Org::Allbinary::Animation::Image::AllBinaryJ2SEImageRotationAnimationFactory.new(_Invader2ImageArray[0], _Invader2ImageArray[0].getWidth(), _Invader2ImageArray[0].getHeight(), @angleIncrement, ::Org::Allbinary::Animation::IndexedAnimationBehaviorFactory.new(1, 1000), true))]
        _Invader2ProceduralAnimationInterfaceFactoryInterfaceArray = Array.new(0, nil)
        self.add(@specialAnimationResources.INVADER2_ANIMATION_NAME, ::Org::Allbinary::Animation::AnimationInterfaceFactoryInterfaceComposite.new(_Invader2AnimationInterfaceFactoryInterfaceArray))
        self.add(@specialAnimationResources.INVADER2_PROCEDURAL_ANIMATION_NAME, ::Org::Allbinary::Animation::BaseAnimationInterfaceFactoryInterfaceComposite.new(_Invader2ProceduralAnimationInterfaceFactoryInterfaceArray))
        _Invader2LayerInfo = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(0, 0), _Invader2ImageArray[0].getHeight(), _Invader2ImageArray[0].getHeight())
        self.addRectangle(@specialAnimationResources.INVADER2_RECTANGLE_NAME, _Invader2LayerInfo)
        rectangleArrayOfArrays = Array.new(1) { Array.new(360, nil) }
        hackScale = @scale
        _Invader21CollisionMask = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(((0.0 * hackScale)).java_d2i, ((0.0 * hackScale)).java_d2i), ((((48 - 0)).to_f * hackScale)).java_d2i, ((((48 - 0)).to_f * hackScale)).java_d2i)
        index2 = 0
        while index2 &lt; 1
            index = 0
            while index &lt; 360
                rectangleArrayOfArrays[index2][index] = _Invader21CollisionMask
                index += 1
            end
            index2 += 1
        end
        self.addRectangleArrayOfArrays(@specialAnimationResources.INVADER2_ANIMATION_NAME, rectangleArrayOfArrays)
    end
    java_overload :addInvader2SpriteAnimations, 1, -&gt; { [::Org::Allbinary::Image::ImageCache] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Image::ImageCache)) end
    

    # throws Exception
    def addInvader3SpriteAnimations(imageCache)
        _Invader3ImageArray = imageCache.getHashtableP().get(@specialAnimationResources.INVADER3_IMAGE_ARRAY_NAME)
        if (_Invader3ImageArray).equal?(nil)
            raise StandardError.new("Invader3ImageArray was null (This happens 1 time during the initial loading)")
        else
            @logUtil.putF("Invader3ImageArray found", self, @commonStrings.INIT)
        end
        _Invader3AnimationInterfaceFactoryInterfaceArray = [::Org::Allbinary::Animation::Image::LazyImageRotationAnimationFactory.new(1, 2, ::Org::Allbinary::Animation::Image::AllBinaryJ2SEImageRotationAnimationFactory.new(_Invader3ImageArray[0], _Invader3ImageArray[0].getWidth(), _Invader3ImageArray[0].getHeight(), @angleIncrement, ::Org::Allbinary::Animation::IndexedAnimationBehaviorFactory.new(1, 1000), true))]
        _Invader3ProceduralAnimationInterfaceFactoryInterfaceArray = Array.new(0, nil)
        self.add(@specialAnimationResources.INVADER3_ANIMATION_NAME, ::Org::Allbinary::Animation::AnimationInterfaceFactoryInterfaceComposite.new(_Invader3AnimationInterfaceFactoryInterfaceArray))
        self.add(@specialAnimationResources.INVADER3_PROCEDURAL_ANIMATION_NAME, ::Org::Allbinary::Animation::BaseAnimationInterfaceFactoryInterfaceComposite.new(_Invader3ProceduralAnimationInterfaceFactoryInterfaceArray))
        _Invader3LayerInfo = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(0, 0), _Invader3ImageArray[0].getHeight(), _Invader3ImageArray[0].getHeight())
        self.addRectangle(@specialAnimationResources.INVADER3_RECTANGLE_NAME, _Invader3LayerInfo)
        rectangleArrayOfArrays = Array.new(1) { Array.new(360, nil) }
        hackScale = @scale
        _Invader31CollisionMask = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(((0.0 * hackScale)).java_d2i, ((0.0 * hackScale)).java_d2i), ((((48 - 0)).to_f * hackScale)).java_d2i, ((((48 - 0)).to_f * hackScale)).java_d2i)
        index2 = 0
        while index2 &lt; 1
            index = 0
            while index &lt; 360
                rectangleArrayOfArrays[index2][index] = _Invader31CollisionMask
                index += 1
            end
            index2 += 1
        end
        self.addRectangleArrayOfArrays(@specialAnimationResources.INVADER3_ANIMATION_NAME, rectangleArrayOfArrays)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    end
    java_overload :addInvader3SpriteAnimations, 1, -&gt; { [::Org::Allbinary::Image::ImageCache] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Image::ImageCache)) end
    

    # throws Exception
    def addShipSpriteAnimations(imageCache)
        _ShipImageArray = imageCache.getHashtableP().get(@specialAnimationResources.SHIP_IMAGE_ARRAY_NAME)
        if (_ShipImageArray).equal?(nil)
            raise StandardError.new("ShipImageArray was null (This happens 1 time during the initial loading)")
        else
            @logUtil.putF("ShipImageArray found", self, @commonStrings.INIT)
        end
        _ShipAnimationInterfaceFactoryInterfaceArray = [::Org::Allbinary::Animation::Image::LazyImageRotationAnimationFactory.new(1, 3, ::Org::Allbinary::Animation::Image::AllBinaryJ2SEImageRotationAnimationFactory.new(_ShipImageArray[0], _ShipImageArray[0].getWidth(), _ShipImageArray[0].getHeight(), @angleIncrement, ::Org::Allbinary::Animation::IndexedAnimationBehaviorFactory.new(1, 1000), true))]
        _ShipProceduralAnimationInterfaceFactoryInterfaceArray = Array.new(0, nil)
        self.add(@specialAnimationResources.SHIP_ANIMATION_NAME, ::Org::Allbinary::Animation::AnimationInterfaceFactoryInterfaceComposite.new(_ShipAnimationInterfaceFactoryInterfaceArray))
        self.add(@specialAnimationResources.SHIP_PROCEDURAL_ANIMATION_NAME, ::Org::Allbinary::Animation::BaseAnimationInterfaceFactoryInterfaceComposite.new(_ShipProceduralAnimationInterfaceFactoryInterfaceArray))
        _ShipLayerInfo = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(0, 0), _ShipImageArray[0].getWidth(), _ShipImageArray[0].getHeight())
        self.addRectangle(@specialAnimationResources.SHIP_RECTANGLE_NAME, _ShipLayerInfo)
    end
    java_overload :addShipSpriteAnimations, 1, -&gt; { [::Org::Allbinary::Image::ImageCache] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Image::ImageCache)) end
    

    # throws Exception
    def addBackgroundSpriteAnimations(imageCache)
        _BackgroundImageArray = imageCache.getHashtableP().get(@specialAnimationResources.BACKGROUND_IMAGE_ARRAY_NAME)
        if (_BackgroundImageArray).equal?(nil)
            raise StandardError.new("BackgroundImageArray was null (This happens 1 time during the initial loading)")
        else
            @logUtil.putF("BackgroundImageArray found", self, @commonStrings.INIT)
        end
        _BackgroundAnimationInterfaceFactoryInterfaceArray = [Class.new(::Org::Allbinary::Animation::Image::LazyImageRotationAnimationFactory.is_a?(Class) ? ::Org::Allbinary::Animation::Image::LazyImageRotationAnimationFactory : Object) do
            include(::Org::Allbinary::Animation::Image::LazyImageRotationAnimationFactory) unless ::Org::Allbinary::Animation::Image::LazyImageRotationAnimationFactory.is_a?(Class)
            

            define_method(:setInitialScale) do |scaleProperties|
                scaleProperties1 = ::Org::Allbinary::Media::ScaleProperties.new()
                scaleProperties1.shouldScale = scaleProperties.shouldScale
                scaleProperties1.scaleX = (scaleProperties.scaleX * 116).java_div(100)
                scaleProperties1.scaleY = (scaleProperties.scaleY * 116).java_div(100)
                scaleProperties1.scaleWidth = (scaleProperties.scaleWidth * 116).java_div(100)
                scaleProperties1.scaleHeight = (scaleProperties.scaleHeight * 116).java_div(100)
                self.class.superclass.java_super_method(:setInitialScale, 1).bind(self).call(scaleProperties1)
            end
            java_overload :setInitialScale, 1
        end.new(1, 4, ::Org::Allbinary::Animation::Image::AllBinaryJ2SEImageRotationAnimationFactory.new(_BackgroundImageArray[0], _BackgroundImageArray[0].getWidth(), _BackgroundImageArray[0].getHeight(), @angleIncrement, ::Org::Allbinary::Animation::IndexedAnimationBehaviorFactory.new(1, 1000), true))]
        _BackgroundProceduralAnimationInterfaceFactoryInterfaceArray = Array.new(0, nil)
        self.add(@specialAnimationResources.BACKGROUND_ANIMATION_NAME, ::Org::Allbinary::Animation::AnimationInterfaceFactoryInterfaceComposite.new(_BackgroundAnimationInterfaceFactoryInterfaceArray))
        self.add(@specialAnimationResources.BACKGROUND_PROCEDURAL_ANIMATION_NAME, ::Org::Allbinary::Animation::BaseAnimationInterfaceFactoryInterfaceComposite.new(_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray))
        _BackgroundLayerInfo = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(0, 0), 1000, 600)
        self.addRectangle(@specialAnimationResources.BACKGROUND_RECTANGLE_NAME, _BackgroundLayerInfo)
        rectangleArrayOfArrays = Array.new(1) { Array.new(360, nil) }
        autoScale = 1.0
        newX = ((_BackgroundLayerInfo.getWidth() * 1.44 - _BackgroundLayerInfo.getWidth())).java_div(2)
        newY = ((_BackgroundLayerInfo.getHeight() * 1.44 - _BackgroundLayerInfo.getHeight())).java_div(2)
        _BackgroundRotationCollisionMask = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(((newX * 3.0 * autoScale)).java_d2i, ((newY * 3.0 * autoScale)).java_d2i), (((_BackgroundLayerInfo.getWidth() * 3 * autoScale)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }), (((_BackgroundLayerInfo.getHeight() * 3 * autoScale)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
        index2 = 0
        while index2 &lt; 1
            index = 0
            while index &lt; 360
                rectangleArrayOfArrays[index2][index] = _BackgroundRotationCollisionMask
                index += 1
            end
            index2 += 1
        end
        self.addRectangleArrayOfArrays(@specialAnimationResources.BACKGROUND_ANIMATION_NAME, rectangleArrayOfArrays)
    end
    java_overload :addBackgroundSpriteAnimations, 1, -&gt; { [::Org::Allbinary::Image::ImageCache] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Image::ImageCache)) end
    

    # throws Exception
    def addBulletSpriteAnimations(imageCache)
        _BulletImageArray = imageCache.getHashtableP().get(@specialAnimationResources.BULLET_IMAGE_ARRAY_NAME)
        if (_BulletImageArray).equal?(nil)
            raise StandardError.new("BulletImageArray was null (This happens 1 time during the initial loading)")
        else
            @logUtil.putF("BulletImageArray found", self, @commonStrings.INIT)
        end
        _BulletAnimationInterfaceFactoryInterfaceArray = [::Org::Allbinary::Animation::Image::LazyImageRotationAnimationFactory.new(1, 5, ::Org::Allbinary::Animation::Image::AllBinaryJ2SEImageRotationAnimationFactory.new(_BulletImageArray[0], _BulletImageArray[0].getWidth(), _BulletImageArray[0].getHeight(), @angleIncrement, ::Org::Allbinary::Animation::IndexedAnimationBehaviorFactory.new(1, 1000), true))]
        _BulletProceduralAnimationInterfaceFactoryInterfaceArray = Array.new(0, nil)
        self.add(@specialAnimationResources.BULLET_ANIMATION_NAME, ::Org::Allbinary::Animation::AnimationInterfaceFactoryInterfaceComposite.new(_BulletAnimationInterfaceFactoryInterfaceArray))
        self.add(@specialAnimationResources.BULLET_PROCEDURAL_ANIMATION_NAME, ::Org::Allbinary::Animation::BaseAnimationInterfaceFactoryInterfaceComposite.new(_BulletProceduralAnimationInterfaceFactoryInterfaceArray))
        _BulletLayerInfo = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(0, 0), _BulletImageArray[0].getHeight(), _BulletImageArray[0].getHeight())
        self.addRectangle(@specialAnimationResources.BULLET_RECTANGLE_NAME, _BulletLayerInfo)
        rectangleArrayOfArrays = Array.new(1) { Array.new(360, nil) }
        hackScale = @scale
        _Bullet1CollisionMask = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(((0.0 * hackScale)).java_d2i, ((0.0 * hackScale)).java_d2i), ((((8 - 0)).to_f * hackScale)).java_d2i, ((((8 - 0)).to_f * hackScale)).java_d2i)
        index2 = 0
        while index2 &lt; 1
            index = 0
            while index &lt; 360
                rectangleArrayOfArrays[index2][index] = _Bullet1CollisionMask
                index += 1
            end
            index2 += 1
        end
        self.addRectangleArrayOfArrays(@specialAnimationResources.BULLET_ANIMATION_NAME, rectangleArrayOfArrays)
    end
    java_overload :addBulletSpriteAnimations, 1, -&gt; { [::Org::Allbinary::Image::ImageCache] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Image::ImageCache)) end
    

    # throws Exception
    def addLeftSpriteAnimations(imageCache)
        _LeftImageArray = imageCache.getHashtableP().get(@specialAnimationResources.LEFT_IMAGE_ARRAY_NAME)
        if (_LeftImageArray).equal?(nil)
            raise StandardError.new("LeftImageArray was null (This happens 1 time during the initial loading)")
        else
            @logUtil.putF("LeftImageArray found", self, @commonStrings.INIT)
        end
        _LeftAnimationInterfaceFactoryInterfaceArray = [::Org::Allbinary::Animation::Image::LazyImageRotationAnimationFactory.new(1, 6, ::Org::Allbinary::Animation::Image::AllBinaryJ2SEImageRotationAnimationFactory.new(_LeftImageArray[0], _LeftImageArray[0].getWidth(), _LeftImageArray[0].getHeight(), @angleIncrement, ::Org::Allbinary::Animation::IndexedAnimationBehaviorFactory.new(1, 1000), true))]
        _LeftProceduralAnimationInterfaceFactoryInterfaceArray = Array.new(0, nil)
        self.add(@specialAnimationResources.LEFT_ANIMATION_NAME, ::Org::Allbinary::Animation::AnimationInterfaceFactoryInterfaceComposite.new(_LeftAnimationInterfaceFactoryInterfaceArray))
        self.add(@specialAnimationResources.LEFT_PROCEDURAL_ANIMATION_NAME, ::Org::Allbinary::Animation::BaseAnimationInterfaceFactoryInterfaceComposite.new(_LeftProceduralAnimationInterfaceFactoryInterfaceArray))
        _LeftLayerInfo = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(0, 0), 128, 128)
        self.addRectangle(@specialAnimationResources.LEFT_RECTANGLE_NAME, _LeftLayerInfo)
        rectangleArrayOfArrays = Array.new(1) { Array.new(360, nil) }
        autoScale = 1.0
        newX = ((_LeftLayerInfo.getWidth() * 1.44 - _LeftLayerInfo.getWidth())).java_div(2)
        newY = ((_LeftLayerInfo.getHeight() * 1.44 - _LeftLayerInfo.getHeight())).java_div(2)
        _LeftRotationCollisionMask = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(((newX * 3.0 * autoScale)).java_d2i, ((newY * 3.0 * autoScale)).java_d2i), (((_LeftLayerInfo.getWidth() * 3 * autoScale)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }), (((_LeftLayerInfo.getHeight() * 3 * autoScale)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        index2 = 0
        while index2 &lt; 1
            index = 0
            while index &lt; 360
                rectangleArrayOfArrays[index2][index] = _LeftRotationCollisionMask
                index += 1
            end
            index2 += 1
        end
        self.addRectangleArrayOfArrays(@specialAnimationResources.LEFT_ANIMATION_NAME, rectangleArrayOfArrays)
    end
    java_overload :addLeftSpriteAnimations, 1, -&gt; { [::Org::Allbinary::Image::ImageCache] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Image::ImageCache)) end
    

    # throws Exception
    def addRightSpriteAnimations(imageCache)
        _RightImageArray = imageCache.getHashtableP().get(@specialAnimationResources.RIGHT_IMAGE_ARRAY_NAME)
        if (_RightImageArray).equal?(nil)
            raise StandardError.new("RightImageArray was null (This happens 1 time during the initial loading)")
        else
            @logUtil.putF("RightImageArray found", self, @commonStrings.INIT)
        end
        _RightAnimationInterfaceFactoryInterfaceArray = [::Org::Allbinary::Animation::Image::LazyImageRotationAnimationFactory.new(1, 7, ::Org::Allbinary::Animation::Image::AllBinaryJ2SEImageRotationAnimationFactory.new(_RightImageArray[0], _RightImageArray[0].getWidth(), _RightImageArray[0].getHeight(), @angleIncrement, ::Org::Allbinary::Animation::IndexedAnimationBehaviorFactory.new(1, 1000), true))]
        _RightProceduralAnimationInterfaceFactoryInterfaceArray = Array.new(0, nil)
        self.add(@specialAnimationResources.RIGHT_ANIMATION_NAME, ::Org::Allbinary::Animation::AnimationInterfaceFactoryInterfaceComposite.new(_RightAnimationInterfaceFactoryInterfaceArray))
        self.add(@specialAnimationResources.RIGHT_PROCEDURAL_ANIMATION_NAME, ::Org::Allbinary::Animation::BaseAnimationInterfaceFactoryInterfaceComposite.new(_RightProceduralAnimationInterfaceFactoryInterfaceArray))
        _RightLayerInfo = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(0, 0), 128, 128)
        self.addRectangle(@specialAnimationResources.RIGHT_RECTANGLE_NAME, _RightLayerInfo)
        rectangleArrayOfArrays = Array.new(1) { Array.new(360, nil) }
        hackScale = @scale
        _Right1CollisionMask = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(((0.0 * hackScale)).java_d2i, ((0.0 * hackScale)).java_d2i), ((((512 - 0)).to_f * hackScale)).java_d2i, ((((512 - 0)).to_f * hackScale)).java_d2i)
        index2 = 0
        while index2 &lt; 1
            index = 0
            while index &lt; 360
                rectangleArrayOfArrays[index2][index] = _Right1CollisionMask
                index += 1
            end
            index2 += 1
        end
        self.addRectangleArrayOfArrays(@specialAnimationResources.RIGHT_ANIMATION_NAME, rectangleArrayOfArrays)
    end
    java_overload :addRightSpriteAnimations, 1, -&gt; { [::Org::Allbinary::Image::ImageCache] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Image::ImageCache)) end
    

    # throws Exception
    def addFireSpriteAnimations(imageCache)
        _FireImageArray = imageCache.getHashtableP().get(@specialAnimationResources.FIRE_IMAGE_ARRAY_NAME)
        if (_FireImageArray).equal?(nil)
            raise StandardError.new("FireImageArray was null (This happens 1 time during the initial loading)")
        else
            @logUtil.putF("FireImageArray found", self, @commonStrings.INIT)
        end
        _FireAnimationInterfaceFactoryInterfaceArray = [::Org::Allbinary::Animation::Image::LazyImageRotationAnimationFactory.new(1, 8, ::Org::Allbinary::Animation::Image::AllBinaryJ2SEImageRotationAnimationFactory.new(_FireImageArray[0], _FireImageArray[0].getWidth(), _FireImageArray[0].getHeight(), @angleIncrement, ::Org::Allbinary::Animation::IndexedAnimationBehaviorFactory.new(1, 1000), true))]
        _FireProceduralAnimationInterfaceFactoryInterfaceArray = Array.new(0, nil)
        self.add(@specialAnimationResources.FIRE_ANIMATION_NAME, ::Org::Allbinary::Animation::AnimationInterfaceFactoryInterfaceComposite.new(_FireAnimationInterfaceFactoryInterfaceArray))
        self.add(@specialAnimationResources.FIRE_PROCEDURAL_ANIMATION_NAME, ::Org::Allbinary::Animation::BaseAnimationInterfaceFactoryInterfaceComposite.new(_FireProceduralAnimationInterfaceFactoryInterfaceArray))
        _FireLayerInfo = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(0, 0), 128, 128)
        self.addRectangle(@specialAnimationResources.FIRE_RECTANGLE_NAME, _FireLayerInfo)
        rectangleArrayOfArrays = Array.new(1) { Array.new(360, nil) }
        autoScale = 1.0
        newX = ((_FireLayerInfo.getWidth() * 1.44 - _FireLayerInfo.getWidth())).java_div(2)
        newY = ((_FireLayerInfo.getHeight() * 1.44 - _FireLayerInfo.getHeight())).java_div(2)
        _FireRotationCollisionMask = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(((newX * 3.0 * autoScale)).java_d2i, ((newY * 3.0 * autoScale)).java_d2i), (((_FireLayerInfo.getWidth() * 3 * autoScale)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }), (((_FireLayerInfo.getHeight() * 3 * autoScale)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
        index2 = 0
        while index2 &lt; 1
            index = 0
            while index &lt; 360
                rectangleArrayOfArrays[index2][index] = _FireRotationCollisionMask
                index += 1
            end
            index2 += 1
        end
        self.addRectangleArrayOfArrays(@specialAnimationResources.FIRE_ANIMATION_NAME, rectangleArrayOfArrays)
    end
    java_overload :addFireSpriteAnimations, 1, -&gt; { [::Org::Allbinary::Image::ImageCache] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Image::ImageCache)) end
    

    # throws Exception
    def addScoreTEXTTextObjectAnimations(imageCache)
        _ScoreTEXTTextAnimationSize = ((20 * 3).java_div(2))
        _ScoreTEXTAnimationInterfaceFactoryInterfaceArray = [::Org::Allbinary::Animation::Text::CustomTextAnimationFactory.new("SCORE:", _ScoreTEXTTextAnimationSize, ::Org::Allbinary::Animation::AnimationBehaviorFactory.getInstance())]
        _ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray = Array.new(0, nil)
        self.add(@specialAnimationResources.SCORETEXT_ANIMATION_NAME, ::Org::Allbinary::Animation::AnimationInterfaceFactoryInterfaceComposite.new(_ScoreTEXTAnimationInterfaceFactoryInterfaceArray))
        self.add(@specialAnimationResources.SCORETEXT_PROCEDURAL_ANIMATION_NAME, ::Org::Allbinary::Animation::BaseAnimationInterfaceFactoryInterfaceComposite.new(_ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray))
        _ScoreTEXTLayerInfo = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(0, 0), ((((_ScoreTEXTTextAnimationSize * (12 - 1)) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), _ScoreTEXTTextAnimationSize)
        self.addRectangle(@specialAnimationResources.SCORETEXT_RECTANGLE_NAME, _ScoreTEXTLayerInfo)
    end
    java_overload :addScoreTEXTTextObjectAnimations, 1, -&gt; { [::Org::Allbinary::Image::ImageCache] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Image::ImageCache)) end
    

    # throws Exception
    def addScoreNUMTextObjectAnimations(imageCache)
        _ScoreNUMTextAnimationSize = ((20 * 3).java_div(2))
        _ScoreNUMAnimationInterfaceFactoryInterfaceArray = [::Org::Allbinary::Animation::Text::CustomTextAnimationFactory.new("00000", _ScoreNUMTextAnimationSize, ::Org::Allbinary::Animation::AnimationBehaviorFactory.getInstance())]
        _ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray = Array.new(0, nil)
        self.add(@specialAnimationResources.SCORENUM_ANIMATION_NAME, ::Org::Allbinary::Animation::AnimationInterfaceFactoryInterfaceComposite.new(_ScoreNUMAnimationInterfaceFactoryInterfaceArray))
        self.add(@specialAnimationResources.SCORENUM_PROCEDURAL_ANIMATION_NAME, ::Org::Allbinary::Animation::BaseAnimationInterfaceFactoryInterfaceComposite.new(_ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray))
        _ScoreNUMLayerInfo = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(0, 0), ((((_ScoreNUMTextAnimationSize * (12 - 1)) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), _ScoreNUMTextAnimationSize)
        self.addRectangle(@specialAnimationResources.SCORENUM_RECTANGLE_NAME, _ScoreNUMLayerInfo)
    end
    java_overload :addScoreNUMTextObjectAnimations, 1, -&gt; { [::Org::Allbinary::Image::ImageCache] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Image::ImageCache)) end
    

    # throws Exception
    def addUFOSpriteAnimations(imageCache)
        _UFOImageArray = imageCache.getHashtableP().get(@specialAnimationResources.UFO_IMAGE_ARRAY_NAME)
        if (_UFOImageArray).equal?(nil)
            raise StandardError.new("UFOImageArray was null (This happens 1 time during the initial loading)")
        else
            @logUtil.putF("UFOImageArray found", self, @commonStrings.INIT)
        end
        _UFOAnimationInterfaceFactoryInterfaceArray = [::Org::Allbinary::Animation::Image::LazyImageRotationAnimationFactory.new(1, 11, ::Org::Allbinary::Animation::Image::AllBinaryJ2SEImageRotationAnimationFactory.new(_UFOImageArray[0], _UFOImageArray[0].getWidth(), _UFOImageArray[0].getHeight(), @angleIncrement, ::Org::Allbinary::Animation::IndexedAnimationBehaviorFactory.new(1, 1000), true))]
        _UFOProceduralAnimationInterfaceFactoryInterfaceArray = Array.new(0, nil)
        self.add(@specialAnimationResources.UFO_ANIMATION_NAME, ::Org::Allbinary::Animation::AnimationInterfaceFactoryInterfaceComposite.new(_UFOAnimationInterfaceFactoryInterfaceArray))
        self.add(@specialAnimationResources.UFO_PROCEDURAL_ANIMATION_NAME, ::Org::Allbinary::Animation::BaseAnimationInterfaceFactoryInterfaceComposite.new(_UFOProceduralAnimationInterfaceFactoryInterfaceArray))
        _UFOLayerInfo = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(0, 0), _UFOImageArray[0].getHeight(), _UFOImageArray[0].getHeight())
        self.addRectangle(@specialAnimationResources.UFO_RECTANGLE_NAME, _UFOLayerInfo)
        rectangleArrayOfArrays = Array.new(1) { Array.new(360, nil) }
        hackScale = @scale
        _UFO1CollisionMask = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(((0.0 * hackScale)).java_d2i, ((0.0 * hackScale)).java_d2i), ((((64 - 0)).to_f * hackScale)).java_d2i, ((((64 - 0)).to_f * hackScale)).java_d2i)
        index2 = 0
        while index2 &lt; 1
            index = 0
            while index &lt; 360
                rectangleArrayOfArrays[index2][index] = _UFO1CollisionMask
                index += 1
            end
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            index2 += 1
        end
        self.addRectangleArrayOfArrays(@specialAnimationResources.UFO_ANIMATION_NAME, rectangleArrayOfArrays)
    end
    java_overload :addUFOSpriteAnimations, 1, -&gt; { [::Org::Allbinary::Image::ImageCache] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Image::ImageCache)) end
    

    # throws Exception
    def addBombSpriteAnimations(imageCache)
        _BombImageArray = imageCache.getHashtableP().get(@specialAnimationResources.BOMB_IMAGE_ARRAY_NAME)
        if (_BombImageArray).equal?(nil)
            raise StandardError.new("BombImageArray was null (This happens 1 time during the initial loading)")
        else
            @logUtil.putF("BombImageArray found", self, @commonStrings.INIT)
        end
        _BombAnimationInterfaceFactoryInterfaceArray = [::Org::Allbinary::Animation::Image::LazyImageRotationAnimationFactory.new(1, 12, ::Org::Allbinary::Animation::Image::AllBinaryJ2SEImageRotationAnimationFactory.new(_BombImageArray[0], _BombImageArray[0].getWidth(), _BombImageArray[0].getHeight(), @angleIncrement, ::Org::Allbinary::Animation::IndexedAnimationBehaviorFactory.new(1, 1000), true))]
        _BombProceduralAnimationInterfaceFactoryInterfaceArray = Array.new(0, nil)
        self.add(@specialAnimationResources.BOMB_ANIMATION_NAME, ::Org::Allbinary::Animation::AnimationInterfaceFactoryInterfaceComposite.new(_BombAnimationInterfaceFactoryInterfaceArray))
        self.add(@specialAnimationResources.BOMB_PROCEDURAL_ANIMATION_NAME, ::Org::Allbinary::Animation::BaseAnimationInterfaceFactoryInterfaceComposite.new(_BombProceduralAnimationInterfaceFactoryInterfaceArray))
        _BombLayerInfo = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(0, 0), _BombImageArray[0].getHeight(), _BombImageArray[0].getHeight())
        self.addRectangle(@specialAnimationResources.BOMB_RECTANGLE_NAME, _BombLayerInfo)
        rectangleArrayOfArrays = Array.new(1) { Array.new(360, nil) }
        hackScale = @scale
        _Bomb1CollisionMask = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(((0.0 * hackScale)).java_d2i, ((0.0 * hackScale)).java_d2i), ((((16 - 0)).to_f * hackScale)).java_d2i, ((((16 - 0)).to_f * hackScale)).java_d2i)
        index2 = 0
        while index2 &lt; 1
            index = 0
            while index &lt; 360
                rectangleArrayOfArrays[index2][index] = _Bomb1CollisionMask
                index += 1
            end
            index2 += 1
        end
        self.addRectangleArrayOfArrays(@specialAnimationResources.BOMB_ANIMATION_NAME, rectangleArrayOfArrays)
    end
    java_overload :addBombSpriteAnimations, 1, -&gt; { [::Org::Allbinary::Image::ImageCache] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Image::ImageCache)) end
    

    # throws Exception
    def addCountTextObjectAnimations(imageCache)
        _CountTextAnimationSize = ((20 * 3).java_div(2))
        _CountAnimationInterfaceFactoryInterfaceArray = [::Org::Allbinary::Animation::Text::CustomTextAnimationFactory.new("24", _CountTextAnimationSize, ::Org::Allbinary::Animation::AnimationBehaviorFactory.getInstance())]
        _CountProceduralAnimationInterfaceFactoryInterfaceArray = Array.new(0, nil)
        self.add(@specialAnimationResources.COUNT_ANIMATION_NAME, ::Org::Allbinary::Animation::AnimationInterfaceFactoryInterfaceComposite.new(_CountAnimationInterfaceFactoryInterfaceArray))
        self.add(@specialAnimationResources.COUNT_PROCEDURAL_ANIMATION_NAME, ::Org::Allbinary::Animation::BaseAnimationInterfaceFactoryInterfaceComposite.new(_CountProceduralAnimationInterfaceFactoryInterfaceArray))
        _CountLayerInfo = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(0, 0), ((((_CountTextAnimationSize * (12 - 1)) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), _CountTextAnimationSize)
        self.addRectangle(@specialAnimationResources.COUNT_RECTANGLE_NAME, _CountLayerInfo)
    end
    java_overload :addCountTextObjectAnimations, 1, -&gt; { [::Org::Allbinary::Image::ImageCache] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Image::ImageCache)) end
    

    # throws Exception
    def addBombTextNUMTextObjectAnimations(imageCache)
        _BombTextNUMTextAnimationSize = ((20 * 3).java_div(2))
        _BombTextNUMAnimationInterfaceFactoryInterfaceArray = [::Org::Allbinary::Animation::Text::CustomTextAnimationFactory.new("Text", _BombTextNUMTextAnimationSize, ::Org::Allbinary::Animation::AnimationBehaviorFactory.getInstance())]
        _BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray = Array.new(0, nil)
        self.add(@specialAnimationResources.BOMBTEXTNUM_ANIMATION_NAME, ::Org::Allbinary::Animation::AnimationInterfaceFactoryInterfaceComposite.new(_BombTextNUMAnimationInterfaceFactoryInterfaceArray))
        self.add(@specialAnimationResources.BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME, ::Org::Allbinary::Animation::BaseAnimationInterfaceFactoryInterfaceComposite.new(_BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray))
        _BombTextNUMLayerInfo = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(0, 0), ((((_BombTextNUMTextAnimationSize * (12 - 1)) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), _BombTextNUMTextAnimationSize)
        self.addRectangle(@specialAnimationResources.BOMBTEXTNUM_RECTANGLE_NAME, _BombTextNUMLayerInfo)
    end
    java_overload :addBombTextNUMTextObjectAnimations, 1, -&gt; { [::Org::Allbinary::Image::ImageCache] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Image::ImageCache)) end
    

    # throws Exception
    def addBaseSpriteAnimations(imageCache)
        _BaseImageArray = imageCache.getHashtableP().get(@specialAnimationResources.BASE_IMAGE_ARRAY_NAME)
        if (_BaseImageArray).equal?(nil)
            raise StandardError.new("BaseImageArray was null (This happens 1 time during the initial loading)")
        else
            @logUtil.putF("BaseImageArray found", self, @commonStrings.INIT)
        end
        _BaseAnimationInterfaceFactoryInterfaceArray = [::Org::Allbinary::Animation::Image::LazyImageRotationAnimationFactory.new(1, 15, ::Org::Allbinary::Animation::Image::AllBinaryJ2SEImageRotationAnimationFactory.new(_BaseImageArray[0], _BaseImageArray[0].getWidth(), _BaseImageArray[0].getHeight(), @angleIncrement, ::Org::Allbinary::Animation::IndexedAnimationBehaviorFactory.new(1, 1000), true))]
        _BaseProceduralAnimationInterfaceFactoryInterfaceArray = Array.new(0, nil)
        self.add(@specialAnimationResources.BASE_ANIMATION_NAME, ::Org::Allbinary::Animation::AnimationInterfaceFactoryInterfaceComposite.new(_BaseAnimationInterfaceFactoryInterfaceArray))
        self.add(@specialAnimationResources.BASE_PROCEDURAL_ANIMATION_NAME, ::Org::Allbinary::Animation::BaseAnimationInterfaceFactoryInterfaceComposite.new(_BaseProceduralAnimationInterfaceFactoryInterfaceArray))
        _BaseLayerInfo = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(0, 0), _BaseImageArray[0].getHeight(), _BaseImageArray[0].getHeight())
        self.addRectangle(@specialAnimationResources.BASE_RECTANGLE_NAME, _BaseLayerInfo)
        rectangleArrayOfArrays = Array.new(1) { Array.new(360, nil) }
        hackScale = @scale
        _Base1CollisionMask = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(((0.0 * hackScale)).java_d2i, ((0.0 * hackScale)).java_d2i), ((((5 - 0)).to_f * hackScale)).java_d2i, ((((8 - 0)).to_f * hackScale)).java_d2i)
        index2 = 0
        while index2 &lt; 1
            index = 0
            while index &lt; 360
                rectangleArrayOfArrays[index2][index] = _Base1CollisionMask
                index += 1
            end
            index2 += 1
        end
        self.addRectangleArrayOfArrays(@specialAnimationResources.BASE_ANIMATION_NAME, rectangleArrayOfArrays)
    end
    java_overload :addBaseSpriteAnimations, 1, -&gt; { [::Org::Allbinary::Image::ImageCache] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Image::ImageCache)) end
    

    def isLoadingLevel(level)
        if level == ::Org::Allbinary::Game::Resource::ResourceLoadingLevelFactory.getInstance().LOAD_GAME.getLevel()
            return true
        else
            return GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.superclass.java_super_method(:isLoadingLevel, 1).bind(self).call(level)
        end
    end
    java_overload :isLoadingLevel, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def isFeature()
        features = ::Org::Allbinary::Game::Configuration::Feature::Features.getInstance()
        if features.isFeature(::Org::Allbinary::Game::Configuration::Feature::GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) &amp;&amp; features.isFeature(::Org::Allbinary::Game::Configuration::Feature::GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; !(features.isDefault(::Org::Allbinary::Graphics::Opengles::OpenGLFeatureFactory.getInstance().OPENGL))
            return true
        else
            return false
        end
    end
    java_overload :isFeature, 0
    

    # throws Exception
    def addRectangles()
    end
    java_overload :addRectangles, 0
end

module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Font, "javax/microedition/lcdui/Font" unless const_defined?(:Font, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehaviorFactory, "org/allbinary/animation/AnimationBehaviorFactory" unless const_defined?(:AnimationBehaviorFactory, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationInterfaceFactoryInterface, "org/allbinary/animation/AnimationInterfaceFactoryInterface" unless const_defined?(:AnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationInterfaceFactoryInterfaceComposite, "org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite" unless const_defined?(:AnimationInterfaceFactoryInterfaceComposite, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :BaseAnimationInterfaceFactoryInterfaceComposite, "org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite" unless const_defined?(:BaseAnimationInterfaceFactoryInterfaceComposite, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :IndexedAnimationBehaviorFactory, "org/allbinary/animation/IndexedAnimationBehaviorFactory" unless const_defined?(:IndexedAnimationBehaviorFactory, false); end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>module ::Org; module Allbinary; module Animation; autoload :NullRotationAnimationFactory, "org/allbinary/animation/NullRotationAnimationFactory" unless const_defined?(:NullRotationAnimationFactory, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :ProceduralAnimationInterfaceFactoryInterface, "org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface" unless const_defined?(:ProceduralAnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :BasicAnimationInterfaceFactoryInterface, "org/allbinary/animation/BasicAnimationInterfaceFactoryInterface" unless const_defined?(:BasicAnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; module Compound; autoload :SliderAnimationInterfaceFactory, "org/allbinary/animation/compound/SliderAnimationInterfaceFactory" unless const_defined?(:SliderAnimationInterfaceFactory, false); end; end; end; end
module ::Org; module Allbinary; module Animation; module Compound; autoload :SimultaneousCompoundIndexedAnimationInterfaceFactory, "org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimationInterfaceFactory" unless const_defined?(:SimultaneousCompoundIndexedAnimationInterfaceFactory, false); end; end; end; end
module ::Org; module Allbinary; module Animation; module Image; autoload :LazyImageRotationAnimationFactory, "org/allbinary/animation/image/LazyImageRotationAnimationFactory" unless const_defined?(:LazyImageRotationAnimationFactory, false); end; end; end; end
module ::Org; module Allbinary; module Animation; module Image; autoload :AllBinaryJ2SEImageRotationAnimationFactory, "org/allbinary/animation/image/AllBinaryJ2SEImageRotationAnimationFactory" unless const_defined?(:AllBinaryJ2SEImageRotationAnimationFactory, false); end; end; end; end
module ::Org; module Allbinary; module Animation; module Image; module Sprite; autoload :OneRowSpriteIndexedAnimationFactory, "org/allbinary/animation/image/sprite/OneRowSpriteIndexedAnimationFactory" unless const_defined?(:OneRowSpriteIndexedAnimationFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Animation; module Text; autoload :CustomTextAnimationFactory, "org/allbinary/animation/text/CustomTextAnimationFactory" unless const_defined?(:CustomTextAnimationFactory, false); end; end; end; end
module ::Org; module Allbinary; module Animation; module Text; autoload :CustomTextBoxIndexedAnimationFactory, "org/allbinary/animation/text/CustomTextBoxIndexedAnimationFactory" unless const_defined?(:CustomTextBoxIndexedAnimationFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD0LayoutUtil, "org/allbinary/game/canvas/GD0LayoutUtil" unless const_defined?(:GD0LayoutUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD0SpecialAnimationResources, "org/allbinary/game/canvas/GD0SpecialAnimationResources" unless const_defined?(:GD0SpecialAnimationResources, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Resource; autoload :ResourceLoadingLevelFactory, "org/allbinary/game/resource/ResourceLoadingLevelFactory" unless const_defined?(:ResourceLoadingLevelFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Opengles; autoload :OpenGLFeatureFactory, "org/allbinary/graphics/opengles/OpenGLFeatureFactory" unless const_defined?(:OpenGLFeatureFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :Features, "org/allbinary/game/configuration/feature/Features" unless const_defined?(:Features, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :GraphicsFeatureFactory, "org/allbinary/game/configuration/feature/GraphicsFeatureFactory" unless const_defined?(:GraphicsFeatureFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :GDConditionWithGroupActions, "org/allbinary/game/layer/special/GDConditionWithGroupActions" unless const_defined?(:GDConditionWithGroupActions, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Image; autoload :ImageCache, "org/allbinary/image/ImageCache" unless const_defined?(:ImageCache, false); end; end; end
module ::Org; module Allbinary; module Image; autoload :ImageCacheFactory, "org/allbinary/image/ImageCacheFactory" unless const_defined?(:ImageCacheFactory, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :PrimitiveIntUtil, "org/allbinary/logic/math/PrimitiveIntUtil" unless const_defined?(:PrimitiveIntUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogFactory, "org/allbinary/logic/communication/log/LogFactory" unless const_defined?(:LogFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Media; autoload :ScaleProperties, "org/allbinary/media/ScaleProperties" unless const_defined?(:ScaleProperties, false); end; end; end
module ::Org; module Allbinary; module Logic; autoload :StdUtil, "org/allbinary/logic/StdUtil" unless const_defined?(:StdUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ABHashtable, "org/allbinary/util/ABHashtable" unless const_defined?(:ABHashtable, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
autoload :GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "org/allbinary/animation/image/GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" unless const_defined?(:GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, false)

end; end; end; end

</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>#instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.animation.image

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory"

module ::Org; module Allbinary; module Animation; module Image

class GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory &lt; ::Org::Allbinary::Animation::Resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory
    attr_accessor :stringUtil, :pointFactory, :specialAnimationResources, :scale, :halfScale, :scaleTouchButtons, :animationScale, :NaN, :angleIncrement, :sequenceArray

    def jfields_org_allbinary_animation_image_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
        @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        @pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
        @specialAnimationResources = ::Org::Allbinary::Game::Canvas::GD1SpecialAnimationResources.getInstance()
        @scale = ::Org::Allbinary::Game::Canvas::GD1LayoutUtil.getInstance().scale
        @halfScale = (@scale) / 2.0
        @scaleTouchButtons = ::Org::Allbinary::Game::Layout::GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
        @animationScale = 1
        @NaN = 0
        @angleIncrement = 1
        @sequenceArray = [-1]
    end
    

    def initialize()
        super("Game Image Animations", ::Org::Allbinary::Logic::StdUtil.getInstance().createHashtable(), ::Org::Allbinary::Logic::StdUtil.getInstance().createHashtable(), ::Org::Allbinary::Logic::StdUtil.getInstance().createHashtable())
        jfields_org_allbinary_animation_image_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
    end
    

    # throws Exception
    def init_j1(level)
        self.init(::Org::Allbinary::Image::ImageCacheFactory.getInstance(), level)
    end
    

    # throws Exception
    def init_j2(imageCache, level)
        if self.isInitialized()
            return
        end
        begin
            gameTickDisplayInfoSingleton = ::Org::Allbinary::Graphics::Displayable::GameTickDisplayInfoSingleton.getInstance()
            self.addBackgroundSpriteAnimations(imageCache)
            self.addTitleTextObjectAnimations(imageCache)
            self.addInstruction1TextObjectAnimations(imageCache)
            self.addInstruction2TextObjectAnimations(imageCache)
            self.addInstruction1bTextObjectAnimations(imageCache)
            GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.new(self.getHashtable(), self.getRectangleHashtable(), self.getRectangleArrayOfArraysHashtable()).init(-1)
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.CONSTRUCTOR, e)
        end
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.superclass.java_super_method(:init, 1).bind(self).call(level)
    end
    java_overload_classes(:init_j2) { [::Org::Allbinary::Image::ImageCache, nil] }

    def init(*java_overload_args)
        return init_j1(*java_overload_args) if java_overload_args.length == 1
        return init_j2(*java_overload_args) if java_overload_args.length == 2
        return super(*java_overload_args) if defined?(super)
    
        raise ArgumentError, "No method init takes #{java_overload_args.length} arguments"
    end
    

    # throws Exception
    def addBackgroundSpriteAnimations(imageCache)
        _BackgroundImageArray = imageCache.getHashtableP().get(@specialAnimationResources.BACKGROUND_IMAGE_ARRAY_NAME)
        if (_BackgroundImageArray).equal?(nil)
            raise StandardError.new("BackgroundImageArray was null (This happens 1 time during the initial loading)")
        else
            @logUtil.putF("BackgroundImageArray found", self, @commonStrings.INIT)
        end
        _BackgroundAnimationInterfaceFactoryInterfaceArray = [Class.new(::Org::Allbinary::Animation::Image::LazyImageRotationAnimationFactory.is_a?(Class) ? ::Org::Allbinary::Animation::Image::LazyImageRotationAnimationFactory : Object) do
            include(::Org::Allbinary::Animation::Image::LazyImageRotationAnimationFactory) unless ::Org::Allbinary::Animation::Image::LazyImageRotationAnimationFactory.is_a?(Class)
            

            define_method(:setInitialScale) do |scaleProperties|
                scaleProperties1 = ::Org::Allbinary::Media::ScaleProperties.new()
                scaleProperties1.shouldScale = scaleProperties.shouldScale
                scaleProperties1.scaleX = (scaleProperties.scaleX * 116).java_div(100)
                scaleProperties1.scaleY = (scaleProperties.scaleY * 116).java_div(100)
                scaleProperties1.scaleWidth = (scaleProperties.scaleWidth * 116).java_div(100)
                scaleProperties1.scaleHeight = (scaleProperties.scaleHeight * 116).java_div(100)
                self.class.superclass.java_super_method(:setInitialScale, 1).bind(self).call(scaleProperties1)
            end
            java_overload :setInitialScale, 1
        end.new(2, 0, ::Org::Allbinary::Animation::Image::AllBinaryJ2SEImageRotationAnimationFactory.new(_BackgroundImageArray[0], _BackgroundImageArray[0].getWidth(), _BackgroundImageArray[0].getHeight(), @angleIncrement, ::Org::Allbinary::Animation::IndexedAnimationBehaviorFactory.new(1, 1000), true))]
        _BackgroundProceduralAnimationInterfaceFactoryInterfaceArray = Array.new(0, nil)
        self.add(@specialAnimationResources.BACKGROUND_ANIMATION_NAME, ::Org::Allbinary::Animation::AnimationInterfaceFactoryInterfaceComposite.new(_BackgroundAnimationInterfaceFactoryInterfaceArray))
        self.add(@specialAnimationResources.BACKGROUND_PROCEDURAL_ANIMATION_NAME, ::Org::Allbinary::Animation::BaseAnimationInterfaceFactoryInterfaceComposite.new(_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray))
        _BackgroundLayerInfo = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(0, 0), 1077, 557)
        self.addRectangle(@specialAnimationResources.BACKGROUND_RECTANGLE_NAME, _BackgroundLayerInfo)
        rectangleArrayOfArrays = Array.new(1) { Array.new(360, nil) }
        hackScale = @scale
        _Background1CollisionMask = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(((0.0 * hackScale)).java_d2i, ((0.0 * hackScale)).java_d2i), ((((2250 - 0)).to_f * hackScale)).java_d2i, ((((1500 - 0)).to_f * hackScale)).java_d2i)
        index2 = 0
        while index2 &lt; 1
            index = 0
            while index &lt; 360
                rectangleArrayOfArrays[index2][index] = _Background1CollisionMask
                index += 1
            end
            index2 += 1
        end
        self.addRectangleArrayOfArrays(@specialAnimationResources.BACKGROUND_ANIMATION_NAME, rectangleArrayOfArrays)
    end
    java_overload :addBackgroundSpriteAnimations, 1, -&gt; { [::Org::Allbinary::Image::ImageCache] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Image::ImageCache)) end
    

    # throws Exception
    def addTitleTextObjectAnimations(imageCache)
        _TitleTextAnimationSize = ((34 * 3).java_div(2))
        _TitleAnimationInterfaceFactoryInterfaceArray = [::Org::Allbinary::Animation::Text::CustomTextAnimationFactory.new("Mini Space Invaders", _TitleTextAnimationSize, ::Org::Allbinary::Animation::AnimationBehaviorFactory.getInstance())]
        _TitleProceduralAnimationInterfaceFactoryInterfaceArray = Array.new(0, nil)
        self.add(@specialAnimationResources.TITLE_ANIMATION_NAME, ::Org::Allbinary::Animation::AnimationInterfaceFactoryInterfaceComposite.new(_TitleAnimationInterfaceFactoryInterfaceArray))
        self.add(@specialAnimationResources.TITLE_PROCEDURAL_ANIMATION_NAME, ::Org::Allbinary::Animation::BaseAnimationInterfaceFactoryInterfaceComposite.new(_TitleProceduralAnimationInterfaceFactoryInterfaceArray))
        _TitleLayerInfo = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(0, 0), ((((_TitleTextAnimationSize * (12 - 1)) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), _TitleTextAnimationSize)
        self.addRectangle(@specialAnimationResources.TITLE_RECTANGLE_NAME, _TitleLayerInfo)
    end
    java_overload :addTitleTextObjectAnimations, 1, -&gt; { [::Org::Allbinary::Image::ImageCache] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Image::ImageCache)) end
    

    # throws Exception
    def addInstruction1TextObjectAnimations(imageCache)
        _Instruction1TextAnimationSize = ((20 * 3).java_div(2))
        _Instruction1AnimationInterfaceFactoryInterfaceArray = [::Org::Allbinary::Animation::Text::CustomTextAnimationFactory.new("Desktop - Left, Right to move base, Ctrl or Space to Fire. ", _Instruction1TextAnimationSize, ::Org::Allbinary::Animation::AnimationBehaviorFactory.getInstance())]
        _Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray = Array.new(0, nil)
        self.add(@specialAnimationResources.INSTRUCTION1_ANIMATION_NAME, ::Org::Allbinary::Animation::AnimationInterfaceFactoryInterfaceComposite.new(_Instruction1AnimationInterfaceFactoryInterfaceArray))
        self.add(@specialAnimationResources.INSTRUCTION1_PROCEDURAL_ANIMATION_NAME, ::Org::Allbinary::Animation::BaseAnimationInterfaceFactoryInterfaceComposite.new(_Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray))
        _Instruction1LayerInfo = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(0, 0), ((((_Instruction1TextAnimationSize * (12 - 1)) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), _Instruction1TextAnimationSize)
        self.addRectangle(@specialAnimationResources.INSTRUCTION1_RECTANGLE_NAME, _Instruction1LayerInfo)
    end
    java_overload :addInstruction1TextObjectAnimations, 1, -&gt; { [::Org::Allbinary::Image::ImageCache] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Image::ImageCache)) end
    

    # throws Exception
    def addInstruction2TextObjectAnimations(imageCache)
        _Instruction2TextAnimationSize = ((28 * 3).java_div(2))
        _Instruction2AnimationInterfaceFactoryInterfaceArray = [::Org::Allbinary::Animation::Text::CustomTextAnimationFactory.new("Touch or press any key to start.", _Instruction2TextAnimationSize, ::Org::Allbinary::Animation::AnimationBehaviorFactory.getInstance())]
        _Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray = Array.new(0, nil)
        self.add(@specialAnimationResources.INSTRUCTION2_ANIMATION_NAME, ::Org::Allbinary::Animation::AnimationInterfaceFactoryInterfaceComposite.new(_Instruction2AnimationInterfaceFactoryInterfaceArray))
        self.add(@specialAnimationResources.INSTRUCTION2_PROCEDURAL_ANIMATION_NAME, ::Org::Allbinary::Animation::BaseAnimationInterfaceFactoryInterfaceComposite.new(_Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray))
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        _Instruction2LayerInfo = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(0, 0), ((((_Instruction2TextAnimationSize * (12 - 1)) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), _Instruction2TextAnimationSize)
        self.addRectangle(@specialAnimationResources.INSTRUCTION2_RECTANGLE_NAME, _Instruction2LayerInfo)
    end
    java_overload :addInstruction2TextObjectAnimations, 1, -&gt; { [::Org::Allbinary::Image::ImageCache] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Image::ImageCache)) end
    

    # throws Exception
    def addInstruction1bTextObjectAnimations(imageCache)
        _Instruction1bTextAnimationSize = ((20 * 3).java_div(2))
        _Instruction1bAnimationInterfaceFactoryInterfaceArray = [::Org::Allbinary::Animation::Text::CustomTextAnimationFactory.new("Mobile - Use touch controls", _Instruction1bTextAnimationSize, ::Org::Allbinary::Animation::AnimationBehaviorFactory.getInstance())]
        _Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray = Array.new(0, nil)
        self.add(@specialAnimationResources.INSTRUCTION1B_ANIMATION_NAME, ::Org::Allbinary::Animation::AnimationInterfaceFactoryInterfaceComposite.new(_Instruction1bAnimationInterfaceFactoryInterfaceArray))
        self.add(@specialAnimationResources.INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME, ::Org::Allbinary::Animation::BaseAnimationInterfaceFactoryInterfaceComposite.new(_Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray))
        _Instruction1bLayerInfo = ::Org::Allbinary::Graphics::Rectangle.new(@pointFactory.createXY(0, 0), ((((_Instruction1bTextAnimationSize * (12 - 1)) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), _Instruction1bTextAnimationSize)
        self.addRectangle(@specialAnimationResources.INSTRUCTION1B_RECTANGLE_NAME, _Instruction1bLayerInfo)
    end
    java_overload :addInstruction1bTextObjectAnimations, 1, -&gt; { [::Org::Allbinary::Image::ImageCache] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Image::ImageCache)) end
    

    def isLoadingLevel(level)
        if level == ::Org::Allbinary::Game::Resource::ResourceLoadingLevelFactory.getInstance().LOAD_GAME.getLevel()
            return true
        else
            return GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.superclass.java_super_method(:isLoadingLevel, 1).bind(self).call(level)
        end
    end
    java_overload :isLoadingLevel, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def isFeature()
        features = ::Org::Allbinary::Game::Configuration::Feature::Features.getInstance()
        if features.isFeature(::Org::Allbinary::Game::Configuration::Feature::GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) &amp;&amp; features.isFeature(::Org::Allbinary::Game::Configuration::Feature::GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; !(features.isDefault(::Org::Allbinary::Graphics::Opengles::OpenGLFeatureFactory.getInstance().OPENGL))
            return true
        else
            return false
        end
    end
    java_overload :isFeature, 0
    

    # throws Exception
    def addRectangles()
    end
    java_overload :addRectangles, 0
end

module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Font, "javax/microedition/lcdui/Font" unless const_defined?(:Font, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehaviorFactory, "org/allbinary/animation/AnimationBehaviorFactory" unless const_defined?(:AnimationBehaviorFactory, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationInterfaceFactoryInterface, "org/allbinary/animation/AnimationInterfaceFactoryInterface" unless const_defined?(:AnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationInterfaceFactoryInterfaceComposite, "org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite" unless const_defined?(:AnimationInterfaceFactoryInterfaceComposite, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :BaseAnimationInterfaceFactoryInterfaceComposite, "org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite" unless const_defined?(:BaseAnimationInterfaceFactoryInterfaceComposite, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :IndexedAnimationBehaviorFactory, "org/allbinary/animation/IndexedAnimationBehaviorFactory" unless const_defined?(:IndexedAnimationBehaviorFactory, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :NullRotationAnimationFactory, "org/allbinary/animation/NullRotationAnimationFactory" unless const_defined?(:NullRotationAnimationFactory, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :ProceduralAnimationInterfaceFactoryInterface, "org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface" unless const_defined?(:ProceduralAnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :BasicAnimationInterfaceFactoryInterface, "org/allbinary/animation/BasicAnimationInterfaceFactoryInterface" unless const_defined?(:BasicAnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; module Compound; autoload :SliderAnimationInterfaceFactory, "org/allbinary/animation/compound/SliderAnimationInterfaceFactory" unless const_defined?(:SliderAnimationInterfaceFactory, false); end; end; end; end
module ::Org; module Allbinary; module Animation; module Compound; autoload :SimultaneousCompoundIndexedAnimationInterfaceFactory, "org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimationInterfaceFactory" unless const_defined?(:SimultaneousCompoundIndexedAnimationInterfaceFactory, false); end; end; end; end
module ::Org; module Allbinary; module Animation; module Image; autoload :LazyImageRotationAnimationFactory, "org/allbinary/animation/image/LazyImageRotationAnimationFactory" unless const_defined?(:LazyImageRotationAnimationFactory, false); end; end; end; end
module ::Org; module Allbinary; module Animation; module Image; autoload :AllBinaryJ2SEImageRotationAnimationFactory, "org/allbinary/animation/image/AllBinaryJ2SEImageRotationAnimationFactory" unless const_defined?(:AllBinaryJ2SEImageRotationAnimationFactory, false); end; end; end; end
module ::Org; module Allbinary; module Animation; module Image; module Sprite; autoload :OneRowSpriteIndexedAnimationFactory, "org/allbinary/animation/image/sprite/OneRowSpriteIndexedAnimationFactory" unless const_defined?(:OneRowSpriteIndexedAnimationFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Animation; module Text; autoload :CustomTextAnimationFactory, "org/allbinary/animation/text/CustomTextAnimationFactory" unless const_defined?(:CustomTextAnimationFactory, false); end; end; end; end
module ::Org; module Allbinary; module Animation; module Text; autoload :CustomTextBoxIndexedAnimationFactory, "org/allbinary/animation/text/CustomTextBoxIndexedAnimationFactory" unless const_defined?(:CustomTextBoxIndexedAnimationFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD1LayoutUtil, "org/allbinary/game/canvas/GD1LayoutUtil" unless const_defined?(:GD1LayoutUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD1SpecialAnimationResources, "org/allbinary/game/canvas/GD1SpecialAnimationResources" unless const_defined?(:GD1SpecialAnimationResources, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Resource; autoload :ResourceLoadingLevelFactory, "org/allbinary/game/resource/ResourceLoadingLevelFactory" unless const_defined?(:ResourceLoadingLevelFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Opengles; autoload :OpenGLFeatureFactory, "org/allbinary/graphics/opengles/OpenGLFeatureFactory" unless const_defined?(:OpenGLFeatureFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :Features, "org/allbinary/game/configuration/feature/Features" unless const_defined?(:Features, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :GraphicsFeatureFactory, "org/allbinary/game/configuration/feature/GraphicsFeatureFactory" unless const_defined?(:GraphicsFeatureFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :GDConditionWithGroupActions, "org/allbinary/game/layer/special/GDConditionWithGroupActions" unless const_defined?(:GDConditionWithGroupActions, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Image; autoload :ImageCache, "org/allbinary/image/ImageCache" unless const_defined?(:ImageCache, false); end; end; end
module ::Org; module Allbinary; module Image; autoload :ImageCacheFactory, "org/allbinary/image/ImageCacheFactory" unless const_defined?(:ImageCacheFactory, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :PrimitiveIntUtil, "org/allbinary/logic/math/PrimitiveIntUtil" unless const_defined?(:PrimitiveIntUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogFactory, "org/allbinary/logic/communication/log/LogFactory" unless const_defined?(:LogFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Media; autoload :ScaleProperties, "org/allbinary/media/ScaleProperties" unless const_defined?(:ScaleProperties, false); end; end; end
module ::Org; module Allbinary; module Logic; autoload :StdUtil, "org/allbinary/logic/StdUtil" unless const_defined?(:StdUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ABHashtable, "org/allbinary/util/ABHashtable" unless const_defined?(:ABHashtable, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
autoload :GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "org/allbinary/animation/image/GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" unless const_defined?(:GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, false)

end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
