<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/condition/GDConditionUtils.xsl" />
    <xsl:template name="condition-includes">
        <xsl:param name="nodes" />
<xsl:text>
#include "javax/microedition/lcdui/Canvas.h"
#include "org/allbinary/canvas/GameGlobalsFactory.h"
#include "org/allbinary/game/input/GDRGameInputProcessor.h"
#include "org/allbinary/game/input/GameInputProcessor.h"
#include "org/allbinary/game/layer/identification/GroupLayerManagerListener.h"
#include "org/allbinary/game/layout/GDNodes.h"
#include "org/allbinary/game/layout/GDNodeUtil.h"
#include "org/allbinary/graphics/GPoint.h"
#include "org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h"
#include "org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h"
#include "org/allbinary/math/RectangleCollisionUtil.h"
#include "org/allbinary/thread/NullRunnable.h"
#include "org/allbinary/time/GameTickTimeDelayHelperFactory.h"
#include "org/allbinary/time/TimeDelayHelper.h"
</xsl:text>
        <xsl:for-each select="$nodes[type/value='AnyKeyPressed' or type/value='KeyFromTextPressed']">
            <xsl:variable name="id" select="number(substring(generate-id(),2))-65536" />
            <xsl:variable name="any" select="type/value='AnyKeyPressed'" />
            <xsl:variable name="args">(GDRGameInputProcessor* self, AllBinaryLayerManager* manager, <xsl:choose><xsl:when test="$any">int32_t</xsl:when><xsl:otherwise>GameKeyEvent*</xsl:otherwise></xsl:choose> key)</xsl:variable>
