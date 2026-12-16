<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/replace.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDNodeCommonJulia.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDActionNodesJulia.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDConditionNodesJulia.xsl" />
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
                    <xsl:message terminate="yes">Linked custom Julia event groups are unsupported.</xsl:message>
                </xsl:if>
                <xsl:call-template name="jl-class">
                    <xsl:with-param name="class" select="$class" />
                    <xsl:with-param name="package">
                        <xsl:text>org.allbinary.game.canvas</xsl:text>
                        <xsl:if test="$action">.node.action</xsl:if>
                        <xsl:if test="$event">.node.builtin</xsl:if>
                    </xsl:with-param>
                    <xsl:with-param name="base"><xsl:if test="not($action or $event)">SpecialAnimation</xsl:if></xsl:with-param>
                    <xsl:with-param name="imports">
<xsl:text># java-import javax.microedition.lcdui.Canvas
# java-import org.allbinary.animation.AnimationBehavior
# java-import org.allbinary.animation.special.SpecialAnimation
# java-import org.allbinary.game.GDGameCommandFactory
# java-import org.allbinary.game.input.event.GameKeyEvent
# java-import org.allbinary.game.input.GDRGameInputProcessor
# java-import org.allbinary.game.input.GameInputProcessor
# java-import org.allbinary.game.gd.resource.*
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.canvas.GameGlobalsFactory
# java-import org.allbinary.game.canvas.node.action.*
# java-import org.allbinary.game.canvas.node.builtin.*
# java-import org.allbinary.game.layer.identification.GroupLayerManagerListener
# java-import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
# java-import org.allbinary.time.GameTickTimeDelayHelperFactory
# java-import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
</xsl:text>
                    </xsl:with-param>
                    <xsl:with-param name="fields">
                        <xsl:for-each select="$selected[$action or $event]">
<xsl:text>    NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(),2)) - 65536" />::Any
</xsl:for-each>
                    </xsl:with-param>
                    <xsl:with-param name="setup">
                        <xsl:if test="$selected and not($action or $event)">
    game = AllBinary.getInstance(GDGameGlobals)
</xsl:if>
                        <xsl:for-each select="$selected">
                            <xsl:variable name="id" select="number(substring(generate-id(),2)) - 65536" />
                            <xsl:variable name="p" select="floor(($id mod 10) div 5)" />
                            <xsl:choose>
                                <xsl:when test="$action or $event">
<xsl:text>    this.NODE_</xsl:text><xsl:value-of select="$id" /> = AllBinary.newGDDispatchNode(<xsl:value-of select="$id" />, gdExecute<xsl:value-of select="$id" />)
</xsl:when>
                                <xsl:otherwise>
<xsl:text>    </xsl:text><xsl:call-template name="node-ref" /> === nothing || throw(jNewException("IllegalStateException", "Duplicate node <xsl:value-of select="$id" />"))
    <xsl:call-template name="node-ref" /> = <xsl:choose>
                                        <xsl:when test="$condition">AllBinary.newGDDispatchNode(<xsl:value-of select="$id" />, gdExecute<xsl:value-of select="$id" />)</xsl:when>
                                        <xsl:otherwise>AllBinary.getInstance(<xsl:value-of select="$gd" /><xsl:choose><xsl:when test="self::actions"><xsl:value-of select="$part" /></xsl:when><xsl:otherwise>BuiltIn</xsl:otherwise></xsl:choose><xsl:value-of select="$p" />GDNodes).NODE_<xsl:value-of select="$id" /></xsl:otherwise>
                                    </xsl:choose><xsl:text>
</xsl:text>
                                    <xsl:if test="type/value = 'SourisSurObjet'">
    AllBinary.add(AllBinary.getOrCreateInstance(AllBinary.getInstance(GDNodeUtil), Int32(<xsl:value-of select="$index" />)).runnableList, <xsl:call-template name="node-ref" />)
</xsl:if>
                                </xsl:otherwise>
                            </xsl:choose>
                        </xsl:for-each>
                    </xsl:with-param>
                </xsl:call-template>
                <xsl:if test="$action or $event or $condition">
                    <xsl:for-each select="$selected">
function gdExecute<xsl:value-of select="number(substring(generate-id(),2))-65536" />(this::GDDispatchNode, mode, layers, idx, gesture, last)
    game = this.game
    util = this.util
    scene = AllBinary.getInstance(<xsl:value-of select="$prefix" />Globals)
                        <xsl:choose>
                            <xsl:when test="self::actions"><xsl:call-template name="action" /></xsl:when>
                            <xsl:when test="self::events"><xsl:call-template name="event" /></xsl:when>
                            <xsl:otherwise><xsl:call-template name="condition" /></xsl:otherwise>
                        </xsl:choose>
