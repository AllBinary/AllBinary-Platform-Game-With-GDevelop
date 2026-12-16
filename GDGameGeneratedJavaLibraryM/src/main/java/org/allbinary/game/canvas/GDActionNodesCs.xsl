<?xml version="1.0" encoding="UTF-8"?>
<!--
AllBinary Open License Version 1
Copyright (c) 2022 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />
    <xsl:param name="GD_CURRENT_INDEX" select="0" />
    <xsl:param name="GD_NODE_IDS" />
    <xsl:param name="external" select="false()" />

    <xsl:template match="/game">
        <xsl:for-each select="layouts[position() = number($GD_CURRENT_INDEX) + 1]">
            <xsl:variable name="layoutName" select="name" />
            <xsl:variable name="layoutIndex" select="number($GD_CURRENT_INDEX)" />
            <xsl:variable name="firstNode" select="substring-before(substring-after($GD_NODE_IDS, ','), ',')" />
            <xsl:variable name="partition" select="floor((number($firstNode) mod 10) div 5)" />
            <xsl:variable name="prefix"><xsl:if test="$external">External</xsl:if></xsl:variable>
            <xsl:variable name="className" select="concat('GD', $layoutIndex, $prefix, 'Action', $partition, 'GDNodes')" />
<xsl:text>// Generated Code Do Not Modify
using System;
using org.allbinary.canvas;
using org.allbinary.game;
using org.allbinary.game.canvas;
using org.allbinary.game.layer;
using org.allbinary.game.layer.special;
using org.allbinary.game.layout;
using org.allbinary.graphics.canvas.transition.progress;
using org.allbinary.graphics.displayable;
using org.allbinary.input.motion.gesture;
using org.allbinary.input.motion.gesture.observer;
using org.allbinary.logic;
using org.allbinary.media.audio;
using org.allbinary.thread;
using org.allbinary.time;
using org.allbinary.util;

namespace org.allbinary.game.canvas.node.action;

public class </xsl:text><xsl:value-of select="$className" /><xsl:text>
{
    private static object instance = NullUtil.getInstance().NULL_OBJECT;

    public static </xsl:text><xsl:value-of select="$className" /><xsl:text> getInstance()
    {
        if (instance == NullUtil.getInstance().NULL_OBJECT)
        {
            instance = new </xsl:text><xsl:value-of select="$className" /><xsl:text>();
        }
        return (</xsl:text><xsl:value-of select="$className" /><xsl:text>) instance;
    }

</xsl:text>
            <xsl:choose>
                <xsl:when test="$external">
                    <xsl:apply-templates select="../externalEvents[associatedLayout = $layoutName]/events" mode="actions">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex" />
                    </xsl:apply-templates>
                    <xsl:apply-templates select="../externalLayouts[associatedLayout = $layoutName]/events" mode="actions">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex" />
                    </xsl:apply-templates>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:apply-templates select="events" mode="actions">
                        <xsl:with-param name="layoutIndex" select="$layoutIndex" />
                    </xsl:apply-templates>
                </xsl:otherwise>
            </xsl:choose>
<xsl:text>}
</xsl:text>
        </xsl:for-each>
    </xsl:template>

    <xsl:template match="events" mode="actions">
        <xsl:param name="layoutIndex" />
        <xsl:for-each select="actions">
            <xsl:variable name="nodeId" select="number(substring(generate-id(), 2)) - 65536" />
            <xsl:if test="contains($GD_NODE_IDS, concat(',', $nodeId, ','))">
                <xsl:call-template name="emit-action">
                    <xsl:with-param name="layoutIndex" select="$layoutIndex" />
                    <xsl:with-param name="nodeId" select="$nodeId" />
                </xsl:call-template>
            </xsl:if>
        </xsl:for-each>
        <xsl:apply-templates select="events" mode="actions">
            <xsl:with-param name="layoutIndex" select="$layoutIndex" />
        </xsl:apply-templates>
    </xsl:template>

    <xsl:template name="emit-action">
        <xsl:param name="layoutIndex" />
        <xsl:param name="nodeId" />
        <xsl:variable name="type" select="type/value" />
        <xsl:variable name="className" select="concat('GD', $nodeId, 'GDNode')" />
