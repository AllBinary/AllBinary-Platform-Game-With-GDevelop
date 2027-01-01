namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 *
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 *
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 *
 * Created By: Travis Berthelot
 *  
 *)

[<JavaTypeName("org.allbinary.game.layer.GDGameLayer")>]
[<AllowNullLiteral>]
type GDGameLayer =
    inherit MultiPlayerGameLayer
    [<DefaultValue(false)>] val mutable stringUtil : StringUtil
    [<DefaultValue(false)>] val mutable frameUtil : FrameUtil
    [<DefaultValue(false)>] val mutable scaleFactorFactory : ScaleFactorFactory
    [<DefaultValue(false)>] val mutable SCALE_FACTOR : int
    [<DefaultValue(false)>] val mutable SCALE_FACTOR2 : int
    [<DefaultValue(false)>] val mutable quarterWidth : int
    [<DefaultValue(false)>] val mutable quarterHeight : int
    [<DefaultValue(false)>] val mutable combatBaseBehaviorP : CombatBaseBehavior
    [<DefaultValue(false)>] val mutable initIndexedAnimationInterfaceArrayP : IndexedAnimation[]
    [<DefaultValue(false)>] val mutable indexedAnimationInterfaceArrayP : IndexedAnimation[]
    [<DefaultValue(false)>] val mutable resetAnimationBehavior : ResetAnimationBehavior
    [<DefaultValue(false)>] val mutable velocityInterface : VelocityProperties
    [<DefaultValue(false)>] val mutable realX : int64
    [<DefaultValue(false)>] val mutable realY : int64
    [<DefaultValue(false)>] val mutable dimensionalBehavior : GDTwodBehavior
    [<DefaultValue(false)>] val mutable gameLayerList : BasicArrayList
    [<DefaultValue(false)>] val mutable gameLayerDestroyedList : BasicArrayList
    [<DefaultValue(false)>] val mutable behaviorList : BasicArrayList
    [<DefaultValue(false)>] val mutable rectangleArrayOfArrays : Rectangle[][]
    [<DefaultValue(false)>] val mutable linkedGDGameLayerList : BasicArrayList
    [<DefaultValue(false)>] val mutable tileSurfaces : int[]
    [<DefaultValue(false)>] val mutable spriteMask : GDGameLayer
    [<DefaultValue(false)>] val mutable maskSource : bool
    [<DefaultValue(false)>] val mutable assignment : int
    [<DefaultValue(false)>] val mutable maskAssignment : int
    [<DefaultValue(false)>] val mutable bitmapText : GDBitmapText
    [<DefaultValue(false)>] val mutable rectanglePath : GDRectanglePath
    [<DefaultValue(false)>] val mutable strokeSurface : GDStrokeSurface
    [<DefaultValue(false)>] val mutable abilities : GDAbilityBar
    [<DefaultValue(false)>] val mutable score_jfield : float
    [<DefaultValue(false)>] val mutable viewControl : GDViewControl
    [<DefaultValue(false)>] val mutable field : GDMarchingField
    [<DefaultValue(false)>] val mutable fieldMask : GDMarchingField
    [<DefaultValue(false)>] val mutable barMaximum : int
    [<DefaultValue(false)>] val mutable barValue_jfield : float
    [<DefaultValue(false)>] val mutable scrollView : GDScrollView
    [<DefaultValue(false)>] val mutable buttonEffect : GDButtonEffect
    [<DefaultValue(false)>] val mutable styledText : GDRichText
    [<DefaultValue(false)>] val mutable pathOverlay : GDPathMotion
    [<DefaultValue(false)>] val mutable emitters : GDParticleEmitter[]
    [<DefaultValue(false)>] val mutable tiledImage : bool
    [<DefaultValue(false)>] val mutable mirrored : bool
    [<DefaultValue(false)>] val mutable unitWidth : int
    [<DefaultValue(false)>] val mutable fullWidth : int
    [<DefaultValue(false)>] val mutable panelMargins : int[]
    [<DefaultValue(false)>] val mutable panelTiled : bool
    [<DefaultValue(false)>] val mutable textureOffsetX : float
    [<DefaultValue(false)>] val mutable textureOffsetY : float
    [<DefaultValue(false)>] val mutable worldImage : GDWorldImage[]
    [<DefaultValue(false)>] val mutable recolorizer : GDRecolorizer
    [<DefaultValue(false)>] val mutable skeleton : GDSkeletalSprite
    [<DefaultValue(false)>] val mutable tiledScene : GDTiledScene
    [<DefaultValue(false)>] val mutable grid : GDMutableGrid
    [<DefaultValue(false)>] val mutable pathFrame_jfield : bool
    [<DefaultValue(false)>] val mutable pathOriginX : float
    [<DefaultValue(false)>] val mutable pathOriginY : float
    [<DefaultValue(false)>] val mutable hasPathBox_jfield : bool
    [<DefaultValue(false)>] val mutable pathLeft : float
    [<DefaultValue(false)>] val mutable pathTop : float
    [<DefaultValue(false)>] val mutable pathRight : float
    [<DefaultValue(false)>] val mutable pathBottom : float
    [<DefaultValue(false)>] val mutable sliderAngle : int
    [<DefaultValue(false)>] val mutable viewOriginX : int
    [<DefaultValue(false)>] val mutable renderView : GDRenderView
    [<DefaultValue(false)>] val mutable lightMap : GDLightMap
    [<DefaultValue(false)>] val mutable selector : GDLevelSelector
    [<DefaultValue(false)>] val mutable minimap : GDMinimap
    [<DefaultValue(false)>] val mutable chatBubble : GDChatBubble
    [<DefaultValue(false)>] val mutable viewOriginY : int
    [<DefaultValue(false)>] val mutable viewZoom : float
    [<DefaultValue(false)>] val mutable spriteRasterWidth : int
    [<DefaultValue(false)>] val mutable spriteRasterHeight : int
    [<DefaultValue(false)>] val mutable projectWidth : bool
    [<DefaultValue(false)>] val mutable titleMenu : GDTitleMenu
    [<DefaultValue(false)>] val mutable upgradePicker : GDUpgradePicker
    [<DefaultValue(false)>] val mutable gamepadTester : GDGamepadTester[]
    [<DefaultValue(false)>] val mutable weaponHud : GDWeaponHud
    [<DefaultValue(false)>] val mutable characterSelector : GDCharacterSelector
    [<DefaultValue(false)>] val mutable questPanel : Panel
    [<DefaultValue(false)>] val mutable gameOverDialog : GDGameOverDialog
    [<DefaultValue(false)>] val mutable dialogueBox : GDDialogueBox
    [<DefaultValue(false)>] val mutable transition : GDFlashTransition[]
    [<DefaultValue(false)>] val mutable dialog : GDSettingsDialog
    [<DefaultValue(false)>] val mutable shop : GDShopDialog
    [<DefaultValue(false)>] val mutable floatingLabel : string
    [<DefaultValue(false)>] val mutable sceneLayerVisible : bool
    [<DefaultValue(false)>] val mutable gdObject : GDObject
    [<DefaultValue(false)>] val mutable primitiveDrawing : Animation
    [<DefaultValue(false)>] val mutable scalableProcessor : ScalableBaseProcessor
    [<DefaultValue(false)>] val mutable moveProcessor : Processor
    [<DefaultValue(false)>] val mutable processor : Processor
    [<DefaultValue(false)>] val mutable velocityBehavior : VelocityBehaviorBase
    [<DefaultValue(false)>] val mutable centeredTextBox : bool
    [<DefaultValue(false)>] val mutable textChangeListener : TextChangeListener
    [<DefaultValue(false)>] val mutable placementX : int
    [<DefaultValue(false)>] val mutable placementY : int
    [<DefaultValue(false)>] val mutable hasPlacement : bool
    [<DefaultValue(false)>] val mutable timedAnimation : int
    [<DefaultValue(false)>] val mutable animationPaused : bool
    [<DefaultValue(false)>] val mutable pausedFrame : int
    [<DefaultValue(false)>] val mutable singleFrameElapsed : int64
    [<DefaultValue(false)>] val mutable singleFrameDuration : int
    [<DefaultValue(false)>] val mutable textEntryActive : bool
    [<DefaultValue(false)>] val mutable textEntryValue : string
    static member HACK_ANIMATION_NAME : string = "ttack"
    [<DefaultValue(false)>] static val mutable private jcell_NO_TILE_SURFACES : int[]
    static member NO_TILE_SURFACES with get() : int[] = (GDGameLayer.jclinit(); GDGameLayer.jcell_NO_TILE_SURFACES) and set (jvalue: int[]) = (GDGameLayer.jclinit(); GDGameLayer.jcell_NO_TILE_SURFACES <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_NO_WORLD_IMAGE : GDWorldImage[]
    static member NO_WORLD_IMAGE with get() : GDWorldImage[] = (GDGameLayer.jclinit(); GDGameLayer.jcell_NO_WORLD_IMAGE) and set (jvalue: GDWorldImage[]) = (GDGameLayer.jclinit(); GDGameLayer.jcell_NO_WORLD_IMAGE <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_SHARED_FRAME_FACTORY : AnimationInterfaceFactoryInterface[]
    static member SHARED_FRAME_FACTORY with get() : AnimationInterfaceFactoryInterface[] = (GDGameLayer.jclinit(); GDGameLayer.jcell_SHARED_FRAME_FACTORY) and set (jvalue: AnimationInterfaceFactoryInterface[]) = (GDGameLayer.jclinit(); GDGameLayer.jcell_SHARED_FRAME_FACTORY <- jvalue)
    [<DefaultValue(false)>] static val mutable private jcell_NO_EMITTERS : GDParticleEmitter[]
    static member NO_EMITTERS with get() : GDParticleEmitter[] = (GDGameLayer.jclinit(); GDGameLayer.jcell_NO_EMITTERS) and set (jvalue: GDParticleEmitter[]) = (GDGameLayer.jclinit(); GDGameLayer.jcell_NO_EMITTERS <- jvalue)
    static member MAX_ANDROID_SPRITE_EDGE : int = 2048
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameLayer.jclinitDone then GDGameLayer.jclinitRun()
    static member private jclinitRun() : unit =
        GDGameLayer.jclinitDone <- true
        try GDGameLayer.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDGameLayer.jcell_NO_TILE_SURFACES <- (Array.zeroCreate<int> (0))
        GDGameLayer.jcell_NO_WORLD_IMAGE <- (Array.zeroCreate<GDWorldImage> (0))
        GDGameLayer.jcell_SHARED_FRAME_FACTORY <- ([| NullRotationAnimationFactory.getFactoryInstance() |] : AnimationInterfaceFactoryInterface[])
        GDGameLayer.jcell_NO_EMITTERS <- (Array.zeroCreate<GDParticleEmitter> (0))
        ()
    member this.jfields_GDGameLayer() : unit =
        this.stringUtil <- StringUtil.getInstance()
        this.frameUtil <- FrameUtil.getInstance()
        this.scaleFactorFactory <- ScaleFactorFactory.getInstance()
        this.SCALE_FACTOR <- this.scaleFactorFactory.DEFAULT_SCALE_FACTOR
        this.SCALE_FACTOR2 <- this.SCALE_FACTOR * 2
        this.quarterWidth <- (this.getHalfWidth() >>> 1) - 1
        this.quarterHeight <- (this.getHalfHeight() >>> 1) - 1
        this.indexedAnimationInterfaceArrayP <- NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_ARRAY
        this.linkedGDGameLayerList <- (new BasicArrayListD())
        this.tileSurfaces <- GDGameLayer.NO_TILE_SURFACES
        this.spriteMask <- this
        this.bitmapText <- GDBitmapText.EMPTY
        this.rectanglePath <- GDRectanglePath.EMPTY
        this.strokeSurface <- GDStrokeSurface.EMPTY
        this.abilities <- GDAbilityBar.EMPTY
        this.viewControl <- GDViewControl.EMPTY
        this.field <- GDMarchingField.EMPTY
        this.fieldMask <- GDMarchingField.EMPTY
        this.scrollView <- GDScrollView.EMPTY
        this.buttonEffect <- GDButtonEffect.EMPTY
        this.styledText <- GDRichText.NONE
        this.pathOverlay <- GDPathMotion.EMPTY
        this.emitters <- GDGameLayer.NO_EMITTERS
        this.panelMargins <- (Array.zeroCreate<int> (0))
        this.worldImage <- GDGameLayer.NO_WORLD_IMAGE
        this.recolorizer <- GDRecolorizer.EMPTY
        this.skeleton <- GDSkeletalSprite.EMPTY
        this.tiledScene <- GDTiledScene.EMPTY
        this.grid <- GDMutableGrid.EMPTY
        this.renderView <- GDRenderView.EMPTY
        this.lightMap <- GDLightMap.NONE
        this.selector <- GDLevelSelector.NONE
        this.minimap <- GDMinimap.NONE
        this.chatBubble <- GDChatBubble.NONE
        this.viewZoom <- 1.0
        this.titleMenu <- GDTitleMenu.EMPTY
        this.upgradePicker <- GDUpgradePicker.EMPTY
        this.gamepadTester <- GDGamepadTester.NONE
        this.weaponHud <- GDWeaponHud.EMPTY
        this.characterSelector <- GDCharacterSelector.EMPTY
        this.questPanel <- GDQuestUI.Panel.EMPTY
        this.gameOverDialog <- GDGameOverDialog.EMPTY
        this.dialogueBox <- GDDialogueBox.EMPTY
        this.transition <- GDFlashTransition.NONE
        this.dialog <- GDSettingsDialog.EMPTY
        this.shop <- GDShopDialog.EMPTY
        this.floatingLabel <- ""
        this.sceneLayerVisible <- true
        this.scalableProcessor <- ScalableBaseProcessor.getInstance()
        this.moveProcessor <- (new MoveProcessor(this, this))
        this.processor <- this.moveProcessor
        this.velocityBehavior <- DragVelocityBehavior.instance
        this.textChangeListener <- (new GDTextChangeListener(this, this))
        this.timedAnimation <- -1
        this.textEntryValue <- ""
        ()
    
    abstract clipToSprite : source: GDGameLayer * anchorX: float * anchorY: float -> unit
    default this.clipToSprite(source: GDGameLayer, anchorX: float, anchorY: float) : unit =
        let mutable jflow = 0
        if (JR.same(source, this)) then
            jflow <- 1
        if jflow = 0 then
            this.spriteMask <- source
            this.maskAssignment <- source.assignment
            source.maskSource <- true
            source.gdObject.maskAnchorX <- anchorX
            source.gdObject.maskAnchorY <- anchorY
    
    abstract initPathDrawing : absolute: bool * fill: int * outline: int * thickness: int -> unit
    default this.initPathDrawing(absolute: bool, fill: int, outline: int, thickness: int) : unit =
        this.initPathDrawing(absolute, fill, outline, thickness, true)
        ()
    
    abstract initPathDrawing : absolute: bool * fill: int * outline: int * thickness: int * clearBetweenFrames: bool -> unit
    default this.initPathDrawing(absolute: bool, fill: int, outline: int, thickness: int, clearBetweenFrames: bool) : unit =
        let mutable drawing : GDPrimitiveDrawing = (new GDPrimitiveDrawing())
        drawing.clearBetweenFrames <- clearBetweenFrames
        drawing.absolute <- absolute
        drawing.color(true, fill)
        drawing.color(false, outline)
        drawing.outlineSize <- thickness
        this.primitiveDrawing <- drawing
    
    abstract initRectanglePath : width: float * height: float * horizontal: float * vertical: float * clockwise: bool * corner: string * easing: string -> unit
    default this.initRectanglePath(width: float, height: float, horizontal: float, vertical: float, clockwise: bool, corner: string, easing: string) : unit =
        this.rectanglePath <- (new GDRectanglePath(this, width, height, horizontal, vertical, clockwise, corner, easing))
    
    static member rectangleCoordinate(owners: BasicArrayList, property: string) : int =
        GDGameLayer.jclinit()
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        if owners.size() = 0 then
            jret <- 0
            jflow <- 1
        if jflow = 0 then
            let mutable owner : GDGameLayer = (box (owners.get(0)) :?> GDGameLayer)
            jret <- int (JMath.round(owner.rectanglePath.value(property)))
            jflow <- 1
        jret
    
    abstract initAbilityBar : atlas: string * names: string * width: int * height: int * x: int * y: int * size: int * spacing: int * vertical: bool * keys: bool -> unit
    default this.initAbilityBar(atlas: string, names: string, width: int, height: int, x: int, y: int, size: int, spacing: int, vertical: bool, keys: bool) : unit =
        this.abilities <- (new GDAbilityBar(atlas, names, width, height, x, y, size, spacing, vertical, keys))
        this.gdObject.updateSize(width, height)
        this.setWidth(width)
        this.setHeight(height)
        ()
    
    abstract control : unit -> GDViewControl
    default this.control() : GDViewControl =
        if (JR.same(this.viewControl, GDViewControl.EMPTY)) then
            this.viewControl <- (new GDViewControl())
        this.viewControl
    
    abstract initField : width: int * height: int * cellWidth: int * cellHeight: int -> unit
    default this.initField(width: int, height: int, cellWidth: int, cellHeight: int) : unit =
        this.field <- (new GDMarchingField(width, height, cellWidth, cellHeight))
    
    abstract initResourceBar : maximum: int * value: float -> unit
    default this.initResourceBar(maximum: int, value: float) : unit =
        this.barMaximum <- maximum
        this.setBarValue(value)
        ()
    
    abstract barValue : unit -> float
    default this.barValue() : float =
        this.barValue_jfield
    
    abstract setBarValue : value: float -> unit
    default this.setBarValue(value: float) : unit =
        this.barValue_jfield <- JMath.max(0.0, JMath.min(value, float (this.barMaximum)))
        let mutable frame : int = int (JMath.round(this.barValue_jfield))
        if this.gdObject.setAnimationByIndex(frame) then
            this.resetAnimation()
    
    abstract score : unit -> float
    default this.score() : float =
        this.score_jfield
    
    abstract setScore : value: float -> unit
    default this.setScore(value: float) : unit =
        this.score_jfield <- value
        this.bitmapText.setText((JR.nn("@") + JR.str(((if value = float (float (JR.d2l(float (value)))) then Long.toString_jstatic(JR.d2l(float (value))) else Double.toString_jstatic(value))))))
        ()
    
    abstract initScore : asset: string * metrics: string * width: int * height: int * rgb: int * value: float -> unit
    default this.initScore(asset: string, metrics: string, width: int, height: int, rgb: int, value: float) : unit =
        this.initBitmapText(asset, metrics, 1.0, 0, 0xffffff, "")
        this.bitmapText.colorGlyphs("0123456789-.", rgb)
        this.gdObject.updateSize(width, height)
        this.setWidth(width)
        this.setHeight(height)
        this.setScore(value)
        ()
    
    abstract initScrollView : asset: string * width: int * height: int * track: int * thumb: int -> unit
    default this.initScrollView(asset: string, width: int, height: int, track: int, thumb: int) : unit =
        this.scrollView <- (new GDScrollView(asset, width, height, track, thumb))
        this.gdObject.updateSize(width, height)
        this.setWidth(width)
        this.setHeight(height)
        ()
    
    abstract textStyle : unit -> GDRichText
    default this.textStyle() : GDRichText =
        if (JR.same(this.styledText, GDRichText.NONE)) then
            this.styledText <- (new GDRichText())
        this.styledText
    
    abstract setTextGeometry : width: int * height: int -> unit
    default this.setTextGeometry(width: int, height: int) : unit =
        this.gdObject.updateSize(width, height)
        this.setWidth(width)
        this.setHeight(height)
        ()
    
    abstract initBitmapText : image: string * metrics: string * scale: float * wrap: int * tint: int * initial: string -> unit
    default this.initBitmapText(image: string, metrics: string, scale: float, wrap: int, tint: int, initial: string) : unit =
        if (JR.same(this.bitmapText, GDBitmapText.EMPTY)) then
            this.bitmapText <- (new GDBitmapText(image, metrics, scale, wrap, tint, initial))
    
    abstract reflect : source: GDGameLayer * x: int * y: int * opacity: int -> unit
    default this.reflect(source: GDGameLayer, x: int, y: int, opacity: int) : unit =
        this.mirrored <- true
        let mutable original : GDObject = source.gdObject
        this.gdObject.zOrder <- original.zOrder - 1
        this.setPosition(x, y, this.gdObject.zOrder)
        this.gdObject.opacity <- float32 (JMath.max(0, JMath.min(255, opacity)))
        this.gdObject.scaleX <- original.scaleX
        if original.animation < this.initIndexedAnimationInterfaceArrayP.Length then
            this.gdObject.animation <- original.animation
            this.initIndexedAnimationInterfaceArrayP.[original.animation].setFrame(source.initIndexedAnimationInterfaceArrayP.[original.animation].getFrame())
        this.gdObject.setAngle(int16 (-(int (original.Angle()))), this)
        this.updateGDObject(0L)
        ()
    
    abstract configureUnits : unitWidth: int * width: int * height: int -> unit
    default this.configureUnits(unitWidth: int, width: int, height: int) : unit =
        if this.unitWidth = 0 then
            this.unitWidth <- unitWidth
            this.fullWidth <- width
            this.gdObject.updateSize(width, height)
    
    abstract setUnits : value: float -> unit
    default this.setUnits(value: float) : unit =
        if this.unitWidth > 0 then
            this.gdObject.updateSize(JR.d2i(float (JMath.max(0.0, JMath.min(float (this.fullWidth), (value * float (float (this.unitWidth))))))), this.gdObject.height_jfield)
    
    abstract configurePanel : left: int * top: int * right: int * bottom: int * tiled: bool -> unit
    default this.configurePanel(left: int, top: int, right: int, bottom: int, tiled: bool) : unit =
        if this.panelMargins.Length = 0 then
            this.panelMargins <- ([| left; top; right; bottom |] : int[])
            this.panelTiled <- tiled
    
    abstract initGrid : image: string * atlas: string * columns: int * rows: int * size: int * cells: string * solid: string -> unit
    default this.initGrid(image: string, atlas: string, columns: int, rows: int, size: int, cells: string, solid: string) : unit =
        this.worldImage <- ([| (new GDWorldImage(image)) |] : GDWorldImage[])
        this.grid <- (new GDMutableGrid(this, atlas, columns, rows, size, cells, solid))
    
    abstract initTiledScene : image: string * map: string * mode: string * index: int * fps: float * speed: float -> unit
    default this.initTiledScene(image: string, map: string, mode: string, index: int, fps: float, speed: float) : unit =
        this.worldImage <- ([| (new GDWorldImage(image)) |] : GDWorldImage[])
        this.tiledScene <- (new GDTiledScene(map, mode, index, fps, speed))
    
    abstract pathBox : x1: int * y1: int * x2: int * y2: int -> unit
    default this.pathBox(x1: int, y1: int, x2: int, y2: int) : unit =
        let mutable sx : float = float (JMath.abs(this.gdObject.scaleX))
        let mutable sy : float = float (JMath.abs(this.gdObject.scaleY))
        this.pathLeft <- (float (float (JMath.min(x1, x2))) - this.pathOriginX) * sx
        this.pathTop <- (float (float (JMath.min(y1, y2))) - this.pathOriginY) * sy
        this.pathRight <- (float (float (JMath.max(x1, x2))) - this.pathOriginX) * sx
        this.pathBottom <- (float (float (JMath.max(y1, y2))) - this.pathOriginY) * sy
        this.hasPathBox_jfield <- true
    
    abstract hasPathBox : unit -> bool
    default this.hasPathBox() : bool =
        this.hasPathBox_jfield && (int (int (this.gdObject.Angle())) = 0)
    
    abstract pathContact : other: GDGameLayer -> bool
    default this.pathContact(other: GDGameLayer) : bool =
        ((((float (float (this.getXP())) + this.pathRight) >= (float (float (other.getXP())) + other.pathLeft)) && ((float (float (other.getXP())) + other.pathRight) >= (float (float (this.getXP())) + this.pathLeft))) && ((float (float (this.getYP())) + this.pathBottom) >= (float (float (other.getYP())) + other.pathTop))) && ((float (float (other.getYP())) + other.pathBottom) >= (float (float (this.getYP())) + this.pathTop))
    
    abstract hasPathOrigin : unit -> bool
    default this.hasPathOrigin() : bool =
        this.pathFrame_jfield && ((this.pathOriginX <> float (0.0)) || (this.pathOriginY <> float (0.0)))
    
    abstract spriteOriginX : unit -> int
    default this.spriteOriginX() : int =
        int (JMath.round((this.pathOriginX * float (float (JMath.abs(this.gdObject.scaleX))))))
    
    abstract spriteOriginY : unit -> int
    default this.spriteOriginY() : int =
        int (JMath.round((this.pathOriginY * float (float (JMath.abs(this.gdObject.scaleY))))))
    
    abstract pathContains : x: int * y: int -> bool
    default this.pathContains(x: int, y: int) : bool =
        let mutable sx : float = float (JMath.abs(this.gdObject.scaleX))
        let mutable sy : float = float (JMath.abs(this.gdObject.scaleY))
        let mutable dx : float = float (float (x - this.getXP())) + (this.pathOriginX * sx)
        let mutable dy : float = float (float (y - this.getYP())) + (this.pathOriginY * sy)
        (((dx >= float (0.0)) && (dx < (float (float (this.gdObject.width_jfield)) * sx))) && (dy >= float (0.0))) && (dy < (float (float (this.gdObject.height_jfield)) * sy))
    
    abstract pathFrame : frame: GDWorldImage[] * originX: float * originY: float -> unit
    default this.pathFrame(frame: GDWorldImage[], originX: float, originY: float) : unit =
        this.hasPathBox_jfield <- false
        this.worldImage <- frame
        this.pathFrame_jfield <- true
        this.pathOriginX <- originX
        this.pathOriginY <- originY
    
    abstract setSliderAngle : angle: int -> unit
    default this.setSliderAngle(angle: int) : unit =
        this.sliderAngle <- (if GDCameraProjection.getInstance().supportsSliderRotation() then angle else 0)
    
    abstract sliderCoordinate : x: int * y: int * horizontal: bool -> int
    default this.sliderCoordinate(x: int, y: int, horizontal: bool) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        if this.sliderAngle = 0 then
            jret <- (if horizontal then x else y)
            jflow <- 1
        if jflow = 0 then
            let mutable centerX : float = float (float ((this.getXP() + this.getX2()))) * 0.5
            let mutable centerY : float = float (float ((this.getYP() + this.getY2()))) * 0.5
            let mutable angle : float = JMath.toRadians(float (this.sliderAngle))
            let mutable dx : float = float (float (x)) - centerX
            let mutable dy : float = float (float (y)) - centerY
            jret <- int (JMath.round((if horizontal then (centerX + (dx * JMath.cos(angle))) + (dy * JMath.sin(angle)) else (centerY - (dx * JMath.sin(angle))) + (dy * JMath.cos(angle)))))
            jflow <- 1
        jret
    
    abstract initSelector : resource: string * total: int * unlocked: int * showStars: bool * positions: int[] -> unit
    default this.initSelector(resource: string, total: int, unlocked: int, showStars: bool, positions: int[]) : unit =
        if (JR.same(this.selector, GDLevelSelector.NONE)) then
            this.selector <- (new GDLevelSelector(resource, total, unlocked, showStars, positions))
    
    abstract beginMap : follow: bool * round: bool * rotate: bool * padding: float * range: float * speed: float * left: float * top: float * areaWidth: float * areaHeight: float * shiftX: int * shiftY: int * elapsed: int64 -> unit
    default this.beginMap(follow: bool, round: bool, rotate: bool, padding: float, range: float, speed: float, left: float, top: float, areaWidth: float, areaHeight: float, shiftX: int, shiftY: int, elapsed: int64) : unit =
        if (JR.same(this.minimap, GDMinimap.NONE)) then
            this.minimap <- (new GDMinimap())
        this.minimap.begin_(this, follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed)
        ()
    
    abstract configureCharacterSelector : labels: string[] * bounds: int[] * animations: string[][] -> unit
    default this.configureCharacterSelector(labels: string[], bounds: int[], animations: string[][]) : unit =
        this.gdObject.updateSize(bounds.[0], bounds.[1])
        this.updateSize()
        this.characterSelector <- (new GDCharacterSelector(labels, bounds, animations))
    
    abstract configureWeaponHud : width: int * height: int * hotkeys: bool -> unit
    default this.configureWeaponHud(width: int, height: int, hotkeys: bool) : unit =
        this.gdObject.width_jfield <- width
        this.gdObject.height_jfield <- height
        this.weaponHud <- (new GDWeaponHud(width, height, hotkeys))
    
    abstract configureUpgradePicker : title: string * subtitle: string * rerollText: string * rerolls: int * spacing: int * pause: bool * darken: bool * escape: bool -> unit
    default this.configureUpgradePicker(title: string, subtitle: string, rerollText: string, rerolls: int, spacing: int, pause: bool, darken: bool, escape: bool) : unit =
        this.upgradePicker <- (new GDUpgradePicker(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape))
    
    abstract configureCenteredText : width: int * height: int -> unit
    default this.configureCenteredText(width: int, height: int) : unit =
        this.centeredTextBox <- true
        this.gdObject.width_jfield <- width
        this.gdObject.height_jfield <- height
        this.updateSize()
        ()
    
    abstract hitTop : unit -> int
    default this.hitTop() : int =
        this.getYP() - ((if this.centeredTextBox then this.gdObject.height_jfield / 2 else 0))
    
    abstract hitBottom : unit -> int
    default this.hitBottom() : int =
        this.getY2() - ((if this.centeredTextBox then this.gdObject.height_jfield / 2 else 0))
    
    abstract configureTextBackdrop : resource: string -> unit
    default this.configureTextBackdrop(resource: string) : unit =
        GDCameraProjection.getInstance().textBackdrop(this, resource)
        ()
    
    new (primitiveDrawing: Animation, gameLayerList: BasicArrayList, gameLayerDestroyedList: BasicArrayList, behaviorList: BasicArrayList, velocityInterface: VelocityProperties, remoteInfo: RemoteInfo, groupInterface: Group[], gdName: string, animationInterfaceFactoryInterfaceArray: AnimationInterfaceFactoryInterface[], proceduralAnimationInterfaceFactoryInterfaceArray: BasicAnimationInterfaceFactoryInterface[], layerInfo: Rectangle, rectangleArrayOfArrays: Rectangle[][], viewPosition: ViewPosition, gdObject: GDObject, animationBehavior: GDAnimationBehaviorBase, rotationAdjustment: bool) as this =
        GDGameLayer.jclinit()
        { inherit MultiPlayerGameLayer(remoteInfo, groupInterface, gdName, layerInfo, viewPosition) }
        then JR.javaConstructor(this, typeof<GDGameLayer>, fun () ->
            this.jfields_GDGameLayer()
            this.jctor1(primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, velocityInterface, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, viewPosition, gdObject, animationBehavior, rotationAdjustment)
            ())
    member this.jctor1(primitiveDrawing: Animation, gameLayerList: BasicArrayList, gameLayerDestroyedList: BasicArrayList, behaviorList: BasicArrayList, velocityInterface: VelocityProperties, remoteInfo: RemoteInfo, groupInterface: Group[], gdName: string, animationInterfaceFactoryInterfaceArray: AnimationInterfaceFactoryInterface[], proceduralAnimationInterfaceFactoryInterfaceArray: BasicAnimationInterfaceFactoryInterface[], layerInfo: Rectangle, rectangleArrayOfArrays: Rectangle[][], viewPosition: ViewPosition, gdObject: GDObject, animationBehavior: GDAnimationBehaviorBase, rotationAdjustment: bool) : unit =
        ()
        this.primitiveDrawing <- primitiveDrawing
        this.gameLayerList <- gameLayerList
        this.gameLayerDestroyedList <- gameLayerDestroyedList
        this.behaviorList <- behaviorList
        this.gdObject <- gdObject
        this.animationPaused <- false
        this.projectWidth <- false
        this.velocityInterface <- velocityInterface
        this.initPositionXYZ(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder)
        this.initPosition()
        this.worldImage <- gdObject.sharedFrame
        let mutable factories : AnimationInterfaceFactoryInterface[] = (if this.worldImage.Length = 0 then animationInterfaceFactoryInterfaceArray else GDGameLayer.SHARED_FRAME_FACTORY)
        let mutable size : int = factories.Length
        let mutable spriteProjection : GDCameraProjection = GDCameraProjection.getInstance()
        let mutable rasterLimit : int = (if AndroidUtil.isAndroid() then GDGameLayer.MAX_ANDROID_SPRITE_EDGE else Integer.MAX_VALUE)
        let mutable targetWidth : int = this.gdObject.Width(NullGraphics.NULL_GRAPHICS)
        let mutable targetHeight : int = this.gdObject.Height(NullGraphics.NULL_GRAPHICS)
        let mutable longestSide : int = JMath.max(targetWidth, targetHeight)
        if ((longestSide > rasterLimit) && (targetWidth > 0)) && (targetHeight > 0) then
            this.spriteRasterWidth <- JMath.max(1, int ((JR.idiv((int64 (targetWidth) * int64 (int64 (rasterLimit))), int64 (int64 (longestSide))))))
            this.spriteRasterHeight <- JMath.max(1, int ((JR.idiv((int64 (targetHeight) * int64 (int64 (rasterLimit))), int64 (int64 (longestSide))))))
        else
            this.spriteRasterWidth <- 0
            this.spriteRasterHeight <- 0
        let mutable index : int = 0
        while index < size do
            let mutable animationName : string = this.gdObject.getAnimationFromIndex(index)
            let mutable scaleProperties : ScaleProperties = (new ScaleProperties())
            scaleProperties.scaleX <- this.gdObject.initScaleX * this.gdObject.customScale
            scaleProperties.scaleY <- this.gdObject.initScaleY * this.gdObject.customScale
            scaleProperties.scaleWidth <- (if this.spriteRasterWidth > 0 then this.spriteRasterWidth else targetWidth)
            scaleProperties.scaleHeight <- (if this.spriteRasterHeight > 0 then this.spriteRasterHeight else targetHeight)
            if ((this.spriteRasterWidth = 0) && (not (JR.sameString(animationName, StringUtil.getInstance().EMPTY_STRING)))) && (JString.indexOf(animationName, GDGameLayer.HACK_ANIMATION_NAME) >= 0) then
                scaleProperties.shouldScale <- true
            if not (((box (factories.[index]) :? CustomTextBoxIndexedAnimationFactory))) then
                factories.[index].setInitialScale(scaleProperties)
            index <- index + 1
        this.initIndexedAnimationInterfaceArrayP <- animationBehavior.init(this.gdObject, factories)
        let jarr2 = this.initIndexedAnimationInterfaceArrayP
        let mutable ji2 = 0
        while ji2 < jarr2.Length do
            let mutable animation : IndexedAnimation = jarr2.[ji2]
            ji2 <- ji2 + 1
            spriteProjection.prepareSprite(animation)
        this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP)
        if (this.initIndexedAnimationInterfaceArrayP.[0].getSize() >= 90) && rotationAdjustment then
            this.resetAnimationBehavior <- ResetRotationAnimationBehavior.getInstance()
        else
            this.resetAnimationBehavior <- ResetAnimationBehavior.getInstance()
        ignore (animationBehavior.add(this))
        let mutable dimensionalBehavior : GDTwodBehavior = null
        if (this.initIndexedAnimationInterfaceArrayP.Length > 0) && this.initIndexedAnimationInterfaceArrayP.[0].isThreed() then
            dimensionalBehavior <- (new GDThreedBehavior(animationBehavior, (box (this.initIndexedAnimationInterfaceArrayP) :?> RotationAnimation[])))
        else
            dimensionalBehavior <- (new GDTwodBehavior(animationBehavior))
        this.dimensionalBehavior <- dimensionalBehavior
        this.combatBaseBehaviorP <- (new CombatBaseBehavior(DamageableBaseBehavior.getInstance(), (new GDDestroyableSimpleBehavior(this))))
        this.dimensionalBehavior.reset(this, gdObject)
        this.rectangleArrayOfArrays <- rectangleArrayOfArrays
        ()
    
    abstract hasCollisionMask : unit -> bool
    default this.hasCollisionMask() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if ((not (JR.same(this.rectangleArrayOfArrays, null))) && (this.rectangleArrayOfArrays.Length > 0)) && (this.rectangleArrayOfArrays.[0].Length > 0) then
            jret <- true
            jflow <- 1
        else
            jret <- false
            jflow <- 1
        jret
    
    abstract setGDObject : gdObject: GDObject -> unit
    default this.setGDObject(gdObject: GDObject) : unit =
        this.assignment <- this.assignment + 1
        this.gamepadTester <- GDGamepadTester.NONE
        this.strokeSurface <- GDStrokeSurface.EMPTY
        if not (JR.same(this.skeleton, GDSkeletalSprite.EMPTY)) then
            this.skeleton <- GDSkeletalSprite.EMPTY
            this.worldImage <- GDGameLayer.NO_WORLD_IMAGE
        this.spriteMask <- this
        this.maskSource <- false
        let mutable size : int = this.initIndexedAnimationInterfaceArrayP.Length
        let mutable index : int = 0
        while index < size do
            this.resetFrameTime(this.initIndexedAnimationInterfaceArrayP.[index])
            this.initIndexedAnimationInterfaceArrayP.[index].setFrame(this.frameUtil.getFrameForAngle(int16 (0), 1))
            index <- index + 1
        gdObject.angleP <- this.gdObject.angleP
        this.dimensionalBehavior.getAnimationBehavior().setAnimationArray(this.initIndexedAnimationInterfaceArrayP)
        this.setIndexedAnimationInterfaceArray(this.initIndexedAnimationInterfaceArrayP)
        this.dimensionalBehavior.reset(this, gdObject)
        this.gdObject <- gdObject
        this.animationPaused <- false
        this.projectWidth <- false
        this.recolorizer <- GDRecolorizer.EMPTY
        this.mirrored <- false
        this.emitters <- GDGameLayer.NO_EMITTERS
        this.initPositionXYZ(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder)
        this.initPosition()
        this.setDestroyed(false)
        ()
    
    override this.set(gl: GL) : unit =
        let mutable size : int = this.initIndexedAnimationInterfaceArrayP.Length
        let mutable openGLSurfaceChangedInterface : OpenGLSurfaceChangedInterface = null
        let mutable index : int = 0
        while index < size do
            openGLSurfaceChangedInterface <- (box (this.initIndexedAnimationInterfaceArrayP.[index]) :?> OpenGLSurfaceChangedInterface)
            openGLSurfaceChangedInterface.set(gl)
            index <- index + 1
    
    abstract getVelocityProperties : unit -> VelocityProperties
    default this.getVelocityProperties() : VelocityProperties =
        this.velocityInterface
    
    abstract setRotation : angleAdjustment: int16 -> unit
    default this.setRotation(angleAdjustment: int16) : unit =
        this.dimensionalBehavior.getAnimationBehavior().setRotation(this, angleAdjustment)
        ()
    
    abstract getInitIndexedAnimationInterfaceArray : unit -> IndexedAnimation[]
    default this.getInitIndexedAnimationInterfaceArray() : IndexedAnimation[] =
        this.initIndexedAnimationInterfaceArrayP
    
    abstract setIndexedAnimationInterfaceArray : animationInterface: IndexedAnimation[] -> unit
    default this.setIndexedAnimationInterfaceArray(animationInterface: IndexedAnimation[]) : unit =
        this.indexedAnimationInterfaceArrayP <- animationInterface
    
    abstract getIndexedAnimationInterfaceArray : unit -> IndexedAnimation[]
    default this.getIndexedAnimationInterfaceArray() : IndexedAnimation[] =
        this.indexedAnimationInterfaceArrayP
    
    abstract getIndexedAnimationInterface : unit -> IndexedAnimation
    default this.getIndexedAnimationInterface() : IndexedAnimation =
        this.indexedAnimationInterfaceArrayP.[this.gdObject.animation]
    
    abstract getCombatBaseBehavior : unit -> CombatBaseBehavior
    default this.getCombatBaseBehavior() : CombatBaseBehavior =
        this.combatBaseBehaviorP
    
    override this.damage(damage: int, damageType: int) : unit =
        this.combatBaseBehaviorP.getDamageableBaseBehavior().damage(damage, damageType)
        ()
    
    override this.getDamage(damageType: int) : int =
        this.combatBaseBehaviorP.getDamageableBaseBehavior().getDamage(damageType)
    
    override this.isDestroyed() : bool =
        this.combatBaseBehaviorP.getDestroyableBaseBehavior().isDestroyed()
    
    abstract setDestroyed : destroyed: bool -> unit
    default this.setDestroyed(destroyed: bool) : unit =
        ignore (this.gameLayerList.remove(this))
        ignore (this.gameLayerDestroyedList.add(this))
        this.combatBaseBehaviorP.getDestroyableBaseBehavior().setDestroyed(destroyed)
        ()
    
    override this.move() : unit =
        let mutable velocityX : int64 = this.velocityInterface.getVelocityXBasicDecimalP().getUnscaled()
        let mutable velocityY : int64 = this.velocityInterface.getVelocityYBasicDecimalP().getUnscaled()
        this.realX <- this.realX + velocityX
        this.realY <- this.realY + velocityY
        let mutable scaleFactorValue : int = this.scaleFactorFactory.DEFAULT_SCALE_VALUE
        let mutable x : int = int ((JR.idiv(this.realX, int64 (int64 (scaleFactorValue)))))
        let mutable y : int = int ((JR.idiv(this.realY, int64 (int64 (scaleFactorValue)))))
        base.setPosition(x, y, this.z)
        ()
    
    abstract isMovingX : unit -> int
    default this.isMovingX() : int =
        (JR.idiv(this.velocityInterface.getVelocityXBasicDecimalP().getScaled(), this.SCALE_FACTOR))
    
    abstract isMovingY : unit -> int
    default this.isMovingY() : int =
        (JR.idiv(this.velocityInterface.getVelocityYBasicDecimalP().getScaled(), this.SCALE_FACTOR))
    
    override this.setPosition(x: int, y: int, z: int) : unit =
        base.setPosition(x, y, z)
        let mutable scaleFactorValue : int = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE
        this.realX <- int64 (x * scaleFactorValue)
        this.realY <- int64 (y * scaleFactorValue)
    
    abstract AddForceUsingPolarCoordinates : angle: float * length: float * clearing: float -> unit
    default this.AddForceUsingPolarCoordinates(angle: float, length: float, clearing: float) : unit =
        this.AddForceUsingPolarCoordinates(float32 (angle), float32 (length), float32 (clearing))
        ()
    
    abstract AddForceUsingPolarCoordinates : angle: float32 * length: float32 * clearing: float32 -> unit
    default this.AddForceUsingPolarCoordinates(angle: float32, length: float32, clearing: float32) : unit =
        let mutable adjustedAngle : int16 = int16 (JR.d2i(float (angle)))
        while int (int (adjustedAngle)) > 359 do
            adjustedAngle <- int16 (int (adjustedAngle) - 360)
        while int (int (adjustedAngle)) < 0 do
            adjustedAngle <- int16 (int (adjustedAngle) + 360)
        this.gdObject.forceAngle <- int (adjustedAngle)
        this.velocityInterface.setVelocityi((JR.d2l(float (length)) * int64 (int64 (this.SCALE_FACTOR2))), int (adjustedAngle), 0)
        if clearing = float32 (1.0f) then
            if (JR.same(this.processor, this.moveProcessor)) then
                this.processor <- (new MoveAndUpdateProcessor(this, this))
    
    abstract linearVelocityAngle : unit -> int
    default this.linearVelocityAngle() : int =
        let mutable vx : int64 = this.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled()
        let mutable vy : int64 = this.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled()
        int (JMath.round(JMath.toDegrees(JMath.atan2(float (vy), float (vx)))))
    
    abstract StopForce : unit -> unit
    default this.StopForce() : unit =
        this.velocityInterface.setVelocityi(0L, 0, 0)
        ()
    
    abstract AddForce : x: float * y: float -> unit
    default this.AddForce(x: float, y: float) : unit =
        this.AddForce(int (JMath.round(x)), int (JMath.round(y)))
        ()
    
    abstract AddForce : x: int * y: int -> unit
    default this.AddForce(x: int, y: int) : unit =
        this.velocityInterface.getVelocityXBasicDecimalP().setint((x * this.SCALE_FACTOR2))
        this.velocityInterface.getVelocityYBasicDecimalP().setint((y * this.SCALE_FACTOR2))
        ()
    
    abstract rememberPlacement : unit -> unit
    default this.rememberPlacement() : unit =
        this.placementX <- this.gdObject.xP
        this.placementY <- this.gdObject.yP
        this.hasPlacement <- true
    
    abstract restorePlacement : unit -> unit
    default this.restorePlacement() : unit =
        if not (JR.same(this.titleMenu, GDTitleMenu.EMPTY)) then
            this.titleMenu.reset(this)
        if not (JR.same(this.upgradePicker, GDUpgradePicker.EMPTY)) then
            this.upgradePicker.reset()
        if not (JR.same(this.characterSelector, GDCharacterSelector.EMPTY)) then
            this.characterSelector.reset()
        if not (JR.same(this.gameOverDialog, GDGameOverDialog.EMPTY)) then
            this.gameOverDialog.reset()
        if not (JR.same(this.dialogueBox, GDDialogueBox.EMPTY)) then
            this.dialogueBox.reset()
        this.transition <- GDFlashTransition.NONE
        this.textEntryActive <- false
        this.textEntryValue <- ""
        if not (JR.same(this.dialog, GDSettingsDialog.EMPTY)) then
            this.dialog.reset(this)
        if not (JR.same(this.shop, GDShopDialog.EMPTY)) then
            this.shop.reset(this)
        this.floatingLabel <- ""
        if this.hasPlacement then
            this.gdObject.setX(this.placementX)
            this.gdObject.setY(this.placementY)
            this.updatePosition()
    
    abstract updatePosition : unit -> unit
    default this.updatePosition() : unit =
        this.setPosition(this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder)
        ()
    
    abstract updateSize : unit -> unit
    default this.updateSize() : unit =
        this.setWidth(this.gdObject.width_jfield)
        this.setHeight(this.gdObject.height_jfield)
        ()
    
    abstract process_ : timeDelta: int64 -> unit
    default this.process_(timeDelta: int64) : unit =
        this.processor.processt(timeDelta)
        ()
    
    abstract updateGDObject : timeDelta: int64 -> unit
    default this.updateGDObject(timeDelta: int64) : unit =
        this.gdObject.setX(this.x)
        this.gdObject.setY(this.y)
        this.updateRotation(timeDelta)
        let mutable opacity : int = JR.d2i(float (this.gdObject.opacity))
        if opacity < 0 then
            opacity <- 0
        let mutable size : int = this.initIndexedAnimationInterfaceArrayP.Length
        let mutable index : int = 0
        while index < size do
            this.initIndexedAnimationInterfaceArrayP.[index].setAlpha(opacity)
            ignore (this.scalableProcessor.process_(this, this.initIndexedAnimationInterfaceArrayP.[index]))
            if not (JR.same(this.gdObject.basicColor, BasicColorFactory.getInstance().NULL_COLOR)) then
                this.initIndexedAnimationInterfaceArrayP.[index].changeBasicColor(this.gdObject.basicColor)
            index <- index + 1
    
    abstract hasAnimationEnded : unit -> bool
    default this.hasAnimationEnded() : bool =
        let mutable current : IndexedAnimation = this.initIndexedAnimationInterfaceArrayP.[this.gdObject.animation]
        GDIndividualAnimationBehavior.hasAnimationEnded(current)
    
    member this.resetFrameTime(animation: IndexedAnimation) : unit =
        if (box (animation.getAnimationBehavior()) :? IndexedAnimationBehavior) then
            let mutable behavior : IndexedAnimationBehavior = (box (animation.getAnimationBehavior()) :?> IndexedAnimationBehavior)
            behavior.elapsedTime <- 0L
    
    abstract pauseAnimation : unit -> unit
    default this.pauseAnimation() : unit =
        this.pausedFrame <- this.getIndexedAnimationInterface().getFrame()
        this.animationPaused <- true
    
    abstract changeFrame : frame: int -> unit
    default this.changeFrame(frame: int) : unit =
        this.getIndexedAnimationInterface().setFrame(frame)
        this.pausedFrame <- frame
    
    abstract advanceSingleFrame : delta: int64 * duration: int -> unit
    default this.advanceSingleFrame(delta: int64, duration: int) : unit =
        if this.timedAnimation <> this.gdObject.animation then
            this.timedAnimation <- this.gdObject.animation
            this.singleFrameElapsed <- 0L
        this.singleFrameDuration <- duration
        if ((not (this.animationPaused)) && (duration >= 0)) && (this.singleFrameElapsed < int64 (int64 (duration))) then
            this.singleFrameElapsed <- this.singleFrameElapsed + JMath.round((float (float (delta)) * JMath.abs(float (this.gdObject.timeScale))))
    
    abstract singleFrameEnded : unit -> bool
    default this.singleFrameEnded() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if this.timedAnimation <> this.gdObject.animation then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            jret <- (this.singleFrameDuration >= 0) && (this.singleFrameElapsed >= int64 (int64 (this.singleFrameDuration)))
            jflow <- 1
        jret
    
    abstract resetAnimation : unit -> unit
    default this.resetAnimation() : unit =
        this.pausedFrame <- 0
        this.timedAnimation <- -1
        this.resetFrameTime(this.initIndexedAnimationInterfaceArrayP.[this.gdObject.animation])
        this.resetAnimationBehavior.resetAnimation(this.indexedAnimationInterfaceArrayP, this.gdObject.animation)
        ()
    
    abstract animate : timeDelta: int64 -> unit
    default this.animate(timeDelta: int64) : unit =
        this.velocityBehavior.reduce(this.velocityInterface, 30, 100)
        if not (JR.same(this.gdObject.video, GDVideoTimeline.EMPTY)) then
            let mutable clip : GDVideoTimeline = this.gdObject.video
            clip.advance(timeDelta)
            this.gdObject.animation <- clip.strip()
            this.changeFrame(clip.offset())
        elif this.animationPaused then
            let mutable current : IndexedAnimation = this.getIndexedAnimationInterface()
            if ((current.getFrame() <> this.pausedFrame) && (this.pausedFrame >= 0)) && (this.pausedFrame < current.getSize()) then
                current.setFrame(this.pausedFrame)
        else
            this.dimensionalBehavior.getAnimationBehavior().animate(this.gdObject, this.initIndexedAnimationInterfaceArrayP, timeDelta)
        this.primitiveDrawing.nextFrame()
        ()
    
    abstract updateRotation : timeDelta: int64 -> unit
    default this.updateRotation(timeDelta: int64) : unit =
        this.dimensionalBehavior.updateRotation(this, timeDelta)
        ()
    
    abstract setScaleWidth : value: float32 -> unit
    default this.setScaleWidth(value: float32) : unit =
        this.gdObject.scaleX <- value
        this.projectWidth <- GDCameraProjection.getInstance().supportsWidthScale() && ((JR.same(this.scalableProcessor, ScalableBaseProcessor.getInstance())))
        if not (this.projectWidth) then
            this.setScalable()
            this.updateGDObject(0L)
        this.updateSize()
        ()
    
    abstract setScalable : unit -> unit
    default this.setScalable() : unit =
        this.projectWidth <- false
        if (JR.same(this.scalableProcessor, ScalableBaseProcessor.getInstance())) then
            let mutable size : int = this.initIndexedAnimationInterfaceArrayP.Length
            let mutable index : int = 0
            while index < size do
                this.initIndexedAnimationInterfaceArrayP.[index].setMaxScale(5.0f, 5.0f)
                index <- index + 1
        this.scalableProcessor <- ScalableProcessor.getInstance()
    
    abstract isDestination : gdGameLayer: GDGameLayer -> bool
    default this.isDestination(gdGameLayer: GDGameLayer) : bool =
        raise ((new JRuntimeException()))
    
    abstract AnimationFrameCount : unit -> int
    default this.AnimationFrameCount() : int =
        this.getIndexedAnimationInterface().getSize()
    
    override this.paint(graphics: Graphics) : unit =
        this.paintView(graphics, this.viewOriginX, this.viewOriginY, false)
        ()
    
    abstract paintView : graphics: Graphics * originX: int * originY: int * captured: bool -> unit
    default this.paintView(graphics: Graphics, originX: int, originY: int, captured: bool) : unit =
        let mutable jflow = 0
        if this.maskSource then
            jflow <- 1
        if jflow = 0 then
            let mutable source : GDGameLayer = this.spriteMask
            if (((JR.same(source, this))) || (not (source.maskSource))) || (source.assignment <> this.maskAssignment) then
                this.paintContents(graphics, originX, originY, captured)
                jflow <- 1
            if jflow = 0 then
                let mutable mask : GDObject = source.gdObject
                let mutable width : int = JMath.round((float32 (float32 (mask.width_jfield)) * JMath.abs(mask.scaleX)))
                let mutable height : int = JMath.round((float32 (float32 (mask.height_jfield)) * JMath.abs(mask.scaleY)))
                if (width <= 0) || (height <= 0) then
                    jflow <- 1
                if jflow = 0 then
                    let mutable x : int = (source.getXP() - ((if captured then originX else source.viewOriginX))) - int (JMath.round((float (float (width)) * mask.maskAnchorX)))
                    let mutable y : int = (source.getYP() - ((if captured then originY else source.viewOriginY))) - int (JMath.round((float (float (height)) * mask.maskAnchorY)))
                    let mutable clipX : int = graphics.getClipX()
                    let mutable clipY : int = graphics.getClipY()
                    let mutable clipWidth : int = graphics.getClipWidth()
                    let mutable clipHeight : int = graphics.getClipHeight()
                    let mutable projection : GDCameraProjection = GDCameraProjection.getInstance()
                    let mutable saved : int = projection.clipViewport(graphics, x, y, width, height)
                    try
                        this.paintContents(graphics, originX, originY, captured)
                    finally
                        projection.restoreViewport(graphics, saved, clipX, clipY, clipWidth, clipHeight)
    
    member this.paintContents(graphics: Graphics, originX: int, originY: int, captured: bool) : unit =
        let mutable jflow = 0
        if not (this.sceneLayerVisible) then
            jflow <- 1
        if jflow = 0 then
            if this.transition.Length <> 0 then
                ignore (this.transition.[0].paint(graphics))
                jflow <- 1
            if jflow = 0 then
                if not (JR.same(this.lightMap, GDLightMap.NONE)) then
                    ignore (this.lightMap.paint(graphics))
                    jflow <- 1
                if jflow = 0 then
                    if not (JR.same(this.chatBubble, GDChatBubble.NONE)) then
                        this.chatBubble.paint(graphics, this)
                        jflow <- 1
                    if jflow = 0 then
                        try
                            base.paintFirst(graphics)
                            let mutable viewPosition : ViewPositionBase = this.getViewPosition()
                            let mutable x : int = viewPosition.getX() - originX
                            let mutable y : int = viewPosition.getY() - originY
                            if not (JR.same(this.strokeSurface, GDStrokeSurface.EMPTY)) then
                                ignore (this.strokeSurface.paint(graphics, x, y))
                                jflow <- 1
                            if jflow = 0 then
                                if ((not (captured)) && (not (JR.same(this.renderView, GDRenderView.EMPTY)))) && this.renderView.paint(graphics, x, y, this.gdObject.width_jfield, this.gdObject.height_jfield) then
                                    jflow <- 1
                                if jflow = 0 then
                                    let mutable zoom : float = (if captured then 1.0 else this.viewZoom)
                                    let mutable projection : GDCameraProjection = GDCameraProjection.getInstance()
                                    let mutable widthScale : float32 = (if this.projectWidth then JMath.abs(this.gdObject.scaleX) else 1.0f)
                                    if widthScale = float32 (0.0f) then
                                        jflow <- 1
                                    if jflow = 0 then
                                        let mutable spriteGraphics : Graphics = (if widthScale = 1.0f then graphics else projection.scaleWidth(graphics, widthScale, x))
                                        if this.mirrored then
                                            projection.reflect(graphics, zoom, y, this.gdObject.height_jfield)
                                        elif zoom <> 1.0 then
                                            projection.transform(graphics, zoom)
                                        if this.sliderAngle <> 0 then
                                            projection.rotateSlider(graphics, zoom, this.sliderAngle, (x + ((this.getX2() - this.getXP()) / 2)), (y + ((this.getY2() - this.getYP()) / 2)))
                                        let mutable palette : GDRecolorizer = this.recolorizer
                                        let mutable fade : bool = (this.gdObject.opacity < float32 (255.0f)) && ((if (JR.same(palette, GDRecolorizer.EMPTY)) then this.worldImage.Length = 0 else this.tiledImage || (this.panelMargins.Length > 0)))
                                        let mutable previousAlpha : float32 = (if fade then projection.beginOpacity(graphics, JMath.max(0.0f, (this.gdObject.opacity / 255.0f))) else 1.0f)
                                        try
                                            if not (JR.same(this.field, GDMarchingField.EMPTY)) then
                                                this.field.paintFill(graphics)
                                            if (not (JR.same(this.fieldMask, GDMarchingField.EMPTY))) && (this.worldImage.Length > 0) then
                                                ignore (this.fieldMask.paint(spriteGraphics, this.worldImage.[0], x, y))
                                                jflow <- 1
                                            if jflow = 0 then
                                                if this.emitters.Length <> 0 then
                                                    ignore (this.emitters.[0].paint(graphics, x, y))
                                                    jflow <- 1
                                                if jflow = 0 then
                                                    if not (JR.same(this.pathOverlay, GDPathMotion.EMPTY)) then
                                                        ignore (this.pathOverlay.paint(this, graphics, x, y))
                                                    if not (JR.same(this.viewControl, GDViewControl.EMPTY)) then
                                                        ignore (this.viewControl.paint(graphics, x, y))
                                                        jflow <- 1
                                                    if jflow = 0 then
                                                        if not (JR.same(this.dialogueBox, GDDialogueBox.EMPTY)) then
                                                            ignore (this.dialogueBox.paint(graphics, x, y, this.gdObject.width_jfield, this.gdObject.height_jfield))
                                                            jflow <- 1
                                                        if jflow = 0 then
                                                            if not (JR.same(this.gameOverDialog, GDGameOverDialog.EMPTY)) then
                                                                ignore (this.gameOverDialog.paint(graphics, x, y, this.gdObject.width_jfield, this.gdObject.height_jfield))
                                                                jflow <- 1
                                                            if jflow = 0 then
                                                                if not (JR.same(this.questPanel, GDQuestUI.Panel.EMPTY)) then
                                                                    ignore (this.questPanel.paint(graphics, x, y))
                                                                    jflow <- 1
                                                                if jflow = 0 then
                                                                    if not (JR.same(this.characterSelector, GDCharacterSelector.EMPTY)) then
                                                                        ignore (this.characterSelector.paint(graphics, x, y))
                                                                        jflow <- 1
                                                                    if jflow = 0 then
                                                                        if not (JR.same(this.weaponHud, GDWeaponHud.EMPTY)) then
                                                                            ignore (this.weaponHud.paint(graphics, x, y, JSystem.currentTimeMillis()))
                                                                            jflow <- 1
                                                                        if jflow = 0 then
                                                                            if this.gamepadTester.Length > 0 then
                                                                                ignore (this.gamepadTester.[0].paint(graphics, this, x, y))
                                                                                jflow <- 1
                                                                            if jflow = 0 then
                                                                                if not (JR.same(this.upgradePicker, GDUpgradePicker.EMPTY)) then
                                                                                    ignore (this.upgradePicker.paint(graphics, x, y, this.gdObject.width_jfield, this.gdObject.height_jfield))
                                                                                    jflow <- 1
                                                                                if jflow = 0 then
                                                                                    if not (JR.same(this.abilities, GDAbilityBar.EMPTY)) then
                                                                                        ignore (this.abilities.paint(graphics, x, y))
                                                                                        jflow <- 1
                                                                                    if jflow = 0 then
                                                                                        if (not (JR.same(this.buttonEffect, GDButtonEffect.EMPTY))) && this.buttonEffect.paint(graphics, x, y) then
                                                                                            jflow <- 1
                                                                                        if jflow = 0 then
                                                                                            if not (JR.same(this.scrollView, GDScrollView.EMPTY)) then
                                                                                                ignore (this.scrollView.paint(graphics, x, y))
                                                                                                jflow <- 1
                                                                                            if jflow = 0 then
                                                                                                if (not (JR.same(this.styledText, GDRichText.NONE))) && this.styledText.paint(graphics, this, x, y) then
                                                                                                    this.primitiveDrawing.paintXY(graphics, x, y)
                                                                                                elif (this.worldImage.Length > 0) || (not (JR.same(palette, GDRecolorizer.EMPTY))) then
                                                                                                    let mutable image : GDWorldImage = (if (JR.same(palette, GDRecolorizer.EMPTY)) then this.worldImage.[0] else palette.frame(this.gdObject.animation, this.getIndexedAnimationInterface().getFrame()))
                                                                                                    if this.pathFrame_jfield then
                                                                                                        let mutable sx : float32 = JMath.abs(this.gdObject.scaleX)
                                                                                                        let mutable sy : float32 = JMath.abs(this.gdObject.scaleY)
                                                                                                        image.draw(graphics, (x - int (JMath.round((this.pathOriginX * float (float (sx)))))), (y - int (JMath.round((this.pathOriginY * float (float (sy)))))), int (this.gdObject.Angle()), JMath.round((float32 (float32 (this.gdObject.width_jfield)) * sx)), JMath.round((float32 (float32 (this.gdObject.height_jfield)) * sy)))
                                                                                                    elif this.panelMargins.Length > 0 then
                                                                                                        image.panel(graphics, x, y, this.gdObject.width_jfield, this.gdObject.height_jfield, this.panelMargins, this.panelTiled)
                                                                                                    elif this.tiledImage then
                                                                                                        image.tile(graphics, x, y, this.gdObject.width_jfield, this.gdObject.height_jfield, JR.d2i(float (JMath.floor(this.textureOffsetX))), JR.d2i(float (JMath.floor(this.textureOffsetY))), JR.d2i(float (this.gdObject.opacity)))
                                                                                                    else
                                                                                                        let mutable rgb : int = (if (JR.same(this.gdObject.basicColor, BasicColorFactory.getInstance().NULL_COLOR)) then 0xffffff else this.gdObject.basicColor.intValue() &&& 0xffffff)
                                                                                                        let mutable opacity : int = JMath.max(0, JMath.min(255, JR.d2i(float (this.gdObject.opacity))))
                                                                                                        if ((((((((JR.same(this.worldImage, this.gdObject.sharedFrame))) && (this.worldImage.Length > 0)) && ((JR.same(palette, GDRecolorizer.EMPTY)))) && (rgb = 0xffffff)) && (opacity = 255)) && (int (int (this.gdObject.Angle())) = 0)) && (this.gdObject.width_jfield = image.getSource().getWidth())) && (this.gdObject.height_jfield = image.getSource().getHeight()) then
                                                                                                            graphics.drawImage(image.getSource(), x, y, (Graphics.LEFT ||| Graphics.TOP))
                                                                                                        else
                                                                                                            image.draw(graphics, (x - this.skeleton.offsetX(this.gdObject.width_jfield)), (y - this.skeleton.offsetY(this.gdObject.height_jfield)), int (this.gdObject.Angle()), this.gdObject.width_jfield, this.gdObject.height_jfield, ((opacity <<< 24) ||| rgb))
                                                                                                elif (JR.same(this.bitmapText, GDBitmapText.EMPTY)) then
                                                                                                    if this.centeredTextBox then
                                                                                                        let mutable text : TextInterface = (box (this.initIndexedAnimationInterfaceArrayP.[0]) :?> TextInterface)
                                                                                                        let mutable textX : int = x + ((this.gdObject.width_jfield - text.getWidth()) / 2)
                                                                                                        let mutable textY : int = y - (text.getFontHeight() / 2)
                                                                                                        this.indexedAnimationInterfaceArrayP.[this.gdObject.animation].paintXY(spriteGraphics, textX, textY)
                                                                                                    elif this.spriteRasterWidth > 0 then
                                                                                                        let mutable width : int = this.gdObject.width_jfield
                                                                                                        let mutable height : int = this.gdObject.height_jfield
                                                                                                        let mutable left : int = spriteGraphics.getClipX()
                                                                                                        let mutable top : int = spriteGraphics.getClipY()
                                                                                                        let mutable clipWidth : int = spriteGraphics.getClipWidth()
                                                                                                        let mutable clipHeight : int = spriteGraphics.getClipHeight()
                                                                                                        let mutable saved : int = projection.clipViewport(spriteGraphics, x, y, width, height)
                                                                                                        try
                                                                                                            let mutable transformed : bool = projection.viewport(spriteGraphics, x, y, (float32 (width) / float32 (float32 (this.spriteRasterWidth))), (float32 (height) / float32 (float32 (this.spriteRasterHeight))))
                                                                                                            this.indexedAnimationInterfaceArrayP.[this.gdObject.animation].paintXY(spriteGraphics, (if transformed then 0 else x), (if transformed then 0 else y))
                                                                                                        finally
                                                                                                            projection.restoreViewport(spriteGraphics, saved, left, top, clipWidth, clipHeight)
                                                                                                    else
                                                                                                        this.indexedAnimationInterfaceArrayP.[this.gdObject.animation].paintXY(spriteGraphics, x, y)
                                                                                                    this.primitiveDrawing.paintXY(graphics, x, y)
                                                                                                elif this.gdObject.opacity > float32 (0.0f) then
                                                                                                    ignore (this.bitmapText.paint(graphics, x, y))
                                        finally
                                            if fade then
                                                projection.endOpacity(graphics, previousAlpha)
                                            if ((this.sliderAngle <> 0) || this.mirrored) || (zoom <> 1.0) then
                                                projection.transform(graphics, 1.0)
                                        if jflow = 0 then
                                            if not (JR.same(this.titleMenu, GDTitleMenu.EMPTY)) then
                                                ignore (this.titleMenu.paint(graphics, x, y))
                                            if not (JR.same(this.dialog, GDSettingsDialog.EMPTY)) then
                                                ignore (this.dialog.paint(graphics, x, y))
                                            if not (JR.same(this.shop, GDShopDialog.EMPTY)) then
                                                ignore (this.shop.paint(graphics, x, y))
                                            if not (JString.isEmpty(this.floatingLabel)) then
                                                GDShopDialog.paintNotice(graphics, x, y, this.floatingLabel)
                                            if not (JR.same(this.selector, GDLevelSelector.NONE)) then
                                                ignore (this.selector.paint(graphics, x, y))
                                            if not (JR.same(this.minimap, GDMinimap.NONE)) then
                                                ignore (this.minimap.paint(graphics, x, y))
                                            if (((not (captured)) && (not (AndroidUtil.isAndroid()))) && ((JR.same(this.bitmapText, GDBitmapText.EMPTY)))) && (this.worldImage.Length = 0) then
                                                this.paintDebug(graphics)
                        with jex ->
                            match JR.throwable(jex) with
                            | :? JException as e ->
                                this.logUtil.put(this.commonStrings.EXCEPTION, this, "paint", e)
                            | _ -> reraise ()
    
    override this.paintThreed(graphics: Graphics) : unit =
        let mutable jflow = 0
        if not (this.sceneLayerVisible) then
            jflow <- 1
        if jflow = 0 then
            try
                let mutable viewPosition : ViewPositionBase = this.getViewPosition()
                let mutable x : int = viewPosition.getX() - this.viewOriginX
                let mutable y : int = viewPosition.getY() - this.viewOriginY
                let mutable z : int = viewPosition.getZ()
                this.indexedAnimationInterfaceArrayP.[this.gdObject.animation].paintThreedXYZ(graphics, x, y, z)
                this.primitiveDrawing.paintThreedXYZ(graphics, x, y, z)
            with jex ->
                match JR.throwable(jex) with
                | :? JException as e ->
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "paintThreed", e)
                | _ -> reraise ()
    
    abstract paintPoints : graphics: Graphics -> unit
    default this.paintPoints(graphics: Graphics) : unit =
        ()
    
    abstract paintAngle : angle: int16 * graphics: Graphics -> unit
    default this.paintAngle(angle: int16, graphics: Graphics) : unit =
        let mutable adjustedAngle : int = int (angle)
        ()
    
    override this.paintDebug(graphics: Graphics) : unit =
        let mutable jflow = 0
        if not (this.sceneLayerVisible) then
            jflow <- 1
        if jflow = 0 then
            base.paintDebug(graphics)
            this.getCollidableInferface().paint(this, graphics)
        ()
    
    abstract setBasicColor : basicColor: BasicColor -> unit
    default this.setBasicColor(basicColor: BasicColor) : unit =
        this.initIndexedAnimationInterfaceArrayP.[0].setBasicColorP(basicColor)
        ()
    
    abstract setBackgroundBasicColor : basicColor: BasicColor -> unit
    default this.setBackgroundBasicColor(basicColor: BasicColor) : unit =
        this.initIndexedAnimationInterfaceArrayP.[0].setBackgroundBasicColorP(basicColor)
        ()
    
    abstract setText : value: int -> unit
    default this.setText(value: int) : unit =
        this.setText(Integer.toString_jstatic(value))
        ()
    
    abstract setText : text: string -> unit
    default this.setText(text: string) : unit =
        let mutable textInterface : TextInterface = ((box (this.initIndexedAnimationInterfaceArrayP.[0]) :?> TextInterface))
        if (JR.same(text, null)) then
            textInterface.setTextWithOnMeasure(this.stringUtil.EMPTY_STRING, this.textChangeListener)
        else
            textInterface.setTextWithOnMeasure(text, this.textChangeListener)
    
    abstract onMeasure : unit -> unit
    default this.onMeasure() : unit =
        raise ((new JRuntimeException()))
    
    abstract Text : unit -> string
    default this.Text() : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        if this.textEntryActive then
            jret <- this.textEntryValue
            jflow <- 1
        if jflow = 0 then
            let mutable textInterface : TextInterface = ((box (this.initIndexedAnimationInterfaceArrayP.[0]) :?> TextInterface))
            jret <- textInterface.getText()
            jflow <- 1
        jret
    
    abstract getDimensionalBehavior : unit -> GDTwodBehavior
    default this.getDimensionalBehavior() : GDTwodBehavior =
        this.dimensionalBehavior
    
    abstract setValue : value: int -> unit
    default this.setValue(value: int) : unit =
        raise ((new JRuntimeException()))
    
    abstract Value : unit -> int
    default this.Value() : int =
        raise ((new JRuntimeException()))
    
    override this.toStringAppend(stringBuffer: StringMaker) : unit =
        base.toStringAppend(stringBuffer)
        if not (JR.same(this.dimensionalBehavior, null)) then
            ignore (this.dimensionalBehavior.getAnimationBehavior().toString(this.gdObject, stringBuffer))
        ignore (stringBuffer.append(this.gdObject.ToString()))
        ()
    
    override this.ToString() : string =
        let mutable stringBuffer : StringMaker = (new StringMaker())
        this.toStringAppend(stringBuffer)
        stringBuffer.ToString()


