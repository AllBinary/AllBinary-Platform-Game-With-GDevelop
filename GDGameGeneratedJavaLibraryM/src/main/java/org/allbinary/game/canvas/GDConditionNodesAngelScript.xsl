<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/condition/GDConditionUtils.xsl" />
    <xsl:template name="key-handlers">
        <xsl:param name="nodes" />
        <xsl:for-each select="$nodes[type/value='AnyKeyPressed' or type/value='KeyFromTextPressed']">
            <xsl:variable name="id" select="number(substring(generate-id(),2))-65536" />
            <xsl:variable name="any" select="type/value='AnyKeyPressed'" />
            <xsl:variable name="args">(AllBinaryLayerManager@ manager, <xsl:choose><xsl:when test="$any">JInteger@</xsl:when><xsl:otherwise>GameKeyEvent@</xsl:otherwise></xsl:choose> key)</xsl:variable>
class GDKeyHandler<xsl:value-of select="$id" /> : GDRGameInputProcessor
{
    GDGameGlobals@ game;

    GameInputProcessor@ initialize()
    {
        this.jinit_GDRGameInputProcessor();
        @game = GDGameGlobals::getInstance();
        return this;
    }

    void process<xsl:if test="not($any)">Event</xsl:if><xsl:value-of select="$args" />
    {
        this.releasedGameInputProcessor.process<xsl:if test="not($any)">Event</xsl:if>(manager, key);
            <xsl:for-each select="../actions | ../events[type!='BuiltinCommonInstructions::Comment']">
<xsl:text>        </xsl:text><xsl:call-template name="node-ref" />.process();
            </xsl:for-each>
    }
    void processReleased<xsl:if test="not($any)">Event</xsl:if><xsl:value-of select="$args" />
    {
            <xsl:for-each select="../actions | ../events[type!='BuiltinCommonInstructions::Comment']">
<xsl:text>        </xsl:text><xsl:call-template name="node-ref" />.processReleased();
            </xsl:for-each>
        this.releasedGameInputProcessor.processReleased<xsl:if test="not($any)">Event</xsl:if>(manager, key);
    }
}
        </xsl:for-each>
    </xsl:template>

    <xsl:template name="compare">
        <xsl:choose>
            <xsl:when test="parameters[2]='='"> == </xsl:when>
            <xsl:when test="parameters[2]='&lt;' or parameters[2]='&gt;' or parameters[2]='&lt;=' or parameters[2]='&gt;=' or parameters[2]='!='"><xsl:text> </xsl:text><xsl:value-of select="parameters[2]" /><xsl:text> </xsl:text></xsl:when>
            <xsl:otherwise><xsl:message terminate="yes">Unsupported AngelScript comparison operator.</xsl:message></xsl:otherwise>
        </xsl:choose>
        <xsl:call-template name="expr"><xsl:with-param name="s" select="parameters[3]" /><xsl:with-param name="object" select="parameters[1]" /></xsl:call-template>
    </xsl:template>


    <xsl:template name="condition">
        <xsl:variable name="id" select="number(substring(generate-id(),2))-65536" />
        <xsl:variable name="t" select="type/value" />
        <xsl:variable name="target" select="parameters[1]" />
        <xsl:if test="type/inverted='true'"><xsl:message terminate="yes">Unsupported inverted AngelScript condition.</xsl:message></xsl:if>
        <xsl:if test="not($t='SourisSurObjet' or $t='SourisBouton')">
            if (mode == GD_RELEASE) return true;
        </xsl:if>
        <xsl:choose>
            <xsl:when test="$t='DepartScene'">
            return GameGlobalsFactory::getInstance().newCanvas;
            </xsl:when>
            <xsl:when test="$t='VarScene' or $t='NumberVariable'">
            return <xsl:choose>
                    <xsl:when test="$scene/variables[name=$target]">scene</xsl:when>
                    <xsl:when test="/game/variables[name=$target]">game</xsl:when>
                    <xsl:otherwise><xsl:message terminate="yes">Missing AngelScript variable <xsl:value-of select="$target" /></xsl:message></xsl:otherwise>
                </xsl:choose>.<xsl:value-of select="$target" /><xsl:call-template name="compare" />;
            </xsl:when>
            <xsl:when test="$t='Timer'">
            TimeDelayHelper@ timer = scene.<xsl:value-of select="translate(parameters[3],'&quot;','')" />TimeDelayHelper;
            timer.delay = int(1000 * <xsl:call-template name="expr"><xsl:with-param name="s" select="parameters[2]" /></xsl:call-template>);
            return timer.isTime(GameTickTimeDelayHelperFactory::getInstance().startTime);
            </xsl:when>
            <xsl:when test="$t='NbObjet'">
            return GroupLayerManagerListener::getInstance().getGroupSize(scene.<xsl:value-of select="$target" />GroupInterface)<xsl:call-template name="compare" />;
            </xsl:when>
            <xsl:when test="$t='SoundStopped'">
            // GDSoundStoppedConditionGDNode accepts all channels in the desktop Java build.
            return true;
            </xsl:when>
            <xsl:when test="$t='PosX' or $t='PosY'">
                <xsl:variable name="each" select="ancestor::events[type='BuiltinCommonInstructions::ForEach' and object=$target]" />
                <xsl:choose>
                    <xsl:when test="$each">
            if (mode != GD_SELECTED) return false;
            GDGameLayer@ layer = layers[<xsl:call-template name="slot"><xsl:with-param name="name" select="$target" /></xsl:call-template>];
                    </xsl:when>
                    <xsl:otherwise>
            BasicArrayList@ list = scene.<xsl:value-of select="$target" />GDGameLayerList;
            for (int i = 0; i &lt; list.size(); ++i)
            {
                GDGameLayer@ layer = cast&lt;GDGameLayer&gt;(list.get(i));
                    </xsl:otherwise>
                </xsl:choose>
                GDObject@ obj = layer.gdObject;
                if (layer.get<xsl:value-of select="substring($t,4)" />P()<xsl:call-template name="compare" />) return true;
                <xsl:if test="not($each)">}</xsl:if>
            return false;
            </xsl:when>
            <xsl:when test="$t='KeyFromTextPressed' or $t='AnyKeyPressed'">
                <xsl:variable name="any" select="$t='AnyKeyPressed'" />
            GameInputProcessor@ handler = GDKeyHandler<xsl:value-of select="$id" />().initialize();
                <xsl:choose>
                    <xsl:when test="$any">
            @scene.anyKeyProcessorArray[0] = handler;
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:variable name="key"><xsl:call-template name="generateCanvasKeyFromGDNameHack"><xsl:with-param name="key" select="parameters[2]" /></xsl:call-template></xsl:variable>
                        <xsl:if test="$key='Canvas.UNKNOWN'"><xsl:message terminate="yes">Unknown AngelScript key.</xsl:message></xsl:if>
            int key = Canvas::<xsl:value-of select="substring-after($key,'.')" />;
            @scene.inputProcessorArray[key] = handler;
            for (uint i = 0; i &lt; scene.unmappedInputProcessorArray.length(); i++)
            {
                if (i != uint(key)) @scene.unmappedInputProcessorArray[i] = GameInputProcessor::getInstance();
            }
                    </xsl:otherwise>
                </xsl:choose>
            @<xsl:call-template name="node-ref" /> = GDNode().jinit_GDNode(<xsl:value-of select="$id" />);
            return true;
            </xsl:when>
            <xsl:when test="$t='SourisBouton'">
            if (mode == GD_MOTION)
            {
                MotionGestureInput@ input = gesture.getMotionGesture();
                TouchMotionGestureFactory@ touch = TouchMotionGestureFactory::getInstance();
                if (input is touch.RELEASED) released = true;
                if (input is touch.PRESSED) released = false;
                if (released) return false;
            }
                <xsl:for-each select=".."><xsl:call-template name="children" /></xsl:for-each>
            return true;
            </xsl:when>
            <xsl:when test="$t='SourisSurObjet'">
            if (mode == GD_MOTION)
            {
                BasicArrayList@ list = scene.<xsl:value-of select="$target" />GDGameLayerList;
                GPoint@ point = gesture.getCurrentPoint();
                for (int i = 0; i &lt; list.size(); ++i)
                {
                    GDGameLayer@ layer = cast&lt;GDGameLayer&gt;(list.get(i));
                    if (RectangleCollisionUtil::getInstance().isInside(layer.getXP(), layer.getYP() - 2,
                        layer.getX2(), layer.getY2() + 2, point.getX(), point.getY())
                        &amp;&amp; last is TouchMotionGestureFactory::getInstance().PRESSED) return this.process();
                }
                this.processReleased();
                return false;
            }
            if (mode == GD_RELEASE || mode == GD_TICK)
            {
                if (mode == GD_RELEASE)
                {
                    if (this.currentRunnable is NullRunnable::getInstance()) return true;
                    @this.currentRunnable = NullRunnable::getInstance();
                }
                <xsl:for-each select=".."><xsl:call-template name="children" /></xsl:for-each>
            }
            else @this.currentRunnable = this;
            return true;
            </xsl:when>
            <xsl:when test="$t='BuiltinCommonInstructions::And' or $t='BuiltinCommonInstructions::Or'">
                <xsl:variable name="all" select="$t='BuiltinCommonInstructions::And'" />
            bool matched = <xsl:value-of select="$all" />;
                <xsl:for-each select="subInstructions">
                    <xsl:choose>
                        <xsl:when test="$all">
            if (!<xsl:call-template name="invoke" />) matched = false;
                        </xsl:when>
                        <xsl:otherwise>
            matched = matched || <xsl:call-template name="invoke" />;
                        </xsl:otherwise>
                    </xsl:choose>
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
                    <xsl:variable name="list" select="concat('scene.', ., 'GDGameLayerList')" />
                    <xsl:variable name="name" select="." />
                    <xsl:choose>
                        <xsl:when test="$scene/objectsGroups[name=$name]">
            for (int g<xsl:value-of select="position()" /> = 0; g<xsl:value-of select="position()" /> &lt; <xsl:value-of select="$list" />OfList.size(); ++g<xsl:value-of select="position()" />)
            {
                BasicArrayList@ list<xsl:value-of select="position()" /> = cast&lt;BasicArrayList&gt;(<xsl:value-of select="$list" />OfList.get(g<xsl:value-of select="position()" />));
                        </xsl:when>
                        <xsl:otherwise>
            BasicArrayList@ list<xsl:value-of select="position()" /> = <xsl:value-of select="$list" />;
                        </xsl:otherwise>
                    </xsl:choose>
                </xsl:for-each>
            for (int i = mode == GD_INDEXED ? idx : 0; i &lt; list1.size(); ++i)
            {
                GDGameLayer@ first = cast&lt;GDGameLayer&gt;(list1.get(i));
                for (int j = 0; j &lt; list2.size(); ++j)
                {
                    GDGameLayer@ second = cast&lt;GDGameLayer&gt;(list2.get(j));
                    if (!first.getCollidableInferface().isCollision(first, second)) continue;
                    if (first.isDestroyed()) return found;
                    @layers[0] = first;
                    @layers[1] = second;
                    @layers[<xsl:value-of select="$left" />] = first;
                    @layers[<xsl:value-of select="number($right) + count(//objects | //objectsGroups)" />] = second;
                    found = true;
                }
                if (mode == GD_INDEXED) break;
            }
                <xsl:for-each select="parameters[position() &lt;= 2]">
                    <xsl:variable name="name" select="." />
                    <xsl:if test="$scene/objectsGroups[name=$name]">            }
</xsl:if>
                </xsl:for-each>
            return found;
            </xsl:when>
            <xsl:otherwise><xsl:message terminate="yes">Unsupported AngelScript condition <xsl:value-of select="$t" />.</xsl:message></xsl:otherwise>
        </xsl:choose>
    </xsl:template>
</xsl:stylesheet>