<xsl:text>    public readonly </xsl:text><xsl:value-of select="$className" /><xsl:text> NODE_</xsl:text><xsl:value-of select="$nodeId" />
<xsl:text> = new </xsl:text><xsl:value-of select="$className" /><xsl:text>();

    public class </xsl:text><xsl:value-of select="$className" /><xsl:text> : GDNode
    {
        public </xsl:text><xsl:value-of select="$className" /><xsl:text>() : base(</xsl:text><xsl:value-of select="$nodeId" /><xsl:text>) { }

        private const string ActionDescription = "</xsl:text><xsl:value-of select="$type" /><xsl:text> action node </xsl:text>
        <xsl:value-of select="$nodeId" /><xsl:text>";
</xsl:text>
        <xsl:choose>
            <xsl:when test="$type = 'Scene'">
                <xsl:call-template name="scene-action" />
            </xsl:when>
            <xsl:when test="$type = 'ModVarGlobal' or $type = 'ModVarScene' or $type = 'SetNumberVariable' or $type = 'ModVarGlobalTxt'">
                <xsl:call-template name="variable-action">
                    <xsl:with-param name="layoutIndex" select="$layoutIndex" />
                </xsl:call-template>
            </xsl:when>
            <xsl:when test="$type = 'Create' or $type = 'Delete'">
                <xsl:call-template name="lifecycle-action">
                    <xsl:with-param name="layoutIndex" select="$layoutIndex" />
                </xsl:call-template>
            </xsl:when>
            <xsl:when test="$type = 'BuiltinExternalLayouts::CreateObjectsFromExternalLayout'">
                <xsl:variable name="externalName" select="translate(parameters[2], '&quot;', '')" />
                <xsl:if test="not(/game/externalLayouts[name = $externalName]) or parameters[3] != '0' or parameters[4] != '0' or parameters[5] != '1'">
                    <xsl:message terminate="yes">Unsupported external layout or transform <xsl:value-of select="$externalName" />.</xsl:message>
                </xsl:if>
        public override bool process()
        {
            base.processStats();
            var layouts = GD<xsl:value-of select="$layoutIndex" />SpecialAnimationExternalLayoutGDNodes.getInstance();
            for (int i = 0; i &lt; layouts.layoutNameList.size(); i++)
            {
                if ((string) layouts.layoutNameList.get(i) != "<xsl:value-of select="$externalName" />") continue;
                ((GDNode) layouts.layoutGDNodeList.get(i)).process();
                return true;
            }
            throw new InvalidOperationException(ActionDescription);
        }

        public override bool processGD(GDGameLayer[] gameLayerArray)
        {
            base.processGDStats(gameLayerArray);
            return this.process();
        }
            </xsl:when>
            <xsl:when test="$type = 'ResizableCapability::ResizableBehavior::SetSize' or $type = 'ScalableCapability::ScalableBehavior::SetValue' or $type = 'SetX' or $type = 'SetY' or $type = 'MettreX' or $type = 'MettreY'">
                <xsl:call-template name="position-action">
                    <xsl:with-param name="layoutIndex" select="$layoutIndex" />
                </xsl:call-template>
            </xsl:when>
            <xsl:when test="$type = 'ResetTimer' or $type = 'HideLayer' or $type = 'ShowLayer'">
                <xsl:call-template name="clock-or-layer-action">
                    <xsl:with-param name="layoutIndex" select="$layoutIndex" />
                </xsl:call-template>
            </xsl:when>
            <xsl:when test="$type = 'Hide' or $type = 'Show' or $type = 'TextObject::String'">
                <xsl:call-template name="layer-property-action">
                    <xsl:with-param name="layoutIndex" select="$layoutIndex" />
                </xsl:call-template>
            </xsl:when>
            <xsl:when test="$type = 'PlaySoundOnChannel' or $type = 'PlaySoundCanal'">
                <xsl:call-template name="channel-sound-action">
                    <xsl:with-param name="layoutIndex" select="$layoutIndex" />
                </xsl:call-template>
            </xsl:when>
            <xsl:otherwise>
                <xsl:message terminate="yes">Unsupported direct C# action <xsl:value-of select="$type" /> at node <xsl:value-of select="$nodeId" />.</xsl:message>
            </xsl:otherwise>
        </xsl:choose>
<xsl:text>
        public override bool processMotion(MotionGestureEvent motionGestureEvent, MotionGestureInput lastMotionGestureInput)
        {
            base.processMotionStats(motionGestureEvent);
            return this.process();
        }

        public override void processGDGameLayer(GDGameLayer gameLayer, int x, int y)
        {
            this.processGDObject(gameLayer.gdObject, x, y);
        }

        public override void processGDObject(GDObject gdObject, int x, int y)
        {
</xsl:text>
        <xsl:choose>
            <xsl:when test="$type = 'SetX' or $type = 'MettreX'"><xsl:text>            gdObject.setX(x);
</xsl:text></xsl:when>
            <xsl:when test="$type = 'SetY' or $type = 'MettreY'"><xsl:text>            gdObject.setY(y);
</xsl:text></xsl:when>
            <xsl:otherwise><xsl:text>            throw new SystemException();
</xsl:text></xsl:otherwise>
        </xsl:choose>
<xsl:text>        }
    }

</xsl:text>
    </xsl:template>

    <xsl:template name="scene-action">
        <xsl:variable name="sceneName" select="translate(parameters[2], '&quot;', '')" />
        <xsl:if test="not(/game/layouts[name = $sceneName])">
            <xsl:message terminate="yes">Unknown scene in direct C# Scene action: <xsl:value-of select="$sceneName" />.</xsl:message>
        </xsl:if>
        <xsl:variable name="layoutCommand">
            <xsl:call-template name="upper-case">
                <xsl:with-param name="text" select="translate($sceneName, ' ', '_')" />
            </xsl:call-template>
        </xsl:variable>