end
                    </xsl:for-each>
                    <xsl:if test="$condition"><xsl:call-template name="key-handlers"><xsl:with-param name="nodes" select="$selected" /></xsl:call-template></xsl:if>
                </xsl:if>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template name="invoke"><xsl:text>AllBinary.gdInvoke(</xsl:text><xsl:call-template name="node-ref" /><xsl:text>, mode, layers, idx, gesture, last)</xsl:text></xsl:template>

    <xsl:template name="event">
        <xsl:variable name="kind" select="substring-after(type, 'BuiltinCommonInstructions::')" />
        <xsl:choose>
            <xsl:when test="disabled = 'true' or $kind = 'Comment' or $kind = 'Group'">
    # The layout builder schedules active group members separately.
    true
            </xsl:when>
            <xsl:when test="$kind = 'ForEach'">
                <xsl:variable name="target" select="object" />
                <xsl:variable name="group" select="$scene/objectsGroups[name = $target]" />
    (mode === :release || mode === :indexed) &amp;&amp; return false
    layers = game.tempGameLayerArray
    mode = :selected
                <xsl:choose>
                    <xsl:when test="$group">
    lists = scene.<xsl:value-of select="$target" />GDGameLayerListOfList
    for groupIndex in Int32(0):(AllBinary.size(lists) - Int32(1))
        list = AllBinary.get(lists, groupIndex)
                    </xsl:when>
                    <xsl:otherwise>
    list = scene.<xsl:value-of select="$target" />GDGameLayerList
                    </xsl:otherwise>
                </xsl:choose>
    i = Int32(0)
    while i &lt; AllBinary.size(list)
        initialSize = AllBinary.size(list)
        layers[<xsl:call-template name="slot"><xsl:with-param name="name" select="$target" /></xsl:call-template> + 1] = AllBinary.get(list, i)
                <xsl:call-template name="children" />
        if AllBinary.size(list) &gt;= initialSize
            i += Int32(1)
        end
    end
                <xsl:if test="$group">    end
</xsl:if>
    true
            </xsl:when>
            <xsl:when test="$kind = 'Standard' or ($kind = 'While' and whileConditions)">
                <xsl:if test="conditions[type/value='SourisBouton' or type/value='SourisSurObjet' or type/value='AnyKeyPressed' or type/value='KeyFromTextPressed']">
    (mode === :normal || mode === :indexed) &amp;&amp; return true
                </xsl:if>
                <xsl:choose>
                    <xsl:when test="conditions[starts-with(type/value,'BuiltinCommonInstructions::')]">
                        <xsl:for-each select="conditions">
<xsl:text>    </xsl:text><xsl:call-template name="invoke" /><xsl:text>
</xsl:text>
                        </xsl:for-each>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:if test="conditions or whileConditions">
                            <xsl:choose><xsl:when test="whileConditions">
    (mode === :release || mode === :indexed) &amp;&amp; return false
    while </xsl:when><xsl:otherwise>
    if </xsl:otherwise></xsl:choose>
                            <xsl:for-each select="conditions | whileConditions">
                                <xsl:if test="position() &gt; 1"> &amp;&amp; </xsl:if><xsl:call-template name="invoke" /></xsl:for-each><xsl:text>
</xsl:text>
                        </xsl:if>
                        <xsl:if test="conditions[type/value = 'CollisionNP']">
        if mode === :normal
            mode = :selected
        end
                        </xsl:if>
                        <xsl:call-template name="children" />
                        <xsl:if test="conditions or whileConditions">
    end
                        </xsl:if>
                    </xsl:otherwise>
                </xsl:choose>
    true
            </xsl:when>
            <xsl:otherwise><xsl:message terminate="yes">Unsupported Julia event <xsl:value-of select="type" /></xsl:message></xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template name="children">
        <xsl:for-each select="actions | events[type != 'BuiltinCommonInstructions::Comment']">
            <xsl:choose>
                <xsl:when test="type/value='Create'">
        if mode === :selected
            AllBinary.processGD(<xsl:call-template name="node-ref" />, game.tempGameLayerArray)
        elseif mode !== :release
            AllBinary.processCreate(<xsl:call-template name="node-ref" />)
        end
                </xsl:when>
                <xsl:otherwise>
<xsl:text>        </xsl:text><xsl:call-template name="invoke" /><xsl:text>
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:for-each>
        <xsl:for-each select="actions[type/value='Create']">
        if mode === :release
            <xsl:call-template name="invoke" />
        else
            AllBinary.processEnd(<xsl:call-template name="node-ref" />)
        end
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>