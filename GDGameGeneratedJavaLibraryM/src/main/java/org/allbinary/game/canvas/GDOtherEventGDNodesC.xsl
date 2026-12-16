<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/replace.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDNodeCommonC.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDActionNodesC.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDConditionNodesC.xsl" />
    <xsl:output method="text" />
    <xsl:param name="part" select="'BuiltIn'" />
    <xsl:template match="/game">
        <xsl:variable name="external" select="starts-with($part, 'External')" />
        <xsl:variable name="action" select="$part = 'SplitAction' or $part = 'ExternalSplitAction'" />
        <xsl:variable name="event" select="$part = 'BuiltIn'" />
        <xsl:variable name="condition" select="$part = 'Condition' or $part = 'ExternalCondition'" />
        <xsl:variable name="roots" select="$scene[not($external) or $event or contains($part,'Ids')] | $externalEvents[$external or $event or contains($part,'Ids')] | $externals[$external or $event or contains($part,'Ids')]" />
        <xsl:variable name="events" select="$roots//events" />
        <xsl:variable name="nodes" select="$events[$event or $part='EventIds' or (contains($part,'OtherEvent') and type != 'BuiltinCommonInstructions::Comment')] | $events/actions[$action or $part='Action' or $part='ExternalAction' or $part='ActionIds'] | $events/conditions[$condition] | $events/whileConditions[$condition] | $events/conditions//subInstructions[$condition]" />
        <xsl:variable name="selected" select="$nodes[not($action or $event) or contains($GD_NODE_IDS, concat(',', number(substring(generate-id(),2)) - 65536, ','))]" />
        <xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)" />
        <xsl:variable name="kind"><xsl:if test="$external">External</xsl:if><xsl:choose><xsl:when test="$action">Action</xsl:when><xsl:otherwise>BuiltIn</xsl:otherwise></xsl:choose></xsl:variable>
        <xsl:variable name="class"><xsl:choose>
            <xsl:when test="$event or $action"><xsl:value-of select="concat($gd,$kind,$partition,'GDNodes')" /></xsl:when>
            <xsl:otherwise><xsl:value-of select="concat($prefix,$part,'GDNodes')" /></xsl:otherwise>
        </xsl:choose></xsl:variable>
        <xsl:choose>
            <xsl:when test="contains($part,'Ids')">
                <xsl:for-each select="$nodes"><xsl:value-of select="number(substring(generate-id(),2)) - 65536" /><xsl:text> </xsl:text></xsl:for-each>
            </xsl:when>
            <xsl:otherwise>
                <xsl:if test="$part = 'ExternalEvent' and $externalEvents">
                    <xsl:message terminate="yes">Linked custom C23 event groups are unsupported.</xsl:message>
                </xsl:if>
                <xsl:call-template name="c-singleton">
                    <xsl:with-param name="class" select="$class" />
                    <xsl:with-param name="fields">
                        <xsl:for-each select="$selected[$action or $event]">
<xsl:text>    GDNode* NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(),2)) - 65536" />;
</xsl:for-each>
                    </xsl:with-param>
                    <xsl:with-param name="includes">
                        <xsl:if test="$selected">
                            <xsl:call-template name="c-helpers" />
                            <xsl:choose>
                                <xsl:when test="$action or $event or $condition">
                                    <xsl:if test="$action"><xsl:call-template name="action-includes"><xsl:with-param name="nodes" select="$selected" /></xsl:call-template></xsl:if>
                                    <xsl:if test="$condition"><xsl:call-template name="condition-includes"><xsl:with-param name="nodes" select="$selected" /></xsl:call-template></xsl:if>
                                    <xsl:call-template name="callbacks"><xsl:with-param name="nodes" select="$selected" /></xsl:call-template>
                                </xsl:when>
                                <xsl:otherwise>
                                    <xsl:for-each select="$selected[(number(substring(generate-id(),2)) - 65536) mod 10 &lt; 5][1] | $selected[(number(substring(generate-id(),2)) - 65536) mod 10 &gt;= 5][1]">
                                        <xsl:variable name="id" select="number(substring(generate-id(),2)) - 65536" />
                                        <xsl:variable name="p" select="floor(($id mod 10) div 5)" />

<xsl:text>#include "org/allbinary/game/canvas/node/</xsl:text><xsl:choose><xsl:when test="self::actions">action/</xsl:when><xsl:otherwise>builtin/</xsl:otherwise></xsl:choose><xsl:value-of select="$gd" /><xsl:choose><xsl:when test="self::actions"><xsl:value-of select="$part" /></xsl:when><xsl:otherwise>BuiltIn</xsl:otherwise></xsl:choose><xsl:value-of select="$p" />GDNodes.h"

                                    </xsl:for-each>
                                </xsl:otherwise>
                            </xsl:choose>
                        </xsl:if>
                    </xsl:with-param>
                    <xsl:with-param name="registration">
                        <xsl:if test="($action or $event or $condition) and $selected">
    GDNode_register();
    const char* type = "<xsl:value-of select="$class" />_Node";
    java_register_class(type, "GDNode");
    java_register_method(type, "process", (void*)run);
    java_register_method(type, "processGD", (void*)runGD);
    java_register_method(type, "processReleased", (void*)release);
    java_register_method(type, "processIndex", (void*)runIndex);
    java_register_method(type, "processMotion", (void*)motion);
    java_register_method(type, "processCreate", (void*)create);
    java_register_method(type, "processCreateGD", (void*)createGD);
    java_register_method(type, "processEnd", (void*)finish);
    java_register_method(type, "run", (void*)tick);
                        </xsl:if>
                    </xsl:with-param>
                    <xsl:with-param name="setup">
                        <xsl:for-each select="$selected">
                            <xsl:variable name="id" select="number(substring(generate-id(),2)) - 65536" />
                            <xsl:variable name="p" select="floor(($id mod 10) div 5)" />
                            <xsl:choose>
                                <xsl:when test="$action or $event">