<xsl:text>
        private readonly GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();
        private readonly GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
        private readonly GDStrings gdStrings = GDStrings.getInstance();

        public override bool process()
        {
            base.processStats();
            try
            {
                bool inputOnNewScene = this.gameGlobalsFactory.newDisplaybleTime > this.gameTickTimeDelayHelper.startTime - 250;
                if (this.gameGlobalsFactory.newCanvas)
                {
                    this.logUtil.putF(this.gdStrings.CANVAS_NEW + ActionDescription, this, this.commonStrings.PROCESS);
                }
                else if (inputOnNewScene)
                {
                    this.logUtil.putF(this.gdStrings.SCENE_NEW + ActionDescription, this, this.commonStrings.PROCESS);
                }
                else
                {
                    this.logUtil.putF(ActionDescription, this, this.commonStrings.PROCESS);
                    PathFindingThreadPool.getInstance().clear();
                    ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
                    MyCanvas abCanvas = (MyCanvas) abToGBUtil.abCanvas;
                    abCanvas.getCustomCommandListener().commandAction(
                        GDGameCommandFactory.getInstance().</xsl:text><xsl:value-of select="$layoutCommand" /><xsl:text>_GD_LAYOUT,
                        ProgressCanvasFactory.getInstance());
                }
            }
            catch (Exception e)
            {
                this.logUtil.put(this.commonStrings.EXCEPTION_LABEL + ActionDescription, this, this.commonStrings.PROCESS, e);
            }
            return true;
        }

        public override bool processGD(GDGameLayer[] gameLayerArray)
        {
            base.processGDStats(gameLayerArray);
            return this.process();
        }
</xsl:text>
    </xsl:template>

    <xsl:template name="variable-action">
        <xsl:param name="layoutIndex" />
        <xsl:variable name="type" select="type/value" />
        <xsl:variable name="name" select="parameters[1]" />
        <xsl:variable name="operator" select="parameters[2]" />
        <xsl:variable name="expression" select="parameters[3]" />
        <xsl:variable name="layout" select="/game/layouts[number($layoutIndex) + 1]" />
        <xsl:variable name="isSceneVariable" select="$type = 'ModVarScene' or ($type = 'SetNumberVariable' and $layout/variables[name = $name])" />
        <xsl:if test="($isSceneVariable and not($layout/variables[name = $name])) or (not($isSceneVariable) and not(/game/variables[name = $name]))">
            <xsl:message terminate="yes">Unsupported variable target in direct C# action: <xsl:value-of select="$name" />.</xsl:message>
        </xsl:if>
        <xsl:variable name="assignment">
            <xsl:choose>
                <xsl:when test="$operator = '=' or $operator = '+' or $operator = '-' or $operator = '*' or $operator = '/'">
                    <xsl:if test="$operator != '='"><xsl:value-of select="$operator" /></xsl:if><xsl:text>=</xsl:text>
                </xsl:when>
                <xsl:otherwise><xsl:message terminate="yes">Unsupported direct C# variable operator: <xsl:value-of select="$operator" />.</xsl:message></xsl:otherwise>
            </xsl:choose>
        </xsl:variable>
        <xsl:call-template name="action-globals">
            <xsl:with-param name="layoutIndex" select="$layoutIndex" />
        </xsl:call-template>
<xsl:text>        private readonly GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

        private void apply()
        {
            this.</xsl:text>
        <xsl:choose>
            <xsl:when test="$isSceneVariable"><xsl:text>globals.</xsl:text></xsl:when>
            <xsl:otherwise><xsl:text>gameGlobals.</xsl:text></xsl:otherwise>
        </xsl:choose>
        <xsl:value-of select="$name" /><xsl:text> </xsl:text><xsl:value-of select="$assignment" /><xsl:text> </xsl:text>
        <xsl:choose>
            <xsl:when test="$expression = 'Time(&quot;timestamp&quot;)' or $expression = 'this.gdUtil.Time(&quot;timestamp&quot;)' or $expression = 'gameTickTimeDelayHelper.startTime'">
                <xsl:text>this.gameTickTimeDelayHelper.startTime</xsl:text>
            </xsl:when>
            <xsl:when test="$type = 'ModVarGlobalTxt' and starts-with($expression, '&quot;') and substring($expression, string-length($expression)) = '&quot;'">
                <xsl:value-of select="$expression" />
            </xsl:when>
            <xsl:otherwise>
                <xsl:call-template name="action-expression"><xsl:with-param name="value" select="$expression" /></xsl:call-template>
            </xsl:otherwise>
        </xsl:choose>
<xsl:text>;
        }

        public override bool process()
        {
            base.processStats();
            this.apply();
            return true;
        }

        public override bool processGD(GDGameLayer[] gameLayerArray)
        {
            try
            {
                this.apply();
            }
            catch (Exception e)
            {
                this.logUtil.put(this.commonStrings.EXCEPTION_LABEL + ActionDescription, this, this.commonStrings.PROCESS, e);
            }
            return true;
        }
</xsl:text>
    </xsl:template>

    <xsl:template name="action-globals">
        <xsl:param name="layoutIndex" />
<xsl:text>
        private readonly GDUtil gdUtil = GDUtil.getInstance();
        private readonly GDGameGlobals gameGlobals = GDGameGlobals.getInstance();
        private readonly GD</xsl:text><xsl:value-of select="$layoutIndex" /><xsl:text>SpecialAnimationGlobals globals =
            GD</xsl:text><xsl:value-of select="$layoutIndex" /><xsl:text>SpecialAnimationGlobals.getInstance();