[<AllowNullLiteral>]
type MoveProcessor =
    inherit Processor
    [<DefaultValue(false)>] val mutable gameLayer : GDGameLayer
    [<DefaultValue(false)>] val mutable jouter : GDGameLayer
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not MoveProcessor.jclinitDone then
            MoveProcessor.jclinitDone <- true
            MoveProcessor.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (jouter: GDGameLayer, gameLayer: GDGameLayer) as this =
        { inherit Processor() }
        then
            this.jouter <- jouter
            this.jctor1(gameLayer)
    member this.jctor1(gameLayer: GDGameLayer) : unit =
        this.gameLayer <- gameLayer
        ()
    
    override this.processt(timeDelta: int64) : unit =
        this.gameLayer.move()
        ()


[<AllowNullLiteral>]
type MoveAndUpdateProcessor =
    inherit Processor
    [<DefaultValue(false)>] val mutable gameLayer : GDGameLayer
    [<DefaultValue(false)>] val mutable jouter : GDGameLayer
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not MoveAndUpdateProcessor.jclinitDone then
            MoveAndUpdateProcessor.jclinitDone <- true
            MoveAndUpdateProcessor.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (jouter: GDGameLayer, gameLayer: GDGameLayer) as this =
        { inherit Processor() }
        then
            this.jouter <- jouter
            this.jctor1(gameLayer)
    member this.jctor1(gameLayer: GDGameLayer) : unit =
        this.gameLayer <- gameLayer
        ()
    
    override this.processt(timeDelta: int64) : unit =
        this.gameLayer.move()
        this.gameLayer.updateGDObject(timeDelta)
        ()


[<AllowNullLiteral>]
type GDTextChangeListener =
    inherit TextChangeListener
    [<DefaultValue(false)>] val mutable gameLayer : GDGameLayer
    [<DefaultValue(false)>] val mutable jouter : GDGameLayer
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDTextChangeListener.jclinitDone then
            GDTextChangeListener.jclinitDone <- true
            GDTextChangeListener.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (jouter: GDGameLayer, gameLayer: GDGameLayer) as this =
        { inherit TextChangeListener() }
        then
            this.jouter <- jouter
            this.jctor1(gameLayer)
    member this.jctor1(gameLayer: GDGameLayer) : unit =
        this.gameLayer <- gameLayer
        ()
    
    override this.onMeasure() : unit =
        if not (this.gameLayer.centeredTextBox) then
            this.gameLayer.onMeasure()