static void press<xsl:value-of select="$id" /><xsl:value-of select="$args" /> {
    JAVA_CALL(self-&gt;releasedGameInputProcessor, process<xsl:if test="not($any)">Event</xsl:if>, manager, key);
            <xsl:for-each select="../actions | ../events[type!='BuiltinCommonInstructions::Comment']">
    RUN(NODE(<xsl:value-of select="number(substring(generate-id(),2))-65536" />), process);
            </xsl:for-each>
}
static void release<xsl:value-of select="$id" /><xsl:value-of select="$args" /> {
            <xsl:for-each select="../actions | ../events[type!='BuiltinCommonInstructions::Comment']">
    RUN(NODE(<xsl:value-of select="number(substring(generate-id(),2))-65536" />), processReleased);
            </xsl:for-each>
    JAVA_CALL(self-&gt;releasedGameInputProcessor, processReleased<xsl:if test="not($any)">Event</xsl:if>, manager, key);
}
        </xsl:for-each>
    </xsl:template>

    <xsl:template name="compare">
        <xsl:choose>
            <xsl:when test="parameters[2]='='"> == </xsl:when>
            <xsl:when test="parameters[2]='&lt;' or parameters[2]='&gt;' or parameters[2]='&lt;=' or parameters[2]='&gt;=' or parameters[2]='!='"><xsl:text> </xsl:text><xsl:value-of select="parameters[2]" /><xsl:text> </xsl:text></xsl:when>
            <xsl:otherwise><xsl:message terminate="yes">Unsupported C23 comparison operator.</xsl:message></xsl:otherwise>
        </xsl:choose>
        <xsl:call-template name="expr"><xsl:with-param name="s" select="parameters[3]" /><xsl:with-param name="object" select="parameters[1]" /></xsl:call-template>
    </xsl:template>

    <xsl:template name="condition">
        <xsl:variable name="id" select="number(substring(generate-id(),2))-65536" />
        <xsl:variable name="t" select="type/value" />
        <xsl:variable name="target" select="parameters[1]" />
        <xsl:if test="type/inverted='true'"><xsl:message terminate="yes">Unsupported inverted C23 condition.</xsl:message></xsl:if>
        <xsl:if test="not($t='SourisSurObjet' or $t='SourisBouton')">
            if (mode == RELEASE) return true;
        </xsl:if>
        <xsl:choose>
            <xsl:when test="$t='DepartScene'">
            return GameGlobalsFactory_getInstance()-&gt;newCanvas;
            </xsl:when>
            <xsl:when test="$t='VarScene' or $t='NumberVariable'">
            return <xsl:choose>
                    <xsl:when test="$scene/variables[name=$target]">SCENE</xsl:when>
                    <xsl:when test="/game/variables[name=$target]">GAME</xsl:when>
                    <xsl:otherwise><xsl:message terminate="yes">Missing C23 variable <xsl:value-of select="$target" /></xsl:message></xsl:otherwise>
                </xsl:choose>-&gt;<xsl:value-of select="$target" /><xsl:call-template name="compare" />;
            </xsl:when>
            <xsl:when test="$t='Timer'">
            TimeDelayHelper* timer = SCENE-&gt;<xsl:value-of select="translate(parameters[3],'&quot;','')" />TimeDelayHelper;
            timer-&gt;delay = (int32_t)(1000 * <xsl:call-template name="expr"><xsl:with-param name="s" select="parameters[2]" /></xsl:call-template>);
            return (bool)(intptr_t)JAVA_CALL(timer, isTime, GameTickTimeDelayHelperFactory_getInstance()-&gt;startTime);
            </xsl:when>
            <xsl:when test="$t='NbObjet'">
            return GroupLayerManagerListener_getGroupSize(GroupLayerManagerListener_getInstance(), SCENE-&gt;<xsl:value-of select="$target" />GroupInterface)<xsl:call-template name="compare" />;
            </xsl:when>
            <xsl:when test="$t='SoundStopped'">
            /* GDSoundStoppedConditionGDNode accepts all channels on desktop Java. */
            return true;
            </xsl:when>
            <xsl:when test="$t='PosX' or $t='PosY'">
                <xsl:variable name="each" select="ancestor::events[type='BuiltinCommonInstructions::ForEach' and object=$target]" />
                <xsl:choose>
                    <xsl:when test="$each">
            if (mode != SELECTED) return false;
            GDGameLayer* layer = layers[<xsl:call-template name="slot"><xsl:with-param name="name" select="$target" /></xsl:call-template>];
                    </xsl:when>
                    <xsl:otherwise>
            BasicArrayList* list = SCENE-&gt;<xsl:value-of select="$target" />GDGameLayerList;
            for (int i = 0; i &lt; SIZE(list); ++i) {
                GDGameLayer* layer = AT(list, i);
                    </xsl:otherwise>
                </xsl:choose>
                GDObject* obj = layer-&gt;gdObject;
                if (INT_CALL(layer, get<xsl:value-of select="substring($t,4)" />P)<xsl:call-template name="compare" />) return true;
                <xsl:if test="not($each)">}</xsl:if>
            return false;
            </xsl:when>
            <xsl:when test="$t='KeyFromTextPressed' or $t='AnyKeyPressed'">
                <xsl:variable name="any" select="$t='AnyKeyPressed'" />
            const char* type = "GDKeyHandler<xsl:value-of select="$id" />";
            java_register_class(type, "GDRGameInputProcessor");
            java_register_method(type, "process<xsl:if test="not($any)">Event</xsl:if>", (void*)press<xsl:value-of select="$id" />);
            java_register_method(type, "processReleased<xsl:if test="not($any)">Event</xsl:if>", (void*)release<xsl:value-of select="$id" />);
            GDRGameInputProcessor* handler = java_object_alloc(sizeof(*handler), type);
            GDRGameInputProcessor_init(handler);
                <xsl:choose>
                    <xsl:when test="$any">
            SCENE-&gt;base.anyKeyProcessorArray[0] = (GameInputProcessor*)handler;
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:variable name="key"><xsl:call-template name="generateCanvasKeyFromGDNameHack"><xsl:with-param name="key" select="parameters[2]" /></xsl:call-template></xsl:variable>
                        <xsl:if test="$key='Canvas.UNKNOWN'"><xsl:message terminate="yes">Unknown C23 input key.</xsl:message></xsl:if>
            Canvas_staticInit();
            int key = Canvas_<xsl:value-of select="substring-after($key,'.')" />;
            SCENE-&gt;base.inputProcessorArray[key] = (GameInputProcessor*)handler;
            for (int i = 0; i &lt; java_array_length(SCENE-&gt;base.unmappedInputProcessorArray); i++) {
                if (i != key) SCENE-&gt;base.unmappedInputProcessorArray[i] = GameInputProcessor_getInstance();
            }
                    </xsl:otherwise>
                </xsl:choose>
            NODE(<xsl:value-of select="$id" />) = GDNode_new(<xsl:value-of select="$id" />);
            return true;
            </xsl:when>
            <xsl:when test="$t='SourisBouton'">
            if (mode == MOTION) {
                MotionGestureInput* input = MotionGestureEvent_getMotionGesture(gesture);
                TouchMotionGestureFactory* touch = TouchMotionGestureFactory_getInstance();
                if (input == touch-&gt;RELEASED) state-&gt;released = true;
                if (input == touch-&gt;PRESSED) state-&gt;released = false;
                if (state-&gt;released) return false;
            }
                <xsl:for-each select=".."><xsl:call-template name="children" /></xsl:for-each>
            return true;
            </xsl:when>
            <xsl:when test="$t='SourisSurObjet'">
            if (mode == MOTION) {
                BasicArrayList* list = SCENE-&gt;<xsl:value-of select="$target" />GDGameLayerList;
                GPoint* point = MotionGestureEvent_getCurrentPoint(gesture);
                /* C23 SWT passes logical scene coordinates through CustomGPoint. */
                int x = INT_CALL(point, getX), y = INT_CALL(point, getY);
                for (int i = 0; i &lt; SIZE(list); ++i) {
                    GDGameLayer* layer = AT(list, i);
                    if (RectangleCollisionUtil_isInside(RectangleCollisionUtil_getInstance(), INT_CALL(layer, getXP),
                            INT_CALL(layer, getYP) - 2, INT_CALL(layer, getX2), INT_CALL(layer, getY2) + 2, x, y)
                            &amp;&amp; last == TouchMotionGestureFactory_getInstance()-&gt;PRESSED) return run(node);
                }
                release(node);
                return false;
            }
            if (mode == RELEASE || mode == TICK) {
                if (mode == RELEASE) {
                    if (node-&gt;currentRunnable == (Runnable*)NullRunnable_getInstance()) return true;
                    node-&gt;currentRunnable = (Runnable*)NullRunnable_getInstance();
                }
                <xsl:for-each select=".."><xsl:call-template name="children" /></xsl:for-each>
            } else node-&gt;currentRunnable = (Runnable*)node;
            return true;
            </xsl:when>
            <xsl:when test="$t='BuiltinCommonInstructions::And' or $t='BuiltinCommonInstructions::Or'">
                <xsl:variable name="all" select="$t='BuiltinCommonInstructions::And'" />
            bool matched = <xsl:value-of select="$all" />;
                <xsl:for-each select="subInstructions">
            matched <xsl:choose><xsl:when test="$all">&amp;= </xsl:when><xsl:otherwise>= matched || </xsl:otherwise></xsl:choose>CALL(<xsl:value-of select="number(substring(generate-id(),2))-65536" />);
                </xsl:for-each>
            if (!matched) return false;
                <xsl:for-each select=".."><xsl:call-template name="children" /></xsl:for-each>
            return true;
            </xsl:when>
            <xsl:when test="$t='CollisionNP'">
                <xsl:variable name="left"><xsl:call-template name="slot"><xsl:with-param name="name" select="parameters[1]" /></xsl:call-template></xsl:variable>
                <xsl:variable name="right"><xsl:call-template name="slot"><xsl:with-param name="name" select="parameters[2]" /></xsl:call-template></xsl:variable>
            bool found = false;
                <xsl:for-each select="parameters[position() &lt;= 2]">
                    <xsl:variable name="list" select="concat('SCENE-&gt;', ., 'GDGameLayerList')" />
                    <xsl:variable name="name" select="." />
                    <xsl:choose>
                        <xsl:when test="$scene/objectsGroups[name=$name]">
            for (int g<xsl:value-of select="position()" /> = 0; g<xsl:value-of select="position()" /> &lt; SIZE(<xsl:value-of select="$list" />OfList); ++g<xsl:value-of select="position()" />) {
                BasicArrayList* list<xsl:value-of select="position()" /> = JAVA_CALL(<xsl:value-of select="$list" />OfList, get, g<xsl:value-of select="position()" />);
                        </xsl:when>
                        <xsl:otherwise>
            BasicArrayList* list<xsl:value-of select="position()" /> = <xsl:value-of select="$list" />;
                        </xsl:otherwise>
                    </xsl:choose>
                </xsl:for-each>
            for (int i = mode == INDEXED ? idx : 0; i &lt; SIZE(list1); ++i) {
                GDGameLayer* first = AT(list1, i);
                for (int j = 0; j &lt; SIZE(list2); ++j) {
                    GDGameLayer* second = AT(list2, j);
                    void* collider = JAVA_CALL(first, getCollidableInferface);
                    if (!((bool (*)(void*,void*,void*))java_method_of(collider, "isCollision"))(collider, first, second)) continue;
                    if (GDGameLayer_isDestroyed(first)) return found;
                    layers[0] = first;
                    layers[1] = second;
                    layers[<xsl:value-of select="$left" />] = first;
                    layers[<xsl:value-of select="number($right) + count(//objects | //objectsGroups)" />] = second;
                    found = true;
                }
                if (mode == INDEXED) break;
            }
                <xsl:for-each select="parameters[position() &lt;= 2]">
                    <xsl:variable name="name" select="." />
                    <xsl:if test="$scene/objectsGroups[name=$name]">            }
</xsl:if>
                </xsl:for-each>
            return found;
            </xsl:when>
            <xsl:otherwise><xsl:message terminate="yes">Unsupported C23 condition <xsl:value-of select="$t" />.</xsl:message></xsl:otherwise>
        </xsl:choose>
    </xsl:template>
</xsl:stylesheet>
