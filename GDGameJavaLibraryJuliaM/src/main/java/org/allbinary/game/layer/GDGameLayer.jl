#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
 
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
 
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 
  Created By: Travis Berthelot
   
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import javax.microedition.khronos.opengles.GL
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.AndroidUtil
# java-import org.allbinary.game.canvas.GDPathMotion
# java-import org.allbinary.game.canvas.GDTitleMenu
# java-import org.allbinary.game.canvas.GDUpgradePicker
# java-import org.allbinary.game.canvas.GDGamepadTester
# java-import org.allbinary.game.canvas.GDWeaponHud
# java-import org.allbinary.game.canvas.GDCharacterSelector
# java-import org.allbinary.game.canvas.GDQuestUI
# java-import org.allbinary.game.canvas.GDGameOverDialog
# java-import org.allbinary.game.canvas.GDDialogueBox
# java-import org.allbinary.game.canvas.GDFlashTransition
# java-import org.allbinary.game.canvas.GDRecolorizer
# java-import org.allbinary.game.canvas.GDSettingsDialog
# java-import org.allbinary.game.canvas.GDShopDialog
# java-import javax.microedition.lcdui.NullGraphics
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.AnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.IndexedAnimation
# java-import org.allbinary.animation.IndexedAnimationBehavior
# java-import org.allbinary.animation.NullIndexedAnimationFactory
# java-import org.allbinary.animation.NullRotationAnimationFactory
# java-import org.allbinary.animation.RotationAnimation
# java-import org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory
# java-import org.allbinary.animation.text.TextChangeListener
# java-import org.allbinary.canvas.Processor
# java-import org.allbinary.game.combat.CombatBaseBehavior
# java-import org.allbinary.game.combat.damage.DamageableBaseBehavior
# java-import org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior
# java-import org.allbinary.game.layout.GDObject
# java-import org.allbinary.game.layout.GDVideoTimeline
# java-import org.allbinary.game.identification.Group
# java-import org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer
# java-import org.allbinary.game.multiplayer.layer.RemoteInfo
# java-import org.allbinary.game.physics.velocity.VelocityProperties
# java-import org.allbinary.game.physics.velocity.DragVelocityBehavior
# java-import org.allbinary.game.physics.velocity.VelocityBehaviorBase
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.image.opengles.OpenGLSurfaceChangedInterface
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.math.ScaleFactorFactory
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.math.FrameUtil
# java-import org.allbinary.media.ScaleProperties
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.view.ViewPosition
# java-import org.allbinary.view.ViewPositionBase
# java-import org.allbinary.animation.text.TextInterface
# java-import org.allbinary.graphics.color.BasicColorFactory

# extends MultiPlayerGameLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGameLayer <: JObject
    stringUtil::Any
    frameUtil::Any
    scaleFactorFactory_pGDGameLayer::Any
    SCALE_FACTOR::Int32
    SCALE_FACTOR2::Int32
    quarterWidth::Int32
    quarterHeight::Int32
    combatBaseBehaviorP::Any
    initIndexedAnimationInterfaceArrayP::Any
    indexedAnimationInterfaceArrayP::Any
    resetAnimationBehavior_pGDGameLayer::Any
    velocityInterface::Any
    realX::Int64
    realY::Int64
    dimensionalBehavior_pGDGameLayer::Any
    gameLayerList::Any
    gameLayerDestroyedList::Any
    behaviorList::Any
    rectangleArrayOfArrays::Any
    linkedGDGameLayerList::Any
    tileSurfaces::Any
    spriteMask_pGDGameLayer::Any
    maskSource_pGDGameLayer::Bool
    assignment_pGDGameLayer::Int32
    maskAssignment_pGDGameLayer::Int32
    bitmapText::Any
    rectanglePath::Any
    strokeSurface::Any
    abilities::Any
    score_pGDGameLayer::Float64
    viewControl::Any
    field::Any
    fieldMask::Any
    barMaximum_pGDGameLayer::Int32
    barValue_pGDGameLayer::Float64
    scrollView::Any
    buttonEffect::Any
    styledText_pGDGameLayer::Any
    pathOverlay::Any
    emitters::Any
    tiledImage::Bool
    mirrored_pGDGameLayer::Bool
    unitWidth_pGDGameLayer::Int32
    fullWidth_pGDGameLayer::Int32
    panelMargins_pGDGameLayer::Any
    panelTiled_pGDGameLayer::Bool
    textureOffsetX::Float64
    textureOffsetY::Float64
    worldImage::Any
    recolorizer::Any
    skeleton::Any
    tiledScene::Any
    grid::Any
    pathFrame_pGDGameLayer::Bool
    pathOriginX_pGDGameLayer::Float64
    pathOriginY_pGDGameLayer::Float64
    hasPathBox_pGDGameLayer::Bool
    pathLeft_pGDGameLayer::Float64
    pathTop_pGDGameLayer::Float64
    pathRight_pGDGameLayer::Float64
    pathBottom_pGDGameLayer::Float64
    sliderAngle_pGDGameLayer::Int32
    viewOriginX::Int32
    renderView::Any
    lightMap::Any
    selector::Any
    minimap::Any
    chatBubble::Any
    viewOriginY::Int32
    viewZoom::Float64
    spriteRasterWidth_pGDGameLayer::Int32
    spriteRasterHeight_pGDGameLayer::Int32
    projectWidth_pGDGameLayer::Bool
    titleMenu::Any
    upgradePicker::Any
    gamepadTester::Any
    weaponHud::Any
    characterSelector::Any
    questPanel::Any
    gameOverDialog::Any
    dialogueBox::Any
    transition::Any
    dialog::Any
    shop::Any
    floatingLabel::Any
    sceneLayerVisible::Bool
    gdObject::Any
    primitiveDrawing::Any
    scalableProcessor::Any
    moveProcessor::Any
    processor::Any
    velocityBehavior::Any
    centeredTextBox_pGDGameLayer::Bool
    textChangeListener_pGDGameLayer::Any
    placementX_pGDGameLayer::Int32
    placementY_pGDGameLayer::Int32
    hasPlacement_pGDGameLayer::Bool
    timedAnimation_pGDGameLayer::Int32
    animationPaused::Bool
    pausedFrame_pGDGameLayer::Int32
    singleFrameElapsed_pGDGameLayer::Int64
    singleFrameDuration_pGDGameLayer::Int32
    textEntryActive::Bool
    textEntryValue::Any
    GDGameLayer() = new(nothing, nothing, nothing, Int32(0), Int32(0), Int32(0), Int32(0), nothing, nothing, nothing, nothing, nothing, Int64(0), Int64(0), nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, false, Int32(0), Int32(0), nothing, nothing, nothing, nothing, 0.0, nothing, nothing, nothing, Int32(0), 0.0, nothing, nothing, nothing, nothing, nothing, false, false, Int32(0), Int32(0), nothing, false, 0.0, 0.0, nothing, nothing, nothing, nothing, nothing, false, 0.0, 0.0, false, 0.0, 0.0, 0.0, 0.0, Int32(0), Int32(0), nothing, nothing, nothing, nothing, nothing, Int32(0), 0.0, Int32(0), Int32(0), false, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, false, nothing, nothing, nothing, nothing, nothing, nothing, false, nothing, Int32(0), Int32(0), false, Int32(0), false, Int32(0), Int64(0), Int32(0), false, nothing)
end

const GDGameLayer_HACK_ANIMATION_NAMEValue = Ref{Any}(nothing)
const GDGameLayer_HACK_ANIMATION_NAMESet = Ref(false)
function staticGet_HACK_ANIMATION_NAME(::Type{GDGameLayer})
    if !GDGameLayer_HACK_ANIMATION_NAMESet[]
        GDGameLayer_HACK_ANIMATION_NAMESet[] = true
        GDGameLayer_HACK_ANIMATION_NAMEValue[] = "ttack"
    end
    GDGameLayer_HACK_ANIMATION_NAMEValue[]
end
function staticSet_HACK_ANIMATION_NAME(::Type{GDGameLayer}, value)
    initializeJavaClass(GDGameLayer)
    GDGameLayer_HACK_ANIMATION_NAMESet[] = true
    GDGameLayer_HACK_ANIMATION_NAMEValue[] = value
end
const GDGameLayer_NO_TILE_SURFACESValue = Ref{Any}(nothing)
const GDGameLayer_NO_TILE_SURFACESSet = Ref(false)
function staticGet_NO_TILE_SURFACES(::Type{GDGameLayer})
    initializeJavaClass(GDGameLayer)
    if !GDGameLayer_NO_TILE_SURFACESSet[]
        GDGameLayer_NO_TILE_SURFACESSet[] = true
        GDGameLayer_NO_TILE_SURFACESValue[] = jNewArray(Int32, (0 % Int32), Int32(0))
    end
    GDGameLayer_NO_TILE_SURFACESValue[]
end
function staticSet_NO_TILE_SURFACES(::Type{GDGameLayer}, value)
    initializeJavaClass(GDGameLayer)
    GDGameLayer_NO_TILE_SURFACESSet[] = true
    GDGameLayer_NO_TILE_SURFACESValue[] = value
end
const GDGameLayer_NO_WORLD_IMAGEValue = Ref{Any}(nothing)
const GDGameLayer_NO_WORLD_IMAGESet = Ref(false)
function staticGet_NO_WORLD_IMAGE(::Type{GDGameLayer})
    initializeJavaClass(GDGameLayer)
    if !GDGameLayer_NO_WORLD_IMAGESet[]
        GDGameLayer_NO_WORLD_IMAGESet[] = true
        GDGameLayer_NO_WORLD_IMAGEValue[] = jNewArray(Any, (0 % Int32), nothing)
    end
    GDGameLayer_NO_WORLD_IMAGEValue[]
end
function staticSet_NO_WORLD_IMAGE(::Type{GDGameLayer}, value)
    initializeJavaClass(GDGameLayer)
    GDGameLayer_NO_WORLD_IMAGESet[] = true
    GDGameLayer_NO_WORLD_IMAGEValue[] = value
end
const GDGameLayer_SHARED_FRAME_FACTORYValue = Ref{Any}(nothing)
const GDGameLayer_SHARED_FRAME_FACTORYSet = Ref(false)
function staticGet_SHARED_FRAME_FACTORY(::Type{GDGameLayer})
    initializeJavaClass(GDGameLayer)
    if !GDGameLayer_SHARED_FRAME_FACTORYSet[]
        GDGameLayer_SHARED_FRAME_FACTORYSet[] = true
        GDGameLayer_SHARED_FRAME_FACTORYValue[] = Any[AllBinary.getFactoryInstance(NullRotationAnimationFactory)]
    end
    GDGameLayer_SHARED_FRAME_FACTORYValue[]
