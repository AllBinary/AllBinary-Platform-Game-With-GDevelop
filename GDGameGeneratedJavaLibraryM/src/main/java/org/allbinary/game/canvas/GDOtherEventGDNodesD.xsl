<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/replace.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDNodeCommonD.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDActionNodesD.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDConditionNodesD.xsl" />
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
                    <xsl:message terminate="yes">Linked custom D event groups are unsupported.</xsl:message>
                </xsl:if>
                <xsl:call-template name="d-class">
                    <xsl:with-param name="class" select="$class" />
                    <xsl:with-param name="package">
                        <xsl:text>org.allbinary.game.canvas</xsl:text>
                        <xsl:if test="$action">.node.action</xsl:if>
                        <xsl:if test="$event">.node.builtin</xsl:if>
                    </xsl:with-param>
                    <xsl:with-param name="base"><xsl:choose>
                        <xsl:when test="$action or $event">JObjectBase</xsl:when>
                        <xsl:otherwise>SpecialAnimation</xsl:otherwise>
                    </xsl:choose></xsl:with-param>
                    <xsl:with-param name="fields">
                        <xsl:for-each select="$selected[$action or $event]">
<xsl:text>    GDNode NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(),2)) - 65536" />;
</xsl:for-each>
                    </xsl:with-param>
                    <xsl:with-param name="setup">
                        <xsl:if test="$selected and not($action or $event)">
        GDGameGlobals game = GDGameGlobals.getInstance();
</xsl:if>
                        <xsl:for-each select="$selected">
                            <xsl:variable name="id" select="number(substring(generate-id(),2)) - 65536" />
                            <xsl:variable name="p" select="floor(($id mod 10) div 5)" />
                            <xsl:choose>
                                <xsl:when test="$action or $event">
<xsl:text>        this.NODE_</xsl:text><xsl:value-of select="$id" /> = new <xsl:value-of select="$class" />_Node(<xsl:value-of select="$id" />);
</xsl:when>
                                <xsl:otherwise>
<xsl:text>        if (</xsl:text><xsl:call-template name="node-ref" /> !is null) throw jthrowable(new JRuntimeException("Duplicate node <xsl:value-of select="$id" />"));
        <xsl:call-template name="node-ref" /> = <xsl:choose>
                                        <xsl:when test="$condition">new <xsl:value-of select="$class" />_Node(<xsl:value-of select="$id" />)</xsl:when>
                                        <xsl:otherwise><xsl:value-of select="$gd" /><xsl:choose><xsl:when test="self::actions"><xsl:value-of select="$part" /></xsl:when><xsl:otherwise>BuiltIn</xsl:otherwise></xsl:choose><xsl:value-of select="$p" />GDNodes.getInstance().NODE_<xsl:value-of select="$id" /></xsl:otherwise>
                                    </xsl:choose><xsl:text>;
</xsl:text>
                                    <xsl:if test="type/value = 'SourisSurObjet'">
        GDNodeUtil.getInstance().getOrCreateInstance(<xsl:value-of select="$index" />).runnableList.add(<xsl:call-template name="node-ref" />);
</xsl:if>
                                </xsl:otherwise>
                            </xsl:choose>
                        </xsl:for-each>
                    </xsl:with-param>
                </xsl:call-template>
                <xsl:if test="($action or $event or $condition) and $selected">
                    <xsl:if test="$condition">static import javax_microedition_lcdui_Canvas;
</xsl:if>
class <xsl:value-of select="$class" />_Node : GDDispatchNode
{
                    <xsl:if test="$condition">    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
</xsl:if>
    this(int id) { super(id); }

