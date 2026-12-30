#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
#
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
#
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
#
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/text/TextChangeListener"
require "org/allbinary/canvas/Processor"
require "org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer"

module ::Org; module Allbinary; module Game; module Layer

class GDGameLayer < ::Org::Allbinary::Game::Multiplayer::Layer::MultiPlayerGameLayer
    attr_accessor :stringUtil, :frameUtil, :scaleFactorFactory, :SCALE_FACTOR, :SCALE_FACTOR2, :quarterWidth, :quarterHeight, :combatBaseBehaviorP, :initIndexedAnimationInterfaceArrayP, :indexedAnimationInterfaceArrayP, :resetAnimationBehavior, :velocityInterface, :realX, :realY, :dimensionalBehavior, :gameLayerList, :gameLayerDestroyedList, :behaviorList, :rectangleArrayOfArrays, :linkedGDGameLayerList, :tileSurfaces, :spriteMask, :maskSource, :assignment, :maskAssignment, :bitmapText, :rectanglePath, :strokeSurface, :abilities, :score, :viewControl, :field, :fieldMask, :barMaximum, :barValue, :scrollView, :buttonEffect, :styledText, :pathOverlay, :emitters, :tiledImage, :mirrored, :unitWidth, :fullWidth, :panelMargins, :panelTiled, :textureOffsetX, :textureOffsetY, :worldImage, :recolorizer, :skeleton, :tiledScene, :grid, :pathFrame, :pathOriginX, :pathOriginY, :hasPathBox, :pathLeft, :pathTop, :pathRight, :pathBottom, :sliderAngle, :viewOriginX, :renderView, :lightMap, :selector, :minimap, :chatBubble, :viewOriginY, :viewZoom, :spriteRasterWidth, :spriteRasterHeight, :projectWidth, :titleMenu, :upgradePicker, :gamepadTester, :weaponHud, :characterSelector, :questPanel, :gameOverDialog, :dialogueBox, :transition, :dialog, :shop, :floatingLabel, :sceneLayerVisible, :gdObject, :primitiveDrawing, :scalableProcessor, :moveProcessor, :processor, :velocityBehavior, :centeredTextBox, :textChangeListener, :placementX, :placementY, :hasPlacement, :timedAnimation, :animationPaused, :pausedFrame, :singleFrameElapsed, :singleFrameDuration, :textEntryActive, :textEntryValue
    class MoveProcessor < ::Org::Allbinary::Canvas::Processor
        attr_accessor :gameLayer

        def jfields_org_allbinary_game_layer_GDGameLayer_MoveProcessor
            @gameLayer = nil unless instance_variable_defined?(:@gameLayer)
        end
        

        def initialize(gameLayer)
            super()
            jfields_org_allbinary_game_layer_GDGameLayer_MoveProcessor
            @gameLayer = gameLayer
        end
        

        # throws Exception
        def processt(timeDelta)
            @gameLayer.move()
        end
        java_overload :processt, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    end
    class MoveAndUpdateProcessor < ::Org::Allbinary::Canvas::Processor
        attr_accessor :gameLayer

        def jfields_org_allbinary_game_layer_GDGameLayer_MoveAndUpdateProcessor
            @gameLayer = nil unless instance_variable_defined?(:@gameLayer)
        end
        

        def initialize(gameLayer)
            super()
            jfields_org_allbinary_game_layer_GDGameLayer_MoveAndUpdateProcessor
            @gameLayer = gameLayer
        end
        

        # throws Exception
        def processt(timeDelta)
            @gameLayer.move()
            @gameLayer.updateGDObject(timeDelta)
        end
        java_overload :processt, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    end
    class GDTextChangeListener < ::Org::Allbinary::Animation::Text::TextChangeListener
        attr_accessor :gameLayer

        def jfields_org_allbinary_game_layer_GDGameLayer_GDTextChangeListener
            @gameLayer = nil unless instance_variable_defined?(:@gameLayer)
        end
        

        def initialize(gameLayer)
            super()
            jfields_org_allbinary_game_layer_GDGameLayer_GDTextChangeListener
            @gameLayer = gameLayer
        end
        

        def onMeasure()
            if !(@gameLayer.centeredTextBox)
                @gameLayer.onMeasure()
            end
        end
        java_overload :onMeasure, 0
    end

    def jfields_org_allbinary_game_layer_GDGameLayer
        @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        @frameUtil = ::Org::Allbinary::MathPackage::FrameUtil.getInstance()
        @scaleFactorFactory = ::Org::Allbinary::Logic::MathPackage::ScaleFactorFactory.getInstance()
        @SCALE_FACTOR = @scaleFactorFactory.DEFAULT_SCALE_FACTOR
        @SCALE_FACTOR2 = ((((@SCALE_FACTOR * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        @quarterWidth = (self.getHalfWidth() >> 1) - 1
        @quarterHeight = (self.getHalfHeight() >> 1) - 1
        @combatBaseBehaviorP = nil unless instance_variable_defined?(:@combatBaseBehaviorP)
        @initIndexedAnimationInterfaceArrayP = nil unless instance_variable_defined?(:@initIndexedAnimationInterfaceArrayP)
        @indexedAnimationInterfaceArrayP = ::Org::Allbinary::Animation::NullIndexedAnimationFactory::NULL_INDEXED_ANIMATION_ARRAY
        @resetAnimationBehavior = nil unless instance_variable_defined?(:@resetAnimationBehavior)
        @velocityInterface = nil unless instance_variable_defined?(:@velocityInterface)
        @realX = 0 unless instance_variable_defined?(:@realX)
        @realY = 0 unless instance_variable_defined?(:@realY)
        @dimensionalBehavior = nil unless instance_variable_defined?(:@dimensionalBehavior)
        @gameLayerList = nil unless instance_variable_defined?(:@gameLayerList)
        @gameLayerDestroyedList = nil unless instance_variable_defined?(:@gameLayerDestroyedList)
        @behaviorList = nil unless instance_variable_defined?(:@behaviorList)
        @rectangleArrayOfArrays = nil unless instance_variable_defined?(:@rectangleArrayOfArrays)
        @linkedGDGameLayerList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @tileSurfaces = GDGameLayer::NO_TILE_SURFACES
        @spriteMask = self
        @maskSource = false unless instance_variable_defined?(:@maskSource)
        @assignment = 0 unless instance_variable_defined?(:@assignment)
        @maskAssignment = 0 unless instance_variable_defined?(:@maskAssignment)
        @bitmapText = GDBitmapText::EMPTY
        @rectanglePath = GDRectanglePath::EMPTY
        @strokeSurface = GDStrokeSurface::EMPTY
        @abilities = GDAbilityBar::EMPTY
        @score = 0.0 unless instance_variable_defined?(:@score)
        @viewControl = GDViewControl::EMPTY
        @field = GDMarchingField::EMPTY
        @fieldMask = GDMarchingField::EMPTY
        @barMaximum = 0 unless instance_variable_defined?(:@barMaximum)
        @barValue = 0.0 unless instance_variable_defined?(:@barValue)
        @scrollView = GDScrollView::EMPTY
        @buttonEffect = GDButtonEffect::EMPTY
        @styledText = GDRichText::NONE
        @pathOverlay = ::Org::Allbinary::Game::Canvas::GDPathMotion::EMPTY
        @emitters = NO_EMITTERS
        @tiledImage = false unless instance_variable_defined?(:@tiledImage)
        @mirrored = false unless instance_variable_defined?(:@mirrored)
        @unitWidth = 0 unless instance_variable_defined?(:@unitWidth)
        @fullWidth = 0 unless instance_variable_defined?(:@fullWidth)
        @panelMargins = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @panelTiled = false unless instance_variable_defined?(:@panelTiled)
        @textureOffsetX = 0.0 unless instance_variable_defined?(:@textureOffsetX)
        @textureOffsetY = 0.0 unless instance_variable_defined?(:@textureOffsetY)
        @worldImage = NO_WORLD_IMAGE
        @recolorizer = ::Org::Allbinary::Game::Canvas::GDRecolorizer::EMPTY
        @skeleton = GDSkeletalSprite::EMPTY
        @tiledScene = GDTiledScene::EMPTY
        @grid = GDMutableGrid::EMPTY
        @pathFrame = false unless instance_variable_defined?(:@pathFrame)
        @pathOriginX = 0.0 unless instance_variable_defined?(:@pathOriginX)
        @pathOriginY = 0.0 unless instance_variable_defined?(:@pathOriginY)
        @hasPathBox = false unless instance_variable_defined?(:@hasPathBox)
        @pathLeft = 0.0 unless instance_variable_defined?(:@pathLeft)
        @pathTop = 0.0 unless instance_variable_defined?(:@pathTop)
        @pathRight = 0.0 unless instance_variable_defined?(:@pathRight)
        @pathBottom = 0.0 unless instance_variable_defined?(:@pathBottom)
        @sliderAngle = 0 unless instance_variable_defined?(:@sliderAngle)
        @viewOriginX = 0 unless instance_variable_defined?(:@viewOriginX)
        @renderView = GDRenderView::EMPTY
        @lightMap = GDLightMap::NONE
        @selector = GDLevelSelector::NONE
        @minimap = GDMinimap::NONE
        @chatBubble = GDChatBubble::NONE
        @viewOriginY = 0 unless instance_variable_defined?(:@viewOriginY)
        @viewZoom = 1.0
        @spriteRasterWidth = 0 unless instance_variable_defined?(:@spriteRasterWidth)
        @spriteRasterHeight = 0 unless instance_variable_defined?(:@spriteRasterHeight)
        @projectWidth = false unless instance_variable_defined?(:@projectWidth)
        @titleMenu = ::Org::Allbinary::Game::Canvas::GDTitleMenu::EMPTY
        @upgradePicker = ::Org::Allbinary::Game::Canvas::GDUpgradePicker::EMPTY
        @gamepadTester = ::Org::Allbinary::Game::Canvas::GDGamepadTester::NONE
        @weaponHud = ::Org::Allbinary::Game::Canvas::GDWeaponHud::EMPTY
        @characterSelector = ::Org::Allbinary::Game::Canvas::GDCharacterSelector::EMPTY
        @questPanel = ::Org::Allbinary::Game::Canvas::GDQuestUI::Panel::EMPTY
        @gameOverDialog = ::Org::Allbinary::Game::Canvas::GDGameOverDialog::EMPTY
        @dialogueBox = ::Org::Allbinary::Game::Canvas::GDDialogueBox::EMPTY
        @transition = ::Org::Allbinary::Game::Canvas::GDFlashTransition::NONE
        @dialog = ::Org::Allbinary::Game::Canvas::GDSettingsDialog::EMPTY
        @shop = ::Org::Allbinary::Game::Canvas::GDShopDialog::EMPTY
        @floatingLabel = ""
        @sceneLayerVisible = true
        @gdObject = nil unless instance_variable_defined?(:@gdObject)
        @primitiveDrawing = nil unless instance_variable_defined?(:@primitiveDrawing)
        @scalableProcessor = ScalableBaseProcessor.getInstance()
        @moveProcessor = MoveProcessor.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize, self) }
        @processor = @moveProcessor
        @velocityBehavior = ::Org::Allbinary::Game::Physics::Velocity::DragVelocityBehavior.instance
        @centeredTextBox = false unless instance_variable_defined?(:@centeredTextBox)
        @textChangeListener = GDTextChangeListener.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize, self) }
        @placementX = 0 unless instance_variable_defined?(:@placementX)
        @placementY = 0 unless instance_variable_defined?(:@placementY)
        @hasPlacement = false unless instance_variable_defined?(:@hasPlacement)
        @timedAnimation = -1
        @animationPaused = false unless instance_variable_defined?(:@animationPaused)
        @pausedFrame = 0 unless instance_variable_defined?(:@pausedFrame)
        @singleFrameElapsed = 0 unless instance_variable_defined?(:@singleFrameElapsed)
        @singleFrameDuration = 0 unless instance_variable_defined?(:@singleFrameDuration)
        @textEntryActive = false unless instance_variable_defined?(:@textEntryActive)
        @textEntryValue = ""
    end
    

    def clipToSprite(source, anchorX, anchorY)
        anchorX = anchorX.to_f
        anchorY = anchorY.to_f
        if (source).equal?(self)
            return
        end
        @spriteMask = source
        @maskAssignment = source.assignment
        source.maskSource = true
        source.gdObject.maskAnchorX = anchorX
        source.gdObject.maskAnchorY = anchorY
    end
    java_overload :clipToSprite, 3, -> { [GDGameLayer, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(GDGameLayer)) && java_overload_args[1].is_a?(::Numeric) && java_overload_args[2].is_a?(::Numeric) end
    

    def initPathDrawing_j4(absolute, fill, outline, thickness)
        self.initPathDrawing(absolute, fill, outline, thickness, true)
    end
    

    def initPathDrawing_j5(absolute, fill, outline, thickness, clearBetweenFrames)
        drawing = GDPrimitiveDrawing.new()
        drawing.clearBetweenFrames = clearBetweenFrames
        drawing.absolute = absolute
        drawing.color(true, fill)
        drawing.color(false, outline)
        drawing.outlineSize = thickness
        @primitiveDrawing = drawing
    end

    def initPathDrawing(*java_overload_args)
        return initPathDrawing_j4(*java_overload_args) if java_overload_args.length == 4
        return initPathDrawing_j5(*java_overload_args) if java_overload_args.length == 5
        return super(*java_overload_args) if defined?(super)
    
        raise ArgumentError, "No method initPathDrawing takes #{java_overload_args.length} arguments"
    end
    

    def initRectanglePath(width, height, horizontal, vertical, clockwise, corner, easing)
        width = width.to_f
        height = height.to_f
        horizontal = horizontal.to_f
        vertical = vertical.to_f
        @rectanglePath = GDRectanglePath.new(self, width, height, horizontal, vertical, clockwise, corner, easing)
    end
    java_overload :initRectanglePath, 7, -> { [nil, nil, nil, nil, nil, nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Numeric) && java_overload_args[1].is_a?(::Numeric) && java_overload_args[2].is_a?(::Numeric) && java_overload_args[3].is_a?(::Numeric) && (java_overload_args[4] == true || java_overload_args[4] == false) && (java_overload_args[5].nil? || java_overload_args[5].is_a?(::String)) && (java_overload_args[6].nil? || java_overload_args[6].is_a?(::String)) end
    

    # throws Exception
    def self.rectangleCoordinate(owners, property)
        if owners.size() == 0
            return 0
        end
        owner = owners.get(0)
        return (((owner.rectanglePath.value(property)).java_round).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
    end
    

    # throws Exception
    def initAbilityBar(atlas, names, width, height, x, y, size, spacing, vertical, keys)
        @abilities = GDAbilityBar.new(atlas, names, width, height, x, y, size, spacing, vertical, keys)
        @gdObject.updateSize(width, height)
        self.setWidth(width)
        self.setHeight(height)
    end
    java_overload :initAbilityBar, 10, -> { [nil, nil, nil, nil, nil, nil, nil, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) && java_overload_args[4].is_a?(::Integer) && java_overload_args[5].is_a?(::Integer) && java_overload_args[6].is_a?(::Integer) && java_overload_args[7].is_a?(::Integer) && (java_overload_args[8] == true || java_overload_args[8] == false) && (java_overload_args[9] == true || java_overload_args[9] == false) end
    

    def control()
        if @viewControl == GDViewControl::EMPTY
            @viewControl = GDViewControl.new()
        end
        return @viewControl
    end
    java_overload :control, 0
    

    def initField(width, height, cellWidth, cellHeight)
        @field = GDMarchingField.new(width, height, cellWidth, cellHeight)
    end
    java_overload :initField, 4, -> { [nil, nil, nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) end
    

    # throws Exception
    def initResourceBar(maximum, value)
        value = value.to_f
        @barMaximum = maximum
        self.setBarValue(value)
    end
    java_overload :initResourceBar, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Numeric) end
    

    def barValue()
        return @barValue
    end
    java_overload :barValue, 0
    

    # throws Exception
    def setBarValue(value)
        value = value.to_f
        @barValue = (0).java_max((value).java_min(@barMaximum))
        frame = (((((@barValue).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if @gdObject.setAnimationByIndex(frame)
            self.resetAnimation()
        end
    end
    java_overload :setBarValue, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Numeric) end
    

    def score()
        return @score
    end
    java_overload :score, 0
    

    def setScore(value)
        value = value.to_f
        @score = value
        @bitmapText.setText("@" + (((value == ((value).java_d2l).to_f ? ((value).java_d2l).to_s : (value).java_text))).java_text)
    end
    java_overload :setScore, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Numeric) end
    

    # throws Exception
    def initScore(asset, metrics, width, height, rgb, value)
        value = value.to_f
        self.initBitmapText(asset, metrics, 1.0, 0, 0xffffff, "")
        @bitmapText.colorGlyphs("0123456789-.", rgb)
        @gdObject.updateSize(width, height)
        self.setWidth(width)
        self.setHeight(height)
        self.setScore(value)
    end
    java_overload :initScore, 6, -> { [nil, nil, nil, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) && java_overload_args[4].is_a?(::Integer) && java_overload_args[5].is_a?(::Numeric) end
    

    # throws Exception
    def initScrollView(asset, width, height, track, thumb)
        @scrollView = GDScrollView.new(asset, width, height, track, thumb)
        @gdObject.updateSize(width, height)
        self.setWidth(width)
        self.setHeight(height)
    end
    java_overload :initScrollView, 5, -> { [nil, nil, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) && java_overload_args[4].is_a?(::Integer) end
    

    def textStyle()
        if @styledText == GDRichText::NONE
            @styledText = GDRichText.new()
        end
        return @styledText
    end
    java_overload :textStyle, 0
    

    def setTextGeometry(width, height)
        @gdObject.updateSize(width, height)
        self.setWidth(width)
        self.setHeight(height)
    end
    java_overload :setTextGeometry, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) end
    

    # throws Exception
    def initBitmapText(image, metrics, scale, wrap, tint, initial)
        scale = scale.to_f
        if @bitmapText == GDBitmapText::EMPTY
            @bitmapText = GDBitmapText.new(image, metrics, scale, wrap, tint, initial)
        end
    end
    java_overload :initBitmapText, 6, -> { [nil, nil, nil, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) && java_overload_args[2].is_a?(::Numeric) && java_overload_args[3].is_a?(::Integer) && java_overload_args[4].is_a?(::Integer) && (java_overload_args[5].nil? || java_overload_args[5].is_a?(::String)) end
    

    # throws Exception
    def reflect(source, x, y, opacity)
        @mirrored = true
        original = source.gdObject
        @gdObject.zOrder = original.zOrder - 1
        self.setPosition(x, y, @gdObject.zOrder)
        @gdObject.opacity = [0, [255, opacity].min].max
        @gdObject.scaleX = original.scaleX
        if original.animation < @initIndexedAnimationInterfaceArrayP.length
            @gdObject.animation = original.animation
            @initIndexedAnimationInterfaceArrayP[original.animation].setFrame(source.initIndexedAnimationInterfaceArrayP[original.animation].getFrame())
        end
        @gdObject.setAngle(((((-original.Angle()).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }) + 32768) % 65536 - 32768), self)
        self.updateGDObject(0)
    end
    java_overload :reflect, 4, -> { [GDGameLayer, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(GDGameLayer)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) end
    

    def configureUnits(unitWidth, width, height)
        if @unitWidth == 0
            @unitWidth = unitWidth
            @fullWidth = width
            @gdObject.updateSize(width, height)
        end
    end
    java_overload :configureUnits, 3, -> { [nil, nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) end
    

    def setUnits(value)
        value = value.to_f
        if @unitWidth > 0
            @gdObject.updateSize(((0).java_max((@fullWidth).java_min(value * (@unitWidth).to_f))).java_d2i, @gdObject.height)
        end
    end
    java_overload :setUnits, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Numeric) end
    

    def configurePanel(left, top, right, bottom, tiled)
        if @panelMargins.length == 0
            @panelMargins = [left, top, right, bottom]
            @panelTiled = tiled
        end
    end
    java_overload :configurePanel, 5, -> { [nil, nil, nil, nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) && (java_overload_args[4] == true || java_overload_args[4] == false) end
    

    # throws Exception
    def initGrid(image, atlas, columns, rows, size, cells, solid)
        @worldImage = [GDWorldImage.new(image)]
        @grid = GDMutableGrid.new(self, atlas, columns, rows, size, cells, solid)
    end
    java_overload :initGrid, 7, -> { [nil, nil, nil, nil, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) && java_overload_args[4].is_a?(::Integer) && (java_overload_args[5].nil? || java_overload_args[5].is_a?(::String)) && (java_overload_args[6].nil? || java_overload_args[6].is_a?(::String)) end
    

    # throws Exception
    def initTiledScene(image, map, mode, index, fps, speed)
        fps = fps.to_f
        speed = speed.to_f
        @worldImage = [GDWorldImage.new(image)]
        @tiledScene = GDTiledScene.new(map, mode, index, fps, speed)
    end
    java_overload :initTiledScene, 6, -> { [nil, nil, nil, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) && java_overload_args[3].is_a?(::Integer) && java_overload_args[4].is_a?(::Numeric) && java_overload_args[5].is_a?(::Numeric) end
    

    def pathBox(x1, y1, x2, y2)
        sx = (@gdObject.scaleX).abs
        sy = (@gdObject.scaleY).abs
        @pathLeft = (([x1, x2].min).to_f - @pathOriginX) * sx
        @pathTop = (([y1, y2].min).to_f - @pathOriginY) * sy
        @pathRight = (([x1, x2].max).to_f - @pathOriginX) * sx
        @pathBottom = (([y1, y2].max).to_f - @pathOriginY) * sy
        @hasPathBox = true
    end
    java_overload :pathBox, 4, -> { [nil, nil, nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) end
    

    def hasPathBox()
        return @hasPathBox && @gdObject.Angle() == 0
    end
    java_overload :hasPathBox, 0
    

    def pathContact(other)
        return self.getXP() + @pathRight >= other.getXP() + other.pathLeft && other.getXP() + other.pathRight >= self.getXP() + @pathLeft && self.getYP() + @pathBottom >= other.getYP() + other.pathTop && other.getYP() + other.pathBottom >= self.getYP() + @pathTop
    end
    java_overload :pathContact, 1, -> { [GDGameLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(GDGameLayer)) end
    

    def hasPathOrigin()
        return @pathFrame && (@pathOriginX != 0.0 || @pathOriginY != 0.0)
    end
    java_overload :hasPathOrigin, 0
    

    def spriteOriginX()
        return (((@pathOriginX * (@gdObject.scaleX).abs).java_round).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
    end
    java_overload :spriteOriginX, 0
    

    def spriteOriginY()
        return (((@pathOriginY * (@gdObject.scaleY).abs).java_round).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
    end
    java_overload :spriteOriginY, 0
    

    def pathContains(x, y)
        sx = (@gdObject.scaleX).abs
        sy = (@gdObject.scaleY).abs
        dx = x - self.getXP() + @pathOriginX * sx
        dy = y - self.getYP() + @pathOriginY * sy
        return dx >= 0.0 && dx < @gdObject.width * sx && dy >= 0.0 && dy < @gdObject.height * sy
    end
    java_overload :pathContains, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) end
    

    def pathFrame_j3(frame, originX, originY)
        originX = originX.to_f
        originY = originY.to_f
        @hasPathBox = false
        @worldImage = frame
        @pathFrame = true
        @pathOriginX = originX
        @pathOriginY = originY
    end

    def pathFrame(*java_overload_args)
        return pathFrame_j3(*java_overload_args) if java_overload_args.length == 3
        return @pathFrame if java_overload_args.empty?
        return super(*java_overload_args) if defined?(super)
    
        raise ArgumentError, "No method pathFrame takes #{java_overload_args.length} arguments"
    end
    

    def setSliderAngle(angle)
        @sliderAngle = (GDCameraProjection.getInstance().supportsSliderRotation() ? angle : 0)
    end
    java_overload :setSliderAngle, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def sliderCoordinate(x, y, horizontal)
        if @sliderAngle == 0
            return (horizontal ? x : y)
        end
        centerX = (self.getXP() + self.getX2()) * 0.5
        centerY = (self.getYP() + self.getY2()) * 0.5
        angle = ((@sliderAngle) * Math::PI / 180)
        dx = (x).to_f - centerX
        dy = (y).to_f - centerY
        return ((((((horizontal ? centerX + dx * Math.cos(angle) + dy * Math.sin(angle) : centerY - dx * Math.sin(angle) + dy * Math.cos(angle))).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    java_overload :sliderCoordinate, 3, -> { [nil, nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) && (java_overload_args[2] == true || java_overload_args[2] == false) end
    

    # throws Exception
    def initSelector(resource, total, unlocked, showStars, positions)
        if @selector == GDLevelSelector::NONE
            @selector = GDLevelSelector.new(resource, total, unlocked, showStars, positions)
        end
    end
    java_overload :initSelector, 5, -> { [nil, nil, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && (java_overload_args[3] == true || java_overload_args[3] == false) && (java_overload_args[4].nil? || (java_overload_args[4].is_a?(::Array) && (java_overload_args[4].instance_variable_get(:@java_component) || :I) == :I && (java_overload_args[4].empty? || java_overload_args[4][0].is_a?(::Integer)))) end
    

    def beginMap(follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed)
        padding = padding.to_f
        range = range.to_f
        speed = speed.to_f
        left = left.to_f
        top = top.to_f
        areaWidth = areaWidth.to_f
        areaHeight = areaHeight.to_f
        if @minimap == GDMinimap::NONE
            @minimap = GDMinimap.new()
        end
        @minimap.begin_(self, follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed)
    end
    java_overload :beginMap, 13, -> { [nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0] == true || java_overload_args[0] == false) && (java_overload_args[1] == true || java_overload_args[1] == false) && (java_overload_args[2] == true || java_overload_args[2] == false) && java_overload_args[3].is_a?(::Numeric) && java_overload_args[4].is_a?(::Numeric) && java_overload_args[5].is_a?(::Numeric) && java_overload_args[6].is_a?(::Numeric) && java_overload_args[7].is_a?(::Numeric) && java_overload_args[8].is_a?(::Numeric) && java_overload_args[9].is_a?(::Numeric) && java_overload_args[10].is_a?(::Integer) && java_overload_args[11].is_a?(::Integer) && java_overload_args[12].is_a?(::Integer) end
    

    def configureCharacterSelector(labels, bounds, animations)
        @gdObject.updateSize(bounds[0], bounds[1])
        self.updateSize()
        @characterSelector = ::Org::Allbinary::Game::Canvas::GDCharacterSelector.new(labels, bounds, animations)
    end
    java_overload :configureCharacterSelector, 3, -> { [nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || (java_overload_args[0][0].nil? || java_overload_args[0][0].is_a?(::String))))) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].instance_variable_get(:@java_component) || :I) == :I && (java_overload_args[1].empty? || java_overload_args[1][0].is_a?(::Integer)))) && (java_overload_args[2].nil? || (java_overload_args[2].is_a?(::Array) && (java_overload_args[2].empty? || (java_overload_args[2][0].nil? || java_overload_args[2][0].is_a?(::Array))))) end
    

    def configureWeaponHud(width, height, hotkeys)
        @gdObject.width = width
        @gdObject.height = height
        @weaponHud = ::Org::Allbinary::Game::Canvas::GDWeaponHud.new(width, height, hotkeys)
    end
    java_overload :configureWeaponHud, 3, -> { [nil, nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) && (java_overload_args[2] == true || java_overload_args[2] == false) end
    

    def configureUpgradePicker(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape)
        @upgradePicker = ::Org::Allbinary::Game::Canvas::GDUpgradePicker.new(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape)
    end
    java_overload :configureUpgradePicker, 8, -> { [nil, nil, nil, nil, nil, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) && java_overload_args[3].is_a?(::Integer) && java_overload_args[4].is_a?(::Integer) && (java_overload_args[5] == true || java_overload_args[5] == false) && (java_overload_args[6] == true || java_overload_args[6] == false) && (java_overload_args[7] == true || java_overload_args[7] == false) end
    

    def configureCenteredText(width, height)
        @centeredTextBox = true
        @gdObject.width = width
        @gdObject.height = height
        self.updateSize()
    end
    java_overload :configureCenteredText, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) end
    

    def hitTop()
        return self.getYP() - ((@centeredTextBox ? (@gdObject.height).java_div(2) : 0))
    end
    java_overload :hitTop, 0
    

    def hitBottom()
        return self.getY2() - ((@centeredTextBox ? (@gdObject.height).java_div(2) : 0))
    end
    java_overload :hitBottom, 0
    

    # throws Exception
    def configureTextBackdrop(resource)
        GDCameraProjection.getInstance().textBackdrop(self, resource)
    end
    java_overload :configureTextBackdrop, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def initialize(primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, velocityInterface, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, viewPosition, gdObject, animationBehavior, rotationAdjustment)
        super(remoteInfo, groupInterface, gdName, layerInfo, viewPosition)
        jfields_org_allbinary_game_layer_GDGameLayer
        @primitiveDrawing = primitiveDrawing
        @gameLayerList = gameLayerList
        @gameLayerDestroyedList = gameLayerDestroyedList
        @behaviorList = behaviorList
        @gdObject = gdObject
        @animationPaused = false
        @projectWidth = false
        @velocityInterface = velocityInterface
        self.initPositionXYZ(@gdObject.xP, @gdObject.yP, @gdObject.zOrder)
        self.initPosition()
        @worldImage = gdObject.sharedFrame
        factories = (@worldImage.length == 0 ? animationInterfaceFactoryInterfaceArray : SHARED_FRAME_FACTORY)
        size = factories.length
        spriteProjection = GDCameraProjection.getInstance()
        rasterLimit = (::Org::Allbinary::AndroidUtil.isAndroid() ? MAX_ANDROID_SPRITE_EDGE : 2147483647)
        targetWidth = @gdObject.Width(::Javax::Microedition::Lcdui::NullGraphics::NULL_GRAPHICS)
        targetHeight = @gdObject.Height(::Javax::Microedition::Lcdui::NullGraphics::NULL_GRAPHICS)
        longestSide = [targetWidth, targetHeight].max
        if longestSide > rasterLimit && targetWidth > 0 && targetHeight > 0
            @spriteRasterWidth = [1, ((((((((jw = (targetWidth * rasterLimit)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)).java_div(longestSide))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
            @spriteRasterHeight = [1, ((((((((jw = (targetHeight * rasterLimit)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)).java_div(longestSide))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
        else
            @spriteRasterWidth = 0
            @spriteRasterHeight = 0
        end
        index = 0
        while index < size
            animationName = @gdObject.getAnimationFromIndex(index)
            scaleProperties = ::Org::Allbinary::Media::ScaleProperties.new()
            scaleProperties.scaleX = @gdObject.initScaleX * @gdObject.customScale
            scaleProperties.scaleY = @gdObject.initScaleY * @gdObject.customScale
            scaleProperties.scaleWidth = (@spriteRasterWidth > 0 ? @spriteRasterWidth : targetWidth)
            scaleProperties.scaleHeight = (@spriteRasterHeight > 0 ? @spriteRasterHeight : targetHeight)
            if @spriteRasterWidth == 0 && animationName != ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING && animationName.indexOf(HACK_ANIMATION_NAME) >= 0
                scaleProperties.shouldScale = true
            end
            if !(factories[index].is_a?(::Org::Allbinary::Animation::Text::CustomTextBoxIndexedAnimationFactory))
                factories[index].setInitialScale(scaleProperties)
            end
            index += 1
        end
        @initIndexedAnimationInterfaceArrayP = animationBehavior.init(@gdObject, factories)
        jfaN84864 = @initIndexedAnimationInterfaceArrayP
        jfiN84864 = 0
        while jfiN84864 < jfaN84864.length
            animation = jfaN84864[jfiN84864]
            jfiN84864 += 1
            spriteProjection.prepareSprite(animation)
        end
        self.setIndexedAnimationInterfaceArray(@initIndexedAnimationInterfaceArrayP)
        if @initIndexedAnimationInterfaceArrayP[0].getSize() >= 90 && rotationAdjustment
            @resetAnimationBehavior = ResetRotationAnimationBehavior.getInstance()
        else
            @resetAnimationBehavior = ResetAnimationBehavior.getInstance()
        end
        animationBehavior.add(self)
        dimensionalBehavior = nil
        if @initIndexedAnimationInterfaceArrayP.length > 0 && @initIndexedAnimationInterfaceArrayP[0].isThreed()
            dimensionalBehavior = GDThreedBehavior.new(animationBehavior, @initIndexedAnimationInterfaceArrayP)
        else
            dimensionalBehavior = GDTwodBehavior.new(animationBehavior)
        end
        @dimensionalBehavior = dimensionalBehavior
        @combatBaseBehaviorP = ::Org::Allbinary::Game::Combat::CombatBaseBehavior.new(::Org::Allbinary::Game::Combat::Damage::DamageableBaseBehavior.getInstance(), ::Org::Allbinary::Game::Combat::Destroy::GDDestroyableSimpleBehavior.new(self))
        @dimensionalBehavior.reset(self, gdObject)
        @rectangleArrayOfArrays = rectangleArrayOfArrays
    end
    

    def hasCollisionMask()
        if !(@rectangleArrayOfArrays).equal?(nil) && @rectangleArrayOfArrays.length > 0 && @rectangleArrayOfArrays[0].length > 0
            return true
        else
            return false
        end
    end
    java_overload :hasCollisionMask, 0
    

    # throws Exception
    def setGDObject(gdObject)
        @assignment = ((((@assignment + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        @gamepadTester = ::Org::Allbinary::Game::Canvas::GDGamepadTester::NONE
        @strokeSurface = GDStrokeSurface::EMPTY
        if @skeleton != GDSkeletalSprite::EMPTY
            @skeleton = GDSkeletalSprite::EMPTY
            @worldImage = NO_WORLD_IMAGE
        end
        @spriteMask = self
        @maskSource = false
        size = @initIndexedAnimationInterfaceArrayP.length
        index = 0
        while index < size
            self.resetFrameTime(@initIndexedAnimationInterfaceArrayP[index])
            @initIndexedAnimationInterfaceArrayP[index].setFrame(@frameUtil.getFrameForAngle((((0).to_i + 32768) % 65536 - 32768), 1))
            index += 1
        end
        gdObject.angleP = @gdObject.angleP
        @dimensionalBehavior.getAnimationBehavior().setAnimationArray(@initIndexedAnimationInterfaceArrayP)
        self.setIndexedAnimationInterfaceArray(@initIndexedAnimationInterfaceArrayP)
        @dimensionalBehavior.reset(self, gdObject)
        @gdObject = gdObject
        @animationPaused = false
        @projectWidth = false
        @recolorizer = ::Org::Allbinary::Game::Canvas::GDRecolorizer::EMPTY
        @mirrored = false
        @emitters = NO_EMITTERS
        self.initPositionXYZ(@gdObject.xP, @gdObject.yP, @gdObject.zOrder)
        self.initPosition()
        self.setDestroyed(false)
    end
    java_overload :setGDObject, 1, -> { [::Org::Allbinary::Game::Layout::GDObject] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layout::GDObject)) end
    

    # throws Exception
    def set(gl)
        size = @initIndexedAnimationInterfaceArrayP.length
        openGLSurfaceChangedInterface = nil
        index = 0
        while index < size
            openGLSurfaceChangedInterface = @initIndexedAnimationInterfaceArrayP[index]
            openGLSurfaceChangedInterface.set(gl)
            index += 1
        end
    end
    java_overload :set, 1, -> { [::Javax::Microedition::Khronos::Opengles::GL] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Khronos::Opengles::GL)) end
    

    def getVelocityProperties()
        return @velocityInterface
    end
    java_overload :getVelocityProperties, 0
    

    def setRotation(angleAdjustment)
        @dimensionalBehavior.getAnimationBehavior().setRotation(self, angleAdjustment)
    end
    java_overload :setRotation, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def getInitIndexedAnimationInterfaceArray()
        return @initIndexedAnimationInterfaceArrayP
    end
    java_overload :getInitIndexedAnimationInterfaceArray, 0
    

    def setIndexedAnimationInterfaceArray(animationInterface)
        @indexedAnimationInterfaceArrayP = animationInterface
    end
    java_overload :setIndexedAnimationInterfaceArray, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
    

    def getIndexedAnimationInterfaceArray()
        return @indexedAnimationInterfaceArrayP
    end
    java_overload :getIndexedAnimationInterfaceArray, 0
    

    def getIndexedAnimationInterface()
        return @indexedAnimationInterfaceArrayP[@gdObject.animation]
    end
    java_overload :getIndexedAnimationInterface, 0
    

    def getCombatBaseBehavior()
        return @combatBaseBehaviorP
    end
    java_overload :getCombatBaseBehavior, 0
    

    # throws Exception
    def damage(damage, damageType)
        @combatBaseBehaviorP.getDamageableBaseBehavior().damage(damage, damageType)
    end
    java_overload :damage, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) end
    

    # throws Exception
    def getDamage(damageType)
        return @combatBaseBehaviorP.getDamageableBaseBehavior().getDamage(damageType)
    end
    java_overload :getDamage, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    # throws Exception
    def isDestroyed()
        return @combatBaseBehaviorP.getDestroyableBaseBehavior().isDestroyed()
    end
    java_overload :isDestroyed, 0
    

    # throws Exception
    def setDestroyed(destroyed)
        @gameLayerList.remove(self)
        @gameLayerDestroyedList.add(self)
        @combatBaseBehaviorP.getDestroyableBaseBehavior().setDestroyed(destroyed)
    end
    java_overload :setDestroyed, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0] == true || java_overload_args[0] == false) end
    

    def move()
        velocityX = @velocityInterface.getVelocityXBasicDecimalP().getUnscaled()
        velocityY = @velocityInterface.getVelocityYBasicDecimalP().getUnscaled()
        @realX = ((jw = (@realX + velocityX)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
        @realY = ((jw = (@realY + velocityY)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
        scaleFactorValue = @scaleFactorFactory.DEFAULT_SCALE_VALUE
        x = ((((((@realX).java_div(scaleFactorValue))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        y = ((((((@realY).java_div(scaleFactorValue))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        GDGameLayer.superclass.java_super_method(:setPosition, 3).bind(self).call(x, y, @z)
    end
    java_overload :move, 0
    

    def isMovingX()
        return ((((@velocityInterface.getVelocityXBasicDecimalP().getScaled()).java_div(@SCALE_FACTOR))).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
    end
    java_overload :isMovingX, 0
    

    def isMovingY()
        return ((((@velocityInterface.getVelocityYBasicDecimalP().getScaled()).java_div(@SCALE_FACTOR))).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
    end
    java_overload :isMovingY, 0
    

    def setPosition(x, y, z)
        GDGameLayer.superclass.java_super_method(:setPosition, 3).bind(self).call(x, y, z)
        scaleFactorValue = ::Org::Allbinary::Logic::MathPackage::ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE
        @realX = ((((x * scaleFactorValue) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        @realY = ((((y * scaleFactorValue) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    java_overload :setPosition, 3, -> { [nil, nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) end
    

    def AddForceUsingPolarCoordinates_j3_1(angle, length, clearing)
        angle = angle.to_f
        length = length.to_f
        clearing = clearing.to_f
        self.AddForceUsingPolarCoordinates(angle, length, clearing)
    end
    

    def AddForceUsingPolarCoordinates_j3_2(angle, length, clearing)
        angle = angle.to_f
        length = length.to_f
        clearing = clearing.to_f
        adjustedAngle = (((((angle).java_d2i) + 0x8000) & 0xFFFF) - 0x8000)
        while adjustedAngle > 359
            adjustedAngle = (((adjustedAngle - 360).to_i + 32768) % 65536 - 32768)
        end
        while adjustedAngle < 0
            adjustedAngle = (((adjustedAngle + 360).to_i + 32768) % 65536 - 32768)
        end
        @gdObject.forceAngle = adjustedAngle
        @velocityInterface.setVelocityi(((jw = ((length).java_d2l * @SCALE_FACTOR2)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808), adjustedAngle, 0)
        if clearing == 1.0
            if @processor == @moveProcessor
                @processor = MoveAndUpdateProcessor.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize, self) }
            end
        end
    end

    def AddForceUsingPolarCoordinates(*java_overload_args)
        return AddForceUsingPolarCoordinates_j3(*java_overload_args) if java_overload_args.length == 3
        return super(*java_overload_args) if defined?(super)
    
        raise ArgumentError, "No method AddForceUsingPolarCoordinates takes #{java_overload_args.length} arguments"
    end

    def AddForceUsingPolarCoordinates_j3(*java_overload_args)
        return AddForceUsingPolarCoordinates_j3_1(*java_overload_args) if true && java_overload_args[0].is_a?(::Numeric) && java_overload_args[1].is_a?(::Numeric) && java_overload_args[2].is_a?(::Numeric)
        return AddForceUsingPolarCoordinates_j3_2(*java_overload_args)
    end
    

    def linearVelocityAngle()
        vx = self.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled()
        vy = self.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled()
        return (((((((Math.atan2(vy, vx)) * 180 / Math::PI)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    java_overload :linearVelocityAngle, 0
    

    def StopForce()
        @velocityInterface.setVelocityi(0, 0, 0)
    end
    java_overload :StopForce, 0
    

    def AddForce_j2_1(x, y)
        x = x.to_f
        y = y.to_f
        self.AddForce((((((x).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((((y).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    end
    

    def AddForce_j2_2(x, y)
        @velocityInterface.getVelocityXBasicDecimalP().setint(((((x * @SCALE_FACTOR2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        @velocityInterface.getVelocityYBasicDecimalP().setint(((((y * @SCALE_FACTOR2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    end

    def AddForce(*java_overload_args)
        return AddForce_j2(*java_overload_args) if java_overload_args.length == 2
        return super(*java_overload_args) if defined?(super)
    
        raise ArgumentError, "No method AddForce takes #{java_overload_args.length} arguments"
    end

    def AddForce_j2(*java_overload_args)
        return AddForce_j2_2(*java_overload_args) if true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer)
        return AddForce_j2_1(*java_overload_args)
    end
    

    def rememberPlacement()
        @placementX = @gdObject.xP
        @placementY = @gdObject.yP
        @hasPlacement = true
    end
    java_overload :rememberPlacement, 0
    

    def restorePlacement()
        if @titleMenu != ::Org::Allbinary::Game::Canvas::GDTitleMenu::EMPTY
            @titleMenu.reset(self)
        end
        if @upgradePicker != ::Org::Allbinary::Game::Canvas::GDUpgradePicker::EMPTY
            @upgradePicker.reset()
        end
        if @characterSelector != ::Org::Allbinary::Game::Canvas::GDCharacterSelector::EMPTY
            @characterSelector.reset()
        end
        if @gameOverDialog != ::Org::Allbinary::Game::Canvas::GDGameOverDialog::EMPTY
            @gameOverDialog.reset()
        end
        if @dialogueBox != ::Org::Allbinary::Game::Canvas::GDDialogueBox::EMPTY
            @dialogueBox.reset()
        end
        @transition = ::Org::Allbinary::Game::Canvas::GDFlashTransition::NONE
        @textEntryActive = false
        @textEntryValue = ""
        if @dialog != ::Org::Allbinary::Game::Canvas::GDSettingsDialog::EMPTY
            @dialog.reset(self)
        end
        if @shop != ::Org::Allbinary::Game::Canvas::GDShopDialog::EMPTY
            @shop.reset(self)
        end
        @floatingLabel = ""
        if @hasPlacement
            @gdObject.setX(@placementX)
            @gdObject.setY(@placementY)
            self.updatePosition()
        end
    end
    java_overload :restorePlacement, 0
    

    def updatePosition()
        self.setPosition(@gdObject.xP, @gdObject.yP, @gdObject.zOrder)
    end
    java_overload :updatePosition, 0
    

    def updateSize()
        self.setWidth(@gdObject.width)
        self.setHeight(@gdObject.height)
    end
    java_overload :updateSize, 0
    

    # throws Exception
    def process(timeDelta)
        @processor.processt(timeDelta)
    end
    java_overload :process, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def updateGDObject(timeDelta)
        @gdObject.setX(@x)
        @gdObject.setY(@y)
        self.updateRotation(timeDelta)
        opacity = ((@gdObject.opacity).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
        if opacity < 0
            opacity = 0
        end
        size = @initIndexedAnimationInterfaceArrayP.length
        index = 0
        while index < size
            @initIndexedAnimationInterfaceArrayP[index].setAlpha(opacity)
            @scalableProcessor.process(self, @initIndexedAnimationInterfaceArrayP[index])
            if @gdObject.basicColor != ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().NULL_COLOR
                @initIndexedAnimationInterfaceArrayP[index].changeBasicColor(@gdObject.basicColor)
            end
            index += 1
        end
    end
    java_overload :updateGDObject, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    # throws Exception
    def hasAnimationEnded()
        current = @initIndexedAnimationInterfaceArrayP[@gdObject.animation]
        return GDIndividualAnimationBehavior.hasAnimationEnded(current)
    end
    java_overload :hasAnimationEnded, 0
    

    def resetFrameTime(animation)
        if animation.getAnimationBehavior().is_a?(::Org::Allbinary::Animation::IndexedAnimationBehavior)
            behavior = animation.getAnimationBehavior()
            behavior.elapsedTime = 0
        end
    end
    java_overload :resetFrameTime, 1, -> { [::Org::Allbinary::Animation::IndexedAnimation] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Animation::IndexedAnimation)) end
    

    def pauseAnimation()
        @pausedFrame = self.getIndexedAnimationInterface().getFrame()
        @animationPaused = true
    end
    java_overload :pauseAnimation, 0
    

    def changeFrame(frame)
        self.getIndexedAnimationInterface().setFrame(frame)
        @pausedFrame = frame
    end
    java_overload :changeFrame, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def advanceSingleFrame(delta, duration)
        if @timedAnimation != @gdObject.animation
            @timedAnimation = @gdObject.animation
            @singleFrameElapsed = 0
        end
        @singleFrameDuration = duration
        if !(@animationPaused) && duration >= 0 && @singleFrameElapsed < duration
            @singleFrameElapsed = ((jw = (@singleFrameElapsed + ((delta).to_f * ((@gdObject.timeScale).to_f).abs).java_round)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
        end
    end
    java_overload :advanceSingleFrame, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) end
    

    # throws Exception
    def singleFrameEnded()
        if @timedAnimation != @gdObject.animation
            return false
        end
        return @singleFrameDuration >= 0 && @singleFrameElapsed >= @singleFrameDuration
    end
    java_overload :singleFrameEnded, 0
    

    def resetAnimation()
        @pausedFrame = 0
        @timedAnimation = -1
        self.resetFrameTime(@initIndexedAnimationInterfaceArrayP[@gdObject.animation])
        @resetAnimationBehavior.resetAnimation(@indexedAnimationInterfaceArrayP, @gdObject.animation)
    end
    java_overload :resetAnimation, 0
    

    # throws Exception
    def animate(timeDelta)
        @velocityBehavior.reduce(@velocityInterface, 30, 100)
        if @gdObject.video != ::Org::Allbinary::Game::Layout::GDVideoTimeline::EMPTY
            clip = @gdObject.video
            clip.advance(timeDelta)
            @gdObject.animation = clip.strip()
            self.changeFrame(clip.offset())
        elsif @animationPaused
            current = self.getIndexedAnimationInterface()
            if current.getFrame() != @pausedFrame && @pausedFrame >= 0 && @pausedFrame < current.getSize()
                current.setFrame(@pausedFrame)
            end
        else
            @dimensionalBehavior.getAnimationBehavior().animate(@gdObject, @initIndexedAnimationInterfaceArrayP, timeDelta)
        end
        @primitiveDrawing.nextFrame()
    end
    java_overload :animate, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def updateRotation(timeDelta)
        @dimensionalBehavior.updateRotation(self, timeDelta)
    end
    java_overload :updateRotation, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def setScaleWidth(value)
        value = value.to_f
        @gdObject.scaleX = value
        @projectWidth = GDCameraProjection.getInstance().supportsWidthScale() && @scalableProcessor == ScalableBaseProcessor.getInstance()
        if !(@projectWidth)
            self.setScalable()
            self.updateGDObject(0)
        end
        self.updateSize()
    end
    java_overload :setScaleWidth, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Numeric) end
    

    def setScalable()
        @projectWidth = false
        if @scalableProcessor == ScalableBaseProcessor.getInstance()
            size = @initIndexedAnimationInterfaceArrayP.length
            index = 0
            while index < size
                @initIndexedAnimationInterfaceArrayP[index].setMaxScale(5.0, 5.0)
                index += 1
            end
        end
        @scalableProcessor = ScalableProcessor.getInstance()
    end
    java_overload :setScalable, 0
    

    # throws Exception
    def isDestination(gdGameLayer)
        raise RuntimeError.new()
    end
    java_overload :isDestination, 1, -> { [GDGameLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(GDGameLayer)) end
    

    # throws Exception
    def AnimationFrameCount()
        return self.getIndexedAnimationInterface().getSize()
    end
    java_overload :AnimationFrameCount, 0
    

    def paint(graphics)
        self.paintView(graphics, @viewOriginX, @viewOriginY, false)
    end
    java_overload :paint, 1, -> { [::Javax::Microedition::Lcdui::Graphics] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) end
    

    def paintView(graphics, originX, originY, captured)
        if @maskSource
            return
        end
        source = @spriteMask
        if (source).equal?(self) || !(source.maskSource) || source.assignment != @maskAssignment
            self.paintContents(graphics, originX, originY, captured)
            return
        end
        mask = source.gdObject
        width = (mask.width * (mask.scaleX).abs).java_round
        height = (mask.height * (mask.scaleY).abs).java_round
        if width <= 0 || height <= 0
            return
        end
        x = source.getXP() - ((captured ? originX : source.viewOriginX)) - (((width * mask.maskAnchorX).java_round).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
        y = source.getYP() - ((captured ? originY : source.viewOriginY)) - (((height * mask.maskAnchorY).java_round).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
        clipX = graphics.getClipX()
        clipY = graphics.getClipY()
        clipWidth = graphics.getClipWidth()
        clipHeight = graphics.getClipHeight()
        projection = GDCameraProjection.getInstance()
        saved = projection.clipViewport(graphics, x, y, width, height)
        begin
            self.paintContents(graphics, originX, originY, captured)
        ensure
            projection.restoreViewport(graphics, saved, clipX, clipY, clipWidth, clipHeight)
        end
    end
    java_overload :paintView, 4, -> { [::Javax::Microedition::Lcdui::Graphics, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && (java_overload_args[3] == true || java_overload_args[3] == false) end
    

    def paintContents(graphics, originX, originY, captured)
        if !(@sceneLayerVisible)
            return
        end
        if @transition.length != 0
            @transition[0].paint(graphics)
            return
        end
        if @lightMap != GDLightMap::NONE
            @lightMap.paint(graphics)
            return
        end
        if @chatBubble != GDChatBubble::NONE
            @chatBubble.paint(graphics, self)
            return
        end
        begin
            GDGameLayer.superclass.java_super_method(:paintFirst, 1).bind(self).call(graphics)
            viewPosition = self.getViewPosition()
            x = viewPosition.getX() - originX
            y = viewPosition.getY() - originY
            if @strokeSurface != GDStrokeSurface::EMPTY
                @strokeSurface.paint(graphics, x, y)
                return
            end
            if !(captured) && @renderView != GDRenderView::EMPTY && @renderView.paint(graphics, x, y, @gdObject.width, @gdObject.height)
                return
            end
            zoom = (captured ? 1.0 : @viewZoom)
            projection = GDCameraProjection.getInstance()
            widthScale = (@projectWidth ? (@gdObject.scaleX).abs : 1.0)
            if widthScale == 0.0
                return
            end
            spriteGraphics = (widthScale == 1.0 ? graphics : projection.scaleWidth(graphics, widthScale, x))
            if @mirrored
                projection.reflect(graphics, zoom, y, @gdObject.height)
            elsif zoom != 1.0
                projection.transform(graphics, zoom)
            end
            if @sliderAngle != 0
                projection.rotateSlider(graphics, zoom, @sliderAngle, x + ((self.getX2() - self.getXP())).java_div(2), y + ((self.getY2() - self.getYP())).java_div(2))
            end
            palette = @recolorizer
            fade = @gdObject.opacity < 255 && ((palette == ::Org::Allbinary::Game::Canvas::GDRecolorizer::EMPTY ? @worldImage.length == 0 : @tiledImage || @panelMargins.length > 0))
            previousAlpha = (fade ? projection.beginOpacity(graphics, (0.0).java_max(@gdObject.opacity / 255.0)) : 1.0)
            begin
                if @field != GDMarchingField::EMPTY
                    @field.paintFill(graphics)
                end
                if @fieldMask != GDMarchingField::EMPTY && @worldImage.length > 0
                    @fieldMask.paint(spriteGraphics, @worldImage[0], x, y)
                    return
                end
                if @emitters.length != 0
                    @emitters[0].paint(graphics, x, y)
                    return
                end
                if @pathOverlay != ::Org::Allbinary::Game::Canvas::GDPathMotion::EMPTY
                    @pathOverlay.paint(self, graphics, x, y)
                end
                if @viewControl != GDViewControl::EMPTY
                    @viewControl.paint(graphics, x, y)
                    return
                end
                if @dialogueBox != ::Org::Allbinary::Game::Canvas::GDDialogueBox::EMPTY
                    @dialogueBox.paint(graphics, x, y, @gdObject.width, @gdObject.height)
                    return
                end
                if @gameOverDialog != ::Org::Allbinary::Game::Canvas::GDGameOverDialog::EMPTY
                    @gameOverDialog.paint(graphics, x, y, @gdObject.width, @gdObject.height)
                    return
                end
                if @questPanel != ::Org::Allbinary::Game::Canvas::GDQuestUI::Panel::EMPTY
                    @questPanel.paint(graphics, x, y)
                    return
                end
                if @characterSelector != ::Org::Allbinary::Game::Canvas::GDCharacterSelector::EMPTY
                    @characterSelector.paint(graphics, x, y)
                    return
                end
                if @weaponHud != ::Org::Allbinary::Game::Canvas::GDWeaponHud::EMPTY
                    @weaponHud.paint(graphics, x, y, (::Time.now.to_f * 1000).to_i)
                    return
                end
                if @gamepadTester.length > 0
                    @gamepadTester[0].paint(graphics, self, x, y)
                    return
                end
                if @upgradePicker != ::Org::Allbinary::Game::Canvas::GDUpgradePicker::EMPTY
                    @upgradePicker.paint(graphics, x, y, @gdObject.width, @gdObject.height)
                    return
                end
                if @abilities != GDAbilityBar::EMPTY
                    @abilities.paint(graphics, x, y)
                    return
                end
                if @buttonEffect != GDButtonEffect::EMPTY && @buttonEffect.paint(graphics, x, y)
                    return
                end
                if @scrollView != GDScrollView::EMPTY
                    @scrollView.paint(graphics, x, y)
                    return
                end
                if @styledText != GDRichText::NONE && @styledText.paint(graphics, self, x, y)
                    @primitiveDrawing.paintXY(graphics, x, y)
                elsif @worldImage.length > 0 || palette != ::Org::Allbinary::Game::Canvas::GDRecolorizer::EMPTY
                    image = (palette == ::Org::Allbinary::Game::Canvas::GDRecolorizer::EMPTY ? @worldImage[0] : palette.frame(@gdObject.animation, self.getIndexedAnimationInterface().getFrame()))
                    if @pathFrame
                        sx = (@gdObject.scaleX).abs
                        sy = (@gdObject.scaleY).abs
                        image.draw(graphics, ((((x - (((((@pathOriginX * sx).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y - (((((@pathOriginY * sy).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @gdObject.Angle(), (@gdObject.width * sx).java_round, (@gdObject.height * sy).java_round)
                    elsif @panelMargins.length > 0
                        image.panel(graphics, x, y, @gdObject.width, @gdObject.height, @panelMargins, @panelTiled)
                    elsif @tiledImage
                        image.tile(graphics, x, y, @gdObject.width, @gdObject.height, ((@textureOffsetX).floor).java_d2i, ((@textureOffsetY).floor).java_d2i, ((@gdObject.opacity).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
                    else
                        rgb = (@gdObject.basicColor == ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().NULL_COLOR ? 0xffffff : @gdObject.basicColor.to_i & 0xffffff)
                        opacity = [0, [255, ((@gdObject.opacity).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })].min].max
                        if (@worldImage).equal?(@gdObject.sharedFrame) && @worldImage.length > 0 && palette == ::Org::Allbinary::Game::Canvas::GDRecolorizer::EMPTY && rgb == 0xffffff && opacity == 255 && @gdObject.Angle() == 0 && @gdObject.width == image.getSource().getWidth() && @gdObject.height == image.getSource().getHeight()
                            graphics.drawImage(image.getSource(), x, y, ::Javax::Microedition::Lcdui::Graphics::LEFT | ::Javax::Microedition::Lcdui::Graphics::TOP)
                        else
                            image.draw(graphics, x - @skeleton.offsetX(@gdObject.width), y - @skeleton.offsetY(@gdObject.height), @gdObject.Angle(), @gdObject.width, @gdObject.height, ((((opacity) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000) | rgb)
                        end
                    end
                elsif @bitmapText == GDBitmapText::EMPTY
                    if @centeredTextBox
                        text = @initIndexedAnimationInterfaceArrayP[0]
                        textX = x + ((@gdObject.width - text.getWidth())).java_div(2)
                        textY = y - (text.getFontHeight()).java_div(2)
                        @indexedAnimationInterfaceArrayP[@gdObject.animation].paintXY(spriteGraphics, textX, textY)
                    elsif @spriteRasterWidth > 0
                        width = @gdObject.width
                        height = @gdObject.height
                        left = spriteGraphics.getClipX()
                        top = spriteGraphics.getClipY()
                        clipWidth = spriteGraphics.getClipWidth()
                        clipHeight = spriteGraphics.getClipHeight()
                        saved = projection.clipViewport(spriteGraphics, x, y, width, height)
                        begin
                            transformed = projection.viewport(spriteGraphics, x, y, (width).to_f / (@spriteRasterWidth).to_f, (height).to_f / (@spriteRasterHeight).to_f)
                            @indexedAnimationInterfaceArrayP[@gdObject.animation].paintXY(spriteGraphics, (transformed ? 0 : x), (transformed ? 0 : y))
                        ensure
                            projection.restoreViewport(spriteGraphics, saved, left, top, clipWidth, clipHeight)
                        end
                    else
                        @indexedAnimationInterfaceArrayP[@gdObject.animation].paintXY(spriteGraphics, x, y)
                    end
                    @primitiveDrawing.paintXY(graphics, x, y)
                elsif @gdObject.opacity > 0
                    @bitmapText.paint(graphics, x, y)
                end
            ensure
                if fade
                    projection.endOpacity(graphics, previousAlpha)
                end
                if @sliderAngle != 0 || @mirrored || zoom != 1.0
                    projection.transform(graphics, 1.0)
                end
            end
            if @titleMenu != ::Org::Allbinary::Game::Canvas::GDTitleMenu::EMPTY
                @titleMenu.paint(graphics, x, y)
            end
            if @dialog != ::Org::Allbinary::Game::Canvas::GDSettingsDialog::EMPTY
                @dialog.paint(graphics, x, y)
            end
            if @shop != ::Org::Allbinary::Game::Canvas::GDShopDialog::EMPTY
                @shop.paint(graphics, x, y)
            end
            if !(@floatingLabel.empty?)
                ::Org::Allbinary::Game::Canvas::GDShopDialog.paintNotice(graphics, x, y, @floatingLabel)
            end
            if @selector != GDLevelSelector::NONE
                @selector.paint(graphics, x, y)
            end
            if @minimap != GDMinimap::NONE
                @minimap.paint(graphics, x, y)
            end
            if !(captured) && !(::Org::Allbinary::AndroidUtil.isAndroid()) && @bitmapText == GDBitmapText::EMPTY && @worldImage.length == 0
                self.paintDebug(graphics)
            end
        rescue StandardError => e
            @logUtil.put(@commonStrings.EXCEPTION, self, "paint", e)
        end
    end
    java_overload :paintContents, 4, -> { [::Javax::Microedition::Lcdui::Graphics, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && (java_overload_args[3] == true || java_overload_args[3] == false) end
    

    def paintThreed(graphics)
        if !(@sceneLayerVisible)
            return
        end
        begin
            viewPosition = self.getViewPosition()
            x = viewPosition.getX() - @viewOriginX
            y = viewPosition.getY() - @viewOriginY
            z = viewPosition.getZ()
            @indexedAnimationInterfaceArrayP[@gdObject.animation].paintThreedXYZ(graphics, x, y, z)
            @primitiveDrawing.paintThreedXYZ(graphics, x, y, z)
        rescue StandardError => e
            @logUtil.put(@commonStrings.EXCEPTION, self, "paintThreed", e)
        end
    end
    java_overload :paintThreed, 1, -> { [::Javax::Microedition::Lcdui::Graphics] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) end
    

    def paintPoints(graphics)
    end
    java_overload :paintPoints, 1, -> { [::Javax::Microedition::Lcdui::Graphics] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) end
    

    def paintAngle(angle, graphics)
        adjustedAngle = angle
    end
    java_overload :paintAngle, 2, -> { [nil, ::Javax::Microedition::Lcdui::Graphics] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Javax::Microedition::Lcdui::Graphics)) end
    

    def paintDebug(graphics)
        if !(@sceneLayerVisible)
            return
        end
        GDGameLayer.superclass.java_super_method(:paintDebug, 1).bind(self).call(graphics)
        self.getCollidableInferface().paint(self, graphics)
    end
    java_overload :paintDebug, 1, -> { [::Javax::Microedition::Lcdui::Graphics] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) end
    

    def setBasicColor(basicColor)
        @initIndexedAnimationInterfaceArrayP[0].setBasicColorP(basicColor)
    end
    java_overload :setBasicColor, 1, -> { [::Org::Allbinary::Graphics::Color::BasicColor] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Graphics::Color::BasicColor)) end
    

    def setBackgroundBasicColor(basicColor)
        @initIndexedAnimationInterfaceArrayP[0].setBackgroundBasicColorP(basicColor)
    end
    java_overload :setBackgroundBasicColor, 1, -> { [::Org::Allbinary::Graphics::Color::BasicColor] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Graphics::Color::BasicColor)) end
    

    def setText_j1_1(value)
        self.setText((value).to_s)
    end
    

    def setText_j1_2(text)
        textInterface = (@initIndexedAnimationInterfaceArrayP[0])
        if text == nil
            textInterface.setTextWithOnMeasure(@stringUtil.EMPTY_STRING, @textChangeListener)
        else
            textInterface.setTextWithOnMeasure(text, @textChangeListener)
        end
    end

    def setText(*java_overload_args)
        return setText_j1(*java_overload_args) if java_overload_args.length == 1
        return super(*java_overload_args) if defined?(super)
    
        raise ArgumentError, "No method setText takes #{java_overload_args.length} arguments"
    end

    def setText_j1(*java_overload_args)
        return setText_j1_1(*java_overload_args) if true && java_overload_args[0].is_a?(::Integer)
        return setText_j1_2(*java_overload_args)
    end
    

    def onMeasure()
        raise RuntimeError.new()
    end
    java_overload :onMeasure, 0
    

    def Text()
        if @textEntryActive
            return @textEntryValue
        end
        textInterface = (@initIndexedAnimationInterfaceArrayP[0])
        return textInterface.getText()
    end
    java_overload :Text, 0
    

    def getDimensionalBehavior()
        return @dimensionalBehavior
    end
    java_overload :getDimensionalBehavior, 0
    

    def setValue(value)
        raise RuntimeError.new()
    end
    java_overload :setValue, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def Value()
        raise RuntimeError.new()
    end
    java_overload :Value, 0
    

    def toStringAppend(stringBuffer)
        GDGameLayer.superclass.java_super_method(:toStringAppend, 1).bind(self).call(stringBuffer)
        if @dimensionalBehavior != nil
            @dimensionalBehavior.getAnimationBehavior().toString(@gdObject, stringBuffer)
        end
        stringBuffer.append(@gdObject.to_s)
    end
    java_overload :toStringAppend, 1, -> { [::Org::Allbinary::Logic::StringPackage::StringMaker] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Logic::StringPackage::StringMaker)) end
    

    def toString()
        stringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        self.toStringAppend(stringBuffer)
        return stringBuffer.to_s
    end
    java_overload :toString, 0
    alias_method :to_s, :toString

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:HACK_ANIMATION_NAME, "ttack")
        const_set(:MAX_ANDROID_SPRITE_EDGE, 2048)
        begin
            const_set(:NO_TILE_SURFACES, (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) })
            const_set(:NO_WORLD_IMAGE, Array.new(0, nil))
            const_set(:SHARED_FRAME_FACTORY, [::Org::Allbinary::Animation::NullRotationAnimationFactory.getFactoryInstance()])
            const_set(:NO_EMITTERS, Array.new(0, nil))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:HACK_ANIMATION_NAME, :NO_TILE_SURFACES, :NO_WORLD_IMAGE, :SHARED_FRAME_FACTORY, :NO_EMITTERS, :MAX_ANDROID_SPRITE_EDGE].include?(name)
            GDGameLayer.java_static_fields
            return GDGameLayer.const_get(name, false) if GDGameLayer.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Khronos; module Opengles; autoload :GL, "javax/microedition/khronos/opengles/GL" unless const_defined?(:GL, false); end; end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDPathMotion, "org/allbinary/game/canvas/GDPathMotion" unless const_defined?(:GDPathMotion, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDTitleMenu, "org/allbinary/game/canvas/GDTitleMenu" unless const_defined?(:GDTitleMenu, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDUpgradePicker, "org/allbinary/game/canvas/GDUpgradePicker" unless const_defined?(:GDUpgradePicker, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGamepadTester, "org/allbinary/game/canvas/GDGamepadTester" unless const_defined?(:GDGamepadTester, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDWeaponHud, "org/allbinary/game/canvas/GDWeaponHud" unless const_defined?(:GDWeaponHud, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDCharacterSelector, "org/allbinary/game/canvas/GDCharacterSelector" unless const_defined?(:GDCharacterSelector, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDQuestUI, "org/allbinary/game/canvas/GDQuestUI" unless const_defined?(:GDQuestUI, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGameOverDialog, "org/allbinary/game/canvas/GDGameOverDialog" unless const_defined?(:GDGameOverDialog, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDDialogueBox, "org/allbinary/game/canvas/GDDialogueBox" unless const_defined?(:GDDialogueBox, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDFlashTransition, "org/allbinary/game/canvas/GDFlashTransition" unless const_defined?(:GDFlashTransition, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDRecolorizer, "org/allbinary/game/canvas/GDRecolorizer" unless const_defined?(:GDRecolorizer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDSettingsDialog, "org/allbinary/game/canvas/GDSettingsDialog" unless const_defined?(:GDSettingsDialog, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDShopDialog, "org/allbinary/game/canvas/GDShopDialog" unless const_defined?(:GDShopDialog, false); end; end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :NullGraphics, "javax/microedition/lcdui/NullGraphics" unless const_defined?(:NullGraphics, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :Animation, "org/allbinary/animation/Animation" unless const_defined?(:Animation, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationInterfaceFactoryInterface, "org/allbinary/animation/AnimationInterfaceFactoryInterface" unless const_defined?(:AnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :BasicAnimationInterfaceFactoryInterface, "org/allbinary/animation/BasicAnimationInterfaceFactoryInterface" unless const_defined?(:BasicAnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :IndexedAnimation, "org/allbinary/animation/IndexedAnimation" unless const_defined?(:IndexedAnimation, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :IndexedAnimationBehavior, "org/allbinary/animation/IndexedAnimationBehavior" unless const_defined?(:IndexedAnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :NullIndexedAnimationFactory, "org/allbinary/animation/NullIndexedAnimationFactory" unless const_defined?(:NullIndexedAnimationFactory, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :NullRotationAnimationFactory, "org/allbinary/animation/NullRotationAnimationFactory" unless const_defined?(:NullRotationAnimationFactory, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :RotationAnimation, "org/allbinary/animation/RotationAnimation" unless const_defined?(:RotationAnimation, false); end; end; end
module ::Org; module Allbinary; module Animation; module Text; autoload :CustomTextBoxIndexedAnimationFactory, "org/allbinary/animation/text/CustomTextBoxIndexedAnimationFactory" unless const_defined?(:CustomTextBoxIndexedAnimationFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Combat; autoload :CombatBaseBehavior, "org/allbinary/game/combat/CombatBaseBehavior" unless const_defined?(:CombatBaseBehavior, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Combat; module Damage; autoload :DamageableBaseBehavior, "org/allbinary/game/combat/damage/DamageableBaseBehavior" unless const_defined?(:DamageableBaseBehavior, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Combat; module Destroy; autoload :GDDestroyableSimpleBehavior, "org/allbinary/game/combat/destroy/GDDestroyableSimpleBehavior" unless const_defined?(:GDDestroyableSimpleBehavior, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDVideoTimeline, "org/allbinary/game/layout/GDVideoTimeline" unless const_defined?(:GDVideoTimeline, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Identification; autoload :Group, "org/allbinary/game/identification/Group" unless const_defined?(:Group, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Multiplayer; module Layer; autoload :RemoteInfo, "org/allbinary/game/multiplayer/layer/RemoteInfo" unless const_defined?(:RemoteInfo, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Physics; module Velocity; autoload :VelocityProperties, "org/allbinary/game/physics/velocity/VelocityProperties" unless const_defined?(:VelocityProperties, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Physics; module Velocity; autoload :DragVelocityBehavior, "org/allbinary/game/physics/velocity/DragVelocityBehavior" unless const_defined?(:DragVelocityBehavior, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Physics; module Velocity; autoload :VelocityBehaviorBase, "org/allbinary/game/physics/velocity/VelocityBehaviorBase" unless const_defined?(:VelocityBehaviorBase, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Image; module Opengles; autoload :OpenGLSurfaceChangedInterface, "org/allbinary/image/opengles/OpenGLSurfaceChangedInterface" unless const_defined?(:OpenGLSurfaceChangedInterface, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :ScaleFactorFactory, "org/allbinary/logic/math/ScaleFactorFactory" unless const_defined?(:ScaleFactorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module MathPackage; autoload :FrameUtil, "org/allbinary/math/FrameUtil" unless const_defined?(:FrameUtil, false); end; end; end
module ::Org; module Allbinary; module Media; autoload :ScaleProperties, "org/allbinary/media/ScaleProperties" unless const_defined?(:ScaleProperties, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module View; autoload :ViewPosition, "org/allbinary/view/ViewPosition" unless const_defined?(:ViewPosition, false); end; end; end
module ::Org; module Allbinary; module View; autoload :ViewPositionBase, "org/allbinary/view/ViewPositionBase" unless const_defined?(:ViewPositionBase, false); end; end; end
module ::Org; module Allbinary; module Animation; module Text; autoload :TextInterface, "org/allbinary/animation/text/TextInterface" unless const_defined?(:TextInterface, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorFactory, "org/allbinary/graphics/color/BasicColorFactory" unless const_defined?(:BasicColorFactory, false); end; end; end; end
autoload :GDAbilityBar, "org/allbinary/game/layer/GDAbilityBar" unless const_defined?(:GDAbilityBar, false)
autoload :GDAnimationBehaviorBase, "org/allbinary/game/layer/GDAnimationBehaviorBase" unless const_defined?(:GDAnimationBehaviorBase, false)
autoload :GDBitmapText, "org/allbinary/game/layer/GDBitmapText" unless const_defined?(:GDBitmapText, false)
autoload :GDButtonEffect, "org/allbinary/game/layer/GDButtonEffect" unless const_defined?(:GDButtonEffect, false)
autoload :GDCameraProjection, "org/allbinary/game/layer/GDCameraProjection" unless const_defined?(:GDCameraProjection, false)
autoload :GDChatBubble, "org/allbinary/game/layer/GDChatBubble" unless const_defined?(:GDChatBubble, false)
autoload :GDIndividualAnimationBehavior, "org/allbinary/game/layer/GDIndividualAnimationBehavior" unless const_defined?(:GDIndividualAnimationBehavior, false)
autoload :GDLevelSelector, "org/allbinary/game/layer/GDLevelSelector" unless const_defined?(:GDLevelSelector, false)
autoload :GDLightMap, "org/allbinary/game/layer/GDLightMap" unless const_defined?(:GDLightMap, false)
autoload :GDMarchingField, "org/allbinary/game/layer/GDMarchingField" unless const_defined?(:GDMarchingField, false)
autoload :GDMinimap, "org/allbinary/game/layer/GDMinimap" unless const_defined?(:GDMinimap, false)
autoload :GDMutableGrid, "org/allbinary/game/layer/GDMutableGrid" unless const_defined?(:GDMutableGrid, false)
autoload :GDParticleEmitter, "org/allbinary/game/layer/GDParticleEmitter" unless const_defined?(:GDParticleEmitter, false)
autoload :GDPrimitiveDrawing, "org/allbinary/game/layer/GDPrimitiveDrawing" unless const_defined?(:GDPrimitiveDrawing, false)
autoload :GDRectanglePath, "org/allbinary/game/layer/GDRectanglePath" unless const_defined?(:GDRectanglePath, false)
autoload :GDRenderView, "org/allbinary/game/layer/GDRenderView" unless const_defined?(:GDRenderView, false)
autoload :GDRichText, "org/allbinary/game/layer/GDRichText" unless const_defined?(:GDRichText, false)
autoload :GDScrollView, "org/allbinary/game/layer/GDScrollView" unless const_defined?(:GDScrollView, false)
autoload :GDSkeletalSprite, "org/allbinary/game/layer/GDSkeletalSprite" unless const_defined?(:GDSkeletalSprite, false)
autoload :GDStrokeSurface, "org/allbinary/game/layer/GDStrokeSurface" unless const_defined?(:GDStrokeSurface, false)
autoload :GDThreedBehavior, "org/allbinary/game/layer/GDThreedBehavior" unless const_defined?(:GDThreedBehavior, false)
autoload :GDTiledScene, "org/allbinary/game/layer/GDTiledScene" unless const_defined?(:GDTiledScene, false)
autoload :GDTwodBehavior, "org/allbinary/game/layer/GDTwodBehavior" unless const_defined?(:GDTwodBehavior, false)
autoload :GDViewControl, "org/allbinary/game/layer/GDViewControl" unless const_defined?(:GDViewControl, false)
autoload :GDWorldImage, "org/allbinary/game/layer/GDWorldImage" unless const_defined?(:GDWorldImage, false)
autoload :ResetAnimationBehavior, "org/allbinary/game/layer/ResetAnimationBehavior" unless const_defined?(:ResetAnimationBehavior, false)
autoload :ResetRotationAnimationBehavior, "org/allbinary/game/layer/ResetRotationAnimationBehavior" unless const_defined?(:ResetRotationAnimationBehavior, false)
autoload :ScalableBaseProcessor, "org/allbinary/game/layer/ScalableBaseProcessor" unless const_defined?(:ScalableBaseProcessor, false)
autoload :ScalableProcessor, "org/allbinary/game/layer/ScalableProcessor" unless const_defined?(:ScalableProcessor, false)
require "java/lang/System"

begin
    GDGameLayer.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

