<?xml version="1.0" encoding="UTF-8"?>
<!--
AllBinary Open License Version 1
Copyright (c) 2011 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneCommonAngelScript.xsl" />
    <xsl:template match="/game">
        <xsl:for-each select="layouts[position() - 1 = <GD_CURRENT_INDEX>]">
            <xsl:variable name="index" select="count(preceding-sibling::layouts)" />
            <xsl:variable name="prefix" select="concat('GD', $index)" />
            <xsl:variable name="class" select="concat($prefix, 'SpecialAnimationBuilder')" />
            <xsl:variable name="layout" select="name" />
            <xsl:variable name="external" select="../externalEvents[associatedLayout = $layout] | ../externalLayouts[associatedLayout = $layout]" />
        <xsl:text>// Generated Code Do Not Modify
class </xsl:text><xsl:value-of select="$class" /><xsl:text> : SpecialAnimation
{
    GDGameGlobals@ gameGlobals;
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals@ globals;
    GameGlobalsFactory@ gameGlobalsFactory;

    GDGlobalSpecialAnimationImageResources@ createGlobalSpecialAnimationImageResources()
    {
        return GDGlobalSpecialAnimationImageResources::getInstanceOrCreate();
    }

    GDGlobalsGDResources@ createGlobalsSpecialAnimationGDResources()
    {
        return GDGlobalsGDResources::getInstanceOrCreate();
    }

    </xsl:text><xsl:value-of select="$class" /><xsl:text>@ jinit_</xsl:text><xsl:value-of select="$class" /><xsl:text>()
    {
        this.jinit_SpecialAnimation(AnimationBehavior::getInstance());
        @this.gameGlobalsFactory = GameGlobalsFactory::getInstance();
        @this.gameGlobals = GDGameGlobals::getInstance();
        @this.globals = </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals::getInstance();
        GDGlobalsGDObjectsFactory::getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>GDObjectsFactory::getInstance();
        @this.globals.eventListenerInterfaceLastPoint = </xsl:text><xsl:value-of select="$class" /><xsl:text>_MotionListener().bind(this.globals);
        @this.globals.lastPointGDNode = </xsl:text><xsl:value-of select="$class" /><xsl:text>_PointerNode().bind(</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>, -1);
</xsl:text>
            <xsl:for-each select="events//conditions | $external/events//conditions">
                <xsl:variable name="field"><xsl:call-template name="as-motion-field" /></xsl:variable>
                <xsl:if test="string-length($field)">
                    <xsl:variable name="id" select="number(substring(generate-id(), 2)) - 65536" />
        <xsl:text>        @this.globals.</xsl:text><xsl:value-of select="$field" /><xsl:text>GDNode_</xsl:text><xsl:value-of select="$id" /><xsl:text> = </xsl:text><xsl:value-of select="$class" /><xsl:text>_PointerNode().bind(</xsl:text><xsl:value-of select="$id" /><xsl:text>, this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id" /><xsl:text>);
</xsl:text>
                </xsl:if>
            </xsl:for-each>
        <xsl:text>        this.createGlobalSpecialAnimationImageResources();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationImageResources@ imageResources = </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationImageResources::getInstanceOrCreate();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationTouchImageResources::getInstanceOrCreate();
        this.createGlobalsSpecialAnimationGDResources();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGDResources@ resources = </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGDResources::getInstanceOrCreate();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalEventGDNodes::getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalLayoutGDNodes::getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalActionGDNodes::getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalConditionGDNodes::getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalOtherEventGDNodes::getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalObjectEventGDNodes::getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationActionGDNodes::getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationConditionGDNodes::getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationOtherEventGDNodes::getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationObjectEventGDNodes::getInstance();
</xsl:text>
            <xsl:for-each select="instances">
        <xsl:text>        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>Game</xsl:text><xsl:value-of select="position()-1" /><xsl:text>CreateInstance::getInstance().init(imageResources, resources);
</xsl:text>
            </xsl:for-each>
        <xsl:text>        this.build();
        return this;
    }

    void build()
    {
        TempGameLayerUtil::getInstance();
        GameTickDisplayInfoSingleton::getInstance().update();
</xsl:text>
            <xsl:for-each select="events/descendant-or-self::events[conditions/type/value = 'DepartScene' or conditions/type/value = 'SceneJustBegins']">
        <xsl:text>        this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>].process();
</xsl:text>
            </xsl:for-each>
            <xsl:for-each select="events//conditions[type/value = 'CollisionNP' or type/value = 'Collision'][../events/actions]">
        <xsl:text>        {
            BasicArrayList@ nodes = BasicArrayListD().jinit_BasicArrayListD();
</xsl:text>
                <xsl:for-each select="../events[actions]">
        <xsl:text>            nodes.add(this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>]);
</xsl:text>
                </xsl:for-each>
        <xsl:text>        }
</xsl:text>
            </xsl:for-each>
            <xsl:for-each select="events//conditions[type/value = 'AnyKeyPressed' or type/value = 'KeyPressed' or type/value = 'KeyReleased' or type/value = 'KeyFromTextPressed' or type/value = 'KeyFromTextReleased']">
        <xsl:text>        this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>].process();
</xsl:text>
            </xsl:for-each>
        <xsl:text>        if (this.globals.anyKeyProcessorArray[0] is null)
            @this.globals.anyKeyProcessorArray[0] = GameInputProcessor::getInstance();
        GameInputProcessorUtil::init(this.globals.inputProcessorArray);
        GameInputProcessorUtil::init(this.globals.unmappedInputProcessorArray);
        this.gameGlobalsFactory.newCanvas = false;
        this.globals.eventListenerInterfaceLastPoint.initialized = true;
    }
}

class </xsl:text><xsl:value-of select="$class" /><xsl:text>_MotionListener : GDMotionGestureEventListener
{
    </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals@ globals;
    </xsl:text><xsl:value-of select="$class" /><xsl:text>_MotionListener@ bind(</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals@ globals)
    {
        this.jinit_GDMotionGestureEventListener();
        @this.globals = globals;
        return this;
    }

    void onMotionGestureEvent(MotionGestureEvent@ event)
    {
        if (!this.initialized) return;
        @GameGlobalsFactory::getInstance().point = event.getCurrentPoint();
        this.globals.motionEventListOfList[this.globals.inUseMotionEventListIndex].add(event);
    }

    void onScrolledMotionGestureEvent(MotionGestureEvent@ event)
    {
        this.globals.scrollingMotionEventListOfList[this.globals.inUseScrollingMotionEventListIndex].add(event);
    }
}

class </xsl:text><xsl:value-of select="$class" /><xsl:text>_PointerNode : GDNode
{
    int targetIndex;
    </xsl:text><xsl:value-of select="$class" /><xsl:text>_PointerNode@ bind(int nodeId, int targetIndex)
    {
        this.jinit_GDNode(-nodeId);
        this.targetIndex = targetIndex;
        return this;
    }

    bool processMotion(MotionGestureEvent@ event, MotionGestureInput@ input)
    {
        if (this.targetIndex &lt; 0) return true;
        return GDGameGlobals::getInstance().nodeArray[this.targetIndex].processMotion(event, input);
    }

    bool processReleased()
    {
        if (this.targetIndex &lt; 0) return true;
        return GDGameGlobals::getInstance().nodeArray[this.targetIndex].processReleased();
    }

    bool processScrolling(MotionGestureEvent@ event, MotionGestureInput@ input)
    {
        return this.processMotion(event, input);
    }
}
</xsl:text>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