end
function staticSet_SHARED_FRAME_FACTORY(::Type{GDGameLayer}, value)
    initializeJavaClass(GDGameLayer)
    GDGameLayer_SHARED_FRAME_FACTORYSet[] = true
    GDGameLayer_SHARED_FRAME_FACTORYValue[] = value
end
const GDGameLayer_NO_EMITTERSValue = Ref{Any}(nothing)
const GDGameLayer_NO_EMITTERSSet = Ref(false)
function staticGet_NO_EMITTERS(::Type{GDGameLayer})
    initializeJavaClass(GDGameLayer)
    if !GDGameLayer_NO_EMITTERSSet[]
        GDGameLayer_NO_EMITTERSSet[] = true
        GDGameLayer_NO_EMITTERSValue[] = jNewArray(Any, (0 % Int32), nothing)
    end
    GDGameLayer_NO_EMITTERSValue[]
end
function staticSet_NO_EMITTERS(::Type{GDGameLayer}, value)
    initializeJavaClass(GDGameLayer)
    GDGameLayer_NO_EMITTERSSet[] = true
    GDGameLayer_NO_EMITTERSValue[] = value
end
const GDGameLayer_MAX_ANDROID_SPRITE_EDGEValue = Ref{Int32}(Int32(0))
const GDGameLayer_MAX_ANDROID_SPRITE_EDGESet = Ref(false)
function staticGet_MAX_ANDROID_SPRITE_EDGE(::Type{GDGameLayer})
    if !GDGameLayer_MAX_ANDROID_SPRITE_EDGESet[]
        GDGameLayer_MAX_ANDROID_SPRITE_EDGESet[] = true
        GDGameLayer_MAX_ANDROID_SPRITE_EDGEValue[] = (2048 % Int32)
    end
    GDGameLayer_MAX_ANDROID_SPRITE_EDGEValue[]
end
function staticSet_MAX_ANDROID_SPRITE_EDGE(::Type{GDGameLayer}, value)
    initializeJavaClass(GDGameLayer)
    GDGameLayer_MAX_ANDROID_SPRITE_EDGESet[] = true
    GDGameLayer_MAX_ANDROID_SPRITE_EDGEValue[] = value
end
const GDGameLayer_javaInit = JClassInit()
function initializeJavaClass(::Type{GDGameLayer})
    GDGameLayer_javaInit.state[] == 2 && return nothing
    jInitialize!(GDGameLayer_javaInit, GDGameLayer) do
        GDGameLayer_HACK_ANIMATION_NAMEValue[] = "ttack"
        GDGameLayer_HACK_ANIMATION_NAMESet[] = true
        GDGameLayer_NO_TILE_SURFACESValue[] = nothing
        GDGameLayer_NO_TILE_SURFACESSet[] = true
        GDGameLayer_NO_WORLD_IMAGEValue[] = nothing
        GDGameLayer_NO_WORLD_IMAGESet[] = true
        GDGameLayer_SHARED_FRAME_FACTORYValue[] = nothing
        GDGameLayer_SHARED_FRAME_FACTORYSet[] = true
        GDGameLayer_NO_EMITTERSValue[] = nothing
        GDGameLayer_NO_EMITTERSSet[] = true
        GDGameLayer_MAX_ANDROID_SPRITE_EDGEValue[] = (2048 % Int32)
        GDGameLayer_MAX_ANDROID_SPRITE_EDGESet[] = true
        initializeJavaClass(MultiPlayerGameLayer)
        GDGameLayer_HACK_ANIMATION_NAMEValue[] = "ttack"
        GDGameLayer_NO_TILE_SURFACESValue[] = jNewArray(Int32, (0 % Int32), Int32(0))
        GDGameLayer_NO_WORLD_IMAGEValue[] = jNewArray(Any, (0 % Int32), nothing)
        GDGameLayer_SHARED_FRAME_FACTORYValue[] = Any[AllBinary.getFactoryInstance(NullRotationAnimationFactory)]
        GDGameLayer_NO_EMITTERSValue[] = jNewArray(Any, (0 % Int32), nothing)
        GDGameLayer_MAX_ANDROID_SPRITE_EDGEValue[] = (2048 % Int32)
    end
    nothing
end


function initFieldsGDGameLayer(this::GDGameLayer)
    this.stringUtil = AllBinary.getInstance(StringUtil)
    this.frameUtil = AllBinary.getInstance(FrameUtil)
    this.scaleFactorFactory_pGDGameLayer = AllBinary.getInstance(ScaleFactorFactory)
    this.SCALE_FACTOR = this.scaleFactorFactory_pGDGameLayer.DEFAULT_SCALE_FACTOR
    this.SCALE_FACTOR2 = this.SCALE_FACTOR * (2 % Int32)
    this.quarterWidth = jSub((jShr(AllBinary.getHalfWidth(this), (1 % Int32))), (1 % Int32))
    this.quarterHeight = jSub((jShr(AllBinary.getHalfHeight(this), (1 % Int32))), (1 % Int32))
    
    
    this.indexedAnimationInterfaceArrayP = staticGet_NULL_INDEXED_ANIMATION_ARRAY(NullIndexedAnimationFactory)
    
    
    
    
    
    
    
    
    
    this.linkedGDGameLayerList = AllBinary.newBasicArrayListD()
    this.tileSurfaces = staticGet_NO_TILE_SURFACES(GDGameLayer)
    this.spriteMask_pGDGameLayer = this
    
    
    
    this.bitmapText = staticGet_EMPTY(GDBitmapText)
    this.rectanglePath = staticGet_EMPTY(GDRectanglePath)
    this.strokeSurface = staticGet_EMPTY(GDStrokeSurface)
    this.abilities = staticGet_EMPTY(GDAbilityBar)
    
    this.viewControl = staticGet_EMPTY(GDViewControl)
    this.field = staticGet_EMPTY(GDMarchingField)
    this.fieldMask = staticGet_EMPTY(GDMarchingField)
    
    
    this.scrollView = staticGet_EMPTY(GDScrollView)
    this.buttonEffect = staticGet_EMPTY(GDButtonEffect)
    this.styledText_pGDGameLayer = staticGet_NONE(GDRichText)
    this.pathOverlay = staticGet_EMPTY(GDPathMotion)
    this.emitters = staticGet_NO_EMITTERS(GDGameLayer)
    
    
    
    
    this.panelMargins_pGDGameLayer = jNewArray(Int32, (0 % Int32), Int32(0))
    
    
    
    this.worldImage = staticGet_NO_WORLD_IMAGE(GDGameLayer)
    this.recolorizer = staticGet_EMPTY(GDRecolorizer)
    this.skeleton = staticGet_EMPTY(GDSkeletalSprite)
    this.tiledScene = staticGet_EMPTY(GDTiledScene)
    this.grid = staticGet_EMPTY(GDMutableGrid)
    
    
    
    
    
    
    
    
    
    
    this.renderView = staticGet_EMPTY(GDRenderView)
    this.lightMap = staticGet_NONE(GDLightMap)
    this.selector = staticGet_NONE(GDLevelSelector)
    this.minimap = staticGet_NONE(GDMinimap)
    this.chatBubble = staticGet_NONE(GDChatBubble)
    
    this.viewZoom = 1.0
    
    
    
    this.titleMenu = staticGet_EMPTY(GDTitleMenu)
    this.upgradePicker = staticGet_EMPTY(GDUpgradePicker)
    this.gamepadTester = staticGet_NONE(GDGamepadTester)
    this.weaponHud = staticGet_EMPTY(GDWeaponHud)
    this.characterSelector = staticGet_EMPTY(GDCharacterSelector)
    this.questPanel = staticGet_EMPTY(Panel)
    this.gameOverDialog = staticGet_EMPTY(GDGameOverDialog)
    this.dialogueBox = staticGet_EMPTY(GDDialogueBox)
    this.transition = staticGet_NONE(GDFlashTransition)
    this.dialog = staticGet_EMPTY(GDSettingsDialog)
    this.shop = staticGet_EMPTY(GDShopDialog)
    this.floatingLabel = ""
    this.sceneLayerVisible = true
    
    
    this.scalableProcessor = AllBinary.getInstance(ScalableBaseProcessor)
    this.moveProcessor = jNewInner(jEnclosing(this, GDGameLayer), AllBinary.newMoveProcessor, this)
    this.processor = this.moveProcessor
    this.velocityBehavior = staticGet_instance(DragVelocityBehavior)
    
    this.textChangeListener_pGDGameLayer = jNewInner(jEnclosing(this, GDGameLayer), AllBinary.newGDTextChangeListener, this)
    
    
    
    this.timedAnimation_pGDGameLayer = -(1 % Int32)
    
    
    
    
    
    this.textEntryValue = ""
    nothing
end


function clipToSprite(this::GDGameLayer, source::jOverloadType(:GDGameLayer), anchorX, anchorY)
        anchorX = jAs(Float64, anchorX)
        anchorY = jAs(Float64, anchorY)
        if source === this
            return
        end
        this.spriteMask_pGDGameLayer = source
        this.maskAssignment_pGDGameLayer = source.assignment_pGDGameLayer
        source.maskSource_pGDGameLayer = true
        source.gdObject.maskAnchorX = anchorX
        source.gdObject.maskAnchorY = anchorY
        nothing
end


function initPathDrawing(this::GDGameLayer, absolute, fill, outline, thickness)
        fill = jAs(Int32, fill)
        outline = jAs(Int32, outline)
        thickness = jAs(Int32, thickness)
        AllBinary.initPathDrawing(this, absolute, fill, outline, thickness, true)
        nothing
end


function initPathDrawing(this::GDGameLayer, absolute, fill, outline, thickness, clearBetweenFrames)
        fill = jAs(Int32, fill)
        outline = jAs(Int32, outline)
        local drawing = AllBinary.newGDPrimitiveDrawing()
        drawing.clearBetweenFrames = clearBetweenFrames
        drawing.absolute = absolute
        AllBinary.color(drawing, true, fill)
        AllBinary.color(drawing, false, outline)
        drawing.outlineSize = thickness
        this.primitiveDrawing = drawing
        nothing
end


function initRectanglePath(this::GDGameLayer, width, height, horizontal, vertical, clockwise, corner, easing)
        width = jAs(Float64, width)
        height = jAs(Float64, height)
        horizontal = jAs(Float64, horizontal)
        vertical = jAs(Float64, vertical)
        this.rectanglePath = AllBinary.newGDRectanglePath(this, width, height, horizontal, vertical, clockwise, corner, easing)
        nothing
