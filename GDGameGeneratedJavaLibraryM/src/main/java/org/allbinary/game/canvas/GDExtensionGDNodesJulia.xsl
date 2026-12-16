<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDNodeCommonJulia.xsl" />
    <xsl:template match="/game">
        <xsl:if test="eventsFunctionsExtensions[eventsFunctions or eventsBasedObjects/eventsFunctions]">
            <xsl:message terminate="yes">Unsupported Julia custom event functions.</xsl:message>
        </xsl:if>
        <xsl:call-template name="jl-class">
            <xsl:with-param name="class" select="'GDExtensionGDNodes'" />
            <xsl:with-param name="base" select="'SpecialAnimation'" />
            <xsl:with-param name="imports">
<xsl:text># java-import org.allbinary.animation.special.SpecialAnimation
# java-import org.allbinary.animation.AnimationBehavior
# java-import org.allbinary.input.motion.gesture.MotionGestureInput
# java-import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
</xsl:text>
            </xsl:with-param>
        </xsl:call-template>
<xsl:text>
mod(this::GDExtensionGDNodes, value, divisor) = Base.rem(value, divisor)
round(this::GDExtensionGDNodes, value::Signed) = value
round(this::GDExtensionGDNodes, value::AbstractFloat) = Float32(Base.floor(value + 0.5f0))
GetArgumentAsNumber(this::GDExtensionGDNodes, value) = value

# java-interfaces GDDispatchNode Runnable
# extends GDNode: generated event callback
mutable struct GDDispatchNode &lt;: JObject
    nodeId::Int32
    callback::Any
    game::Any
    util::Any
    pending::Any
    released::Bool
    GDDispatchNode() = new(Int32(0), nothing, nothing, nothing, nothing, true)
end

function newGDDispatchNode(id, callback)
    node = GDDispatchNode()
    jInitBase(:GDNode, node, Int32(id))
    node.nodeId = Int32(id)
    node.callback = callback
    node.game = AllBinary.getInstance(GDGameGlobals)
    node.util = AllBinary.getInstance(GDUtil)
    node.pending = nothing
    node.released = true
    node
end

function process(this::GDDispatchNode)
    AllBinary.processStats(this)
    this.callback(this, :normal, this.game.tempGameLayerArray, Int32(-1), nothing, nothing)
end
function processGD(this::GDDispatchNode, layers)
    AllBinary.processGDStats(this, layers)
    this.callback(this, :selected, layers, Int32(-1), nothing, nothing)
end
function processIndex(this::GDDispatchNode, index)
    AllBinary.processIndexStats(this, index)
    this.callback(this, :indexed, this.game.tempGameLayerArray, index, nothing, nothing)
end
function processMotion(this::GDDispatchNode, gesture::jOverloadType(:MotionGestureEvent), last::jOverloadType(:MotionGestureInput))
    AllBinary.processMotionStats(this, gesture)
    this.callback(this, :motion, this.game.tempGameLayerArray, Int32(-1), gesture, last)
end
function processReleased(this::GDDispatchNode)
    AllBinary.processReleasedStats(this)
    this.callback(this, :release, this.game.tempGameLayerArray, Int32(-1), nothing, nothing)
end
function processCreate(this::GDDispatchNode)
    this.callback(this, :create, this.game.tempGameLayerArray, Int32(-1), nothing, nothing)
end
function processCreateGD(this::GDDispatchNode, layers)
    this.callback(this, :createSelected, layers, Int32(-1), nothing, nothing)
end
function processEnd(this::GDDispatchNode)
    AllBinary.processEndStats(this)
    this.callback(this, :finish, this.game.tempGameLayerArray, Int32(-1), nothing, nothing)
    nothing
end
function run(this::GDDispatchNode)
    this.callback(this, :tick, this.game.tempGameLayerArray, Int32(-1), nothing, nothing)
    nothing
end

function gdInvoke(child, mode, layers, idx, gesture, last)
    if mode === :selected
        return AllBinary.processGD(child, layers)
    elseif mode === :indexed
        return AllBinary.processIndex(child, idx)
    elseif mode === :release
        return AllBinary.processReleased(child)
    elseif mode === :motion
        return AllBinary.processMotion(child, gesture, last)
    end
    AllBinary.process(child)
end
</xsl:text>
    </xsl:template>
</xsl:stylesheet>