<xsl:text>    self-&gt;NODE_</xsl:text><xsl:value-of select="$id" /> = makeNode("<xsl:value-of select="$class" />_Node", <xsl:value-of select="$id" />);
</xsl:when>
                                <xsl:otherwise>
<xsl:text>    if (NODE(</xsl:text><xsl:value-of select="$id" />)) java_throw(java_exception_new("RuntimeException", "duplicate node <xsl:value-of select="$id" />"));
    NODE(<xsl:value-of select="$id" />) = <xsl:choose>
                                        <xsl:when test="$condition">makeNode("<xsl:value-of select="$class" />_Node", <xsl:value-of select="$id" />)</xsl:when>
                                        <xsl:otherwise><xsl:value-of select="$gd" /><xsl:choose><xsl:when test="self::actions"><xsl:value-of select="$part" /></xsl:when><xsl:otherwise>BuiltIn</xsl:otherwise></xsl:choose><xsl:value-of select="$p" />GDNodes_getInstance()-&gt;NODE_<xsl:value-of select="$id" /></xsl:otherwise>
                                    </xsl:choose><xsl:text>;
</xsl:text>
                                    <xsl:if test="type/value = 'SourisSurObjet'">
    JAVA_CALL(GDNodeUtil_getOrCreateInstance(GDNodeUtil_getInstance(), <xsl:value-of select="$index" />)-&gt;runnableList, add, NODE(<xsl:value-of select="$id" />));
</xsl:if>
                                </xsl:otherwise>
                            </xsl:choose>
                        </xsl:for-each>
                    </xsl:with-param>
                </xsl:call-template>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template name="callbacks">
        <xsl:param name="nodes" />
<xsl:text>
typedef struct { GDNode base; GDGameLayer* created; bool released; } EventNode;
typedef enum { NORMAL, SELECTED, INDEXED, MOTION, RELEASE, CREATE, CREATE_GD, END_NODE, TICK } Mode;
static GDNode* makeNode(const char* type, int32_t id) {
    EventNode* node = java_object_alloc(sizeof(*node), type);
    GDNode_init(&amp;node-&gt;base, id);
    node-&gt;released = true;
    return &amp;node-&gt;base;
}
static bool dispatch(GDNode* node, Mode mode, GDGameLayer** layers, int32_t idx, MotionGestureEvent* gesture, MotionGestureInput* last);
static bool run(GDNode* n) { GDNode_processStats(n); return dispatch(n, NORMAL, TEMP, -1, nullptr, nullptr); }
static bool runGD(GDNode* n, GDGameLayer** layers) { return dispatch(n, SELECTED, layers, -1, nullptr, nullptr); }
static bool create(GDNode* n) { return dispatch(n, CREATE, TEMP, -1, nullptr, nullptr); }
static bool createGD(GDNode* n, GDGameLayer** layers) { return dispatch(n, CREATE_GD, layers, -1, nullptr, nullptr); }
static bool release(GDNode* n) { return dispatch(n, RELEASE, TEMP, -1, nullptr, nullptr); }
static bool runIndex(GDNode* n, int32_t i) { return dispatch(n, INDEXED, TEMP, i, nullptr, nullptr); }
static bool motion(GDNode* n, MotionGestureEvent* m, MotionGestureInput* last) { return dispatch(n, MOTION, TEMP, -1, m, last); }
static void finish(GDNode* n) { dispatch(n, END_NODE, TEMP, -1, nullptr, nullptr); }
static void tick(GDNode* n) { dispatch(n, TICK, TEMP, -1, nullptr, nullptr); }