end


function rectangleCoordinate(::Type{GDGameLayer}, owners::jOverloadType(:BasicArrayList), property)
        initializeJavaClass(GDGameLayer)
        if AllBinary.size(owners) == (0 % Int32)
            return (0 % Int32)
        end
        local owner = (AllBinary.get(owners, (0 % Int32)))
        return jNarrow(Int32, jMath_round(AllBinary.value(owner.rectanglePath, property)))
end


function initAbilityBar(this::GDGameLayer, atlas, names, width, height, x, y, size, spacing, vertical, keys)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        size = jAs(Int32, size)
        spacing = jAs(Int32, spacing)
        this.abilities = AllBinary.newGDAbilityBar(atlas, names, width, height, x, y, size, spacing, vertical, keys)
        AllBinary.updateSize(this.gdObject, width, height)
        AllBinary.setWidth(this, width)
        AllBinary.setHeight(this, height)
        nothing
end


function control(this::GDGameLayer)
        if this.viewControl === staticGet_EMPTY(GDViewControl)
            this.viewControl = AllBinary.newGDViewControl()
        end
        return this.viewControl
end


function initField(this::GDGameLayer, width, height, cellWidth, cellHeight)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        cellWidth = jAs(Int32, cellWidth)
        cellHeight = jAs(Int32, cellHeight)
        this.field = AllBinary.newGDMarchingField(width, height, cellWidth, cellHeight)
        nothing
end


function initResourceBar(this::GDGameLayer, maximum, value)
        value = jAs(Float64, value)
        this.barMaximum_pGDGameLayer = maximum
        AllBinary.setBarValue(this, value)
        nothing
end


function barValue(this::GDGameLayer)
        return this.barValue_pGDGameLayer
end


function setBarValue(this::GDGameLayer, value)
        value = jAs(Float64, value)
        this.barValue_pGDGameLayer = Base.max((0 % Int32), Base.min(value, this.barMaximum_pGDGameLayer))
        local frame::Int32 = jNarrow(Int32, jMath_round(this.barValue_pGDGameLayer))
        if AllBinary.setAnimationByIndex(this.gdObject, frame)
            AllBinary.resetAnimation(this)
        end
        nothing
end


function score(this::GDGameLayer)
        return this.score_pGDGameLayer
end


function setScore(this::GDGameLayer, value)
        value = jAs(Float64, value)
        this.score_pGDGameLayer = value
        AllBinary.setText(this.bitmapText, jstr("@") * jstr(((value == Float64(jToInt64(value)) ? jstr(jToInt64(value)) : jstr(value)))))
        nothing
end


function initScore(this::GDGameLayer, asset, metrics, width, height, rgb, value)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        rgb = jAs(Int32, rgb)
        value = jAs(Float64, value)
        AllBinary.initBitmapText(this, asset, metrics, 1.0, (0 % Int32), (0xffffff % Int32), "")
        AllBinary.colorGlyphs(this.bitmapText, "0123456789-.", rgb)
        AllBinary.updateSize(this.gdObject, width, height)
        AllBinary.setWidth(this, width)
        AllBinary.setHeight(this, height)
        AllBinary.setScore(this, value)
        nothing
end


function initScrollView(this::GDGameLayer, asset, width, height, track, thumb)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        track = jAs(Int32, track)
        thumb = jAs(Int32, thumb)
        this.scrollView = AllBinary.newGDScrollView(asset, width, height, track, thumb)
        AllBinary.updateSize(this.gdObject, width, height)
        AllBinary.setWidth(this, width)
        AllBinary.setHeight(this, height)
        nothing
end


function textStyle(this::GDGameLayer)
        if this.styledText_pGDGameLayer === staticGet_NONE(GDRichText)
            this.styledText_pGDGameLayer = AllBinary.newGDRichText()
        end
        return this.styledText_pGDGameLayer
end


function setTextGeometry(this::GDGameLayer, width, height)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        AllBinary.updateSize(this.gdObject, width, height)
        AllBinary.setWidth(this, width)
        AllBinary.setHeight(this, height)
        nothing
end


function initBitmapText(this::GDGameLayer, image, metrics, scale, wrap, tint, initial)
        scale = jAs(Float64, scale)
        wrap = jAs(Int32, wrap)
        tint = jAs(Int32, tint)
        if this.bitmapText === staticGet_EMPTY(GDBitmapText)
            this.bitmapText = AllBinary.newGDBitmapText(image, metrics, scale, wrap, tint, initial)
        end
        nothing
end


function reflect(this::GDGameLayer, source::jOverloadType(:GDGameLayer), x, y, opacity)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        opacity = jAs(Int32, opacity)
        this.mirrored_pGDGameLayer = true
        local original = source.gdObject
        this.gdObject.zOrder = jSub(original.zOrder, (1 % Int32))
        AllBinary.setPosition(this, x, y, this.gdObject.zOrder)
        this.gdObject.opacity = Base.max((0 % Int32), Base.min((255 % Int32), opacity))
        this.gdObject.scaleX = original.scaleX
        if original.animation < jArrayLength(this.initIndexedAnimationInterfaceArrayP)
            this.gdObject.animation = original.animation
            AllBinary.setFrame(this.initIndexedAnimationInterfaceArrayP[original.animation + 1], AllBinary.getFrame(source.initIndexedAnimationInterfaceArrayP[original.animation + 1]))
        end
        AllBinary.setAngle(this.gdObject, jNarrow(Int16, jNeg(AllBinary.Angle(original))), this)
        AllBinary.updateGDObject(this, (0 % Int32))
        nothing
end


function configureUnits(this::GDGameLayer, unitWidth, width, height)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        if this.unitWidth_pGDGameLayer == (0 % Int32)
            this.unitWidth_pGDGameLayer = unitWidth
            this.fullWidth_pGDGameLayer = width
            AllBinary.updateSize(this.gdObject, width, height)
        end
        nothing
end


function setUnits(this::GDGameLayer, value)
        value = jAs(Float64, value)
        if this.unitWidth_pGDGameLayer > (0 % Int32)
            AllBinary.updateSize(this.gdObject, jNarrow(Int32, Base.max((0 % Int32), Base.min(this.fullWidth_pGDGameLayer, value * Float64(this.unitWidth_pGDGameLayer)))), this.gdObject.height)
        end
        nothing
end


function configurePanel(this::GDGameLayer, left, top, right, bottom, tiled)
        left = jAs(Int32, left)
        top = jAs(Int32, top)
        right = jAs(Int32, right)
        bottom = jAs(Int32, bottom)
        if jArrayLength(this.panelMargins_pGDGameLayer) == (0 % Int32)
            this.panelMargins_pGDGameLayer = Int32[left, top, right, bottom]
            this.panelTiled_pGDGameLayer = tiled
        end
        nothing
end


function initGrid(this::GDGameLayer, image, atlas, columns, rows, size, cells, solid)
        columns = jAs(Int32, columns)
        rows = jAs(Int32, rows)
        size = jAs(Int32, size)
        this.worldImage = Any[AllBinary.newGDWorldImage(image)]
        this.grid = AllBinary.newGDMutableGrid(this, atlas, columns, rows, size, cells, solid)
        nothing
end


function initTiledScene(this::GDGameLayer, image, map, mode, index, fps, speed)
        index = jAs(Int32, index)
        fps = jAs(Float64, fps)
        speed = jAs(Float64, speed)
        this.worldImage = Any[AllBinary.newGDWorldImage(image)]
        this.tiledScene = AllBinary.newGDTiledScene(map, mode, index, fps, speed)
        nothing
end


function pathBox(this::GDGameLayer, x1, y1, x2, y2)
        x1 = jAs(Int32, x1)
        y1 = jAs(Int32, y1)
        x2 = jAs(Int32, x2)
        y2 = jAs(Int32, y2)
        local sx::Float64 = Base.abs(this.gdObject.scaleX)
        local sy::Float64 = Base.abs(this.gdObject.scaleY)
        this.pathLeft_pGDGameLayer = jMul((jSub(Base.min(x1, x2), this.pathOriginX_pGDGameLayer)), sx)
        this.pathTop_pGDGameLayer = jMul((jSub(Base.min(y1, y2), this.pathOriginY_pGDGameLayer)), sy)
        this.pathRight_pGDGameLayer = jMul((jSub(Base.max(x1, x2), this.pathOriginX_pGDGameLayer)), sx)
        this.pathBottom_pGDGameLayer = jMul((jSub(Base.max(y1, y2), this.pathOriginY_pGDGameLayer)), sy)
        this.hasPathBox_pGDGameLayer = true
        nothing
end


function hasPathBox(this::GDGameLayer)
        return this.hasPathBox_pGDGameLayer && AllBinary.Angle(this.gdObject) == (0 % Int32)
end


function pathContact(this::GDGameLayer, other::jOverloadType(:GDGameLayer))
        return jAdd(AllBinary.getXP(this), this.pathRight_pGDGameLayer) >= jAdd(AllBinary.getXP(other), other.pathLeft_pGDGameLayer) && jAdd(AllBinary.getXP(other), other.pathRight_pGDGameLayer) >= jAdd(AllBinary.getXP(this), this.pathLeft_pGDGameLayer) && jAdd(AllBinary.getYP(this), this.pathBottom_pGDGameLayer) >= jAdd(AllBinary.getYP(other), other.pathTop_pGDGameLayer) && jAdd(AllBinary.getYP(other), other.pathBottom_pGDGameLayer) >= jAdd(AllBinary.getYP(this), this.pathTop_pGDGameLayer)
end


function hasPathOrigin(this::GDGameLayer)
        return this.pathFrame_pGDGameLayer && (this.pathOriginX_pGDGameLayer != 0.0 || this.pathOriginY_pGDGameLayer != 0.0)
end


function spriteOriginX(this::GDGameLayer)
        return jNarrow(Int32, jMath_round(jMul(this.pathOriginX_pGDGameLayer, Base.abs(this.gdObject.scaleX))))
end


function spriteOriginY(this::GDGameLayer)
        return jNarrow(Int32, jMath_round(jMul(this.pathOriginY_pGDGameLayer, Base.abs(this.gdObject.scaleY))))
end