    override bool dispatch(GDInvocation mode, GDGameLayer[] layers, int idx, MotionGestureEvent gesture, MotionGestureInput last)
    {
        <xsl:value-of select="$prefix" />Globals scene = <xsl:value-of select="$prefix" />Globals.getInstance();
        switch (nodeId)
        {
                    <xsl:for-each select="$selected">
<xsl:text>        case </xsl:text><xsl:value-of select="number(substring(generate-id(),2)) - 65536" />:
        {
                        <xsl:choose>
                            <xsl:when test="self::actions"><xsl:call-template name="action" /></xsl:when>
                            <xsl:when test="self::events"><xsl:call-template name="event" /></xsl:when>
                            <xsl:otherwise><xsl:call-template name="condition" /></xsl:otherwise>
                        </xsl:choose>
<xsl:text>        }
</xsl:text>
                    </xsl:for-each>
            default: throw jthrowable(new JRuntimeException("Unknown GD node " ~ jstr(nodeId)));
        }
    }
}
                    <xsl:if test="$condition"><xsl:call-template name="key-handlers"><xsl:with-param name="nodes" select="$selected" /></xsl:call-template></xsl:if>
                </xsl:if>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template name="invoke"><xsl:text>invoke(</xsl:text><xsl:call-template name="node-ref" /><xsl:text>, mode, layers, idx, gesture, last)</xsl:text></xsl:template>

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
            if (mode == GDInvocation.release || mode == GDInvocation.indexed) return false;
            layers = game.tempGameLayerArray;
            mode = GDInvocation.selected;
                <xsl:choose>
                    <xsl:when test="$group">
            BasicArrayList lists = scene.<xsl:value-of select="$target" />GDGameLayerListOfList;
            for (int g = 0; g &lt; lists.size(); ++g) {
                BasicArrayList list = jcast!(BasicArrayList)(lists.get(g));
                    </xsl:when>
                    <xsl:otherwise>
            BasicArrayList list = scene.<xsl:value-of select="$target" />GDGameLayerList;
                    </xsl:otherwise>
                </xsl:choose>
            for (int i = 0; i &lt; list.size();) {
                int size = list.size();
                layers[<xsl:call-template name="slot"><xsl:with-param name="name" select="$target" /></xsl:call-template>] = jcast!(GDGameLayer)(list.get(i));
                <xsl:call-template name="children" />
                if (list.size() &gt;= size) ++i;
            }
                <xsl:if test="$group">            }
</xsl:if>
            return true;
            </xsl:when>
            <xsl:when test="$kind = 'Standard' or ($kind = 'While' and whileConditions)">
                <xsl:if test="conditions[type/value='SourisBouton' or type/value='SourisSurObjet' or type/value='AnyKeyPressed' or type/value='KeyFromTextPressed']">
            if (mode == GDInvocation.normal || mode == GDInvocation.indexed) return true;
                </xsl:if>
                <xsl:choose>
                    <xsl:when test="conditions[starts-with(type/value,'BuiltinCommonInstructions::')]">
                        <xsl:for-each select="conditions">
            <xsl:call-template name="invoke" />;
</xsl:for-each>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:if test="conditions or whileConditions">
                            <xsl:choose><xsl:when test="whileConditions">
            if (mode == GDInvocation.release || mode == GDInvocation.indexed) return false;
            while (</xsl:when><xsl:otherwise>
            if (</xsl:otherwise></xsl:choose>
                            <xsl:for-each select="conditions | whileConditions">
                                <xsl:if test="position() &gt; 1"> &amp;&amp; </xsl:if><xsl:call-template name="invoke" /></xsl:for-each>) {
                        </xsl:if>
                        <xsl:if test="conditions[type/value = 'CollisionNP']">
                if (mode == GDInvocation.normal) mode = GDInvocation.selected;
                        </xsl:if>
                        <xsl:call-template name="children" />
                        <xsl:if test="conditions or whileConditions">
            }
                        </xsl:if>
                    </xsl:otherwise>
                </xsl:choose>
            return true;
            </xsl:when>
            <xsl:otherwise><xsl:message terminate="yes">Unsupported D event <xsl:value-of select="type" /></xsl:message></xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template name="children">
        <xsl:for-each select="actions | events[type != 'BuiltinCommonInstructions::Comment']">
            <xsl:variable name="id" select="number(substring(generate-id(),2))-65536" />
            <xsl:choose>
                <xsl:when test="type/value='Create'">
                if (mode == GDInvocation.selected) <xsl:call-template name="node-ref" />.processGD(game.tempGameLayerArray);
                else if (mode != GDInvocation.release) <xsl:call-template name="node-ref" />.processCreate();
                </xsl:when>
                <xsl:otherwise>
                <xsl:call-template name="invoke" />;
                </xsl:otherwise>
            </xsl:choose>
        </xsl:for-each>
        <xsl:for-each select="actions[type/value='Create']">
                if (mode == GDInvocation.release) <xsl:call-template name="invoke" />;
                else <xsl:call-template name="node-ref" />.processEnd();
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