static bool invoke(GDNode* n, Mode mode, GDGameLayer** layers, int32_t idx, MotionGestureEvent* gesture, MotionGestureInput* last) {
    switch (mode) {
        case SELECTED: return RUN_GD(n, layers);
        case INDEXED: return RUN_INDEX(n, idx);
        case RELEASE: return RUN(n, processReleased);
        case MOTION: return RUN_MOTION(n, gesture, last);
        default: return RUN(n, process);
    }
}
#define CALL(i) invoke(NODE(i), mode, layers, idx, gesture, last)
static bool dispatch(GDNode* node, Mode mode, GDGameLayer** layers, int32_t idx, MotionGestureEvent* gesture, MotionGestureInput* last) {
    EventNode* state = (EventNode*)node;
    switch (node-&gt;name) {
</xsl:text>
        <xsl:for-each select="$nodes">
<xsl:text>        case </xsl:text><xsl:value-of select="number(substring(generate-id(),2)) - 65536" />: {
            <xsl:choose>
                <xsl:when test="self::actions"><xsl:call-template name="action" /></xsl:when>
                <xsl:when test="self::events"><xsl:call-template name="event" /></xsl:when>
                <xsl:otherwise><xsl:call-template name="condition" /></xsl:otherwise>
            </xsl:choose>
<xsl:text>        }
</xsl:text>
        </xsl:for-each>
<xsl:text>        default: java_throw(java_exception_new("RuntimeException", "Unknown event node"));
    }
    return false;
}
</xsl:text>
    </xsl:template>

    <xsl:template name="event">
        <xsl:variable name="kind" select="substring-after(type, 'BuiltinCommonInstructions::')" />
        <xsl:choose>
            <xsl:when test="disabled = 'true' or $kind = 'Comment' or $kind = 'Group'">
            /* Group children run from the scene dispatcher. */
            return true;
            </xsl:when>
            <xsl:when test="$kind = 'ForEach'">
                <xsl:variable name="target" select="object" />
                <xsl:variable name="group" select="$scene/objectsGroups[name = $target]" />
            if (mode == RELEASE || mode == INDEXED) return false;
            layers = TEMP;
            mode = SELECTED;
                <xsl:choose>
                    <xsl:when test="$group">
            BasicArrayList* lists = SCENE-&gt;<xsl:value-of select="$target" />GDGameLayerListOfList;
            for (int g = 0; g &lt; SIZE(lists); ++g) {
                BasicArrayList* list = JAVA_CALL(lists, get, g);
                    </xsl:when>
                    <xsl:otherwise>
            BasicArrayList* list = SCENE-&gt;<xsl:value-of select="$target" />GDGameLayerList;
                    </xsl:otherwise>
                </xsl:choose>
            for (int i = 0; i &lt; SIZE(list);) {
                int size = SIZE(list);
                layers[<xsl:call-template name="slot"><xsl:with-param name="name" select="$target" /></xsl:call-template>] = AT(list, i);
                <xsl:call-template name="children" />
                if (SIZE(list) &gt;= size) ++i;
            }
                <xsl:if test="$group">            }
</xsl:if>
            return true;
            </xsl:when>
            <xsl:when test="$kind = 'Standard' or ($kind = 'While' and whileConditions)">
                <xsl:if test="conditions[type/value='SourisBouton' or type/value='SourisSurObjet' or type/value='AnyKeyPressed' or type/value='KeyFromTextPressed']">
            if (mode == NORMAL || mode == INDEXED) return true;
                </xsl:if>
                <xsl:choose>
                    <xsl:when test="conditions[starts-with(type/value,'BuiltinCommonInstructions::')]">
                        <xsl:for-each select="conditions">
            CALL(<xsl:value-of select="number(substring(generate-id(),2))-65536" />);
</xsl:for-each>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:if test="conditions or whileConditions">
                            <xsl:choose><xsl:when test="whileConditions">
            if (mode == RELEASE || mode == INDEXED) return false;
            while (</xsl:when><xsl:otherwise>
            if (</xsl:otherwise></xsl:choose>
                            <xsl:for-each select="conditions | whileConditions">
                                <xsl:if test="position() &gt; 1"> &amp;&amp; </xsl:if>CALL(<xsl:value-of select="number(substring(generate-id(),2))-65536" />)</xsl:for-each>) {
                        </xsl:if>
                        <xsl:if test="conditions[type/value = 'CollisionNP']">
                if (mode == NORMAL) mode = SELECTED;
                        </xsl:if>
                        <xsl:call-template name="children" />
                        <xsl:if test="conditions or whileConditions">
            }
                        </xsl:if>
                    </xsl:otherwise>
                </xsl:choose>
            return true;
            </xsl:when>
            <xsl:otherwise><xsl:message terminate="yes">Unsupported C23 event <xsl:value-of select="type" /></xsl:message></xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template name="children">
        <xsl:for-each select="actions | events[type != 'BuiltinCommonInstructions::Comment']">
            <xsl:variable name="id" select="number(substring(generate-id(),2))-65536" />
            <xsl:choose>
                <xsl:when test="type/value='Create'">
                if (mode == SELECTED) RUN_GD(NODE(<xsl:value-of select="$id" />), TEMP);
                else if (mode != RELEASE) RUN(NODE(<xsl:value-of select="$id" />), processCreate);
                </xsl:when>
                <xsl:otherwise>
                CALL(<xsl:value-of select="$id" />);
                </xsl:otherwise>
            </xsl:choose>
        </xsl:for-each>
        <xsl:for-each select="actions[type/value='Create']">
                if (mode == RELEASE) CALL(<xsl:value-of select="number(substring(generate-id(),2))-65536" />);
                else JAVA_CALL(NODE(<xsl:value-of select="number(substring(generate-id(),2))-65536" />), processEnd);
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