function pathContains(this::GDGameLayer, x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        local sx::Float64 = Base.abs(this.gdObject.scaleX)
        local sy::Float64 = Base.abs(this.gdObject.scaleY)
        local dx::Float64 = jAdd(jSub(x, AllBinary.getXP(this)), this.pathOriginX_pGDGameLayer * sx)
        local dy::Float64 = jAdd(jSub(y, AllBinary.getYP(this)), this.pathOriginY_pGDGameLayer * sy)
        return dx >= 0.0 && dx < jMul(this.gdObject.width, sx) && dy >= 0.0 && dy < jMul(this.gdObject.height, sy)
end


function pathFrame(this::GDGameLayer, frame, originX, originY)
        originX = jAs(Float64, originX)
        originY = jAs(Float64, originY)
        this.hasPathBox_pGDGameLayer = false
        this.worldImage = frame
        this.pathFrame_pGDGameLayer = true
        this.pathOriginX_pGDGameLayer = originX
        this.pathOriginY_pGDGameLayer = originY
        nothing
end


function setSliderAngle(this::GDGameLayer, angle)
        angle = jAs(Int32, angle)
        this.sliderAngle_pGDGameLayer = (AllBinary.supportsSliderRotation(AllBinary.getInstance(GDCameraProjection)) ? angle : (0 % Int32))
        nothing
end


function sliderCoordinate(this::GDGameLayer, x, y, horizontal)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        if this.sliderAngle_pGDGameLayer == (0 % Int32)
            return (horizontal ? x : y)
        end
        local centerX::Float64 = jMul((jAdd(AllBinary.getXP(this), AllBinary.getX2(this))), 0.5)
        local centerY::Float64 = jMul((jAdd(AllBinary.getYP(this), AllBinary.getY2(this))), 0.5)
        local angle::Float64 = jMath_toRadians(this.sliderAngle_pGDGameLayer)
        local dx::Float64 = Float64(x) - centerX
        local dy::Float64 = Float64(y) - centerY
        return jNarrow(Int32, jMath_round((horizontal ? centerX + dx * jMath_cos(angle) + dy * jMath_sin(angle) : centerY - dx * jMath_sin(angle) + dy * jMath_cos(angle))))
end


function initSelector(this::GDGameLayer, resource, total, unlocked, showStars, positions)
        total = jAs(Int32, total)
        unlocked = jAs(Int32, unlocked)
        if this.selector === staticGet_NONE(GDLevelSelector)
            this.selector = AllBinary.newGDLevelSelector(resource, total, unlocked, showStars, positions)
        end
        nothing
end


function beginMap(this::GDGameLayer, follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed)
        padding = jAs(Float64, padding)
        range = jAs(Float64, range)
        speed = jAs(Float64, speed)
        left = jAs(Float64, left)
        top = jAs(Float64, top)
        areaWidth = jAs(Float64, areaWidth)
        areaHeight = jAs(Float64, areaHeight)
        shiftX = jAs(Int32, shiftX)
        shiftY = jAs(Int32, shiftY)
        elapsed = jAs(Int64, elapsed)
        if this.minimap === staticGet_NONE(GDMinimap)
            this.minimap = AllBinary.newGDMinimap()
        end
        AllBinary.begin_(this.minimap, this, follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed)
        nothing
end


function configureCharacterSelector(this::GDGameLayer, labels, bounds, animations)
        AllBinary.updateSize(this.gdObject, bounds[(0 % Int32) + 1], bounds[(1 % Int32) + 1])
        AllBinary.updateSize(this)
        this.characterSelector = AllBinary.newGDCharacterSelector(labels, bounds, animations)
        nothing
end


function configureWeaponHud(this::GDGameLayer, width, height, hotkeys)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        this.gdObject.width = width
        this.gdObject.height = height
        this.weaponHud = AllBinary.newGDWeaponHud(width, height, hotkeys)
        nothing
end


function configureUpgradePicker(this::GDGameLayer, title, subtitle, rerollText, rerolls, spacing, pause, darken, escape)
        rerolls = jAs(Int32, rerolls)
        spacing = jAs(Int32, spacing)
        this.upgradePicker = AllBinary.newGDUpgradePicker(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape)
        nothing
end


function configureCenteredText(this::GDGameLayer, width, height)
        this.centeredTextBox_pGDGameLayer = true
        this.gdObject.width = width
        this.gdObject.height = height
        AllBinary.updateSize(this)
        nothing
end


function hitTop(this::GDGameLayer)
        return jAs(Int32, jSub(AllBinary.getYP(this), ((this.centeredTextBox_pGDGameLayer ? jDivide(this.gdObject.height, (2 % Int32)) : (0 % Int32)))))
end


function hitBottom(this::GDGameLayer)
        return jAs(Int32, jSub(AllBinary.getY2(this), ((this.centeredTextBox_pGDGameLayer ? jDivide(this.gdObject.height, (2 % Int32)) : (0 % Int32)))))
end


function configureTextBackdrop(this::GDGameLayer, resource)
        AllBinary.textBackdrop(AllBinary.getInstance(GDCameraProjection), this, resource)
        nothing
end


function initGDGameLayer(this::GDGameLayer, primitiveDrawing::jOverloadType(:Animation), gameLayerList::jOverloadType(:BasicArrayList), gameLayerDestroyedList::jOverloadType(:BasicArrayList), behaviorList::jOverloadType(:BasicArrayList), velocityInterface::jOverloadType(:VelocityProperties), remoteInfo::jOverloadType(:RemoteInfo), groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo::jOverloadType(:Rectangle), rectangleArrayOfArrays, viewPosition::jOverloadType(:ViewPosition), gdObject::jOverloadType(:GDObject), animationBehavior::jOverloadType(:GDAnimationBehaviorBase), rotationAdjustment)
        jInitBase(:MultiPlayerGameLayer, this, remoteInfo, groupInterface, gdName, layerInfo, viewPosition)
        initFieldsGDGameLayer(this)
        this.primitiveDrawing = primitiveDrawing
        this.gameLayerList = gameLayerList
        this.gameLayerDestroyedList = gameLayerDestroyedList
        this.behaviorList = behaviorList
        this.gdObject = gdObject
        this.animationPaused = false
        this.projectWidth_pGDGameLayer = false
        this.velocityInterface = velocityInterface
        AllBinary.initPositionXYZ(this, this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder)
        AllBinary.initPosition(this)
        this.worldImage = gdObject.sharedFrame
        local factories = (jArrayLength(this.worldImage) == (0 % Int32) ? animationInterfaceFactoryInterfaceArray : staticGet_SHARED_FRAME_FACTORY(GDGameLayer))
        local size::Int32 = jArrayLength(factories)
        local spriteProjection = AllBinary.getInstance(GDCameraProjection)
        local rasterLimit::Int32 = (AllBinary.isAndroid(AndroidUtil) ? staticGet_MAX_ANDROID_SPRITE_EDGE(GDGameLayer) : staticGet_MAX_VALUE(Integer))
        local targetWidth::Int32 = AllBinary.Width(this.gdObject, staticGet_NULL_GRAPHICS(NullGraphics))
        local targetHeight::Int32 = AllBinary.Height(this.gdObject, staticGet_NULL_GRAPHICS(NullGraphics))
        local longestSide::Int32 = Base.max(targetWidth, targetHeight)
        if longestSide > rasterLimit && targetWidth > (0 % Int32) && targetHeight > (0 % Int32)
            this.spriteRasterWidth_pGDGameLayer = Base.max((1 % Int32), jNarrow(Int32, (jDivide(jNarrow(Int64, targetWidth) * jNarrow(Int64, rasterLimit), jNarrow(Int64, longestSide)))))
            this.spriteRasterHeight_pGDGameLayer = Base.max((1 % Int32), jNarrow(Int32, (jDivide(jNarrow(Int64, targetHeight) * jNarrow(Int64, rasterLimit), jNarrow(Int64, longestSide)))))
        else
            this.spriteRasterWidth_pGDGameLayer = (0 % Int32)
            this.spriteRasterHeight_pGDGameLayer = (0 % Int32)
        end
        let
            local index::Int32 = (0 % Int32)
            while index < size
            local animationName = AllBinary.getAnimationFromIndex(this.gdObject, index)
            local scaleProperties = AllBinary.newScaleProperties()
            scaleProperties.scaleX = jMul(this.gdObject.initScaleX, this.gdObject.customScale)
            scaleProperties.scaleY = jMul(this.gdObject.initScaleY, this.gdObject.customScale)
            scaleProperties.scaleWidth = (this.spriteRasterWidth_pGDGameLayer > (0 % Int32) ? this.spriteRasterWidth_pGDGameLayer : targetWidth)
            scaleProperties.scaleHeight = (this.spriteRasterHeight_pGDGameLayer > (0 % Int32) ? this.spriteRasterHeight_pGDGameLayer : targetHeight)
            if this.spriteRasterWidth_pGDGameLayer == (0 % Int32) && animationName != AllBinary.getInstance(StringUtil).EMPTY_STRING && jIndexOf(animationName, staticGet_HACK_ANIMATION_NAME(GDGameLayer)) >= (0 % Int32)
                scaleProperties.shouldScale = true
            end
            if !(Base.isa(factories[index + 1], CustomTextBoxIndexedAnimationFactory))
                AllBinary.setInitialScale(factories[index + 1], scaleProperties)
            end
                index += Int32(1)
            end
        end
        this.initIndexedAnimationInterfaceArrayP = AllBinary.init(animationBehavior, this.gdObject, factories)
        for animation in jIterable(this.initIndexedAnimationInterfaceArrayP)
            AllBinary.prepareSprite(spriteProjection, animation)
        end
        AllBinary.setIndexedAnimationInterfaceArray(this, this.initIndexedAnimationInterfaceArrayP)
        if AllBinary.getSize(this.initIndexedAnimationInterfaceArrayP[(0 % Int32) + 1]) >= (90 % Int32) && rotationAdjustment
            this.resetAnimationBehavior_pGDGameLayer = AllBinary.getInstance(ResetRotationAnimationBehavior)
        else
            this.resetAnimationBehavior_pGDGameLayer = AllBinary.getInstance(ResetAnimationBehavior)
        end
        AllBinary.add(animationBehavior, this)
        local dimensionalBehavior = nothing
        if jArrayLength(this.initIndexedAnimationInterfaceArrayP) > (0 % Int32) && AllBinary.isThreed(this.initIndexedAnimationInterfaceArrayP[(0 % Int32) + 1])
            dimensionalBehavior = AllBinary.newGDThreedBehavior(animationBehavior, (this.initIndexedAnimationInterfaceArrayP))
        else
            dimensionalBehavior = AllBinary.newGDTwodBehavior(animationBehavior)
        end
        this.dimensionalBehavior_pGDGameLayer = dimensionalBehavior
        this.combatBaseBehaviorP = AllBinary.newCombatBaseBehavior(AllBinary.getInstance(DamageableBaseBehavior), AllBinary.newGDDestroyableSimpleBehavior(this))
        AllBinary.reset(this.dimensionalBehavior_pGDGameLayer, this, gdObject)
        this.rectangleArrayOfArrays = rectangleArrayOfArrays
        nothing
end

function newGDGameLayer(primitiveDrawing::jOverloadType(:Animation), gameLayerList::jOverloadType(:BasicArrayList), gameLayerDestroyedList::jOverloadType(:BasicArrayList), behaviorList::jOverloadType(:BasicArrayList), velocityInterface::jOverloadType(:VelocityProperties), remoteInfo::jOverloadType(:RemoteInfo), groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo::jOverloadType(:Rectangle), rectangleArrayOfArrays, viewPosition::jOverloadType(:ViewPosition), gdObject::jOverloadType(:GDObject), animationBehavior::jOverloadType(:GDAnimationBehaviorBase), rotationAdjustment)
    initializeJavaClass(GDGameLayer)
    this = GDGameLayer()
    initGDGameLayer(this, primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, velocityInterface, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, viewPosition, gdObject, animationBehavior, rotationAdjustment)
    this
end


function hasCollisionMask(this::GDGameLayer)
        if this.rectangleArrayOfArrays !== nothing && jArrayLength(this.rectangleArrayOfArrays) > (0 % Int32) && jArrayLength(this.rectangleArrayOfArrays[(0 % Int32) + 1]) > (0 % Int32)
            return true
        else
            return false
        end
end


function setGDObject(this::GDGameLayer, gdObject::jOverloadType(:GDObject))
        this.assignment_pGDGameLayer += Int32(1)
        this.gamepadTester = staticGet_NONE(GDGamepadTester)
        this.strokeSurface = staticGet_EMPTY(GDStrokeSurface)
        if this.skeleton !== staticGet_EMPTY(GDSkeletalSprite)
            this.skeleton = staticGet_EMPTY(GDSkeletalSprite)
            this.worldImage = staticGet_NO_WORLD_IMAGE(GDGameLayer)
        end
        this.spriteMask_pGDGameLayer = this
        this.maskSource_pGDGameLayer = false
        local size::Int32 = jArrayLength(this.initIndexedAnimationInterfaceArrayP)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            AllBinary.resetFrameTime(this, this.initIndexedAnimationInterfaceArrayP[index + 1])
            AllBinary.setFrame(this.initIndexedAnimationInterfaceArrayP[index + 1], AllBinary.getFrameForAngle(this.frameUtil, jNarrow(Int16, (0 % Int32)), (1 % Int32)))
                index += Int32(1)
            end
        end
        gdObject.angleP = this.gdObject.angleP
        AllBinary.setAnimationArray(AllBinary.getAnimationBehavior(this.dimensionalBehavior_pGDGameLayer), this.initIndexedAnimationInterfaceArrayP)
        AllBinary.setIndexedAnimationInterfaceArray(this, this.initIndexedAnimationInterfaceArrayP)
        AllBinary.reset(this.dimensionalBehavior_pGDGameLayer, this, gdObject)
        this.gdObject = gdObject
        this.animationPaused = false
        this.projectWidth_pGDGameLayer = false
        this.recolorizer = staticGet_EMPTY(GDRecolorizer)
        this.mirrored_pGDGameLayer = false
        this.emitters = staticGet_NO_EMITTERS(GDGameLayer)
        AllBinary.initPositionXYZ(this, this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder)
        AllBinary.initPosition(this)
        AllBinary.setDestroyed(this, false)
        nothing
end


function set(this::GDGameLayer, gl::jOverloadType(:GL))
        local size::Int32 = jArrayLength(this.initIndexedAnimationInterfaceArrayP)
        local openGLSurfaceChangedInterface = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            openGLSurfaceChangedInterface = (this.initIndexedAnimationInterfaceArrayP[index + 1])
            AllBinary.set(openGLSurfaceChangedInterface, gl)
                index += Int32(1)
            end
        end
        nothing
end


function getVelocityProperties(this::GDGameLayer)
        return this.velocityInterface
end


function setRotation(this::GDGameLayer, angleAdjustment::Int16)
        AllBinary.setRotation(AllBinary.getAnimationBehavior(this.dimensionalBehavior_pGDGameLayer), this, angleAdjustment)
        nothing
end


function getInitIndexedAnimationInterfaceArray(this::GDGameLayer)
        return this.initIndexedAnimationInterfaceArrayP
end


function setIndexedAnimationInterfaceArray(this::GDGameLayer, animationInterface)
        this.indexedAnimationInterfaceArrayP = animationInterface
        nothing
end


function getIndexedAnimationInterfaceArray(this::GDGameLayer)
        return this.indexedAnimationInterfaceArrayP
end


function getIndexedAnimationInterface(this::GDGameLayer)
        return this.indexedAnimationInterfaceArrayP[this.gdObject.animation + 1]
end


function getCombatBaseBehavior(this::GDGameLayer)
        return this.combatBaseBehaviorP
end


function damage(this::GDGameLayer, damage, damageType)
        damage = jAs(Int32, damage)
        damageType = jAs(Int32, damageType)
        AllBinary.damage(AllBinary.getDamageableBaseBehavior(this.combatBaseBehaviorP), damage, damageType)
        nothing
end


function getDamage(this::GDGameLayer, damageType)
        damageType = jAs(Int32, damageType)
        return jAs(Int32, AllBinary.getDamage(AllBinary.getDamageableBaseBehavior(this.combatBaseBehaviorP), damageType))
end


function isDestroyed(this::GDGameLayer)
        return AllBinary.isDestroyed(AllBinary.getDestroyableBaseBehavior(this.combatBaseBehaviorP))
end


function setDestroyed(this::GDGameLayer, destroyed)
        AllBinary.remove(this.gameLayerList, this)
        AllBinary.add(this.gameLayerDestroyedList, this)
        AllBinary.setDestroyed(AllBinary.getDestroyableBaseBehavior(this.combatBaseBehaviorP), destroyed)
        nothing
end


function move(this::GDGameLayer)
        local velocityX::Int64 = AllBinary.getUnscaled(AllBinary.getVelocityXBasicDecimalP(this.velocityInterface))
        local velocityY::Int64 = AllBinary.getUnscaled(AllBinary.getVelocityYBasicDecimalP(this.velocityInterface))
        this.realX = this.realX + velocityX
        this.realY = this.realY + velocityY
        local scaleFactorValue::Int32 = this.scaleFactorFactory_pGDGameLayer.DEFAULT_SCALE_VALUE
        local x::Int32 = jNarrow(Int32, (jDivide(this.realX, jNarrow(Int64, scaleFactorValue))))
        local y::Int32 = jNarrow(Int32, (jDivide(this.realY, jNarrow(Int64, scaleFactorValue))))
        jSuperInvoke(AllBinary.setPosition, MultiPlayerGameLayer, this, x, y, this.z)
        nothing
end


function isMovingX(this::GDGameLayer)
        return jNarrow(Int32, (jDivide(AllBinary.getScaled(AllBinary.getVelocityXBasicDecimalP(this.velocityInterface)), this.SCALE_FACTOR)))
end


function isMovingY(this::GDGameLayer)
        return jNarrow(Int32, (jDivide(AllBinary.getScaled(AllBinary.getVelocityYBasicDecimalP(this.velocityInterface)), this.SCALE_FACTOR)))
end


function setPosition(this::GDGameLayer, x, y, z)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        z = jAs(Int32, z)
        jSuperInvoke(AllBinary.setPosition, MultiPlayerGameLayer, this, x, y, z)
        local scaleFactorValue::Int32 = AllBinary.getInstance(ScaleFactorFactory).DEFAULT_SCALE_VALUE
        this.realX = jNarrow(Int64, x * scaleFactorValue)
        this.realY = jNarrow(Int64, y * scaleFactorValue)
        nothing
end


function AddForceUsingPolarCoordinates(this::GDGameLayer, angle::AbstractFloat, length::AbstractFloat, clearing::AbstractFloat)
        angle = jAs(Float64, angle)
        length = jAs(Float64, length)
        clearing = jAs(Float64, clearing)
        AllBinary.AddForceUsingPolarCoordinates(this, Float32(angle), Float32(length), Float32(clearing))
        nothing
end


function AddForceUsingPolarCoordinates(this::GDGameLayer, angle::Float32, length::Float32, clearing::Float32)
        angle = jAs(Float32, angle)
        length = jAs(Float32, length)
        clearing = jAs(Float32, clearing)
        local adjustedAngle::Int16 = (jToInt32(angle) % Int16)
        while jNarrow(Int32, adjustedAngle) > (359 % Int32)
            adjustedAngle = jCompound(jSub, adjustedAngle, (360 % Int32))
        end
        while jNarrow(Int32, adjustedAngle) < (0 % Int32)
            adjustedAngle = jCompound(jAdd, adjustedAngle, (360 % Int32))
        end
        this.gdObject.forceAngle = jNarrow(Int32, adjustedAngle)
        AllBinary.setVelocityi(this.velocityInterface, jToInt64(length) * jNarrow(Int64, this.SCALE_FACTOR2), jNarrow(Int32, adjustedAngle), (0 % Int32))
        if clearing == 1.0f0
            if this.processor === this.moveProcessor
                this.processor = jNewInner(jEnclosing(this, GDGameLayer), AllBinary.newMoveAndUpdateProcessor, this)
            end
        end
        nothing
end


function linearVelocityAngle(this::GDGameLayer)
        local vx::Int64 = AllBinary.getUnscaled(AllBinary.getVelocityXBasicDecimalP(AllBinary.getVelocityProperties(this)))
        local vy::Int64 = AllBinary.getUnscaled(AllBinary.getVelocityYBasicDecimalP(AllBinary.getVelocityProperties(this)))
        return jNarrow(Int32, jMath_round(jMath_toDegrees(jMath_atan2(vy, vx))))
end


function StopForce(this::GDGameLayer)
        AllBinary.setVelocityi(this.velocityInterface, (0 % Int32), (0 % Int32), (0 % Int32))
        nothing
end


function AddForce(this::GDGameLayer, x::AbstractFloat, y::AbstractFloat)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        AllBinary.AddForce(this, jNarrow(Int32, jMath_round(x)), jNarrow(Int32, jMath_round(y)))
        nothing
end


function AddForce(this::GDGameLayer, x::Union{Signed,UInt16}, y::Union{Signed,UInt16})
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        AllBinary.setint(AllBinary.getVelocityXBasicDecimalP(this.velocityInterface), x * this.SCALE_FACTOR2)
        AllBinary.setint(AllBinary.getVelocityYBasicDecimalP(this.velocityInterface), y * this.SCALE_FACTOR2)
        nothing
end


function rememberPlacement(this::GDGameLayer)
        this.placementX_pGDGameLayer = this.gdObject.xP
        this.placementY_pGDGameLayer = this.gdObject.yP
        this.hasPlacement_pGDGameLayer = true
        nothing
end


function restorePlacement(this::GDGameLayer)
        if this.titleMenu !== staticGet_EMPTY(GDTitleMenu)
            AllBinary.reset(this.titleMenu, this)
        end
        if this.upgradePicker !== staticGet_EMPTY(GDUpgradePicker)
            AllBinary.reset(this.upgradePicker)
        end
        if this.characterSelector !== staticGet_EMPTY(GDCharacterSelector)
            AllBinary.reset(this.characterSelector)
        end
        if this.gameOverDialog !== staticGet_EMPTY(GDGameOverDialog)
            AllBinary.reset(this.gameOverDialog)
        end
        if this.dialogueBox !== staticGet_EMPTY(GDDialogueBox)
            AllBinary.reset(this.dialogueBox)
        end
        this.transition = staticGet_NONE(GDFlashTransition)
        this.textEntryActive = false
        this.textEntryValue = ""
        if this.dialog !== staticGet_EMPTY(GDSettingsDialog)
            AllBinary.reset(this.dialog, this)
        end
        if this.shop !== staticGet_EMPTY(GDShopDialog)
            AllBinary.reset(this.shop, this)
        end
        this.floatingLabel = ""
        if this.hasPlacement_pGDGameLayer
            AllBinary.setX(this.gdObject, this.placementX_pGDGameLayer)
            AllBinary.setY(this.gdObject, this.placementY_pGDGameLayer)
            AllBinary.updatePosition(this)
        end
        nothing
end


function updatePosition(this::GDGameLayer)
        AllBinary.setPosition(this, this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder)
        nothing
end


function updateSize(this::GDGameLayer)
        AllBinary.setWidth(this, this.gdObject.width)
        AllBinary.setHeight(this, this.gdObject.height)
        nothing
end


function process(this::GDGameLayer, timeDelta)
        timeDelta = jAs(Int64, timeDelta)
        AllBinary.processt(this.processor, timeDelta)
        nothing
end


function updateGDObject(this::GDGameLayer, timeDelta)
        timeDelta = jAs(Int64, timeDelta)
        AllBinary.setX(this.gdObject, this.x)
        AllBinary.setY(this.gdObject, this.y)
        AllBinary.updateRotation(this, timeDelta)
        local opacity::Int32 = jNarrow(Int32, this.gdObject.opacity)
        if opacity < (0 % Int32)
            opacity = (0 % Int32)
        end
        local size::Int32 = jArrayLength(this.initIndexedAnimationInterfaceArrayP)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            AllBinary.setAlpha(this.initIndexedAnimationInterfaceArrayP[index + 1], opacity)
            AllBinary.process(this.scalableProcessor, this, this.initIndexedAnimationInterfaceArrayP[index + 1])
            if this.gdObject.basicColor != AllBinary.getInstance(BasicColorFactory).NULL_COLOR
                AllBinary.changeBasicColor(this.initIndexedAnimationInterfaceArrayP[index + 1], this.gdObject.basicColor)
            end
                index += Int32(1)
            end
        end
        nothing
end


function hasAnimationEnded(this::GDGameLayer)
        local current = this.initIndexedAnimationInterfaceArrayP[this.gdObject.animation + 1]
        return AllBinary.hasAnimationEnded(GDIndividualAnimationBehavior, current)
end


function resetFrameTime(this::GDGameLayer, animation::jOverloadType(:IndexedAnimation))
        if Base.isa(AllBinary.getAnimationBehavior(animation), IndexedAnimationBehavior)
            local behavior = (AllBinary.getAnimationBehavior(animation))
            behavior.elapsedTime = (0 % Int32)
        end
        nothing
end


function pauseAnimation(this::GDGameLayer)
        this.pausedFrame_pGDGameLayer = AllBinary.getFrame(AllBinary.getIndexedAnimationInterface(this))
        this.animationPaused = true
        nothing
end


function changeFrame(this::GDGameLayer, frame)
        frame = jAs(Int32, frame)
        AllBinary.setFrame(AllBinary.getIndexedAnimationInterface(this), frame)
        this.pausedFrame_pGDGameLayer = frame
        nothing
end


function advanceSingleFrame(this::GDGameLayer, delta, duration)
        delta = jAs(Int64, delta)
        if this.timedAnimation_pGDGameLayer != this.gdObject.animation
            this.timedAnimation_pGDGameLayer = this.gdObject.animation
            this.singleFrameElapsed_pGDGameLayer = Int64(0)
        end
        this.singleFrameDuration_pGDGameLayer = duration
        if !this.animationPaused && duration >= (0 % Int32) && this.singleFrameElapsed_pGDGameLayer < jNarrow(Int64, duration)
            this.singleFrameElapsed_pGDGameLayer = jCompound(jAdd, this.singleFrameElapsed_pGDGameLayer, jMath_round(jMul(delta, Base.abs(Float64(this.gdObject.timeScale)))))
        end
        nothing
end


function singleFrameEnded(this::GDGameLayer)
        if this.timedAnimation_pGDGameLayer != this.gdObject.animation
            return false
        end
        return this.singleFrameDuration_pGDGameLayer >= (0 % Int32) && this.singleFrameElapsed_pGDGameLayer >= jNarrow(Int64, this.singleFrameDuration_pGDGameLayer)
end


function resetAnimation(this::GDGameLayer)
        this.pausedFrame_pGDGameLayer = (0 % Int32)
        this.timedAnimation_pGDGameLayer = -(1 % Int32)
        AllBinary.resetFrameTime(this, this.initIndexedAnimationInterfaceArrayP[this.gdObject.animation + 1])
        AllBinary.resetAnimation(this.resetAnimationBehavior_pGDGameLayer, this.indexedAnimationInterfaceArrayP, this.gdObject.animation)
        nothing
end


function animate(this::GDGameLayer, timeDelta)
        timeDelta = jAs(Int64, timeDelta)
        AllBinary.reduce(this.velocityBehavior, this.velocityInterface, (30 % Int32), (100 % Int32))
        if this.gdObject.video != staticGet_EMPTY(GDVideoTimeline)
            local clip = this.gdObject.video
            AllBinary.advance(clip, timeDelta)
            let jO = this.gdObject; jO.animation = AllBinary.strip(clip); end
            AllBinary.changeFrame(this, AllBinary.offset(clip))
        elseif this.animationPaused
            local current = AllBinary.getIndexedAnimationInterface(this)
            if AllBinary.getFrame(current) != this.pausedFrame_pGDGameLayer && this.pausedFrame_pGDGameLayer >= (0 % Int32) && this.pausedFrame_pGDGameLayer < AllBinary.getSize(current)
                AllBinary.setFrame(current, this.pausedFrame_pGDGameLayer)
            end
        else
            AllBinary.animate(AllBinary.getAnimationBehavior(this.dimensionalBehavior_pGDGameLayer), this.gdObject, this.initIndexedAnimationInterfaceArrayP, timeDelta)
        end
        AllBinary.nextFrame(this.primitiveDrawing)
        nothing
end


function updateRotation(this::GDGameLayer, timeDelta)
        timeDelta = jAs(Int64, timeDelta)
        AllBinary.updateRotation(this.dimensionalBehavior_pGDGameLayer, this, timeDelta)
        nothing
end


function setScaleWidth(this::GDGameLayer, value)
        value = jAs(Float32, value)
        this.gdObject.scaleX = value
        this.projectWidth_pGDGameLayer = AllBinary.supportsWidthScale(AllBinary.getInstance(GDCameraProjection)) && this.scalableProcessor === AllBinary.getInstance(ScalableBaseProcessor)
        if !this.projectWidth_pGDGameLayer
            AllBinary.setScalable(this)
            AllBinary.updateGDObject(this, (0 % Int32))
        end
        AllBinary.updateSize(this)
        nothing
end


function setScalable(this::GDGameLayer)
        this.projectWidth_pGDGameLayer = false
        if this.scalableProcessor === AllBinary.getInstance(ScalableBaseProcessor)
            local size::Int32 = jArrayLength(this.initIndexedAnimationInterfaceArrayP)
            let
                local index::Int32 = (0 % Int32)
                while index < size
                AllBinary.setMaxScale(this.initIndexedAnimationInterfaceArrayP[index + 1], 5.0f0, 5.0f0)
                    index += Int32(1)
                end
            end
        end
        this.scalableProcessor = AllBinary.getInstance(ScalableProcessor)
        nothing
end


function isDestination(this::GDGameLayer, gdGameLayer::jOverloadType(:GDGameLayer))
        throw(jNewException("RuntimeException"))
end


function AnimationFrameCount(this::GDGameLayer)
        return jAs(Int32, AllBinary.getSize(AllBinary.getIndexedAnimationInterface(this)))
end


function paint(this::GDGameLayer, graphics::jOverloadType(:Graphics))
        AllBinary.paintView(this, graphics, this.viewOriginX, this.viewOriginY, false)
        nothing
end


function paintView(this::GDGameLayer, graphics::jOverloadType(:Graphics), originX, originY, captured)
        originX = jAs(Int32, originX)
        originY = jAs(Int32, originY)
        if this.maskSource_pGDGameLayer
            return
        end
        local source = this.spriteMask_pGDGameLayer
        if source === this || !source.maskSource_pGDGameLayer || source.assignment_pGDGameLayer != this.maskAssignment_pGDGameLayer
            AllBinary.paintContents(this, graphics, originX, originY, captured)
            return
        end
        local mask = source.gdObject
        local width::Int32 = jMath_round(jMul(mask.width, Base.abs(mask.scaleX)))
        local height::Int32 = jMath_round(jMul(mask.height, Base.abs(mask.scaleY)))
        if width <= (0 % Int32) || height <= (0 % Int32)
            return
        end
        local x::Int32 = jSub(jSub(AllBinary.getXP(source), ((captured ? jConditionalAs(originX, jConditionalType(Int32, jFieldType(source, :viewOriginX))) : jConditionalAs(source.viewOriginX, jConditionalType(Int32, jFieldType(source, :viewOriginX)))))), jNarrow(Int32, jMath_round(jMul(width, mask.maskAnchorX))))
        local y::Int32 = jSub(jSub(AllBinary.getYP(source), ((captured ? jConditionalAs(originY, jConditionalType(Int32, jFieldType(source, :viewOriginY))) : jConditionalAs(source.viewOriginY, jConditionalType(Int32, jFieldType(source, :viewOriginY)))))), jNarrow(Int32, jMath_round(jMul(height, mask.maskAnchorY))))
        local clipX::Int32 = AllBinary.getClipX(graphics)
        local clipY::Int32 = AllBinary.getClipY(graphics)
        local clipWidth::Int32 = AllBinary.getClipWidth(graphics)
        local clipHeight::Int32 = AllBinary.getClipHeight(graphics)
        local projection = AllBinary.getInstance(GDCameraProjection)
        local saved::Int32 = AllBinary.clipViewport(projection, graphics, x, y, width, height)
        try
            AllBinary.paintContents(this, graphics, originX, originY, captured)
        finally
            AllBinary.restoreViewport(projection, graphics, saved, clipX, clipY, clipWidth, clipHeight)
        end
        nothing
end


function paintContents(this::GDGameLayer, graphics::jOverloadType(:Graphics), originX, originY, captured)
        originX = jAs(Int32, originX)
        originY = jAs(Int32, originY)
        if !this.sceneLayerVisible
            return
        end
        if jArrayLength(this.transition) != (0 % Int32)
            AllBinary.paint(this.transition[(0 % Int32) + 1], graphics)
            return
        end
        if this.lightMap !== staticGet_NONE(GDLightMap)
            AllBinary.paint(this.lightMap, graphics)
            return
        end
        if this.chatBubble !== staticGet_NONE(GDChatBubble)
            AllBinary.paint(this.chatBubble, graphics, this)
            return
        end
        try
            jSuperInvoke(AllBinary.paintFirst, MultiPlayerGameLayer, this, graphics)
            local viewPosition = AllBinary.getViewPosition(this)
            local x::Int32 = jSub(AllBinary.getX(viewPosition), originX)
            local y::Int32 = jSub(AllBinary.getY(viewPosition), originY)
            if this.strokeSurface !== staticGet_EMPTY(GDStrokeSurface)
                AllBinary.paint(this.strokeSurface, graphics, x, y)
                return
            end
            if !captured && this.renderView !== staticGet_EMPTY(GDRenderView) && AllBinary.paint(this.renderView, graphics, x, y, this.gdObject.width, this.gdObject.height)
                return
            end
            local zoom::Float64 = (captured ? 1.0 : this.viewZoom)
            local projection = AllBinary.getInstance(GDCameraProjection)
            local widthScale::Float32 = (this.projectWidth_pGDGameLayer ? Base.abs(this.gdObject.scaleX) : 1.0f0)
            if widthScale == 0.0f0
                return
            end
            local spriteGraphics = (widthScale == 1.0f0 ? graphics : AllBinary.scaleWidth(projection, graphics, widthScale, x))
            if this.mirrored_pGDGameLayer
                AllBinary.reflect(projection, graphics, zoom, y, this.gdObject.height)
            elseif zoom != 1.0
                AllBinary.transform(projection, graphics, zoom)
            end
            if this.sliderAngle_pGDGameLayer != (0 % Int32)
                AllBinary.rotateSlider(projection, graphics, zoom, this.sliderAngle_pGDGameLayer, jAdd(x, jDivide((jSub(AllBinary.getX2(this), AllBinary.getXP(this))), (2 % Int32))), jAdd(y, jDivide((jSub(AllBinary.getY2(this), AllBinary.getYP(this))), (2 % Int32))))
            end
            local palette = this.recolorizer
            local fade::Bool = this.gdObject.opacity < (255 % Int32) && ((palette === staticGet_EMPTY(GDRecolorizer) ? jArrayLength(this.worldImage) == (0 % Int32) : this.tiledImage || jArrayLength(this.panelMargins_pGDGameLayer) > (0 % Int32)))
            local previousAlpha::Float32 = (fade ? AllBinary.beginOpacity(projection, graphics, Base.max(0.0f0, jDivide(this.gdObject.opacity, 255.0f0))) : 1.0f0)
            try
                if this.field !== staticGet_EMPTY(GDMarchingField)
                    AllBinary.paintFill(this.field, graphics)
                end
                if this.fieldMask !== staticGet_EMPTY(GDMarchingField) && jArrayLength(this.worldImage) > (0 % Int32)
                    AllBinary.paint(this.fieldMask, spriteGraphics, this.worldImage[(0 % Int32) + 1], x, y)
                    return
                end
                if jArrayLength(this.emitters) != (0 % Int32)
                    AllBinary.paint(this.emitters[(0 % Int32) + 1], graphics, x, y)
                    return
                end
                if this.pathOverlay !== staticGet_EMPTY(GDPathMotion)
                    AllBinary.paint(this.pathOverlay, this, graphics, x, y)
                end
                if this.viewControl !== staticGet_EMPTY(GDViewControl)
                    AllBinary.paint(this.viewControl, graphics, x, y)
                    return
                end
                if this.dialogueBox !== staticGet_EMPTY(GDDialogueBox)
                    AllBinary.paint(this.dialogueBox, graphics, x, y, this.gdObject.width, this.gdObject.height)
                    return
                end
                if this.gameOverDialog !== staticGet_EMPTY(GDGameOverDialog)
                    AllBinary.paint(this.gameOverDialog, graphics, x, y, this.gdObject.width, this.gdObject.height)
                    return
                end
                if this.questPanel !== staticGet_EMPTY(Panel)
                    AllBinary.paint(this.questPanel, graphics, x, y)
                    return
                end
                if this.characterSelector !== staticGet_EMPTY(GDCharacterSelector)
                    AllBinary.paint(this.characterSelector, graphics, x, y)
                    return
                end
                if this.weaponHud !== staticGet_EMPTY(GDWeaponHud)
                    AllBinary.paint(this.weaponHud, graphics, x, y, jCurrentTimeMillis())
                    return
                end
                if jArrayLength(this.gamepadTester) > (0 % Int32)
                    AllBinary.paint(this.gamepadTester[(0 % Int32) + 1], graphics, this, x, y)
                    return
                end
                if this.upgradePicker !== staticGet_EMPTY(GDUpgradePicker)
                    AllBinary.paint(this.upgradePicker, graphics, x, y, this.gdObject.width, this.gdObject.height)
                    return
                end
                if this.abilities !== staticGet_EMPTY(GDAbilityBar)
                    AllBinary.paint(this.abilities, graphics, x, y)
                    return
                end
                if this.buttonEffect !== staticGet_EMPTY(GDButtonEffect) && AllBinary.paint(this.buttonEffect, graphics, x, y)
                    return
                end
                if this.scrollView !== staticGet_EMPTY(GDScrollView)
                    AllBinary.paint(this.scrollView, graphics, x, y)
                    return
                end
                if this.styledText_pGDGameLayer !== staticGet_NONE(GDRichText) && AllBinary.paint(this.styledText_pGDGameLayer, graphics, this, x, y)
                    AllBinary.paintXY(this.primitiveDrawing, graphics, x, y)
                elseif jArrayLength(this.worldImage) > (0 % Int32) || palette !== staticGet_EMPTY(GDRecolorizer)
                    local image = (palette === staticGet_EMPTY(GDRecolorizer) ? this.worldImage[(0 % Int32) + 1] : AllBinary.frame(palette, this.gdObject.animation, AllBinary.getFrame(AllBinary.getIndexedAnimationInterface(this))))
                    if this.pathFrame_pGDGameLayer
                        local sx::Float32 = Base.abs(this.gdObject.scaleX)
                        local sy::Float32 = Base.abs(this.gdObject.scaleY)
                        AllBinary.draw(image, graphics, x - jNarrow(Int32, jMath_round(this.pathOriginX_pGDGameLayer * Float64(sx))), y - jNarrow(Int32, jMath_round(this.pathOriginY_pGDGameLayer * Float64(sy))), AllBinary.Angle(this.gdObject), jMath_round(jMul(this.gdObject.width, sx)), jMath_round(jMul(this.gdObject.height, sy)))
                    elseif jArrayLength(this.panelMargins_pGDGameLayer) > (0 % Int32)
                        AllBinary.panel(image, graphics, x, y, this.gdObject.width, this.gdObject.height, this.panelMargins_pGDGameLayer, this.panelTiled_pGDGameLayer)
                    elseif this.tiledImage
                        AllBinary.tile(image, graphics, x, y, this.gdObject.width, this.gdObject.height, (jToInt32(jMath_floor(this.textureOffsetX)) % Int32), (jToInt32(jMath_floor(this.textureOffsetY)) % Int32), jNarrow(Int32, this.gdObject.opacity))
                    else
                        local rgb::Int32 = (this.gdObject.basicColor == AllBinary.getInstance(BasicColorFactory).NULL_COLOR ? (0xffffff % Int32) : AllBinary.intValue(this.gdObject.basicColor) & (0xffffff % Int32))
                        local opacity::Int32 = Base.max((0 % Int32), Base.min((255 % Int32), jNarrow(Int32, this.gdObject.opacity)))
                        if this.worldImage === this.gdObject.sharedFrame && jArrayLength(this.worldImage) > (0 % Int32) && palette === staticGet_EMPTY(GDRecolorizer) && rgb == (0xffffff % Int32) && opacity == (255 % Int32) && AllBinary.Angle(this.gdObject) == (0 % Int32) && this.gdObject.width == AllBinary.getWidth(AllBinary.getSource(image)) && this.gdObject.height == AllBinary.getHeight(AllBinary.getSource(image))
                            AllBinary.drawImage(graphics, AllBinary.getSource(image), x, y, staticGet_LEFT(Graphics) | staticGet_TOP(Graphics))
                        else
                            AllBinary.draw(image, graphics, jSub(x, AllBinary.offsetX(this.skeleton, this.gdObject.width)), jSub(y, AllBinary.offsetY(this.skeleton, this.gdObject.height)), AllBinary.Angle(this.gdObject), this.gdObject.width, this.gdObject.height, (opacity << (24 % Int32)) | rgb)
                        end
                    end
                elseif this.bitmapText === staticGet_EMPTY(GDBitmapText)
                    if this.centeredTextBox_pGDGameLayer
                        local text = (this.initIndexedAnimationInterfaceArrayP[(0 % Int32) + 1])
                        local textX::Int32 = jAdd(x, jDivide((jSub(this.gdObject.width, AllBinary.getWidth(text))), (2 % Int32)))
                        local textY::Int32 = jSub(y, jDivide(AllBinary.getFontHeight(text), (2 % Int32)))
                        AllBinary.paintXY(this.indexedAnimationInterfaceArrayP[this.gdObject.animation + 1], spriteGraphics, textX, textY)
                    elseif this.spriteRasterWidth_pGDGameLayer > (0 % Int32)
                        local width::Int32 = this.gdObject.width
                        local height::Int32 = this.gdObject.height
                        local left::Int32 = AllBinary.getClipX(spriteGraphics)
                        local top::Int32 = AllBinary.getClipY(spriteGraphics)
                        local clipWidth::Int32 = AllBinary.getClipWidth(spriteGraphics)
                        local clipHeight::Int32 = AllBinary.getClipHeight(spriteGraphics)
                        local saved::Int32 = AllBinary.clipViewport(projection, spriteGraphics, x, y, width, height)
                        try
                            local transformed::Bool = AllBinary.viewport(projection, spriteGraphics, x, y, jDivide(Float32(width), Float32(this.spriteRasterWidth_pGDGameLayer)), jDivide(Float32(height), Float32(this.spriteRasterHeight_pGDGameLayer)))
                            AllBinary.paintXY(this.indexedAnimationInterfaceArrayP[this.gdObject.animation + 1], spriteGraphics, (transformed ? (0 % Int32) : x), (transformed ? (0 % Int32) : y))
                        finally
                            AllBinary.restoreViewport(projection, spriteGraphics, saved, left, top, clipWidth, clipHeight)
                        end
                    else
                        AllBinary.paintXY(this.indexedAnimationInterfaceArrayP[this.gdObject.animation + 1], spriteGraphics, x, y)
                    end
                    AllBinary.paintXY(this.primitiveDrawing, graphics, x, y)
                elseif this.gdObject.opacity > (0 % Int32)
                    AllBinary.paint(this.bitmapText, graphics, x, y)
                end
            finally
                if fade
                    AllBinary.endOpacity(projection, graphics, previousAlpha)
                end
                if this.sliderAngle_pGDGameLayer != (0 % Int32) || this.mirrored_pGDGameLayer || zoom != 1.0
                    AllBinary.transform(projection, graphics, 1.0)
                end
            end
            if this.titleMenu !== staticGet_EMPTY(GDTitleMenu)
                AllBinary.paint(this.titleMenu, graphics, x, y)
            end
            if this.dialog !== staticGet_EMPTY(GDSettingsDialog)
                AllBinary.paint(this.dialog, graphics, x, y)
            end
            if this.shop !== staticGet_EMPTY(GDShopDialog)
                AllBinary.paint(this.shop, graphics, x, y)
            end
            if !Base.isempty(this.floatingLabel)
                AllBinary.paintNotice(GDShopDialog, graphics, x, y, this.floatingLabel)
            end
            if this.selector !== staticGet_NONE(GDLevelSelector)
                AllBinary.paint(this.selector, graphics, x, y)
            end
            if this.minimap !== staticGet_NONE(GDMinimap)
                AllBinary.paint(this.minimap, graphics, x, y)
            end
            if !captured && !AllBinary.isAndroid(AndroidUtil) && this.bitmapText === staticGet_EMPTY(GDBitmapText) && jArrayLength(this.worldImage) == (0 % Int32)
                AllBinary.paintDebug(this, graphics)
            end
        catch jError
            local e = jCaught(jError)
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, "paint", e)
        end
        nothing
