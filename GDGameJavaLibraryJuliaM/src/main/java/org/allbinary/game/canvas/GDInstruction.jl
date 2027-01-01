# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.lang.reflect.Array
# java-import java.lang.reflect.Field
# java-import java.lang.reflect.Modifier
# java-import org.allbinary.game.configuration.persistance.GDStructure
# java-import java.util.HashMap
# java-import java.util.IdentityHashMap
# java-import java.util.Map
# java-import java.util.ArrayList
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layer.GDMarchingField
# java-import org.allbinary.game.layer.GDRectanglePath
# java-import org.allbinary.game.layer.GDStrokeSurface
# java-import org.allbinary.game.layer.GDWorldImage
# java-import javax.microedition.lcdui.Image
# java-import org.allbinary.game.layer.GDRenderView
# java-import org.allbinary.game.layer.GDChatBubble
# java-import org.allbinary.game.layer.GDRichText
# java-import org.allbinary.game.layer.GDPrimitiveDrawing
# java-import org.allbinary.game.layer.SoftJoystickInterface
# java-import org.allbinary.game.layout.GDNode
# java-import org.allbinary.game.layout.GDScreenshot
# java-import org.allbinary.game.layout.GDPointer
# java-import org.allbinary.game.layout.GDConfig
# java-import org.allbinary.game.layout.GDObject
# java-import org.allbinary.input.motion.button.TouchScreenFactory
# java-import org.allbinary.input.motion.button.TouchScreenTypesFactory
# java-import org.allbinary.graphics.color.BasicColorUtil
# java-import org.allbinary.graphics.color.SmallBasicColorCacheFactory
# java-import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
# java-import org.allbinary.util.BasicArrayList
# java-import org.json.me.JSONArray
# java-import org.json.me.JSONObject

# One generated instruction. Parameter indices follow the original JSON, including code-only slots. 
# extends GDInstructionOperands: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDInstruction <: JObject
    type__pGDInstruction::Any
    parameters_pGDInstruction::Any
    inverted_pGDInstruction::Bool
    channels_pGDInstruction::Any
    seenSubmissions_pGDInstruction::Int32
    creationBindings_pGDInstruction::Any
    orbitDefaults_pGDInstruction::Any
    namedObjects_pGDInstruction::Any
    dungeonImages_pGDInstruction::Any
    sliceImages_pGDInstruction::Any
    recolorImages_pGDInstruction::Any
    recolorNames_pGDInstruction::Any
    targetCollision_pGDInstruction::Int32
    maskAnchorX_pGDInstruction::Float64
    maskAnchorY_pGDInstruction::Float64
    collisionContext_pGDInstruction::Any
    createSource_pGDInstruction::Any
    collisionActionOffset_pGDInstruction::Int32
    choiceBounds_pGDInstruction::Any
    choiceName_pGDInstruction::Any
    selectionBoxes_pGDInstruction::Any
    boxColor_pGDInstruction::Int32
    drawingStyle_pGDInstruction::Bool
    roomView_pGDInstruction::Bool
    initialMotionSetting_pGDInstruction::Float64
    floodTiles_pGDInstruction::Any
    bubble_pGDInstruction::Any
    bubbleText_pGDInstruction::Any
    bubbleInitial_pGDInstruction::Any
    resultNode_pGDInstruction::Int32
    saveBindings_pGDInstruction::Any
    sceneConditionArguments_pGDInstruction::Int32
    noticeDistance_pGDInstruction::Float64
    noticeSeconds_pGDInstruction::Float64
    directoryResult_pGDInstruction::Any
    testerControls_pGDInstruction::Any
    testerWidth_pGDInstruction::Int32
    testerHeight_pGDInstruction::Int32
    testerSceneWidth_pGDInstruction::Int32
    testerSceneHeight_pGDInstruction::Int32
    absorptionSource_pGDInstruction::Int32
    absorptionTarget_pGDInstruction::Int32
    numberFilters_pGDInstruction::Any
    stringFilters_pGDInstruction::Any
    captionFilters_pGDInstruction::Any
    behaviorExpressions_pGDInstruction::Any
    behaviorAction_pGDInstruction::Bool
    behaviorDefaults_pGDInstruction::Any
    accumulatedForce_pGDInstruction::Bool
    healthDefaults_pGDInstruction::Any
    swipeSeconds_pGDInstruction::Float64
    swipeDistance_pGDInstruction::Float64
    pointerFilter_pGDInstruction::Bool
    buttonFilter_pGDInstruction::Any
    buttonInverted_pGDInstruction::Bool
    originX_pGDInstruction::Float64
    originY_pGDInstruction::Float64
    objectSlot_pGDInstruction::Int32
    createdOrbitTarget_pGDInstruction::Bool
    fieldCellWidth_pGDInstruction::Int32
    fieldCellHeight_pGDInstruction::Int32
    newestStackMember_pGDInstruction::Bool
    platformCollisionSelection_pGDInstruction::Bool
    collisionSlot_pGDInstruction::Int32
    iteratedCollisionTarget_pGDInstruction::Bool
    pairSelection_pGDInstruction::Bool
    movingPair_pGDInstruction::Bool
    pairFrame_pGDInstruction::Int64
    previousPairX_pGDInstruction::Int32
    previousPairY_pGDInstruction::Int32
    unlinkOnDelete_pGDInstruction::Bool
    cameraPointer_pGDInstruction::Int32
    previousPointerX_pGDInstruction::Int32
    previousPointerY_pGDInstruction::Int32
    distanceTargets_pGDInstruction::Bool
    spawnTarget_pGDInstruction::Any
    rayMasks_pGDInstruction::Any
    GDInstruction() = new(nothing, nothing, false, nothing, Int32(0), nothing, nothing, nothing, nothing, nothing, nothing, nothing, Int32(0), 0.0, 0.0, nothing, nothing, Int32(0), nothing, nothing, nothing, Int32(0), false, false, 0.0, nothing, nothing, nothing, nothing, Int32(0), nothing, Int32(0), 0.0, 0.0, nothing, nothing, Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), nothing, nothing, nothing, nothing, false, nothing, false, nothing, 0.0, 0.0, false, nothing, false, 0.0, 0.0, Int32(0), false, Int32(0), Int32(0), false, false, Int32(0), false, false, false, Int64(0), Int32(0), Int32(0), false, Int32(0), Int32(0), Int32(0), false, nothing, nothing)
end

const GDInstruction_NO_PICKValue = Ref{Any}(nothing)
const GDInstruction_NO_PICKSet = Ref(false)
function staticGet_NO_PICK(::Type{GDInstruction})
    initializeJavaClass(GDInstruction)
    if !GDInstruction_NO_PICKSet[]
        GDInstruction_NO_PICKSet[] = true
        GDInstruction_NO_PICKValue[] = jNewArray(Any, (0 % Int32), nothing)
    end
    GDInstruction_NO_PICKValue[]
end
function staticSet_NO_PICK(::Type{GDInstruction}, value)
    initializeJavaClass(GDInstruction)
    GDInstruction_NO_PICKSet[] = true
    GDInstruction_NO_PICKValue[] = value
end
const GDInstruction_NO_ORBITValue = Ref{Any}(nothing)
const GDInstruction_NO_ORBITSet = Ref(false)
function staticGet_NO_ORBIT(::Type{GDInstruction})
    initializeJavaClass(GDInstruction)
    if !GDInstruction_NO_ORBITSet[]
        GDInstruction_NO_ORBITSet[] = true
        GDInstruction_NO_ORBITValue[] = AllBinary.newOrbit()
    end
    GDInstruction_NO_ORBITValue[]
end
function staticSet_NO_ORBIT(::Type{GDInstruction}, value)
    initializeJavaClass(GDInstruction)
    GDInstruction_NO_ORBITSet[] = true
    GDInstruction_NO_ORBITValue[] = value
end
const GDInstruction_NO_RECOLOR_IMAGESValue = Ref{Any}(nothing)
const GDInstruction_NO_RECOLOR_IMAGESSet = Ref(false)
function staticGet_NO_RECOLOR_IMAGES(::Type{GDInstruction})
    initializeJavaClass(GDInstruction)
    if !GDInstruction_NO_RECOLOR_IMAGESSet[]
        GDInstruction_NO_RECOLOR_IMAGESSet[] = true
        GDInstruction_NO_RECOLOR_IMAGESValue[] = jNewGrid(Any, nothing, (0 % Int32), (0 % Int32))
    end
    GDInstruction_NO_RECOLOR_IMAGESValue[]
end
function staticSet_NO_RECOLOR_IMAGES(::Type{GDInstruction}, value)
    initializeJavaClass(GDInstruction)
    GDInstruction_NO_RECOLOR_IMAGESSet[] = true
    GDInstruction_NO_RECOLOR_IMAGESValue[] = value
end
const GDInstruction_NO_RECOLOR_NAMESValue = Ref{Any}(nothing)
const GDInstruction_NO_RECOLOR_NAMESSet = Ref(false)
function staticGet_NO_RECOLOR_NAMES(::Type{GDInstruction})
    initializeJavaClass(GDInstruction)
    if !GDInstruction_NO_RECOLOR_NAMESSet[]
        GDInstruction_NO_RECOLOR_NAMESSet[] = true
        GDInstruction_NO_RECOLOR_NAMESValue[] = jNewGrid(Any, nothing, (0 % Int32), (0 % Int32))
    end
    GDInstruction_NO_RECOLOR_NAMESValue[]
end
function staticSet_NO_RECOLOR_NAMES(::Type{GDInstruction}, value)
    initializeJavaClass(GDInstruction)
    GDInstruction_NO_RECOLOR_NAMESSet[] = true
    GDInstruction_NO_RECOLOR_NAMESValue[] = value
end
const GDInstruction_NO_SAVE_BINDINGSValue = Ref{Any}(nothing)
const GDInstruction_NO_SAVE_BINDINGSSet = Ref(false)
function staticGet_NO_SAVE_BINDINGS(::Type{GDInstruction})
    initializeJavaClass(GDInstruction)
    if !GDInstruction_NO_SAVE_BINDINGSSet[]
        GDInstruction_NO_SAVE_BINDINGSSet[] = true
        GDInstruction_NO_SAVE_BINDINGSValue[] = AllBinary.newDefinition()
    end
    GDInstruction_NO_SAVE_BINDINGSValue[]
end
function staticSet_NO_SAVE_BINDINGS(::Type{GDInstruction}, value)
    initializeJavaClass(GDInstruction)
    GDInstruction_NO_SAVE_BINDINGSSet[] = true
    GDInstruction_NO_SAVE_BINDINGSValue[] = value
end
const GDInstruction_NO_TESTER_CONTROLSValue = Ref{Any}(nothing)
const GDInstruction_NO_TESTER_CONTROLSSet = Ref(false)
function staticGet_NO_TESTER_CONTROLS(::Type{GDInstruction})
    initializeJavaClass(GDInstruction)
    if !GDInstruction_NO_TESTER_CONTROLSSet[]
        GDInstruction_NO_TESTER_CONTROLSSet[] = true
        GDInstruction_NO_TESTER_CONTROLSValue[] = jNewGrid(Any, nothing, (0 % Int32), (0 % Int32))
    end
    GDInstruction_NO_TESTER_CONTROLSValue[]
end
function staticSet_NO_TESTER_CONTROLS(::Type{GDInstruction}, value)
    initializeJavaClass(GDInstruction)
    GDInstruction_NO_TESTER_CONTROLSSet[] = true
    GDInstruction_NO_TESTER_CONTROLSValue[] = value
end
const GDInstruction_NO_DEFAULTSValue = Ref{Any}(nothing)
const GDInstruction_NO_DEFAULTSSet = Ref(false)
function staticGet_NO_DEFAULTS(::Type{GDInstruction})
    initializeJavaClass(GDInstruction)
    if !GDInstruction_NO_DEFAULTSSet[]
        GDInstruction_NO_DEFAULTSSet[] = true
        GDInstruction_NO_DEFAULTSValue[] = jNewArray(Any, (0 % Int32), nothing)
    end
    GDInstruction_NO_DEFAULTSValue[]
end
function staticSet_NO_DEFAULTS(::Type{GDInstruction}, value)
    initializeJavaClass(GDInstruction)
    GDInstruction_NO_DEFAULTSSet[] = true
    GDInstruction_NO_DEFAULTSValue[] = value
end
const GDInstruction_NO_HEALTH_DEFAULTSValue = Ref{Any}(nothing)
const GDInstruction_NO_HEALTH_DEFAULTSSet = Ref(false)
function staticGet_NO_HEALTH_DEFAULTS(::Type{GDInstruction})
    initializeJavaClass(GDInstruction)
    if !GDInstruction_NO_HEALTH_DEFAULTSSet[]
        GDInstruction_NO_HEALTH_DEFAULTSSet[] = true
        GDInstruction_NO_HEALTH_DEFAULTSValue[] = jNewGrid(Any, nothing, (0 % Int32), (0 % Int32))
    end
    GDInstruction_NO_HEALTH_DEFAULTSValue[]
end
function staticSet_NO_HEALTH_DEFAULTS(::Type{GDInstruction}, value)
    initializeJavaClass(GDInstruction)
    GDInstruction_NO_HEALTH_DEFAULTSSet[] = true
    GDInstruction_NO_HEALTH_DEFAULTSValue[] = value
end
const GDInstruction_NO_CONTACTValue = Ref{Any}(nothing)
const GDInstruction_NO_CONTACTSet = Ref(false)
function staticGet_NO_CONTACT(::Type{GDInstruction})
    initializeJavaClass(GDInstruction)
    if !GDInstruction_NO_CONTACTSet[]
        GDInstruction_NO_CONTACTSet[] = true
        GDInstruction_NO_CONTACTValue[] = jNewArray(Float64, (0 % Int32), 0.0)
    end
    GDInstruction_NO_CONTACTValue[]
end
function staticSet_NO_CONTACT(::Type{GDInstruction}, value)
    initializeJavaClass(GDInstruction)
    GDInstruction_NO_CONTACTSet[] = true
    GDInstruction_NO_CONTACTValue[] = value
end
const GDInstruction_BOMB_CELLValue = Ref{Int32}(Int32(0))
const GDInstruction_BOMB_CELLSet = Ref(false)
function staticGet_BOMB_CELL(::Type{GDInstruction})
    if !GDInstruction_BOMB_CELLSet[]
        GDInstruction_BOMB_CELLSet[] = true
        GDInstruction_BOMB_CELLValue[] = (48 % Int32)
    end
    GDInstruction_BOMB_CELLValue[]
end
function staticSet_BOMB_CELL(::Type{GDInstruction}, value)
    initializeJavaClass(GDInstruction)
    GDInstruction_BOMB_CELLSet[] = true
    GDInstruction_BOMB_CELLValue[] = value
end
const GDInstruction_BOMB_CLEARANCEValue = Ref{Int32}(Int32(0))
const GDInstruction_BOMB_CLEARANCESet = Ref(false)
function staticGet_BOMB_CLEARANCE(::Type{GDInstruction})
    if !GDInstruction_BOMB_CLEARANCESet[]
        GDInstruction_BOMB_CLEARANCESet[] = true
        GDInstruction_BOMB_CLEARANCEValue[] = (59 % Int32)
    end
    GDInstruction_BOMB_CLEARANCEValue[]
end
function staticSet_BOMB_CLEARANCE(::Type{GDInstruction}, value)
    initializeJavaClass(GDInstruction)
    GDInstruction_BOMB_CLEARANCESet[] = true
    GDInstruction_BOMB_CLEARANCEValue[] = value
end
const GDInstruction_BOMB_DEPTHValue = Ref{Int32}(Int32(0))
const GDInstruction_BOMB_DEPTHSet = Ref(false)
function staticGet_BOMB_DEPTH(::Type{GDInstruction})
    if !GDInstruction_BOMB_DEPTHSet[]
        GDInstruction_BOMB_DEPTHSet[] = true
        GDInstruction_BOMB_DEPTHValue[] = (10 % Int32)
    end
    GDInstruction_BOMB_DEPTHValue[]
end
function staticSet_BOMB_DEPTH(::Type{GDInstruction}, value)
    initializeJavaClass(GDInstruction)
    GDInstruction_BOMB_DEPTHSet[] = true
    GDInstruction_BOMB_DEPTHValue[] = value
end
const GDInstruction_NO_MASKSValue = Ref{Any}(nothing)
const GDInstruction_NO_MASKSSet = Ref(false)
function staticGet_NO_MASKS(::Type{GDInstruction})
    initializeJavaClass(GDInstruction)
    if !GDInstruction_NO_MASKSSet[]
        GDInstruction_NO_MASKSSet[] = true
        GDInstruction_NO_MASKSValue[] = jNewArray(Any, (0 % Int32), nothing)
    end
    GDInstruction_NO_MASKSValue[]
end
function staticSet_NO_MASKS(::Type{GDInstruction}, value)
    initializeJavaClass(GDInstruction)
    GDInstruction_NO_MASKSSet[] = true
    GDInstruction_NO_MASKSValue[] = value
end
const GDInstruction_javaInit = JClassInit()
function initializeJavaClass(::Type{GDInstruction})
    GDInstruction_javaInit.state[] == 2 && return nothing
    jInitialize!(GDInstruction_javaInit, GDInstruction) do
        GDInstruction_NO_PICKValue[] = nothing
        GDInstruction_NO_PICKSet[] = true
        GDInstruction_NO_ORBITValue[] = nothing
        GDInstruction_NO_ORBITSet[] = true
        GDInstruction_NO_RECOLOR_IMAGESValue[] = nothing
        GDInstruction_NO_RECOLOR_IMAGESSet[] = true
        GDInstruction_NO_RECOLOR_NAMESValue[] = nothing
        GDInstruction_NO_RECOLOR_NAMESSet[] = true
        GDInstruction_NO_SAVE_BINDINGSValue[] = nothing
        GDInstruction_NO_SAVE_BINDINGSSet[] = true
        GDInstruction_NO_TESTER_CONTROLSValue[] = nothing
        GDInstruction_NO_TESTER_CONTROLSSet[] = true
        GDInstruction_NO_DEFAULTSValue[] = nothing
        GDInstruction_NO_DEFAULTSSet[] = true
        GDInstruction_NO_HEALTH_DEFAULTSValue[] = nothing
        GDInstruction_NO_HEALTH_DEFAULTSSet[] = true
        GDInstruction_NO_CONTACTValue[] = nothing
        GDInstruction_NO_CONTACTSet[] = true
        GDInstruction_BOMB_CELLValue[] = (48 % Int32)
        GDInstruction_BOMB_CELLSet[] = true
        GDInstruction_BOMB_CLEARANCEValue[] = (59 % Int32)
        GDInstruction_BOMB_CLEARANCESet[] = true
        GDInstruction_BOMB_DEPTHValue[] = (10 % Int32)
        GDInstruction_BOMB_DEPTHSet[] = true
        GDInstruction_NO_MASKSValue[] = nothing
        GDInstruction_NO_MASKSSet[] = true
        initializeJavaClass(GDInstructionOperands)
        GDInstruction_NO_PICKValue[] = jNewArray(Any, (0 % Int32), nothing)
        GDInstruction_NO_ORBITValue[] = AllBinary.newOrbit()
        GDInstruction_NO_RECOLOR_IMAGESValue[] = jNewGrid(Any, nothing, (0 % Int32), (0 % Int32))
        GDInstruction_NO_RECOLOR_NAMESValue[] = jNewGrid(Any, nothing, (0 % Int32), (0 % Int32))
        GDInstruction_NO_SAVE_BINDINGSValue[] = AllBinary.newDefinition()
        GDInstruction_NO_TESTER_CONTROLSValue[] = jNewGrid(Any, nothing, (0 % Int32), (0 % Int32))
        GDInstruction_NO_DEFAULTSValue[] = jNewArray(Any, (0 % Int32), nothing)
        GDInstruction_NO_HEALTH_DEFAULTSValue[] = jNewGrid(Any, nothing, (0 % Int32), (0 % Int32))
        GDInstruction_NO_CONTACTValue[] = jNewArray(Float64, (0 % Int32), 0.0)
        GDInstruction_BOMB_CELLValue[] = (48 % Int32)
        GDInstruction_BOMB_CLEARANCEValue[] = (59 % Int32)
        GDInstruction_BOMB_DEPTHValue[] = (10 % Int32)
        GDInstruction_NO_MASKSValue[] = jNewArray(Any, (0 % Int32), nothing)
    end
    nothing
end


function initFieldsGDInstruction(this::GDInstruction)
    
    
    
    
    
    this.creationBindings_pGDInstruction = AllBinary.newArrayList()
    this.orbitDefaults_pGDInstruction = staticGet_NO_ORBIT(GDInstruction)
    this.namedObjects_pGDInstruction = AllBinary.newHashMap()
    this.dungeonImages_pGDInstruction = AllBinary.newHashMap()
    this.sliceImages_pGDInstruction = AllBinary.newHashMap()
    this.recolorImages_pGDInstruction = staticGet_NO_RECOLOR_IMAGES(GDInstruction)
    this.recolorNames_pGDInstruction = staticGet_NO_RECOLOR_NAMES(GDInstruction)
    this.targetCollision_pGDInstruction = -(1 % Int32)
    
    
    this.collisionContext_pGDInstruction = staticGet_NO_PICK(GDInstruction)
    this.createSource_pGDInstruction = staticGet_NO_PICK(GDInstruction)
    this.collisionActionOffset_pGDInstruction = -(1 % Int32)
    this.choiceBounds_pGDInstruction = jNewArray(Int32, (0 % Int32), Int32(0))
    this.choiceName_pGDInstruction = ""
    this.selectionBoxes_pGDInstruction = jNewArray(Any, (0 % Int32), nothing)
    
    
    
    
    this.floodTiles_pGDInstruction = jNewArray(Any, (0 % Int32), nothing)
    this.bubble_pGDInstruction = staticGet_NONE(GDChatBubble)
    this.bubbleText_pGDInstruction = jNewArray(Any, (0 % Int32), nothing)
    this.bubbleInitial_pGDInstruction = jNewArray(Any, (0 % Int32), nothing)
    this.resultNode_pGDInstruction = -(1 % Int32)
    this.saveBindings_pGDInstruction = staticGet_NO_SAVE_BINDINGS(GDInstruction)
    this.sceneConditionArguments_pGDInstruction = -(1 % Int32)
    
    
    this.directoryResult_pGDInstruction = ""
    this.testerControls_pGDInstruction = staticGet_NO_TESTER_CONTROLS(GDInstruction)
    
    
    
    
    this.absorptionSource_pGDInstruction = -(1 % Int32)
    this.absorptionTarget_pGDInstruction = -(1 % Int32)
    this.numberFilters_pGDInstruction = AllBinary.newArrayList()
    this.stringFilters_pGDInstruction = AllBinary.newArrayList()
    this.captionFilters_pGDInstruction = AllBinary.newArrayList()
    this.behaviorExpressions_pGDInstruction = AllBinary.newHashMap()
    
    this.behaviorDefaults_pGDInstruction = staticGet_NO_DEFAULTS(GDInstruction)
    
    this.healthDefaults_pGDInstruction = staticGet_NO_HEALTH_DEFAULTS(GDInstruction)
    
    
    
    this.buttonFilter_pGDInstruction = ""
    
    
    
    this.objectSlot_pGDInstruction = -(1 % Int32)
    
    
    
    
    
    this.collisionSlot_pGDInstruction = -(1 % Int32)
    
    
    
    this.pairFrame_pGDInstruction = jNarrow(Int64, -(1 % Int32))
    
    
    
    this.cameraPointer_pGDInstruction = -(1 % Int32)
    
    
    
    this.spawnTarget_pGDInstruction = jNewArray(Any, (1 % Int32), nothing)
    this.rayMasks_pGDInstruction = staticGet_NO_MASKS(GDInstruction)
    nothing
end


function initGDInstruction(this::GDInstruction, scene::jOverloadType(:GDSceneGlobals), game::jOverloadType(:GDGlobals), channels, type_, inverted, parameters)
        jInitBase(:GDInstructionOperands, this, scene, game)
        initFieldsGDInstruction(this)
        this.type__pGDInstruction = type_
        if ("DialogueTree::KeyPressed" == type_) || ("DialogueTree::KeyReleased" == type_) || ("KeyFromTextPressed" == type_) || ("KeyFromTextReleased" == type_) || ("AnyKeyPressed" == type_) || ("AnyKeyReleased" == type_)
            AllBinary.registerLetterInput(GDGameInputProcessor, scene)
        end
        this.inverted_pGDInstruction = inverted
        this.channels_pGDInstruction = channels
        this.parameters_pGDInstruction = parameters
        nothing
end

function newGDInstruction(scene::jOverloadType(:GDSceneGlobals), game::jOverloadType(:GDGlobals), channels, type_, inverted, parameters)
    initializeJavaClass(GDInstruction)
    this = GDInstruction()
    initGDInstruction(this, scene, game, channels, type_, inverted, parameters)
    this
end


function isSubmitted(this::GDInstruction, layer::jOverloadType(:GDGameLayer))
        local submissions::Int32 = AllBinary.submissions(AllBinary.getInstance(GDTextInputFocus), layer)
        local submitted::Bool = submissions > this.seenSubmissions_pGDInstruction
        this.seenSubmissions_pGDInstruction = submissions
        return submitted
end


function withDungeonObject(this::GDInstruction, name, image, binding::jOverloadType(:GDExtensionObjectList))
        AllBinary.put(this.dungeonImages_pGDInstruction, name, image)
        return AllBinary.withNamedObject(this, name, binding)
end


function withRecolorFrames(this::GDInstruction, names)
        this.recolorNames_pGDInstruction = names
        return this
end


function recolor(this::GDInstruction, layer::jOverloadType(:GDGameLayer))
        if jArrayLength(this.recolorImages_pGDInstruction) == (0 % Int32)
            if jArrayLength(this.recolorNames_pGDInstruction) == (0 % Int32)
                throw(jNewException("IllegalStateException", jstr("Missing Recolorizer frames ") * jstr(layer.gdObject.name)))
            end
            local images = jNewArray(Any, jArrayLength(this.recolorNames_pGDInstruction), nothing)
            let
                local i::Int32 = (0 % Int32)
                while i < jArrayLength(this.recolorNames_pGDInstruction)
                local names = this.recolorNames_pGDInstruction[i + 1]
                if jArrayLength(names) == (0 % Int32)
                    throw(jNewException("IllegalStateException", jstr("Empty Recolorizer animation ") * jstr(i)))
                end
                images[i + 1] = jNewArray(Any, jArrayLength(names), nothing)
                let
                    local j::Int32 = (0 % Int32)
                    while j < jArrayLength(names)
                    let jA = images[i + 1], jI = j; jA[jI + 1] = AllBinary.worldImage(this.state, names[j + 1])[(0 % Int32) + 1]; end
                        j += Int32(1)
                    end
                end
                    i += Int32(1)
                end
            end
            this.recolorImages_pGDInstruction = images
        end
        local from::Int32 = AllBinary.tintColor(GDInstruction, AllBinary.s(this, (2 % Int32)))
        local to::Int32 = (jContains(AllBinary.p(this, (3 % Int32)), "RandomColor::") ? AllBinary.Random(this.util, (0xffffff % Int32)) : AllBinary.tintColor(GDInstruction, AllBinary.s(this, (3 % Int32))))
        layer.recolorizer = AllBinary.newGDRecolorizer(layer.recolorizer, this.recolorImages_pGDInstruction, AllBinary.newRule(from, to, AllBinary.n(this, (4 % Int32)), AllBinary.n(this, (5 % Int32)), AllBinary.n(this, (6 % Int32))))
        nothing
end


function withSliceSource(this::GDInstruction, name, resource)
        AllBinary.put(this.sliceImages_pGDInstruction, name, resource)
        return this
end


function sliceObjects(this::GDInstruction, picked)
        local factory = AllBinary.get(this.namedObjects_pGDInstruction, AllBinary.p(this, (2 % Int32)))
        if factory === nothing
            return false
        end
        AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
        if AllBinary.isEmpty(this.selection)
            return false
        end
        local source = AllBinary.sourceLayer(this, this.selection)
        if source === nothing || !AllBinary.isVisible(source)
            return false
        end
        local path = AllBinary.get(this.sliceImages_pGDInstruction, source.gdObject.name)
        if path == nothing || Base.isempty(path)
            return false
        end
        local image = AllBinary.load(GDWorldImage, path)
        local width::Int32 = source.gdObject.width
        local height::Int32 = source.gdObject.height
        local columns::Int32 = Base.max((1 % Int32), (jToInt32(AllBinary.n(this, (3 % Int32))) % Int32))
        local rows::Int32 = Base.max((1 % Int32), (jToInt32(AllBinary.n(this, (Base.isempty(AllBinary.p(this, (6 % Int32))) ? (4 % Int32) : (6 % Int32)))) % Int32))
        local dx::Int32 = Base.max((1 % Int32), jMath_round(jDivide(Float32(width), Float32(columns))))
        local dy::Int32 = Base.max((1 % Int32), jMath_round(jDivide(Float32(height), Float32(rows))))
        local pixels = jArrayLocal(Int32, jNewArray(Int32, jMul(AllBinary.getWidth(image), AllBinary.getHeight(image)), Int32(0)))
        AllBinary.getRGB(image, pixels, (0 % Int32), AllBinary.getWidth(image), (0 % Int32), (0 % Int32), AllBinary.getWidth(image), AllBinary.getHeight(image))
        local surface = Any[AllBinary.newGDWorldImage(AllBinary.createRGBImage(Image, Int32[(0xffffffff % Int32)], (1 % Int32), (1 % Int32), true))]
        local created::Bool = false
        let
            local y::Int32 = (0 % Int32)
            while y < height
            local h::Int32 = Base.min(height - y, dy)
            local scan::Int32 = jMul(jDivide(jMul((y + jDivide(h, (2 % Int32))), AllBinary.getHeight(image)), height), AllBinary.getWidth(image))
            let
                local x::Int32 = (0 % Int32)
                while x < width
                local w::Int32 = Base.min(width - x, dx)
                local pixel::Int32 = pixels[jAdd(scan, jDivide(jMul((x + jDivide(w, (2 % Int32))), AllBinary.getWidth(image)), width)) + 1]
                if (pixel >>> (24 % Int32)) == (0 % Int32)
                    @goto jNext4
                end
                local part = AllBinary.create(factory, this.state, jAdd(AllBinary.X(source.gdObject), x), jAdd(AllBinary.Y(source.gdObject), y), source.gdObject.gdLayerName)
                AllBinary.updateSize(part.gdObject, w, h)
                AllBinary.updateSize(part)
                part.worldImage = surface
                let jO = part.gdObject; jO.basicColor = AllBinary.createTint(this.util, pixel); end
                AllBinary.setBasicColor(part, part.gdObject.basicColor)
                AllBinary.add(part.linkedGDGameLayerList, source)
                AllBinary.add(source.linkedGDGameLayerList, part)
                AllBinary.pick(this, picked, part)
                created = true
                    @label jNext4
                    x += dx
                end
            end
                y += dy
            end
        end
        return created
end


function withNamedObject(this::GDInstruction, name, binding::jOverloadType(:GDExtensionObjectList))
        AllBinary.put(this.namedObjects_pGDInstruction, name, binding)
        return this
end


function withMaskAnchor(this::GDInstruction, x, y)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        this.maskAnchorX_pGDInstruction = x
        this.maskAnchorY_pGDInstruction = y
        return this
end


function withCreateSource(this::GDInstruction, context)
        this.createSource_pGDInstruction = context
        return this
end


function withCollisionActionContext(this::GDInstruction, context, secondOffset)
        this.collisionContext_pGDInstruction = context
        this.collisionActionOffset_pGDInstruction = secondOffset
        return this
end


function withCollisionTargets(this::GDInstruction, node, context)
        this.targetCollision_pGDInstruction = node
        this.collisionContext_pGDInstruction = context
        return this
end


function withChoices(this::GDInstruction, name, bounds)
        this.choiceName_pGDInstruction = name
        this.choiceBounds_pGDInstruction = bounds
        return this
end


function withDrawingStyle(this::GDInstruction)
        this.drawingStyle_pGDInstruction = true
        return this
end


function withSelectionBox(this::GDInstruction, binding::jOverloadType(:GDExtensionObjectList), color)
        this.selectionBoxes_pGDInstruction = Any[binding]
        this.boxColor_pGDInstruction = color
        return this
end


function gridCell(this::GDInstruction)
        local snap::Bool = (this.type__pGDInstruction == "TileMapTools::SnapOnTile")
        local remove::Bool = (this.type__pGDInstruction == "TileMapTools::RemoveTileAtObject")
        local cursorIndex::Int32 = (snap || remove ? (1 % Int32) : (3 % Int32))
        AllBinary.collect(this, AllBinary.p(this, cursorIndex), this.selection)
        local maps = AllBinary.newArrayList()
        AllBinary.collect(this, AllBinary.p(this, cursorIndex + (1 % Int32)), maps)
        if AllBinary.isEmpty(maps) || AllBinary.isEmpty(this.selection)
            return false
        end
        local map = AllBinary.get(maps, (0 % Int32))
        local cursor = AllBinary.sourceLayer(this, this.selection)
        local cell::Int32 = AllBinary.at(map.grid, map, cursor)
        if snap
            AllBinary.snap(map.grid, map, cursor, cell)
        elseif remove
            AllBinary.set(map.grid, map, cell, -(1 % Int32))
        elseif (this.type__pGDInstruction == "TileMapTools::TileIdAtObject")
            return this.inverted_pGDInstruction != (cell >= (0 % Int32) && AllBinary.matches(this, AllBinary.id(map.grid, cell), (1 % Int32)))
        else
            AllBinary.set(map.grid, map, cell, (jToInt32(AllBinary.adjusted(this, AllBinary.id(map.grid, cell), (1 % Int32))) % Int32))
        end
        return true
end


function withMotionSetting(this::GDInstruction, initial)
        initial = jAs(Float64, initial)
        this.initialMotionSetting_pGDInstruction = initial
        return this
end


function withRoomView(this::GDInstruction)
        this.roomView_pGDInstruction = true
        return this
end


function withFloodTiles(this::GDInstruction, tiles::jOverloadType(:GDExtensionObjectList))
        this.floodTiles_pGDInstruction = Any[tiles]
        return this
end


function withBubbleText(this::GDInstruction, binding::jOverloadType(:GDExtensionObjectList), initial)
        local count::Int32 = jArrayLength(this.bubbleText_pGDInstruction)
        local labels = jNewArray(Any, count + (1 % Int32), nothing)
        local initialValues = jNewArray(Any, count + (1 % Int32), nothing)
        jArraycopy(this.bubbleText_pGDInstruction, (0 % Int32), labels, (0 % Int32), count)
        jArraycopy(this.bubbleInitial_pGDInstruction, (0 % Int32), initialValues, (0 % Int32), count)
        labels[count + 1] = binding
        initialValues[count + 1] = initial
        this.bubbleText_pGDInstruction = labels
        this.bubbleInitial_pGDInstruction = initialValues
        return this
end


function withBubbleColor(this::GDInstruction, background, tag)
        this.bubble_pGDInstruction = AllBinary.newGDChatBubble(background, tag)
        return this
end


function bubbleString(this::GDInstruction, index)
        if index >= jArrayLength(this.bubbleText_pGDInstruction)
            return ""
        end
        local label = this.bubbleText_pGDInstruction[index + 1]
        if AllBinary.size(label.instances) == (0 % Int32)
            local layer = AllBinary.create(label, this.state, (0 % Int32), (0 % Int32), AllBinary.s(this, (5 % Int32)))
            AllBinary.setText(layer, this.bubbleInitial_pGDInstruction[index + 1])
        end
        layer = (AllBinary.get(label.instances, (0 % Int32)))
        if index == (0 % Int32)
            layer.chatBubble = this.bubble_pGDInstruction
        else
            AllBinary.nameLayer(this.bubble_pGDInstruction, layer)
            AllBinary.setX(layer.gdObject, jSub(jNeg(layer.gdObject.width), (32 % Int32)))
            AllBinary.updatePosition(layer)
        end
        return AllBinary.Text(layer)
end


function withSatellite(this::GDInstruction, binding::jOverloadType(:GDExtensionObjectList))
        AllBinary.add(this.creationBindings_pGDInstruction, binding)
        return this
end


function withOrbit(this::GDInstruction, quantity, speed, radiusX, radiusY, spin, offset, depth, fillGap)
        quantity = jAs(Float64, quantity)
        speed = jAs(Float64, speed)
        radiusX = jAs(Float64, radiusX)
        radiusY = jAs(Float64, radiusY)
        spin = jAs(Float64, spin)
        offset = jAs(Float64, offset)
        depth = jAs(Float64, depth)
        local defaults = AllBinary.newOrbit()
        defaults.quantity = quantity
        defaults.speed = speed
        defaults.radiusX = radiusX
        defaults.radiusY = radiusY
        defaults.spin = spin
        defaults.angle = offset
        defaults.depth = (jToInt32(depth) % Int32)
        defaults.fillGap = fillGap
        this.orbitDefaults_pGDInstruction = defaults
        return this
end


function orbit(this::GDInstruction, layer::jOverloadType(:GDGameLayer))
        if !AllBinary.containsKey(this.state.orbits, layer)
            AllBinary.put(this.state.orbits, layer, AllBinary.newHashMap())
        end
        local behaviors = AllBinary.get(this.state.orbits, layer)
        local name = AllBinary.p(this, (1 % Int32))
        if !AllBinary.containsKey(behaviors, name)
            local defaults = this.orbitDefaults_pGDInstruction
            local initial = AllBinary.newOrbit()
            initial.quantity = defaults.quantity
            initial.speed = defaults.speed
            initial.radiusX = defaults.radiusX
            initial.radiusY = defaults.radiusY
            initial.spin = defaults.spin
            initial.angle = defaults.angle
            initial.depth = defaults.depth
            initial.fillGap = defaults.fillGap
            AllBinary.put(behaviors, name, initial)
        end
        local orbit = AllBinary.get(behaviors, name)
        let selector = jSubstring(this.type__pGDInstruction, jAdd(jLastIndexOf(this.type__pGDInstruction, "::"), (2 % Int32)))
            if selector == "SetRadiusX"
                orbit.radiusX = AllBinary.adjusted(this, orbit.radiusX, (2 % Int32))
                nothing
            elseif selector == "SetRadiusY"
                orbit.radiusY = AllBinary.adjusted(this, orbit.radiusY, (2 % Int32))
                nothing
            elseif selector == "SetQuantity"
                orbit.quantity = AllBinary.adjusted(this, orbit.quantity, (2 % Int32))
                nothing
            elseif selector == "SetOrbitAngularSpeed"
                orbit.speed = AllBinary.adjusted(this, orbit.speed, (2 % Int32))
                nothing
            elseif selector == "SetSpiningSpeed"
                orbit.spin = AllBinary.adjusted(this, orbit.spin, (2 % Int32))
                nothing
            elseif selector == "AnimateOrbitingObjects"
                if !AllBinary.isEmpty(this.creationBindings_pGDInstruction)
                    AllBinary.animate(orbit, this.state, layer, AllBinary.get(this.creationBindings_pGDInstruction, (0 % Int32)), AllBinary.TimeDelta(this.util))
                end
                nothing
            else
                throw(jNewException("IllegalArgumentException", this.type__pGDInstruction))
            end
        end
        nothing
end


function withJoystick(this::GDInstruction, binding::jOverloadType(:GDExtensionObjectList))
        AllBinary.add(this.creationBindings_pGDInstruction, binding)
        return this
end


function withPoint(this::GDInstruction, x, y)
        this.pointOffsetX = x
        this.pointOffsetY = y
        return this
end


function withInstanceFilters(this::GDInstruction, outputNode, inputs)
        if outputNode >= (0 % Int32)
            this.resultNode_pGDInstruction = outputNode
        end
        if jArrayLength(this.instanceFilters) == (0 % Int32)
            this.instanceFilters = inputs
        elseif jArrayLength(inputs) > (0 % Int32)
            local combined = jArrayLocal(Int32, jNewArray(Int32, jArrayLength(this.instanceFilters) + jArrayLength(inputs), Int32(0)))
            jArraycopy(this.instanceFilters, (0 % Int32), combined, (0 % Int32), jArrayLength(this.instanceFilters))
            jArraycopy(inputs, (0 % Int32), combined, jArrayLength(this.instanceFilters), jArrayLength(inputs))
            this.instanceFilters = combined
        end
        return this
end


function withPositionFilter(this::GDInstruction, target, horizontal, op, threshold, inverted)
        AllBinary.addPositionFilter(this, target, horizontal, op, threshold, inverted)
        return this
end


function parameterCount(this::GDInstruction)
        return jArrayLength(this.parameters_pGDInstruction)
end


function p(this::GDInstruction, index)
        local value = (index < jArrayLength(this.parameters_pGDInstruction) ? this.parameters_pGDInstruction[index + 1] : "")
        if Base.isempty(value) && index < jArrayLength(this.behaviorDefaults_pGDInstruction)
            return this.behaviorDefaults_pGDInstruction[index + 1]
        end
        return value
end


function n(this::GDInstruction, index)
        index = jAs(Int32, index)
        return jAs(Float64, AllBinary.number(this, AllBinary.p(this, index)))
end


function s(this::GDInstruction, index)
        index = jAs(Int32, index)
        local expression = AllBinary.p(this, index)
        if (jStartsWith(expression, "ObjectVarToJSON(") || jStartsWith(expression, "this.gdUtil.ObjectVarToJSON(")) && jEndsWith(expression, ")")
            local comma::Int32 = jIndexOf(expression, UInt16(','))
            if comma > (0 % Int32)
                local source = AllBinary.structurePath(this, jSubstring(expression, jAdd(jIndexOf(expression, UInt16('(')), (1 % Int32)), comma))
                local path = AllBinary.structurePath(this, jSubstring(expression, comma + (1 % Int32), jLength(expression) - (1 % Int32)))
                local layers = AllBinary.newArrayList()
                AllBinary.collect(this, source, layers)
                if AllBinary.isEmpty(layers)
                    return ""
                end
                local anyType = AllBinary.sourceLayer(this, layers).gdObject
                if !AllBinary.has(this.variables, anyType, path)
                    return ""
                end
                local wrapper = AllBinary.newJSONArray()
                AllBinary.put(wrapper, AllBinary.storageJson(this, AllBinary.get(this.variables, anyType, path)))
                local encoded = AllBinary.toString(wrapper)
                return jSubstring(encoded, (1 % Int32), jLength(encoded) - (1 % Int32))
            end
        end
        if (jStartsWith(expression, "GlobalVarToJSON(") || jStartsWith(expression, "this.gdUtil.GlobalVarToJSON(")) && jEndsWith(expression, ")")
            path = AllBinary.structurePath(this, jSubstring(expression, jAdd(jIndexOf(expression, UInt16('(')), (1 % Int32)), jLength(expression) - (1 % Int32)))
            return (AllBinary.has(this.variables, this.game, path) ? AllBinary.stringValue(GDInstructionOperands, AllBinary.storageJson(this, AllBinary.get(this.variables, this.game, path))) : "")
        end
        return AllBinary.text(this, expression)
end


function executeAwaited(this::GDInstruction, continuation)
        AllBinary.request(this.state, AllBinary.s(this, (0 % Int32)), AllBinary.s(this, (1 % Int32)), AllBinary.s(this, (2 % Int32)), AllBinary.s(this, (3 % Int32)), AllBinary.p(this, (4 % Int32)), AllBinary.p(this, (5 % Int32)), continuation)
        return true
end


function execute(this::GDInstruction)
        return AllBinary.execute(this, -(1 % Int32), staticGet_NO_PICK(GDInstruction))
end


function executeIndex(this::GDInstruction, index)
        index = jAs(Int32, index)
        return AllBinary.execute(this, index, staticGet_NO_PICK(GDInstruction))
end


function executePicked(this::GDInstruction, picked)
        return AllBinary.execute(this, -(1 % Int32), picked)
end


function executeLinkSource(this::GDInstruction, picked, slot)
        if slot < (0 % Int32) || slot >= jArrayLength(picked) || picked[slot + 1] === nothing || AllBinary.isDestroyed(picked[slot + 1])
            return false
        end
        return AllBinary.execute(this, -(1 % Int32), Any[picked[slot + 1]])
end


function linkCreated(this::GDInstruction, created::jOverloadType(:GDGameLayer), source::jOverloadType(:GDGameLayer))
        if created === nothing || source === nothing || AllBinary.isDestroyed(created) || AllBinary.isDestroyed(source)
            return false
        end
        AllBinary.link(GDInstruction, created, source)
        return true
end


function scaleCreatedText(this::GDInstruction, created)
        this.context = staticGet_NO_PICK(GDInstruction)
        AllBinary.clear(this.selection)
        for layer in jIterable(created)
            if layer !== nothing && !AllBinary.isDestroyed(layer)
                AllBinary.add(this.selection, layer)
            end
        end
        let
            this.selected = (0 % Int32)
            while this.selected < AllBinary.size(this.selection)
            AllBinary.change(this, AllBinary.get(this.selection, this.selected))
                this.selected += true
            end
        end
        return !AllBinary.isEmpty(this.selection)
end


function executeExtension(this::GDInstruction, names, objects, ints, longs, floats)
        AllBinary.clear(this.arguments)
        local first::Int32 = (jArrayLength(names) > (0 % Int32) && AllBinary.isEmpty(names[(0 % Int32) + 1]) ? (1 % Int32) : (0 % Int32))
        if (this.type__pGDInstruction == "BuiltinAsync::ResolveAsyncEventsFunction")
            if first == (1 % Int32) && objects !== nothing && jArrayLength(objects) > (0 % Int32) && jIsRunnable(objects[(0 % Int32) + 1])
                AllBinary.run(((objects[(0 % Int32) + 1])))
            end
            return true
        end
        let
            local i::Int32 = first
            while i < jArrayLength(names)
            if objects !== nothing && i < jArrayLength(objects) && objects[i + 1] !== nothing
                local argument = objects[i + 1]
                if (this.type__pGDInstruction == "CopyArgumentToVariable2") && AllBinary.isArray(getClass(argument))
                    local length::Int32 = AllBinary.getLength(Array, argument)
                    local copy = AllBinary.newInstance(Array, AllBinary.getComponentType(getClass(argument)), length)
                    jArraycopy(argument, (0 % Int32), copy, (0 % Int32), length)
                    AllBinary.put(this.arguments, names[i + 1], copy)
                else
                    AllBinary.put(this.arguments, names[i + 1], argument)
                end
            elseif ints !== nothing && i < jArrayLength(ints)
                AllBinary.put(this.arguments, names[i + 1], ints[i + 1])
            elseif floats !== nothing && i < jArrayLength(floats)
                AllBinary.put(this.arguments, names[i + 1], floats[i + 1])
            elseif longs !== nothing && i < jArrayLength(longs)
                AllBinary.put(this.arguments, names[i + 1], longs[i + 1])
            end
                i += Int32(1)
            end
        end
        return AllBinary.execute(this)
end


function storagePicked(this::GDInstruction, client, layers)
        this.context = layers
        try
            return AllBinary.storage(this, (client))
        finally
            this.context = staticGet_NO_PICK(GDInstruction)
        end
end


function storageExists(this::GDInstruction, client)
        return AllBinary.storagePicked(this, client, staticGet_NO_PICK(GDInstruction))
end


function withSavedVariable(this::GDInstruction, name, global_)
        if this.saveBindings_pGDInstruction === staticGet_NO_SAVE_BINDINGS(GDInstruction)
            this.saveBindings_pGDInstruction = AllBinary.newDefinition()
        end
        AllBinary.variable(this.saveBindings_pGDInstruction, name, global_)
        return this
end


function withSavedSprite(this::GDInstruction, name, factory::jOverloadType(:GDExtensionObjectList), standard, profiles)
        if this.saveBindings_pGDInstruction === staticGet_NO_SAVE_BINDINGS(GDInstruction)
            this.saveBindings_pGDInstruction = AllBinary.newDefinition()
        end
        AllBinary.anyType(this.saveBindings_pGDInstruction, name, factory, standard, profiles)
        return this
end


function storage(this::GDInstruction, client::jOverloadType(:AbeClientInformationInterface))
        if ("SaveState::CreateGameSaveStateInStorage" == this.type__pGDInstruction) || ("SaveState::RestoreGameSaveStateFromStorage" == this.type__pGDInstruction)
            AllBinary.run(this.state.saves, this.state, this.scene, this.game, this.saveBindings_pGDInstruction, AllBinary.s(this, (1 % Int32)), AllBinary.s(this, (2 % Int32)), ("SaveState::CreateGameSaveStateInStorage" == this.type__pGDInstruction), client)
            return true
        end
        if ("DeleteFichier" == this.type__pGDInstruction)
            AllBinary.deleteStorage(this.state, AllBinary.s(this, (0 % Int32)), client)
            return true
        end
        local cache::Bool = (this.type__pGDInstruction == "LoadFile")
        local record = AllBinary.load(this.state, AllBinary.s(this, (0 % Int32)), client, cache)
        if ("GroupExists" == this.type__pGDInstruction)
            local current = record
            local key = AllBinary.s(this, (1 % Int32))
            while !AllBinary.has(current, key)
                local split::Int32 = jIndexOf(key, UInt16('/'))
                if split < (0 % Int32)
                    return false
                end
                local group = jSubstring(key, (0 % Int32), split)
                if !AllBinary.has(current, group) || !(Base.isa(AllBinary.get(current, group), JSONObject))
                    return false
                end
                current = AllBinary.getJSONObject(current, group)
                key = jSubstring(key, split + (1 % Int32))
            end
            return true
        end
        if ("EcrireFichierExp" == this.type__pGDInstruction)
            AllBinary.storeValue(this.state, AllBinary.s(this, (0 % Int32)), record, AllBinary.s(this, (1 % Int32)), AllBinary.n(this, (2 % Int32)), client)
            return true
        end
        if ("EcrireFichierTxt" == this.type__pGDInstruction)
            local text = AllBinary.p(this, (2 % Int32))
            local serialized = nothing
            if (jStartsWith(text, "ToJSON(") || jStartsWith(text, "this.gdUtil.ToJSON(")) && jEndsWith(text, ")")
                local path = AllBinary.structurePath(this, jSubstring(text, jAdd(jIndexOf(text, UInt16('(')), (1 % Int32)), jLength(text) - (1 % Int32)))
                serialized = AllBinary.toString(AllBinary.storageJson(this, AllBinary.get(this.variables, AllBinary.owner(this, path), path)))
            else
                serialized = AllBinary.s(this, (2 % Int32))
            end
            AllBinary.storeValue(this.state, AllBinary.s(this, (0 % Int32)), record, AllBinary.s(this, (1 % Int32)), serialized, client)
            return true
        end
        return cache || AllBinary.readNumber(this, record, AllBinary.s(this, (1 % Int32)))
end


function storageJson(this::GDInstruction, value)
        if value === nothing
            return (0 % Int32)
        end
        if jIsCollection(value, :Map)
            local fields = AllBinary.newJSONObject()
            for entry in jIterable(AllBinary.entrySet(((value))))
                AllBinary.put(fields, AllBinary.toString(AllBinary.getKey(entry)), AllBinary.storageJson(this, AllBinary.getValue(entry)))
            end
            return fields
        end
        if AllBinary.isArray(getClass(value))
            local items = AllBinary.newJSONArray()
            let
                local index::Int32 = (0 % Int32)
                while index < AllBinary.getLength(Array, value)
                AllBinary.put(items, AllBinary.storageJson(this, AllBinary.get(Array, value, index)))
                    index += Int32(1)
                end
            end
            return items
        end
        if Base.isa(value, GDStructure)
            fields = AllBinary.newJSONObject()
            for field in jIterable(AllBinary.getDeclaredFields(getClass(value)))
                local key = AllBinary.getName(field)
                if !AllBinary.isPublic(Modifier, AllBinary.getModifiers(field)) || AllBinary.isStatic(Modifier, AllBinary.getModifiers(field)) || AllBinary.isSynthetic(field) || (jEndsWith(key, "Index") && AllBinary.has(this.variables, value, jSubstring(key, (0 % Int32), jLength(key) - (5 % Int32))))
                    continue
                end
                if !jEndsWith(key, "JSONObject") && !jEndsWith(key, "JSONArray")
                    AllBinary.put(fields, key, AllBinary.storageJson(this, AllBinary.get(field, value)))
                end
            end
            for member in jIterable(AllBinary.structureKeys(this.variables, value, jNewArray(Any, (0 % Int32), nothing)))
                if !AllBinary.has(fields, member)
                    AllBinary.put(fields, member, AllBinary.storageJson(this, AllBinary.get(this.variables, value, member)))
                end
            end
            return fields
        end
        return value
end


function readNumber(this::GDInstruction, record::jOverloadType(:JSONObject), path)
        local current = record
        local key = path
        while !AllBinary.has(current, key)
            local slash::Int32 = jIndexOf(key, UInt16('/'))
            if slash < (0 % Int32)
                return false
            end
            local segment = jSubstring(key, (0 % Int32), slash)
            if !AllBinary.has(current, segment) || !(Base.isa(AllBinary.get(current, segment), JSONObject))
                return false
            end
            current = AllBinary.getJSONObject(current, segment)
            key = jSubstring(key, slash + (1 % Int32))
        end
        if Base.isa(AllBinary.get(current, key), JSONObject)
            current = AllBinary.getJSONObject(current, key)
            key = "value"
            if !AllBinary.has(current, key)
                return false
            end
        end
        local value = AllBinary.get(current, key)
        if ("ReadStringFromStorage" == this.type__pGDInstruction) || ("LireFichierTxt" == this.type__pGDInstruction)
            AllBinary.set(this.variables, AllBinary.owner(this, AllBinary.p(this, (3 % Int32))), AllBinary.p(this, (3 % Int32)), AllBinary.toString(value))
            return true
        end
        if !(Base.isa(value, Number)) && !(Base.isa(value, String))
            return false
        end
        local number::Float64 = 0.0
        try
            number = Base.parse(Float64, AllBinary.toString(value))
        catch jError
            local jE = jCaught(jError)
            if jCatches(jE, :NumberFormatException)
            return false
            else
                rethrow()
            end
        end
        if AllBinary.isNaN(Double, number) || AllBinary.isInfinite(Double, number)
            return false
        end
        AllBinary.set(this.variables, this.scene, AllBinary.p(this, (3 % Int32)), number)
        return true
end


function copyValue(::Type{GDInstruction}, source)
        initializeJavaClass(GDInstruction)
        if jIsCollection(source, :Map)
            local result = AllBinary.newHashMap()
            local values = (source)
            for key in jIterable(AllBinary.keySet(values))
                AllBinary.put(result, AllBinary.toString(key), AllBinary.copyValue(GDInstruction, AllBinary.get(values, key)))
            end
            return result
        end
        if jIsCollection(source, :ArrayList)
            local copy = AllBinary.newArrayList()
            for child in jIterable((source))
                AllBinary.add(copy, AllBinary.copyValue(GDInstruction, child))
            end
            return copy
        end
        if AllBinary.isArray(getClass(source))
            local length::Int32 = AllBinary.getLength(Array, source)
            local component = AllBinary.getComponentType(getClass(source))
            copy = AllBinary.newInstance(Array, component, length)
            if AllBinary.isPrimitive(component)
                jArraycopy(source, (0 % Int32), copy, (0 % Int32), length)
            else
                let
                    local i::Int32 = (0 % Int32)
                    while i < length
                    child = AllBinary.get(Array, source, i)
                    if child !== nothing
                        AllBinary.set(Array, copy, i, AllBinary.copyValue(GDInstruction, child))
                    end
                        i += Int32(1)
                    end
                end
            end
            return copy
        end
        return source
end


function copyToArgument(this::GDInstruction, argument, source)
        local target = AllBinary.get(this.arguments, AllBinary.unquote(GDInstructionOperands, argument))
        if target === nothing
            return false
        end
        local owner = ((this.type__pGDInstruction == "CopyVariableToArgument") ? this.scene : AllBinary.owner(this, source))
        if !AllBinary.has(this.variables, owner, source)
            return false
        end
        local copy = AllBinary.copyValue(GDInstruction, AllBinary.get(this.variables, owner, source))
        if Base.isa(target, String)
            local path = (target)
            AllBinary.set(this.variables, AllBinary.owner(this, path), path, copy)
            return true
        end
        if jIsCollection(target, :Map) && jIsCollection(copy, :Map)
            local destination = (target)
            AllBinary.clear(destination)
            AllBinary.putAll(destination, (copy))
            return true
        end
        if jIsCollection(target, :ArrayList) && jIsCollection(copy, :ArrayList)
            destination = (target)
            AllBinary.clear(destination)
            AllBinary.addAll(destination, (copy))
            return true
        end
        if getClass(target) == getClass(copy) && AllBinary.isArray(getClass(target)) && AllBinary.getLength(Array, target) == AllBinary.getLength(Array, copy)
            jArraycopy(copy, (0 % Int32), target, (0 % Int32), AllBinary.getLength(Array, copy))
            return true
        end
        return false
end


function adjusted(this::GDInstruction, original)
        original = jAs(Float64, original)
        return AllBinary.adjusted(this, original, (2 % Int32))
end


function adjusted(this::GDInstruction, original, operator)
        original = jAs(Float64, original)
        operator = jAs(Int32, operator)
        local delta::Float64 = AllBinary.n(this, operator + (1 % Int32))
        let selector = AllBinary.p(this, operator)
            if selector == "+"
                return original + delta
            elseif selector == "-"
                return original - delta
            elseif selector == "*"
                return original * delta
            elseif selector == "/"
                return (delta == 0.0 ? original : jDivide(original, delta))
            elseif selector == "="
                return delta
            else
                throw(jNewException("IllegalArgumentException", jstr("Audio operator ") * jstr(AllBinary.p(this, operator))))
            end
        end
end


function adjustAudioChannel(this::GDInstruction)
        local index::Int32 = (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32)
        local channel = AllBinary.get(((("ModPlayingOffsetSoundChannel" == this.type__pGDInstruction) || ("SetSoundChannelPitch" == this.type__pGDInstruction) || ("SetSoundChannelVolume" == this.type__pGDInstruction) ? this.game.soundChannels : this.game.musicChannels)), index)
        if channel === nothing
            return false
        end
        if ("ModPitchMusicChannel" == this.type__pGDInstruction) || ("SetSoundChannelPitch" == this.type__pGDInstruction)
            AllBinary.applyPitch(GDGlobals, channel.player, AllBinary.adjusted(this, AllBinary.pitch(GDGlobals, channel)))
        elseif jStartsWith(this.type__pGDInstruction, "ModPlayingOffset")
            local position::Float64 = AllBinary.adjusted(this, jDivide(AllBinary.getMediaTime(channel.player), 1000000.0))
            AllBinary.setMediaTime(channel.player, jNarrow(Int64, (jMul(Base.max((0 % Int32), position), (1000000 % Int32)))))
        else
            local music = channel
            local volume::Float64 = Base.max((0 % Int32), Base.min((100 % Int32), AllBinary.adjusted(this, jAdd(music.volume, music.volumeFraction))))
            local rounded::Int32 = jNarrow(Int32, jMath_round(volume))
            if rounded != music.volume
                AllBinary.setVolume(music, rounded)
            end
            music.volume = rounded
            music.volumeFraction = volume - Float64(rounded)
        end
        return true
end


function flag(this::GDInstruction, current)
        return (("Toggle" == AllBinary.p(this, (1 % Int32))) ? !current : (AllBinary.p(this, (1 % Int32)) == "true"))
end


function toggle(this::GDInstruction, owner, path)
        AllBinary.set(this.variables, owner, path, !AllBinary.equals(true, AllBinary.get(this.variables, owner, path)))
        nothing
end


function matches(this::GDInstruction, left, op)
        left = jAs(Float64, left)
        op = jAs(Int32, op)
        return AllBinary.compare(GDInstructionOperands, left, AllBinary.p(this, op), AllBinary.n(this, op + (1 % Int32)))
end


function readStructure(this::GDInstruction, destination, source::jOverloadType(:JSONObject))
        for key in jIterable(AllBinary.keysAsArray(source))
            local child = AllBinary.toString(key)
            local value = AllBinary.get(source, child)
            if Base.isa(value, JSONObject) && AllBinary.has(this.variables, destination, child)
                local nested = AllBinary.get(this.variables, destination, child)
                if !(Base.isa(nested, String)) && !(Base.isa(nested, Number)) && !(Base.isa(nested, Bool))
                    AllBinary.readStructure(this, nested, (value))
                    continue
                end
            end
            AllBinary.set(this.variables, destination, child, AllBinary.jsonValue(this, value))
        end
        nothing
end


function jsonValue(this::GDInstruction, item)
        if item === staticGet_NULL(JSONObject)
            return ""
        end
        if Base.isa(item, JSONObject)
            local structure = AllBinary.newHashMap()
            AllBinary.readStructure(this, structure, (item))
            return structure
        end
        if Base.isa(item, JSONArray)
            local array = (item)
            local values = jNewArray(Any, AllBinary.length(array), nothing)
            let
                local i::Int32 = (0 % Int32)
                while i < AllBinary.length(array)
                values[i + 1] = AllBinary.jsonValue(this, AllBinary.get(array, i))
                    i += Int32(1)
                end
            end
            return values
        end
        return item
end


function followGroup(this::GDInstruction)
        AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
        if AllBinary.isEmpty(this.selection)
            return false
        end
        local layerName = AllBinary.get(this.selection, (0 % Int32)).gdObject.gdLayerName
        local left::Float64 = staticGet_POSITIVE_INFINITY(Double)
        local top::Float64 = staticGet_POSITIVE_INFINITY(Double)
        local right::Float64 = staticGet_NEGATIVE_INFINITY(Double)
        local bottom::Float64 = staticGet_NEGATIVE_INFINITY(Double)
        for layer in jIterable(this.selection)
            if AllBinary.isDestroyed(layer)
                continue
            end
            local anyType = layer.gdObject
            left = Base.min(left, AllBinary.property(GDInstructionOperands, anyType, "BoundingBoxLeft"))
            top = Base.min(top, AllBinary.property(GDInstructionOperands, anyType, "BoundingBoxTop"))
            right = Base.max(right, AllBinary.property(GDInstructionOperands, anyType, "BoundingBoxRight"))
            bottom = Base.max(bottom, AllBinary.property(GDInstructionOperands, anyType, "BoundingBoxBottom"))
        end
        if !AllBinary.isFinite(Double, left)
            return false
        end
        local width::Float64 = right - left + 2.0 * AllBinary.n(this, (2 % Int32))
        local height::Float64 = bottom - top + 2.0 * AllBinary.n(this, (3 % Int32))
        local wrapper::Bool = (this.type__pGDInstruction == "FollowObjectsWithCamera::FollowObjectsWithCamera")
        local maximum::Float64 = AllBinary.n(this, (wrapper ? (5 % Int32) : (4 % Int32)))
        local speed::Float64 = AllBinary.n(this, (wrapper ? (8 % Int32) : (5 % Int32)))
        local ratio::Float64 = (speed > 0.0 ? speed : 0.05)
        local screenWidth::Int32 = AllBinary.SceneWindowWidth(this.util)
        local screenHeight::Int32 = AllBinary.SceneWindowHeight(this.util)
        local targetZoom::Float64 = Base.min((maximum == 0.0 ? 1.0 : maximum), Base.min(jDivide(screenWidth, Base.max((1 % Int32), width)), jDivide(screenHeight, Base.max((1 % Int32), height))))
        AllBinary.set(this.variables, this.scene, "__FollowObjects.CameraWidth", width)
        AllBinary.set(this.variables, this.scene, "__FollowObjects.CameraHeight", height)
        AllBinary.set(this.variables, this.scene, "__FollowObjects.CameraZoom", targetZoom)
        AllBinary.easeView(this.state, layerName, jDivide((left + right - Float64(screenWidth)), 2.0), jDivide((top + bottom - Float64(screenHeight)), 2.0), targetZoom, ratio)
        return true
end


function copyView(this::GDInstruction)
        local source = AllBinary.s(this, (1 % Int32))
        local destination = AllBinary.s(this, (3 % Int32))
        local left::Int32 = (AllBinary.copySetting(this, (5 % Int32)) ? AllBinary.cameraLeft(this.state, source) : AllBinary.cameraLeft(this.state, destination))
        local top::Int32 = (AllBinary.copySetting(this, (6 % Int32)) ? AllBinary.cameraTop(this.state, source) : AllBinary.cameraTop(this.state, destination))
        AllBinary.centerWorldView(this.state, destination, left, top)
        if AllBinary.copySetting(this, (7 % Int32))
            AllBinary.setCameraZoom(this.state, destination, AllBinary.cameraZoom(this.state, source))
        end
        if AllBinary.copySetting(this, (8 % Int32))
            AllBinary.put(this.state.cameraAngles, destination, AllBinary.getOrDefault(this.state.cameraAngles, source, 0.0))
        end
        return true
end


function copySetting(this::GDInstruction, index)
        index = jAs(Int32, index)
        local flag = AllBinary.p(this, index)
        return Base.isempty(flag) || jEqualsIgnoreCase("yes", flag) || jEqualsIgnoreCase("true", flag) || jEqualsIgnoreCase("oui", flag)
end


function travel(this::GDInstruction, index, picked)
        AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
        if AllBinary.isEmpty(this.selection)
            return false
        end
        let
            this.selected = (0 % Int32)
            while this.selected < AllBinary.size(this.selection)
            local actor = AllBinary.get(this.selection, this.selected)
            if index >= (0 % Int32) && index != this.selected
                @goto jNext22
            end
            if jArrayLength(picked) > (0 % Int32) && actor !== AllBinary.sourceLayerForTravel(this, picked)
                @goto jNext22
            end
            if AllBinary.speed(this.state.paths, actor) > (0 % Int32) || AllBinary.found(this.state.paths, actor)
                @goto jNext22
            end
            local minimum::Int32 = jNarrow(Int32, Base.abs(AllBinary.n(this, (3 % Int32))))
            local maximum::Int32 = jNarrow(Int32, Base.abs(AllBinary.n(this, (4 % Int32))))
            local distance::Int32 = AllBinary.RandomInRange(this.util, (minimum == (0 % Int32) ? (100 % Int32) : minimum), (maximum == (0 % Int32) ? (200 % Int32) : maximum))
            local spread::Int32 = (jToInt32((180.0 * (1.0 - AllBinary.n(this, (6 % Int32))))) % Int32)
            local direction::Float64 = jMath_toRadians(jAdd(AllBinary.n(this, (5 % Int32)), AllBinary.RandomInRange(this.util, -spread, spread)))
            AllBinary.destination(this.state.paths, actor, jAdd(AllBinary.getXP(actor), jNarrow(Int32, jMath_round(Float64(distance) * jMath_cos(direction)))), jAdd(AllBinary.getYP(actor), jNarrow(Int32, jMath_round(Float64(distance) * jMath_sin(direction)))))
                @label jNext22
                this.selected += true
            end
        end
        return true
end


function sourceLayerForTravel(this::GDInstruction, picked)
        for layer in jIterable(picked)
            if layer !== nothing && AllBinary.contains(this.selection, layer)
                return layer
            end
        end
        return AllBinary.get(this.selection, this.selected)
end


function withSceneCondition(this::GDInstruction, node::jOverloadType(:GDNode), count)
        AllBinary.put(this.behaviorExpressions_pGDInstruction, this.type__pGDInstruction, node)
        this.sceneConditionArguments_pGDInstruction = count
        return this
end


function evaluateSceneCondition(this::GDInstruction, index, picked)
        local node = AllBinary.get(this.behaviorExpressions_pGDInstruction, this.type__pGDInstruction)
        if this.sceneConditionArguments_pGDInstruction == (0 % Int32)
            AllBinary.processExtensionParams(node, jNewArray(Any, (1 % Int32), nothing), jNewArray(Int32, (1 % Int32), Int32(0)), jNewArray(Int64, (1 % Int32), Int64(0)), jNewArray(Float32, (1 % Int32), 0.0f0))
            return this.inverted_pGDInstruction != AllBinary.equals(true, AllBinary.getReturnValue(node))
        end
        AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(this.selection)
            local layer = AllBinary.get(this.selection, i)
            if index >= (0 % Int32) && index != i
                @goto jNext24
            end
            if jArrayLength(picked) > (0 % Int32) && AllBinary.sourceLayer(this, this.selection) != layer
                @goto jNext24
            end
            AllBinary.processExtensionParams(node, Any["", layer], jNewArray(Int32, (2 % Int32), Int32(0)), jNewArray(Int64, (2 % Int32), Int64(0)), jNewArray(Float32, (2 % Int32), 0.0f0))
            if AllBinary.equals(true, AllBinary.getReturnValue(node))
                return !this.inverted_pGDInstruction
            end
                @label jNext24
                i += Int32(1)
            end
        end
        return this.inverted_pGDInstruction
end


function withSettingsClient(this::GDInstruction, client::jOverloadType(:AbeClientInformationInterface))
        AllBinary.bind(this.state.dialogs, client)
        return this
end


function withFloatingLabel(this::GDInstruction, distance, seconds)
        distance = jAs(Float64, distance)
        seconds = jAs(Float64, seconds)
        this.noticeDistance_pGDInstruction = distance
        this.noticeSeconds_pGDInstruction = seconds
        return this
end


function afterDirectoryCreation(this::GDInstruction, result)
        this.directoryResult_pGDInstruction = result
        return this
end


function transition(this::GDInstruction, start)
        AllBinary.collect(this, AllBinary.p(this, (0 % Int32)), this.selection)
        local matched::Bool = false
        for layer in jIterable(this.selection)
            if AllBinary.isDestroyed(layer)
                continue
            end
            if !start
                matched |= jArrayLength(layer.transition) != (0 % Int32) && AllBinary.ended(layer.transition[(0 % Int32) + 1])
            elseif jArrayLength(layer.transition) == (0 % Int32) || AllBinary.ended(layer.transition[(0 % Int32) + 1])
                local color = AllBinary.s(this, (2 % Int32))
                layer.transition = Any[AllBinary.newGDFlashTransition(this.state, (Base.isempty(color) ? (0 % Int32) : AllBinary.rgb(GDRichText, color)), AllBinary.n(this, (3 % Int32)), AllBinary.s(this, (4 % Int32)), AllBinary.s(this, (5 % Int32)), (Base.isempty(AllBinary.p(this, (6 % Int32))) ? (255 % Int32) : (jToInt32(AllBinary.n(this, (6 % Int32))) % Int32)))]
                matched = true
            end
        end
        return this.inverted_pGDInstruction != matched
end


function dialogueBox(this::GDInstruction)
        AllBinary.collect(this, AllBinary.p(this, (0 % Int32)), this.selection)
        local operation = jSubstring(this.type__pGDInstruction, jAdd(jLastIndexOf(this.type__pGDInstruction, "::"), (2 % Int32)))
        local frame::Int64 = AllBinary.frameIndex(this.state)
        local matches::Bool = false
        for layer in jIterable(this.selection)
            local box = layer.dialogueBox
            if box === staticGet_EMPTY(GDDialogueBox)
                continue
            end
            AllBinary.input(box, this.state, layer)
            let selector = operation
                if selector == "IsOpen"
                    matches = jCompound((|), matches, AllBinary.isOpen(box))
                    continue
                elseif selector == "IsTyping"
                    matches = jCompound((|), matches, AllBinary.typing(box))
                    continue
                elseif selector == "IsWaitingForChoice"
                    matches = jCompound((|), matches, AllBinary.waiting(box))
                    continue
                elseif selector == "WasFinished"
                    matches = jCompound((|), matches, AllBinary.finished(box, frame))
                    continue
                elseif selector == "HasJustAdvanced"
                    matches = jCompound((|), matches, AllBinary.advanced(box, frame))
                    continue
                elseif selector == "WasTypedCharacter"
                    matches = jCompound((|), matches, AllBinary.typed(box, frame))
                    continue
                elseif selector == "WasChoicePicked"
                    matches = jCompound((|), matches, AllBinary.chose(box, frame))
                    continue
                elseif selector == "IsChoicePicked"
                    matches |= AllBinary.chose(box, frame) && AllBinary.equals(AllBinary.picked(box, frame), AllBinary.s(this, (1 % Int32)))
                    continue
                elseif selector == "Open"
                    AllBinary.open(box, this.state)
                    nothing
                elseif selector == "Close"
                    AllBinary.close(box, this.state)
                    nothing
                elseif selector == "Clear"
                    AllBinary.clear(box)
                    nothing
                elseif selector == "SkipTyping"
                    AllBinary.skip(box)
                    nothing
                elseif selector == "Advance"
                    AllBinary.advance(box, this.state)
                    nothing
                elseif selector == "AddLine" || selector == "ShowLine"
                    AllBinary.addLine(box, this.state, AllBinary.s(this, (1 % Int32)), AllBinary.s(this, (2 % Int32)), AllBinary.s(this, (3 % Int32)), (operation == "ShowLine"))
                    nothing
                elseif selector == "AddChoice"
                    AllBinary.addChoice(box, AllBinary.s(this, (1 % Int32)), AllBinary.s(this, (2 % Int32)))
                    nothing
                elseif selector == "SetTypingSpeed"
                    AllBinary.setSpeed(box, AllBinary.n(this, (1 % Int32)))
                    nothing
                elseif selector == "SetShouldPauseGame"
                    AllBinary.setPause(box, this.state, jEqualsIgnoreCase("yes", AllBinary.p(this, (1 % Int32))) || (AllBinary.p(this, (1 % Int32)) == "true"))
                    nothing
                elseif selector == "SetShouldShowPortrait"
                    AllBinary.setPortrait(box, jEqualsIgnoreCase("yes", AllBinary.p(this, (1 % Int32))) || (AllBinary.p(this, (1 % Int32)) == "true"))
                    nothing
                else
                    return false
                end
            end
            matches = true
        end
        return this.inverted_pGDInstruction != matches
end


function withGamepadTester(this::GDInstruction, controls, width, height, sceneWidth, sceneHeight)
        this.testerControls_pGDInstruction = controls
        this.testerWidth_pGDInstruction = width
        this.testerHeight_pGDInstruction = height
        this.testerSceneWidth_pGDInstruction = sceneWidth
        this.testerSceneHeight_pGDInstruction = sceneHeight
        return this
end


function weaponHud(this::GDInstruction)
        AllBinary.collect(this, AllBinary.p(this, (0 % Int32)), this.selection)
        local operation = jSubstring(this.type__pGDInstruction, jAdd(jLastIndexOf(this.type__pGDInstruction, "::"), (2 % Int32)))
        local matched::Bool = false
        for layer in jIterable(this.selection)
            local hud = layer.weaponHud
            if hud === staticGet_EMPTY(GDWeaponHud)
                continue
            end
            let selector = operation
                if selector == "WasWeaponChanged"
                    matched = jCompound((|), matched, AllBinary.changed(hud, this.state, layer))
                    continue
                elseif selector == "SetSlot"
                    AllBinary.setSlot(hud, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32), AllBinary.s(this, (3 % Int32)), (jToInt32(AllBinary.n(this, (5 % Int32))) % Int32), (jToInt32(AllBinary.n(this, (6 % Int32))) % Int32), (jToInt32(AllBinary.n(this, (7 % Int32))) % Int32), ("yes" == AllBinary.p(this, (8 % Int32))) || (AllBinary.p(this, (8 % Int32)) == "true"))
                    nothing
                elseif selector == "SelectSlot"
                    AllBinary.select(hud, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32), AllBinary.frameIndex(this.state))
                    nothing
                elseif selector == "SetAmmo"
                    AllBinary.ammo(hud, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32), (jToInt32(AllBinary.n(this, (2 % Int32))) % Int32), (jToInt32(AllBinary.n(this, (3 % Int32))) % Int32))
                    nothing
                elseif selector == "SetReloadTimeLeft"
                    AllBinary.reload(hud, AllBinary.n(this, (1 % Int32)), AllBinary.n(this, (2 % Int32)))
                    nothing
                elseif selector == "TriggerFireFlash" || selector == "TriggerEmptyFlash"
                    AllBinary.flash(hud, jCurrentTimeMillis(), (operation == "TriggerEmptyFlash"))
                    nothing
                else
                    return false
                end
            end
            matched = true
        end
        return this.inverted_pGDInstruction != matched
end


function upgradePicker(this::GDInstruction)
        AllBinary.collect(this, AllBinary.p(this, (0 % Int32)), this.selection)
        local operation = jSubstring(this.type__pGDInstruction, jAdd(jLastIndexOf(this.type__pGDInstruction, "::"), (2 % Int32)))
        local frame::Int64 = AllBinary.frameIndex(this.state)
        local matches::Bool = false
        for layer in jIterable(this.selection)
            local picker = layer.upgradePicker
            if picker === staticGet_EMPTY(GDUpgradePicker)
                continue
            end
            AllBinary.input(picker, this.state, layer)
            let selector = operation
                if selector == "IsOpen"
                    matches = jCompound((|), matches, AllBinary.isOpen(picker))
                    continue
                elseif selector == "WasCardPicked"
                    matches = jCompound((|), matches, AllBinary.wasPicked(picker, frame))
                    continue
                elseif selector == "IsCardPicked"
                    matches = jCompound((|), matches, AllBinary.picked(picker, frame, AllBinary.s(this, (1 % Int32))))
                    continue
                elseif selector == "WasRerolled"
                    matches = jCompound((|), matches, AllBinary.rerolled(picker, frame))
                    continue
                elseif selector == "Clear"
                    AllBinary.clear(picker)
                    nothing
                elseif selector == "AddCard"
                    AllBinary.add(picker, AllBinary.s(this, (1 % Int32)), AllBinary.s(this, (2 % Int32)), AllBinary.s(this, (3 % Int32)), AllBinary.s(this, (4 % Int32)), AllBinary.s(this, (5 % Int32)), AllBinary.s(this, (6 % Int32)), AllBinary.s(this, (7 % Int32)))
                    nothing
                elseif selector == "SetTitle"
                    picker.title = AllBinary.s(this, (1 % Int32))
                    nothing
                elseif selector == "SetSubtitle"
                    picker.subtitle = AllBinary.s(this, (1 % Int32))
                    nothing
                elseif selector == "SetRerollText"
                    picker.rerollText = AllBinary.s(this, (1 % Int32))
                    nothing
                elseif selector == "SetRerollCount"
                    picker.rerolls = Base.max((0 % Int32), (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32))
                    nothing
                elseif selector == "Open"
                    AllBinary.open(picker, this.state)
                    nothing
                elseif selector == "Close"
                    AllBinary.close(picker, this.state)
                    nothing
                else
                    return false
                end
            end
            matches = true
        end
        return this.inverted_pGDInstruction != matches
end


function inventory(this::GDInstruction)
        AllBinary.collect(this, AllBinary.p(this, (0 % Int32)), this.selection)
        local op = jSubstring(this.type__pGDInstruction, jAdd(jLastIndexOf(this.type__pGDInstruction, "::"), (2 % Int32)))
        local matched::Bool = false
        for layer in jIterable(this.selection)
            local shop = layer.shop
            if shop === staticGet_EMPTY(GDShopDialog)
                continue
            end
            AllBinary.input(shop, this.state, layer)
            let selector = op
                if selector == "IsOpen"
                    matched = jCompound((|), matched, AllBinary.isVisible(layer))
                    continue
                elseif selector == "IsItemBought"
                    matched |= !AllBinary.isEmpty(AllBinary.bought(shop))
                    continue
                elseif selector == "WasItemBought"
                    matched = jCompound((|), matched, AllBinary.equals(AllBinary.bought(shop), AllBinary.s(this, (1 % Int32))))
                    continue
                elseif selector == "IsPurchaseFailed"
                    matched |= !AllBinary.isEmpty(AllBinary.failure(shop))
                    continue
                elseif selector == "WasClosed"
                    matched = jCompound((|), matched, AllBinary.closed(shop, AllBinary.frameIndex(this.state)))
                    continue
                elseif selector == "IsItemLocked"
                    matched |= AllBinary.known(shop, AllBinary.s(this, (1 % Int32))) && AllBinary.item(shop, AllBinary.s(this, (1 % Int32))).locked
                    continue
                elseif selector == "Open"
                    AllBinary.open(shop, layer, AllBinary.frameIndex(this.state))
                    nothing
                elseif selector == "Amount"
                    matched |= AllBinary.matches(this, AllBinary.amount(shop), (1 % Int32))
                    continue
                elseif selector == "SetAmount"
                    AllBinary.amount(shop, (jToInt32(AllBinary.adjusted(this, AllBinary.amount(shop), (1 % Int32))) % Int32))
                    nothing
                elseif selector == "SetAmountInstantly"
                    AllBinary.amount(shop, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32))
                    nothing
                elseif selector == "SetMoney"
                    AllBinary.money(shop, AllBinary.s(this, (1 % Int32)), (jToInt32(AllBinary.n(this, (2 % Int32))) % Int32))
                    nothing
                elseif selector == "AddItem"
                    AllBinary.add(shop, AllBinary.s(this, (1 % Int32)), AllBinary.s(this, (2 % Int32)), AllBinary.s(this, (3 % Int32)), (jToInt32(AllBinary.n(this, (4 % Int32))) % Int32), AllBinary.s(this, (5 % Int32)), AllBinary.s(this, (6 % Int32)))
                    nothing
                elseif selector == "AddItemsFromVariable"
                    local source = AllBinary.p(this, (1 % Int32))
                    local values = AllBinary.get(this.variables, AllBinary.owner(this, source), source)
                    let
                        local i::Int32 = (0 % Int32)
                        while AllBinary.has(this.variables, values, jstr(i))
                        local row = AllBinary.get(this.variables, values, jstr(i))
                        AllBinary.add(shop, AllBinary.toString(AllBinary.get(this.variables, row, "Id")), AllBinary.toString(AllBinary.get(this.variables, row, "Title")), AllBinary.toString(AllBinary.get(this.variables, row, "Description")), jNarrow(Int32, AllBinary.numericVariable(this, row, "Price")), AllBinary.toString(AllBinary.get(this.variables, row, "Icon")), AllBinary.toString(AllBinary.get(this.variables, row, "Category")))
                            i += Int32(1)
                        end
                    end
                    nothing
                elseif selector == "SaveToVariable" || selector == "LoadFromVariable"
                    local path = jstr(AllBinary.p(this, (1 % Int32))) * jstr(".ShopInventory")
                    if ("SaveToVariable" == op)
                        AllBinary.set(this.variables, AllBinary.owner(this, path), path, AllBinary.save(shop))
                    elseif AllBinary.has(this.variables, AllBinary.owner(this, path), path)
                        AllBinary.load(shop, AllBinary.toString(AllBinary.get(this.variables, AllBinary.owner(this, path), path)))
                    end
                    nothing
                else
                    local id = AllBinary.s(this, (1 % Int32))
                    if !AllBinary.known(shop, id)
                        continue
                    end
                    local item = AllBinary.item(shop, id)
                    let selector = op
                        if selector == "SetItemMaxLevel"
                            item.max = Base.max((0 % Int32), (jToInt32(AllBinary.n(this, (2 % Int32))) % Int32))
                            nothing
                        elseif selector == "SetItemLevel"
                            item.level = Base.max((0 % Int32), (jToInt32(AllBinary.n(this, (2 % Int32))) % Int32))
                            nothing
                        elseif selector == "SetItemPriceMultiplier"
                            item.multiplier = Base.max((0 % Int32), AllBinary.n(this, (2 % Int32)))
                            nothing
                        elseif selector == "SetItemCurrency"
                            item.currency = AllBinary.s(this, (2 % Int32))
                            nothing
                        elseif selector == "SetItemCanBeEquipped"
                            item.equip = ("yes" == AllBinary.p(this, (2 % Int32))) || (AllBinary.p(this, (2 % Int32)) == "true")
                            nothing
                        elseif selector == "EquipItem"
                            AllBinary.equip(shop, item)
                            nothing
                        elseif selector == "LockItem"
                            item.locked = ("yes" == AllBinary.p(this, (2 % Int32))) || (AllBinary.p(this, (2 % Int32)) == "true")
                            item.lockReason = AllBinary.s(this, (3 % Int32))
                            nothing
                        else
                            return false
                        end
                    end
                    nothing
                end
            end
            matched = true
        end
        return this.inverted_pGDInstruction != matched
end


function dialog(this::GDInstruction)
        if (this.type__pGDInstruction == "SettingsDialog::IsToggleOn")
            return this.inverted_pGDInstruction != (AllBinary.number(this.state.dialogs, AllBinary.s(this, (1 % Int32))) >= 0.5)
        end
        if (this.type__pGDInstruction == "SettingsDialog::ChoiceValue")
            return this.inverted_pGDInstruction != AllBinary.compare(GDInstructionOperands, AllBinary.compareTo(AllBinary.label(this.state.dialogs, AllBinary.s(this, (3 % Int32))), AllBinary.s(this, (2 % Int32))), AllBinary.p(this, (1 % Int32)), (0 % Int32))
        end
        AllBinary.collect(this, AllBinary.p(this, (0 % Int32)), this.selection)
        local operation = jSubstring(this.type__pGDInstruction, jAdd(jLastIndexOf(this.type__pGDInstruction, "::"), (2 % Int32)))
        local matched::Bool = false
        for layer in jIterable(this.selection)
            local dialog = layer.dialog
            if dialog === staticGet_EMPTY(GDSettingsDialog)
                continue
            end
            AllBinary.input(dialog, this.state, layer)
            let selector = operation
                if selector == "AddSlider"
                    AllBinary.slider(dialog, this.state, AllBinary.s(this, (1 % Int32)), AllBinary.s(this, (2 % Int32)), AllBinary.n(this, (3 % Int32)), AllBinary.n(this, (4 % Int32)), AllBinary.n(this, (5 % Int32)), AllBinary.n(this, (6 % Int32)), AllBinary.s(this, (7 % Int32)), AllBinary.s(this, (8 % Int32)))
                    nothing
                elseif selector == "AddChoice"
                    AllBinary.choice(dialog, this.state, AllBinary.s(this, (1 % Int32)), AllBinary.s(this, (2 % Int32)), AllBinary.s(this, (3 % Int32)), (jToInt32(AllBinary.n(this, (4 % Int32))) % Int32), AllBinary.s(this, (5 % Int32)))
                    nothing
                elseif selector == "AddToggle"
                    AllBinary.toggle(dialog, this.state, AllBinary.s(this, (1 % Int32)), AllBinary.s(this, (2 % Int32)), jEqualsIgnoreCase("yes", AllBinary.p(this, (3 % Int32))) || (AllBinary.p(this, (3 % Int32)) == "true"), AllBinary.s(this, (4 % Int32)))
                    nothing
                elseif selector == "SetDescription"
                    AllBinary.describe(dialog, AllBinary.s(this, (1 % Int32)), AllBinary.s(this, (2 % Int32)))
                    nothing
                elseif selector == "Open"
                    AllBinary.open(dialog, this.state, layer)
                    nothing
                elseif selector == "IsOpen"
                    matched = jCompound((|), matched, AllBinary.isVisible(layer))
                    continue
                elseif selector == "WasClosed"
                    matched = jCompound((|), matched, AllBinary.wasClosed(dialog, AllBinary.frameIndex(this.state)))
                    continue
                elseif selector == "WasAnySettingChanged"
                    matched = jCompound((|), matched, AllBinary.changed(dialog, AllBinary.frameIndex(this.state)))
                    continue
                elseif selector == "IsSelectionMoved"
                    matched = jCompound((|), matched, AllBinary.moved(dialog, AllBinary.frameIndex(this.state)))
                    continue
                elseif selector == "IsButtonClicked"
                    matched = jCompound((|), matched, AllBinary.clicked(dialog, AllBinary.s(this, (1 % Int32))))
                    continue
                else
                    return false
                end
            end
            matched = true
        end
        return this.inverted_pGDInstruction != matched
end


function withAbsorptionSlots(this::GDInstruction, source, target)
        this.absorptionSource_pGDInstruction = source
        this.absorptionTarget_pGDInstruction = target
        return this
end


function execute(this::GDInstruction, index, picked)
        index = jAs(Int32, index)
        this.context = picked
        AllBinary.clear(this.selection)
        this.selected = (0 % Int32)
        if !Base.isempty(this.directoryResult_pGDInstruction) && !AllBinary.equals(staticGet_OK(GDDirectories), AllBinary.get(this.variables, this.scene, this.directoryResult_pGDInstruction))
            return false
        end
        if (this.type__pGDInstruction == "Absorbus::PlaceImage") || (this.type__pGDInstruction == "Absorbus::RemoveWithImage") || (this.type__pGDInstruction == "Absorbus::Absorb") || (this.type__pGDInstruction == "Absorbus::AreGoingNearer")
            return this.inverted_pGDInstruction != AllBinary.execute(GDAbsorbus, this, this.type__pGDInstruction, picked, this.absorptionSource_pGDInstruction, this.absorptionTarget_pGDInstruction)
        end
        if jStartsWith(this.type__pGDInstruction, "JointConnector::")
            return AllBinary.execute(GDJointConnector, this, this.type__pGDInstruction, picked, index)
        end
        if (this.type__pGDInstruction == "DungeonGenerator::GenerateDungeonRooms") || (this.type__pGDInstruction == "DungeonGenerator::GenerateDungeonCave")
            return AllBinary.generate(GDDungeonGenerator, this, jEndsWith(this.type__pGDInstruction, "Cave"), this.namedObjects_pGDInstruction, this.dungeonImages_pGDInstruction)
        end
        if (this.type__pGDInstruction == "DungeonGenerator::IsRoomEntrance")
            AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
            return this.inverted_pGDInstruction != (!AllBinary.isEmpty(this.selection) && AllBinary.numericVariable(this, AllBinary.sourceLayer(this, this.selection).gdObject, "__DungeonGenerator.IsRoomEntrance") != (0 % Int32))
        end
        if jStartsWith(this.type__pGDInstruction, "DialogueTree::")
            return this.inverted_pGDInstruction != AllBinary.execute(this.state.dialogue, this, jSubstring(this.type__pGDInstruction, jLength("DialogueTree::")), AllBinary.frameIndex(this.state))
        end
        if jStartsWith(this.type__pGDInstruction, "BoidsMovement::BoidsMovement::")
            local operation = jSubstring(this.type__pGDInstruction, jAdd(jLastIndexOf(this.type__pGDInstruction, "::"), (2 % Int32)))
            if ("MoveToObject" == operation)
                AllBinary.collect(this, AllBinary.p(this, (2 % Int32)), this.selection)
                if AllBinary.isEmpty(this.selection)
                    return false
                end
                local target = AllBinary.get(this.selection, (0 % Int32))
                AllBinary.collect(this, AllBinary.p(this, (0 % Int32)), this.selection)
                weight = AllBinary.n(this, (3 % Int32))
                for bird in jIterable(this.selection)
                    AllBinary.seek(this.state.flock, bird, target, weight)
                end
            elseif ("MoveToPosition" == operation)
                local x = AllBinary.n(this, (2 % Int32))
                local y = AllBinary.n(this, (3 % Int32))
                weight = AllBinary.n(this, (4 % Int32))
                AllBinary.collect(this, AllBinary.p(this, (0 % Int32)), this.selection)
                for bird in jIterable(this.selection)
                    AllBinary.seek(this.state.flock, bird, x, y, weight)
                end
            elseif ("AvoidObject" == operation)
                local radius::Float64 = AllBinary.n(this, (3 % Int32))
                local weight::Float64 = AllBinary.n(this, (4 % Int32))
                local obstacles = AllBinary.newArrayList()
                AllBinary.collect(this, AllBinary.p(this, (2 % Int32)), obstacles)
                AllBinary.collect(this, AllBinary.p(this, (0 % Int32)), this.selection)
                for bird in jIterable(this.selection)
                    for obstacle in jIterable(obstacles)
                        if bird !== obstacle
                            AllBinary.avoid(this.state.flock, bird, AllBinary.CenterX(obstacle.gdObject), AllBinary.CenterY(obstacle.gdObject), radius, weight)
                        end
                    end
                end
            elseif jStartsWith(operation, "Set")
                AllBinary.collect(this, AllBinary.p(this, (0 % Int32)), this.selection)
                local key = jSubstring(operation, (3 % Int32))
                local value = AllBinary.n(this, (2 % Int32))
                for bird in jIterable(this.selection)
                    AllBinary.set(this.state.flock, bird, key, value)
                end
            end
            return true
        end
        if (this.type__pGDInstruction == "GameOverDialog::GameOverDialog::SetScore") || (this.type__pGDInstruction == "GameOverDialog::GameOverDialog::IsRetryClicked")
            AllBinary.collect(this, AllBinary.p(this, (0 % Int32)), this.selection)
            local accepted::Bool = false
            for dialogLayer in jIterable(this.selection)
                local gameOver = dialogLayer.gameOverDialog
                if gameOver === staticGet_EMPTY(GDGameOverDialog)
                    continue
                end
                if jEndsWith(this.type__pGDInstruction, "::SetScore")
                    AllBinary.setScore(gameOver, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32))
                    accepted = true
                else
                    accepted = jCompound((|), accepted, AllBinary.retryClicked(gameOver, this.state, dialogLayer))
                end
            end
            return this.inverted_pGDInstruction != accepted
        end
        if this.state.quests.enabled && (jStartsWith(this.type__pGDInstruction, "InventoryUI::") || jStartsWith(this.type__pGDInstruction, "Objectives::") || jStartsWith(this.type__pGDInstruction, "ObjectiveMarker::") || jStartsWith(this.type__pGDInstruction, "PauseMenu::PauseDialog::") || (this.type__pGDInstruction == "Inventories::SetItemCount") || (this.type__pGDInstruction == "Inventories::SetIsItemEquipped") || (this.type__pGDInstruction == "Inventories::RemoveItem"))
            return this.inverted_pGDInstruction != AllBinary.process(this.state.quests, this, this.type__pGDInstruction)
        end
        if jStartsWith(this.type__pGDInstruction, "CharacterSelector::CharacterSelector::")
            AllBinary.collect(this, AllBinary.p(this, (0 % Int32)), this.selection)
            operation = jSubstring(this.type__pGDInstruction, jAdd(jLastIndexOf(this.type__pGDInstruction, "::"), (2 % Int32)))
            local matched::Bool = false
            for layer in jIterable(this.selection)
                if layer.characterSelector != staticGet_EMPTY(GDCharacterSelector)
                    matched = jCompound((|), matched, AllBinary.process(layer.characterSelector, this, layer, operation))
                end
            end
            return this.inverted_pGDInstruction != matched
        end
        if jStartsWith(this.type__pGDInstruction, "WeaponHUD::WeaponHUD::")
            return AllBinary.weaponHud(this)
        end
        if jStartsWith(this.type__pGDInstruction, "UpgradePicker::UpgradePicker::")
            return AllBinary.upgradePicker(this)
        end
        if jStartsWith(this.type__pGDInstruction, "DialogueBox::DialogueBox::")
            return AllBinary.dialogueBox(this)
        end
        if (this.type__pGDInstruction == "FlashTransitionPainter::FlashTransitionPainter::PaintEffect")
            return AllBinary.transition(this, true)
        end
        if (this.type__pGDInstruction == "FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd")
            return AllBinary.transition(this, false)
        end
        if jStartsWith(this.type__pGDInstruction, "Shop::ShopDialog::") || jStartsWith(this.type__pGDInstruction, "Shop::CurrencyCounter::")
            return AllBinary.inventory(this)
        end
        if (this.type__pGDInstruction == "FloatingText::FloatingText::SetText")
            AllBinary.collect(this, AllBinary.p(this, (0 % Int32)), this.selection)
            if AllBinary.isEmpty(this.selection)
                return false
            end
            local label = AllBinary.get(this.selection, AllBinary.size(this.selection) - (1 % Int32))
            label.floatingLabel = AllBinary.s(this, (2 % Int32))
            AllBinary.start(this.state.tweens, label, "Notice", false, jSub(AllBinary.getYP(label), this.noticeDistance_pGDInstruction), "easeOutQuad", AllBinary.sceneTime(this.state), jToInt64((1000.0 * this.noticeSeconds_pGDInstruction)), true)
            return true
        end
        if jStartsWith(this.type__pGDInstruction, "SettingsDialog::") || jStartsWith(this.type__pGDInstruction, "PauseMenu::PauseDialog::")
            return AllBinary.dialog(this)
        end
        if jStartsWith(this.type__pGDInstruction, "TitleMenu::TitleMenu::")
            local name = AllBinary.p(this, (0 % Int32))
            AllBinary.collect(this, name, this.selection)
            local check::Bool = jEndsWith(this.type__pGDInstruction, "::WasAnyButtonClicked")
            local clicked::Bool = false
            for layer in jIterable(this.selection)
                local menu = layer.titleMenu
                if menu === staticGet_EMPTY(GDTitleMenu)
                    continue
                end
                if check && AllBinary.input(menu, this.state, layer)
                    AllBinary.put(this.state.titleClicks, name, AllBinary.clicked(menu))
                    clicked = true
                elseif jEndsWith(this.type__pGDInstruction, "::SetButtonEnabled")
                    AllBinary.enable(menu, AllBinary.s(this, (1 % Int32)), jEqualsIgnoreCase("yes", AllBinary.p(this, (2 % Int32))) || jEqualsIgnoreCase("true", AllBinary.p(this, (2 % Int32))))
                elseif jEndsWith(this.type__pGDInstruction, "::ShowMenu") || jEndsWith(this.type__pGDInstruction, "::HideMenu")
                    AllBinary.show(menu, layer, jEndsWith(this.type__pGDInstruction, "::ShowMenu"))
                end
            end
            if check && !clicked
                AllBinary.remove(this.state.titleClicks, name)
            end
            return !check || this.inverted_pGDInstruction != clicked
        end
        if jArrayLength(this.choiceBounds_pGDInstruction) > (0 % Int32)
            AllBinary.collect(this, this.choiceName_pGDInstruction, this.selection)
            for choice in jIterable(this.selection)
                if AllBinary.choiceClicked(this.state, choice, this.choiceBounds_pGDInstruction)
                    return !this.inverted_pGDInstruction
                end
            end
            return this.inverted_pGDInstruction
        end
        if ("RTSUnitSelection::IsSelected" == this.type__pGDInstruction) || ("RTSUnitSelection::IsPreSelected" == this.type__pGDInstruction)
            AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
            local pending::Bool = jEndsWith(this.type__pGDInstruction, "::IsPreSelected")
            for unit in jIterable(picked)
                if unit !== nothing && AllBinary.contains(this.selection, unit)
                    return this.inverted_pGDInstruction != AllBinary.contains(this.state.unitSelection, unit, pending)
                end
            end
            let
                local i::Int32 = (0 % Int32)
                while i < AllBinary.size(this.selection)
                local candidate = AllBinary.get(this.selection, i)
                if index >= (0 % Int32) && i != index
                    @goto jNext48
                end
                if this.inverted_pGDInstruction != AllBinary.contains(this.state.unitSelection, candidate, pending)
                    return true
                end
                    @label jNext48
                    i += Int32(1)
                end
            end
            return false
        end
        if (this.type__pGDInstruction == "TileMapTools::TileIdAtObject")
            return AllBinary.gridCell(this)
        end
        if this.sceneConditionArguments_pGDInstruction >= (0 % Int32)
            return AllBinary.evaluateSceneCondition(this, index, picked)
        end
        name = AllBinary.p(this, (0 % Int32))
        let selector = this.type__pGDInstruction
            if selector == "ObjectSlicer::SliceObjectIntoPieces"
                return AllBinary.sliceObjects(this, picked)
            elseif selector == "CreateByName"
                begin
                    local requested = AllBinary.s(this, (2 % Int32))
                    if !AllBinary.containsKey(this.namedObjects_pGDInstruction, requested)
                        return false
                    end
                    local created = AllBinary.create(AllBinary.get(this.namedObjects_pGDInstruction, requested), this.state, (jToInt32(AllBinary.n(this, (3 % Int32))) % Int32), (jToInt32(AllBinary.n(this, (4 % Int32))) % Int32), AllBinary.s(this, (5 % Int32)))
                    AllBinary.pick(this, picked, created)
                    return true
                end
            elseif selector == "TileMapTools::SnapOnTile" || selector == "TileMapTools::SetTileIdAtObject" || selector == "TileMapTools::RemoveTileAtObject"
                return AllBinary.gridCell(this)
            elseif selector == "RTSUnitSelection::RTSUnitSelection"
                begin
                    if jArrayLength(this.selectionBoxes_pGDInstruction) == (0 % Int32)
                        return false
                    end
                    local boxes = this.selectionBoxes_pGDInstruction[(0 % Int32) + 1]
                    if AllBinary.size(boxes.instances) == (0 % Int32)
                        AllBinary.create(boxes, this.state, (0 % Int32), (0 % Int32), AllBinary.s(this, (3 % Int32)))
                    end
                    local painter = (AllBinary.get(boxes.instances, (0 % Int32)))
                    let jO = painter.gdObject; jO.zOrder = (jToInt32(AllBinary.n(this, (4 % Int32))) % Int32); end
                    AllBinary.setPosition(painter, AllBinary.getXP(painter), AllBinary.getYP(painter), painter.gdObject.zOrder)
                    AllBinary.updateDepth(this.state, painter)
                    AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
                    AllBinary.update(this.state.unitSelection, this.state, this.selection, painter, AllBinary.MouseX(this.util), AllBinary.MouseY(this.util), AllBinary.p(this, (7 % Int32)), AllBinary.p(this, (5 % Int32)), AllBinary.p(this, (6 % Int32)), this.boxColor_pGDInstruction)
                    return true
                end
            elseif selector == "RoomBasedCameraMovement::ActiveRoomChanged"
                return this.inverted_pGDInstruction != this.state.roomCamera.changed
            elseif selector == "RoomBasedCameraMovement::IsCameraMoving"
                return this.inverted_pGDInstruction != this.state.roomCamera.moving
            elseif selector == "RoomBasedCameraMovement::IsCameraZooming"
                return this.inverted_pGDInstruction != this.state.roomCamera.zooming
            elseif selector == "RoomBasedCameraMovement::MoveCameraToActiveRoom"
                begin
                    AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
                    local triggers = AllBinary.newArrayList()
                    AllBinary.collect(this, AllBinary.p(this, (2 % Int32)), triggers)
                    if AllBinary.isEmpty(triggers)
                        return false
                    end
                    AllBinary.follow(this.state.roomCamera, this.state, this.selection, AllBinary.get(triggers, (0 % Int32)).gdObject, AllBinary.s(this, (3 % Int32)), AllBinary.n(this, (4 % Int32)), AllBinary.n(this, (5 % Int32)), AllBinary.n(this, (6 % Int32)), AllBinary.n(this, (7 % Int32)), AllBinary.SceneWindowWidth(this.util), AllBinary.SceneWindowHeight(this.util))
                    return true
                end
            elseif selector == "Noise::Create"
                AllBinary.putIfAbsent(this.state.noiseFrequencies, AllBinary.s(this, (1 % Int32)), 1.0)
                return true
            elseif selector == "Noise::SetSeed"
                AllBinary.setSeed(this.state.noise, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32))
                return true
            elseif selector == "Noise::SetFrequency"
                AllBinary.put(this.state.noiseFrequencies, AllBinary.s(this, (2 % Int32)), AllBinary.n(this, (1 % Int32)))
                return true
            elseif selector == "Noise::SetOctaves"
                AllBinary.put(this.state.noiseOctaves, AllBinary.s(this, (2 % Int32)), Base.max((1 % Int32), (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32)))
                return true
            elseif selector == "Noise::SetPersistence"
                AllBinary.put(this.state.noisePersistence, AllBinary.s(this, (2 % Int32)), AllBinary.n(this, (1 % Int32)))
                return true
            elseif selector == "Noise::SetLacunarity"
                AllBinary.put(this.state.noiseLacunarity, AllBinary.s(this, (2 % Int32)), AllBinary.n(this, (1 % Int32)))
                return true
            elseif selector == "Checkpoints::SaveCheckpoint" || selector == "Checkpoints::CheckpointExist" || selector == "Checkpoints::LoadCheckpoint"
                begin
                    AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
                    local save::Bool = jEndsWith(this.type__pGDInstruction, "::SaveCheckpoint")
                    local exists::Bool = jEndsWith(this.type__pGDInstruction, "::CheckpointExist")
                    if AllBinary.isEmpty(this.selection)
                        return exists && this.inverted_pGDInstruction
                    end
                    key = AllBinary.s(this, (save ? (4 % Int32) : (exists ? (2 % Int32) : (3 % Int32))))
                    local horizontal = jstr("__Checkpoints.Position.X") * jstr(key)
                    local vertical = jstr("__Checkpoints.Position.Y") * jstr(key)
                    if save
                        x = AllBinary.n(this, (2 % Int32))
                        y = AllBinary.n(this, (3 % Int32))
                        local selectedOwner = false
                        for candidate in jIterable(this.context)
                            if AllBinary.contains(this.selection, candidate)
                                selectedOwner = true
                                break
                            end
                        end
                        for owner in jIterable(this.selection)
                            if selectedOwner && owner !== AllBinary.sourceLayer(this, this.selection)
                                continue
                            end
                            AllBinary.set(this.variables, owner.gdObject, horizontal, x)
                            AllBinary.set(this.variables, owner.gdObject, vertical, y)
                        end
                        return true
                    end
                    owner = AllBinary.sourceLayer(this, this.selection).gdObject
                    local present::Bool = AllBinary.has(this.variables, owner, horizontal) && AllBinary.has(this.variables, owner, vertical)
                    if exists
                        return this.inverted_pGDInstruction != present
                    end
                    if !present && (jEqualsIgnoreCase("yes", AllBinary.p(this, (4 % Int32))) || jEqualsIgnoreCase("true", AllBinary.p(this, (4 % Int32))))
                        return true
                    end
                    x = (present ? jNarrow(Int32, AllBinary.numericVariable(this, owner, horizontal)) : (0 % Int32))
                    y = (present ? jNarrow(Int32, AllBinary.numericVariable(this, owner, vertical)) : (0 % Int32))
                    local targets = AllBinary.newArrayList()
                    AllBinary.collect(this, AllBinary.p(this, (2 % Int32)), targets)
                    for target in jIterable(targets)
                        AllBinary.setPosition(target, x, y, AllBinary.getZP(target))
                        AllBinary.updateGDObject(target, (0 % Int32))
                    end
                    return true
                end
            elseif selector == "CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject"
                begin
                    local copies = AllBinary.get(this.namedObjects_pGDInstruction, AllBinary.p(this, (1 % Int32)))
                    if copies === nothing
                        return false
                    end
                    AllBinary.createGrid(copies, this.state, (jToInt32(AllBinary.n(this, (2 % Int32))) % Int32), (jToInt32(AllBinary.n(this, (3 % Int32))) % Int32), AllBinary.n(this, (4 % Int32)), AllBinary.n(this, (5 % Int32)), AllBinary.n(this, (6 % Int32)), AllBinary.n(this, (7 % Int32)), AllBinary.s(this, (8 % Int32)), AllBinary.s(this, (9 % Int32)), (jToInt32(AllBinary.n(this, (10 % Int32))) % Int32))
                    return true
                end
            elseif selector == "RectangularFloodFill::RectangularFloodFill"
                begin
                    if jArrayLength(this.floodTiles_pGDInstruction) == (0 % Int32)
                        return false
                    end
                    AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
                    for rectangle in jIterable(this.selection)
                        AllBinary.fill(this.floodTiles_pGDInstruction[(0 % Int32) + 1], this.state, rectangle.gdObject, AllBinary.n(this, (3 % Int32)), AllBinary.n(this, (4 % Int32)), AllBinary.s(this, (5 % Int32)), (jToInt32(AllBinary.n(this, (6 % Int32))) % Int32))
                    end
                    return true
                end
            elseif selector == "ChatBubble::ChatBubble::DrawChatBubble" || selector == "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag"
                AllBinary.collect(this, name, this.selection)
                if AllBinary.isEmpty(this.selection) || this.bubble_pGDInstruction === staticGet_NONE(GDChatBubble)
                    return false
                end
                AllBinary.update(this.bubble_pGDInstruction, (jToInt32(AllBinary.n(this, (2 % Int32))) % Int32), (jToInt32(AllBinary.n(this, (3 % Int32))) % Int32), AllBinary.bubbleString(this, (0 % Int32)), AllBinary.bubbleString(this, (1 % Int32)))
                return true
            elseif selector == "SpriteMasking::Mask"
                local masks = AllBinary.newArrayList()
                AllBinary.collect(this, AllBinary.p(this, (2 % Int32)), masks)
                if AllBinary.isEmpty(masks)
                    return false
                end
                AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
                for masked in jIterable(this.selection)
                    AllBinary.clipToSprite(masked, AllBinary.get(masks, (0 % Int32)), this.maskAnchorX_pGDInstruction, this.maskAnchorY_pGDInstruction)
                end
                return !AllBinary.isEmpty(this.selection)
            elseif selector == "SpriteMasking::MaskWithShapePainter"
                local painters = AllBinary.newArrayList()
                AllBinary.collect(this, AllBinary.p(this, (2 % Int32)), painters)
                if AllBinary.isEmpty(painters)
                    return false
                end
                AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
                for masked in jIterable(this.selection)
                    masked.fieldMask = AllBinary.get(painters, (0 % Int32)).field
                end
                return !AllBinary.isEmpty(this.selection)
            elseif selector == "CurvedMovement::CreatePathFromSvg"
                AllBinary.create(this.state.curves, AllBinary.s(this, (1 % Int32)), AllBinary.s(this, (2 % Int32)))
                return true
            elseif selector == "CurvedMovement::ScalePath"
                AllBinary.scale(this.state.curves, AllBinary.s(this, (1 % Int32)), AllBinary.n(this, (2 % Int32)), AllBinary.n(this, (3 % Int32)))
                return true
            elseif selector == "SetSceneVariableAsBoolean"
                local beforeFlag = (AllBinary.has(this.variables, this.scene, name) ? AllBinary.get(this.variables, this.scene, name) : nothing)
                local sceneFlag::Bool = AllBinary.flag(this, (Base.isa(beforeFlag, Number) ? AllBinary.doubleValue(((beforeFlag))) != (0 % Int32) : AllBinary.equals(true, beforeFlag)))
                if Base.isa(beforeFlag, Number)
                    AllBinary.set(this.variables, this.scene, name, (sceneFlag ? (1 % Int32) : (0 % Int32)))
                else
                    AllBinary.set(this.variables, this.scene, name, sceneFlag)
                end
                return true
            elseif selector == "SceneVariableAsBoolean"
                local flagValue = AllBinary.get(this.variables, this.scene, name)
                local actualFlag::Bool = (Base.isa(flagValue, Number) ? AllBinary.doubleValue(((flagValue))) != (0 % Int32) : AllBinary.equals(true, flagValue))
                return this.inverted_pGDInstruction != (actualFlag == (AllBinary.p(this, (1 % Int32)) == "true"))
            elseif selector == "ToggleSceneVariableAsBoolean"
                AllBinary.toggle(this, this.scene, name)
                return true
            elseif selector == "ToggleGlobalVariableAsBoolean"
                AllBinary.toggle(this, this.game, name)
                return true
            elseif selector == "PushNumber" || selector == "SceneVariablePushNumber"
                AllBinary.resize(this.variables, ((this.type__pGDInstruction == "PushNumber") ? AllBinary.owner(this, name) : this.scene), name, (0 % Int32), AllBinary.n(this, (1 % Int32)), true)
                return true
            elseif selector == "GlobalVariablePushString" || selector == "PushString"
                AllBinary.pushString(this.variables, ((this.type__pGDInstruction == "GlobalVariablePushString") ? this.game : AllBinary.owner(this, name)), name, AllBinary.s(this, (1 % Int32)))
                return true
            elseif selector == "ArrayTools::AppendAll"
                AllBinary.appendAll(this.variables, this.scene, AllBinary.p(this, (1 % Int32)), AllBinary.p(this, (2 % Int32)))
                return true
            elseif selector == "ArrayTools::ObjectShuffle"
                AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
                for targetLayer in jIterable(this.selection)
                    AllBinary.reorder(this.variables, targetLayer.gdObject, AllBinary.p(this, (2 % Int32)), true)
                end
                return true
            elseif selector == "ArrayTools::Shuffle" || selector == "ArrayTools::Sort"
                AllBinary.reorder(this.variables, this.scene, AllBinary.p(this, (1 % Int32)), (this.type__pGDInstruction == "ArrayTools::Shuffle"))
                return true
            elseif selector == "VariableClearChildren" || selector == "ClearVariableChildren"
                owner = AllBinary.owner(this, name)
                local children = AllBinary.get(this.variables, owner, name)
                if Base.isa(children, AbstractVector)
                    AllBinary.set(this.variables, owner, name, jNewGrid(Any, nothing, (0 % Int32), (0 % Int32)))
                elseif children !== nothing && AllBinary.isArray(getClass(children))
                    AllBinary.set(this.variables, owner, name, AllBinary.newInstance(Array, AllBinary.getComponentType(getClass(children)), (0 % Int32)))
                elseif jIsCollection(children, :HashMap)
                    AllBinary.clear(((children)))
                end
                return true
            elseif selector == "SceneVariableRemoveAt" || selector == "GlobalVariableRemoveAt"
                AllBinary.removeAt(this.variables, ((this.type__pGDInstruction == "GlobalVariableRemoveAt") ? this.game : this.scene), name, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32))
                return true
            elseif selector == "SceneVariableChildCount"
                return this.inverted_pGDInstruction != AllBinary.matches(this, AllBinary.count(this.variables, this.scene, name), (1 % Int32))
            elseif selector == "RemoveVariableAt"
                AllBinary.resize(this.variables, AllBinary.owner(this, name), name, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32), (0 % Int32), false)
                return true
            elseif selector == "VariableRemoveChild"
                AllBinary.removeChild(this.variables, AllBinary.owner(this, name), name, AllBinary.s(this, (1 % Int32)))
                return true
            elseif selector == "VariableChildExists2"
                return this.inverted_pGDInstruction != AllBinary.has(this.variables, AllBinary.owner(this, name), jstr(jstr(name) * jstr(".")) * jstr(AllBinary.s(this, (1 % Int32))))
            elseif selector == "VariableChildCount"
                return this.inverted_pGDInstruction != AllBinary.matches(this, AllBinary.count(this.variables, AllBinary.owner(this, name), name), (1 % Int32))
            elseif selector == "CompareArgumentAsNumber"
                return this.inverted_pGDInstruction != AllBinary.matches(this, AllBinary.number(this, AllBinary.unquote(GDInstructionOperands, name)), (1 % Int32))
            elseif selector == "CopyVariableToArgument" || selector == "CopyVariableToArgument2"
                return AllBinary.copyToArgument(this, name, AllBinary.structurePath(this, AllBinary.p(this, (1 % Int32))))
            elseif selector == "CopyArgumentToVariable2"
                key = AllBinary.unquote(GDInstructionOperands, name)
                if !AllBinary.containsKey(this.arguments, key)
                    return false
                end
                local destination = AllBinary.structurePath(this, AllBinary.p(this, (1 % Int32)))
                AllBinary.set(this.variables, AllBinary.owner(this, destination), destination, AllBinary.copyValue(GDInstruction, AllBinary.get(this.arguments, key)))
                return true
            elseif selector == "SendAsyncRequest"
                AllBinary.request(this.state, AllBinary.s(this, (0 % Int32)), AllBinary.s(this, (1 % Int32)), AllBinary.s(this, (2 % Int32)), AllBinary.s(this, (3 % Int32)), AllBinary.p(this, (4 % Int32)), AllBinary.p(this, (5 % Int32)), jNewArray(Any, (0 % Int32), nothing))
                return true
            elseif selector == "UnloadFile"
                AllBinary.unloadStorage(this.state, AllBinary.s(this, (0 % Int32)))
                return true
            elseif selector == "SpatialSound::SetSoundPosition"
                AllBinary.positionSound(this.game, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32), AllBinary.n(this, (2 % Int32)), AllBinary.n(this, (3 % Int32)), AllBinary.n(this, (4 % Int32)))
                return true
            elseif selector == "SpatialSound::SetListenerPosition"
                AllBinary.moveListener(this.game, AllBinary.n(this, (0 % Int32)), AllBinary.n(this, (1 % Int32)), AllBinary.n(this, (2 % Int32)))
                return true
            elseif selector == "GlobalVariableAsBoolean"
                local globalFlag = AllBinary.get(this.variables, this.game, name)
                local activeFlag::Bool = (Base.isa(globalFlag, Number) ? AllBinary.doubleValue(((globalFlag))) != (0 % Int32) : AllBinary.equals(true, globalFlag))
                return this.inverted_pGDInstruction != (activeFlag == (AllBinary.p(this, (1 % Int32)) == "true"))
            elseif selector == "SetGlobalVariableAsBoolean"
                AllBinary.set(this.variables, this.game, name, (AllBinary.p(this, (1 % Int32)) == "true"))
                return true
            elseif selector == "GlobalVolume"
                return this.inverted_pGDInstruction != AllBinary.matches(this, AllBinary.masterVolume(this.game), (1 % Int32))
            elseif selector == "Toolbar::SelectedTool"
                return this.inverted_pGDInstruction != AllBinary.compare(GDInstructionOperands, AllBinary.compareTo(this.state.selectedTool, AllBinary.s(this, (2 % Int32))), AllBinary.p(this, (1 % Int32)), (0 % Int32))
            elseif selector == "Toolbar::SetTool"
                let jO = this.state; jO.selectedTool = AllBinary.s(this, (2 % Int32)); end
                AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
                for button in jIterable(this.selection)
                    AllBinary.setSwitch(this.state, button, AllBinary.equals(this.state.selectedTool, AllBinary.get(this.variables, button.gdObject, "BuildingName")))
                end
                return true
            elseif selector == "Toolbar::UpdateToolSelection"
                AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
                for button in jIterable(this.selection)
                    if AllBinary.justSwitched(this.state, button, true)
                        for otherButton in jIterable(this.selection)
                            if otherButton !== button
                                AllBinary.setSwitch(this.state, otherButton, false)
                            end
                        end
                        break
                    end
                end
                this.state.selectedTool = "None"
                for button in jIterable(this.selection)
                    if AllBinary.checked(this.state, button)
                        let jO = this.state; jO.selectedTool = jstr(AllBinary.get(this.variables, button.gdObject, "BuildingName")); end
                        break
                    end
                end
                return true
            elseif selector == "SetGlobalVolume" || selector == "ModGlobalVolume"
                AllBinary.setMasterVolume(this.game, AllBinary.adjusted(this, AllBinary.masterVolume(this.game), (1 % Int32)))
                return true
            elseif selector == "SetSoundChannelPitch" || selector == "SetSoundChannelVolume" || selector == "SetMusicChannelVolume" || selector == "ModVolumeMusicCanal" || selector == "ModPitchMusicChannel" || selector == "ModPlayingOffsetMusicChannel" || selector == "ModPlayingOffsetSoundChannel"
                return AllBinary.adjustAudioChannel(this)
            elseif selector == "SoundChannelPlayingOffset" || selector == "MusicChannelPlayingOffset"
                local playback = AllBinary.get(((("SoundChannelPlayingOffset" == this.type__pGDInstruction) ? this.game.soundChannels : this.game.musicChannels)), (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32))
                return this.inverted_pGDInstruction != AllBinary.matches(this, (playback === nothing ? (0 % Int32) : jDivide(AllBinary.getMediaTime(playback.player), 1000000.0)), (2 % Int32))
            elseif selector == "SoundChannelPitch"
                return this.inverted_pGDInstruction != AllBinary.matches(this, AllBinary.pitch(GDGlobals, AllBinary.get(this.game.soundChannels, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32))), (2 % Int32))
            elseif selector == "StopSoundChannel"
                AllBinary.stopSoundChannel(this.game, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32))
                return true
            elseif selector == "StopMusicChannel"
                AllBinary.stopMusicChannel(this.game, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32))
                return true
            elseif selector == "UnloadAllAudio"
                AllBinary.unloadAllAudio(this.game, this.channels_pGDInstruction)
                return true
            elseif selector == "MusicPlaying"
                return this.inverted_pGDInstruction != AllBinary.musicPlaying(this.game, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32))
            elseif selector == "MusicPaused"
                return this.inverted_pGDInstruction != AllBinary.musicPaused(this.game, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32))
            elseif selector == "SoundChannelVolume"
                begin
                    local channel = AllBinary.get(this.game.soundChannels, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32))
                    return this.inverted_pGDInstruction != AllBinary.matches(this, (channel === nothing ? (0 % Int32) : jAdd(channel.volume, channel.volumeFraction)), (2 % Int32))
                end
            elseif selector == "MusicChannelVolume" || selector == "MusicCanalVolume"
                local music = AllBinary.get(this.game.musicChannels, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32))
                return this.inverted_pGDInstruction != AllBinary.matches(this, (music === nothing ? (0 % Int32) : jAdd(music.volume, music.volumeFraction)), (2 % Int32))
            elseif selector == "FileSystem::MakeDirectory" || selector == "FileSystem.MakeDirectory"
                begin
                    created = AllBinary.makeDirectory(AllBinary.getInstance(GDDirectories), AllBinary.s(this, (0 % Int32)))
                    if !Base.isempty(AllBinary.p(this, (1 % Int32)))
                        AllBinary.set(this.variables, this.scene, AllBinary.p(this, (1 % Int32)), (created ? staticGet_OK(GDDirectories) : staticGet_ERROR(GDDirectories)))
                    end
                    return created
                end
            elseif selector == "Screenshot::TakeScreenshot"
                AllBinary.save(AllBinary.getInstance(GDScreenshot), AllBinary.s(this, (1 % Int32)))
                return true
            elseif selector == "ShowLayer" || selector == "HideLayer"
                AllBinary.setLayerVisible(this.state, AllBinary.s(this, (1 % Int32)), (this.type__pGDInstruction == "ShowLayer"))
                return true
            elseif selector == "LayerVisible"
                return this.inverted_pGDInstruction != AllBinary.layerVisible(this.state, AllBinary.s(this, (1 % Int32)))
            elseif selector == "SetWindowTitle"
                AllBinary.setTitle(AllBinary.getInstance(ABToGBUtil).abCanvas, AllBinary.s(this, (1 % Int32)))
                return true
            elseif selector == "SetAdaptGameResolutionAtRuntime"
                AllBinary.setAdaptResolution(this.util, ("yes" == AllBinary.p(this, (1 % Int32))) || ("oui" == AllBinary.p(this, (1 % Int32))) || (AllBinary.p(this, (1 % Int32)) == "true"), (jArrayLength(this.parameters_pGDInstruction) >= (4 % Int32) ? (jToInt32(AllBinary.n(this, (2 % Int32))) % Int32) : (0 % Int32)), (jArrayLength(this.parameters_pGDInstruction) >= (4 % Int32) ? (jToInt32(AllBinary.n(this, (3 % Int32))) % Int32) : (0 % Int32)))
                return true
            elseif selector == "SetGameResolutionResizeMode"
                AllBinary.setResizeMode(this.util, AllBinary.s(this, (1 % Int32)))
                return true
            elseif selector == "HideCursor" || selector == "CacheSouris"
                AllBinary.setVisible(AllBinary.getInstance(GDPointer), false)
                return true
            elseif selector == "ShowCursor" || selector == "MontreSouris"
                AllBinary.setVisible(AllBinary.getInstance(GDPointer), true)
                return true
            elseif selector == "IsMouseInsideCanvas"
                return this.inverted_pGDInstruction != AllBinary.mouseInsideCanvas(this.util)
            elseif selector == "CameraBorderLeft"
                return this.inverted_pGDInstruction != AllBinary.matches(this, AllBinary.cameraLeft(this.state, AllBinary.s(this, (1 % Int32))), (3 % Int32))
            elseif selector == "CameraBorderTop"
                return this.inverted_pGDInstruction != AllBinary.matches(this, AllBinary.cameraTop(this.state, AllBinary.s(this, (1 % Int32))), (3 % Int32))
            elseif selector == "CameraBorderRight"
                return this.inverted_pGDInstruction != AllBinary.matches(this, jAdd(AllBinary.cameraLeft(this.state, AllBinary.s(this, (1 % Int32))), AllBinary.SceneWindowWidth(this.util)), (3 % Int32))
            elseif selector == "CameraBorderBottom"
                return this.inverted_pGDInstruction != AllBinary.matches(this, jAdd(AllBinary.cameraTop(this.state, AllBinary.s(this, (1 % Int32))), AllBinary.SceneWindowHeight(this.util)), (3 % Int32))
            elseif selector == "CameraAngle"
                return this.inverted_pGDInstruction != AllBinary.matches(this, AllBinary.getOrDefault(this.state.cameraAngles, AllBinary.s(this, (3 % Int32)), 0.0), (1 % Int32))
            elseif selector == "SetCameraAngle" || selector == "RotateCamera"
                local angleLayer = AllBinary.s(this, (3 % Int32))
                local previousAngle::Float64 = AllBinary.getOrDefault(this.state.cameraAngles, angleLayer, 0.0)
                local angleValue::Float64 = AllBinary.n(this, (2 % Int32))
                let selector = AllBinary.p(this, (1 % Int32))
                    if selector == "+"
                        angleValue = previousAngle + angleValue
                        nothing
                    elseif selector == "-"
                        angleValue = previousAngle - angleValue
                        nothing
                    elseif selector == "*"
                        angleValue = previousAngle * angleValue
                        nothing
                    elseif selector == "/"
                        if angleValue == 0.0
                            return false
                        end
                        angleValue = jDivide(previousAngle, angleValue)
                        nothing
                    elseif selector == "=" || selector == ""
                        nothing
                    else
                        throw(jNewException("IllegalArgumentException", jstr("Camera rotation operator ") * jstr(AllBinary.p(this, (1 % Int32)))))
                    end
                end
                AllBinary.put(this.state.cameraAngles, angleLayer, angleValue)
                return true
            elseif selector == "SetGameResolutionSize"
                AllBinary.setResolution(this.util, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32), (jToInt32(AllBinary.n(this, (2 % Int32))) % Int32))
                return true
            elseif selector == "FollowObjectsWithCamera::FollowObjectsWithCamera" || selector == "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera"
                return AllBinary.followGroup(this)
            elseif selector == "CopyCameraSettings::CopyCameraSettings"
                return AllBinary.copyView(this)
            elseif selector == "TravelToRandomPositions::TravelToRandomPositions"
                return AllBinary.travel(this, index, picked)
            elseif selector == "Tween::TweenSceneVariableNumber3"
                AllBinary.startSceneVariable(this.state.tweens, this.scene, this.variables, AllBinary.s(this, (1 % Int32)), AllBinary.structurePath(this, AllBinary.p(this, (2 % Int32))), AllBinary.n(this, (3 % Int32)), AllBinary.s(this, (4 % Int32)), AllBinary.sceneTime(this.state), jMath_round(1000.0 * AllBinary.n(this, (5 % Int32))))
                return true
            elseif selector == "Tween::TweenCameraPosition"
                AllBinary.startCamera(this.state.tweens, this.state, AllBinary.s(this, (1 % Int32)), AllBinary.s(this, (4 % Int32)), jSub(AllBinary.n(this, (2 % Int32)), jDivide(AllBinary.SceneWindowWidth(this.util), 2.0)), jSub(AllBinary.n(this, (3 % Int32)), jDivide(AllBinary.SceneWindowHeight(this.util), 2.0)), AllBinary.s(this, (6 % Int32)), jMath_round(AllBinary.n(this, (5 % Int32))))
                return true
            elseif selector == "ZoomCamera"
                AllBinary.setCameraZoom(this.state, AllBinary.s(this, (2 % Int32)), AllBinary.n(this, (1 % Int32)))
                return true
            elseif selector == "SetCameraCenterX"
                return AllBinary.moveCamera(this, true)
            elseif selector == "SetCameraCenterY"
                return AllBinary.moveCamera(this, false)
            elseif selector == "ClampCamera"
                AllBinary.clampCamera(this)
                return true
            elseif selector == "DragCameraWithPointer::DragCameraWithPointer"
                AllBinary.dragCamera(this)
                return true
            elseif selector == "PauseMusicChannel" || selector == "ResumeMusicChannel" || selector == "RePlaySoundCanal" || selector == "PauseSoundCanal" || selector == "FadeMusicVolume" || selector == "FadeSoundVolume"
                channel = (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32)
                if channel >= (0 % Int32)
                    AllBinary.channel(this.state, this.game, channel, this.type__pGDInstruction, (jToInt32(AllBinary.n(this, (2 % Int32))) % Int32), AllBinary.n(this, (3 % Int32)))
                end
                return true
            elseif selector == "MouseX" || selector == "CursorX"
                return this.inverted_pGDInstruction != AllBinary.matches(this, jAdd(AllBinary.MouseX(this.util), AllBinary.getOrDefault(this.state.cameraX, AllBinary.s(this, (3 % Int32)), (0 % Int32))), (1 % Int32))
            elseif selector == "MouseY" || selector == "SourisY"
                return this.inverted_pGDInstruction != AllBinary.matches(this, jAdd(AllBinary.MouseY(this.util), AllBinary.getOrDefault(this.state.cameraY, AllBinary.s(this, (3 % Int32)), (0 % Int32))), (1 % Int32))
            elseif selector == "SoundPaused"
                return this.inverted_pGDInstruction != AllBinary.soundPaused(this.game, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32))
            elseif selector == "SoundStopped"
                return this.inverted_pGDInstruction != AllBinary.soundStopped(this.game, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32))
            elseif selector == "SoundPlaying"
                local soundIndex::Int32 = (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32)
                return this.inverted_pGDInstruction != (!AllBinary.soundPaused(this.game, soundIndex) && !AllBinary.soundStopped(this.game, soundIndex))
            elseif selector == "VarScene"
                if jContains(name, "[")
                    local reference = AllBinary.structurePath(this, name)
                    local left = jAs(Float64, (AllBinary.has(this.variables, this.scene, reference) ? AllBinary.doubleValue(((AllBinary.get(this.variables, this.scene, reference)))) : (0 % Int32)))
                    return this.inverted_pGDInstruction != AllBinary.matches(this, left, (1 % Int32))
                end
                @goto jCase49_97
            elseif selector == "NumberVariable"
                @label jCase49_97
                return this.inverted_pGDInstruction != AllBinary.matches(this, AllBinary.number(this, name), (1 % Int32))
            elseif selector == "StringVariable"
                local stringField = (jContains(name, "].") ? AllBinary.structurePath(this, name) : name)
                local stringOwner = AllBinary.owner(this, stringField)
                local currentText = (AllBinary.has(this.variables, stringOwner, stringField) ? AllBinary.toString(AllBinary.get(this.variables, stringOwner, stringField)) : "")
                return this.inverted_pGDInstruction != AllBinary.compare(GDInstructionOperands, jCompareTo(currentText, AllBinary.s(this, (2 % Int32))), AllBinary.p(this, (1 % Int32)), (0 % Int32))
            elseif selector == "SetStringVariable"
                AllBinary.set(this.variables, AllBinary.owner(this, name), (jContains(name, "].") ? AllBinary.structurePath(this, name) : name), AllBinary.s(this, (2 % Int32)))
                return true
            elseif selector == "JSONToVariableStructure2" || selector == "JSONToGlobalVariableStructure"
                local serialized = AllBinary.s(this, (0 % Int32))
                if Base.isempty(serialized)
                    return false
                end
                local parsed = AllBinary.newJSONObject(serialized)
                local destinationPath = AllBinary.p(this, (1 % Int32))
                local destinationOwner = ((this.type__pGDInstruction == "JSONToVariableStructure2") ? this.scene : this.game)
                if AllBinary.has(this.variables, destinationOwner, destinationPath)
                    AllBinary.readStructure(this, AllBinary.get(this.variables, destinationOwner, destinationPath), parsed)
                else
                    AllBinary.set(this.variables, destinationOwner, destinationPath, AllBinary.jsonValue(this, parsed))
                end
                return true
            elseif selector == "ModVarGlobalTxt"
                local globalTextPath = AllBinary.structurePath(this, name)
                local fieldDot::Int32 = jIndexOf(globalTextPath, UInt16('.'))
                local rootField = (fieldDot > (0 % Int32) ? jSubstring(globalTextPath, (0 % Int32), fieldDot) : globalTextPath)
                if AllBinary.containsKey(this.game.implicitStructureStrings, globalTextPath) || !AllBinary.has(this.variables, this.game, rootField)
                    AllBinary.put(this.game.implicitStructureStrings, globalTextPath, AllBinary.s(this, (2 % Int32)))
                    return true
                end
                AllBinary.set(this.variables, this.game, globalTextPath, AllBinary.s(this, (2 % Int32)))
                return true
            elseif selector == "ModVarGlobal"
                AllBinary.set(this.variables, this.game, name, AllBinary.adjusted(this, AllBinary.numericVariable(this, this.game, name), (1 % Int32)))
                return true
            elseif selector == "ModVarSceneTxt"
                local textPath = AllBinary.structurePath(this, name)
                local textPrefix = (("+" == AllBinary.p(this, (1 % Int32))) && AllBinary.has(this.variables, this.scene, textPath) ? jstr(AllBinary.get(this.variables, this.scene, textPath)) : "")
                AllBinary.set(this.variables, this.scene, textPath, jstr(textPrefix) * jstr(AllBinary.s(this, (2 % Int32))))
                return true
            elseif selector == "ModVarScene"
                local numericPath = AllBinary.structurePath(this, name)
                local next::Float64 = AllBinary.n(this, (2 % Int32))
                local accumulate::Bool = jContains(AllBinary.p(this, (2 % Int32)), "TimeDelta(") && (("+" == AllBinary.p(this, (1 % Int32))) || ("-" == AllBinary.p(this, (1 % Int32))))
                local stored::Float64 = (("=" == AllBinary.p(this, (1 % Int32))) || !AllBinary.has(this.variables, this.scene, numericPath) ? (0 % Int32) : AllBinary.doubleValue(((AllBinary.get(this.variables, this.scene, numericPath)))))
                local prior::Float64 = (accumulate ? jAdd(stored, AllBinary.getOrDefault(this.state.sceneFractions, numericPath, 0.0)) : stored)
                local result::Float64 = 0.0
                let selector = AllBinary.p(this, (1 % Int32))
                    if selector == "+"
                        result = prior + next
                        nothing
                    elseif selector == "-"
                        result = prior - next
                        nothing
                    elseif selector == "*"
                        result = prior * next
                        nothing
                    elseif selector == "/"
                        result = jDivide(prior, next)
                        nothing
                    else
                        result = next
                    end
                end
                AllBinary.set(this.variables, this.scene, numericPath, result)
                if jContains(AllBinary.p(this, (2 % Int32)), ".DraggableSliderControl::") || (("=" == AllBinary.p(this, (1 % Int32))) && (jContains(AllBinary.p(this, (2 % Int32)), "/") || jContains(AllBinary.p(this, (2 % Int32)), "ExtendedMath::")) && result != jMath_rint(result))
                    AllBinary.put(this.state.sliderNumbers, numericPath, result)
                else
                    AllBinary.remove(this.state.sliderNumbers, numericPath)
                end
                if accumulate
                    local written::Float64 = AllBinary.doubleValue(((AllBinary.get(this.variables, this.scene, numericPath))))
                    AllBinary.put(this.state.sceneFractions, numericPath, result - written)
                else
                    AllBinary.remove(this.state.sceneFractions, numericPath)
                end
                return true
            elseif selector == "SetNumberVariable"
                if jContains(name, "].") && jIndexOf(name, UInt16('[')) > (0 % Int32)
                    local field = AllBinary.structurePath(this, name)
                    local root = AllBinary.owner(this, field)
                    local priorChildValue::Float64 = (("=" == AllBinary.p(this, (1 % Int32))) ? (0 % Int32) : AllBinary.numericVariable(this, root, field))
                    AllBinary.set(this.variables, root, field, AllBinary.adjusted(this, priorChildValue, (1 % Int32)))
                    return true
                end
                if (jContains(name, ".") && !jStartsWith(name, "this.") && AllBinary.has(this.variables, AllBinary.owner(this, name), jSubstring(name, (0 % Int32), jIndexOf(name, UInt16('.'))))) || (jIndexOf(name, UInt16('[')) > (0 % Int32) && jEndsWith(name, "]") && AllBinary.has(this.variables, AllBinary.owner(this, name), jSubstring(name, (0 % Int32), jIndexOf(name, UInt16('[')))))
                    local path = AllBinary.structurePath(this, name)
                    local variableOwner = AllBinary.owner(this, path)
                    local oldValue::Float64 = (("=" == AllBinary.p(this, (1 % Int32))) ? (0 % Int32) : AllBinary.numericVariable(this, variableOwner, path))
                    AllBinary.set(this.variables, variableOwner, path, AllBinary.adjusted(this, oldValue, (1 % Int32)))
                    return true
                end
                if ("=" == AllBinary.p(this, (1 % Int32))) && AllBinary.has(this.variables, AllBinary.owner(this, name), name)
                    AllBinary.set(this.variables, AllBinary.owner(this, name), name, AllBinary.n(this, (2 % Int32)))
                    return true
                end
                local previous::Float64 = AllBinary.getOrDefault(this.state.eventNumbers, name, 0.0)
                local operand::Float64 = AllBinary.n(this, (2 % Int32))
                let selector = AllBinary.p(this, (1 % Int32))
                    if selector == "+"
                        AllBinary.put(this.state.eventNumbers, name, previous + operand)
                        nothing
                    elseif selector == "-"
                        AllBinary.put(this.state.eventNumbers, name, previous - operand)
                        nothing
                    elseif selector == "*"
                        AllBinary.put(this.state.eventNumbers, name, previous * operand)
                        nothing
                    elseif selector == "/"
                        AllBinary.put(this.state.eventNumbers, name, jDivide(previous, operand))
                        nothing
                    else
                        AllBinary.put(this.state.eventNumbers, name, operand)
                    end
                end
                return true
            elseif selector == "PinchGesture::IsPinching"
                return this.inverted_pGDInstruction != AllBinary.pinching(this.state)
            elseif selector == "TouchX" || selector == "TouchY"
                horizontal = (this.type__pGDInstruction == "TouchX")
                return this.inverted_pGDInstruction != AllBinary.matches(this, jAdd(AllBinary.touchCoordinate(this.state, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32), horizontal), ((horizontal ? AllBinary.cameraLeft(this.state, AllBinary.s(this, (4 % Int32))) : AllBinary.cameraTop(this.state, AllBinary.s(this, (4 % Int32)))))), (2 % Int32))
            elseif selector == "HasTouchEnded"
                return this.inverted_pGDInstruction != AllBinary.ended(this.state, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32))
            elseif selector == "SystemInfo::HasTouchScreen"
                local touchScreenFactory = AllBinary.getInstance(TouchScreenFactory)
                return this.inverted_pGDInstruction != (AllBinary.isTouch(touchScreenFactory) && (!AllBinary.isFingerControls(AllBinary.getInstance(GDConfig)) || AllBinary.getTouchScreenType(touchScreenFactory) != AllBinary.getInstance(TouchScreenTypesFactory).NOTOUCH))
            elseif selector == "SystemInfo::IsPreview"
                return this.inverted_pGDInstruction
            elseif selector == "AnyKeyReleased"
                return this.inverted_pGDInstruction != AllBinary.anyKeyReleased(this.state)
            elseif selector == "VoiceRecognition::StartListening"
                AllBinary.listen(this.state.voiceRecognition, AllBinary.s(this, (1 % Int32)))
                return true
            elseif selector == "VoiceRecognition::OnSuccess"
                return this.inverted_pGDInstruction != AllBinary.success(this.state.voiceRecognition)
            elseif selector == "VoiceRecognition::OnError"
                return this.inverted_pGDInstruction != AllBinary.failed(this.state.voiceRecognition)
            elseif selector == "Gamepads::C_Any_Button_pressed"
                return this.inverted_pGDInstruction != AllBinary.buttonHeld(this.state, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32), "")
            elseif selector == "Gamepads::C_Button_released"
                return this.inverted_pGDInstruction != AllBinary.buttonReleased(this.state, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32), AllBinary.s(this, (2 % Int32)))
            elseif selector == "SpriteMultitouchJoystick::StickForce" || selector == "SpriteMultitouchJoystick::StickAngle"
                return this.inverted_pGDInstruction != AllBinary.compare(GDInstructionOperands, AllBinary.touchStick(this.state, (jToInt32(AllBinary.n(this, (3 % Int32))) % Int32), AllBinary.s(this, (4 % Int32)), jEndsWith(this.type__pGDInstruction, "StickAngle")), AllBinary.p(this, (1 % Int32)), AllBinary.n(this, (2 % Int32)))
            elseif selector == "Gamepads::StickForce"
                return this.inverted_pGDInstruction != AllBinary.compare(GDInstructionOperands, AllBinary.stick(this.state, (jToInt32(AllBinary.n(this, (3 % Int32))) % Int32), AllBinary.s(this, (4 % Int32)), false), AllBinary.p(this, (1 % Int32)), AllBinary.n(this, (2 % Int32)))
            elseif selector == "Gamepads::IsButtonJustPressed"
                return this.inverted_pGDInstruction != AllBinary.gamepadJustPressed(this.state, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32), AllBinary.s(this, (2 % Int32)))
            elseif selector == "Gamepads::C_any_button_released"
                return this.inverted_pGDInstruction != AllBinary.anyGamepadButtonReleased(this.state, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32))
            elseif selector == "SpriteMultitouchJoystick::HasTouchStartedOnScreenSide"
                return this.inverted_pGDInstruction != AllBinary.touchBeganOnSide(this.state, jEqualsIgnoreCase("Left", AllBinary.s(this, (2 % Int32))), AllBinary.SceneWindowWidth(this.util))
            elseif selector == "Player::IsSteppingOnFloor"
                begin
                    local end_::Int32 = jArrayLength(this.parameters_pGDInstruction) - (1 % Int32)
                    local animationIndex::Int32 = jParseInteger(Int32, AllBinary.p(this, end_))
                    AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
                    for player in jIterable(this.selection)
                        if !AllBinary.grounded(this.state.platforms, player) || !(AllBinary.p(this, animationIndex) == AllBinary.getAnimationFromIndex(player.gdObject, player.gdObject.animation))
                            continue
                        end
                        local frame::Int32 = AllBinary.getFrame(AllBinary.getIndexedAnimationInterface(player))
                        let
                            i = animationIndex + (1 % Int32)
                            while i < end_
                            if frame == jParseInteger(Int32, AllBinary.p(this, i))
                                return !this.inverted_pGDInstruction
                            end
                                i += Int32(1)
                            end
                        end
                    end
                    return this.inverted_pGDInstruction
                end
            elseif selector == "MousePointerLock::RequestPointerLock"
                AllBinary.request(this.state.relativePointer, AllBinary.MouseX(this.util), AllBinary.MouseY(this.util))
                return true
            elseif selector == "MousePointerLock::ExitPointerLock"
                AllBinary.exit(this.state.relativePointer)
                return true
            elseif selector == "MousePointerLock::isPointerActuallyLocked"
                return this.inverted_pGDInstruction
            elseif selector == "MousePointerLock::isPointerLockUnavailable"
                return !this.inverted_pGDInstruction
            elseif selector == "MousePointerLock::isPointerLocked" || selector == "MousePointerLock::isEmulatingPointerLock"
                return this.inverted_pGDInstruction != AllBinary.active(this.state.relativePointer)
            elseif selector == "MousePointerLock::IsMoving"
                AllBinary.hover(this.state.relativePointer, AllBinary.MouseX(this.util), AllBinary.MouseY(this.util))
                return this.inverted_pGDInstruction != (this.state.relativePointer.dx != (0 % Int32) || this.state.relativePointer.dy != (0 % Int32))
            elseif selector == "MousePointerLock::MovementX" || selector == "MousePointerLock::MovementY"
                AllBinary.hover(this.state.relativePointer, AllBinary.MouseX(this.util), AllBinary.MouseY(this.util))
                return this.inverted_pGDInstruction != AllBinary.matches(this, (jEndsWith(this.type__pGDInstruction, "MovementX") ? this.state.relativePointer.dx : this.state.relativePointer.dy), (1 % Int32))
            elseif selector == "MousePointerLock::TouchSpeedFactor"
                return this.inverted_pGDInstruction != AllBinary.matches(this, this.state.relativePointer.touchSpeed, (1 % Int32))
            elseif selector == "MousePointerLock::SetMovementX"
                let jO = this.state.relativePointer; jO.dx = AllBinary.adjusted(this, this.state.relativePointer.dx, (1 % Int32)); end
                return true
            elseif selector == "MousePointerLock::SetMovementY"
                let jO = this.state.relativePointer; jO.dy = AllBinary.adjusted(this, this.state.relativePointer.dy, (1 % Int32)); end
                return true
            elseif selector == "MousePointerLock::SetTouchSpeedFactor"
                let jO = this.state.relativePointer; jO.touchSpeed = AllBinary.adjusted(this, this.state.relativePointer.touchSpeed, (1 % Int32)); end
                return true
            elseif selector == "CursorMovement::CursorIsMoving"
                return this.inverted_pGDInstruction != AllBinary.cursorMoving(this.state, AllBinary.MouseX(this.util), AllBinary.MouseY(this.util))
            elseif selector == "CursorMovement::CursorStayStill"
                return this.inverted_pGDInstruction != AllBinary.cursorStill(this.state, AllBinary.MouseX(this.util), AllBinary.MouseY(this.util), AllBinary.n(this, (1 % Int32)))
            elseif selector == "Gamepads::C_Controller_X_is_connected"
                return this.inverted_pGDInstruction != !AllBinary.isEmpty(AllBinary.gamepadType(this.state, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32)))
            elseif selector == "Gamepads::C_Controller_type"
                begin
                    local controllerPlayer::Float64 = AllBinary.n(this, (1 % Int32))
                    local controllerType = AllBinary.s(this, (2 % Int32))
                    if controllerPlayer < 1.0 || controllerPlayer > 5.0 || controllerPlayer != Float64((jToInt32(controllerPlayer) % Int32)) || Base.isempty(controllerType)
                        return this.inverted_pGDInstruction
                    end
                    local controllerName = AllBinary.gamepadType(this.state, (jToInt32(controllerPlayer) % Int32))
                    local length::Int32 = jLength(controllerType)
                    let
                        local offset::Int32 = (0 % Int32)
                        while offset <= jLength(controllerName) - length
                        if AllBinary.regionMatches(controllerName, true, offset, controllerType, (0 % Int32), length)
                            return !this.inverted_pGDInstruction
                        end
                            offset += Int32(1)
                        end
                    end
                    return this.inverted_pGDInstruction
                end
            elseif selector == "Gamepads::C_Axis_pushed" || selector == "SpriteMultitouchJoystick::IsDirectionPushed4Way"
                return this.inverted_pGDInstruction != AllBinary.held(this.state, AllBinary.s(this, (3 % Int32)))
            elseif selector == "Gamepads::C_Button_pressed"
                if AllBinary.gamepadCount(this.state) > (0 % Int32)
                    return this.inverted_pGDInstruction != AllBinary.buttonHeld(this.state, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32), AllBinary.s(this, (2 % Int32)))
                end
                return this.inverted_pGDInstruction != AllBinary.held(this.state, AllBinary.s(this, (2 % Int32)))
            elseif selector == "SpriteMultitouchJoystick::IsButtonPressed"
                return this.inverted_pGDInstruction != AllBinary.held(this.state, AllBinary.s(this, (2 % Int32)))
            elseif selector == "BackButton::onBackButtonPressed"
                return this.inverted_pGDInstruction != AllBinary.justPressed(this.state, "Escape")
            elseif selector == "KeyFromTextPressed" || selector == "KeyPressed"
                return this.inverted_pGDInstruction != AllBinary.held(this.state, AllBinary.s(this, (1 % Int32)))
            elseif selector == "DeviceVibration::StartVibration"
                AllBinary.start(this.state.vibration, (jToInt32(AllBinary.n(this, (0 % Int32))) % Int32))
                return true
            elseif selector == "DeviceVibration::StartVibrationPattern"
                AllBinary.startPattern(this.state.vibration, AllBinary.s(this, (0 % Int32)))
                return true
            elseif selector == "SaveState::SetVariableSaveConfiguration"
                AllBinary.configure(this.state.saves, AllBinary.p(this, (1 % Int32)), jEqualsIgnoreCase("yes", AllBinary.p(this, (2 % Int32))) || (AllBinary.p(this, (2 % Int32)) == "true"), AllBinary.s(this, (3 % Int32)))
                return true
            elseif selector == "SaveState::SaveJustSucceeded" || selector == "SaveState::SaveJustFailed" || selector == "SaveState::LoadJustSucceeded" || selector == "SaveState::LoadJustFailed"
                return this.inverted_pGDInstruction != AllBinary.completed(this.state.saves, jStartsWith(this.type__pGDInstruction, "SaveState::Save"), jEndsWith(this.type__pGDInstruction, "Succeeded"), AllBinary.frameIndex(this.state))
            elseif selector == "SaveState::TimeSinceLastSave" || selector == "SaveState::TimeSinceLastLoad"
                return this.inverted_pGDInstruction != AllBinary.matches(this, AllBinary.elapsed(this.state.saves, jEndsWith(this.type__pGDInstruction, "Save"), AllBinary.sceneTime(this.state)), (1 % Int32))
            elseif selector == "DeviceSensors::ActivateOrientationListener"
                AllBinary.listenForOrientation(this.state, true)
                return true
            elseif selector == "DeviceSensors::DeactivateOrientationListener"
                AllBinary.listenForOrientation(this.state, false)
                return true
            elseif selector == "DeviceSensors::OrientationSensorActive"
                return this.inverted_pGDInstruction != AllBinary.orientationActive(this.state)
            elseif selector == "DeviceVibration::StopVibration"
                AllBinary.stop(this.state.vibration)
                return true
            elseif selector == "ResetTimer"
                AllBinary.resetTimer(this.state, AllBinary.s(this, (1 % Int32)))
                return true
            elseif selector == "NoCollisionPoint" || selector == "AnyCollisionPoint"
                begin
                    local requireHit::Bool = (this.type__pGDInstruction == "AnyCollisionPoint")
                    local pointX::Float64 = AllBinary.n(this, (1 % Int32))
                    local pointY::Float64 = AllBinary.n(this, (2 % Int32))
                    AllBinary.collect(this, name, this.selection)
                    for candidate in jIterable(this.selection)
                        if !AllBinary.isDestroyed(candidate) && AllBinary.contains(this.state.platforms, candidate, jNarrow(Int32, jMath_round(jAdd(pointX, jMul(this.originX_pGDInstruction, Base.abs(candidate.gdObject.scaleX))))), jNarrow(Int32, jMath_round(jAdd(pointY, jMul(this.originY_pGDInstruction, Base.abs(candidate.gdObject.scaleY))))))
                            return this.inverted_pGDInstruction != requireHit
                        end
                    end
                    return this.inverted_pGDInstruction == requireHit
                end
            elseif selector == "NoCursorOnVisibleObject" || selector == "NoCursorOnObject" || selector == "CursorOnAny"
                local matchRequired::Bool = (this.type__pGDInstruction == "CursorOnAny")
                local visibleOnly::Bool = (this.type__pGDInstruction == "NoCursorOnVisibleObject")
                AllBinary.collect(this, name, this.selection)
                for candidate in jIterable(this.selection)
                    if visibleOnly && !AllBinary.isVisible(candidate)
                        continue
                    end
                    if !AllBinary.isDestroyed(candidate) && AllBinary.overPointer(this.state, candidate, AllBinary.MouseX(this.util), AllBinary.MouseY(this.util))
                        return this.inverted_pGDInstruction != matchRequired
                    end
                end
                return this.inverted_pGDInstruction == matchRequired
            elseif selector == "NoJoystickPressed" || selector == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed"
                AllBinary.collect(this, name, this.selection)
                local joystickPressed::Bool = false
                for joystick in jIterable(this.selection)
                    if AllBinary.pressing(this.state, joystick)
                        joystickPressed = true
                        break
                    end
                end
                return this.inverted_pGDInstruction != ((("NoJoystickPressed" == this.type__pGDInstruction) ? !joystickPressed : joystickPressed))
            elseif selector == "MouseButtonFromTextPressed" || selector == "SourisBouton" || selector == "MouseButtonPressed"
                return this.inverted_pGDInstruction != AllBinary.pointerDown(this.state, AllBinary.s(this, (1 % Int32)))
            elseif selector == "SwipeGesture::EnableSwipeDetection"
                let jO = this.state.swipe; jO.enabled = (AllBinary.p(this, (1 % Int32)) == "true"); end
                if !this.state.swipe.enabled
                    this.state.swipe.active = false
                end
                return true
            elseif selector == "SwipeGesture::SetLayer"
                let jO = this.state.swipe; jO.layer = AllBinary.s(this, (2 % Int32)); end
                return true
            elseif selector == "SwipeGesture::DrawSwipe"
                AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
                if this.state.swipe.active
                    for painter in jIterable(this.selection)
                        if Base.isa(painter.primitiveDrawing, GDPrimitiveDrawing)
                            local swipe = this.state.swipe
                            AllBinary.draw(((painter.primitiveDrawing)), false, jSub(swipe.x, AllBinary.getXP(painter)), jSub(swipe.y, AllBinary.getYP(painter)), jSub(swipe.lastX, AllBinary.getXP(painter)), jSub(swipe.lastY, AllBinary.getYP(painter)), (jToInt32(AllBinary.n(this, (2 % Int32))) % Int32))
                        end
                    end
                end
                return true
            elseif selector == "SwipeGesture::IsSwipeInProgress"
                return this.inverted_pGDInstruction != this.state.swipe.active
            elseif selector == "SwipeGesture::HasSwipeJustEnded"
                return this.inverted_pGDInstruction != (AllBinary.frameIndex(this.state) == this.state.swipe.endFrame)
            elseif selector == "SwipeGesture::SwipeDirection_4way"
                return this.inverted_pGDInstruction != AllBinary.direction(this.state.swipe, AllBinary.s(this, (1 % Int32)))
            elseif selector == "SwipeGesture::Distance" || selector == "SwipeGesture::Duration"
                return this.inverted_pGDInstruction != AllBinary.matches(this, AllBinary.value(this.state.swipe, this.type__pGDInstruction, AllBinary.sceneTime(this.state)), (1 % Int32))
            elseif selector == "AnyKeyPressed"
                return this.inverted_pGDInstruction != AllBinary.anyKeyPressed(this.state)
            elseif selector == "NbObjet"
                return this.inverted_pGDInstruction != AllBinary.matches(this, AllBinary.countInstances(this, name, jArrayLength(this.instanceFilters) > (0 % Int32)), (1 % Int32))
            elseif selector == "KeyReleased"
                return this.inverted_pGDInstruction != AllBinary.justReleased(this.state, AllBinary.s(this, (1 % Int32)))
            elseif selector == "MouseButtonReleased"
                return this.inverted_pGDInstruction != AllBinary.pointerReleased(this.state, AllBinary.s(this, (1 % Int32)))
            elseif selector == "Physics2::GravityY"
                AllBinary.changeGravityY(AllBinary.physics(this.state), this)
                return true
            elseif selector == "Physics2::PrismaticJointLimitsEnabled" || selector == "Physics2::PrismaticJointMotorEnabled" || selector == "Physics2::RevoluteJointLimitsEnabled" || selector == "Physics2::RevoluteJointMotorEnabled" || selector == "Physics2::WheelJointMotorEnabled"
                return this.inverted_pGDInstruction != (AllBinary.jointValue(AllBinary.physics(this.state), jSubstring(this.type__pGDInstruction, jLength("Physics2::")), (jToInt32(AllBinary.n(this, (2 % Int32))) % Int32)) != (0 % Int32))
            elseif selector == "Physics2::DistanceJointDampingRatio" || selector == "Physics2::DistanceJointFrequency" || selector == "Physics2::DistanceJointLength" || selector == "Physics2::EnablePrismaticJointLimits" || selector == "Physics2::EnablePrismaticJointMotor" || selector == "Physics2::EnableRevoluteJointMotor" || selector == "Physics2::EnableWheelJointMotor" || selector == "Physics2::FrictionJointMaxForce" || selector == "Physics2::FrictionJointMaxTorque" || selector == "Physics2::GearJointRatio" || selector == "Physics2::MotorJointAngularOffset" || selector == "Physics2::MotorJointCorrectionFactor" || selector == "Physics2::MotorJointMaxForce" || selector == "Physics2::MotorJointMaxTorque" || selector == "Physics2::MotorJointOffset" || selector == "Physics2::MouseJointDampingRatio" || selector == "Physics2::MouseJointFrequency" || selector == "Physics2::MouseJointMaxForce" || selector == "Physics2::PrismaticJointLimits" || selector == "Physics2::PrismaticJointMaxMotorForce" || selector == "Physics2::PrismaticJointMotorSpeed" || selector == "Physics2::RevoluteJointLimits" || selector == "Physics2::RevoluteJointMaxMotorTorque" || selector == "Physics2::RopeJointMaxLength" || selector == "Physics2::WeldJointDampingRatio" || selector == "Physics2::WeldJointFrequency" || selector == "Physics2::WheelJointDampingRatio" || selector == "Physics2::WheelJointFrequency" || selector == "Physics2::RevoluteJointMotorSpeed" || selector == "Physics2::EnableRevoluteJointLimits" || selector == "Physics2::WheelJointMaxMotorTorque" || selector == "Physics2::WheelJointMotorSpeed"
                AllBinary.adjustJoint(AllBinary.physics(this.state), this.type__pGDInstruction, this)
                return true
            elseif selector == "Physics2::Gravity"
                AllBinary.gravity(AllBinary.physics(this.state), AllBinary.n(this, (2 % Int32)), AllBinary.n(this, (3 % Int32)))
                return true
            elseif selector == "Physics2::TimeScale"
                AllBinary.timeScale(AllBinary.physics(this.state), AllBinary.n(this, (2 % Int32)))
                return true
            elseif selector == "Physics2::JointReactionForce"
                return this.inverted_pGDInstruction != AllBinary.matches(this, AllBinary.reactionForce(AllBinary.physics(this.state), (jToInt32(AllBinary.n(this, (2 % Int32))) % Int32)), (3 % Int32))
            elseif selector == "Physics2::MouseJointTarget"
                AllBinary.target(AllBinary.physics(this.state), (jToInt32(AllBinary.n(this, (2 % Int32))) % Int32), AllBinary.n(this, (3 % Int32)), AllBinary.n(this, (4 % Int32)))
                return true
            elseif selector == "Physics2::Remove joint"
                AllBinary.remove(AllBinary.physics(this.state), (jToInt32(AllBinary.n(this, (2 % Int32))) % Int32))
                return true
            elseif selector == "HasAnyTouchOrMouseStarted" || selector == "HasAnyTouchStarted"
                return this.inverted_pGDInstruction != this.state.touchStarted
            elseif selector == "KeyFromTextJustPressed"
                return this.inverted_pGDInstruction != AllBinary.justPressed(this.state, AllBinary.s(this, (1 % Int32)))
            elseif selector == "SetBooleanVariable"
                if jContains(name, ".")
                    local booleanOwner = AllBinary.owner(this, name)
                    local current::Bool = AllBinary.has(this.variables, booleanOwner, name) && AllBinary.equals(true, AllBinary.get(this.variables, booleanOwner, name))
                    AllBinary.set(this.variables, booleanOwner, name, AllBinary.flag(this, current))
                    return true
                end
                AllBinary.put(this.state.eventNumbers, name, (AllBinary.flag(this, AllBinary.getOrDefault(this.state.eventNumbers, name, 0.0) != (0 % Int32)) ? 1.0 : 0.0))
                return true
            elseif selector == "BooleanVariable"
                if jContains(name, ".")
                    booleanOwner = AllBinary.owner(this, name)
                    current = AllBinary.has(this.variables, booleanOwner, name) && AllBinary.equals(true, AllBinary.get(this.variables, booleanOwner, name))
                    return this.inverted_pGDInstruction != (current == (AllBinary.p(this, (1 % Int32)) == "true"))
                end
                return this.inverted_pGDInstruction != ((AllBinary.getOrDefault(this.state.eventNumbers, name, 0.0) != (0 % Int32)) == (AllBinary.p(this, (1 % Int32)) == "true"))
            elseif selector == "VarGlobalTxt"
                begin
                    local variable = AllBinary.structurePath(this, name)
                    value = (AllBinary.has(this.variables, this.game, variable) ? jstr(AllBinary.get(this.variables, this.game, variable)) : AllBinary.getOrDefault(this.game.implicitStructureStrings, variable, ""))
                    return this.inverted_pGDInstruction != AllBinary.compare(GDInstructionOperands, jCompareTo(value, AllBinary.s(this, (2 % Int32))), AllBinary.p(this, (1 % Int32)), (0 % Int32))
                end
            elseif selector == "BuiltinCommonInstructions::CompareStrings"
                if jEndsWith(name, ".ObjectName()") && AllBinary.hasPointerInput(this.state)
                    AllBinary.collect(this, jSubstring(name, (0 % Int32), jLength(name) - jLength(".ObjectName()")), this.selection)
                    for candidate in jIterable(this.selection)
                        if (AllBinary.pressing(this.state, candidate) || AllBinary.clicked(this.state, candidate)) && AllBinary.compare(GDInstructionOperands, AllBinary.compareTo(candidate.gdObject.name, AllBinary.s(this, (2 % Int32))), AllBinary.p(this, (1 % Int32)), (0 % Int32))
                            return !this.inverted_pGDInstruction
                        end
                    end
                    return this.inverted_pGDInstruction
                end
                return this.inverted_pGDInstruction != AllBinary.compare(GDInstructionOperands, jCompareTo(AllBinary.s(this, (0 % Int32)), AllBinary.s(this, (2 % Int32))), AllBinary.p(this, (1 % Int32)), (0 % Int32))
            elseif selector == "TimerPaused"
                return this.inverted_pGDInstruction != AllBinary.timerPaused(this.state, AllBinary.s(this, (1 % Int32)))
            elseif selector == "PauseTimer"
                AllBinary.pauseTimer(this.state, AllBinary.s(this, (1 % Int32)), true)
                return true
            elseif selector == "UnPauseTimer"
                AllBinary.pauseTimer(this.state, AllBinary.s(this, (1 % Int32)), false)
                return true
            elseif selector == "RepeatEveryXSeconds::Repeat"
                return this.inverted_pGDInstruction != AllBinary.repeatEvery(this.state, AllBinary.s(this, (1 % Int32)), AllBinary.n(this, (2 % Int32)))
            elseif selector == "Timer"
                return this.inverted_pGDInstruction != (AllBinary.timerSeconds(this.state, AllBinary.s(this, (2 % Int32))) >= AllBinary.n(this, (1 % Int32)))
            elseif selector == "KeyFromTextReleased"
                return this.inverted_pGDInstruction != AllBinary.justReleased(this.state, AllBinary.s(this, (1 % Int32)))
            elseif selector == "CompareTimer"
                return this.inverted_pGDInstruction != AllBinary.matches(this, AllBinary.timerSeconds(this.state, AllBinary.s(this, (1 % Int32))), (2 % Int32))
            elseif selector == "Inventories::HasItem"
                local item = AllBinary.s(this, (2 % Int32))
                local itemCount = jstr(jstr(jstr(jstr("Inventories.") * jstr(AllBinary.s(this, (1 % Int32)))) * jstr(".")) * jstr(item)) * jstr(".Count")
                return this.inverted_pGDInstruction != (!Base.isempty(item) && AllBinary.has(this.variables, this.scene, itemCount) && AllBinary.doubleValue(((AllBinary.get(this.variables, this.scene, itemCount)))) > (0 % Int32))
            elseif selector == "Inventories::AddItem" || selector == "Inventories::RemoveItem"
                return AllBinary.processExtensionParams(AllBinary.get(this.behaviorExpressions_pGDInstruction, this.type__pGDInstruction), Any["", AllBinary.s(this, (1 % Int32)), AllBinary.s(this, (2 % Int32))], jNewArray(Int32, (3 % Int32), Int32(0)), jNewArray(Int64, (3 % Int32), Int64(0)), jNewArray(Float32, (3 % Int32), 0.0f0))
            elseif selector == "Sticker::IsStuck" || selector == "Sticker::Sticker::IsStuck"
                begin
                    local first = ((this.type__pGDInstruction == "Sticker::IsStuck") ? (1 % Int32) : (0 % Int32))
                    AllBinary.collect(this, AllBinary.p(this, first), this.selection)
                    local parents = AllBinary.newArrayList()
                    AllBinary.collect(this, AllBinary.p(this, first + (2 % Int32)), parents)
                    if this.resultNode_pGDInstruction >= (0 % Int32)
                        local matches = AllBinary.picks(this.state, this.resultNode_pGDInstruction)
                        AllBinary.reset(matches)
                        local found::Bool = false
                        for child in jIterable(this.selection)
                            AllBinary.consider(matches, child)
                            local attached::Bool = false
                            for parent in jIterable(parents)
                                if AllBinary.attached(this.state, child, parent)
                                    attached = true
                                    break
                                end
                            end
                            if attached != this.inverted_pGDInstruction
                                AllBinary.include_(matches, child)
                                found = true
                            end
                        end
                        return found
                    end
                    for child in jIterable(this.selection)
                        for parent in jIterable(parents)
                            if AllBinary.attached(this.state, child, parent)
                                return !this.inverted_pGDInstruction
                            end
                        end
                    end
                    return this.inverted_pGDInstruction
                end
            elseif selector == "Distance"
                if this.distanceTargets_pGDInstruction
                    return AllBinary.selectDistanceTargets(this)
                end
                if this.resultNode_pGDInstruction >= (0 % Int32)
                    return AllBinary.objects(this, name, index, picked)
                end
                AllBinary.collect(this, name, this.selection)
                local destinationsForDistance = AllBinary.newArrayList()
                AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), destinationsForDistance)
                local distanceLimit::Float64 = AllBinary.n(this, (2 % Int32))
                for from in jIterable(this.selection)
                    if AllBinary.isDestroyed(from)
                        continue
                    end
                    for to in jIterable(destinationsForDistance)
                        if from === to || AllBinary.isDestroyed(to)
                            continue
                        end
                        local dx::Float64 = jSub(AllBinary.CenterX(to.gdObject), AllBinary.CenterX(from.gdObject))
                        local dy::Float64 = jSub(AllBinary.CenterY(to.gdObject), AllBinary.CenterY(from.gdObject))
                        if this.inverted_pGDInstruction != (jMath_sqrt(dx * dx + dy * dy) < distanceLimit)
                            AllBinary.pick(this, picked, from)
                            return true
                        end
                    end
                end
                return false
            elseif selector == "LinkTools::LinkPathFinding::MoveTo" || selector == "LinkTools::LinkPathFinding::ForgetPath" || selector == "LinkTools::LinkPathFinding::HasReachedNode" || selector == "LinkTools::LinkPathFinding::HasReachedDestination" || selector == "LinkTools::LinkPathFinding::IsMoving"
                return this.inverted_pGDInstruction != AllBinary.pathAction(GDLinkedGrid, this, jSubstring(this.type__pGDInstruction, jAdd(jLastIndexOf(this.type__pGDInstruction, "::"), (2 % Int32))))
            elseif selector == "LinkTools::CanReach"
                return AllBinary.canReach(this, picked)
            elseif selector == "LinkTools::CanReachWithMaxWeight" || selector == "LinkTools::CanReachWithMaxLength"
                return this.inverted_pGDInstruction != AllBinary.reach(GDLinkedGrid, this, this.resultNode_pGDInstruction, (this.type__pGDInstruction == "LinkTools::CanReachWithMaxWeight"))
            elseif selector == "Isometry::SnapObjectToIsometricVirtualGrid"
                return AllBinary.snap(GDLinkedGrid, this)
            elseif selector == "LinkTools::LinkIsometricRectangularNeighbors"
                return AllBinary.linkIsometric(GDLinkedGrid, this)
            elseif selector == "MinesweeperFunctions::CalculateGridNeighbors"
                return AllBinary.calculateGridNeighbors(this)
            elseif selector == "LinkTools::LinkHexagonalNeighbors"
                return AllBinary.linkHexagonalNeighbors(this, picked)
            elseif selector == "LinkedObjects::PickObjectsLinkedTo"
                AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
                local sources = AllBinary.newArrayList()
                AllBinary.collect(this, AllBinary.p(this, (2 % Int32)), sources)
                if !AllBinary.isEmpty(sources) && jArrayLength(picked) > (0 % Int32)
                    local source = AllBinary.sourceLayer(this, sources)
                    AllBinary.clear(sources)
                    AllBinary.add(sources, source)
                end
                local linked = AllBinary.picks(this.state, this.resultNode_pGDInstruction)
                AllBinary.reset(linked)
                local foundLink::Bool = false
                for candidate in jIterable(this.selection)
                    AllBinary.consider(linked, candidate)
                    for source in jIterable(sources)
                        if AllBinary.contains(candidate.linkedGDGameLayerList, source) || AllBinary.contains(source.linkedGDGameLayerList, candidate)
                            AllBinary.include_(linked, candidate)
                            if !foundLink
                                AllBinary.pick(this, picked, candidate)
                            end
                            foundLink = true
                            break
                        end
                    end
                end
                return this.inverted_pGDInstruction != foundLink
            elseif selector == "LinkedObjects::RemoveLinkBetween"
                AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
                local linkedPartners = AllBinary.newArrayList()
                AllBinary.collect(this, AllBinary.p(this, (2 % Int32)), linkedPartners)
                for source in jIterable(this.selection)
                    for partner in jIterable(linkedPartners)
                        AllBinary.remove(source.linkedGDGameLayerList, partner)
                        AllBinary.remove(partner.linkedGDGameLayerList, source)
                    end
                end
                return true
            elseif selector == "LinkedObjects::RemoveAllLinksOf"
                AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
                for selectedOwner in jIterable(picked)
                    if selectedOwner !== nothing && AllBinary.contains(this.selection, selectedOwner)
                        AllBinary.clear(this.selection)
                        AllBinary.add(this.selection, selectedOwner)
                        break
                    end
                end
                for linkedOwner in jIterable(this.selection)
                    AllBinary.unlinkAll(GDInstruction, linkedOwner)
                end
                return true
            elseif selector == "RectangleMovement::MoveToNearestCorner" || selector == "RectangleMovement::MoveAlongBorderOfObject"
                return AllBinary.followRectangleBorder(this, picked)
            elseif selector == "LinkedObjects::LinkObjects"
                AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
                if this.createdOrbitTarget_pGDInstruction && AllBinary.size(this.selection) > (1 % Int32)
                    AllBinary.clear(AllBinary.subList(this.selection, (0 % Int32), AllBinary.size(this.selection) - (1 % Int32)))
                end
                local partners = AllBinary.newArrayList()
                AllBinary.collect(this, AllBinary.p(this, (2 % Int32)), partners)
                if jArrayLength(this.instanceFilters) > (0 % Int32) && jArrayLength(picked) == (1 % Int32)
                    AllBinary.restrictLinkSource(GDInstruction, this.selection, picked[(0 % Int32) + 1])
                    AllBinary.restrictLinkSource(GDInstruction, partners, picked[(0 % Int32) + 1])
                end
                if this.nearestNode >= (0 % Int32) && AllBinary.containsKey(this.state.nearestByNode, this.nearestNode)
                    local nearest = AllBinary.get(this.state.nearestByNode, this.nearestNode)
                    if AllBinary.contains(this.selection, nearest)
                        AllBinary.clear(this.selection)
                        AllBinary.add(this.selection, nearest)
                    end
                    if AllBinary.contains(partners, nearest)
                        AllBinary.clear(partners)
                        AllBinary.add(partners, nearest)
                    end
                end
                for first in jIterable(this.selection)
                    for second in jIterable(partners)
                        AllBinary.link(GDInstruction, first, second)
                    end
                end
                return true
            elseif selector == "CharacterMovement::ChooseAnimationDirection"
                return AllBinary.objects(this, AllBinary.p(this, (1 % Int32)), index, picked)
            elseif selector == "PickRandomInstance" || selector == "AjoutHasard"
                return AllBinary.objects(this, (Base.isempty(AllBinary.p(this, (1 % Int32))) ? name : AllBinary.p(this, (1 % Int32))), index, picked)
            elseif selector == "ObjectStack::Contains" || selector == "ObjectStack::ContainsAt" || selector == "ObjectStack::HasOnTop" || selector == "ObjectStack::ContainsBetween"
                return AllBinary.objects(this, AllBinary.p(this, (3 % Int32)), index, picked)
            elseif selector == "SnapToGrid::SnapObjectToVirtualGrid"
                return AllBinary.objects(this, AllBinary.p(this, (1 % Int32)), index, picked)
            elseif selector == "AjoutObjConcern" || selector == "PickAllInstances"
                AllBinary.collect(this, (Base.isempty(AllBinary.p(this, (1 % Int32))) ? name : AllBinary.p(this, (1 % Int32))), this.selection)
                return !this.inverted_pGDInstruction
            elseif selector == "Raycaster3D::RaycastFromCameraCenter"
                return this.inverted_pGDInstruction != AllBinary.castViewRay(this, picked)
            elseif selector == "SceneInstancesCount"
                return this.inverted_pGDInstruction != AllBinary.matches(this, AllBinary.countInstances(this, AllBinary.p(this, (1 % Int32)), false), (2 % Int32))
            elseif selector == "BuiltinCommonInstructions::CompareNumbers" || selector == "Egal"
                return this.inverted_pGDInstruction != AllBinary.matches(this, AllBinary.n(this, (0 % Int32)), (1 % Int32))
            elseif selector == "RenderToSprite::RenderObject"
                begin
                    AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
                    if AllBinary.isEmpty(this.selection)
                        return false
                    end
                    local sprites = AllBinary.newArrayList()
                    AllBinary.collect(this, AllBinary.p(this, (2 % Int32)), sprites)
                    if AllBinary.isEmpty(sprites)
                        return false
                    end
                    target = (this.createdOrbitTarget_pGDInstruction ? AllBinary.get(sprites, AllBinary.size(sprites) - (1 % Int32)) : AllBinary.sourceLayer(this, sprites))
                    return AllBinary.renderStroke(this.state, AllBinary.sourceLayer(this, this.selection), target)
                end
            elseif selector == "AllBinaryProject::Show"
                begin
                    AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
                    if AllBinary.isEmpty(this.selection)
                        return true
                    end
                    local canvas = AllBinary.pickedViewLayer(this)
                    if canvas.renderView == staticGet_EMPTY(GDRenderView)
                        canvas.renderView = AllBinary.newGDRenderView()
                    end
                    AllBinary.showProject(canvas.renderView, AllBinary.s(this, (2 % Int32)), (jToInt32(AllBinary.n(this, (3 % Int32))) % Int32), (jToInt32(AllBinary.n(this, (4 % Int32))) % Int32))
                    return true
                end
            elseif selector == "RenderToSprite::RenderScene"
                begin
                    AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
                    if AllBinary.isEmpty(this.selection)
                        return true
                    end
                    target = AllBinary.pickedViewLayer(this)
                    if target.renderView == staticGet_EMPTY(GDRenderView)
                        target.renderView = AllBinary.newGDRenderView()
                    end
                    AllBinary.capture(target.renderView, this.state.layerManager, AllBinary.cameraLeft(this.state, ""), AllBinary.cameraTop(this.state, ""), AllBinary.SceneWindowWidth(this.util), AllBinary.SceneWindowHeight(this.util), AllBinary.p(this, (2 % Int32)))
                    return true
                end
            elseif selector == "FixCamera"
                begin
                    AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
                    if AllBinary.isEmpty(this.selection)
                        return true
                    end
                    local focus = AllBinary.pickedViewLayer(this).gdObject
                    local camera = AllBinary.s(this, (6 % Int32))
                    local width::Int32 = AllBinary.SceneWindowWidth(this.util)
                    local height::Int32 = AllBinary.SceneWindowHeight(this.util)
                    left = jAs(Int32, Base.max((jToInt32(AllBinary.n(this, (2 % Int32))) % Int32), Base.min((jToInt32(AllBinary.n(this, (4 % Int32))) % Int32) - width, jAdd(AllBinary.X(focus), jDivide((jSub(focus.width, width)), (2 % Int32))))))
                    local top::Int32 = Base.max((jToInt32(AllBinary.n(this, (3 % Int32))) % Int32), Base.min((jToInt32(AllBinary.n(this, (5 % Int32))) % Int32) - height, jAdd(AllBinary.Y(focus), jDivide((jSub(focus.height, height)), (2 % Int32)))))
                    AllBinary.centerWorldView(this.state, camera, left, top)
                    return true
                end
            elseif selector == "CentreCamera" || selector == "CenterCameraOnObject"
                AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
                if !AllBinary.isEmpty(this.selection)
                    focus = AllBinary.get(this.selection, (0 % Int32)).gdObject
                    camera = AllBinary.s(this, (3 % Int32))
                    left = jAs(Int32, jSub(jAdd(AllBinary.X(focus), jDivide(focus.width, (2 % Int32))), jDivide(AllBinary.SceneWindowWidth(this.util), (2 % Int32))))
                    top = jAs(Int32, jSub(jAdd(AllBinary.Y(focus), jDivide(focus.height, (2 % Int32))), jDivide(AllBinary.SceneWindowHeight(this.util), (2 % Int32))))
                    if this.roomView_pGDInstruction
                        AllBinary.centerWorldView(this.state, camera, left, top)
                        return true
                    end
                    local physicsTarget::Bool = AllBinary.hasPhysics(this.state) && AllBinary.hasAnchor(AllBinary.physics(this.state), AllBinary.get(this.selection, (0 % Int32)), "Center")
                    if physicsTarget && (jEqualsIgnoreCase("yes", AllBinary.p(this, (2 % Int32))) || jEqualsIgnoreCase("true", AllBinary.p(this, (2 % Int32))))
                        AllBinary.followCamera(AllBinary.physics(this.state), camera, AllBinary.get(this.selection, (0 % Int32)))
                    end
                    if AllBinary.usesGroupCamera(this.state, camera) || AllBinary.hasBodies(this.state.platforms) || AllBinary.usesGrid(this.state.topDown, AllBinary.get(this.selection, (0 % Int32))) || AllBinary.hasPhysics(this.state)
                        AllBinary.centerWorldView(this.state, camera, left, top)
                    else
                        AllBinary.setCameraOrigin(this, camera, jAdd(AllBinary.cameraLeft(this.state, camera), left), jAdd(AllBinary.cameraTop(this.state, camera), top))
                    end
                end
                return true
            elseif selector == "SceneJustResumed"
                return this.inverted_pGDInstruction != this.state.resumed
            elseif selector == "WithThreeJS::Rotate3DCameraLikeHead"
                local sign::Int32 = (("-" == AllBinary.p(this, (1 % Int32))) ? -(1 % Int32) : (1 % Int32))
                if ("=" == AllBinary.p(this, (1 % Int32)))
                    this.state.cameraPitch = (0 % Int32)
                    this.state.cameraYaw = (0 % Int32)
                end
                if !Base.isempty(AllBinary.p(this, (2 % Int32)))
                    let jO = this.state; jO.cameraPitch = jCompound(jAdd, jO.cameraPitch, Float64(sign) * AllBinary.n(this, (2 % Int32))); end
                end
                if !Base.isempty(AllBinary.p(this, (3 % Int32)))
                    let jO = this.state; jO.cameraYaw = jCompound(jAdd, jO.cameraYaw, Float64(sign) * AllBinary.n(this, (3 % Int32))); end
                end
                return true
            elseif selector == "ChangeTimeScale"
                local scale::Float64 = AllBinary.n(this, (1 % Int32))
                if scale >= 0.0 && AllBinary.isFinite(Double, scale)
                    this.state.timeScale = scale
                end
                return true
            elseif selector == "ChangeLayerTimeScale"
                local layerScale::Float64 = AllBinary.n(this, (2 % Int32))
                if layerScale >= 0.0 && AllBinary.isFinite(Double, layerScale)
                    AllBinary.put(this.state.layerTimeScale, AllBinary.s(this, (1 % Int32)), layerScale)
                end
                return true
            elseif selector == "TimeScale"
                return this.inverted_pGDInstruction != AllBinary.matches(this, this.state.timeScale, (1 % Int32))
            elseif selector == "CameraCenterX"
                return this.inverted_pGDInstruction != AllBinary.matches(this, jAdd(AllBinary.cameraLeft(this.state, AllBinary.s(this, (3 % Int32))), jDivide(AllBinary.SceneWindowWidth(this.util), 2.0)), (1 % Int32))
            elseif selector == "CameraCenterY"
                return this.inverted_pGDInstruction != AllBinary.matches(this, jAdd(AllBinary.cameraTop(this.state, AllBinary.s(this, (3 % Int32))), jDivide(AllBinary.SceneWindowHeight(this.util), 2.0)), (1 % Int32))
            elseif selector == "LayerTimeScale"
                return this.inverted_pGDInstruction != AllBinary.matches(this, AllBinary.getOrDefault(this.state.layerTimeScale, AllBinary.s(this, (1 % Int32)), 1.0), (2 % Int32))
            else
                return AllBinary.objects(this, name, index, picked)
            end
        end
end


function withNumberFilter(this::GDInstruction, name, operator, value, inverted)
        AllBinary.add(this.numberFilters_pGDInstruction, Any[name, operator, value, jstr(inverted)])
        return this
end


function matchesNumbers(this::GDInstruction, anyType::jOverloadType(:GDObject))
        for filter in jIterable(this.numberFilters_pGDInstruction)
            local value::Float64 = AllBinary.numericVariable(this, anyType, filter[(0 % Int32) + 1])
            if (filter[(3 % Int32) + 1] == "true") == AllBinary.compare(GDInstructionOperands, value, filter[(1 % Int32) + 1], AllBinary.number(this, filter[(2 % Int32) + 1]))
                return false
            end
        end
        return true
end


function withStringFilter(this::GDInstruction, name, operator, text, inverted)
        AllBinary.add(this.stringFilters_pGDInstruction, Any[name, operator, text, jstr(inverted)])
        return this
end


function withCaptionFilter(this::GDInstruction, operator, text, inverted)
        AllBinary.add(this.captionFilters_pGDInstruction, Any[operator, text, jstr(inverted)])
        return this
end


function matchesCaptions(this::GDInstruction, layer::jOverloadType(:GDGameLayer))
        for filter in jIterable(this.captionFilters_pGDInstruction)
            local comparison::Int32 = AllBinary.compareTo(AllBinary.Text(layer), AllBinary.text(this, filter[(1 % Int32) + 1]))
            if (filter[(2 % Int32) + 1] == "true") == AllBinary.compare(GDInstructionOperands, comparison, filter[(0 % Int32) + 1], (0 % Int32))
                return false
            end
        end
        return true
end


function matchesStrings(this::GDInstruction, anyType::jOverloadType(:GDObject))
        for filter in jIterable(this.stringFilters_pGDInstruction)
            local stored = (AllBinary.has(this.variables, anyType, filter[(0 % Int32) + 1]) ? AllBinary.toString(AllBinary.get(this.variables, anyType, filter[(0 % Int32) + 1])) : "")
            if (filter[(3 % Int32) + 1] == "true") == AllBinary.compare(GDInstructionOperands, jCompareTo(stored, AllBinary.text(this, filter[(2 % Int32) + 1])), filter[(1 % Int32) + 1], (0 % Int32))
                return false
            end
        end
        return true
end


function withAccumulatedForce(this::GDInstruction)
        this.accumulatedForce_pGDInstruction = true
        return this
end


function withBehaviorAction(this::GDInstruction, node::jOverloadType(:GDNode), defaults)
        this.behaviorAction_pGDInstruction = true
        AllBinary.put(this.behaviorExpressions_pGDInstruction, this.type__pGDInstruction, node)
        this.behaviorDefaults_pGDInstruction = defaults
        return this
end


function withHealthDefaults(this::GDInstruction, initial, maximum)
        this.healthDefaults_pGDInstruction = Vector{Any}[Any["Health", "Number", initial], Any["CurrentHealth", "Number", initial], Any["MaxHealth", "Number", maximum]]
        return this
end


function withSwipe(this::GDInstruction, seconds, distance)
        seconds = jAs(Float64, seconds)
        distance = jAs(Float64, distance)
        this.swipeSeconds_pGDInstruction = seconds
        this.swipeDistance_pGDInstruction = distance
        return this
end


function withBehaviorExpression(this::GDInstruction, function_, node::jOverloadType(:GDNode))
        AllBinary.put(this.behaviorExpressions_pGDInstruction, function_, node)
        return this
end


function behaviorValue(this::GDInstruction, layer::jOverloadType(:GDGameLayer), function_, argument)
        local name = jReplace(function_, "::this.gdUtil.", "::")
        if jEndsWith(name, "::JoystickAngle")
            return jAs(Float64, AllBinary.joystick(this.state, layer, true))
        end
        if jEndsWith(name, "::JoystickForce")
            return jAs(Float64, AllBinary.joystick(this.state, layer, false))
        end
        if jEndsWith(name, ".ObjectStack::Height")
            return Float64(AllBinary.size(AllBinary.stack(this.state, layer)))
        end
        if jEndsWith(name, ".ObjectStack::HeightOf")
            local elements = AllBinary.newArrayList()
            AllBinary.collect(this, jTrim(argument), elements)
            if AllBinary.isEmpty(elements)
                return Float64(-(1 % Int32))
            end
            local stack = AllBinary.stack(this.state, layer)
            if this.selected < AllBinary.size(this.selection) && AllBinary.contains(elements, AllBinary.get(this.selection, this.selected))
                return jAs(Float64, AllBinary.indexOf(stack, AllBinary.get(this.selection, this.selected)))
            end
            return jAs(Float64, AllBinary.indexOf(stack, AllBinary.sourceLayer(this, elements)))
        end
        if jEndsWith(name, ".ObjectSpawner::SpawnerCapacity")
            return jAs(Float64, AllBinary.spawner(this.state, layer).capacity)
        end
        if jEndsWith(name, ".ObjectSpawner::SpawnPeriod")
            return jAs(Float64, AllBinary.spawner(this.state, layer).period)
        end
        if jEndsWith(name, "::AimingAngle") || jContains(name, ".PlayingCard::")
            return jAs(Float64, jSuperInvoke(AllBinary.behaviorValue, GDInstructionOperands, this, layer, function_, argument))
        end
        local expression = AllBinary.get(this.behaviorExpressions_pGDInstruction, name)
        if expression === nothing
            return jAs(Float64, jSuperInvoke(AllBinary.behaviorValue, GDInstructionOperands, this, layer, function_, argument))
        end
        local behavior = jSubstring(name, jAdd(jIndexOf(name, UInt16('.')), (1 % Int32)), jIndexOf(name, "::"))
        local arguments = (Base.isempty(argument) ? Any["", layer, behavior] : Any["", layer, behavior, AllBinary.number(this, argument)])
        AllBinary.processExtensionParams(expression, arguments, jNewArray(Int32, jArrayLength(arguments), Int32(0)), jNewArray(Int64, jArrayLength(arguments), Int64(0)), jNewArray(Float32, jArrayLength(arguments), 0.0f0))
        return jAs(Float64, AllBinary.doubleValue(((AllBinary.getReturnValue(expression)))))
end


function withButtonFilter(this::GDInstruction, type_, inverted)
        this.buttonFilter_pGDInstruction = type_
        this.buttonInverted_pGDInstruction = inverted
        return this
end


function buttonMatches(this::GDInstruction, layer::jOverloadType(:GDGameLayer), type_)
        if !AllBinary.layerVisible(this.state, layer.gdObject.gdLayerName)
            return false
        end
        if jEndsWith(type_, "::IsClicked")
            return AllBinary.clicked(this.state, layer)
        end
        if jEndsWith(type_, "::IsPressed")
            return AllBinary.pressing(this.state, layer)
        end
        if jEndsWith(type_, "::IsPressedOutside")
            return AllBinary.pressedOutside(this.state, layer)
        end
        local over::Bool = AllBinary.hovered(this.state, layer, AllBinary.MouseX(this.util), AllBinary.MouseY(this.util))
        if jEndsWith(type_, "::IsHovered")
            return over && !AllBinary.pressing(this.state, layer)
        end
        return !over && !AllBinary.pressing(this.state, layer) && !AllBinary.pressedOutside(this.state, layer)
end


function withPointerSelection(this::GDInstruction, name)
        this.pointerSelection = name
        return this
end


function withCollisionOrigin(this::GDInstruction, x, y)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        this.originX_pGDInstruction = x
        this.originY_pGDInstruction = y
        return this
end


function withPointerSource(this::GDInstruction)
        this.pointerSource = true
        return this
end


function withPointerFilter(this::GDInstruction)
        this.pointerFilter_pGDInstruction = true
        return this
end


function withCreatedMarchingField(this::GDInstruction, width, height)
        this.fieldCellWidth_pGDInstruction = width
        this.fieldCellHeight_pGDInstruction = height
        return AllBinary.withNewestInstance(this)
end


function withNewestStackMember(this::GDInstruction)
        this.newestStackMember_pGDInstruction = true
        return this
end


function withCreatedOrbitTarget(this::GDInstruction)
        return AllBinary.withNewestInstance(this)
end


function withNewestInstance(this::GDInstruction)
        this.createdOrbitTarget_pGDInstruction = true
        return this
end


function withPlatformCollisionSelection(this::GDInstruction)
        this.platformCollisionSelection_pGDInstruction = true
        return this
end


function withIteratedCollisionTarget(this::GDInstruction)
        this.iteratedCollisionTarget_pGDInstruction = true
        return this
end


function withCollisionSlot(this::GDInstruction, slot)
        this.collisionSlot_pGDInstruction = slot
        return this
end


function tileOverlap(::Type{GDInstruction}, map::jOverloadType(:GDGameLayer), left, top, right, bottom)
        initializeJavaClass(GDInstruction)
        left = jAs(Float64, left)
        top = jAs(Float64, top)
        right = jAs(Float64, right)
        bottom = jAs(Float64, bottom)
        local surfaces = jArrayLocal(Int32, map.tileSurfaces)
        let
            local i::Int32 = (0 % Int32)
            while i < jArrayLength(surfaces)
            if right > jAdd(AllBinary.getXP(map), surfaces[i + 1]) && bottom > jAdd(AllBinary.getYP(map), surfaces[i + (1 % Int32) + 1]) && left < jAdd(AllBinary.getXP(map), surfaces[i + (2 % Int32) + 1]) && top < jAdd(AllBinary.getYP(map), surfaces[i + (3 % Int32) + 1])
                return true
            end
                i += (4 % Int32)
            end
        end
        return false
end


function intersectsTiles(::Type{GDInstruction}, map::jOverloadType(:GDGameLayer), other::jOverloadType(:GDGameLayer))
        initializeJavaClass(GDInstruction)
        local surfaces = jArrayLocal(Int32, other.tileSurfaces)
        if surfaces === staticGet_NO_TILE_SURFACES(GDGameLayer)
            return AllBinary.tileOverlap(GDInstruction, map, AllBinary.property(GDInstructionOperands, other.gdObject, "BoundingBoxLeft"), AllBinary.property(GDInstructionOperands, other.gdObject, "BoundingBoxTop"), AllBinary.property(GDInstructionOperands, other.gdObject, "BoundingBoxRight"), AllBinary.property(GDInstructionOperands, other.gdObject, "BoundingBoxBottom"))
        end
        let
            local i::Int32 = (0 % Int32)
            while i < jArrayLength(surfaces)
            if AllBinary.tileOverlap(GDInstruction, map, jAdd(AllBinary.getXP(other), surfaces[i + 1]), jAdd(AllBinary.getYP(other), surfaces[i + (1 % Int32) + 1]), jAdd(AllBinary.getXP(other), surfaces[i + (2 % Int32) + 1]), jAdd(AllBinary.getYP(other), surfaces[i + (3 % Int32) + 1]))
                return true
            end
                i += (4 % Int32)
            end
        end
        return false
end


function orbitContact(::Type{GDInstruction}, surface::jOverloadType(:GDObject), moving::jOverloadType(:GDObject), contact)
        initializeJavaClass(GDInstruction)
        local angle::Float64 = jMath_toRadians(AllBinary.Angle(surface))
        local cos::Float64 = jMath_cos(angle)
        local sin::Float64 = jMath_sin(angle)
        local dx::Float64 = jSub(AllBinary.CenterX(moving), AllBinary.CenterX(surface))
        local dy::Float64 = jSub(AllBinary.CenterY(moving), AllBinary.CenterY(surface))
        local c::Float64 = Base.abs(cos)
        local s::Float64 = Base.abs(sin)
        if jMul((2 % Int32), Base.abs(dx)) > jAdd(jAdd(moving.width, jMul(c, surface.width)), jMul(s, surface.height)) || jMul((2 % Int32), Base.abs(dy)) > jAdd(jAdd(moving.height, jMul(s, surface.width)), jMul(c, surface.height))
            return false
        end
        local u::Float64 = dx * cos + dy * sin
        local v::Float64 = dy * cos - dx * sin
        local along::Float64 = jSub(jMul((jAdd(jAdd(surface.width, jMul(c, moving.width)), jMul(s, moving.height))), 0.5), Base.abs(u))
        local across::Float64 = jSub(jMul((jAdd(jAdd(surface.height, jMul(s, moving.width)), jMul(c, moving.height))), 0.5), Base.abs(v))
        if along < 0.0 || across < 0.0
            return false
        end
        if jArrayLength(contact) == (3 % Int32)
            local sign::Float64 = jMath_copySign(1.0, (along < across ? u : v))
            contact[(0 % Int32) + 1] = sign * ((along < across ? cos : -sin))
            contact[(1 % Int32) + 1] = sign * ((along < across ? sin : cos))
            contact[(2 % Int32) + 1] = jAdd(Base.min(along, across), (1 % Int32))
        end
        return true
end


function fieldContact(::Type{GDInstruction}, field::jOverloadType(:GDMarchingField), body::jOverloadType(:GDGameLayer), displacement)
        initializeJavaClass(GDInstruction)
        local left::Float64 = AllBinary.edgeCoordinate(GDInstructionOperands, body, "BoundingBoxLeft")
        local right::Float64 = AllBinary.edgeCoordinate(GDInstructionOperands, body, "BoundingBoxRight")
        local top::Float64 = AllBinary.edgeCoordinate(GDInstructionOperands, body, "BoundingBoxTop")
        local bottom::Float64 = AllBinary.edgeCoordinate(GDInstructionOperands, body, "BoundingBoxBottom")
        local west::Float64 = 0.0
        local east::Float64 = 0.0
        local north::Float64 = 0.0
        local south::Float64 = 0.0
        local bounds = jArrayLocal(Int32, AllBinary.hitboxes(field))
        let
            local i::Int32 = (0 % Int32)
            while i < jArrayLength(bounds)
            local x::Int32 = bounds[i + 1]
            local y::Int32 = bounds[i + (1 % Int32) + 1]
            local endX::Int32 = x + bounds[i + (2 % Int32) + 1]
            local endY::Int32 = y + bounds[i + (3 % Int32) + 1]
            if right <= Float64(x) || left >= Float64(endX) || top >= Float64(endY) || bottom <= Float64(y)
                @goto jNext91
            end
            if jArrayLength(displacement) == (0 % Int32)
                return true
            end
            west = Base.max(west, right - Float64(x))
            east = Base.max(east, Float64(endX) - left)
            north = Base.max(north, bottom - Float64(y))
            south = Base.max(south, Float64(endY) - top)
                @label jNext91
                i += (4 % Int32)
            end
        end
        if west == 0.0
            return false
        end
        local dx::Float64 = (west < east ? -jMath_ceil(west) : jMath_ceil(east))
        local dy::Float64 = (north < south ? -jMath_ceil(north) : jMath_ceil(south))
        displacement[(0 % Int32) + 1] = (Base.abs(dx) < Base.abs(dy) ? dx : 0.0)
        displacement[(1 % Int32) + 1] = (Base.abs(dx) < Base.abs(dy) ? 0.0 : dy)
        return true
end


function intersects(::Type{GDInstruction}, first::jOverloadType(:GDGameLayer), second::jOverloadType(:GDGameLayer))
        initializeJavaClass(GDInstruction)
        if first === second || AllBinary.isDestroyed(first) || AllBinary.isDestroyed(second)
            return false
        end
        if first.field != staticGet_EMPTY(GDMarchingField)
            return AllBinary.fieldContact(GDInstruction, first.field, second, staticGet_NO_CONTACT(GDInstruction))
        end
        if second.field != staticGet_EMPTY(GDMarchingField)
            return AllBinary.fieldContact(GDInstruction, second.field, first, staticGet_NO_CONTACT(GDInstruction))
        end
        if AllBinary.hasPathBox(first) && AllBinary.hasPathBox(second)
            return AllBinary.pathContact(first, second)
        end
        local a = first.gdObject
        local b = second.gdObject
        if b.orbitSurface && AllBinary.Angle(a) == (0 % Int32)
            return AllBinary.orbitContact(GDInstruction, b, a, staticGet_NO_CONTACT(GDInstruction))
        end
        if a.orbitSurface && AllBinary.Angle(b) == (0 % Int32)
            return AllBinary.orbitContact(GDInstruction, a, b, staticGet_NO_CONTACT(GDInstruction))
        end
        if AllBinary.Angle(a) == (0 % Int32) && AllBinary.Angle(b) == (0 % Int32) && a.width > (0 % Int32) && a.height > (0 % Int32) && b.width > (0 % Int32) && b.height > (0 % Int32)
            if jArrayLength(AllBinary.collisionParts(a)) > (0 % Int32) && jArrayLength(AllBinary.collisionParts(b)) == (0 % Int32)
                return AllBinary.intersectsCenteredParts(a, b)
            end
            if jArrayLength(AllBinary.collisionParts(b)) > (0 % Int32) && jArrayLength(AllBinary.collisionParts(a)) == (0 % Int32)
                return AllBinary.intersectsCenteredParts(b, a)
            end
        end
        if a.width > (0 % Int32) && b.width > (0 % Int32) && a.height > (0 % Int32) && b.height > (0 % Int32) && (AllBinary.property(GDInstructionOperands, a, "BoundingBoxRight") < AllBinary.property(GDInstructionOperands, b, "BoundingBoxLeft") || AllBinary.property(GDInstructionOperands, b, "BoundingBoxRight") < AllBinary.property(GDInstructionOperands, a, "BoundingBoxLeft") || AllBinary.property(GDInstructionOperands, a, "BoundingBoxBottom") < AllBinary.property(GDInstructionOperands, b, "BoundingBoxTop") || AllBinary.property(GDInstructionOperands, b, "BoundingBoxBottom") < AllBinary.property(GDInstructionOperands, a, "BoundingBoxTop"))
            return false
        end
        if first.tileSurfaces != staticGet_NO_TILE_SURFACES(GDGameLayer)
            return AllBinary.intersectsTiles(GDInstruction, first, second)
        end
        if second.tileSurfaces != staticGet_NO_TILE_SURFACES(GDGameLayer)
            return AllBinary.intersectsTiles(GDInstruction, second, first)
        end
        if b.width == (0 % Int32) && b.height == (0 % Int32) && a.width > (0 % Int32) && a.height > (0 % Int32)
            return AllBinary.isCollision(AllBinary.getCollidableInferface(second), second, first)
        end
        return AllBinary.isCollision(AllBinary.getCollidableInferface(first), first, second)
end


function restrictLinkSource(::Type{GDInstruction}, layers::jOverloadType(:ArrayList), source::jOverloadType(:GDGameLayer))
        initializeJavaClass(GDInstruction)
        if AllBinary.contains(layers, source)
            AllBinary.clear(layers)
            AllBinary.add(layers, source)
        end
        nothing
end


function followRectangleBorder(this::GDInstruction, picked)
        AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
        if jArrayLength(picked) == (1 % Int32)
            AllBinary.restrictLinkSource(GDInstruction, this.selection, picked[(0 % Int32) + 1])
        end
        local centers = AllBinary.newArrayList()
        AllBinary.collect(this, AllBinary.p(this, (3 % Int32)), centers)
        local chooseCorner::Bool = (this.type__pGDInstruction == "RectangleMovement::MoveToNearestCorner")
        for moving in jIterable(this.selection)
            if AllBinary.isDestroyed(moving) || moving.rectanglePath == staticGet_EMPTY(GDRectanglePath)
                continue
            end
            local selectedCenter::Int32 = -(1 % Int32)
            local distance::Float64 = staticGet_POSITIVE_INFINITY(Double)
            let
                local i::Int32 = (0 % Int32)
                while i < AllBinary.size(centers)
                local center = AllBinary.get(centers, i)
                if moving === center || AllBinary.isDestroyed(center)
                    @goto jNext93
                end
                if AllBinary.contains(moving.linkedGDGameLayerList, center)
                    selectedCenter = i
                    break
                end
                local nextDistance::Float64 = AllBinary.distanceToClosestEdge(GDInstructionOperands, center, moving)
                if nextDistance < distance
                    distance = nextDistance
                    selectedCenter = i
                end
                    @label jNext93
                    i += Int32(1)
                end
            end
            if selectedCenter < (0 % Int32)
                continue
            end
            center = AllBinary.get(centers, selectedCenter)
            if !AllBinary.contains(moving.linkedGDGameLayerList, center)
                AllBinary.link(GDInstruction, moving, center)
                AllBinary.set(this.variables, moving.gdObject, "__RectangleMovement.Linked", true)
                AllBinary.set(this.variables, moving.gdObject, "__RectangleMovement.DistanceToClosestEdge", distance)
            end
            local path = moving.rectanglePath
            AllBinary.set(path, "SetLeft", AllBinary.edgeCoordinate(GDInstructionOperands, center, "BoundingBoxLeft"))
            AllBinary.set(path, "SetRight", AllBinary.edgeCoordinate(GDInstructionOperands, center, "BoundingBoxRight"))
            AllBinary.set(path, "SetTop", AllBinary.edgeCoordinate(GDInstructionOperands, center, "BoundingBoxTop"))
            AllBinary.set(path, "SetBottom", AllBinary.edgeCoordinate(GDInstructionOperands, center, "BoundingBoxBottom"))
            if chooseCorner
                AllBinary.nearestCorner(path, AllBinary.movingCenter(GDInstructionOperands, moving, true), AllBinary.movingCenter(GDInstructionOperands, moving, false))
            end
        end
        return true
end


function withUnlinkOnDelete(this::GDInstruction)
        this.unlinkOnDelete_pGDInstruction = true
        return this
end


function unlinkAll(::Type{GDInstruction}, owner::jOverloadType(:GDGameLayer))
        initializeJavaClass(GDInstruction)
        local links = owner.linkedGDGameLayerList
        let
            local n::Int32 = AllBinary.size(links) - (1 % Int32)
            while n >= (0 % Int32)
            local partner = (AllBinary.get(links, n))
            AllBinary.remove(partner.linkedGDGameLayerList, owner)
                n -= Int32(1)
            end
        end
        AllBinary.clear(links)
        nothing
end


function link(::Type{GDInstruction}, first::jOverloadType(:GDGameLayer), second::jOverloadType(:GDGameLayer))
        initializeJavaClass(GDInstruction)
        if first === second || AllBinary.isDestroyed(first) || AllBinary.isDestroyed(second)
            return
        end
        if !AllBinary.contains(first.linkedGDGameLayerList, second)
            AllBinary.add(first.linkedGDGameLayerList, second)
        end
        if !AllBinary.contains(second.linkedGDGameLayerList, first)
            AllBinary.add(second.linkedGDGameLayerList, first)
        end
        nothing
end


function bombCoordinate(::Type{GDInstruction}, position)
        initializeJavaClass(GDInstruction)
        position = jAs(Int32, position)
        return jNarrow(Int32, jMath_round(jDivide(Float64(position), Float64(staticGet_BOMB_CELL(GDInstruction))))) * staticGet_BOMB_CELL(GDInstruction)
end


function canPutBomb(this::GDInstruction, player::jOverloadType(:GDGameLayer))
        local settings = jstr(jstr("__behavior.") * jstr(AllBinary.p(this, (1 % Int32)))) * jstr(".")
        local capacity::Int32 = jNarrow(Int32, AllBinary.numericVariable(this, player.gdObject, jstr(settings) * jstr("BombCapacity")))
        local id::Int32 = jNarrow(Int32, AllBinary.numericVariable(this, player.gdObject, jstr(settings) * jstr("Id")))
        local x::Int32 = AllBinary.bombCoordinate(GDInstruction, AllBinary.X(player.gdObject))
        local y::Int32 = AllBinary.bombCoordinate(GDInstruction, AllBinary.Y(player.gdObject))
        AllBinary.collectScene(this, AllBinary.p(this, (2 % Int32)), this.state.bombCandidates)
        local owned::Int32 = (0 % Int32)
        for bomb in jIterable(this.state.bombCandidates)
            if AllBinary.isDestroyed(bomb)
                continue
            end
            if AllBinary.X(bomb.gdObject) == x && AllBinary.Y(bomb.gdObject) == y
                return false
            end
            if AllBinary.numericVariable(this, bomb.gdObject, jstr(jstr("__behavior.") * jstr(AllBinary.p(this, (3 % Int32)))) * jstr(".PlayerId")) == id
                owned += Int32(1)
            end
        end
        return owned < capacity
end


function putBomb(this::GDInstruction, player::jOverloadType(:GDGameLayer))
        local factory = AllBinary.get(this.namedObjects_pGDInstruction, AllBinary.p(this, (2 % Int32)))
        if factory === nothing || !AllBinary.canPutBomb(this, player)
            return
        end
        local settings = jstr(jstr("__behavior.") * jstr(AllBinary.p(this, (1 % Int32)))) * jstr(".")
        local id::Int32 = jNarrow(Int32, AllBinary.numericVariable(this, player.gdObject, jstr(settings) * jstr("Id")))
        local range::Int32 = jNarrow(Int32, AllBinary.numericVariable(this, player.gdObject, jstr(settings) * jstr("BombRange")))
        local x::Int32 = AllBinary.bombCoordinate(GDInstruction, AllBinary.X(player.gdObject))
        local y::Int32 = AllBinary.bombCoordinate(GDInstruction, AllBinary.Y(player.gdObject))
        local bomb = AllBinary.create(factory, this.state, x, y, "")
        local behavior = jstr(jstr("__behavior.") * jstr(AllBinary.p(this, (3 % Int32)))) * jstr(".")
        AllBinary.set(this.variables, bomb.gdObject, jstr(behavior) * jstr("PlayerId"), id)
        AllBinary.set(this.variables, bomb.gdObject, jstr(AllBinary.p(this, (3 % Int32))) * jstr("::PlayerId"), id)
        AllBinary.set(this.variables, bomb.gdObject, jstr(behavior) * jstr("ExplosionRange"), range)
        AllBinary.set(this.variables, bomb.gdObject, jstr("IsOverlaping.") * jstr(id), true)
        AllBinary.resetObjectTimer(this.state, bomb, "Detonator")
        bomb.gdObject.zOrder = jAdd(jAdd(bomb.gdObject.placementDepthBase, y), staticGet_BOMB_DEPTH(GDInstruction))
        AllBinary.moveDXYZ(bomb, (0 % Int32), (0 % Int32), jSub(bomb.gdObject.zOrder, AllBinary.getZP(bomb)))
        AllBinary.updateDepth(this.state, bomb)
        nothing
end


function bombContact(this::GDInstruction, player::jOverloadType(:GDGameLayer), allow)
        local key = jstr("IsOverlaping.") * jstr(jNarrow(Int32, AllBinary.numericVariable(this, player.gdObject, jstr(jstr("__behavior.") * jstr(AllBinary.p(this, (1 % Int32)))) * jstr(".Id"))))
        AllBinary.collectScene(this, AllBinary.p(this, (2 % Int32)), this.state.bombCandidates)
        for bomb in jIterable(this.state.bombCandidates)
            if AllBinary.isDestroyed(bomb)
                continue
            end
            local touching::Bool = AllBinary.intersects(GDInstruction, player, bomb)
            if allow
                if touching
                    AllBinary.set(this.variables, bomb.gdObject, key, true)
                end
                continue
            end
            if AllBinary.equals(true, AllBinary.get(this.variables, bomb.gdObject, key))
                local distance::Float64 = jMath_hypot(jSub(AllBinary.CenterX(player.gdObject), AllBinary.CenterX(bomb.gdObject)), jSub(AllBinary.CenterY(player.gdObject), AllBinary.CenterY(bomb.gdObject)))
                if distance <= Float64(staticGet_BOMB_CLEARANCE(GDInstruction))
                    continue
                end
                AllBinary.set(this.variables, bomb.gdObject, key, false)
            end
            if touching
                AllBinary.separate(this.state.topDown, player, bomb)
            end
        end
        nothing
end


function calculateGridNeighbors(this::GDInstruction)
        AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
        local neighbors = AllBinary.newArrayList()
        AllBinary.collect(this, AllBinary.p(this, (2 % Int32)), neighbors)
        for cell in jIterable(this.selection)
            if AllBinary.isDestroyed(cell)
                continue
            end
            local tile = cell.gdObject
            local centerX::Int32 = AllBinary.CenterX(tile)
            local centerY::Int32 = AllBinary.CenterY(tile)
            local count::Int32 = (0 % Int32)
            let
                local row::Int32 = -(1 % Int32)
                while row <= (1 % Int32)
                let
                    local column::Int32 = -(1 % Int32)
                    while column <= (1 % Int32)
                    local x::Int32 = jAdd(centerX, jMul(column, tile.width))
                    local y::Int32 = jAdd(centerY, jMul(row, tile.width))
                    for neighbor in jIterable(neighbors)
                        if neighbor === cell || AllBinary.isDestroyed(neighbor)
                            continue
                        end
                        if AllBinary.linkPoint(this, neighbor, jAdd(x, jMul(this.originX_pGDInstruction, Base.abs(neighbor.gdObject.scaleX))), jAdd(y, jMul(this.originY_pGDInstruction, Base.abs(neighbor.gdObject.scaleY))))
                            count += Int32(1)
                            break
                        end
                    end
                        column += Int32(1)
                    end
                end
                    row += Int32(1)
                end
            end
            AllBinary.set(this.variables, tile, staticGet_GRID_NEIGHBORS(GDInstructionOperands), count)
        end
        return true
end


function linkHexagonalNeighbors(this::GDInstruction, picked)
        AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
        if jArrayLength(picked) == (1 % Int32)
            AllBinary.restrictLinkSource(GDInstruction, this.selection, picked[(0 % Int32) + 1])
        end
        local neighbors = AllBinary.newArrayList()
        AllBinary.collect(this, AllBinary.p(this, (2 % Int32)), neighbors)
        local width::Float64 = AllBinary.n(this, (3 % Int32))
        local row::Float64 = AllBinary.n(this, (4 % Int32)) * 0.75
        for source in jIterable(this.selection)
            if AllBinary.isDestroyed(source)
                continue
            end
            for neighbor in jIterable(neighbors)
                if neighbor === source || AllBinary.isDestroyed(neighbor)
                    continue
                end
                local x::Float64 = jAdd(AllBinary.X(source.gdObject), jMul(this.originX_pGDInstruction, Base.abs(neighbor.gdObject.scaleX)))
                local y::Float64 = jAdd(AllBinary.Y(source.gdObject), jMul(this.originY_pGDInstruction, Base.abs(neighbor.gdObject.scaleY)))
                if AllBinary.linkPoint(this, neighbor, x + width, y) || AllBinary.linkPoint(this, neighbor, x - width, y) || AllBinary.linkPoint(this, neighbor, x + jDivide(width, 2.0), y + row) || AllBinary.linkPoint(this, neighbor, x - jDivide(width, 2.0), y + row) || AllBinary.linkPoint(this, neighbor, x + jDivide(width, 2.0), y - row) || AllBinary.linkPoint(this, neighbor, x - jDivide(width, 2.0), y - row)
                    AllBinary.link(GDInstruction, source, neighbor)
                end
            end
        end
        return true
end


function linkPoint(this::GDInstruction, neighbor::jOverloadType(:GDGameLayer), x, y)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        return AllBinary.contains(this.state.platforms, neighbor, jNarrow(Int32, jMath_round(x)), jNarrow(Int32, jMath_round(y)))
end


function canReach(this::GDInstruction, picked)
        local result = AllBinary.picks(this.state, this.resultNode_pGDInstruction)
        AllBinary.reset(result)
        AllBinary.collectScene(this, AllBinary.p(this, (1 % Int32)), this.selection)
        for candidate in jIterable(this.selection)
            AllBinary.consider(result, candidate)
        end
        AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
        local remaining = AllBinary.newIdentityHashMap()
        for candidate in jIterable(this.selection)
            if !AllBinary.isDestroyed(candidate)
                AllBinary.put(remaining, candidate, true)
            end
        end
        local queue = AllBinary.newArrayList()
        AllBinary.collect(this, AllBinary.p(this, (2 % Int32)), queue)
        local head::Int32 = (0 % Int32)
        local distance::Int32 = (0 % Int32)
        local found::Bool = false
        while head < AllBinary.size(queue)
            local end_::Int32 = AllBinary.size(queue)
            while head < end_
                local source = AllBinary.get(queue, (let old = head; head += Int32(1); old end))
                if AllBinary.isDestroyed(source)
                    continue
                end
                if distance == (0 % Int32)
                    AllBinary.set(this.variables, source.gdObject, "__linkTools.weightSum", (0 % Int32))
                end
                local links = source.linkedGDGameLayerList
                let
                    local i::Int32 = (0 % Int32)
                    while i < AllBinary.size(links)
                    local adjacent = (AllBinary.get(links, i))
                    if AllBinary.remove(remaining, adjacent) === nothing
                        @goto jNext107
                    end
                    AllBinary.include_(result, adjacent)
                    AllBinary.set(this.variables, adjacent.gdObject, "__linkTools.weightSum", distance + (1 % Int32))
                    AllBinary.add(queue, adjacent)
                    if !found
                        AllBinary.pick(this, picked, adjacent)
                    end
                    found = true
                        @label jNext107
                        i += Int32(1)
                    end
                end
            end
            distance += Int32(1)
        end
        return this.inverted_pGDInstruction != found
end


function withCollisionPair(this::GDInstruction, output, moving)
        this.resultNode_pGDInstruction = output
        this.pairSelection_pGDInstruction = true
        this.movingPair_pGDInstruction = moving
        return this
end


function selectPhysicsPairs(this::GDInstruction)
        local matches = AllBinary.picks(this.state, this.resultNode_pGDInstruction)
        AllBinary.reset(matches)
        local targets = AllBinary.newArrayList()
        AllBinary.collect(this, AllBinary.p(this, (2 % Int32)), targets)
        local started::Bool = (this.type__pGDInstruction == "Physics2::CollisionStarted")
        for layer in jIterable(this.selection)
            AllBinary.consider(matches, layer)
        end
        if !this.inverted_pGDInstruction
            for target in jIterable(targets)
                AllBinary.consider(matches, target)
            end
        end
        local found::Bool = false
        for layer in jIterable(this.selection)
            if AllBinary.isDestroyed(layer)
                continue
            end
            local hit::Bool = false
            for target in jIterable(targets)
                if layer !== target && !AllBinary.isDestroyed(target) && AllBinary.touching(AllBinary.physics(this.state), layer, target, started)
                    hit = true
                    if !this.inverted_pGDInstruction
                        AllBinary.include_(matches, target)
                    end
                end
            end
            if hit != this.inverted_pGDInstruction
                AllBinary.include_(matches, layer)
                found = true
            end
        end
        return found
end


function selectPair(this::GDInstruction)
        local matches = AllBinary.picks(this.state, this.resultNode_pGDInstruction)
        AllBinary.reset(matches)
        local targets = AllBinary.newArrayList()
        AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), targets)
        for layer in jIterable(this.selection)
            AllBinary.consider(matches, layer)
        end
        for layer in jIterable(targets)
            AllBinary.consider(matches, layer)
        end
        local found::Bool = false
        for source in jIterable(this.selection)
            if AllBinary.isDestroyed(source)
                continue
            end
            local blocked::Bool = false
            for target in jIterable(targets)
                if source === target || AllBinary.isDestroyed(target)
                    continue
                end
                local a = source.gdObject
                local b = target.gdObject
                local x::Float64 = jSub(AllBinary.X(a), jMul(a.boxOriginX, Base.abs(a.scaleX)))
                local y::Float64 = jSub(AllBinary.Y(a), jMul(a.boxOriginY, Base.abs(a.scaleY)))
                local u::Float64 = jSub(AllBinary.X(b), jMul(b.boxOriginX, Base.abs(b.scaleX)))
                local v::Float64 = jSub(AllBinary.Y(b), jMul(b.boxOriginY, Base.abs(b.scaleY)))
                if jAdd(x, a.width) <= u || x >= jAdd(u, b.width) || jAdd(y, a.height) <= v || y >= jAdd(v, b.height)
                    continue
                end
                if this.inverted_pGDInstruction
                    blocked = true
                    break
                end
                if this.movingPair_pGDInstruction
                    if this.pairFrame_pGDInstruction == AllBinary.frameIndex(this.state) && this.previousPairX_pGDInstruction == AllBinary.X(a) && this.previousPairY_pGDInstruction == AllBinary.Y(a)
                        throw(jNewException("IllegalStateException", jstr("Collision loop did not move ") * jstr(a.name)))
                    end
                    this.pairFrame_pGDInstruction = AllBinary.frameIndex(this.state)
                    this.previousPairX_pGDInstruction = AllBinary.X(a)
                    this.previousPairY_pGDInstruction = AllBinary.Y(a)
                end
                AllBinary.include_(matches, source)
                AllBinary.include_(matches, target)
                return true
            end
            if this.inverted_pGDInstruction && !blocked
                AllBinary.include_(matches, source)
                found = true
            end
        end
        return found
end


function saveActionPair(this::GDInstruction, source::jOverloadType(:GDGameLayer), target::jOverloadType(:GDGameLayer))
        this.collisionContext_pGDInstruction[(0 % Int32) + 1] = source
        this.collisionContext_pGDInstruction[(1 % Int32) + 1] = target
        AllBinary.pick(this, this.collisionContext_pGDInstruction, source)
        local targetIndex::Int32 = this.collisionActionOffset_pGDInstruction + this.collisionSlot_pGDInstruction
        if this.collisionSlot_pGDInstruction >= (0 % Int32) && targetIndex < jArrayLength(this.collisionContext_pGDInstruction)
            this.collisionContext_pGDInstruction[targetIndex + 1] = target
        end
        nothing
end


function filteredContact(this::GDInstruction, source::jOverloadType(:GDGameLayer), target::jOverloadType(:GDGameLayer))
        local a = source.gdObject
        local b = target.gdObject
        if jArrayLength(this.parameters_pGDInstruction) > (4 % Int32) && AllBinary.Angle(a) == (0 % Int32) && AllBinary.Angle(b) == (0 % Int32)
            local tolerance::Int32 = (("yes" == AllBinary.p(this, (4 % Int32))) ? (1 % Int32) : (0 % Int32))
            return jAdd(AllBinary.X(a), a.width) >= jAdd(AllBinary.X(b), tolerance) && jAdd(AllBinary.X(b), b.width) >= jAdd(AllBinary.X(a), tolerance) && jAdd(AllBinary.Y(a), a.height) >= jAdd(AllBinary.Y(b), tolerance) && jAdd(AllBinary.Y(b), b.height) >= jAdd(AllBinary.Y(a), tolerance)
        end
        return AllBinary.intersects(GDInstruction, source, target)
end


function collisionSelection(this::GDInstruction, picked)
        local targets = AllBinary.newArrayList()
        AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), targets)
        local filter::Bool = (this.type__pGDInstruction == "CollisionNP")
        local selection = AllBinary.picks(this.state, this.resultNode_pGDInstruction)
        if filter
            AllBinary.reset(selection)
        end
        local matched::Bool = false
        for source in jIterable(this.selection)
            if AllBinary.isDestroyed(source)
                continue
            end
            local overlap::Bool = false
            for target in jIterable(targets)
                if source === target || AllBinary.isDestroyed(target)
                    continue
                end
                overlap = (filter ? AllBinary.filteredContact(this, source, target) : AllBinary.intersects(GDInstruction, source, target))
                if overlap
                    if filter && !matched && !this.inverted_pGDInstruction && this.collisionActionOffset_pGDInstruction >= (0 % Int32)
                        AllBinary.saveActionPair(this, source, target)
                    end
                    break
                end
            end
            if filter
                AllBinary.consider(selection, source)
                if this.inverted_pGDInstruction != overlap
                    if !matched
                        AllBinary.pick(this, picked, source)
                        AllBinary.pick(this, this.createSource_pGDInstruction, source)
                    end
                    AllBinary.include_(selection, source)
                    matched = true
                end
            elseif overlap != (this.type__pGDInstruction == "AllCollide")
                return this.inverted_pGDInstruction
            end
        end
        return (filter ? matched : !this.inverted_pGDInstruction)
end


function colliding(this::GDInstruction, picked)
        local candidates = AllBinary.newArrayList()
        AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), candidates)
        if this.iteratedCollisionTarget_pGDInstruction && this.collisionSlot_pGDInstruction >= (0 % Int32) && this.collisionSlot_pGDInstruction < jArrayLength(picked)
            local iteration = picked[this.collisionSlot_pGDInstruction + 1]
            if !AllBinary.contains(candidates, iteration)
                return this.inverted_pGDInstruction
            end
            AllBinary.clear(candidates)
            AllBinary.add(candidates, iteration)
        end
        if this.targetCollision_pGDInstruction >= (0 % Int32)
            local hits = AllBinary.picks(this.state, this.targetCollision_pGDInstruction)
            AllBinary.reset(hits)
            local found::Bool = false
            for second in jIterable(candidates)
                AllBinary.consider(hits, second)
                if AllBinary.isDestroyed(second)
                    continue
                end
                local contact::Bool = false
                for first in jIterable(this.selection)
                    if first !== second && !AllBinary.isDestroyed(first) && AllBinary.filteredContact(this, first, second)
                        contact = true
                        if this.collisionActionOffset_pGDInstruction >= (0 % Int32)
                            AllBinary.saveActionPair(this, first, second)
                        else
                            AllBinary.pick(this, this.collisionContext_pGDInstruction, first)
                        end
                        if this.collisionSlot_pGDInstruction >= (0 % Int32) && this.collisionSlot_pGDInstruction < jArrayLength(this.collisionContext_pGDInstruction)
                            this.collisionContext_pGDInstruction[this.collisionSlot_pGDInstruction + 1] = second
                        end
                        break
                    end
                end
                if contact != this.inverted_pGDInstruction
                    AllBinary.include_(hits, second)
                    found = true
                end
            end
            return found
        end
        for first in jIterable(this.selection)
            if AllBinary.isDestroyed(first)
                continue
            end
            for second in jIterable(candidates)
                if first === second || AllBinary.isDestroyed(second)
                    continue
                end
                if AllBinary.intersects(GDInstruction, first, second)
                    if this.inverted_pGDInstruction
                        return false
                    end
                    if this.collisionActionOffset_pGDInstruction >= (0 % Int32)
                        AllBinary.saveActionPair(this, first, second)
                    end
                    AllBinary.pick(this, picked, first)
                    if this.collisionSlot_pGDInstruction >= (0 % Int32) && this.collisionSlot_pGDInstruction < jArrayLength(picked)
                        picked[this.collisionSlot_pGDInstruction + 1] = second
                    end
                    return true
                end
            end
        end
        return this.inverted_pGDInstruction
end


function dragCamera(this::GDInstruction)
        if AllBinary.startedTouches(this.state) > (0 % Int32) && !AllBinary.hasPointer(this.state, this.cameraPointer_pGDInstruction)
            this.cameraPointer_pGDInstruction = AllBinary.startedId(this.state, (0 % Int32))
            this.previousPointerX_pGDInstruction = AllBinary.touchCoordinate(this.state, this.cameraPointer_pGDInstruction, true)
            this.previousPointerY_pGDInstruction = AllBinary.touchCoordinate(this.state, this.cameraPointer_pGDInstruction, false)
        end
        if !AllBinary.hasPointer(this.state, this.cameraPointer_pGDInstruction)
            this.cameraPointer_pGDInstruction = -(1 % Int32)
            return
        end
        local name = AllBinary.s(this, (2 % Int32))
        local direction = AllBinary.s(this, (3 % Int32))
        local x::Int32 = AllBinary.touchCoordinate(this.state, this.cameraPointer_pGDInstruction, true)
        local y::Int32 = AllBinary.touchCoordinate(this.state, this.cameraPointer_pGDInstruction, false)
        local dx::Int32 = ((direction == "vertical") ? (0 % Int32) : this.previousPointerX_pGDInstruction - x)
        local dy::Int32 = ((direction == "horizontal") ? (0 % Int32) : this.previousPointerY_pGDInstruction - y)
        this.previousPointerX_pGDInstruction = x
        this.previousPointerY_pGDInstruction = y
        if this.roomView_pGDInstruction
            local zoom::Float64 = AllBinary.cameraZoom(this.state, name)
            AllBinary.centerWorldView(this.state, name, jAdd(AllBinary.cameraLeft(this.state, name), jNarrow(Int32, jMath_round(jDivide(Float64(dx), zoom)))), jAdd(AllBinary.cameraTop(this.state, name), jNarrow(Int32, jMath_round(jDivide(Float64(dy), zoom)))))
            return
        end
        AllBinary.setCameraOrigin(this, name, jAdd(AllBinary.cameraLeft(this.state, name), dx), jAdd(AllBinary.cameraTop(this.state, name), dy))
        nothing
end


function withDistanceTargets(this::GDInstruction, output)
        this.distanceTargets_pGDInstruction = true
        this.resultNode_pGDInstruction = output
        return this
end


function selectDistanceTargets(this::GDInstruction)
        local result = AllBinary.picks(this.state, this.resultNode_pGDInstruction)
        AllBinary.reset(result)
        AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
        local nearest = AllBinary.get(this.state.nearestByNode, this.nearestNode)
        local matched::Bool = false
        let
            this.selected = (0 % Int32)
            while this.selected < AllBinary.size(this.selection)
            local target = AllBinary.get(this.selection, this.selected)
            AllBinary.consider(result, target)
            if nearest === nothing || nearest === target || AllBinary.isDestroyed(nearest) || AllBinary.isDestroyed(target)
                @goto jNext122
            end
            local dx::Float64 = jSub(AllBinary.CenterX(target.gdObject), AllBinary.CenterX(nearest.gdObject))
            local dy::Float64 = jSub(AllBinary.CenterY(target.gdObject), AllBinary.CenterY(nearest.gdObject))
            if this.inverted_pGDInstruction != (jMath_hypot(dx, dy) < AllBinary.n(this, (2 % Int32)))
                AllBinary.include_(result, target)
                matched = true
            end
                @label jNext122
                this.selected += true
            end
        end
        return matched
end


function withNearestNode(this::GDInstruction, node)
        this.nearestNode = node
        return this
end


function withObjectSlot(this::GDInstruction, slot)
        this.objectSlot_pGDInstruction = slot
        return this
end


function pick(this::GDInstruction, picked, layer::jOverloadType(:GDGameLayer))
        if this.objectSlot_pGDInstruction >= (0 % Int32) && this.objectSlot_pGDInstruction < jArrayLength(picked)
            picked[this.objectSlot_pGDInstruction + 1] = layer
        end
        nothing
end


function objects(this::GDInstruction, name, index, picked)
        index = jAs(Int32, index)
        local sceneIndex::Bool = index >= (0 % Int32) && (name == this.pointerSelection) && !Base.isempty(name)
        if Base.isa(AllBinary.get(this.arguments, name), GDGameLayer)
            AllBinary.add(this.selection, (AllBinary.get(this.arguments, name)))
        elseif sceneIndex
            AllBinary.collectScene(this, name, this.selection)
        else
            AllBinary.collect(this, name, this.selection)
        end
        if ((this.type__pGDInstruction == "VarObjet") && jContains(AllBinary.p(this, (3 % Int32)), ".Variable(") && !jStartsWith(AllBinary.p(this, (3 % Int32)), jstr(name) * jstr("."))) || this.platformCollisionSelection_pGDInstruction || (this.type__pGDInstruction == "Raycast") || (this.type__pGDInstruction == "RaycastToPosition") || (this.type__pGDInstruction == "CollisionPoint") || (this.type__pGDInstruction == "PickRandomInstance") || (this.type__pGDInstruction == "AjoutHasard") || jStartsWith(this.type__pGDInstruction, "ObjectStack::Contains") || (this.type__pGDInstruction == "ObjectStack::HasOnTop")
            nothing
        elseif this.objectSlot_pGDInstruction >= (0 % Int32) && this.objectSlot_pGDInstruction < jArrayLength(picked)
            layer = picked[this.objectSlot_pGDInstruction + 1]
            if layer !== nothing && jArrayLength(this.instanceFilters) > (0 % Int32) && (name == layer.gdObject.name) && !AllBinary.contains(this.selection, layer)
                return false
            end
            if layer !== nothing && ((name == layer.gdObject.name) || AllBinary.contains(this.selection, layer))
                AllBinary.clear(this.selection)
                AllBinary.add(this.selection, layer)
            end
        else
            for layer in jIterable(picked)
                if layer !== nothing && jArrayLength(this.instanceFilters) > (0 % Int32) && (name == layer.gdObject.name) && !AllBinary.contains(this.selection, layer)
                    return false
                end
                if layer !== nothing && ((name == layer.gdObject.name) || AllBinary.contains(this.selection, layer))
                    AllBinary.clear(this.selection)
                    AllBinary.add(this.selection, layer)
                    break
                end
            end
        end
        if this.createdOrbitTarget_pGDInstruction && index < (0 % Int32) && AllBinary.size(this.selection) > (1 % Int32)
            AllBinary.clear(AllBinary.subList(this.selection, (0 % Int32), AllBinary.size(this.selection) - (1 % Int32)))
        end
        if index >= (0 % Int32)
            if index >= AllBinary.size(this.selection)
                AllBinary.clear(this.selection)
            else
                layer = AllBinary.get(this.selection, index)
                AllBinary.clear(this.selection)
                if !sceneIndex || AllBinary.overPointer(this.state, layer, AllBinary.MouseX(this.util), AllBinary.MouseY(this.util))
                    AllBinary.add(this.selection, layer)
                    if sceneIndex
                        for node in jIterable(this.instanceFilters)
                            AllBinary.restrict(AllBinary.picks(this.state, node), this.selection)
                        end
                    end
                end
            end
        end
        if this.behaviorAction_pGDInstruction
            local action = (AllBinary.get(this.behaviorExpressions_pGDInstruction, this.type__pGDInstruction))
            let
                local i::Int32 = (0 % Int32)
                while i < AllBinary.size(this.selection)
                this.selected = i
                AllBinary.applyTo(action, this, AllBinary.get(this.selection, i), this.healthDefaults_pGDInstruction)
                    i += Int32(1)
                end
            end
            return true
        end
        if this.pairSelection_pGDInstruction
            return AllBinary.selectPair(this)
        end
        if this.resultNode_pGDInstruction >= (0 % Int32) && ((this.type__pGDInstruction == "Physics2::Collision") || (this.type__pGDInstruction == "Physics2::CollisionStarted"))
            return AllBinary.selectPhysicsPairs(this)
        end
        if (this.type__pGDInstruction == "NoneCollide") || (this.type__pGDInstruction == "AllCollide") || ((this.type__pGDInstruction == "CollisionNP") && this.resultNode_pGDInstruction >= (0 % Int32))
            return AllBinary.collisionSelection(this, picked)
        end
        if (this.type__pGDInstruction == "CollisionNP")
            return AllBinary.colliding(this, picked)
        end
        if (this.type__pGDInstruction == "RaycastToPosition") || (this.type__pGDInstruction == "Raycast")
            if this.resultNode_pGDInstruction >= (0 % Int32)
                AllBinary.reset(AllBinary.picks(this.state, this.resultNode_pGDInstruction))
            end
            return AllBinary.raycast(this, picked)
        end
        if this.resultNode_pGDInstruction >= (0 % Int32) || (this.type__pGDInstruction == "PickRandomInstance") || (this.type__pGDInstruction == "AjoutHasard") || (this.type__pGDInstruction == "EstTourne")
            local matches = AllBinary.picks(this.state, this.resultNode_pGDInstruction)
            AllBinary.reset(matches)
            if (this.type__pGDInstruction == "PickRandomInstance") || (this.type__pGDInstruction == "AjoutHasard")
                local chosen::Bool = AllBinary.choose(matches, this.selection, this.state.instanceRandom)
                if chosen && !this.inverted_pGDInstruction
                    AllBinary.restrict(matches, this.selection)
                    AllBinary.pick(this, picked, AllBinary.get(this.selection, (0 % Int32)))
                end
                return this.inverted_pGDInstruction != chosen
            end
            if (this.type__pGDInstruction == "EstTourne")
                local targets = AllBinary.newArrayList()
                AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), targets)
                return AllBinary.facing(matches, this.selection, targets, AllBinary.n(this, (2 % Int32)), this.inverted_pGDInstruction)
            end
            local found::Bool = false
            let
                this.selected = (0 % Int32)
                while this.selected < AllBinary.size(this.selection)
                layer = AllBinary.get(this.selection, this.selected)
                AllBinary.consider(matches, layer)
                if !AllBinary.isDestroyed(layer) && this.inverted_pGDInstruction != AllBinary.test(this, layer)
                    AllBinary.include_(matches, layer)
                    if !found
                        if ("CollisionPoint" == this.type__pGDInstruction)
                            AllBinary.pick(this, picked, layer)
                        end
                        AllBinary.pick(this, this.createSource_pGDInstruction, layer)
                    end
                    found = true
                end
                    this.selected += true
                end
            end
            return found
        end
        if (this.type__pGDInstruction == "PickNearest")
            AllBinary.remove(this.state.nearestByNode, this.nearestNode)
            if AllBinary.isEmpty(this.selection)
                return false
            end
            local x::Float64 = AllBinary.n(this, (1 % Int32))
            local y::Float64 = AllBinary.n(this, (2 % Int32))
            local nearest = AllBinary.get(this.selection, (0 % Int32))
            local best::Float64 = jMath_hypot(jSub(AllBinary.CenterX(nearest.gdObject), x), jSub(AllBinary.CenterY(nearest.gdObject), y))
            for candidate in jIterable(this.selection)
                local distance::Float64 = jMath_hypot(jSub(AllBinary.CenterX(candidate.gdObject), x), jSub(AllBinary.CenterY(candidate.gdObject), y))
                if (this.inverted_pGDInstruction ? distance > best : distance < best)
                    nearest = candidate
                    best = distance
                end
            end
            AllBinary.pick(this, picked, nearest)
            if this.nearestNode >= (0 % Int32)
                AllBinary.put(this.state.nearestByNode, this.nearestNode, nearest)
            end
            return true
        end
        if this.nearestNode >= (0 % Int32) && AllBinary.contains(this.selection, AllBinary.get(this.state.nearestByNode, this.nearestNode))
            AllBinary.clear(this.selection)
            AllBinary.add(this.selection, AllBinary.get(this.state.nearestByNode, this.nearestNode))
        end
        if (this.type__pGDInstruction == "PickedInstancesCount")
            return this.inverted_pGDInstruction != AllBinary.matches(this, AllBinary.pickedCount(this, name, this.selection), (1 % Int32))
        end
        action = (jStartsWith(this.type__pGDInstruction, "LevelSelector::LevelSelector::") && !jEndsWith(this.type__pGDInstruction, "::IsAnyLevelChosen")) || this.orbitDefaults_pGDInstruction !== staticGet_NO_ORBIT(GDInstruction) || (this.type__pGDInstruction == "ObjectStack::ObjectStack::AddOnTop") || (this.type__pGDInstruction == "ObjectStack::ObjectStack::Remove") || (this.type__pGDInstruction == "ObjectStack::ObjectStack::Clear") || jStartsWith(this.type__pGDInstruction, "Recolorizer::") || (this.type__pGDInstruction == "PlayingCard::PlayingCard::SetCardId") || (this.type__pGDInstruction == "GamepadTester::GamepadTester::SetPlayerId") || (this.type__pGDInstruction == "CancellableDraggable::CancellableDraggable::CancelLastDragging") || (this.type__pGDInstruction == "CancellableDraggable::CancellableDraggable::CancelLastDraggingS") || (this.type__pGDInstruction == "Sticker::Sticker::Unstick") || (this.type__pGDInstruction == "ObjectStack::ObjectStack::MoveInto") || (this.type__pGDInstruction == "ObjectStack::ObjectStack::Shuffle") || (this.type__pGDInstruction == "ThreeDFlip::ThreeDFlip::Flip") || (this.type__pGDInstruction == "Territory::Territory::Initialize") || (this.type__pGDInstruction == "PathPainter::PathPainter::Abort") || (this.type__pGDInstruction == "PathPainter::PathPainter::Reset") || (this.type__pGDInstruction == "PathPainter::PathPainter::DrawPathOnField") || (this.type__pGDInstruction == "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked") || (jStartsWith(this.type__pGDInstruction, "Turret::Turret::") && !(this.type__pGDInstruction == "Turret::Turret::IsMoving")) || (this.type__pGDInstruction == "ThreeDFlip::ThreeDFlip::FlipToSecond") || (jStartsWith(this.type__pGDInstruction, "Flash::Flash") && !jEndsWith(this.type__pGDInstruction, "::IsFlashing")) || (this.type__pGDInstruction == "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity") || jStartsWith(this.type__pGDInstruction, "VideoAction::") || (this.type__pGDInstruction == "ObjectSpawner::ObjectSpawner::SetSpawnPeriod") || (this.type__pGDInstruction == "ObjectSpawner::ObjectSpawner::SpawnObject") || (jStartsWith(this.type__pGDInstruction, "MarchingSquares::MarchingSquaresBehavior::") && !jEndsWith(this.type__pGDInstruction, "::ContainsPoint") && !jEndsWith(this.type__pGDInstruction, "::CheckFieldValue") && !jEndsWith(this.type__pGDInstruction, "::CheckFillOutside")) || jStartsWith(this.type__pGDInstruction, "PrimitiveDrawing::") || (jStartsWith(this.type__pGDInstruction, "Physics2::Add") && jContains(this.type__pGDInstruction, "Joint")) || (this.type__pGDInstruction == "Physics2::SetFixedRotation") || (this.type__pGDInstruction == "Physics2::SetDynamic") || (this.type__pGDInstruction == "Physics2::ApplyImpulse") || (this.type__pGDInstruction == "Physics2::ApplyForceTowardPosition") || (this.type__pGDInstruction == "Physics2::SetStatic") || (this.type__pGDInstruction == "Physics2::LinearVelocityX") || (this.type__pGDInstruction == "Physics2::LinearVelocityY") || (this.type__pGDInstruction == "Physics2::LinearVelocityAngle") || (this.type__pGDInstruction == "Physics2::LinearDamping") || (this.type__pGDInstruction == "Physics2::ApplyForce") || (this.type__pGDInstruction == "Physics2::ApplyImpulseTowardPosition") || (this.type__pGDInstruction == "Physics2::ApplyPolarImpulse") || (this.type__pGDInstruction == "Physics2::ApplyPolarForce") || (this.type__pGDInstruction == "Physics2::ApplyTorque") || (this.type__pGDInstruction == "ModVarObjet") || (this.type__pGDInstruction == "OpacityCapability::OpacityBehavior::SetValue") || (this.type__pGDInstruction == "Player::PlayerBehavior::PutBomb") || (this.type__pGDInstruction == "Player::PlayerBehavior::AllowToWalkOnBomb") || (this.type__pGDInstruction == "Player::PlayerBehavior::SeparateFromBomb") || (this.type__pGDInstruction == "PauseObjectTimer") || (this.type__pGDInstruction == "UnPauseObjectTimer") || (this.type__pGDInstruction == "RemoveObjectTimer") || (this.type__pGDInstruction == "Delete") || (this.type__pGDInstruction == "ResetObjectTimer") || (this.type__pGDInstruction == "SetNumberObjectVariable") || (this.type__pGDInstruction == "Tween::TweenBehavior::AddObjectPositionTween2") || (this.type__pGDInstruction == "Tween::TweenBehavior::AddObjectOpacityTween2") || (this.type__pGDInstruction == "Tween::AddObjectOpacityTween") || (this.type__pGDInstruction == "Tween::AddObjectScaleTween") || (this.type__pGDInstruction == "Tween::AddObjectAngleTween") || (this.type__pGDInstruction == "Tween::AddObjectPositionTween") || (this.type__pGDInstruction == "Tween::AddObjectPositionXTween") || (this.type__pGDInstruction == "Tween::AddObjectPositionYTween") || (this.type__pGDInstruction == "Tween::TweenBehavior::AddObjectPositionXTween2") || (this.type__pGDInstruction == "Tween::TweenBehavior::AddObjectPositionYTween2") || (this.type__pGDInstruction == "Tween::TweenBehavior::AddObjectScaleTween2") || (this.type__pGDInstruction == "SetCenter") || (this.type__pGDInstruction == "SetCenterX") || (this.type__pGDInstruction == "SetCenterY") || (this.type__pGDInstruction == "FlippableCapability::FlippableBehavior::FlipY") || (this.type__pGDInstruction == "FlippableCapability::FlippableBehavior::FlipX") || (this.type__pGDInstruction == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress") || (this.type__pGDInstruction == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl") || (this.type__pGDInstruction == "ActivateBehavior") || jStartsWith(this.type__pGDInstruction, "TopDownMovementBehavior::Simulate") || (this.type__pGDInstruction == "AdvancedJump::HorizontalDash::SimulateDashKey") || (this.type__pGDInstruction == "AdvancedJump::DiveDash::SimulateDiveKey") || jStartsWith(this.type__pGDInstruction, "HedgehogPlatformer::HedgehogCharacter::Simulate") || (this.type__pGDInstruction == "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey") || (this.type__pGDInstruction == "PlatformBehavior::SimulateLeftKey") || (this.type__pGDInstruction == "PlatformBehavior::SimulateRightKey") || (this.type__pGDInstruction == "PlatformBehavior::SimulateJumpKey") || (this.type__pGDInstruction == "PlatformBehavior::SimulateUpKey") || (this.type__pGDInstruction == "PlatformBehavior::SimulateDownKey") || (this.type__pGDInstruction == "PlatformBehavior::SimulateLadderKey") || (this.type__pGDInstruction == "TextContainerCapability::TextContainerBehavior::SetValue") || (this.type__pGDInstruction == "TextInput::TextInputObject::SetText") || (this.type__pGDInstruction == "TextInput::TextInputObject::Focus") || (this.type__pGDInstruction == "TextObject::String") || (this.type__pGDInstruction == "EnableEffect") || (this.type__pGDInstruction == "SetEffectStringParameter") || (this.type__pGDInstruction == "SetEffectDoubleParameter") || (this.type__pGDInstruction == "SnapToGrid::SnapObjectToVirtualGrid") || (this.type__pGDInstruction == "SetStringObjectVariable") || (this.type__pGDInstruction == "SetBooleanObjectVariable") || (this.type__pGDInstruction == "SetObjectVariableAsBoolean") || (this.type__pGDInstruction == "Sticker::Sticker::Stick") || (this.type__pGDInstruction == "ToggleObjectVariableAsBoolean") || (this.type__pGDInstruction == "PushStringToObjectVariable") || (this.type__pGDInstruction == "PushNumberToObjectVariable") || (this.type__pGDInstruction == "ObjectVariableRemoveAt") || (this.type__pGDInstruction == "PlatformBehavior::SetCanJump") || (this.type__pGDInstruction == "PlatformBehavior::JumpSpeed") || (this.type__pGDInstruction == "PlatformBehavior::SimulateControl") || (this.type__pGDInstruction == "PlatformBehavior::JumpSustainTime") || (this.type__pGDInstruction == "PlatformBehavior::Gravity") || (this.type__pGDInstruction == "PlatformBehavior::MaxFallingSpeed") || (this.type__pGDInstruction == "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight") || (this.type__pGDInstruction == "PlatformerTrajectory::PlatformerEvaluator::DrawJump") || (this.type__pGDInstruction == "SetX") || (this.type__pGDInstruction == "SetY") || (this.type__pGDInstruction == "Show") || (this.type__pGDInstruction == "Hide") || (this.type__pGDInstruction == "BehaviorRemapper::RemapForPlatformer::SetCustom") || (this.type__pGDInstruction == "PauseAnimation") || (this.type__pGDInstruction == "PlayAnimation") || (this.type__pGDInstruction == "AnimatableCapability::AnimatableBehavior::PauseAnimation") || (this.type__pGDInstruction == "AnimatableCapability::AnimatableBehavior::PlayAnimation") || (this.type__pGDInstruction == "BBText::SetWrappingWidth") || (this.type__pGDInstruction == "BBText::SetColor") || (this.type__pGDInstruction == "TextObject::Text::SetFontSize") || (this.type__pGDInstruction == "TextObject::Scale") || (this.type__pGDInstruction == "TextObject::WrappingWidth") || (this.type__pGDInstruction == "ResourceBar::ResourceBar::SetValue") || (this.type__pGDInstruction == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue") || (this.type__pGDInstruction == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue") || (this.type__pGDInstruction == "Tween::StopTween") || (this.type__pGDInstruction == "Tween::TweenBehavior::AddObjectVariableTween3") || (this.type__pGDInstruction == "Tween::TweenBehavior::AddObjectOpacityTween3") || (jStartsWith(this.type__pGDInstruction, "AbilityBar::AbilityBar::") && !jEndsWith(this.type__pGDInstruction, "::WasTriggered")) || (this.type__pGDInstruction == "ScoreCounter::ScoreCounter::SetScore") || (this.type__pGDInstruction == "PanelSpriteButton::PanelSpriteButton::SetLabelText") || (this.type__pGDInstruction == "PanelSpriteButton::PanelSpriteButton::SetOpacity") || (this.type__pGDInstruction == "PanelSpriteButton::PanelSpriteButton::Activate") || (this.type__pGDInstruction == "TopDownMovementBehavior::MaxSpeed") || (this.type__pGDInstruction == "TopDownMovementBehavior::Deceleration") || jStartsWith(this.type__pGDInstruction, "TileMap::Set") || (this.type__pGDInstruction == "TopDownMovementBehavior::IgnoreDefaultControls") || (this.type__pGDInstruction == "ChangeLayer") || (this.type__pGDInstruction == "ChangeScaleWidth") || (this.type__pGDInstruction == "ChangeScaleHeight") || (this.type__pGDInstruction == "SetXY") || (this.type__pGDInstruction == "MettreXY") || (this.type__pGDInstruction == "MettreX") || (this.type__pGDInstruction == "MettreY") || (this.type__pGDInstruction == "Health::Health::Hit") || (this.type__pGDInstruction == "Health::Health::SetHealth") || (this.type__pGDInstruction == "MagneticEffect::MagneticEffect::Attraction") || (this.type__pGDInstruction == "MagneticEffect::MagneticEffect::StopAttraction") || (jStartsWith(this.type__pGDInstruction, "RectangleMovement::RectangleMovement::") && !jContains(this.type__pGDInstruction, "::Is")) || (this.type__pGDInstruction == "CurvedMovement::SpeedPathMovement::SetPath") || (this.type__pGDInstruction == "CurvedMovement::SpeedPathMovement::SetPositionOnPath") || (this.type__pGDInstruction == "CurvedMovement::SpeedPathMovement::AccelarateAt") || (this.type__pGDInstruction == "AddForceVers") || (this.type__pGDInstruction == "AddForceTowardObject") || (this.type__pGDInstruction == "PutAroundPosition") || (this.type__pGDInstruction == "PutAroundObject") || (this.type__pGDInstruction == "AddForceAL") || (this.type__pGDInstruction == "AddForceXY") || (this.type__pGDInstruction == "ChangeScale") || (this.type__pGDInstruction == "ChangePlan") || (this.type__pGDInstruction == "SetZOrder") || (this.type__pGDInstruction == "AnimatableCapability::AnimatableBehavior::SetSpeedScale") || (this.type__pGDInstruction == "SpineObject::SpineObject::SetAnimation") || (this.type__pGDInstruction == "ChangeAnimationSpeedScale") || (this.type__pGDInstruction == "PlatformBehavior::MaxSpeed") || (this.type__pGDInstruction == "FlipX") || (this.type__pGDInstruction == "AnimatableCapability::AnimatableBehavior::SetName") || jStartsWith(this.type__pGDInstruction, "Bounce::Bounce::BounceOff") || (this.type__pGDInstruction == "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked") || (this.type__pGDInstruction == "DraggablePhysics::DraggablePhysics::SetMaxForce") || (this.type__pGDInstruction == "DraggablePhysics::DraggablePhysics::SetMouseButton") || (this.type__pGDInstruction == "DraggablePhysics::DraggablePhysics::SetFrequency") || (this.type__pGDInstruction == "DraggablePhysics::DraggablePhysics::SetDamping") || (this.type__pGDInstruction == "DraggablePhysics::DraggablePhysics::ReleaseDrag") || (this.type__pGDInstruction == "PanelSpriteSlider::PanelSpriteSlider::SetValue") || (this.type__pGDInstruction == "PanelSpriteSlider::PanelSpriteSlider::Activate") || (this.type__pGDInstruction == "ScalableCapability::ScalableBehavior::SetX") || (this.type__pGDInstruction == "ScalableCapability::ScalableBehavior::SetY") || (this.type__pGDInstruction == "ResizableCapability::ResizableBehavior::SetWidth") || (this.type__pGDInstruction == "ResizableCapability::ResizableBehavior::SetHeight") || (this.type__pGDInstruction == "FaceForward::FaceForward::SetRotationSpeed") || (this.type__pGDInstruction == "Checkbox::Checkbox::SetChecked") || (this.type__pGDInstruction == "DraggableSliderControl::DraggableSliderControl::SetValue") || (this.type__pGDInstruction == "DraggableSliderControl::DraggableSliderControl::SetValueMax") || (this.type__pGDInstruction == "BitmapText::SetTint") || (this.type__pGDInstruction == "BitmapText::BitmapTextObject::SetText") || (this.type__pGDInstruction == "BitmapText::BitmapTextObject::SetOpacity") || (this.type__pGDInstruction == "ScalableCapability::ScalableBehavior::SetValue") || (this.type__pGDInstruction == "ChangeColor") || (this.type__pGDInstruction == "Opacity") || (this.type__pGDInstruction == "Rotate") || (this.type__pGDInstruction == "RotateTowardPosition") || (this.type__pGDInstruction == "TourneVersPos") || (this.type__pGDInstruction == "TourneVers") || (this.type__pGDInstruction == "MultitouchJoystick::MultitouchJoystick::ActivateJoystick") || (this.type__pGDInstruction == "RotateTowardAngle") || (this.type__pGDInstruction == "TiledUnitsBar::TiledUnitsBar::SetValue") || (this.type__pGDInstruction == "TiledSpriteObject::Width") || (this.type__pGDInstruction == "TiledSpriteObject::SetOpacity") || (this.type__pGDInstruction == "TiledSpriteObject::XOffset") || (this.type__pGDInstruction == "TiledSpriteObject::YOffset") || (this.type__pGDInstruction == "SeparateFromObjects") || (this.type__pGDInstruction == "AddForceTowardPosition") || (this.type__pGDInstruction == "PathfindingBehavior::MaxSpeed") || (this.type__pGDInstruction == "PathfindingBehavior::SetDestination") || (this.type__pGDInstruction == "NavMeshPathfinding::MoveTo") || (this.type__pGDInstruction == "CharacterMovement::ChooseAnimationDirection") || (this.type__pGDInstruction == "DrawPathfinding::DrawPathfinding::DrawPathfinding") || (this.type__pGDInstruction == "SetAngle") || (this.type__pGDInstruction == "ChangeDirection") || (this.type__pGDInstruction == "Arreter") || (this.type__pGDInstruction == "ClearForces") || (this.type__pGDInstruction == "ChangeSprite") || (this.type__pGDInstruction == "ChangeAnimation") || (this.type__pGDInstruction == "SetAnimationName") || (this.type__pGDInstruction == "AnimatableCapability::AnimatableBehavior::SetIndex")
        local end_::Int32 = AllBinary.size(this.selection)
        let
            this.selected = (0 % Int32)
            while this.selected < end_
            layer = AllBinary.get(this.selection, this.selected)
            if action
                if !Base.isempty(this.buttonFilter_pGDInstruction) && this.buttonInverted_pGDInstruction == AllBinary.buttonMatches(this, layer, this.buttonFilter_pGDInstruction)
                    @goto jNext128
                end
                if AllBinary.matchesNumbers(this, layer.gdObject) && AllBinary.matchesStrings(this, layer.gdObject) && AllBinary.matchesCaptions(this, layer)
                    AllBinary.change(this, layer)
                end
            elseif this.pointerFilter_pGDInstruction && !AllBinary.overPointer(this.state, layer, AllBinary.MouseX(this.util), AllBinary.MouseY(this.util))
                @goto jNext128
            elseif this.inverted_pGDInstruction != AllBinary.test(this, layer)
                AllBinary.pick(this, picked, layer)
                return true
            end
                @label jNext128
                this.selected += true
            end
        end
        return action
end


function test(this::GDInstruction, layer::jOverloadType(:GDGameLayer))
        if ("GamepadTester::GamepadTester::PlayerId" == this.type__pGDInstruction)
            return jArrayLength(layer.gamepadTester) > (0 % Int32) && AllBinary.matches(this, layer.gamepadTester[(0 % Int32) + 1].player, (1 % Int32))
        end
        if ("ResizableCapability::ResizableBehavior::Width" == this.type__pGDInstruction)
            return AllBinary.matches(this, (layer.strokeSurface == staticGet_EMPTY(GDStrokeSurface) ? layer.gdObject.width : AllBinary.width(layer.strokeSurface)), (2 % Int32))
        end
        if ("ResizableCapability::ResizableBehavior::Height" == this.type__pGDInstruction)
            return AllBinary.matches(this, (layer.strokeSurface == staticGet_EMPTY(GDStrokeSurface) ? layer.gdObject.height : AllBinary.height(layer.strokeSurface)), (2 % Int32))
        end
        if jStartsWith(this.type__pGDInstruction, "PathPainter::PathPainter::")
            if !AllBinary.containsKey(this.state.fieldPaths, layer)
                return false
            end
            local path = AllBinary.get(this.state.fieldPaths, layer)
            local x::Float64 = AllBinary.number(this, "CursorX()")
            local y::Float64 = AllBinary.number(this, "CursorY()")
            if AllBinary.step(path, AllBinary.frameIndex(this.state), AllBinary.pointerDown(this.state, "Left"), x, y)
                AllBinary.display(path, layer, x, y)
            end
            if jEndsWith(this.type__pGDInstruction, "::HasIntersectionWithBall")
                local fields = AllBinary.newArrayList()
                AllBinary.collect(this, AllBinary.p(this, (2 % Int32)), fields)
                for field in jIterable(fields)
                    if !AllBinary.isDestroyed(field) && AllBinary.intersects(path, field.field, x, y)
                        return true
                    end
                end
                return false
            end
            return AllBinary.condition(path, this.type__pGDInstruction)
        end
        local anyType = layer.gdObject
        if jStartsWith(this.type__pGDInstruction, "PlayingCard::PlayingCard::Check")
            return AllBinary.checkCard(this, layer, this.type__pGDInstruction, AllBinary.p(this, (1 % Int32)), AllBinary.p(this, (2 % Int32)))
        end
        if ("ObjectStack::ObjectStack::CheckHeight" == this.type__pGDInstruction)
            return Float64(AllBinary.size(AllBinary.stack(this.state, layer))) == AllBinary.n(this, (2 % Int32))
        end
        if ("MarchingSquares::MarchingSquaresBehavior::ContainsPoint" == this.type__pGDInstruction)
            return AllBinary.contains(layer.field, AllBinary.n(this, (2 % Int32)), AllBinary.n(this, (3 % Int32)))
        end
        if ("MarchingSquares::MarchingSquaresBehavior::CheckFieldValue" == this.type__pGDInstruction)
            return AllBinary.valueAt(layer.field, AllBinary.n(this, (2 % Int32)), AllBinary.n(this, (3 % Int32))) > AllBinary.n(this, (4 % Int32))
        end
        if ("MarchingSquares::MarchingSquaresBehavior::CheckFillOutside" == this.type__pGDInstruction)
            return AllBinary.fillOutside(layer.field) == AllBinary.copySetting(this, (2 % Int32))
        end
        if ("ToggleSwitch::ToggleSwitch::IsChecked" == this.type__pGDInstruction)
            return AllBinary.checked(AllBinary.control(layer))
        end
        if ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled" == this.type__pGDInstruction)
            return AllBinary.justSwitched(this.state, layer, AllBinary.checked(this.state, layer))
        end
        if ("PanelSpriteButton::PanelSpriteButton::IsActivated" == this.type__pGDInstruction)
            return AllBinary.enabled(this.state, layer, "ButtonFSM")
        end
        if (jStartsWith(this.type__pGDInstruction, "ButtonStates::ButtonFSM::") || jStartsWith(this.type__pGDInstruction, "PanelSpriteButton::PanelSpriteButton::")) && (jEndsWith(this.type__pGDInstruction, "::IsIdle") || jEndsWith(this.type__pGDInstruction, "::IsClicked") || jEndsWith(this.type__pGDInstruction, "::IsPressed") || jEndsWith(this.type__pGDInstruction, "::IsPressedOutside") || jEndsWith(this.type__pGDInstruction, "::IsHovered"))
            local buttonBehavior = (jStartsWith(this.type__pGDInstruction, "PanelSpriteButton::") ? "ButtonFSM" : AllBinary.p(this, (1 % Int32)))
            return AllBinary.enabled(this.state, layer, buttonBehavior) && AllBinary.buttonMatches(this, layer, this.type__pGDInstruction)
        end
        if (this.type__pGDInstruction == "ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned")
            return AllBinary.spawner(this.state, layer).spawned
        end
        if ("SpriteToggleSwitch::SpriteToggleSwitch::IsChecked" == this.type__pGDInstruction)
            return AllBinary.checked(this.state, layer)
        end
        if ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked" == this.type__pGDInstruction)
            return AllBinary.justSwitched(this.state, layer, true)
        end
        if ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked" == this.type__pGDInstruction)
            return AllBinary.justSwitched(this.state, layer, false)
        end
        if ("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered" == this.type__pGDInstruction)
            return AllBinary.isVisible(layer) && AllBinary.hovered(this.state, layer, AllBinary.MouseX(this.util), AllBinary.MouseY(this.util))
        end
        if ("DraggablePhysics::DraggablePhysics::IsBeingDragged" == this.type__pGDInstruction)
            return AllBinary.dragging(AllBinary.physics(this.state), layer)
        end
        if ("MultitouchJoystick::MultitouchJoystick::IsPressed" == this.type__pGDInstruction) || ("MultitouchJoystick::MultitouchButton::IsPressed" == this.type__pGDInstruction)
            return AllBinary.pressing(this.state, layer)
        end
        if ("MultitouchJoystick::MultitouchButton::IsReleased" == this.type__pGDInstruction)
            return AllBinary.clicked(this.state, layer)
        end
        if ("ObjectStack::ObjectStack::Height" == this.type__pGDInstruction)
            return AllBinary.matches(this, AllBinary.size(AllBinary.stack(this.state, layer)), (2 % Int32))
        end
        if ("ObjectStack::ObjectStack::IsEmpty" == this.type__pGDInstruction)
            return AllBinary.isEmpty(AllBinary.stack(this.state, layer))
        end
        if ("ObjectStack::Contains" == this.type__pGDInstruction) || ("ObjectStack::ContainsAt" == this.type__pGDInstruction) || ("ObjectStack::HasOnTop" == this.type__pGDInstruction) || ("ObjectStack::ContainsBetween" == this.type__pGDInstruction)
            local owners = AllBinary.newArrayList()
            AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), owners)
            for candidate in jIterable(this.context)
                if candidate !== nothing && AllBinary.contains(owners, candidate)
                    AllBinary.clear(owners)
                    AllBinary.add(owners, candidate)
                    break
                end
            end
            local interval::Bool = (this.type__pGDInstruction == "ObjectStack::ContainsBetween")
            local at::Bool = (this.type__pGDInstruction == "ObjectStack::ContainsAt")
            local low::Int32 = (interval || at ? (jToInt32(AllBinary.n(this, (4 % Int32))) % Int32) : (0 % Int32))
            local high::Int32 = (interval ? (jToInt32(AllBinary.n(this, (5 % Int32))) % Int32) : (at ? low : staticGet_MAX_VALUE(Integer)))
            for owner in jIterable(owners)
                local stack = AllBinary.stack(this.state, owner)
                local position::Int32 = AllBinary.indexOf(stack, layer)
                if position < (0 % Int32)
                    continue
                end
                if (this.type__pGDInstruction == "ObjectStack::HasOnTop")
                    if position == AllBinary.size(stack) - (1 % Int32)
                        return true
                    end
                elseif position >= low && position <= high
                    return true
                end
            end
            return false
        end
        if ("ThreeDFlip::ThreeDFlip::IsFlipped" == this.type__pGDInstruction)
            return AllBinary.flipped(this.state, layer)
        end
        if ("AdvancedJump::AdvancedJump::CanCoyoteJump" == this.type__pGDInstruction)
            return AllBinary.canCoyoteJump(this.state.platforms, layer)
        end
        if ("AbilityBar::AbilityBar::WasTriggered" == this.type__pGDInstruction)
            return AllBinary.triggered(layer.abilities, AllBinary.s(this, (1 % Int32)))
        end
        if ("ScoreCounter::ScoreCounter::Score" == this.type__pGDInstruction)
            return AllBinary.matches(this, AllBinary.score(layer), (1 % Int32))
        end
        if (this.type__pGDInstruction == "Swipe::Swipe::IsDone")
            local gesture = this.state.objectSwipe
            gesture.enabled = true
            return gesture.endFrame == AllBinary.frameIndex(this.state) && jSub(gesture.end_, gesture.start) <= this.swipeSeconds_pGDInstruction * 1000.0 && AllBinary.measure(gesture, "Length") >= this.swipeDistance_pGDInstruction
        end
        if ("DraggableSliderControl::DraggableSliderControl::IsBeingDragged" == this.type__pGDInstruction) && AllBinary.hasViewControl(this.state, layer)
            return AllBinary.draggingControl(this.state, layer)
        end
        if jStartsWith(this.type__pGDInstruction, "RectangleMovement::RectangleMovement::Is")
            return AllBinary.matches(layer.rectanglePath, jSubstring(this.type__pGDInstruction, jAdd(jLastIndexOf(this.type__pGDInstruction, UInt16(':')), (1 % Int32))))
        end
        if jStartsWith(this.type__pGDInstruction, "Flash::Flash") && jEndsWith(this.type__pGDInstruction, "::IsFlashing")
            local kind = jSubstring(this.type__pGDInstruction, (7 % Int32), jLastIndexOf(this.type__pGDInstruction, "::"))
            return AllBinary.running(AllBinary.flash(this.state, layer, AllBinary.p(this, (1 % Int32)), kind, 0.1))
        end
        if (this.type__pGDInstruction == "CurvedMovement::SpeedPathMovement::Speed")
            return AllBinary.matches(this, AllBinary.speed(this.state.curves, layer), (2 % Int32))
        end
        if (this.type__pGDInstruction == "Player::PlayerBehavior::CanPutBomb")
            return AllBinary.canPutBomb(this, layer)
        end
        if AllBinary.containsKey(this.behaviorExpressions_pGDInstruction, this.type__pGDInstruction)
            local node = AllBinary.get(this.behaviorExpressions_pGDInstruction, this.type__pGDInstruction)
            local args = jNewArray(Any, jArrayLength(this.parameters_pGDInstruction) + (1 % Int32), nothing)
            args[(1 % Int32) + 1] = layer
            args[(2 % Int32) + 1] = AllBinary.p(this, (1 % Int32))
            local others = AllBinary.newArrayList()
            let
                local p::Int32 = (2 % Int32)
                while p < jArrayLength(this.parameters_pGDInstruction)
                AllBinary.collect(this, AllBinary.p(this, p), others)
                args[p + (1 % Int32) + 1] = (AllBinary.isEmpty(others) ? AllBinary.s(this, p) : AllBinary.get(others, (0 % Int32)))
                    p += Int32(1)
                end
            end
            AllBinary.processExtensionParams(node, args, jNewArray(Int32, jArrayLength(args), Int32(0)), jNewArray(Int64, jArrayLength(args), Int64(0)), jNewArray(Float32, jArrayLength(args), 0.0f0))
            local result = AllBinary.getReturnValue(node)
            if Base.isa(result, String) && jArrayLength(this.parameters_pGDInstruction) >= (4 % Int32)
                return AllBinary.compare(GDInstructionOperands, jCompareTo(((result)), AllBinary.s(this, (3 % Int32))), AllBinary.p(this, (2 % Int32)), (0 % Int32))
            end
            if Base.isa(result, Number) && jArrayLength(this.parameters_pGDInstruction) >= (4 % Int32) && (("=" == AllBinary.p(this, (2 % Int32))) || ("!=" == AllBinary.p(this, (2 % Int32))) || jStartsWith(AllBinary.p(this, (2 % Int32)), "<") || jStartsWith(AllBinary.p(this, (2 % Int32)), ">"))
                return AllBinary.matches(this, AllBinary.doubleValue(((result))), (2 % Int32))
            end
            return AllBinary.equals(true, result)
        end
        let selector = this.type__pGDInstruction
            if selector == "Tween::Exists" || selector == "Tween::HasFinished"
                return AllBinary.finished(this.state.tweens, layer, AllBinary.s(this, (2 % Int32)))
            elseif selector == "Tween::IsPlaying"
                return AllBinary.playing(this.state.tweens, layer, AllBinary.s(this, (2 % Int32)))
            elseif selector == "CompareObjectTimer"
                return AllBinary.matches(this, AllBinary.objectSeconds(this.state, layer, AllBinary.s(this, (1 % Int32))), (2 % Int32))
            elseif selector == "AnimatableCapability::AnimatableBehavior::Index"
                return AllBinary.matches(this, anyType.animation, (2 % Int32))
            elseif selector == "OpacityCapability::OpacityBehavior::Value"
                return AllBinary.matches(this, anyType.opacity, (2 % Int32))
            elseif selector == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way" || selector == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way"
                if !(Base.isa(anyType, SoftJoystickInterface)) || !AllBinary.pointerDown(this.state)
                    return false
                end
                local stick = (anyType)
                if !AllBinary.hasPointer(this.state, AllBinary.getId(stick))
                    return false
                end
                local stickX::Float64 = AllBinary.StickForceX(stick)
                local stickY::Float64 = AllBinary.StickForceY(stick)
                if Base.max(Base.abs(stickX), Base.abs(stickY)) < 0.1
                    return false
                end
                if jEndsWith(this.type__pGDInstruction, "8Way")
                    local vertical = (Base.abs(stickY) > jMul(0.4142, Base.abs(stickX)) ? ((stickY < 0.0 ? "Down" : "Up")) : "")
                    local horizontal = (Base.abs(stickX) > jMul(0.4142, Base.abs(stickY)) ? ((stickX < 0.0 ? "Left" : "Right")) : "")
                    return AllBinary.equalsIgnoreCase((jstr(vertical) * jstr(horizontal)), AllBinary.s(this, (1 % Int32)))
                end
                local pushed = (Base.abs(stickX) > Base.abs(stickY) ? ((stickX < 0.0 ? "Left" : "Right")) : ((stickY < 0.0 ? "Down" : "Up")))
                return jEqualsIgnoreCase(pushed, AllBinary.s(this, (1 % Int32)))
            elseif selector == "TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround"
                return AllBinary.movingAround(this.state.topDown, layer, AllBinary.n(this, (2 % Int32)), AllBinary.n(this, (3 % Int32)))
            elseif selector == "TopDownMovementBehavior::IsMoving"
                return AllBinary.moving(this.state.topDown, layer) || AllBinary.getUnscaled(AllBinary.getVelocityXBasicDecimalP(AllBinary.getVelocityProperties(layer))) != (0 % Int32) || AllBinary.getUnscaled(AllBinary.getVelocityYBasicDecimalP(AllBinary.getVelocityProperties(layer))) != (0 % Int32)
            elseif selector == "Distance"
                local distanceTargets = AllBinary.newArrayList()
                AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), distanceTargets)
                local limit::Float64 = AllBinary.n(this, (2 % Int32))
                for otherLayer in jIterable(distanceTargets)
                    if layer !== otherLayer && !AllBinary.isDestroyed(otherLayer) && jMath_hypot(jSub(AllBinary.CenterX(otherLayer.gdObject), AllBinary.CenterX(anyType)), jSub(AllBinary.CenterY(otherLayer.gdObject), AllBinary.CenterY(anyType))) < limit
                        return true
                    end
                end
                return false
            elseif selector == "ZOrder" || selector == "Plan"
                return AllBinary.matches(this, jSub(anyType.zOrder, anyType.placementDepthBase), (1 % Int32))
            elseif selector == "TileMap::TilemapJsonFile"
                return AllBinary.equals(layer.tiledScene.file, AllBinary.p(this, (1 % Int32)))
            elseif selector == "TileMap::DisplayMode"
                return AllBinary.equals(layer.tiledScene.mode, AllBinary.s(this, (1 % Int32)))
            elseif selector == "TileMap::LayerIndex"
                return AllBinary.matches(this, layer.tiledScene.index, (1 % Int32))
            elseif selector == "Sprite"
                return AllBinary.matches(this, AllBinary.getFrame(AllBinary.getIndexedAnimationInterface(layer)), (1 % Int32))
            elseif selector == "PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround"
                return AllBinary.movingAround(this.state.paths, layer, AllBinary.n(this, (2 % Int32)), AllBinary.n(this, (3 % Int32)))
            elseif selector == "PathfindingBehavior::Speed"
                return AllBinary.matches(this, AllBinary.speed(this.state.paths, layer), (2 % Int32))
            elseif selector == "BehaviorActivated"
                return AllBinary.enabled(this.state, layer, AllBinary.p(this, (1 % Int32)))
            elseif selector == "CharacterMovement::IsMoving"
                return AllBinary.moving(this.state.topDown, layer) || AllBinary.enabled(this.state, layer, AllBinary.p(this, (2 % Int32))) && AllBinary.distanceSquared(this.state.navigation, layer) > (9 % Int32)
            elseif selector == "NavMeshPathfinding::DestinationReached"
                return AllBinary.reached(this.state.navigation, layer)
            elseif selector == "NavMeshPathfinding::PathFound"
                return AllBinary.found(this.state.navigation, layer)
            elseif selector == "Physics2::IsSleeping"
                return AllBinary.sleeping(AllBinary.physics(this.state), layer)
            elseif selector == "Physics2::JointFirstObject"
                return AllBinary.firstJointBody(AllBinary.physics(this.state), layer, (jToInt32(AllBinary.n(this, (2 % Int32))) % Int32))
            elseif selector == "PathfindingBehavior::PathFound"
                return AllBinary.found(this.state.paths, layer)
            elseif selector == "ScalableCapability::ScalableBehavior::X"
                return AllBinary.matches(this, anyType.scaleX, (2 % Int32))
            elseif selector == "ScalableCapability::ScalableBehavior::Y"
                return AllBinary.matches(this, anyType.scaleY, (2 % Int32))
            elseif selector == "ResizableCapability::ResizableBehavior::Width"
                return AllBinary.matches(this, anyType.width, (2 % Int32))
            elseif selector == "ResizableCapability::ResizableBehavior::Height"
                return AllBinary.matches(this, anyType.height, (2 % Int32))
            elseif selector == "ScaleWidth"
                return AllBinary.matches(this, anyType.scaleX, (1 % Int32))
            elseif selector == "BBText::IsWrappingWidth"
                return AllBinary.matches(this, AllBinary.textStyle(layer).wrap, (1 % Int32))
            elseif selector == "Video::ToggleRequested"
                begin
                    if !AllBinary.overPointer(this.state, layer, AllBinary.MouseX(this.util), AllBinary.MouseY(this.util))
                        return AllBinary.toggleRequested(anyType.video, false)
                    end
                    if AllBinary.held(this.state, "Space")
                        return AllBinary.toggleRequested(anyType.video, true)
                    end
                    if !AllBinary.pointerReleased(this.state, "Left")
                        return AllBinary.toggleRequested(anyType.video, false)
                    end
                    local videoControls = AllBinary.newArrayList()
                    AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), videoControls)
                    for button in jIterable(videoControls)
                        if AllBinary.clicked(this.state, button)
                            return AllBinary.toggleRequested(anyType.video, true)
                        end
                    end
                    AllBinary.collect(this, AllBinary.p(this, (2 % Int32)), videoControls)
                    for control in jIterable(videoControls)
                        if AllBinary.clicked(this.state, control)
                            return AllBinary.toggleRequested(anyType.video, false)
                        end
                    end
                    return AllBinary.toggleRequested(anyType.video, AllBinary.clicked(this.state, layer))
                end
            elseif selector == "Video::WasPlaying"
                return AllBinary.wasPlaying(anyType.video)
            elseif selector == "Video::WasPaused"
                return !AllBinary.wasPlaying(anyType.video)
            elseif selector == "Video::Play"
                return AllBinary.playing(anyType.video)
            elseif selector == "Video::Pause"
                return !AllBinary.playing(anyType.video)
            elseif selector == "Video::Mute"
                return AllBinary.muted(anyType.video)
            elseif selector == "Video::Loop"
                return AllBinary.looping(anyType.video)
            elseif selector == "Video::Volume"
                return AllBinary.matches(this, AllBinary.volume(anyType.video), (1 % Int32))
            elseif selector == "Video::CurrentTime"
                return AllBinary.matches(this, AllBinary.time(anyType.video), (1 % Int32))
            elseif selector == "Opacity" || selector == "CompareOpacity" || selector == "TextObject::Opacity"
                return AllBinary.matches(this, anyType.opacity, (1 % Int32))
            elseif selector == "PosX"
                return AllBinary.matches(this, AllBinary.X(anyType), (1 % Int32))
            elseif selector == "PosY"
                return AllBinary.matches(this, AllBinary.Y(anyType), (1 % Int32))
            elseif selector == "ObjectVariableChildCount"
                return AllBinary.matches(this, AllBinary.count(this.variables, anyType, AllBinary.structurePath(this, AllBinary.p(this, (1 % Int32)))), (2 % Int32))
            elseif selector == "BooleanObjectVariable"
                local booleanPath = (jContains(AllBinary.p(this, (1 % Int32)), "[") ? AllBinary.structurePath(this, AllBinary.p(this, (1 % Int32))) : AllBinary.p(this, (1 % Int32)))
                return (AllBinary.has(this.variables, anyType, booleanPath) && AllBinary.equals(true, AllBinary.get(this.variables, anyType, booleanPath))) == (AllBinary.p(this, (2 % Int32)) == "true")
            elseif selector == "ObjectVariableAsBoolean"
                return AllBinary.equals(true, AllBinary.get(this.variables, anyType, AllBinary.p(this, (1 % Int32)))) == (AllBinary.p(this, (2 % Int32)) == "true")
            elseif selector == "TextInput::TextInputObject::IsInputSubmitted"
                return AllBinary.isSubmitted(this, layer)
            elseif selector == "TextInput::TextInputObject::Focused"
                return AllBinary.hasFocus(AllBinary.getAnimationBehavior(AllBinary.getDimensionalBehavior(layer)))
            elseif selector == "CompareObjectText" || selector == "TextInput::TextInputObject::Text"
                return AllBinary.compare(GDInstructionOperands, AllBinary.compareTo(AllBinary.Text(layer), AllBinary.s(this, (2 % Int32))), AllBinary.p(this, (1 % Int32)), (0 % Int32))
            elseif selector == "TextContainerCapability::TextContainerBehavior::Value"
                return AllBinary.compare(GDInstructionOperands, AllBinary.compareTo(AllBinary.Text(layer), AllBinary.s(this, (3 % Int32))), AllBinary.p(this, (2 % Int32)), (0 % Int32))
            elseif selector == "VarObjet"
                if jContains(AllBinary.p(this, (3 % Int32)), ".Variable(") || Base.isa(AllBinary.get(this.variables, anyType, AllBinary.p(this, (1 % Int32))), String)
                    return AllBinary.matches(this, AllBinary.numericVariable(this, anyType, AllBinary.p(this, (1 % Int32))), (2 % Int32))
                end
                @goto jCase133_50
            elseif selector == "NumberObjectVariable"
                @label jCase133_50
                local objectNumber = AllBinary.get(this.variables, anyType, AllBinary.p(this, (1 % Int32)))
                return AllBinary.matches(this, (Base.isa(objectNumber, Number) ? AllBinary.doubleValue(((objectNumber))) : (0 % Int32)), (2 % Int32))
            elseif selector == "StringObjectVariable"
                local value = (AllBinary.has(this.variables, anyType, AllBinary.p(this, (1 % Int32))) ? AllBinary.toString(AllBinary.get(this.variables, anyType, AllBinary.p(this, (1 % Int32)))) : "")
                return AllBinary.compare(GDInstructionOperands, jCompareTo(value, AllBinary.s(this, (3 % Int32))), AllBinary.p(this, (2 % Int32)), (0 % Int32))
            elseif selector == "IsEffectEnabled"
                local effect = AllBinary.s(this, (1 % Int32))
                return AllBinary.hasEffect(anyType, effect) && !("false" == AllBinary.get(AllBinary.effects(this.state, layer), effect))
            elseif selector == "Checkbox::Checkbox::IsChecked"
                return AllBinary.checked(AllBinary.control(layer))
            elseif selector == "PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged"
                return AllBinary.enabled(this.state, layer, "PanelSpriteSlider") && AllBinary.pressing(this.state, layer)
            elseif selector == "LevelSelector::LevelSelector::IsAnyLevelChosen"
                return layer.selector.chosen > (0 % Int32)
            elseif selector == "TopDownMovementBehavior::XVelocity"
                return AllBinary.matches(this, AllBinary.velocity(this.state.topDown, layer, true), (2 % Int32))
            elseif selector == "TopDownMovementBehavior::YVelocity"
                return AllBinary.matches(this, AllBinary.velocity(this.state.topDown, layer, false), (2 % Int32))
            elseif selector == "Visible"
                return AllBinary.isVisible(layer)
            elseif selector == "Invisible"
                return !AllBinary.isVisible(layer)
            elseif selector == "Arret"
                return AllBinary.getUnscaled(AllBinary.getVelocityXBasicDecimalP(AllBinary.getVelocityProperties(layer))) == (0 % Int32) && AllBinary.getUnscaled(AllBinary.getVelocityYBasicDecimalP(AllBinary.getVelocityProperties(layer))) == (0 % Int32) && AllBinary.getUnscaled(AllBinary.getVelocityZBasicDecimalP(AllBinary.getVelocityProperties(layer))) == (0 % Int32)
            elseif selector == "Animation"
                return AllBinary.matches(this, anyType.animation, (1 % Int32))
            elseif selector == "PlatformBehavior::CanJump"
                return AllBinary.canJump(this.state.platforms, layer)
            elseif selector == "PlatformBehavior::IsJumping"
                return AllBinary.jumping(this.state.platforms, layer)
            elseif selector == "Turret::Turret::IsMoving"
                return AllBinary.moving(AllBinary.turret(layer.gdObject, AllBinary.p(this, (1 % Int32))))
            elseif selector == "PlatformBehavior::IsMoving"
                return AllBinary.moving(this.state.platforms, layer)
            elseif selector == "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle"
                return AllBinary.movingEvenALittle(this.state.platforms, layer)
            elseif selector == "PlatformBehavior::IsFalling"
                return AllBinary.falling(this.state.platforms, layer)
            elseif selector == "PlatformBehavior::IsOnLadder"
                return AllBinary.onLadder(this.state.platforms, layer)
            elseif selector == "PlatformBehavior::IsOnFloor"
                return AllBinary.grounded(this.state.platforms, layer)
            elseif selector == "PanelSpriteButton::PanelSpriteButton::IsClicked" || selector == "ButtonStates::ButtonFSM::IsClicked"
                return AllBinary.clicked(this.state, layer)
            elseif selector == "ObjectTimerPaused"
                return AllBinary.objectTimerPaused(this.state, layer, AllBinary.s(this, (1 % Int32)))
            elseif selector == "ObjectTimer"
                return AllBinary.objectTimerReached(this.state, layer, AllBinary.s(this, (1 % Int32)), AllBinary.n(this, (2 % Int32)))
            elseif selector == "ButtonStates::ButtonFSM::IsHovered"
                return AllBinary.hovered(this.state, layer, AllBinary.MouseX(this.util), AllBinary.MouseY(this.util))
            elseif selector == "PanelSpriteButton::PanelSpriteButton::IsPressed" || selector == "ButtonStates::ButtonFSM::IsPressed"
                return AllBinary.pressing(this.state, layer)
            elseif selector == "FlippableCapability::FlippableBehavior::FlippedX"
                return anyType.scaleX < (0 % Int32)
            elseif selector == "FlippableCapability::FlippableBehavior::FlippedY"
                return anyType.scaleY < (0 % Int32)
            elseif selector == "HasNoForces"
                return AllBinary.speed(this.state.eventForces, layer) == (0 % Int32) && AllBinary.isMovingX(layer) == (0 % Int32) && AllBinary.isMovingY(layer) == (0 % Int32)
            elseif selector == "DraggableBehavior::Dragged"
                return AllBinary.dragging(this.state, layer, AllBinary.p(this, (1 % Int32)))
            elseif selector == "CancellableDraggable::CancellableDraggable::DraggingIsCancelled"
                return AllBinary.dragCancelled(this.state, layer)
            elseif selector == "DraggableBehavior::Dropped"
                return AllBinary.dropped(this.state, layer)
            elseif selector == "Physics2::IsStatic"
                return AllBinary.stationary(AllBinary.physics(this.state), layer)
            elseif selector == "Physics2::LinearVelocityLength"
                return AllBinary.matches(this, jMath_hypot(AllBinary.velocity(AllBinary.physics(this.state), layer, true), AllBinary.velocity(AllBinary.physics(this.state), layer, false)), (2 % Int32))
            elseif selector == "Physics2::CollisionStarted" || selector == "Physics2::Collision"
                local colliders = AllBinary.newArrayList()
                AllBinary.collect(this, AllBinary.p(this, (2 % Int32)), colliders)
                return AllBinary.touching(AllBinary.physics(this.state), layer, colliders, ("Physics2::CollisionStarted" == this.type__pGDInstruction))
            elseif selector == "CollisionPoint"
                return AllBinary.contains(this.state.platforms, layer, jNarrow(Int32, jMath_round(jAdd(AllBinary.n(this, (1 % Int32)), jMul(this.originX_pGDInstruction, Base.abs(anyType.scaleX))))), jNarrow(Int32, jMath_round(jAdd(AllBinary.n(this, (2 % Int32)), jMul(this.originY_pGDInstruction, Base.abs(anyType.scaleY))))))
            elseif selector == "SpineObject::SpineObject::Animation"
                return AllBinary.compare(GDInstructionOperands, anyType.animationMixingDuration, AllBinary.p(this, (1 % Int32)), Float32(AllBinary.n(this, (2 % Int32))))
            elseif selector == "AnimatableCapability::AnimatableBehavior::Name"
                return AllBinary.compare(GDInstructionOperands, AllBinary.compareTo(AllBinary.getAnimationFromIndex(anyType, anyType.animation), AllBinary.s(this, (3 % Int32))), AllBinary.p(this, (2 % Int32)), (0 % Int32))
            elseif selector == "AnimationName"
                return (AllBinary.s(this, (1 % Int32)) == AllBinary.getAnimationFromIndex(anyType, anyType.animation))
            elseif selector == "SourisSurObjet" || selector == "IsCursorOnObject"
                return AllBinary.hovered(this.state, layer, AllBinary.MouseX(this.util), AllBinary.MouseY(this.util))
            elseif selector == "AnimatableCapability::AnimatableBehavior::HasAnimationEnded"
                return AllBinary.singleFrameEnded(layer) || AllBinary.hasAnimationEnded(layer)
            elseif selector == "AnimationEnded" || selector == "AnimationEnded2"
                return AllBinary.hasAnimationEnded(layer)
            elseif selector == "AngleOfDisplacement" || selector == "IsTotalForceAngleAround"
                local vx::Float64 = AllBinary.getUnscaled(AllBinary.getVelocityXBasicDecimalP(AllBinary.getVelocityProperties(layer)))
                local vy::Float64 = AllBinary.getUnscaled(AllBinary.getVelocityYBasicDecimalP(AllBinary.getVelocityProperties(layer)))
                local angle::Float64 = (AllBinary.speed(this.state.eventForces, layer) > (0 % Int32) ? AllBinary.angle(this.state.eventForces, layer) : jMath_toDegrees(jMath_atan2(vy, vx)))
                if ("AngleOfDisplacement" == this.type__pGDInstruction)
                    return Base.abs(AllBinary.n(this, (1 % Int32)) - ((angle < 0.0 ? angle + 360.0 : angle))) < jDivide(AllBinary.n(this, (2 % Int32)), 2.0)
                end
                return AllBinary.around(GDInstruction, angle, AllBinary.n(this, (1 % Int32)), AllBinary.n(this, (2 % Int32)))
            else
                return AllBinary.matches(this, AllBinary.property(GDInstructionOperands, anyType, this.type__pGDInstruction), (1 % Int32))
            end
        end
end


function around(::Type{GDInstruction}, angle, target, tolerance)
        initializeJavaClass(GDInstruction)
        angle = jAs(Float64, angle)
        target = jAs(Float64, target)
        tolerance = jAs(Float64, tolerance)
        return Base.abs(jMath_IEEEremainder(angle - target, (360 % Int32))) <= tolerance
end


function centerPosition(this::GDInstruction, position, size, op)
        position = jAs(Int32, position)
        size = jAs(Int32, size)
        op = jAs(Int32, op)
        local center::Float64 = Float64(position) + Float64(size) * 0.5
        local value::Float64 = AllBinary.n(this, op + (1 % Int32))
        let selector = AllBinary.p(this, op)
            if selector == "+"
                return position + (jToInt32(value) % Int32)
            elseif selector == "-"
                return position - (jToInt32(value) % Int32)
            elseif selector == "*"
                return (jToInt32((center * value - Float64(size) * 0.5)) % Int32)
            elseif selector == "/"
                return (value == 0.0 ? position : (jToInt32((jDivide(center, value) - Float64(size) * 0.5)) % Int32))
            else
                return (jToInt32((value - Float64(size) * 0.5)) % Int32)
            end
        end
end


function reflect(this::GDInstruction, factory::jOverloadType(:GDExtensionObjectList))
        AllBinary.collect(this, AllBinary.p(this, (5 % Int32)), this.selection)
        if AllBinary.isEmpty(this.selection)
            return false
        end
        local surface::Int32 = AllBinary.getYP(AllBinary.get(this.selection, (0 % Int32)))
        AllBinary.collect(this, AllBinary.p(this, (2 % Int32)), this.selection)
        let
            this.selected = (0 % Int32)
            while this.selected < AllBinary.size(this.selection)
            local source = AllBinary.get(this.selection, this.selected)
            if AllBinary.isDestroyed(source)
                @goto jNext138
            end
            if !AllBinary.containsKey(this.state.reflections, source)
                AllBinary.put(this.state.reflections, source, AllBinary.newHashMap())
            end
            local copies = AllBinary.get(this.state.reflections, source)
            local target = AllBinary.p(this, (1 % Int32))
            local x::Int32 = AllBinary.getXP(source)
            local y::Int32 = jAdd(jSub(jSub((2 % Int32) * surface, AllBinary.getYP(source)), source.gdObject.height), (jToInt32(AllBinary.n(this, (3 % Int32))) % Int32))
            if !AllBinary.containsKey(copies, target) || AllBinary.isDestroyed(AllBinary.get(copies, target))
                AllBinary.put(copies, target, AllBinary.create(factory, this.state, x, y, AllBinary.s(this, (7 % Int32))))
            end
            local mirror = AllBinary.get(copies, target)
            if ("yes" == AllBinary.p(this, (8 % Int32))) || ("true" == AllBinary.p(this, (8 % Int32)))
                AllBinary.setDestroyed(mirror, true)
                AllBinary.remove(copies, target)
                @goto jNext138
            end
            AllBinary.setVisible(mirror, AllBinary.isVisible(source) && y >= jAdd(AllBinary.getYP(source), AllBinary.n(this, (9 % Int32))))
            AllBinary.reflect(mirror, source, x, y, (jToInt32(AllBinary.n(this, (4 % Int32))) % Int32))
                @label jNext138
                this.selected += true
            end
        end
        return true
end


function bounce(this::GDInstruction, layer::jOverloadType(:GDGameLayer))
        local obstacles = AllBinary.newArrayList()
        AllBinary.collect(this, AllBinary.p(this, (2 % Int32)), obstacles)
        for obstacle in jIterable(obstacles)
            if obstacle === layer || AllBinary.isDestroyed(obstacle)
                continue
            end
            if obstacle.field != staticGet_EMPTY(GDMarchingField)
                local shift = jArrayLocal(Float64, jNewArray(Float64, (2 % Int32), 0.0))
                if !AllBinary.fieldContact(GDInstruction, obstacle.field, layer, shift)
                    continue
                end
                local horizontal::Bool = shift[(0 % Int32) + 1] != 0.0
                local sign::Int32 = (((horizontal ? shift[(0 % Int32) + 1] : shift[(1 % Int32) + 1])) < 0.0 ? -(1 % Int32) : (1 % Int32))
                if horizontal
                    value = jAs(Int64, AllBinary.getUnscaled(AllBinary.getVelocityXBasicDecimalP(AllBinary.getVelocityProperties(layer))))
                    AllBinary.setint(AllBinary.getVelocityXBasicDecimalP(AllBinary.getVelocityProperties(layer)), sign * jNarrow(Int32, Base.abs(value)))
                else
                    local value::Int64 = AllBinary.getUnscaled(AllBinary.getVelocityYBasicDecimalP(AllBinary.getVelocityProperties(layer)))
                    AllBinary.setint(AllBinary.getVelocityYBasicDecimalP(AllBinary.getVelocityProperties(layer)), sign * jNarrow(Int32, Base.abs(value)))
                end
                AllBinary.reflect(this.state.eventForces, layer, horizontal, sign)
                AllBinary.setPosition(layer, jAdd(AllBinary.getXP(layer), (jToInt32(shift[(0 % Int32) + 1]) % Int32)), jAdd(AllBinary.getYP(layer), (jToInt32(shift[(1 % Int32) + 1]) % Int32)), AllBinary.getZP(layer))
                let jO = layer.gdObject; jO.forceAngle = AllBinary.linearVelocityAngle(layer); end
                AllBinary.updateGDObject(layer, (0 % Int32))
                break
            end
            if obstacle.gdObject.orbitSurface && AllBinary.Angle(layer.gdObject) == (0 % Int32) && AllBinary.speed(this.state.eventForces, layer) > (0 % Int32) && (this.type__pGDInstruction == "Bounce::Bounce::BounceOff")
                local contact = jArrayLocal(Float64, jNewArray(Float64, (3 % Int32), 0.0))
                if !AllBinary.orbitContact(GDInstruction, obstacle.gdObject, layer.gdObject, contact)
                    continue
                end
                AllBinary.reflectNormal(this.state.eventForces, layer, contact[(0 % Int32) + 1], contact[(1 % Int32) + 1])
                AllBinary.setPosition(layer, jAdd(AllBinary.getXP(layer), jNarrow(Int32, jMath_round(contact[(0 % Int32) + 1] * contact[(2 % Int32) + 1]))), jAdd(AllBinary.getYP(layer), jNarrow(Int32, jMath_round(contact[(1 % Int32) + 1] * contact[(2 % Int32) + 1]))), AllBinary.getZP(layer))
                AllBinary.updateGDObject(layer, (0 % Int32))
                break
            end
            local dx::Int32 = jSub(Base.min(AllBinary.getX2(layer), AllBinary.getX2(obstacle)), Base.max(AllBinary.getXP(layer), AllBinary.getXP(obstacle)))
            local dy::Int32 = jSub(Base.min(AllBinary.getY2(layer), AllBinary.getY2(obstacle)), Base.max(AllBinary.getYP(layer), AllBinary.getYP(obstacle)))
            if dx < (0 % Int32) || dy < (0 % Int32)
                continue
            end
            horizontal = jEndsWith(this.type__pGDInstruction, "Horizontally") || (!jEndsWith(this.type__pGDInstruction, "Vertically") && dx < dy)
            local x::Int32 = AllBinary.getXP(layer)
            local y::Int32 = AllBinary.getYP(layer)
            if horizontal
                sign = (jAdd(x, AllBinary.getX2(layer)) < jAdd(AllBinary.getXP(obstacle), AllBinary.getX2(obstacle)) ? -(1 % Int32) : (1 % Int32))
                value = jAs(Int64, AllBinary.getUnscaled(AllBinary.getVelocityXBasicDecimalP(AllBinary.getVelocityProperties(layer))))
                AllBinary.setint(AllBinary.getVelocityXBasicDecimalP(AllBinary.getVelocityProperties(layer)), sign * jNarrow(Int32, Base.abs(value)))
                AllBinary.reflect(this.state.eventForces, layer, true, sign)
                AllBinary.setPosition(layer, x + sign * (dx + (1 % Int32)), y, AllBinary.getZP(layer))
            else
                sign = (jAdd(y, AllBinary.getY2(layer)) < jAdd(AllBinary.getYP(obstacle), AllBinary.getY2(obstacle)) ? -(1 % Int32) : (1 % Int32))
                value = jAs(Int64, AllBinary.getUnscaled(AllBinary.getVelocityYBasicDecimalP(AllBinary.getVelocityProperties(layer))))
                AllBinary.setint(AllBinary.getVelocityYBasicDecimalP(AllBinary.getVelocityProperties(layer)), sign * jNarrow(Int32, Base.abs(value)))
                AllBinary.reflect(this.state.eventForces, layer, false, sign)
                AllBinary.setPosition(layer, x, y + sign * (dy + (1 % Int32)), AllBinary.getZP(layer))
            end
            let jO = layer.gdObject; jO.forceAngle = AllBinary.linearVelocityAngle(layer); end
            AllBinary.updateGDObject(layer, (0 % Int32))
            break
        end
        nothing
end


function speedValue(this::GDInstruction, current, operator)
        current = jAs(Float64, current)
        operator = jAs(Int32, operator)
        local operand::Float64 = AllBinary.n(this, operator + (1 % Int32))
        let selector = AllBinary.p(this, operator)
            if selector == "+"
                return current + operand
            elseif selector == "-"
                return current - operand
            elseif selector == "*"
                return current * operand
            elseif selector == "/"
                return (operand == 0.0 ? current : jDivide(current, operand))
            else
                return operand
            end
        end
end


function spawn(this::GDInstruction, index, picked, target::jOverloadType(:GDExtensionObjectList))
        index = jAs(Int32, index)
        this.spawnTarget_pGDInstruction[(0 % Int32) + 1] = target
        return AllBinary.execute(this, index, picked)
end


function moveStackRange(::Type{GDInstruction}, destination::jOverloadType(:ArrayList), height, source::jOverloadType(:ArrayList), lower, upper)
        initializeJavaClass(GDInstruction)
        height = jAs(Int32, height)
        lower = jAs(Int32, lower)
        upper = jAs(Int32, upper)
        local first::Int32 = Base.max((0 % Int32), lower)
        local last::Int32 = Base.min(upper, AllBinary.size(source) - (1 % Int32))
        if first > last
            return
        end
        local position::Int32 = (height < (0 % Int32) ? Base.max((0 % Int32), AllBinary.size(destination) + height) : Base.min(height, AllBinary.size(destination)))
        local moved = AllBinary.newArrayList(AllBinary.subList(source, first, last + (1 % Int32)))
        AllBinary.clear(AllBinary.subList(source, first, last + (1 % Int32)))
        AllBinary.addAll(destination, Base.min(position, AllBinary.size(destination)), moved)
        nothing
end


function change(this::GDInstruction, layer::jOverloadType(:GDGameLayer))
        if layer.strokeSurface != staticGet_EMPTY(GDStrokeSurface) && jStartsWith(this.type__pGDInstruction, "PrimitiveDrawing::")
            local surface = layer.strokeSurface
            let selector = this.type__pGDInstruction
                if selector == "PrimitiveDrawing::Drawer::ClearShapes"
                    AllBinary.clear(surface)
                    return
                elseif selector == "PrimitiveDrawing::OutlineColor" || selector == "PrimitiveDrawing::FillColor"
                    AllBinary.setColor(surface, AllBinary.rgb(GDRichText, AllBinary.s(this, (1 % Int32))))
                    return
                elseif selector == "PrimitiveDrawing::LineV2"
                    begin
                        local x = AllBinary.n(this, (3 % Int32))
                        local y = AllBinary.n(this, (4 % Int32))
                        local start::Bool = AllBinary.width(surface) == (0 % Int32) && AllBinary.pressNumber(this.state) > (0 % Int32)
                        local priorX::Float64 = (start ? x : AllBinary.n(this, (1 % Int32)))
                        local priorY::Float64 = (start ? y : AllBinary.n(this, (2 % Int32)))
                        AllBinary.stroke(surface, jSub(priorX, AllBinary.getXP(layer)), jSub(priorY, AllBinary.getYP(layer)), jSub(x, AllBinary.getXP(layer)), jSub(y, AllBinary.getYP(layer)), AllBinary.n(this, (5 % Int32)))
                        return
                    end
                elseif selector == "PrimitiveDrawing::Circle"
                    local centerX::Float64 = jSub(AllBinary.n(this, (1 % Int32)), AllBinary.getXP(layer))
                    local centerY::Float64 = jSub(AllBinary.n(this, (2 % Int32)), AllBinary.getYP(layer))
                    AllBinary.stroke(surface, centerX, centerY, centerX, centerY, 2.0 * AllBinary.n(this, (3 % Int32)))
                    return
                else
                    nothing
                end
            end
        end
        if this.fieldCellWidth_pGDInstruction > (0 % Int32) && layer.field == staticGet_EMPTY(GDMarchingField)
            AllBinary.initField(layer, AllBinary.SceneWindowWidth(this.util), AllBinary.SceneWindowHeight(this.util), this.fieldCellWidth_pGDInstruction, this.fieldCellHeight_pGDInstruction)
            AllBinary.setInterpolated(layer.field, true)
            AllBinary.setFill(layer.field, (255 % Int32), (255 % Int32), (255 % Int32), (255 % Int32))
        end
        if jStartsWith(this.type__pGDInstruction, "Flash::Flash")
            local kind = jSubstring(this.type__pGDInstruction, (7 % Int32), jLastIndexOf(this.type__pGDInstruction, "::"))
            local flash = AllBinary.flash(this.state, layer, AllBinary.p(this, (1 % Int32)), kind, 0.1)
            if jEndsWith(this.type__pGDInstruction, "::Stop")
                AllBinary.stop(flash, layer, this.state)
            elseif jEndsWith(this.type__pGDInstruction, "::SetHalfPeriodTime")
                AllBinary.period(flash, AllBinary.adjusted(this, AllBinary.period(flash), (2 % Int32)))
            elseif jEndsWith(this.type__pGDInstruction, "::Flash")
                local opacity = (kind == "FlashOpacity")
                AllBinary.start(flash, layer, this.state, AllBinary.n(this, (opacity ? (3 % Int32) : (2 % Int32))), ((kind == "FlashColor") ? AllBinary.createTint(this.util, AllBinary.tintColor(GDInstruction, AllBinary.s(this, (3 % Int32)))) : layer.gdObject.basicColor), (opacity ? AllBinary.n(this, (4 % Int32)) : 0.0), ((kind == "FlashEffect") ? AllBinary.s(this, (3 % Int32)) : ""))
            end
            return
        end
        let selector = this.type__pGDInstruction
            if selector == "PlayingCard::PlayingCard::SetCardId"
                AllBinary.setCardId(this, layer, AllBinary.p(this, (1 % Int32)), AllBinary.n(this, (2 % Int32)))
                nothing
            elseif selector == "GamepadTester::GamepadTester::SetPlayerId"
                local priorId::Int32 = (jArrayLength(layer.gamepadTester) == (0 % Int32) ? (1 % Int32) : layer.gamepadTester[(0 % Int32) + 1].player)
                local playerId::Int32 = (jToInt32(AllBinary.adjusted(this, priorId, (1 % Int32))) % Int32)
                layer.gamepadTester = Any[AllBinary.newGDGamepadTester(this.state, playerId, this.testerControls_pGDInstruction, this.testerWidth_pGDInstruction, this.testerHeight_pGDInstruction, this.testerSceneWidth_pGDInstruction, this.testerSceneHeight_pGDInstruction)]
                AllBinary.setTextGeometry(layer, this.testerWidth_pGDInstruction, this.testerHeight_pGDInstruction)
                nothing
            elseif selector == "Player::PlayerBehavior::PutBomb"
                AllBinary.putBomb(this, layer)
                nothing
            elseif selector == "Player::PlayerBehavior::AllowToWalkOnBomb"
                AllBinary.bombContact(this, layer, true)
                nothing
            elseif selector == "Player::PlayerBehavior::SeparateFromBomb"
                AllBinary.bombContact(this, layer, false)
                nothing
            elseif selector == "ObjectStack::ObjectStack::MoveInto"
                begin
                    local sources = AllBinary.newArrayList()
                    AllBinary.collect(this, AllBinary.p(this, (3 % Int32)), sources)
                    local height::Int32 = (jToInt32(AllBinary.n(this, (2 % Int32))) % Int32)
                    local lower::Int32 = (jToInt32(AllBinary.n(this, (5 % Int32))) % Int32)
                    local upper::Int32 = (jToInt32(AllBinary.n(this, (6 % Int32))) % Int32)
                    for source in jIterable(sources)
                        AllBinary.moveStackRange(GDInstruction, AllBinary.stack(this.state, layer), height, AllBinary.stack(this.state, source), lower, upper)
                    end
                    nothing
                end
            elseif selector == "ObjectStack::ObjectStack::AddOnTop"
                local additions = AllBinary.newArrayList()
                AllBinary.collect(this, AllBinary.p(this, (2 % Int32)), additions)
                if this.newestStackMember_pGDInstruction && AllBinary.size(additions) > (1 % Int32)
                    AllBinary.clear(AllBinary.subList(additions, (0 % Int32), AllBinary.size(additions) - (1 % Int32)))
                end
                local stack = AllBinary.stack(this.state, layer)
                for addition in jIterable(additions)
                    if !AllBinary.contains(stack, addition)
                        AllBinary.add(stack, addition)
                    end
                end
                nothing
            elseif selector == "ObjectStack::ObjectStack::Remove"
                local removals = AllBinary.newArrayList()
                AllBinary.collect(this, AllBinary.p(this, (2 % Int32)), removals)
                AllBinary.removeAll(AllBinary.stack(this.state, layer), removals)
                nothing
            elseif selector == "ObjectStack::ObjectStack::Clear"
                AllBinary.clear(AllBinary.stack(this.state, layer))
                nothing
            elseif selector == "ObjectStack::ObjectStack::Shuffle"
                begin
                    local cards = AllBinary.stack(this.state, layer)
                    let
                        local i::Int32 = AllBinary.size(cards) - (1 % Int32)
                        while i > (0 % Int32)
                        local otherIndex::Int32 = (jToInt32((jMath_random() * Float64((i + (1 % Int32))))) % Int32)
                        local card = AllBinary.get(cards, i)
                        AllBinary.set(cards, i, AllBinary.get(cards, otherIndex))
                        AllBinary.set(cards, otherIndex, card)
                            i -= Int32(1)
                        end
                    end
                    nothing
                end
            elseif selector == "ThreeDFlip::ThreeDFlip::Flip"
                layer.gdObject.scaleX = jNeg(layer.gdObject.scaleX)
                nothing
            elseif selector == "ThreeDFlip::ThreeDFlip::FlipToSecond"
                AllBinary.flip(this.state, layer, ("yes" == AllBinary.p(this, (2 % Int32))) || ("true" == AllBinary.p(this, (2 % Int32))))
                nothing
            elseif selector == "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity"
                local owner = AllBinary.spawner(this.state, layer)
                owner.capacity = (jToInt32(AllBinary.adjusted(this, owner.capacity, (2 % Int32))) % Int32)
                nothing
            elseif selector == "ObjectSpawner::ObjectSpawner::SetSpawnPeriod"
                let jO = AllBinary.spawner(this.state, layer); jO.period = Base.max((0 % Int32), AllBinary.n(this, (2 % Int32))); end
                nothing
            elseif selector == "ObjectSpawner::ObjectSpawner::SpawnObject"
                AllBinary.spawn(AllBinary.spawner(this.state, layer), this.state, layer, this.spawnTarget_pGDInstruction[(0 % Int32) + 1])
                nothing
            elseif selector == "FlipX"
                local legacyFlip::Bool = ("yes" == AllBinary.p(this, (1 % Int32))) || ("oui" == AllBinary.p(this, (1 % Int32))) || (AllBinary.p(this, (1 % Int32)) == "true")
                layer.gdObject.scaleX = jMul(Base.abs(layer.gdObject.scaleX), ((legacyFlip ? -(1 % Int32) : (1 % Int32))))
                nothing
            elseif selector == "FlippableCapability::FlippableBehavior::FlipX" || selector == "FlippableCapability::FlippableBehavior::FlipY"
                local flip::Bool = ("yes" == AllBinary.p(this, (2 % Int32))) || ("oui" == AllBinary.p(this, (2 % Int32))) || (AllBinary.p(this, (2 % Int32)) == "true")
                if jEndsWith(this.type__pGDInstruction, "FlipY")
                    layer.gdObject.scaleY = jMul(Base.abs(layer.gdObject.scaleY), ((flip ? -(1 % Int32) : (1 % Int32))))
                else
                    layer.gdObject.scaleX = jMul(Base.abs(layer.gdObject.scaleX), ((flip ? -(1 % Int32) : (1 % Int32))))
                end
                nothing
            elseif selector == "MarchingSquares::MarchingSquaresBehavior::ClearField"
                AllBinary.clear(layer.field)
                nothing
            elseif selector == "MarchingSquares::MarchingSquaresBehavior::SetCellWidth"
                AllBinary.setCellSize(layer.field, AllBinary.n(this, (2 % Int32)), AllBinary.cellHeight(layer.field))
                nothing
            elseif selector == "MarchingSquares::MarchingSquaresBehavior::SetCellHeight"
                AllBinary.setCellSize(layer.field, AllBinary.cellWidth(layer.field), AllBinary.n(this, (2 % Int32)))
                nothing
            elseif selector == "MarchingSquares::MarchingSquaresBehavior::SetFillOutside"
                AllBinary.setFillOutside(layer.field, AllBinary.copySetting(this, (2 % Int32)))
                nothing
            elseif selector == "MarchingSquares::MarchingSquaresBehavior::SetThreshold"
                AllBinary.setThreshold(layer.field, AllBinary.n(this, (2 % Int32)))
                nothing
            elseif selector == "MarchingSquares::MarchingSquaresBehavior::MergeField"
                begin
                    local fields = AllBinary.newArrayList()
                    AllBinary.collect(this, AllBinary.p(this, (2 % Int32)), fields)
                    local operation = AllBinary.s(this, (4 % Int32))
                    for field in jIterable(fields)
                        if !AllBinary.isDestroyed(field)
                            AllBinary.merge(layer.field, field.field, operation)
                        end
                    end
                    nothing
                end
            elseif selector == "MarchingSquares::MarchingSquaresBehavior::TransformField"
                AllBinary.transform(layer.field, AllBinary.n(this, (2 % Int32)), AllBinary.n(this, (3 % Int32)))
                nothing
            elseif selector == "MarchingSquares::MarchingSquaresBehavior::FloodFrom" || selector == "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom"
                AllBinary.flood(layer.field, AllBinary.n(this, (2 % Int32)), AllBinary.n(this, (3 % Int32)), AllBinary.n(this, (4 % Int32)), AllBinary.n(this, (5 % Int32)), (Base.isempty(AllBinary.p(this, (6 % Int32))) ? 0.0 : AllBinary.n(this, (6 % Int32))), jEndsWith(this.type__pGDInstruction, "::UpsidedownFloodFrom"))
                nothing
            elseif selector == "Territory::Territory::Initialize"
                AllBinary.initializeTerritory(layer.field, (19 % Int32))
                nothing
            elseif selector == "PathPainter::PathPainter::DrawPathOnField"
                begin
                    if !AllBinary.containsKey(this.state.fieldPaths, layer)
                        @goto jEnd142
                    end
                    fields = AllBinary.newArrayList()
                    AllBinary.collect(this, AllBinary.p(this, (2 % Int32)), fields)
                    for field in jIterable(fields)
                        if !AllBinary.isDestroyed(field)
                            AllBinary.deposit(AllBinary.get(this.state.fieldPaths, layer), field.field)
                        end
                    end
                    nothing
                end
            elseif selector == "PathPainter::PathPainter::Abort" || selector == "PathPainter::PathPainter::Reset"
                begin
                    if !AllBinary.containsKey(this.state.fieldPaths, layer)
                        @goto jEnd142
                    end
                    local path = AllBinary.get(this.state.fieldPaths, layer)
                    local cursorX::Float64 = AllBinary.number(this, "CursorX()")
                    local cursorY::Float64 = AllBinary.number(this, "CursorY()")
                    AllBinary.reset(path, jEndsWith(this.type__pGDInstruction, "::Reset") && AllBinary.pointerDown(this.state, "Left"), cursorX, cursorY)
                    AllBinary.display(path, layer, cursorX, cursorY)
                    nothing
                end
            elseif selector == "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked"
                AllBinary.setSwitch(this.state, layer, !AllBinary.checked(this.state, layer))
                nothing
            elseif selector == "MarchingSquares::MarchingSquaresBehavior::ClampField"
                AllBinary.clamp(layer.field, AllBinary.n(this, (2 % Int32)), AllBinary.n(this, (3 % Int32)))
                nothing
            elseif selector == "MarchingSquares::MarchingSquaresBehavior::SetGridValue"
                AllBinary.setGridValue(layer.field, (jToInt32(AllBinary.n(this, (2 % Int32))) % Int32), (jToInt32(AllBinary.n(this, (3 % Int32))) % Int32), AllBinary.n(this, (4 % Int32)))
                nothing
            elseif selector == "MarchingSquares::MarchingSquaresBehavior::AddHill"
                AllBinary.hill(layer.field, AllBinary.n(this, (2 % Int32)), AllBinary.n(this, (3 % Int32)), AllBinary.n(this, (4 % Int32)), AllBinary.n(this, (5 % Int32)), AllBinary.n(this, (6 % Int32)), AllBinary.n(this, (7 % Int32)), AllBinary.s(this, (8 % Int32)))
                nothing
            elseif selector == "MarchingSquares::MarchingSquaresBehavior::AddLine"
                AllBinary.stroke(layer.field, AllBinary.n(this, (2 % Int32)), AllBinary.n(this, (3 % Int32)), AllBinary.n(this, (4 % Int32)), AllBinary.n(this, (5 % Int32)), AllBinary.n(this, (6 % Int32)), AllBinary.n(this, (7 % Int32)), false)
                nothing
            elseif selector == "MarchingSquares::MarchingSquaresBehavior::AddDisk" || selector == "MarchingSquares::MarchingSquaresBehavior::MaskDisk"
                local diskX::Float64 = AllBinary.n(this, (2 % Int32))
                local diskY::Float64 = AllBinary.n(this, (3 % Int32))
                AllBinary.stroke(layer.field, diskX, diskY, diskX, diskY, AllBinary.n(this, (4 % Int32)), AllBinary.n(this, (5 % Int32)), jEndsWith(this.type__pGDInstruction, "MaskDisk"), jEndsWith(this.type__pGDInstruction, "AddDisk") && ("Addition" == AllBinary.s(this, (6 % Int32))))
                nothing
            elseif selector == "MarchingSquares::MarchingSquaresBehavior::DrawField"
                AllBinary.draw(layer.field)
                nothing
            elseif selector == "MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes"
                AllBinary.updateHitboxes(layer.field)
                nothing
            elseif selector == "SnapToGrid::SnapObjectToVirtualGrid"
                begin
                    local cellWidth::Float64 = AllBinary.n(this, (2 % Int32))
                    local cellHeight::Float64 = AllBinary.n(this, (3 % Int32))
                    if cellWidth <= 0.0 || cellHeight <= 0.0
                        @goto jEnd142
                    end
                    local offsetX::Float64 = AllBinary.n(this, (4 % Int32))
                    local offsetY::Float64 = AllBinary.n(this, (5 % Int32))
                    x = jNarrow(Int32, jMath_round(cellWidth * jMath_floor(jAdd(jDivide((jSub(AllBinary.X(layer.gdObject), offsetX)), cellWidth), 0.5)) + offsetX))
                    y = jNarrow(Int32, jMath_round(cellHeight * jMath_floor(jAdd(jDivide((jSub(AllBinary.Y(layer.gdObject), offsetY)), cellHeight), 0.5)) + offsetY))
                    AllBinary.setPosition(layer, x, y, AllBinary.getZP(layer))
                    AllBinary.updateGDObject(layer, (0 % Int32))
                    nothing
                end
            elseif selector == "PrimitiveDrawing::OutlineOpacity"
                if Base.isa(layer.primitiveDrawing, GDPrimitiveDrawing)
                    local outline = (layer.primitiveDrawing)
                    outline.outlineOpacity = Base.max((0 % Int32), Base.min((255 % Int32), (jToInt32(AllBinary.adjusted(this, outline.outlineOpacity, (1 % Int32))) % Int32)))
                end
                nothing
            elseif selector == "PrimitiveDrawing::OutlineSize"
                if this.drawingStyle_pGDInstruction && Base.isa(layer.primitiveDrawing, GDPrimitiveDrawing)
                    local outlines = (layer.primitiveDrawing)
                    outlines.outlineSize = Base.max((0 % Int32), (jToInt32(AllBinary.adjusted(this, outlines.outlineSize, (1 % Int32))) % Int32))
                    @goto jEnd142
                end
                let jO = AllBinary.control(layer); jO.thickness = Base.max((0 % Int32), jNarrow(Int32, jMath_round(AllBinary.adjusted(this, AllBinary.control(layer).thickness, (1 % Int32))))); end
                nothing
            elseif selector == "PrimitiveDrawing::Rectangle"
                if this.drawingStyle_pGDInstruction && Base.isa(layer.primitiveDrawing, GDPrimitiveDrawing)
                    local rectangles = (layer.primitiveDrawing)
                    local ox::Int32 = (rectangles.absolute ? AllBinary.getXP(layer) : (0 % Int32))
                    local oy::Int32 = (rectangles.absolute ? AllBinary.getYP(layer) : (0 % Int32))
                    AllBinary.rectangle(rectangles, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32) - ox, (jToInt32(AllBinary.n(this, (2 % Int32))) % Int32) - oy, (jToInt32(AllBinary.n(this, (3 % Int32))) % Int32) - ox, (jToInt32(AllBinary.n(this, (4 % Int32))) % Int32) - oy)
                    @goto jEnd142
                end
                AllBinary.addViewControl(this.state, layer)
                local absolute::Bool = Base.isa(layer.primitiveDrawing, GDPrimitiveDrawing) && ((layer.primitiveDrawing)).absolute
                local shiftX::Int32 = (absolute ? AllBinary.getXP(layer) : (0 % Int32))
                local shiftY::Int32 = (absolute ? AllBinary.getYP(layer) : (0 % Int32))
                AllBinary.rectangle(AllBinary.control(layer), (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32) - shiftX, (jToInt32(AllBinary.n(this, (2 % Int32))) % Int32) - shiftY, (jToInt32(AllBinary.n(this, (3 % Int32))) % Int32) - shiftX, (jToInt32(AllBinary.n(this, (4 % Int32))) % Int32) - shiftY, AllBinary.control(layer).outline)
                nothing
            elseif selector == "PrimitiveDrawing::FillOpacity"
                if layer.field != staticGet_EMPTY(GDMarchingField)
                    AllBinary.setFillOpacity(layer.field, (jToInt32(AllBinary.adjusted(this, AllBinary.fillOpacity(layer.field), (1 % Int32))) % Int32))
                end
                if Base.isa(layer.primitiveDrawing, GDPrimitiveDrawing)
                    local painter = (layer.primitiveDrawing)
                    painter.fillOpacity = Base.max((0 % Int32), Base.min((255 % Int32), (jToInt32(AllBinary.adjusted(this, painter.fillOpacity, (1 % Int32))) % Int32)))
                end
                nothing
            elseif selector == "PrimitiveDrawing::OutlineColor" || selector == "PrimitiveDrawing::FillColor" || selector == "PrimitiveDrawing::LineV2" || selector == "PrimitiveDrawing::Line" || selector == "PrimitiveDrawing::Circle"
                if layer.field != staticGet_EMPTY(GDMarchingField) && (this.type__pGDInstruction == "PrimitiveDrawing::FillColor")
                    AllBinary.setFillColor(layer.field, AllBinary.rgb(GDRichText, AllBinary.s(this, (1 % Int32))))
                    @goto jEnd142
                end
                if Base.isa(layer.primitiveDrawing, GDPrimitiveDrawing)
                    local drawing = (layer.primitiveDrawing)
                    if jEndsWith(this.type__pGDInstruction, "Color")
                        local rgb = AllBinary.s(this, (1 % Int32))
                        AllBinary.color(drawing, jEndsWith(this.type__pGDInstruction, "FillColor"), ((";;" == rgb) ? (0 % Int32) : AllBinary.rgb(GDRichText, rgb)))
                    else
                        local originX::Int32 = (drawing.absolute ? AllBinary.getXP(layer) : (0 % Int32))
                        local originY::Int32 = (drawing.absolute ? AllBinary.getYP(layer) : (0 % Int32))
                        local circle::Bool = jEndsWith(this.type__pGDInstruction, "Circle")
                        AllBinary.draw(drawing, circle, jNarrow(Int32, jMath_round(AllBinary.n(this, (1 % Int32)))) - originX, jNarrow(Int32, jMath_round(AllBinary.n(this, (2 % Int32)))) - originY, (circle ? (0 % Int32) : jNarrow(Int32, jMath_round(AllBinary.n(this, (3 % Int32)))) - originX), (circle ? (0 % Int32) : jNarrow(Int32, jMath_round(AllBinary.n(this, (4 % Int32)))) - originY), jNarrow(Int32, jMath_round(AllBinary.n(this, (circle ? (3 % Int32) : (5 % Int32))))))
                    end
                end
                nothing
            elseif selector == "Physics2::AddDistanceJoint" || selector == "Physics2::AddRevoluteJointBetweenTwoBodies" || selector == "Physics2::AddPrismaticJoint" || selector == "Physics2::AddPulleyJoint" || selector == "Physics2::AddGearJoint" || selector == "Physics2::AddWheelJoint" || selector == "Physics2::AddWeldJoint" || selector == "Physics2::AddRopeJoint" || selector == "Physics2::AddFrictionJoint" || selector == "Physics2::AddMotorJoint"
                local jointId::Int32 = Int32(0)
                if ("Physics2::AddGearJoint" == this.type__pGDInstruction)
                    jointId = AllBinary.gear(AllBinary.physics(this.state), this)
                else
                    local partners = AllBinary.newArrayList()
                    AllBinary.collect(this, AllBinary.p(this, (("Physics2::AddMotorJoint" == this.type__pGDInstruction) ? (2 % Int32) : (4 % Int32))), partners)
                    if AllBinary.isEmpty(partners)
                        @goto jEnd142
                    end
                    jointId = AllBinary.connect(AllBinary.physics(this.state), this.type__pGDInstruction, layer, AllBinary.sourceLayer(this, partners), this)
                end
                local output = AllBinary.p(this, jArrayLength(this.parameters_pGDInstruction) - (1 % Int32))
                if jointId > (0 % Int32) && !Base.isempty(output)
                    AllBinary.set(this.variables, this.scene, output, jointId)
                end
                nothing
            elseif selector == "Physics2::AddMouseJoint"
                local handle::Int32 = AllBinary.mouse(AllBinary.physics(this.state), layer, AllBinary.n(this, (2 % Int32)), AllBinary.n(this, (3 % Int32)), (Base.isempty(AllBinary.p(this, (4 % Int32))) ? 500.0 : AllBinary.n(this, (4 % Int32))), (Base.isempty(AllBinary.p(this, (5 % Int32))) ? 10.0 : AllBinary.n(this, (5 % Int32))), (Base.isempty(AllBinary.p(this, (6 % Int32))) ? 1.0 : AllBinary.n(this, (6 % Int32))))
                if !Base.isempty(AllBinary.p(this, (7 % Int32)))
                    AllBinary.set(this.variables, this.scene, AllBinary.p(this, (7 % Int32)), handle)
                end
                nothing
            elseif selector == "Physics2::AddRevoluteJoint"
                if !AllBinary.ready(AllBinary.physics(this.state))
                    AllBinary.afterSeconds(this.state, (0 % Int32), (let jObject = JAnonymous_org_allbinary_game_canvas_GDInstruction_1()
    jObject.jmethod1 = function (jAnonThis)
                            try
                                AllBinary.execute(jEnclosing(this, GDInstruction))
                            catch jError
                                local error = jCaught(jError)
                                throw(jNewException("IllegalStateException", error))
                            end
        nothing
    end
    jAnonymousInit(jObject, :Runnable)
    jObject
end))
                    @goto jEnd142
                end
                local joint::Int32 = AllBinary.pivot(AllBinary.physics(this.state), layer, AllBinary.n(this, (2 % Int32)), AllBinary.n(this, (3 % Int32)), ("yes" == AllBinary.p(this, (4 % Int32))), AllBinary.n(this, (5 % Int32)), AllBinary.n(this, (6 % Int32)), AllBinary.n(this, (7 % Int32)), ("yes" == AllBinary.p(this, (8 % Int32))), AllBinary.n(this, (9 % Int32)), AllBinary.n(this, (10 % Int32)))
                if !Base.isempty(AllBinary.p(this, (11 % Int32)))
                    AllBinary.set(this.variables, this.scene, AllBinary.p(this, (11 % Int32)), joint)
                end
                nothing
            elseif selector == "Physics2::SetFixedRotation"
                AllBinary.fixedRotation(AllBinary.physics(this.state), layer, ("yes" == AllBinary.p(this, (2 % Int32))) || (AllBinary.p(this, (2 % Int32)) == "true"))
                nothing
            elseif selector == "Physics2::SetDynamic"
                AllBinary.dynamic(AllBinary.physics(this.state), layer)
                nothing
            elseif selector == "Physics2::SetStatic"
                AllBinary.stationaryMode(AllBinary.physics(this.state), layer)
                nothing
            elseif selector == "Physics2::LinearVelocityX" || selector == "Physics2::LinearVelocityY"
                local physics = AllBinary.physics(this.state)
                local velocityX::Bool = jEndsWith(this.type__pGDInstruction, "X")
                local v::Float64 = AllBinary.speedValue(this, AllBinary.velocity(physics, layer, velocityX), (2 % Int32))
                AllBinary.velocity(physics, layer, (velocityX ? v : AllBinary.velocity(physics, layer, true)), (velocityX ? AllBinary.velocity(physics, layer, false) : v))
                nothing
            elseif selector == "Physics2::LinearVelocityAngle"
                local radians::Float64 = jMath_toRadians(AllBinary.n(this, (2 % Int32)))
                local velocity::Float64 = AllBinary.n(this, (3 % Int32))
                AllBinary.velocity(AllBinary.physics(this.state), layer, velocity * jMath_cos(radians), velocity * jMath_sin(radians))
                nothing
            elseif selector == "Physics2::LinearDamping"
                AllBinary.damping(AllBinary.physics(this.state), layer, AllBinary.speedValue(this, AllBinary.damping(AllBinary.physics(this.state), layer), (2 % Int32)))
                nothing
            elseif selector == "Physics2::ApplyForce"
                AllBinary.forceAt(AllBinary.physics(this.state), layer, AllBinary.n(this, (2 % Int32)), AllBinary.n(this, (3 % Int32)), AllBinary.n(this, (4 % Int32)), AllBinary.n(this, (5 % Int32)))
                nothing
            elseif selector == "Physics2::ApplyPolarImpulse" || selector == "Physics2::ApplyPolarForce"
                local forceAngleRadians::Float64 = jMath_toRadians(AllBinary.n(this, (2 % Int32)))
                local magnitude::Float64 = AllBinary.n(this, (3 % Int32))
                if (this.type__pGDInstruction == "Physics2::ApplyPolarImpulse")
                    AllBinary.impulseAt(AllBinary.physics(this.state), layer, jMath_cos(forceAngleRadians) * magnitude, jMath_sin(forceAngleRadians) * magnitude, AllBinary.n(this, (4 % Int32)), AllBinary.n(this, (5 % Int32)))
                else
                    AllBinary.forceAt(AllBinary.physics(this.state), layer, jMath_cos(forceAngleRadians) * magnitude, jMath_sin(forceAngleRadians) * magnitude, AllBinary.n(this, (4 % Int32)), AllBinary.n(this, (5 % Int32)))
                end
                nothing
            elseif selector == "Physics2::ApplyTorque"
                AllBinary.torque(AllBinary.physics(this.state), layer, AllBinary.n(this, (2 % Int32)))
                nothing
            elseif selector == "Physics2::ApplyImpulse"
                AllBinary.impulseAt(AllBinary.physics(this.state), layer, AllBinary.n(this, (2 % Int32)), AllBinary.n(this, (3 % Int32)), AllBinary.n(this, (4 % Int32)), AllBinary.n(this, (5 % Int32)))
                nothing
            elseif selector == "Physics2::ApplyImpulseTowardPosition"
                AllBinary.impulseToward(AllBinary.physics(this.state), layer, AllBinary.n(this, (2 % Int32)), AllBinary.n(this, (3 % Int32)), AllBinary.n(this, (4 % Int32)), AllBinary.n(this, (5 % Int32)), AllBinary.n(this, (6 % Int32)))
                nothing
            elseif selector == "Physics2::ApplyForceTowardPosition"
                AllBinary.force(AllBinary.physics(this.state), layer, AllBinary.n(this, (2 % Int32)), AllBinary.n(this, (3 % Int32)), AllBinary.n(this, (4 % Int32)), AllBinary.n(this, (5 % Int32)), AllBinary.n(this, (6 % Int32)))
                nothing
            elseif selector == "ActivateBehavior"
                local enabled::Bool = ("yes" == AllBinary.p(this, (2 % Int32))) || ("oui" == AllBinary.p(this, (2 % Int32))) || (AllBinary.p(this, (2 % Int32)) == "true")
                if ("PlatformerObject" == AllBinary.p(this, (1 % Int32)))
                    AllBinary.active(this.state.platforms, layer, enabled)
                else
                    AllBinary.enableBehavior(this.state, layer, AllBinary.p(this, (1 % Int32)), enabled)
                end
                nothing
            elseif selector == "PanelSpriteButton::PanelSpriteButton::Activate"
                AllBinary.enableBehavior(this.state, layer, "ButtonFSM", ("yes" == AllBinary.p(this, (1 % Int32))) || ("oui" == AllBinary.p(this, (1 % Int32))) || (AllBinary.p(this, (1 % Int32)) == "true"))
                nothing
            elseif selector == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl"
                AllBinary.enableBehavior(this.state, layer, "Joystick", ("yes" == AllBinary.p(this, (1 % Int32))) || (AllBinary.p(this, (1 % Int32)) == "true"))
                nothing
            elseif selector == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress"
                if Base.isa(layer.gdObject, SoftJoystickInterface) && AllBinary.startedTouches(this.state) > (0 % Int32)
                    local id::Int32 = AllBinary.startedId(this.state, (0 % Int32))
                    AllBinary.setId(((layer.gdObject)), id)
                    AllBinary.setPosition(layer, jSub(AllBinary.touchCoordinate(this.state, id, true), jDivide(layer.gdObject.width, (2 % Int32))), jSub(AllBinary.touchCoordinate(this.state, id, false), jDivide(layer.gdObject.height, (2 % Int32))), AllBinary.getZP(layer))
                    AllBinary.updateGDObject(layer, (0 % Int32))
                    AllBinary.enableBehavior(this.state, layer, "Joystick", true)
                end
                nothing
            elseif selector == "TileMap::SetAnimationSpeedScale"
                let jO = layer.tiledScene; jO.speed = AllBinary.adjusted(this, layer.tiledScene.speed, (1 % Int32)); end
                nothing
            elseif selector == "TileMap::SetDisplayMode"
                let jO = layer.tiledScene; jO.mode = AllBinary.s(this, (1 % Int32)); end
                nothing
            elseif selector == "TileMap::SetLayerIndex"
                let jO = layer.tiledScene; jO.index = (jToInt32(AllBinary.adjusted(this, layer.tiledScene.index, (1 % Int32))) % Int32); end
                nothing
            elseif selector == "TileMap::SetTilemapJsonFile"
                let jO = layer.tiledScene; jO.file = AllBinary.p(this, (1 % Int32)); end
                nothing
            elseif selector == "TopDownMovementBehavior::IgnoreDefaultControls"
                AllBinary.ignoreDefaultControls(this.state.topDown, layer, ("yes" == AllBinary.p(this, (2 % Int32))) || jEqualsIgnoreCase("true", AllBinary.p(this, (2 % Int32))))
                nothing
            elseif selector == "TopDownMovementBehavior::MaxSpeed" || selector == "TopDownMovementBehavior::Deceleration"
                local speedSetting::Bool = jEndsWith(this.type__pGDInstruction, "::MaxSpeed")
                local motionSetting::Float64 = AllBinary.setting(this.state.topDown, layer, speedSetting, this.initialMotionSetting_pGDInstruction)
                AllBinary.configure(this.state.topDown, layer, speedSetting, AllBinary.adjusted(this, motionSetting, (2 % Int32)))
                nothing
            elseif selector == "TopDownMovementBehavior::SimulateLeftKey"
                AllBinary.control(this.state.topDown, layer, "Left")
                nothing
            elseif selector == "TopDownMovementBehavior::SimulateRightKey"
                AllBinary.control(this.state.topDown, layer, "Right")
                nothing
            elseif selector == "TopDownMovementBehavior::SimulateUpKey"
                AllBinary.control(this.state.topDown, layer, "Up")
                nothing
            elseif selector == "TopDownMovementBehavior::SimulateDownKey"
                AllBinary.control(this.state.topDown, layer, "Down")
                nothing
            elseif selector == "TopDownMovementBehavior::SimulateControl"
                AllBinary.control(this.state.topDown, layer, AllBinary.s(this, (2 % Int32)))
                nothing
            elseif selector == "AdvancedJump::HorizontalDash::SimulateDashKey"
                if AllBinary.enabled(this.state, layer, AllBinary.p(this, (1 % Int32)))
                    AllBinary.dash(this.state.platforms, layer)
                end
                nothing
            elseif selector == "AdvancedJump::DiveDash::SimulateDiveKey"
                if AllBinary.enabled(this.state, layer, AllBinary.p(this, (1 % Int32)))
                    AllBinary.dive(this.state.platforms, layer)
                end
                nothing
            elseif selector == "HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey"
                AllBinary.control(this.state.hedgehog, layer, "Left")
                nothing
            elseif selector == "HedgehogPlatformer::HedgehogCharacter::SimulateRightKey"
                AllBinary.control(this.state.hedgehog, layer, "Right")
                nothing
            elseif selector == "HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey" || selector == "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey"
                AllBinary.control(this.state.hedgehog, layer, "Jump")
                nothing
            elseif selector == "PlatformBehavior::SimulateLeftKey"
                AllBinary.control(this.state.platforms, layer, "Left")
                nothing
            elseif selector == "PlatformBehavior::SimulateRightKey"
                AllBinary.control(this.state.platforms, layer, "Right")
                nothing
            elseif selector == "PlatformBehavior::SimulateUpKey"
                AllBinary.control(this.state.platforms, layer, "Up")
                nothing
            elseif selector == "PlatformBehavior::SimulateDownKey"
                AllBinary.control(this.state.platforms, layer, "Down")
                nothing
            elseif selector == "PlatformBehavior::SimulateLadderKey"
                AllBinary.control(this.state.platforms, layer, "Ladder")
                nothing
            elseif selector == "PlatformBehavior::SimulateJumpKey"
                AllBinary.control(this.state.platforms, layer, "Jump")
                nothing
            elseif selector == "Tween::StopTween"
                AllBinary.stop(this.state.tweens, layer, AllBinary.s(this, (2 % Int32)), ("yes" == AllBinary.p(this, (3 % Int32))) || (AllBinary.p(this, (3 % Int32)) == "true"))
                nothing
            elseif selector == "Tween::TweenBehavior::AddObjectVariableTween3"
                AllBinary.startVariable(this.state.tweens, layer, AllBinary.s(this, (2 % Int32)), AllBinary.structurePath(this, AllBinary.p(this, (3 % Int32))), this.variables, AllBinary.n(this, (4 % Int32)), AllBinary.s(this, (5 % Int32)), AllBinary.sceneTime(this.state), jToInt64((1000.0 * AllBinary.n(this, (6 % Int32)))), ("yes" == AllBinary.p(this, (7 % Int32))) || (AllBinary.p(this, (7 % Int32)) == "true"))
                nothing
            elseif selector == "Tween::TweenBehavior::AddObjectOpacityTween3"
                AllBinary.startOpacity(this.state.tweens, layer, AllBinary.s(this, (3 % Int32)), AllBinary.n(this, (4 % Int32)), AllBinary.s(this, (5 % Int32)), AllBinary.sceneTime(this.state), jToInt64((1000.0 * AllBinary.n(this, (6 % Int32)))), ("yes" == AllBinary.p(this, (7 % Int32))) || (AllBinary.p(this, (7 % Int32)) == "true"))
                nothing
            elseif selector == "Tween::TweenBehavior::AddObjectOpacityTween2" || selector == "Tween::AddObjectOpacityTween"
                AllBinary.startOpacity(this.state.tweens, layer, AllBinary.s(this, (2 % Int32)), AllBinary.n(this, (3 % Int32)), AllBinary.s(this, (4 % Int32)), AllBinary.sceneTime(this.state), jToInt64((AllBinary.n(this, (5 % Int32)) * Float64(((jEndsWith(this.type__pGDInstruction, "Tween2") ? (1000 % Int32) : (1 % Int32)))))), ("yes" == AllBinary.p(this, (6 % Int32))) || ("oui" == AllBinary.p(this, (6 % Int32))) || (AllBinary.p(this, (6 % Int32)) == "true"))
                nothing
            elseif selector == "Tween::TweenBehavior::AddObjectScaleTween2" || selector == "Tween::AddObjectScaleTween"
                AllBinary.startScale(this.state.tweens, layer, AllBinary.s(this, (2 % Int32)), AllBinary.n(this, (3 % Int32)), AllBinary.n(this, (4 % Int32)), AllBinary.s(this, (5 % Int32)), AllBinary.sceneTime(this.state), jMath_round(AllBinary.n(this, (6 % Int32)) * Float64(((jEndsWith(this.type__pGDInstruction, "Tween2") ? (1000 % Int32) : (1 % Int32))))), ("yes" == AllBinary.p(this, (7 % Int32))) || ("oui" == AllBinary.p(this, (7 % Int32))) || (AllBinary.p(this, (7 % Int32)) == "true"))
                nothing
            elseif selector == "Tween::AddObjectAngleTween"
                AllBinary.startAngle(this.state.tweens, layer, AllBinary.s(this, (2 % Int32)), AllBinary.n(this, (3 % Int32)), AllBinary.s(this, (4 % Int32)), AllBinary.sceneTime(this.state), jToInt64(AllBinary.n(this, (5 % Int32))), ("yes" == AllBinary.p(this, (6 % Int32))) || ("oui" == AllBinary.p(this, (6 % Int32))))
                nothing
            elseif selector == "Tween::TweenBehavior::AddObjectPositionTween2" || selector == "Tween::AddObjectPositionTween"
                AllBinary.startPosition(this.state.tweens, layer, AllBinary.s(this, (2 % Int32)), AllBinary.n(this, (3 % Int32)), AllBinary.n(this, (4 % Int32)), AllBinary.s(this, (5 % Int32)), AllBinary.sceneTime(this.state), jToInt64((AllBinary.n(this, (6 % Int32)) * Float64(((jEndsWith(this.type__pGDInstruction, "Tween2") ? (1000 % Int32) : (1 % Int32)))))), ("yes" == AllBinary.p(this, (7 % Int32))) || ("oui" == AllBinary.p(this, (7 % Int32))))
                nothing
            elseif selector == "Tween::TweenBehavior::AddObjectPositionXTween2" || selector == "Tween::TweenBehavior::AddObjectPositionYTween2"
                AllBinary.start(this.state.tweens, layer, AllBinary.s(this, (2 % Int32)), jEndsWith(this.type__pGDInstruction, "XTween2"), AllBinary.n(this, (3 % Int32)), AllBinary.s(this, (4 % Int32)), AllBinary.sceneTime(this.state), jToInt64((AllBinary.n(this, (5 % Int32)) * 1000.0)), ("yes" == AllBinary.p(this, (6 % Int32))) || ("oui" == AllBinary.p(this, (6 % Int32))) || (AllBinary.p(this, (6 % Int32)) == "true"))
                nothing
            elseif selector == "Tween::AddObjectPositionXTween" || selector == "Tween::AddObjectPositionYTween"
                AllBinary.start(this.state.tweens, layer, AllBinary.s(this, (2 % Int32)), jEndsWith(this.type__pGDInstruction, "XTween"), AllBinary.n(this, (3 % Int32)), AllBinary.s(this, (4 % Int32)), AllBinary.sceneTime(this.state), jToInt64(AllBinary.n(this, (5 % Int32))), ("yes" == AllBinary.p(this, (6 % Int32))) || ("oui" == AllBinary.p(this, (6 % Int32))))
                nothing
            elseif selector == "SetCenter" || selector == "SetCenterX" || selector == "SetCenterY"
                x = jAs(Int32, ((this.type__pGDInstruction == "SetCenterY") ? AllBinary.getXP(layer) : AllBinary.centerPosition(this, AllBinary.getXP(layer), layer.gdObject.width, (1 % Int32))))
                y = jAs(Int32, ((this.type__pGDInstruction == "SetCenterX") ? AllBinary.getYP(layer) : AllBinary.centerPosition(this, AllBinary.getYP(layer), layer.gdObject.height, ((this.type__pGDInstruction == "SetCenter") ? (3 % Int32) : (1 % Int32)))))
                AllBinary.setPosition(layer, x, y, AllBinary.getZP(layer))
                AllBinary.updateGDObject(layer, (0 % Int32))
                nothing
            elseif selector == "PlatformBehavior::MaxSpeed"
                AllBinary.setMaximumSpeed(this.state.platforms, layer, AllBinary.speedValue(this, AllBinary.maximumSpeed(this.state.platforms, layer), (2 % Int32)))
                nothing
            elseif selector == "SpineObject::SpineObject::SetAnimation"
                local duration::Float32 = Float32(AllBinary.adjusted(this, layer.gdObject.animationMixingDuration, (1 % Int32)))
                if AllBinary.isFinite(Float, duration)
                    layer.gdObject.animationMixingDuration = Base.max(0.0f0, duration)
                end
                nothing
            elseif selector == "ChangeAnimationSpeedScale" || selector == "AnimatableCapability::AnimatableBehavior::SetSpeedScale"
                let jO = layer.gdObject; jO.timeScale = Float32(AllBinary.speedValue(this, layer.gdObject.timeScale, (("ChangeAnimationSpeedScale" == this.type__pGDInstruction) ? (1 % Int32) : (2 % Int32)))); end
                nothing
            elseif selector == "Show" || selector == "Hide"
                AllBinary.setVisible(layer, (this.type__pGDInstruction == "Show"))
                nothing
            elseif selector == "PauseAnimation" || selector == "AnimatableCapability::AnimatableBehavior::PauseAnimation"
                AllBinary.pauseAnimation(layer)
                nothing
            elseif selector == "PlayAnimation" || selector == "AnimatableCapability::AnimatableBehavior::PlayAnimation"
                layer.animationPaused = false
                nothing
            elseif selector == "ChangeSprite"
                AllBinary.changeFrame(layer, (jToInt32(AllBinary.n(this, (2 % Int32))) % Int32))
                nothing
            elseif selector == "ChangeAnimation" || selector == "AnimatableCapability::AnimatableBehavior::SetIndex"
                local animationOperand::Int32 = (("ChangeAnimation" == this.type__pGDInstruction) ? (2 % Int32) : (3 % Int32))
                if ("=" == AllBinary.p(this, animationOperand - (1 % Int32))) && jStartsWith(AllBinary.p(this, animationOperand), "\"")
                    if AllBinary.setAnimation(layer.gdObject, AllBinary.getAnimation(layer.gdObject, AllBinary.s(this, animationOperand)))
                        AllBinary.resetAnimation(layer)
                    end
                    @goto jEnd142
                end
                local oldAnimation::Int32 = layer.gdObject.animation
                local change::Int32 = (jToInt32(AllBinary.n(this, animationOperand)) % Int32)
                local nextAnimation::Int32 = Int32(0)
                let selector = AllBinary.p(this, animationOperand - (1 % Int32))
                    if selector == "+"
                        nextAnimation = oldAnimation + change
                        nothing
                    elseif selector == "-"
                        nextAnimation = oldAnimation - change
                        nothing
                    elseif selector == "*"
                        nextAnimation = oldAnimation * change
                        nothing
                    elseif selector == "/"
                        if change == (0 % Int32)
                            return
                        end
                        nextAnimation = jDivide(oldAnimation, change)
                        nothing
                    else
                        nextAnimation = change
                    end
                end
                if AllBinary.setAnimationByIndex(layer.gdObject, nextAnimation)
                    AllBinary.resetAnimation(layer)
                end
                nothing
            elseif selector == "AnimatableCapability::AnimatableBehavior::SetName" || selector == "SetAnimationName"
                local nameIndex::Int32 = ((this.type__pGDInstruction == "SetAnimationName") ? (1 % Int32) : (3 % Int32))
                if AllBinary.setAnimation(layer.gdObject, AllBinary.getAnimation(layer.gdObject, AllBinary.s(this, nameIndex)))
                    AllBinary.resetAnimation(layer)
                end
                nothing
            elseif selector == "TextContainerCapability::TextContainerBehavior::SetValue"
                AllBinary.setText(layer, AllBinary.s(this, (3 % Int32)))
                nothing
            elseif selector == "TextInput::TextInputObject::Focus"
                AllBinary.focus(AllBinary.getInstance(GDTextInputFocus), layer)
                nothing
            elseif selector == "TextInput::TextInputObject::SetText" || selector == "TextObject::String"
                AllBinary.setText(layer, (("+" == AllBinary.p(this, (1 % Int32))) ? jAdd(AllBinary.Text(layer), AllBinary.s(this, (2 % Int32))) : AllBinary.s(this, (2 % Int32))))
                nothing
            elseif selector == "PlatformBehavior::JumpSpeed"
                AllBinary.jumpSpeed(this.state.platforms, layer, AllBinary.adjusted(this, AllBinary.jumpSpeed(this.state.platforms, layer), (2 % Int32)))
                nothing
            elseif selector == "PlatformBehavior::Gravity"
                AllBinary.gravity(this.state.platforms, layer, AllBinary.adjusted(this, AllBinary.gravity(this.state.platforms, layer), (2 % Int32)))
                nothing
            elseif selector == "PlatformBehavior::MaxFallingSpeed"
                AllBinary.maxFall(this.state.platforms, layer, AllBinary.adjusted(this, AllBinary.maxFall(this.state.platforms, layer), (2 % Int32)))
                nothing
            elseif selector == "PlatformBehavior::JumpSustainTime"
                AllBinary.sustain(this.state.platforms, layer, AllBinary.adjusted(this, AllBinary.sustain(this.state.platforms, layer), (2 % Int32)))
                nothing
            elseif selector == "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight"
                AllBinary.jumpHeight(this.state.platforms, layer, AllBinary.n(this, (2 % Int32)))
                nothing
            elseif selector == "PlatformerTrajectory::PlatformerEvaluator::DrawJump"
                begin
                    local jumpPainters = AllBinary.newArrayList()
                    AllBinary.collect(this, AllBinary.p(this, (2 % Int32)), jumpPainters)
                    for jumpPainter in jIterable(jumpPainters)
                        if Base.isa(jumpPainter.primitiveDrawing, GDPrimitiveDrawing)
                            AllBinary.drawJump(this.state.platforms, layer, (jumpPainter.primitiveDrawing))
                        end
                    end
                    nothing
                end
            elseif selector == "PrimitiveDrawing::Drawer::ClearShapes"
                if Base.isa(layer.primitiveDrawing, GDPrimitiveDrawing)
                    AllBinary.clearShapes(((layer.primitiveDrawing)))
                end
                nothing
            elseif selector == "PlatformBehavior::SetCanJump"
                AllBinary.allowJump(this.state.platforms, layer)
                nothing
            elseif selector == "PlatformBehavior::SimulateControl"
                AllBinary.control(this.state.platforms, layer, AllBinary.s(this, (2 % Int32)))
                nothing
            elseif selector == "ChangeLayer"
                begin
                    local destination = AllBinary.s(this, (1 % Int32))
                    local anyType = layer.gdObject
                    if (destination == anyType.gdLayerName)
                        @goto jEnd142
                    end
                    local offset::Int32 = AllBinary.layerDepthOffset(this.state, destination)
                    anyType.gdLayerName = destination
                    if offset > (200 % Int32) || anyType.placementDepthBase > (200 % Int32)
                        local logical::Int32 = jSub(anyType.zOrder, anyType.placementDepthBase)
                        anyType.placementDepthBase = offset
                        anyType.zOrder = logical + offset
                        if AllBinary.getZP(layer) != anyType.zOrder
                            AllBinary.setPosition(layer, AllBinary.getXP(layer), AllBinary.getYP(layer), anyType.zOrder)
                            AllBinary.updateDepth(this.state, layer)
                        end
                    end
                    nothing
                end
            elseif selector == "SetXY" || selector == "MettreXY"
                if ("+" == AllBinary.p(this, (1 % Int32))) && ("+" == AllBinary.p(this, (3 % Int32)))
                    AllBinary.moveBy(this.state.eventForces, layer, AllBinary.n(this, (2 % Int32)), AllBinary.n(this, (4 % Int32)), this.util.globalsGameTickTimeDelayHelper.timeDelta)
                    @goto jEnd142
                end
                local nextX::Int32 = jNarrow(Int32, (jMul(AllBinary.n(this, (2 % Int32)), ((("*" == AllBinary.p(this, (1 % Int32))) ? AllBinary.X(layer.gdObject) : (1 % Int32))))))
                local nextY::Int32 = jNarrow(Int32, (jMul(AllBinary.n(this, (4 % Int32)), ((("*" == AllBinary.p(this, (3 % Int32))) ? AllBinary.Y(layer.gdObject) : (1 % Int32))))))
                AllBinary.setX(layer.gdObject, nextX)
                AllBinary.setY(layer.gdObject, nextY)
                AllBinary.updatePosition(layer)
                nothing
            elseif selector == "SetX" || selector == "SetY" || selector == "MettreX" || selector == "MettreY"
                local horizontal::Bool = (this.type__pGDInstruction == "MettreX") || (this.type__pGDInstruction == "SetX")
                local current::Int32 = (horizontal ? AllBinary.X(layer.gdObject) : AllBinary.Y(layer.gdObject))
                local operand::Float64 = AllBinary.n(this, (2 % Int32))
                local result::Int32 = Int32(0)
                let selector = AllBinary.p(this, (1 % Int32))
                    if selector == "=" || selector == ""
                        result = (jToInt32(operand) % Int32)
                        nothing
                    elseif selector == "+"
                        result = (jToInt32((Float64(current) + operand)) % Int32)
                        nothing
                    elseif selector == "-"
                        result = (jToInt32((Float64(current) - operand)) % Int32)
                        nothing
                    elseif selector == "*"
                        result = (jToInt32((Float64(current) * operand)) % Int32)
                        nothing
                    elseif selector == "/"
                        if operand == 0.0
                            return
                        end
                        result = (jToInt32((jDivide(Float64(current), operand))) % Int32)
                        nothing
                    else
                        throw(jNewException("IllegalArgumentException", AllBinary.p(this, (1 % Int32))))
                    end
                end
                if horizontal
                    AllBinary.setX(layer.gdObject, result)
                else
                    AllBinary.setY(layer.gdObject, result)
                end
                AllBinary.updatePosition(layer)
                nothing
            elseif selector == "VideoAction::Play"
                AllBinary.play(layer.gdObject.video)
                nothing
            elseif selector == "VideoAction::Pause"
                AllBinary.pause(layer.gdObject.video)
                nothing
            elseif selector == "VideoAction::Mute"
                AllBinary.mute(layer.gdObject.video, jEqualsIgnoreCase("yes", AllBinary.p(this, (1 % Int32))) || jEqualsIgnoreCase("true", AllBinary.p(this, (1 % Int32))))
                nothing
            elseif selector == "VideoAction::Loop"
                AllBinary.loop(layer.gdObject.video, jEqualsIgnoreCase("yes", AllBinary.p(this, (1 % Int32))) || jEqualsIgnoreCase("true", AllBinary.p(this, (1 % Int32))))
                nothing
            elseif selector == "VideoAction::SetVolume"
                AllBinary.volume(layer.gdObject.video, AllBinary.adjusted(this, AllBinary.volume(layer.gdObject.video), (1 % Int32)))
                nothing
            elseif selector == "VideoAction::SetTime"
                AllBinary.seek(layer.gdObject.video, AllBinary.adjusted(this, AllBinary.time(layer.gdObject.video), (1 % Int32)))
                nothing
            elseif selector == "ModVarObjet" || selector == "SetNumberObjectVariable"
                field = (jContains(AllBinary.p(this, (1 % Int32)), "[") ? AllBinary.structurePath(this, AllBinary.p(this, (1 % Int32))) : AllBinary.p(this, (1 % Int32)))
                local number::Float64 = AllBinary.n(this, (3 % Int32))
                local priorNumber::Float64 = (("=" == AllBinary.p(this, (2 % Int32))) || !AllBinary.has(this.variables, layer.gdObject, field) ? (0 % Int32) : AllBinary.doubleValue(((AllBinary.get(this.variables, layer.gdObject, field)))))
                local updated::Float64 = 0.0
                let selector = AllBinary.p(this, (2 % Int32))
                    if selector == "+"
                        updated = priorNumber + number
                        nothing
                    elseif selector == "-"
                        updated = priorNumber - number
                        nothing
                    elseif selector == "*"
                        updated = priorNumber * number
                        nothing
                    elseif selector == "/"
                        if number == 0.0
                            return
                        end
                        updated = jDivide(priorNumber, number)
                        nothing
                    else
                        updated = number
                    end
                end
                AllBinary.set(this.variables, layer.gdObject, field, updated)
                nothing
            elseif selector == "Bounce::Bounce::BounceOff" || selector == "Bounce::Bounce::BounceOffHorizontally" || selector == "Bounce::Bounce::BounceOffVertically"
                AllBinary.bounce(this, layer)
                nothing
            elseif selector == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue"
                AllBinary.setMaximum(AllBinary.control(layer), AllBinary.adjusted(this, AllBinary.maximum(AllBinary.control(layer)), (1 % Int32)))
                nothing
            elseif selector == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue"
                if AllBinary.isMeter(layer.viewControl)
                    AllBinary.setValue(AllBinary.control(layer), AllBinary.adjusted(this, AllBinary.value(AllBinary.control(layer)), (1 % Int32)))
                    @goto jEnd142
                end
                AllBinary.setBarValue(layer, AllBinary.adjusted(this, AllBinary.barValue(layer), (1 % Int32)))
                nothing
            elseif selector == "ResourceBar::ResourceBar::SetValue"
                AllBinary.setBarValue(layer, AllBinary.adjusted(this, AllBinary.barValue(layer), (1 % Int32)))
                nothing
            elseif selector == "AbilityBar::AbilityBar::AddAbility"
                AllBinary.add(layer.abilities, AllBinary.s(this, (1 % Int32)), AllBinary.s(this, (2 % Int32)), AllBinary.s(this, (3 % Int32)), AllBinary.s(this, (4 % Int32)), AllBinary.n(this, (5 % Int32)), (jToInt32(AllBinary.n(this, (6 % Int32))) % Int32))
                nothing
            elseif selector == "AbilityBar::AbilityBar::SetLocked"
                AllBinary.lock(layer.abilities, AllBinary.s(this, (1 % Int32)), ("yes" == AllBinary.p(this, (2 % Int32))) || ("oui" == AllBinary.p(this, (2 % Int32))) || (AllBinary.p(this, (2 % Int32)) == "true"))
                nothing
            elseif selector == "AbilityBar::AbilityBar::SetHighlighted"
                AllBinary.highlight(layer.abilities, AllBinary.s(this, (1 % Int32)), ("yes" == AllBinary.p(this, (2 % Int32))) || ("oui" == AllBinary.p(this, (2 % Int32))) || (AllBinary.p(this, (2 % Int32)) == "true"))
                nothing
            elseif selector == "AbilityBar::AbilityBar::ResetAllCooldowns"
                AllBinary.reset(layer.abilities)
                nothing
            elseif selector == "ScoreCounter::ScoreCounter::SetScore"
                AllBinary.setScore(layer, AllBinary.adjusted(this, AllBinary.score(layer), (1 % Int32)))
                nothing
            elseif selector == "PanelSpriteButton::PanelSpriteButton::SetLabelText"
                if AllBinary.setAnimation(layer.gdObject, AllBinary.getAnimation(layer.gdObject, AllBinary.s(this, (1 % Int32))))
                    AllBinary.resetAnimation(layer)
                end
                nothing
            elseif selector == "TextObject::Text::SetFontSize"
                let jO = AllBinary.textStyle(layer); jO.fontPixels = AllBinary.adjusted(this, AllBinary.textStyle(layer).fontPixels, (1 % Int32)); end
                AllBinary.refreshDimensions(AllBinary.textStyle(layer))
                nothing
            elseif selector == "TextObject::Scale"
                let jO = AllBinary.textStyle(layer); jO.fontScale = Base.abs(AllBinary.adjusted(this, AllBinary.textStyle(layer).fontScale, (1 % Int32))); end
                AllBinary.refreshDimensions(AllBinary.textStyle(layer))
                nothing
            elseif selector == "TextObject::WrappingWidth"
                let jO = AllBinary.textStyle(layer); jO.naturalWrap = AllBinary.adjusted(this, AllBinary.textStyle(layer).naturalWrap, (1 % Int32)); end
                AllBinary.refreshDimensions(AllBinary.textStyle(layer))
                nothing
            elseif selector == "BBText::SetWrappingWidth"
                let jO = AllBinary.textStyle(layer); jO.wrap = Base.max((0 % Int32), (jToInt32(AllBinary.adjusted(this, AllBinary.textStyle(layer).wrap, (1 % Int32))) % Int32)); end
                nothing
            elseif selector == "BBText::SetColor"
                let jO = AllBinary.textStyle(layer); jO.color = AllBinary.rgb(GDRichText, AllBinary.s(this, (1 % Int32))); end
                nothing
            elseif selector == "OrbitingObjects::OrbitingObjectEmitter::SetRadiusX" || selector == "OrbitingObjects::OrbitingObjectEmitter::SetRadiusY" || selector == "OrbitingObjects::OrbitingObjectEmitter::SetQuantity" || selector == "OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed" || selector == "OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed" || selector == "OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects"
                AllBinary.orbit(this, layer)
                nothing
            elseif selector == "ScalableCapability::ScalableBehavior::SetY" || selector == "ChangeScaleHeight"
                let jO = layer.gdObject; jO.scaleY = Float32(Base.max((0 % Int32), AllBinary.adjusted(this, layer.gdObject.scaleY, ((this.type__pGDInstruction == "ChangeScaleHeight") ? (1 % Int32) : (2 % Int32))))); end
                AllBinary.setScalable(layer)
                AllBinary.updateGDObject(layer, (0 % Int32))
                AllBinary.updateSize(layer)
                nothing
            elseif selector == "ScalableCapability::ScalableBehavior::SetX" || selector == "ChangeScaleWidth"
                AllBinary.setScaleWidth(layer, Float32(Base.max((0 % Int32), AllBinary.adjusted(this, layer.gdObject.scaleX, ((this.type__pGDInstruction == "ChangeScaleWidth") ? (1 % Int32) : (2 % Int32))))))
                nothing
            elseif selector == "ChangeScale"
                local scaleValue::Float32 = Float32(AllBinary.n(this, (2 % Int32)))
                layer.gdObject.scaleX = scaleValue
                layer.gdObject.scaleY = scaleValue
                AllBinary.updateSize(layer)
                nothing
            elseif selector == "LevelSelector::LevelSelector::SetUnlockedLevelCount"
                let jO = layer.selector; jO.unlocked = (jToInt32(AllBinary.adjusted(this, layer.selector.unlocked, (1 % Int32))) % Int32); end
                nothing
            elseif selector == "LevelSelector::LevelSelector::SetStarsFromArray"
                local starPath = AllBinary.structurePath(this, AllBinary.p(this, (1 % Int32)))
                local stars = AllBinary.get(this.variables, AllBinary.owner(this, starPath), starPath)
                if Base.isa(stars, AbstractVector)
                    AllBinary.setStars(layer.selector, (stars))
                end
                nothing
            elseif selector == "LevelSelector::LevelSelector::GoToPageOfLevel"
                AllBinary.goToLevel(layer.selector, (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32))
                nothing
            elseif selector == "SetZOrder" || selector == "ChangePlan"
                local operandZ::Float64 = AllBinary.n(this, (2 % Int32))
                let jO = layer.gdObject; jO.zOrder = jNarrow(Int32, ((("+" == AllBinary.p(this, (1 % Int32))) ? jAdd(layer.gdObject.zOrder, operandZ) : (("-" == AllBinary.p(this, (1 % Int32))) ? jSub(layer.gdObject.zOrder, operandZ) : operandZ)))); end
                if ("=" == AllBinary.p(this, (1 % Int32)))
                    layer.gdObject.zOrder = jCompound(jAdd, layer.gdObject.zOrder, layer.gdObject.placementDepthBase)
                end
                if AllBinary.getZP(layer) != layer.gdObject.zOrder
                    AllBinary.moveDXYZ(layer, (0 % Int32), (0 % Int32), jSub(layer.gdObject.zOrder, AllBinary.getZP(layer)))
                    AllBinary.updateDepth(this.state, layer)
                end
                nothing
            elseif selector == "Health::Health::Hit"
                local hitArgs = Any[this.healthDefaults_pGDInstruction, layer, AllBinary.p(this, (1 % Int32)), AllBinary.n(this, (2 % Int32)), AllBinary.p(this, (3 % Int32)), AllBinary.p(this, (4 % Int32))]
                AllBinary.processExtensionParams(AllBinary.get(this.behaviorExpressions_pGDInstruction, this.type__pGDInstruction), hitArgs, jNewArray(Int32, (6 % Int32), Int32(0)), jNewArray(Int64, (6 % Int32), Int64(0)), jNewArray(Float32, (6 % Int32), 0.0f0))
                nothing
            elseif selector == "Health::Health::SetHealth"
                local healthArgs = Any["", layer, AllBinary.p(this, (1 % Int32)), AllBinary.n(this, (2 % Int32))]
                AllBinary.processExtensionParams(AllBinary.get(this.behaviorExpressions_pGDInstruction, this.type__pGDInstruction), healthArgs, jNewArray(Int32, (4 % Int32), Int32(0)), jNewArray(Int64, (4 % Int32), Int64(0)), jNewArray(Float32, (4 % Int32), 0.0f0))
                nothing
            elseif selector == "Turret::Turret::MoveClockwise"
                AllBinary.moveClockwise(AllBinary.turret(layer.gdObject, AllBinary.p(this, (1 % Int32))))
                nothing
            elseif selector == "Turret::Turret::MoveCounterClockwise"
                AllBinary.moveCounterClockwise(AllBinary.turret(layer.gdObject, AllBinary.p(this, (1 % Int32))))
                nothing
            elseif selector == "Turret::Turret::MoveToward"
                AllBinary.moveToward(AllBinary.turret(layer.gdObject, AllBinary.p(this, (1 % Int32))), layer.gdObject, AllBinary.n(this, (2 % Int32)), AllBinary.n(this, (3 % Int32)), AllBinary.n(this, (4 % Int32)))
                nothing
            elseif selector == "Turret::Turret::SetAimingAngleToward"
                AllBinary.aimToward(AllBinary.turret(layer.gdObject, AllBinary.p(this, (1 % Int32))), layer, AllBinary.n(this, (2 % Int32)), AllBinary.n(this, (3 % Int32)))
                nothing
            elseif selector == "Turret::Turret::SetAimingAngle"
                AllBinary.aim(AllBinary.turret(layer.gdObject, AllBinary.p(this, (1 % Int32))), layer, AllBinary.n(this, (2 % Int32)))
                nothing
            elseif selector == "PutAroundObject"
                begin
                    local centers = AllBinary.newArrayList()
                    AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), centers)
                    if AllBinary.isEmpty(centers)
                        @goto jEnd142
                    end
                    local pivot = AllBinary.sourceLayer(this, centers).gdObject
                    local radius::Float64 = AllBinary.n(this, (2 % Int32))
                    local bearing::Float64 = jMath_toRadians(AllBinary.n(this, (3 % Int32)))
                    AllBinary.setPosition(layer, jSub(jNarrow(Int32, jMath_round(jAdd(AllBinary.CenterX(pivot), radius * jMath_cos(bearing)))), jDivide(layer.gdObject.width, (2 % Int32))), jSub(jNarrow(Int32, jMath_round(jAdd(AllBinary.CenterY(pivot), radius * jMath_sin(bearing)))), jDivide(layer.gdObject.height, (2 % Int32))), AllBinary.getZP(layer))
                    AllBinary.updateGDObject(layer, (0 % Int32))
                    nothing
                end
            elseif selector == "PutAroundPosition"
                begin
                    radius = AllBinary.n(this, (3 % Int32))
                    bearing = jMath_toRadians(AllBinary.n(this, (4 % Int32)))
                    AllBinary.setPosition(layer, jSub(jNarrow(Int32, jMath_round(AllBinary.n(this, (1 % Int32)) + radius * jMath_cos(bearing))), jDivide(layer.gdObject.width, (2 % Int32))), jSub(jNarrow(Int32, jMath_round(AllBinary.n(this, (2 % Int32)) + radius * jMath_sin(bearing))), jDivide(layer.gdObject.height, (2 % Int32))), AllBinary.getZP(layer))
                    AllBinary.updateGDObject(layer, (0 % Int32))
                    nothing
                end
            elseif selector == "MagneticEffect::MagneticEffect::StopAttraction"
                AllBinary.remove(this.state.attracted, layer)
                nothing
            elseif selector == "MagneticEffect::MagneticEffect::Attraction"
                local magnets = AllBinary.newArrayList()
                AllBinary.collect(this, AllBinary.p(this, (2 % Int32)), magnets)
                if AllBinary.isEmpty(magnets)
                    @goto jEnd142
                end
                local magnet = AllBinary.sourceLayer(this, magnets)
                local magneticX::Float64 = jSub(AllBinary.CenterX(magnet.gdObject), AllBinary.CenterX(layer.gdObject))
                local magneticY::Float64 = jSub(AllBinary.CenterY(magnet.gdObject), AllBinary.CenterY(layer.gdObject))
                local separation::Float64 = jMath_hypot(magneticX, magneticY)
                if separation < AllBinary.n(this, (3 % Int32))
                    AllBinary.put(this.state.attracted, layer, true)
                end
                if AllBinary.containsKey(this.state.attracted, layer)
                    if separation == 0.0 || AllBinary.intersects(GDInstruction, layer, magnet)
                        AllBinary.stop(this.state.eventForces, layer)
                    else
                        local speed::Float64 = AllBinary.n(this, (4 % Int32))
                        if AllBinary.isFinite(Double, speed)
                            AllBinary.impulse(this.state.eventForces, layer, jMath_toDegrees(jMath_atan2(magneticY, magneticX)), speed, this.util.globalsGameTickTimeDelayHelper.timeDelta)
                        end
                    end
                    if !("yes" == AllBinary.p(this, (5 % Int32))) && !(AllBinary.p(this, (5 % Int32)) == "true") && separation >= AllBinary.n(this, (3 % Int32))
                        AllBinary.remove(this.state.attracted, layer)
                    end
                end
                nothing
            elseif selector == "RectangleMovement::RectangleMovement::ToogleClockwise"
                AllBinary.toggle(layer.rectanglePath)
                nothing
            elseif selector == "RectangleMovement::RectangleMovement::TeleportToCorner"
                AllBinary.corner(layer.rectanglePath, AllBinary.s(this, (2 % Int32)))
                nothing
            elseif selector == "RectangleMovement::RectangleMovement::SetLeft" || selector == "RectangleMovement::RectangleMovement::SetRight" || selector == "RectangleMovement::RectangleMovement::SetTop" || selector == "RectangleMovement::RectangleMovement::SetBottom" || selector == "RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration" || selector == "RectangleMovement::RectangleMovement::SetVerticalEdgeDuration"
                AllBinary.set(layer.rectanglePath, jSubstring(this.type__pGDInstruction, jAdd(jLastIndexOf(this.type__pGDInstruction, UInt16(':')), (1 % Int32))), AllBinary.n(this, (2 % Int32)))
                nothing
            elseif selector == "CurvedMovement::SpeedPathMovement::SetPath"
                AllBinary.assign(this.state.curves, layer, AllBinary.s(this, (2 % Int32)), ("yes" == AllBinary.p(this, (4 % Int32))) || ("true" == AllBinary.p(this, (4 % Int32))))
                nothing
            elseif selector == "CurvedMovement::SpeedPathMovement::SetPositionOnPath"
                AllBinary.position(this.state.curves, layer, AllBinary.n(this, (3 % Int32)))
                nothing
            elseif selector == "CurvedMovement::SpeedPathMovement::AccelarateAt"
                AllBinary.accelerate(this.state.curves, layer, AllBinary.n(this, (2 % Int32)), AllBinary.n(this, (3 % Int32)))
                nothing
            elseif selector == "TourneVers" || selector == "AddForceTowardObject" || selector == "AddForceVers"
                local destinations = AllBinary.newArrayList()
                AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), destinations)
                if AllBinary.isEmpty(destinations)
                    @goto jEnd142
                end
                local target = AllBinary.get(destinations, (0 % Int32)).gdObject
                local heading::Float64 = jMath_toDegrees(jMath_atan2(jSub(AllBinary.CenterY(target), AllBinary.CenterY(layer.gdObject)), jSub(AllBinary.CenterX(target), AllBinary.CenterX(layer.gdObject))))
                if ("TourneVers" == this.type__pGDInstruction)
                    if AllBinary.CenterX(target) != AllBinary.CenterX(layer.gdObject) || AllBinary.CenterY(target) != AllBinary.CenterY(layer.gdObject)
                        AllBinary.setAngle(layer.gdObject, jNarrow(Int16, jMath_round(heading)), layer)
                    end
                    @goto jEnd142
                end
                if AllBinary.n(this, (3 % Int32)) == 0.0
                    AllBinary.impulse(this.state.eventForces, layer, heading, AllBinary.n(this, (2 % Int32)), this.util.globalsGameTickTimeDelayHelper.timeDelta)
                elseif (this.type__pGDInstruction == "AddForceTowardObject") && ("1" == AllBinary.p(this, (3 % Int32)))
                    AllBinary.add(this.state.eventForces, layer, heading, AllBinary.n(this, (2 % Int32)))
                else
                    AllBinary.AddForceUsingPolarCoordinates(layer, heading, AllBinary.n(this, (2 % Int32)), AllBinary.n(this, (3 % Int32)))
                end
                nothing
            elseif selector == "AddForceAL"
                if (this.accumulatedForce_pGDInstruction || this.createdOrbitTarget_pGDInstruction || jContains(AllBinary.p(this, (2 % Int32)), ".Value(")) && AllBinary.n(this, (3 % Int32)) != 0.0
                    AllBinary.add(this.state.eventForces, layer, AllBinary.n(this, (1 % Int32)), AllBinary.n(this, (2 % Int32)))
                elseif AllBinary.n(this, (3 % Int32)) == 0.0 && !jContains(AllBinary.p(this, (1 % Int32)), "LinearVelocityAngle(")
                    AllBinary.impulse(this.state.eventForces, layer, AllBinary.n(this, (1 % Int32)), AllBinary.n(this, (2 % Int32)), this.util.globalsGameTickTimeDelayHelper.timeDelta)
                else
                    AllBinary.AddForceUsingPolarCoordinates(layer, (jContains(AllBinary.p(this, (1 % Int32)), "LinearVelocityAngle(") ? AllBinary.linearVelocityAngle(layer) : AllBinary.n(this, (1 % Int32))), AllBinary.n(this, (2 % Int32)), AllBinary.n(this, (3 % Int32)))
                end
                nothing
            elseif selector == "AddForceXY"
                local forceX::Float64 = AllBinary.n(this, (1 % Int32))
                local forceY::Float64 = AllBinary.n(this, (2 % Int32))
                if ("1" == AllBinary.p(this, (3 % Int32)))
                    AllBinary.setVelocity(this.state.eventForces, layer, forceX, forceY)
                else
                    AllBinary.impulseXY(this.state.eventForces, layer, forceX, forceY, this.util.globalsGameTickTimeDelayHelper.timeDelta, AllBinary.frameIndex(this.state))
                end
                nothing
            elseif selector == "Delete"
                if this.unlinkOnDelete_pGDInstruction
                    AllBinary.unlinkAll(GDInstruction, layer)
                end
                AllBinary.forgetStroke(this.state, layer)
                AllBinary.remove(this.state.flock, layer)
                AllBinary.setDestroyed(layer, true)
                nothing
            elseif selector == "PauseObjectTimer" || selector == "UnPauseObjectTimer"
                AllBinary.pauseObjectTimer(this.state, layer, AllBinary.s(this, (1 % Int32)), ("PauseObjectTimer" == this.type__pGDInstruction))
                nothing
            elseif selector == "RemoveObjectTimer"
                AllBinary.removeObjectTimer(this.state, layer, AllBinary.s(this, (1 % Int32)))
                nothing
            elseif selector == "ResetObjectTimer"
                AllBinary.resetObjectTimer(this.state, layer, AllBinary.s(this, (1 % Int32)))
                nothing
            elseif selector == "DrawPathfinding::DrawPathfinding::DrawPathfinding"
                layer.pathOverlay = this.state.paths
                nothing
            elseif selector == "PathfindingBehavior::MaxSpeed"
                AllBinary.setSpeedLimit(this.state.paths, layer, AllBinary.adjusted(this, AllBinary.limit(this.state.paths, layer), (2 % Int32)))
                nothing
            elseif selector == "CharacterMovement::ChooseAnimationDirection"
                local walking::Bool = AllBinary.moving(this.state.topDown, layer)
                local navigating::Bool = AllBinary.enabled(this.state, layer, AllBinary.p(this, (2 % Int32))) && AllBinary.distanceSquared(this.state.navigation, layer) > (9 % Int32)
                AllBinary.enableBehavior(this.state, layer, AllBinary.p(this, (4 % Int32)), walking)
                AllBinary.enableBehavior(this.state, layer, AllBinary.p(this, (5 % Int32)), navigating)
                if !walking && !navigating && AllBinary.setAnimation(layer.gdObject, AllBinary.getAnimation(layer.gdObject, "Idle"))
                    AllBinary.resetAnimation(layer)
                end
                nothing
            elseif selector == "NavMeshPathfinding::MoveTo"
                if AllBinary.enabled(this.state, layer, AllBinary.p(this, (1 % Int32)))
                    AllBinary.destination(this.state.navigation, layer, jNarrow(Int32, jMath_round(AllBinary.n(this, (2 % Int32)))), jNarrow(Int32, jMath_round(AllBinary.n(this, (3 % Int32)))))
                end
                nothing
            elseif selector == "PathfindingBehavior::SetDestination"
                AllBinary.destination(this.state.paths, layer, (jToInt32(AllBinary.n(this, (3 % Int32))) % Int32), (jToInt32(AllBinary.n(this, (4 % Int32))) % Int32))
                nothing
            elseif selector == "MultitouchJoystick::MultitouchJoystick::ActivateJoystick"
                if !AllBinary.isEmpty(this.creationBindings_pGDInstruction)
                    AllBinary.activateJoystick(this.state, layer, AllBinary.get(this.creationBindings_pGDInstruction, (0 % Int32)))
                end
                nothing
            elseif selector == "RotateTowardAngle"
                local fromAngle::Float64 = AllBinary.Angle(layer.gdObject)
                local angleDistance::Float64 = jMath_IEEEremainder(AllBinary.n(this, (1 % Int32)) - fromAngle, (360 % Int32))
                local turnLimit::Float64 = (AllBinary.n(this, (2 % Int32)) == 0.0 ? (180 % Int32) : jMul(Base.abs(AllBinary.n(this, (2 % Int32))), AllBinary.TimeDelta(this.util)))
                AllBinary.setAngle(layer.gdObject, jNarrow(Int16, jMath_round(jAdd(fromAngle, Base.max(-turnLimit, Base.min(turnLimit, angleDistance))))), layer)
                nothing
            elseif selector == "TiledUnitsBar::TiledUnitsBar::SetValue"
                AllBinary.setUnits(layer, AllBinary.n(this, (2 % Int32)))
                nothing
            elseif selector == "TiledSpriteObject::XOffset"
                layer.textureOffsetX = AllBinary.adjusted(this, layer.textureOffsetX, (1 % Int32))
                nothing
            elseif selector == "TiledSpriteObject::YOffset"
                layer.textureOffsetY = AllBinary.adjusted(this, layer.textureOffsetY, (1 % Int32))
                nothing
            elseif selector == "SeparateFromObjects"
                local barriers = AllBinary.newArrayList()
                AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), barriers)
                for barrier in jIterable(barriers)
                    if barrier !== layer && !AllBinary.isDestroyed(barrier)
                        if AllBinary.containsObstacle(this.state.navigation, barrier)
                            AllBinary.useNavigationCollision(this.state.topDown, layer)
                        else
                            AllBinary.separate(this.state.topDown, layer, barrier)
                        end
                    end
                end
                nothing
            elseif selector == "AddForceTowardPosition"
                local aimX::Float64 = jSub(AllBinary.n(this, (1 % Int32)), AllBinary.CenterX(layer.gdObject))
                local aimY::Float64 = jSub(AllBinary.n(this, (2 % Int32)), AllBinary.CenterY(layer.gdObject))
                if aimX != 0.0 || aimY != 0.0
                    local targetHeading::Float64 = jMath_toDegrees(jMath_atan2(aimY, aimX))
                    if ("1" == AllBinary.p(this, (4 % Int32)))
                        AllBinary.add(this.state.eventForces, layer, targetHeading, AllBinary.n(this, (3 % Int32)))
                    else
                        AllBinary.impulse(this.state.eventForces, layer, targetHeading, AllBinary.n(this, (3 % Int32)), this.util.globalsGameTickTimeDelayHelper.timeDelta)
                    end
                end
                nothing
            elseif selector == "TourneVersPos" || selector == "RotateTowardPosition"
                local dx::Float64 = jSub(jSub(AllBinary.n(this, (1 % Int32)), AllBinary.X(layer.gdObject)), jMul(layer.gdObject.width, 0.5))
                local dy::Float64 = jSub(jSub(AllBinary.n(this, (2 % Int32)), AllBinary.Y(layer.gdObject)), jMul(layer.gdObject.height, 0.5))
                if dx != 0.0 || dy != 0.0
                    destination = jMath_toDegrees(jMath_atan2(dy, dx))
                    speed = jAs(Float64, Base.abs(AllBinary.n(this, (3 % Int32))))
                    local limit::Float64 = (speed == 0.0 ? (180 % Int32) : jMul(speed, AllBinary.TimeDelta(this.util)))
                    local rotation::Float64 = jMath_IEEEremainder(jSub(destination, AllBinary.Angle(layer.gdObject)), (360 % Int32))
                    local angle::Float64 = jAdd(AllBinary.Angle(layer.gdObject), Base.max(-limit, Base.min(limit, rotation)))
                    AllBinary.setAngle(layer.gdObject, jNarrow(Int16, jMath_round(angle)), layer)
                end
                nothing
            elseif selector == "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked"
                local setting = (jArrayLength(this.parameters_pGDInstruction) > (2 % Int32) && !Base.isempty(AllBinary.p(this, (2 % Int32))) ? AllBinary.p(this, (2 % Int32)) : AllBinary.p(this, (1 % Int32)))
                AllBinary.setSwitch(this.state, layer, jEqualsIgnoreCase("yes", setting) || (setting == "true"))
                nothing
            elseif selector == "DraggablePhysics::DraggablePhysics::SetMouseButton"
                AllBinary.dragButton(AllBinary.physics(this.state), layer, AllBinary.s(this, (3 % Int32)))
                nothing
            elseif selector == "DraggablePhysics::DraggablePhysics::ReleaseDrag"
                AllBinary.release(AllBinary.physics(this.state), layer)
                nothing
            elseif selector == "DraggablePhysics::DraggablePhysics::SetMaxForce" || selector == "DraggablePhysics::DraggablePhysics::SetFrequency" || selector == "DraggablePhysics::DraggablePhysics::SetDamping"
                AllBinary.dragSetting(AllBinary.physics(this.state), layer, jSubstring(this.type__pGDInstruction, jAdd(jLastIndexOf(this.type__pGDInstruction, "::"), (2 % Int32))), AllBinary.n(this, (3 % Int32)))
                nothing
            elseif selector == "FaceForward::FaceForward::SetRotationSpeed"
                AllBinary.set(this.variables, layer.gdObject, jstr(jstr("__behavior.") * jstr(AllBinary.p(this, (1 % Int32)))) * jstr(".RotationSpeed"), AllBinary.n(this, (2 % Int32)))
                nothing
            elseif selector == "PanelSpriteSlider::PanelSpriteSlider::SetValue"
                AllBinary.set(this.state.panelControls, layer, AllBinary.n(this, (2 % Int32)))
                nothing
            elseif selector == "PanelSpriteSlider::PanelSpriteSlider::Activate"
                AllBinary.enableBehavior(this.state, layer, "PanelSpriteSlider", ("yes" == AllBinary.p(this, (1 % Int32))) || ("oui" == AllBinary.p(this, (1 % Int32))) || (AllBinary.p(this, (1 % Int32)) == "true"))
                nothing
            elseif selector == "Checkbox::Checkbox::SetChecked"
                AllBinary.setChecked(AllBinary.control(layer), AllBinary.copySetting(this, (2 % Int32)))
                nothing
            elseif selector == "DraggableSliderControl::DraggableSliderControl::SetValue"
                local inputValue::Float64 = Base.min(AllBinary.n(this, (2 % Int32)), AllBinary.getOrDefault(this.state.sliderMaximum, layer, staticGet_MAX_VALUE(Double)))
                AllBinary.put(this.state.sliderValues, layer, inputValue)
                if AllBinary.hasViewControl(this.state, layer)
                    AllBinary.setValue(AllBinary.control(layer), inputValue)
                end
                nothing
            elseif selector == "DraggableSliderControl::DraggableSliderControl::SetValueMax"
                begin
                    local maximum::Float64 = AllBinary.n(this, (2 % Int32))
                    AllBinary.put(this.state.sliderMaximum, layer, maximum)
                    AllBinary.put(this.state.sliderValues, layer, Base.min(maximum, AllBinary.getOrDefault(this.state.sliderValues, layer, 0.0)))
                    if AllBinary.hasViewControl(this.state, layer)
                        AllBinary.setMaximum(AllBinary.control(layer), maximum)
                    end
                    nothing
                end
            elseif selector == "BitmapText::SetTint"
                AllBinary.setTint(layer.bitmapText, AllBinary.tintColor(GDInstruction, AllBinary.s(this, (1 % Int32))))
                nothing
            elseif selector == "BitmapText::BitmapTextObject::SetText"
                AllBinary.setText(layer.bitmapText, jAdd(((("+" == AllBinary.p(this, (1 % Int32))) ? AllBinary.text(layer.bitmapText) : "")), AllBinary.s(this, (2 % Int32))))
                nothing
            elseif selector == "BehaviorRemapper::RemapForPlatformer::SetCustom"
                AllBinary.mapControls(this.state.platforms, layer, AllBinary.p(this, (2 % Int32)), AllBinary.p(this, (3 % Int32)), AllBinary.p(this, (4 % Int32)), AllBinary.p(this, (5 % Int32)), AllBinary.p(this, (6 % Int32)))
                nothing
            elseif selector == "Recolorizer::SpriteRecolorizer::Recolorize" || selector == "Recolorizer::PanelSpriteRecolorizer::Recolorize" || selector == "Recolorizer::TiledSpriteRecolorizer::Recolorize"
                AllBinary.recolor(this, layer)
                nothing
            elseif selector == "Recolorizer::SpriteRecolorizer::ResetColor" || selector == "Recolorizer::PanelSpriteRecolorizer::ResetColor" || selector == "Recolorizer::TiledSpriteRecolorizer::ResetColor"
                layer.recolorizer = staticGet_EMPTY(GDRecolorizer)
                nothing
            elseif selector == "ChangeColor"
                local tint::Int32 = (jContains(AllBinary.p(this, (1 % Int32)), "RandomColor::") ? ((0xff000000 % Int32) | AllBinary.Random(this.util, (0xffffff % Int32))) : AllBinary.tintColor(GDInstruction, AllBinary.s(this, (1 % Int32))))
                let jO = layer.gdObject; jO.basicColor = AllBinary.createTint(this.util, tint); end
                AllBinary.setBasicColor(layer, layer.gdObject.basicColor)
                nothing
            elseif selector == "ResizableCapability::ResizableBehavior::SetWidth" || selector == "ResizableCapability::ResizableBehavior::SetHeight"
                local changeWidth::Bool = jEndsWith(this.type__pGDInstruction, "::SetWidth")
                local dimension::Int32 = Base.max((0 % Int32), jNarrow(Int32, jMath_round(AllBinary.adjusted(this, (changeWidth ? layer.gdObject.width : layer.gdObject.height), (2 % Int32)))))
                AllBinary.updateSize(layer.gdObject, (changeWidth ? dimension : layer.gdObject.width), (changeWidth ? layer.gdObject.height : dimension))
                AllBinary.updateSize(layer)
                nothing
            elseif selector == "TiledSpriteObject::Width"
                AllBinary.updateSize(layer.gdObject, Base.max((0 % Int32), jNarrow(Int32, jMath_round(AllBinary.adjusted(this, layer.gdObject.width, (1 % Int32))))), layer.gdObject.height)
                AllBinary.updateSize(layer)
                nothing
            elseif selector == "OpacityCapability::OpacityBehavior::SetValue" || selector == "TiledSpriteObject::SetOpacity" || selector == "PanelSpriteButton::PanelSpriteButton::SetOpacity" || selector == "BitmapText::BitmapTextObject::SetOpacity" || selector == "Opacity"
                local operatorIndex::Int32 = ((this.type__pGDInstruction == "OpacityCapability::OpacityBehavior::SetValue") ? (2 % Int32) : (1 % Int32))
                local value::Float64 = AllBinary.n(this, operatorIndex + (1 % Int32))
                opacity = jAs(Float64, 0.0)
                let selector = AllBinary.p(this, operatorIndex)
                    if selector == "+"
                        opacity = jAs(Float64, jAdd(layer.gdObject.opacity, value))
                        nothing
                    elseif selector == "-"
                        opacity = jAs(Float64, jSub(layer.gdObject.opacity, value))
                        nothing
                    elseif selector == "*"
                        opacity = jAs(Float64, jMul(layer.gdObject.opacity, value))
                        nothing
                    elseif selector == "/"
                        opacity = jAs(Float64, (value == 0.0 ? layer.gdObject.opacity : jDivide(layer.gdObject.opacity, value)))
                        nothing
                    else
                        opacity = value
                    end
                end
                layer.gdObject.opacity = Float32(Base.max((0 % Int32), Base.min((255 % Int32), opacity)))
                AllBinary.updateGDObject(layer, this.util.globalsGameTickTimeDelayHelper.timeDelta)
                nothing
            elseif selector == "ScalableCapability::ScalableBehavior::SetValue"
                local scale::Float32 = Float32(AllBinary.adjusted(this, layer.gdObject.scaleX, (2 % Int32)))
                layer.gdObject.scaleX = scale
                layer.gdObject.scaleY = scale
                AllBinary.setScalable(layer)
                AllBinary.updateGDObject(layer, this.util.globalsGameTickTimeDelayHelper.timeDelta)
                nothing
            elseif selector == "Rotate"
                AllBinary.rotate(this.state.eventForces, layer, jMul(AllBinary.n(this, (1 % Int32)), AllBinary.TimeDelta(this.util)))
                nothing
            elseif selector == "ChangeDirection" || selector == "SetAngle"
                local delta::Float64 = AllBinary.n(this, (2 % Int32))
                local previous::Int16 = AllBinary.Angle(layer.gdObject)
                AllBinary.setAngle(layer.gdObject, (jToInt32(((("+" == AllBinary.p(this, (1 % Int32))) ? Float64(previous) + delta : (("-" == AllBinary.p(this, (1 % Int32))) ? Float64(previous) - delta : delta)))) % Int16), layer)
                nothing
            elseif selector == "Arreter" || selector == "ClearForces"
                AllBinary.stop(this.state.eventForces, layer)
                nothing
            elseif selector == "SetStringObjectVariable"
                local prefix = (("+" == AllBinary.p(this, (2 % Int32))) && AllBinary.has(this.variables, layer.gdObject, AllBinary.p(this, (1 % Int32))) ? AllBinary.toString(AllBinary.get(this.variables, layer.gdObject, AllBinary.p(this, (1 % Int32)))) : "")
                AllBinary.set(this.variables, layer.gdObject, AllBinary.p(this, (1 % Int32)), jstr(prefix) * jstr(AllBinary.s(this, (3 % Int32))))
                nothing
            elseif selector == "CancellableDraggable::CancellableDraggable::CancelLastDragging" || selector == "CancellableDraggable::CancellableDraggable::CancelLastDraggingS"
                if AllBinary.size(this.selection) == (1 % Int32) || AllBinary.dropped(this.state, layer)
                    local milliseconds::Float64 = AllBinary.n(this, (2 % Int32)) * Float64(((jEndsWith(this.type__pGDInstruction, "DraggingS") ? (1000 % Int32) : (1 % Int32))))
                    AllBinary.cancelDrag(this.state, layer, jMath_round(milliseconds), AllBinary.s(this, (3 % Int32)))
                end
                nothing
            elseif selector == "Sticker::Sticker::Unstick"
                AllBinary.unstick(this.state, layer)
                nothing
            elseif selector == "Sticker::Sticker::Stick"
                local bases = AllBinary.newArrayList()
                AllBinary.collect(this, AllBinary.p(this, (2 % Int32)), bases)
                if !AllBinary.isEmpty(bases)
                    local base = AllBinary.sourceLayer(this, bases)
                    if jArrayLength(this.instanceFilters) > (0 % Int32) && AllBinary.size(bases) > (1 % Int32)
                        for candidate in jIterable(bases)
                            if AllBinary.intersects(GDInstruction, layer, candidate)
                                base = candidate
                                break
                            end
                        end
                    end
                    AllBinary.stick(this.state, layer, base)
                end
                nothing
            elseif selector == "SetObjectVariableAsBoolean" || selector == "SetBooleanObjectVariable"
                if jEqualsIgnoreCase("Toggle", AllBinary.p(this, (2 % Int32)))
                    AllBinary.toggle(this, layer.gdObject, AllBinary.p(this, (1 % Int32)))
                else
                    AllBinary.set(this.variables, layer.gdObject, AllBinary.p(this, (1 % Int32)), (AllBinary.p(this, (2 % Int32)) == "true") || ("yes" == AllBinary.p(this, (2 % Int32))))
                end
                nothing
            elseif selector == "ToggleObjectVariableAsBoolean"
                AllBinary.toggle(this, layer.gdObject, AllBinary.p(this, (1 % Int32)))
                nothing
            elseif selector == "PushStringToObjectVariable"
                AllBinary.pushString(this.variables, layer.gdObject, AllBinary.p(this, (1 % Int32)), AllBinary.s(this, (2 % Int32)))
                nothing
            elseif selector == "ObjectVariableRemoveAt"
                AllBinary.resize(this.variables, layer.gdObject, AllBinary.p(this, (1 % Int32)), (jToInt32(AllBinary.n(this, (2 % Int32))) % Int32), (0 % Int32), false)
                nothing
            elseif selector == "PushNumberToObjectVariable"
                AllBinary.resize(this.variables, layer.gdObject, AllBinary.p(this, (1 % Int32)), (0 % Int32), AllBinary.n(this, (2 % Int32)), true)
                nothing
            else
                local effect = AllBinary.s(this, (1 % Int32))
                if !AllBinary.hasEffect(layer.gdObject, effect)
                    return
                end
                local effects = AllBinary.effects(this.state, layer)
                if (this.type__pGDInstruction == "EnableEffect")
                    AllBinary.put(effects, effect, jstr(("yes" == AllBinary.p(this, (2 % Int32))) || ("oui" == AllBinary.p(this, (2 % Int32)))))
                else
                    AllBinary.put(effects, jstr(jstr(effect) * jstr("/")) * jstr(AllBinary.s(this, (2 % Int32))), ((this.type__pGDInstruction == "SetEffectDoubleParameter") ? jstr(AllBinary.n(this, (3 % Int32))) : AllBinary.s(this, (3 % Int32))))
                end
                AllBinary.applyEffectColor(this, layer, effect, effects)
            end
            @label jEnd142
        end
        nothing
end


function tintColor(::Type{GDInstruction}, color)
        initializeJavaClass(GDInstruction)
        if jLength(color) == (7 % Int32) && jStartsWith(color, "#")
            return jAs(Int32, (0xff000000 % Int32) | jParseInteger(Int32, jSubstring(color, (1 % Int32)), (16 % Int32)))
        end
        local first::Int32 = jIndexOf(color, UInt16(';'))
        local last::Int32 = jLastIndexOf(color, UInt16(';'))
        if first < (1 % Int32) || last <= first
            throw(jNewException("NumberFormatException", color))
        end
        return jAs(Int32, AllBinary.getARGB(AllBinary.getInstance(BasicColorUtil), (255 % Int32), jParseInteger(Int32, jTrim(jSubstring(color, (0 % Int32), first))), jParseInteger(Int32, jTrim(jSubstring(color, first + (1 % Int32), last))), jParseInteger(Int32, jTrim(jSubstring(color, last + (1 % Int32))))))
end


function applyEffectColor(this::GDInstruction, layer::jOverloadType(:GDGameLayer), effect, effects::jOverloadType(:HashMap))
        local color = AllBinary.getOrDefault(effects, jstr(effect) * jstr("/color"), "")
        if ("false" == AllBinary.get(effects, effect))
            if (effect == AllBinary.get(effects, "/activeColor")) && AllBinary.containsKey(this.state.originalColors, layer)
                let jO = layer.gdObject; jO.basicColor = AllBinary.remove(this.state.originalColors, layer); end
                AllBinary.setBasicColor(layer, layer.gdObject.basicColor)
                AllBinary.remove(effects, "/activeColor")
            end
            return
        end
        if Base.isempty(color)
            return
        end
        local argb::Int32 = Int32(0)
        try
            argb = AllBinary.tintColor(GDInstruction, color)
        catch jError
            local jE = jCaught(jError)
            if jCatches(jE, :NumberFormatException)
            return
            else
                rethrow()
            end
        end
        if !AllBinary.containsKey(this.state.originalColors, layer)
            AllBinary.put(this.state.originalColors, layer, layer.gdObject.basicColor)
        end
        AllBinary.put(effects, "/activeColor", effect)
        let jO = layer.gdObject; jO.basicColor = AllBinary.getAndOrCreate(AllBinary.getInstance(SmallBasicColorCacheFactory), argb); end
        AllBinary.setBasicColor(layer, layer.gdObject.basicColor)
        nothing
end


function clamp(::Type{GDInstruction}, offset, min, max, size)
        initializeJavaClass(GDInstruction)
        offset = jAs(Int32, offset)
        min = jAs(Int32, min)
        max = jAs(Int32, max)
        size = jAs(Int32, size)
        if max - min < size
            return min + jDivide((max - min - size), (2 % Int32))
        end
        return jAs(Int32, Base.max(min, Base.min(offset, max - size)))
end


function expressionProperty(this::GDInstruction, anyType::jOverloadType(:GDObject), name)
        if ("ClampCamera" == this.type__pGDInstruction) || ("SetCameraCenterX" == this.type__pGDInstruction) || ("SetCameraCenterY" == this.type__pGDInstruction)
            if ("X" == name)
                return jAs(Float64, jSub(jAdd(AllBinary.X(anyType), AllBinary.cameraLeft(this.state, anyType.gdLayerName)), AllBinary.projectedOrigin(this.state, anyType.gdLayerName, true)))
            end
            if ("Y" == name)
                return jAs(Float64, jSub(jAdd(AllBinary.Y(anyType), AllBinary.cameraTop(this.state, anyType.gdLayerName)), AllBinary.projectedOrigin(this.state, anyType.gdLayerName, false)))
            end
        end
        return jAs(Float64, jSuperInvoke(AllBinary.expressionProperty, GDInstructionOperands, this, anyType, name))
end


function pickedViewLayer(this::GDInstruction)
        for layer in jIterable(this.context)
            if layer !== nothing && AllBinary.contains(this.selection, layer)
                return layer
            end
        end
        return AllBinary.get(this.selection, (0 % Int32))
end


function clampCamera(this::GDInstruction)
        local name = AllBinary.s(this, (5 % Int32))
        local width::Int32 = AllBinary.SceneWindowWidth(this.util)
        local height::Int32 = AllBinary.SceneWindowHeight(this.util)
        local zoom::Float64 = AllBinary.cameraZoom(this.state, name)
        local visibleWidth::Int32 = Base.max((1 % Int32), jNarrow(Int32, jMath_round(jDivide(Float64(width), zoom))))
        local visibleHeight::Int32 = Base.max((1 % Int32), jNarrow(Int32, jMath_round(jDivide(Float64(height), zoom))))
        local dx::Int32 = jDivide((width - visibleWidth), (2 % Int32))
        local dy::Int32 = jDivide((height - visibleHeight), (2 % Int32))
        local left::Int32 = (jToInt32(AllBinary.n(this, (1 % Int32))) % Int32) - dx
        local top::Int32 = (jToInt32(AllBinary.n(this, (2 % Int32))) % Int32) - dy
        local right::Int32 = (jToInt32(AllBinary.n(this, (3 % Int32))) % Int32) - dx
        local bottom::Int32 = (jToInt32(AllBinary.n(this, (4 % Int32))) % Int32) - dy
        AllBinary.limitFollow(this.state, name, left, top, right, bottom, visibleWidth, visibleHeight)
        AllBinary.setCameraOrigin(this, name, AllBinary.clamp(GDInstruction, AllBinary.cameraLeft(this.state, name), left, right, visibleWidth), AllBinary.clamp(GDInstruction, AllBinary.cameraTop(this.state, name), top, bottom, visibleHeight))
        nothing
end


function moveCamera(this::GDInstruction, horizontal)
        local name = AllBinary.s(this, (3 % Int32))
        local left::Int32 = AllBinary.cameraLeft(this.state, name)
        local top::Int32 = AllBinary.cameraTop(this.state, name)
        local halfSize::Int32 = jDivide(((horizontal ? AllBinary.SceneWindowWidth(this.util) : AllBinary.SceneWindowHeight(this.util))), (2 % Int32))
        local center::Int32 = ((horizontal ? left : top)) + halfSize
        local operand::Float64 = AllBinary.n(this, (2 % Int32))
        local next::Int32 = Int32(0)
        let selector = AllBinary.p(this, (1 % Int32))
            if selector == "+"
                next = (jToInt32((Float64(center) + operand)) % Int32)
                nothing
            elseif selector == "-"
                next = (jToInt32((Float64(center) - operand)) % Int32)
                nothing
            elseif selector == "*"
                next = (jToInt32((Float64(center) * operand)) % Int32)
                nothing
            elseif selector == "/"
                if operand == 0.0
                    return false
                end
                next = (jToInt32((jDivide(Float64(center), operand))) % Int32)
                nothing
            elseif selector == "=" || selector == ""
                next = (jToInt32(operand) % Int32)
                nothing
            else
                throw(jNewException("IllegalArgumentException", jstr("Camera operator ") * jstr(AllBinary.p(this, (1 % Int32)))))
            end
        end
        if this.roomView_pGDInstruction
            AllBinary.centerWorldView(this.state, name, (horizontal ? next - halfSize : left), (horizontal ? top : next - halfSize))
        else
            AllBinary.setCameraOrigin(this, name, (horizontal ? next - halfSize : left), (horizontal ? top : next - halfSize))
        end
        return true
end


function setCameraOrigin(this::GDInstruction, name, nextX, nextY)
        nextX = jAs(Int32, nextX)
        nextY = jAs(Int32, nextY)
        if AllBinary.hasPhysics(this.state) || AllBinary.hasBodies(this.state.platforms)
            AllBinary.centerWorldView(this.state, name, nextX, nextY)
            return
        end
        local deltaX::Int32 = jSub(AllBinary.cameraLeft(this.state, name), nextX)
        local deltaY::Int32 = jSub(AllBinary.cameraTop(this.state, name), nextY)
        if deltaX == (0 % Int32) && deltaY == (0 % Int32)
            return
        end
        local manager = this.state.layerManager
        if manager !== nothing
            let
                local i::Int32 = (0 % Int32)
                while i < AllBinary.getSize(manager)
                if Base.isa(AllBinary.getLayerAt(manager, i), GDGameLayer)
                    local layer = (AllBinary.getLayerAt(manager, i))
                    if (name == layer.gdObject.gdLayerName)
                        AllBinary.setPosition(layer, jAdd(AllBinary.getXP(layer), deltaX), jAdd(AllBinary.getYP(layer), deltaY), AllBinary.getZP(layer))
                        AllBinary.updateGDObject(layer, this.util.globalsGameTickTimeDelayHelper.timeDelta)
                    end
                end
                    i += Int32(1)
                end
            end
        end
        AllBinary.put(this.state.cameraX, name, nextX)
        AllBinary.put(this.state.cameraY, name, nextY)
        nothing
end


function hit(::Type{GDInstruction}, x, y, dx, dy, left, top, right, bottom, far)
        initializeJavaClass(GDInstruction)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        dx = jAs(Float64, dx)
        dy = jAs(Float64, dy)
        left = jAs(Float64, left)
        top = jAs(Float64, top)
        right = jAs(Float64, right)
        bottom = jAs(Float64, bottom)
        local enter::Float64 = 0.0
        local exit::Float64 = 1.0
        if dx == 0.0
            if x < left || x > right
                return jAs(Float64, staticGet_NaN(Double))
            end
        else
            enter = Base.max(enter, jDivide((((dx > 0.0 ? left : right)) - x), dx))
            exit = Base.min(exit, jDivide((((dx > 0.0 ? right : left)) - x), dx))
        end
        if dy == 0.0
            if y < top || y > bottom
                return jAs(Float64, staticGet_NaN(Double))
            end
        else
            enter = Base.max(enter, jDivide((((dy > 0.0 ? top : bottom)) - y), dy))
            exit = Base.min(exit, jDivide((((dy > 0.0 ? bottom : top)) - y), dy))
        end
        return jAs(Float64, (enter > exit ? staticGet_NaN(Double) : (far ? exit : enter)))
end


function boxHit(::Type{GDInstruction}, state::jOverloadType(:GDInstructionState), distance, left, top, right, bottom, z, depth)
        initializeJavaClass(GDInstruction)
        distance = jAs(Float64, distance)
        left = jAs(Float64, left)
        top = jAs(Float64, top)
        right = jAs(Float64, right)
        bottom = jAs(Float64, bottom)
        z = jAs(Float64, z)
        depth = jAs(Float64, depth)
        local dx::Float64 = jMul(state.rayDX, distance)
        local dy::Float64 = jMul(state.rayDY, distance)
        local entry::Float64 = AllBinary.hit(GDInstruction, state.rayX, state.rayY, dx, dy, left, top, right, bottom, false)
        local exit::Float64 = AllBinary.hit(GDInstruction, state.rayX, state.rayY, dx, dy, left, top, right, bottom, true)
        local dz::Float64 = jMul(state.rayDZ, distance)
        if dz == 0.0
            if state.rayZ < z || state.rayZ > z + depth
                return jAs(Float64, staticGet_NaN(Double))
            end
        else
            entry = Base.max(entry, jDivide((jSub(((dz > 0.0 ? z : z + depth)), state.rayZ)), dz))
            exit = Base.min(exit, jDivide((jSub(((dz > 0.0 ? z + depth : z)), state.rayZ)), dz))
        end
        return jAs(Float64, (entry <= exit ? entry * distance : staticGet_NaN(Double)))
end


function castViewRay(this::GDInstruction, picked)
        if !this.state.hasViewRay
            throw(jNewException("IllegalStateException", "Camera view ray unavailable"))
        end
        local range::Float64 = AllBinary.n(this, (2 % Int32))
        if !(range > 0.0)
            return false
        end
        AllBinary.collect(this, AllBinary.p(this, (1 % Int32)), this.selection)
        local best::Int32 = -(1 % Int32)
        local nearest::Float64 = staticGet_POSITIVE_INFINITY(Double)
        let
            local index::Int32 = (0 % Int32)
            while index < AllBinary.size(this.selection)
            local layer = AllBinary.get(this.selection, index)
            if AllBinary.isDestroyed(layer)
                @goto jNext158
            end
            local anyType = layer.gdObject
            if !AllBinary.has(this.variables, anyType, "ProjectionDepth")
                @goto jNext158
            end
            local z::Float64 = AllBinary.doubleValue(((AllBinary.get(this.variables, anyType, "ProjectionZ"))))
            local depth::Float64 = AllBinary.doubleValue(((AllBinary.get(this.variables, anyType, "ProjectionDepth"))))
            local hit::Float64 = AllBinary.boxHit(GDInstruction, this.state, range, AllBinary.X(anyType), AllBinary.Y(anyType), AllBinary.X2(anyType), AllBinary.Y2(anyType), z, depth)
            if hit < nearest
                nearest = hit
                best = index
            end
                @label jNext158
                index += Int32(1)
            end
        end
        if best < (0 % Int32)
            return false
        end
        this.state.intersectionX = jAdd(this.state.rayX, jMul(nearest, this.state.rayDX))
        this.state.intersectionY = jAdd(this.state.rayY, jMul(nearest, this.state.rayDY))
        AllBinary.pick(this, picked, AllBinary.get(this.selection, best))
        return true
end


function withRayMask(this::GDInstruction, name, animation, polygons)
        animation = jAs(Int32, animation)
        local masks = jNewArray(Any, jArrayLength(this.rayMasks_pGDInstruction) + (1 % Int32), nothing)
        jArraycopy(this.rayMasks_pGDInstruction, (0 % Int32), masks, (0 % Int32), jArrayLength(this.rayMasks_pGDInstruction))
        let jA = masks, jI = jArrayLength(this.rayMasks_pGDInstruction); jA[jI + 1] = AllBinary.newRayMask(name, animation, polygons); end
        this.rayMasks_pGDInstruction = masks
        return this
end


function hitPolygon(::Type{GDInstruction}, points, x, y, dx, dy, far)
        initializeJavaClass(GDInstruction)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        dx = jAs(Float64, dx)
        dy = jAs(Float64, dy)
        local best::Float64 = staticGet_NaN(Double)
        let
            local i::Int32 = (0 % Int32)
            while i < jArrayLength(points)
            local next::Int32 = (i + (2 % Int32)) % jArrayLength(points)
            local edgeX::Float64 = points[next + 1] - points[i + 1]
            local edgeY::Float64 = points[next + (1 % Int32) + 1] - points[i + (1 % Int32) + 1]
            local cross::Float64 = dx * edgeY - dy * edgeX
            if Base.abs(cross) < 1e-10
                @goto jNext159
            end
            local px::Float64 = points[i + 1] - x
            local py::Float64 = points[i + (1 % Int32) + 1] - y
            local t::Float64 = jDivide((px * edgeY - py * edgeX), cross)
            local u::Float64 = jDivide((px * dy - py * dx), cross)
            if u < 0.0 || u > 1.0 || t < 0.0 || t > 1.0
                @goto jNext159
            end
            if AllBinary.isNaN(Double, best) || ((far ? t > best : t < best))
                best = t
            end
                @label jNext159
                i += (2 % Int32)
            end
        end
        return best
end


function spriteHit(this::GDInstruction, anyType::jOverloadType(:GDObject), x, y, dx, dy, far)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        dx = jAs(Float64, dx)
        dy = jAs(Float64, dy)
        for mask in jIterable(this.rayMasks_pGDInstruction)
            if !AllBinary.equals(mask.name, anyType.name) || mask.animation != anyType.animation
                continue
            end
            if anyType.scaleX == (0 % Int32) || anyType.scaleY == (0 % Int32)
                return jAs(Float64, staticGet_NaN(Double))
            end
            local originX::Float64 = (anyType.scaleX < (0 % Int32) ? AllBinary.X2(anyType) : AllBinary.X(anyType))
            local originY::Float64 = (anyType.scaleY < (0 % Int32) ? AllBinary.Y2(anyType) : AllBinary.Y(anyType))
            local best::Float64 = staticGet_NaN(Double)
            for polygon in jIterable(mask.polygons)
                local t::Float64 = AllBinary.hitPolygon(GDInstruction, polygon, jDivide((x - originX), anyType.scaleX), jDivide((y - originY), anyType.scaleY), jDivide(dx, anyType.scaleX), jDivide(dy, anyType.scaleY), far)
                if AllBinary.isNaN(Double, best) || ((far ? t > best : t < best))
                    best = t
                end
            end
            return best
        end
        return jAs(Float64, AllBinary.hit(GDInstruction, x, y, dx, dy, AllBinary.X(anyType), AllBinary.Y(anyType), AllBinary.X2(anyType), AllBinary.Y2(anyType), far))
end


function raycast(this::GDInstruction, picked)
        local x::Float64 = AllBinary.n(this, (1 % Int32))
        local y::Float64 = AllBinary.n(this, (2 % Int32))
        local polar::Bool = (this.type__pGDInstruction == "Raycast")
        local first::Float64 = AllBinary.n(this, (3 % Int32))
        local second::Float64 = AllBinary.n(this, (4 % Int32))
        local dx::Float64 = (polar ? jMath_cos(jMath_toRadians(first)) * second : first - x)
        local dy::Float64 = (polar ? jMath_sin(jMath_toRadians(first)) * second : second - y)
        local far::Bool = this.inverted_pGDInstruction
        local best::Float64 = Float64((far ? -(1 % Int32) : (2 % Int32)))
        local found::Int32 = -(1 % Int32)
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(this.selection)
            local anyType = AllBinary.get(this.selection, i).gdObject
            local radians::Float64 = jMath_toRadians((polar ? AllBinary.Angle(anyType) : (0 % Int32)))
            local cos::Float64 = jMath_cos(radians)
            local sin::Float64 = jMath_sin(radians)
            local ox::Float64 = jSub(jAdd(x, jMul(this.originX_pGDInstruction, Base.abs(anyType.scaleX))), AllBinary.CenterX(anyType))
            local oy::Float64 = jSub(jAdd(y, jMul(this.originY_pGDInstruction, Base.abs(anyType.scaleY))), AllBinary.CenterY(anyType))
            local fraction::Float64 = AllBinary.spriteHit(this, anyType, jAdd(jAdd(AllBinary.CenterX(anyType), ox * cos), oy * sin), jSub(jAdd(AllBinary.CenterY(anyType), oy * cos), ox * sin), dx * cos + dy * sin, dy * cos - dx * sin, far)
            if (far ? fraction >= best : fraction <= best)
                best = fraction
                found = i
            end
                i += Int32(1)
            end
        end
        if found < (0 % Int32)
            return false
        end
        AllBinary.set(this.variables, this.scene, AllBinary.p(this, (5 % Int32)), x + best * dx)
        AllBinary.set(this.variables, this.scene, AllBinary.p(this, (6 % Int32)), y + best * dy)
        if this.resultNode_pGDInstruction >= (0 % Int32)
            local hits = AllBinary.picks(this.state, this.resultNode_pGDInstruction)
            for target in jIterable(this.selection)
                AllBinary.consider(hits, target)
            end
            AllBinary.include_(hits, AllBinary.get(this.selection, found))
        end
        AllBinary.pick(this, picked, AllBinary.get(this.selection, found))
        return true
end

mutable struct RayMask <: JObject
    name::Any
    animation::Int32
    polygons::Any
    RayMask() = new(nothing, Int32(0), nothing)
end


function initFieldsRayMask(this::RayMask)
        
        
        
    nothing
end
    

function initRayMask(this::RayMask, name, animation, polygons)
        initFieldsRayMask(this)
            this.name = name
            this.animation = animation
            this.polygons = polygons
        nothing
end

function newRayMask(name, animation, polygons)
    initializeJavaClass(RayMask)
    this = RayMask()
    initRayMask(this, name, animation, polygons)
    this
end

# extends Runnable: Java anonymous class
mutable struct JAnonymous_org_allbinary_game_canvas_GDInstruction_1 <: JObject
    jmethod1::Any
    JAnonymous_org_allbinary_game_canvas_GDInstruction_1() = new()
end
function run(this::JAnonymous_org_allbinary_game_canvas_GDInstruction_1)
    this.jmethod1(this)
end

