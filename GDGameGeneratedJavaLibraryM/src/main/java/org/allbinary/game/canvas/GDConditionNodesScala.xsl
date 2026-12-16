<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/condition/GDConditionUtils.xsl" />
    <xsl:template name="key-handlers">
        <xsl:param name="nodes" />
        <xsl:for-each select="$nodes[type/value='AnyKeyPressed' or type/value='KeyFromTextPressed']">
            <xsl:variable name="id" select="number(substring(generate-id(),2))-65536" />
            <xsl:variable name="any" select="type/value='AnyKeyPressed'" />
            <xsl:variable name="args">(manager: AllBinaryLayerManager, key: <xsl:choose><xsl:when test="$any">Integer</xsl:when><xsl:otherwise>GameKeyEvent</xsl:otherwise></xsl:choose>)</xsl:variable>
private final class GDKeyHandler<xsl:value-of select="$id" /> extends GDRGameInputProcessor {
    private val game = GDGameGlobals.getInstance()

    override def process<xsl:if test="not($any)">Event</xsl:if><xsl:value-of select="$args" />: Unit = {
        this.releasedGameInputProcessor.process<xsl:if test="not($any)">Event</xsl:if>(manager, key)
            <xsl:for-each select="../actions | ../events[type!='BuiltinCommonInstructions::Comment']">
<xsl:text>        </xsl:text><xsl:call-template name="node-ref" />.process()
            </xsl:for-each>
    }
    override def processReleased<xsl:if test="not($any)">Event</xsl:if><xsl:value-of select="$args" />: Unit = {
            <xsl:for-each select="../actions | ../events[type!='BuiltinCommonInstructions::Comment']">
<xsl:text>        </xsl:text><xsl:call-template name="node-ref" />.processReleased()
            </xsl:for-each>
        this.releasedGameInputProcessor.processReleased<xsl:if test="not($any)">Event</xsl:if>(manager, key)
    }
}
        </xsl:for-each>
    </xsl:template>

    <xsl:template name="compare">
        <xsl:choose>
            <xsl:when test="parameters[2]='='"> == </xsl:when>
            <xsl:when test="parameters[2]='&lt;' or parameters[2]='&gt;' or parameters[2]='&lt;=' or parameters[2]='&gt;=' or parameters[2]='!='"><xsl:text> </xsl:text><xsl:value-of select="parameters[2]" /><xsl:text> </xsl:text></xsl:when>
            <xsl:otherwise><xsl:message terminate="yes">Unsupported Scala comparison operator.</xsl:message></xsl:otherwise>
        </xsl:choose>
        <xsl:call-template name="expr"><xsl:with-param name="s" select="parameters[3]" /><xsl:with-param name="object" select="parameters[1]" /></xsl:call-template>
    </xsl:template>


    <xsl:template name="condition">
        <xsl:variable name="id" select="number(substring(generate-id(),2))-65536" />
        <xsl:variable name="t" select="type/value" />
        <xsl:variable name="target" select="parameters[1]" />
        <xsl:if test="type/inverted='true'"><xsl:message terminate="yes">Unsupported inverted Scala condition.</xsl:message></xsl:if>
        <xsl:if test="not($t='SourisSurObjet' or $t='SourisBouton')">
            if (mode == GDInvocation.Release) return true
        </xsl:if>
        <xsl:choose>
            <xsl:when test="$t='DepartScene'">
            return GameGlobalsFactory.getInstance().newCanvas
            </xsl:when>
            <xsl:when test="$t='VarScene' or $t='NumberVariable'">
            return <xsl:choose>
                    <xsl:when test="$scene/variables[name=$target]">scene</xsl:when>
                    <xsl:when test="/game/variables[name=$target]">game</xsl:when>
                    <xsl:otherwise><xsl:message terminate="yes">Missing Scala variable <xsl:value-of select="$target" /></xsl:message></xsl:otherwise>
                </xsl:choose>.<xsl:value-of select="$target" /><xsl:call-template name="compare" />
            </xsl:when>
            <xsl:when test="$t='Timer'">
            val timer = scene.<xsl:value-of select="translate(parameters[3],'&quot;','')" />TimeDelayHelper
            timer.delay = (1000 * <xsl:call-template name="expr"><xsl:with-param name="s" select="parameters[2]" /></xsl:call-template>).toInt
            return timer.isTime(GameTickTimeDelayHelperFactory.getInstance().startTime)
            </xsl:when>
            <xsl:when test="$t='NbObjet'">
            return GroupLayerManagerListener.getInstance().getGroupSize(scene.<xsl:value-of select="$target" />GroupInterface)<xsl:call-template name="compare" />
            </xsl:when>
            <xsl:when test="$t='SoundStopped'">
            // GDSoundStoppedConditionGDNode accepts all channels in the desktop Java build.
            return true
            </xsl:when>
            <xsl:when test="$t='PosX' or $t='PosY'">
                <xsl:variable name="each" select="ancestor::events[type='BuiltinCommonInstructions::ForEach' and object=$target]" />
                <xsl:choose>
                    <xsl:when test="$each">
            if (mode != GDInvocation.Selected) return false
            val layer = layers(<xsl:call-template name="slot"><xsl:with-param name="name" select="$target" /></xsl:call-template>)
                    </xsl:when>
                    <xsl:otherwise>
            val list = scene.<xsl:value-of select="$target" />GDGameLayerList
            var i = 0
            while (i &lt; list.size()) {
                val layer = list.get(i).asInstanceOf[GDGameLayer]
                    </xsl:otherwise>
                </xsl:choose>
                val obj = layer.gdObject
                if (layer.get<xsl:value-of select="substring($t,4)" />P()<xsl:call-template name="compare" />) return true
                <xsl:if test="not($each)">i += 1
            }</xsl:if>
            return false
            </xsl:when>
            <xsl:when test="$t='KeyFromTextPressed' or $t='AnyKeyPressed'">
                <xsl:variable name="any" select="$t='AnyKeyPressed'" />
            val handler = new GDKeyHandler<xsl:value-of select="$id" />
                <xsl:choose>
                    <xsl:when test="$any">
            scene.anyKeyProcessorArray(0) = handler
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:variable name="key"><xsl:call-template name="generateCanvasKeyFromGDNameHack"><xsl:with-param name="key" select="parameters[2]" /></xsl:call-template></xsl:variable>
                        <xsl:if test="$key='Canvas.UNKNOWN'"><xsl:message terminate="yes">Unknown Scala key.</xsl:message></xsl:if>
            val key = Canvas.<xsl:value-of select="substring-after($key,'.')" />
            scene.inputProcessorArray(key) = handler
            for (i &lt;- scene.unmappedInputProcessorArray.indices) {
                if (i != key) scene.unmappedInputProcessorArray(i) = GameInputProcessor.getInstance()
            }
                    </xsl:otherwise>
                </xsl:choose>
            <xsl:call-template name="node-ref" /> = new GDNode(<xsl:value-of select="$id" />)
            return true
            </xsl:when>
            <xsl:when test="$t='SourisBouton'">
            if (mode == GDInvocation.Motion)
            {
                val input = gesture.getMotionGesture()
                val touch = TouchMotionGestureFactory.getInstance()
                if (input eq touch.RELEASED) released = true
                if (input eq touch.PRESSED) released = false
                if (released) return false
            }
                <xsl:for-each select=".."><xsl:call-template name="children" /></xsl:for-each>
            return true
            </xsl:when>
            <xsl:when test="$t='SourisSurObjet'">
            if (mode == GDInvocation.Motion)
            {
                val list = scene.<xsl:value-of select="$target" />GDGameLayerList
                val point = gesture.getCurrentPoint()
                var i = 0
                while (i &lt; list.size()) {
                    val layer = list.get(i).asInstanceOf[GDGameLayer]
                    if (RectangleCollisionUtil.getInstance().isInside(layer.getXP(), layer.getYP() - 2,
                        layer.getX2(), layer.getY2() + 2, point.getX(), point.getY())
                        &amp;&amp; (last eq TouchMotionGestureFactory.getInstance().PRESSED)) return this.process()
                    i += 1
                }
                this.processReleased()
                return false
            }
            if (mode == GDInvocation.Release || mode == GDInvocation.Tick)
            {
                if (mode == GDInvocation.Release)
                {
                    if (this.currentRunnable eq NullRunnable.getInstance()) return true
                    this.currentRunnable = NullRunnable.getInstance()
                }
                <xsl:for-each select=".."><xsl:call-template name="children" /></xsl:for-each>
            }
            else this.currentRunnable = this
            return true
            </xsl:when>
            <xsl:when test="$t='BuiltinCommonInstructions::And' or $t='BuiltinCommonInstructions::Or'">
                <xsl:variable name="all" select="$t='BuiltinCommonInstructions::And'" />
            var matched = <xsl:value-of select="$all" />
                <xsl:for-each select="subInstructions">
                    <xsl:choose>
                        <xsl:when test="$all">
            if (!<xsl:call-template name="invoke" />) matched = false
                        </xsl:when>
                        <xsl:otherwise>
            matched = matched || <xsl:call-template name="invoke" />
                        </xsl:otherwise>
                    </xsl:choose>
                </xsl:for-each>
            if (!matched) return false
                <xsl:for-each select=".."><xsl:call-template name="children" /></xsl:for-each>
            return true
            </xsl:when>
            <xsl:when test="$t='CollisionNP'">
                <xsl:variable name="left"><xsl:call-template name="slot"><xsl:with-param name="name" select="parameters[1]" /></xsl:call-template></xsl:variable>
                <xsl:variable name="right"><xsl:call-template name="slot"><xsl:with-param name="name" select="parameters[2]" /></xsl:call-template></xsl:variable>
            var found = false
                <xsl:for-each select="parameters[position() &lt;= 2]">
                    <xsl:variable name="list" select="concat('scene.', ., 'GDGameLayerList')" />
                    <xsl:variable name="name" select="." />
                    <xsl:choose>
                        <xsl:when test="$scene/objectsGroups[name=$name]">
            var g<xsl:value-of select="position()" /> = 0
            while (g<xsl:value-of select="position()" /> &lt; <xsl:value-of select="$list" />OfList.size()) {
                val list<xsl:value-of select="position()" /> = <xsl:value-of select="$list" />OfList.get(g<xsl:value-of select="position()" />).asInstanceOf[BasicArrayList]
                        </xsl:when>
                        <xsl:otherwise>
            val list<xsl:value-of select="position()" /> = <xsl:value-of select="$list" />
                        </xsl:otherwise>
                    </xsl:choose>
                </xsl:for-each>
            var i = if (mode == GDInvocation.Indexed) idx else 0
            while (i &lt; list1.size() &amp;&amp; (mode != GDInvocation.Indexed || i == idx)) {
                val first = list1.get(i).asInstanceOf[GDGameLayer]
                var j = 0
                while (j &lt; list2.size()) {
                    val second = list2.get(j).asInstanceOf[GDGameLayer]
                    if (first.getCollidableInferface().isCollision(first, second)) {
                        if (first.isDestroyed()) return found
                        layers(0) = first
                        layers(1) = second
                        layers(<xsl:value-of select="$left" />) = first
                        layers(<xsl:value-of select="number($right) + count(//objects | //objectsGroups)" />) = second
                        found = true
                    }
                    j += 1
                }
                i += 1
            }
                <xsl:for-each select="parameters[position() &lt;= 2]">
                    <xsl:sort select="count(preceding-sibling::parameters)" data-type="number" order="descending" />
                    <xsl:variable name="name" select="." />
                    <xsl:if test="$scene/objectsGroups[name=$name]">
                g<xsl:value-of select="count(preceding-sibling::parameters)+1" /> += 1
            }
</xsl:if>
                </xsl:for-each>
            return found
            </xsl:when>
            <xsl:otherwise><xsl:message terminate="yes">Unsupported Scala condition <xsl:value-of select="$t" />.</xsl:message></xsl:otherwise>
        </xsl:choose>
    </xsl:template>
</xsl:stylesheet>