end


function paintThreed(this::GDGameLayer, graphics::jOverloadType(:Graphics))
        if !this.sceneLayerVisible
            return
        end
        try
            local viewPosition = AllBinary.getViewPosition(this)
            local x::Int32 = jSub(AllBinary.getX(viewPosition), this.viewOriginX)
            local y::Int32 = jSub(AllBinary.getY(viewPosition), this.viewOriginY)
            local z::Int32 = AllBinary.getZ(viewPosition)
            AllBinary.paintThreedXYZ(this.indexedAnimationInterfaceArrayP[this.gdObject.animation + 1], graphics, x, y, z)
            AllBinary.paintThreedXYZ(this.primitiveDrawing, graphics, x, y, z)
        catch jError
            local e = jCaught(jError)
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, "paintThreed", e)
        end
        nothing
end


function paintPoints(this::GDGameLayer, graphics::jOverloadType(:Graphics))
        nothing
        nothing
end


function paintAngle(this::GDGameLayer, angle::Int16, graphics::jOverloadType(:Graphics))
        local adjustedAngle::Int32 = jNarrow(Int32, angle)
        nothing
end


function paintDebug(this::GDGameLayer, graphics::jOverloadType(:Graphics))
        if !this.sceneLayerVisible
            return
        end
        jSuperInvoke(AllBinary.paintDebug, MultiPlayerGameLayer, this, graphics)
        AllBinary.paint(AllBinary.getCollidableInferface(this), this, graphics)
        nothing