</xsl:text>
    </xsl:template>

    <xsl:template name="position-action">
        <xsl:param name="layoutIndex" />
        <xsl:variable name="layout" select="/game/layouts[number($layoutIndex) + 1]" />
        <xsl:variable name="objectName" select="parameters[1]" />
        <xsl:if test="not($layout/objects[name = $objectName]) or ancestor::events[(type = 'BuiltinCommonInstructions::ForEach' and object != $objectName) or conditions[type/value = 'CollisionNP' or type/value = 'Distance' or type/value = 'LinkedObjects::PickObjectsLinkedTo']] or ../actions[(type/value = 'Create' or type/value = 'CreateByName') and parameters[2] = $objectName]">
            <xsl:message terminate="yes">Unsupported directly positioned object or event selection: <xsl:value-of select="$objectName" />.</xsl:message>
        </xsl:if>
        <xsl:variable name="size" select="type/value = 'ResizableCapability::ResizableBehavior::SetSize'" />
        <xsl:variable name="scale" select="type/value = 'ScalableCapability::ScalableBehavior::SetValue'" />
        <xsl:if test="not($size or ($scale and parameters[3] = '=') or parameters[2] = '=' or parameters[2] = '+' or parameters[2] = '-')">
            <xsl:message terminate="yes">Unsupported direct C# position operator: <xsl:value-of select="parameters[2]" />.</xsl:message>
        </xsl:if>
        <xsl:variable name="axis">
            <xsl:choose>
                <xsl:when test="type/value = 'SetX' or type/value = 'MettreX'"><xsl:text>X</xsl:text></xsl:when>
                <xsl:otherwise><xsl:text>Y</xsl:text></xsl:otherwise>
            </xsl:choose>
        </xsl:variable>
        <xsl:call-template name="action-globals">
            <xsl:with-param name="layoutIndex" select="$layoutIndex" />
        </xsl:call-template>