end


function setBasicColor(this::GDGameLayer, basicColor::jOverloadType(:BasicColor))
        AllBinary.setBasicColorP(this.initIndexedAnimationInterfaceArrayP[(0 % Int32) + 1], basicColor)
        nothing
end


function setBackgroundBasicColor(this::GDGameLayer, basicColor::jOverloadType(:BasicColor))
        AllBinary.setBackgroundBasicColorP(this.initIndexedAnimationInterfaceArrayP[(0 % Int32) + 1], basicColor)
        nothing
end


function setText(this::GDGameLayer, value::Union{Signed,UInt16})
        value = jAs(Int32, value)
        AllBinary.setText(this, jstr(value))
        nothing
end


function setText(this::GDGameLayer, text::Union{Nothing,AbstractString})
        local textInterface = ((this.initIndexedAnimationInterfaceArrayP[(0 % Int32) + 1]))
        if text == nothing
            AllBinary.setTextWithOnMeasure(textInterface, this.stringUtil.EMPTY_STRING, this.textChangeListener_pGDGameLayer)
        else
            AllBinary.setTextWithOnMeasure(textInterface, text, this.textChangeListener_pGDGameLayer)
        end
        nothing
end


function onMeasure(this::GDGameLayer)
        throw(jNewException("RuntimeException"))
        nothing
end


function Text(this::GDGameLayer)
        if this.textEntryActive
            return this.textEntryValue
        end
        local textInterface = ((this.initIndexedAnimationInterfaceArrayP[(0 % Int32) + 1]))
        return AllBinary.getText(textInterface)
end


function getDimensionalBehavior(this::GDGameLayer)
        return this.dimensionalBehavior_pGDGameLayer
end


function setValue(this::GDGameLayer, value)
        throw(jNewException("RuntimeException"))
        nothing
end


function Value(this::GDGameLayer)
        throw(jNewException("RuntimeException"))
end


function toStringAppend(this::GDGameLayer, stringBuffer::jOverloadType(:StringMaker))
        jSuperInvoke(AllBinary.toStringAppend, MultiPlayerGameLayer, this, stringBuffer)
        if this.dimensionalBehavior_pGDGameLayer !== nothing
            AllBinary.toString(AllBinary.getAnimationBehavior(this.dimensionalBehavior_pGDGameLayer), this.gdObject, stringBuffer)
        end
        AllBinary.append(stringBuffer, AllBinary.toString(this.gdObject))
        nothing
end


function toString(this::GDGameLayer)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.toStringAppend(this, stringBuffer)
        return AllBinary.toString(stringBuffer)
end

# extends Processor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct MoveProcessor <: JObject
    gameLayer_pMoveProcessor::Any
    jOuter::Any
    MoveProcessor() = new(nothing, jCurrentOuter())