<xsl:text>
        private void apply(GDGameLayer gameLayer)
        {
            GD</xsl:text><xsl:value-of select="$layoutIndex" /><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$objectName" />
        <xsl:text> </xsl:text><xsl:value-of select="$objectName" /><xsl:text> =
                (GD</xsl:text><xsl:value-of select="$layoutIndex" /><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$objectName" /><xsl:text>) gameLayer.gdObject;
</xsl:text>
        <xsl:choose>
            <xsl:when test="$size">
<xsl:text>            gameLayer.gdObject.updateSize(</xsl:text>
                <xsl:call-template name="action-expression"><xsl:with-param name="value" select="parameters[3]" /></xsl:call-template>
                <xsl:text>, </xsl:text>
                <xsl:call-template name="action-expression"><xsl:with-param name="value" select="parameters[4]" /></xsl:call-template>
<xsl:text>);
            gameLayer.updateSize();
</xsl:text>
            </xsl:when>
            <xsl:when test="$scale">
<xsl:text>            gameLayer.gdObject.scaleX = gameLayer.gdObject.scaleY = (float) (</xsl:text>
                <xsl:call-template name="action-expression"><xsl:with-param name="value" select="parameters[4]" /></xsl:call-template>
<xsl:text>);
</xsl:text>
            </xsl:when>
            <xsl:otherwise>
<xsl:text>            </xsl:text><xsl:value-of select="$objectName" /><xsl:text>.set</xsl:text><xsl:value-of select="$axis" /><xsl:text>(</xsl:text>
        <xsl:if test="parameters[2] != '='">
            <xsl:value-of select="$objectName" /><xsl:text>.</xsl:text><xsl:value-of select="translate($axis, 'XY', 'xy')" />
            <xsl:text>P </xsl:text><xsl:value-of select="parameters[2]" /><xsl:text> </xsl:text>
        </xsl:if>
        <xsl:call-template name="action-expression">
            <xsl:with-param name="value" select="parameters[3]" />
            <xsl:with-param name="objectName" select="$objectName" />
        </xsl:call-template>
<xsl:text>);
            gameLayer.updatePosition();
</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
        <xsl:if test="$size or $scale">
<xsl:text>            gameLayer.setScalable();
            gameLayer.updateGDObject(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
</xsl:text>
        </xsl:if>
<xsl:text>        }

        public override bool processIndex(int index)
        {
            this.apply((GDGameLayer) this.globals.</xsl:text><xsl:value-of select="$objectName" /><xsl:text>GDGameLayerList.get(index));
            return true;
        }

        public override bool process()
        {
            try
            {
                BasicArrayList list = this.globals.</xsl:text><xsl:value-of select="$objectName" /><xsl:text>GDGameLayerList;
                int size = list.size();
                for (int index = 0; index &lt; size; index++)
                {
                    this.apply((GDGameLayer) list.get(index));
                }
            }
            catch (Exception e)
            {
                this.logUtil.put(this.commonStrings.EXCEPTION_LABEL + ActionDescription, this, this.commonStrings.PROCESS, e);
            }
            return true;
        }

        public override bool processGD(GDGameLayer[] gameLayerArray)
        {
            try
            {
</xsl:text>
        <xsl:choose>
            <xsl:when test="ancestor::events[type = 'BuiltinCommonInstructions::ForEach' and object = $objectName]">
<xsl:text>                this.apply(gameLayerArray[</xsl:text>
                <xsl:call-template name="object-slot"><xsl:with-param name="layout" select="$layout" /><xsl:with-param name="name" select="$objectName" /></xsl:call-template>
<xsl:text>]);
</xsl:text>
            </xsl:when>
            <xsl:otherwise><xsl:text>                BasicArrayList list = this.globals.</xsl:text><xsl:value-of select="$objectName" /><xsl:text>GDGameLayerList;
                if (list.size() == 0)
                {
                    return false;
                }
                this.apply((GDGameLayer) list.get(0));
</xsl:text></xsl:otherwise></xsl:choose><xsl:text>            }
            catch (Exception e)
            {
                this.logUtil.put(this.commonStrings.EXCEPTION_LABEL + ActionDescription, this, this.commonStrings.PROCESS, e);
            }
            return true;
        }
</xsl:text>
    </xsl:template>

    <xsl:template name="clock-or-layer-action">
        <xsl:param name="layoutIndex" />
        <xsl:variable name="timer" select="translate(parameters[2], '&quot;', '')" />
        <xsl:if test="type/value = 'ResetTimer' and $timer = ''">
            <xsl:message terminate="yes">Direct C# ResetTimer requires a timer name.</xsl:message>
        </xsl:if>
        <xsl:if test="type/value = 'ResetTimer'">
            <xsl:call-template name="action-globals">
                <xsl:with-param name="layoutIndex" select="$layoutIndex" />
            </xsl:call-template>
        </xsl:if>
<xsl:text>
        public override bool process()
        {
            base.processStats();
</xsl:text>
        <xsl:choose>
            <xsl:when test="type/value = 'ResetTimer'">
                <xsl:text>            this.globals.</xsl:text><xsl:value-of select="$timer" /><xsl:text>TimeDelayHelper.setStartTime(this.gdUtil.globalsGameTickTimeDelayHelper.lastStartTime);
</xsl:text>
            </xsl:when>
            <xsl:otherwise>
                <xsl:text>            // Scene layer visibility records action statistics, as in the Java generator.
</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
<xsl:text>            return true;
        }
</xsl:text>
        <xsl:if test="type/value = 'ResetTimer'">
<xsl:text>
        public override bool processIndex(int index)
        {
            return this.process();
        }
</xsl:text>
        </xsl:if>
<xsl:text>
        public override bool processGD(GDGameLayer[] gameLayerArray)
        {
            base.processGDStats(gameLayerArray);
            try
            {
                return this.process();
            }
            catch (Exception e)
            {
                this.logUtil.put(this.commonStrings.EXCEPTION_LABEL + ActionDescription, this, this.commonStrings.PROCESS, e);
                return true;
            }
        }
</xsl:text>
    </xsl:template>

    <xsl:template name="layer-property-action">
        <xsl:param name="layoutIndex" />
        <xsl:variable name="objectName" select="parameters[1]" />
        <xsl:variable name="layout" select="/game/layouts[number($layoutIndex) + 1]" />
        <xsl:variable name="type" select="type/value" />
        <xsl:if test="not($layout/objects[name = $objectName]) or ancestor::events[(type = 'BuiltinCommonInstructions::ForEach' and object != $objectName) or conditions[type/value = 'CollisionNP' or type/value = 'Distance' or type/value = 'LinkedObjects::PickObjectsLinkedTo']]">
            <xsl:message terminate="yes">Unsupported direct C# layer property selection: <xsl:value-of select="$objectName" />.</xsl:message>
        </xsl:if>
        <xsl:if test="$type = 'TextObject::String' and parameters[2] != '='">
            <xsl:message terminate="yes">Unsupported direct C# text operator: <xsl:value-of select="parameters[2]" />.</xsl:message>
        </xsl:if>
        <xsl:call-template name="action-globals"><xsl:with-param name="layoutIndex" select="$layoutIndex" /></xsl:call-template>
<xsl:text>
        private void apply(GDGameLayer gameLayer)
        {
</xsl:text>
        <xsl:choose>
            <xsl:when test="$type = 'TextObject::String'">
                <xsl:text>            gameLayer.setText(</xsl:text>
                <xsl:choose>
                    <xsl:when test="starts-with(parameters[3], '&quot;') and substring(parameters[3], string-length(parameters[3])) = '&quot;'">
                        <xsl:value-of select="parameters[3]" />
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:call-template name="action-expression"><xsl:with-param name="value" select="parameters[3]" /></xsl:call-template>
                    </xsl:otherwise>
                </xsl:choose>
                <xsl:text>);
</xsl:text>
            </xsl:when>
            <xsl:when test="$type = 'Show'"><xsl:text>            gameLayer.setVisible(true);
</xsl:text></xsl:when>
            <xsl:otherwise><xsl:text>            gameLayer.setVisible(false);
</xsl:text></xsl:otherwise>
        </xsl:choose>
<xsl:text>        }

        public override bool process()
        {
            base.processStats();
            BasicArrayList list = this.globals.</xsl:text><xsl:value-of select="$objectName" /><xsl:text>GDGameLayerList;
            int size = list.size();
            for (int index = 0; index &lt; size; index++)
            {
                this.apply((GDGameLayer) list.get(index));
            }
            return true;
        }
</xsl:text>
        <xsl:if test="$type != 'TextObject::String'">
<xsl:text>
        public override bool processIndex(int index)
        {
            base.processIndexStats(index);
            this.apply((GDGameLayer) this.globals.</xsl:text><xsl:value-of select="$objectName" /><xsl:text>GDGameLayerList.get(index));
            return true;
        }
</xsl:text>
        </xsl:if>
<xsl:text>
        public override bool processGD(GDGameLayer[] gameLayerArray)
        {
            base.processGDStats(gameLayerArray);
</xsl:text>
        <xsl:if test="$type != 'TextObject::String'"><xsl:text>            try
            {
</xsl:text></xsl:if>
<xsl:text>                BasicArrayList list = this.globals.</xsl:text><xsl:value-of select="$objectName" /><xsl:text>GDGameLayerList;
                if (list.size() == 0)
                {
                    return false;
                }
                this.apply((GDGameLayer) list.get(0));
</xsl:text>
        <xsl:if test="$type != 'TextObject::String'">
<xsl:text>            }
            catch (Exception e)
            {
                this.logUtil.put(this.commonStrings.EXCEPTION_LABEL + ActionDescription, this, this.commonStrings.PROCESS, e);
            }
</xsl:text>
        </xsl:if>
<xsl:text>            return true;
        }
</xsl:text>
    </xsl:template>

    <xsl:template name="channel-sound-action">
        <xsl:param name="layoutIndex" />
        <xsl:variable name="sourceName">
            <xsl:call-template name="after-lastIndexOf">
                <xsl:with-param name="string" select="translate(parameters[2], '\&quot;', '/')" />
                <xsl:with-param name="char" select="'/'" />
            </xsl:call-template>
        </xsl:variable>
        <xsl:variable name="camelName">
            <xsl:call-template name="camelcase">
                <xsl:with-param name="text" select="translate(substring-before($sourceName, '.'), '_', ' ')" />
            </xsl:call-template>
        </xsl:variable>
        <xsl:variable name="soundName" select="translate($camelName, ' ', '')" />
        <xsl:variable name="channel" select="parameters[3]" />
        <xsl:variable name="volume" select="parameters[5]" />
        <xsl:if test="$soundName = '' or string-length(normalize-space($channel)) = 0">
            <xsl:message terminate="yes">Direct C# sound action requires a named sound and a channel.</xsl:message>
        </xsl:if>
        <xsl:call-template name="action-globals"><xsl:with-param name="layoutIndex" select="$layoutIndex" /></xsl:call-template>
<xsl:text>
        public override bool process()
        {
            base.processStats();
            try
            {
                Sound sound = </xsl:text>
        <xsl:if test="$soundName != 'Select' and $soundName != 'Error'"><xsl:text>org.allbinary.game.gd.resource.GD</xsl:text></xsl:if>
        <xsl:value-of select="$soundName" /><xsl:text>Sound.getInstance();
                PlayerComposite player = (PlayerComposite) sound.getPlayerP();
</xsl:text>
        <xsl:if test="string-length($volume) &gt; 0 and (number($volume) = $volume or contains($volume, 'Variable'))">
            <xsl:text>                int volume = </xsl:text>
            <xsl:call-template name="action-expression"><xsl:with-param name="value" select="$volume" /></xsl:call-template>
<xsl:text>;
                player.setVolume(volume, volume);
</xsl:text>
        </xsl:if>
<xsl:text>                int channel = </xsl:text>
        <xsl:call-template name="action-expression"><xsl:with-param name="value" select="$channel" /></xsl:call-template>
<xsl:text>;
                if (!this.gameGlobals.channelSoundArray[channel].contains(sound))
                {
                    this.gameGlobals.channelSoundArray[channel].add(sound);
                }
                player.start();
            }
            catch (Exception e)
            {
                this.logUtil.put(ActionDescription, this, this.commonStrings.PROCESS, e);
            }
            return true;
        }

        public override bool processIndex(int index)
        {
            return this.process();
        }

        public override bool processGD(GDGameLayer[] gameLayerArray)
        {
            base.processGDStats(gameLayerArray);
            return this.process();
        }
</xsl:text>
    </xsl:template>

    <xsl:template name="action-expression">
        <xsl:param name="value" />
        <xsl:param name="objectName" select="''" />
        <xsl:variable name="expression" select="normalize-space($value)" />
        <xsl:variable name="qualifiedFunctions">
            <xsl:choose>
                <xsl:when test="contains($expression, 'this.')"><xsl:value-of select="$expression" /></xsl:when>
                <xsl:otherwise>
                    <xsl:call-template name="qualify-action-functions"><xsl:with-param name="value" select="$expression" /></xsl:call-template>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:variable>
        <xsl:choose>
            <xsl:when test="$objectName = ''"><xsl:value-of select="$qualifiedFunctions" /></xsl:when>
            <xsl:otherwise>
                <xsl:variable name="widthApplied">
                    <xsl:call-template name="string-replace-all">
                        <xsl:with-param name="text" select="$qualifiedFunctions" />
                        <xsl:with-param name="find" select="concat($objectName, '.Width()')" />
                        <xsl:with-param name="replacementText" select="concat($objectName, '.Width(null)')" />
                    </xsl:call-template>
                </xsl:variable>
                <xsl:call-template name="string-replace-all">
                    <xsl:with-param name="text" select="$widthApplied" />
                    <xsl:with-param name="find" select="concat($objectName, '.Height()')" />
                    <xsl:with-param name="replacementText" select="concat($objectName, '.Height(null)')" />
                </xsl:call-template>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template name="qualify-action-functions">
        <xsl:param name="value" />
        <xsl:if test="string-length($value) &gt; 0">
            <xsl:choose>
                <xsl:when test="starts-with($value, 'GlobalVariable(')">
                    <xsl:text>this.gdUtil.GlobalVariable(this.gameGlobals.</xsl:text>
                    <xsl:call-template name="qualify-action-functions"><xsl:with-param name="value" select="substring-after($value, 'GlobalVariable(')" /></xsl:call-template>
                </xsl:when>
                <xsl:when test="starts-with($value, 'VariableString(')">
                    <xsl:text>this.gdUtil.VariableString(this.globals.</xsl:text>
                    <xsl:call-template name="qualify-action-functions"><xsl:with-param name="value" select="substring-after($value, 'VariableString(')" /></xsl:call-template>
                </xsl:when>
                <xsl:when test="starts-with($value, 'Variable(')">
                    <xsl:text>this.gdUtil.Variable(this.globals.</xsl:text>
                    <xsl:call-template name="qualify-action-functions"><xsl:with-param name="value" select="substring-after($value, 'Variable(')" /></xsl:call-template>
                </xsl:when>
                <xsl:when test="starts-with($value, 'Random(') or starts-with($value, 'SceneWindowWidth(') or starts-with($value, 'SceneWindowHeight(') or starts-with($value, 'TimeDelta(') or starts-with($value, 'LargeNumberToString(') or starts-with($value, 'floor(')">
                    <xsl:text>this.gdUtil.</xsl:text><xsl:value-of select="substring-before($value, '(')" /><xsl:text>(</xsl:text>
                    <xsl:call-template name="qualify-action-functions"><xsl:with-param name="value" select="substring-after($value, '(')" /></xsl:call-template>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:value-of select="substring($value, 1, 1)" />
                    <xsl:call-template name="qualify-action-functions"><xsl:with-param name="value" select="substring($value, 2)" /></xsl:call-template>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:if>
    </xsl:template>
    <!-- A collision uses a second bank of slots for its right-hand object. Group
         member references occupy slots too, just as they do in GDGameGlobals. -->
    <xsl:template name="object-slot">
        <xsl:param name="layout" />
        <xsl:param name="name" />
        <xsl:variable name="target" select="($layout/objects | $layout/objectsGroups)[name = $name]" />
        <xsl:if test="count($target) != 1">
            <xsl:message terminate="yes">Unknown or ambiguous layer target <xsl:value-of select="$name" />.</xsl:message>
        </xsl:if>
        <xsl:value-of select="count($target/preceding::objects | $target/preceding::objectsGroups)" />
    </xsl:template>

    <xsl:template name="lifecycle-action">
        <xsl:param name="layoutIndex" />
        <xsl:variable name="layout" select="/game/layouts[number($layoutIndex) + 1]" />
        <xsl:variable name="create" select="type/value = 'Create'" />
        <xsl:variable name="name" select="parameters[1 + number($create)]" />
        <xsl:variable name="slot">
            <xsl:call-template name="object-slot">
                <xsl:with-param name="layout" select="$layout" />
                <xsl:with-param name="name" select="$name" />
            </xsl:call-template>
        </xsl:variable>
        <xsl:call-template name="action-globals"><xsl:with-param name="layoutIndex" select="$layoutIndex" /></xsl:call-template>
        <xsl:choose>
            <xsl:when test="$create">
                <xsl:if test="not($layout/objects[name = $name and type = 'Sprite']) or string-length(translate(parameters[5], '&quot;', '')) &gt; 0">
                    <xsl:message terminate="yes">Unsupported Create target or layer for <xsl:value-of select="$name" />.</xsl:message>
                </xsl:if>
                <xsl:variable name="source" select="$layout/objects[contains(current()/parameters[3], concat(name, '.')) or contains(current()/parameters[4], concat(name, '.'))]" />
                <xsl:variable name="each" select="ancestor::events[type = 'BuiltinCommonInstructions::ForEach'][1]/object" />
                <xsl:variable name="prior" select="preceding-sibling::actions[type/value = 'Create']/parameters[2]" />
                <xsl:variable name="gd" select="concat('GD', $layoutIndex)" />
                <xsl:variable name="constant" select="concat(translate($name, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'), '_OBJECT_NAME')" />
<xsl:text>
        private const int Slot = </xsl:text><xsl:value-of select="$slot" /><xsl:text>;
        private GDGameLayer createdGameLayer;

        public override bool process()
        {
            if (!this.processCreate()) return false;
            this.processEnd();
            return true;
        }

        public override bool processCreate()
        {
            base.processStats();
            return this.create(this.gameGlobals.tempGameLayerArray);
        }

        public override bool processCreateGD(GDGameLayer[] gameLayerArray)
        {
            this.create(gameLayerArray);
            return false;
        }

        public override bool processGD(GDGameLayer[] gameLayerArray)
        {
            base.processGDStats(gameLayerArray);
            try
            {
                return this.create(gameLayerArray);
            }
            catch (Exception e)
            {
                this.logUtil.put(this.commonStrings.EXCEPTION_LABEL + ActionDescription, this, this.commonStrings.PROCESS, e);
                return true;
            }
        }

        private bool create(GDGameLayer[] gameLayerArray)
        {
            this.createdGameLayer = null;
</xsl:text>
                <xsl:for-each select="$source">
                    <xsl:variable name="ref" select="name" />
                    <xsl:variable name="selected" select="$each = name or $layout/objectsGroups[name = $each]/objects/name = $ref or $prior = name" />
                    <xsl:if test="not($selected)">
<xsl:text>            if (this.globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList.size() == 0) return false;
</xsl:text>
                    </xsl:if>
<xsl:text>            var </xsl:text><xsl:value-of select="name" /><xsl:text> = (</xsl:text><xsl:value-of select="$gd" />GDObjectsFactory.<xsl:value-of select="name" /><xsl:text>) </xsl:text>
                    <xsl:choose>
                        <xsl:when test="$selected">gameLayerArray[<xsl:call-template name="object-slot"><xsl:with-param name="layout" select="$layout" /><xsl:with-param name="name" select="name" /></xsl:call-template>]</xsl:when>
                        <xsl:otherwise>((GDGameLayer) this.globals.<xsl:value-of select="name" />GDGameLayerList.get(0))</xsl:otherwise>
                    </xsl:choose>
<xsl:text>.gdObject;
</xsl:text>
                </xsl:for-each>
<xsl:text>            int height = (int) </xsl:text><xsl:value-of select="$gd" />SpecialAnimationImageResources.getInstance().<xsl:value-of select="$name" />Height(0);
            var instance = <xsl:value-of select="$gd" />GDObjectsFactory.getInstance().<xsl:value-of select="$name" />GDObjectFactory.get(height, height, this.globals.<xsl:value-of select="$constant" />);
            instance.set(string.Empty, <xsl:for-each select="parameters[position() = 3 or position() = 4]">
                    <xsl:call-template name="action-expression">
                        <xsl:with-param name="value" select="." />
                        <xsl:with-param name="objectName" select="string($source/name)" />
                    </xsl:call-template><xsl:text>, </xsl:text>
                </xsl:for-each><xsl:text>6);
            this.processCreateWithGDObject(instance);
            return true;
        }

        public override bool processCreateWithGDObject(GDObject gdObject)
        {
            base.processCreateStats(gdObject);
            var cache = this.globals.</xsl:text><xsl:value-of select="$name" />CacheGDGameLayerList;
            GDGameLayer layer;
            if (cache.size() == 0)
            {
                if (this.gameGlobals.creationIndex[Slot] == int.MaxValue) this.gameGlobals.creationIndex[Slot] = 0;
                string id = this.globals.<xsl:value-of select="$constant" /> + "_" + this.gameGlobals.creationIndex[Slot];
                float scale = <xsl:value-of select="$gd" />LayoutUtil.getInstance().scale;
                layer = <xsl:value-of select="$gd" />SpecialAnimationGDResources.getInstance().<xsl:value-of select="$name" />GDGameLayerFactory.create(
                    0, id, gdObject, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                this.gameGlobals.creationIndex[Slot]++;
            }
            else
            {
                layer = (GDGameLayer) cache.removeAt(0);
                layer.setGDObject(gdObject);
            }
            this.gameGlobals.tempGameLayerArray[Slot] = layer;
            layer.setAllBinaryGameLayerManager(ABToGBUtil.getInstance().allBinaryGameLayerManager);
            this.globals.<xsl:value-of select="$name" />GDGameLayerList.add(layer);
            this.createdGameLayer = layer;
            return false;
        }

        public override void processEnd()
        {
            base.processEndStats();
            if (this.createdGameLayer == null) return;
            this.createdGameLayer.updateGDObject(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
            ABToGBUtil.getInstance().allBinaryGameLayerManager.insert(this.createdGameLayer);
        }
            </xsl:when>
            <xsl:otherwise>
                <xsl:variable name="collision" select="ancestor::events/conditions[type/value = 'CollisionNP' and parameters[2] = $name]" />
                <xsl:variable name="selectedSlot" select="number($slot) + number(boolean($collision)) * count(//objects | //objectsGroups)" />
<xsl:text>
        public override bool process()
        {
</xsl:text>
                <xsl:choose>
                    <xsl:when test="$layout/objectsGroups[name = $name]">
<xsl:text>            var lists = this.globals.</xsl:text><xsl:value-of select="$name" />GDGameLayerRemoveListOfList;
            for (int i = 0; i &lt; lists.size(); i++) this.remove((BasicArrayList) lists.get(i));
                    </xsl:when>
                    <xsl:otherwise>
<xsl:text>            this.remove(this.globals.</xsl:text><xsl:value-of select="$name" />RemoveList);
                    </xsl:otherwise>
                </xsl:choose>
<xsl:text>            return true;
        }

        private void remove(BasicArrayList list)
        {
            int size = list.size();
            for (int i = 0; i &lt; size; i++)
            {
                this.gameGlobals.tempGameLayerArray[</xsl:text><xsl:value-of select="$slot" />] = (GDGameLayer) list.get(i);
                this.processGD2(this.gameGlobals.tempGameLayerArray);
            }
            list.clear();
        }

        public override bool processGD(GDGameLayer[] gameLayerArray)
        {
            base.processGDStats(gameLayerArray);
            return this.processGD2(gameLayerArray);
        }

        public bool processGD2(GDGameLayer[] gameLayerArray)
        {
            try
            {
                gameLayerArray[<xsl:value-of select="$selectedSlot" />].setDestroyed(true);
            }
            catch (Exception e)
            {
                this.logUtil.put(this.commonStrings.EXCEPTION_LABEL + ActionDescription, this, this.commonStrings.PROCESS, e);
            }
            return true;
        }
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

</xsl:stylesheet>