end


function initFieldsMoveProcessor(this::MoveProcessor)
        
    nothing
end
    

function initMoveProcessor(this::MoveProcessor, gameLayer::jOverloadType(:GDGameLayer))
        jInitBase(:Processor, this)
        initFieldsMoveProcessor(this)
            this.gameLayer_pMoveProcessor = gameLayer
        nothing
end

function newMoveProcessor(gameLayer::jOverloadType(:GDGameLayer))
    initializeJavaClass(MoveProcessor)
    this = MoveProcessor()
    initMoveProcessor(this, gameLayer)
    this
end
    

function processt(this::MoveProcessor, timeDelta)
            AllBinary.move(this.gameLayer_pMoveProcessor)
        nothing
end

# extends Processor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct MoveAndUpdateProcessor <: JObject
    gameLayer_pMoveAndUpdateProcessor::Any
    jOuter::Any
    MoveAndUpdateProcessor() = new(nothing, jCurrentOuter())
end


function initFieldsMoveAndUpdateProcessor(this::MoveAndUpdateProcessor)
        
    nothing
end
    

function initMoveAndUpdateProcessor(this::MoveAndUpdateProcessor, gameLayer::jOverloadType(:GDGameLayer))
        jInitBase(:Processor, this)
        initFieldsMoveAndUpdateProcessor(this)
            this.gameLayer_pMoveAndUpdateProcessor = gameLayer
        nothing
end

function newMoveAndUpdateProcessor(gameLayer::jOverloadType(:GDGameLayer))
    initializeJavaClass(MoveAndUpdateProcessor)
    this = MoveAndUpdateProcessor()
    initMoveAndUpdateProcessor(this, gameLayer)
    this
end
    

function processt(this::MoveAndUpdateProcessor, timeDelta)
        timeDelta = jAs(Int64, timeDelta)
            AllBinary.move(this.gameLayer_pMoveAndUpdateProcessor)
            AllBinary.updateGDObject(this.gameLayer_pMoveAndUpdateProcessor, timeDelta)
        nothing
end

# extends TextChangeListener: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDTextChangeListener <: JObject
    gameLayer_pGDTextChangeListener::Any
    jOuter::Any
    GDTextChangeListener() = new(nothing, jCurrentOuter())
end


function initFieldsGDTextChangeListener(this::GDTextChangeListener)
        
    nothing
end
    

function initGDTextChangeListener(this::GDTextChangeListener, gameLayer::jOverloadType(:GDGameLayer))
        jInitBase(:TextChangeListener, this)
        initFieldsGDTextChangeListener(this)
            this.gameLayer_pGDTextChangeListener = gameLayer
        nothing
end

function newGDTextChangeListener(gameLayer::jOverloadType(:GDGameLayer))
    initializeJavaClass(GDTextChangeListener)
    this = GDTextChangeListener()
    initGDTextChangeListener(this, gameLayer)
    this
end
    

function onMeasure(this::GDTextChangeListener)
            if !this.gameLayer_pGDTextChangeListener.centeredTextBox_pGDGameLayer
                AllBinary.onMeasure(this.gameLayer_pGDTextChangeListener)
            end
        nothing
end

