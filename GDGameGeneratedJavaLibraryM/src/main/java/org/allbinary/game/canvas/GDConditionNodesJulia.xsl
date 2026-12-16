<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/condition/GDConditionUtils.xsl" />
    <xsl:template name="key-handlers">
        <xsl:param name="nodes" />
        <xsl:for-each select="$nodes[type/value='AnyKeyPressed' or type/value='KeyFromTextPressed']">
            <xsl:variable name="id" select="number(substring(generate-id(),2))-65536" />
            <xsl:variable name="any" select="type/value='AnyKeyPressed'" />
            <xsl:variable name="args">(this::GDKeyHandler<xsl:value-of select="$id" />, manager::jOverloadType(:AllBinaryLayerManager), key::jOverloadType(:<xsl:choose><xsl:when test="$any">Integer</xsl:when><xsl:otherwise>GameKeyEvent</xsl:otherwise></xsl:choose>))</xsl:variable>
# extends GDRGameInputProcessor: generated key callback
mutable struct GDKeyHandler<xsl:value-of select="$id" /> &lt;: JObject
    game::Any
    GDKeyHandler<xsl:value-of select="$id" />() = new(nothing)
end

function process<xsl:if test="not($any)">Event</xsl:if><xsl:value-of select="$args" />
    game = this.game
    AllBinary.process<xsl:if test="not($any)">Event</xsl:if>(this.releasedGameInputProcessor, manager, key)
            <xsl:for-each select="../actions | ../events[type!='BuiltinCommonInstructions::Comment']">
    AllBinary.process(<xsl:call-template name="node-ref" />)
            </xsl:for-each>
    nothing
end

function processReleased<xsl:if test="not($any)">Event</xsl:if><xsl:value-of select="$args" />
    game = this.game
            <xsl:for-each select="../actions | ../events[type!='BuiltinCommonInstructions::Comment']">
    AllBinary.processReleased(<xsl:call-template name="node-ref" />)
            </xsl:for-each>
    AllBinary.processReleased<xsl:if test="not($any)">Event</xsl:if>(this.releasedGameInputProcessor, manager, key)
    nothing
end
        </xsl:for-each>
    </xsl:template>

    <xsl:template name="compare">
        <xsl:choose>
            <xsl:when test="parameters[2]='='"> == </xsl:when>
            <xsl:when test="parameters[2]='&lt;' or parameters[2]='&gt;' or parameters[2]='&lt;=' or parameters[2]='&gt;=' or parameters[2]='!='"><xsl:text> </xsl:text><xsl:value-of select="parameters[2]" /><xsl:text> </xsl:text></xsl:when>
            <xsl:otherwise><xsl:message terminate="yes">Unsupported Julia comparison operator.</xsl:message></xsl:otherwise>
        </xsl:choose>
        <xsl:call-template name="expr"><xsl:with-param name="s" select="parameters[3]" /><xsl:with-param name="object" select="parameters[1]" /></xsl:call-template>
    </xsl:template>



    <xsl:template name="condition">
        <xsl:variable name="id" select="number(substring(generate-id(),2))-65536" />
        <xsl:variable name="t" select="type/value" />
        <xsl:variable name="target" select="parameters[1]" />
        <xsl:if test="type/inverted='true'"><xsl:message terminate="yes">Unsupported inverted Julia condition.</xsl:message></xsl:if>
        <xsl:if test="not($t='SourisSurObjet' or $t='SourisBouton')">
    mode === :release &amp;&amp; return true
        </xsl:if>
        <xsl:choose>
            <xsl:when test="$t='DepartScene'">
    return AllBinary.getInstance(GameGlobalsFactory).newCanvas
            </xsl:when>
            <xsl:when test="$t='VarScene' or $t='NumberVariable'">
    return <xsl:choose>
                    <xsl:when test="$scene/variables[name=$target]">scene</xsl:when>
                    <xsl:when test="/game/variables[name=$target]">game</xsl:when>
                    <xsl:otherwise><xsl:message terminate="yes">Missing Julia variable <xsl:value-of select="$target" /></xsl:message></xsl:otherwise>
                </xsl:choose>.<xsl:value-of select="$target" /><xsl:call-template name="compare" />
            </xsl:when>
            <xsl:when test="$t='Timer'">
    timer = scene.<xsl:value-of select="translate(parameters[3],'&quot;','')" />TimeDelayHelper
    timer.delay = jNarrow(Int32, <xsl:call-template name="expr"><xsl:with-param name="s" select="concat('1000 * ', parameters[2])" /></xsl:call-template>)
    return AllBinary.isTime(timer, AllBinary.getInstance(GameTickTimeDelayHelperFactory).startTime)
            </xsl:when>
            <xsl:when test="$t='NbObjet'">
    return AllBinary.getGroupSize(AllBinary.getInstance(GroupLayerManagerListener), scene.<xsl:value-of select="$target" />GroupInterface)<xsl:call-template name="compare" />
            </xsl:when>
            <xsl:when test="$t='SoundStopped'">
    # J2SE's SoundStopped condition accepts every channel.
    true
            </xsl:when>
            <xsl:when test="$t='PosX' or $t='PosY'">
                <xsl:variable name="each" select="ancestor::events[type='BuiltinCommonInstructions::ForEach' and object=$target]" />
                <xsl:choose>
                    <xsl:when test="$each">
    mode === :selected || return false
    layer = layers[<xsl:call-template name="slot"><xsl:with-param name="name" select="$target" /></xsl:call-template> + 1]
                    </xsl:when>
                    <xsl:otherwise>
    list = scene.<xsl:value-of select="$target" />GDGameLayerList
    for i in Int32(0):(AllBinary.size(list) - Int32(1))
        layer = AllBinary.get(list, i)
                    </xsl:otherwise>
                </xsl:choose>
        obj = layer.gdObject
        if AllBinary.get<xsl:value-of select="substring($t,4)" />P(layer)<xsl:call-template name="compare" />
            return true
        end
                <xsl:if test="not($each)">    end
</xsl:if>
    false
            </xsl:when>
            <xsl:when test="$t='KeyFromTextPressed' or $t='AnyKeyPressed'">
    handler = GDKeyHandler<xsl:value-of select="$id" />()
    jInitBase(:GDRGameInputProcessor, handler)
    handler.game = game
                <xsl:choose>
                    <xsl:when test="$t='AnyKeyPressed'">
    scene.anyKeyProcessorArray[1] = handler
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:variable name="key"><xsl:call-template name="generateCanvasKeyFromGDNameHack"><xsl:with-param name="key" select="parameters[2]" /></xsl:call-template></xsl:variable>
                        <xsl:if test="$key='Canvas.UNKNOWN'"><xsl:message terminate="yes">Unknown Julia input key.</xsl:message></xsl:if>
    key = staticGet_<xsl:value-of select="substring-after($key,'.')" />(Canvas)
    scene.inputProcessorArray[key + 1] = handler
    for i in Base.eachindex(scene.unmappedInputProcessorArray)
        if i != key + 1
            scene.unmappedInputProcessorArray[i] = AllBinary.getInstance(GameInputProcessor)
        end
    end
                    </xsl:otherwise>
                </xsl:choose>
    <xsl:call-template name="node-ref" /> = AllBinary.newGDNode(Int32(<xsl:value-of select="$id" />))
    true
            </xsl:when>
            <xsl:when test="$t='SourisBouton'">
    if mode === :motion
        input = AllBinary.getMotionGesture(gesture)
        touch = AllBinary.getInstance(TouchMotionGestureFactory)
        input === touch.RELEASED &amp;&amp; (this.released = true)
        input === touch.PRESSED &amp;&amp; (this.released = false)
        this.released &amp;&amp; return false
    end
                <xsl:for-each select=".."><xsl:call-template name="children" /></xsl:for-each>
    true
            </xsl:when>
            <xsl:when test="$t='SourisSurObjet'">
    if mode === :motion
        list = scene.<xsl:value-of select="$target" />GDGameLayerList
        point = AllBinary.getCurrentPoint(gesture)
        for i in Int32(0):(AllBinary.size(list) - Int32(1))
            layer = AllBinary.get(list, i)
            if AllBinary.isInside(AllBinary.getInstance(RectangleCollisionUtil), AllBinary.getXP(layer),
                    AllBinary.getYP(layer) - Int32(2), AllBinary.getX2(layer), AllBinary.getY2(layer) + Int32(2),
                    AllBinary.getX(point), AllBinary.getY(point)) &amp;&amp; last === AllBinary.getInstance(TouchMotionGestureFactory).PRESSED
                return AllBinary.process(this)
            end
        end
        AllBinary.processReleased(this)
        return false
    end
    if mode === :release || mode === :tick
        if mode === :release
            this.currentRunnable === AllBinary.getInstance(NullRunnable) &amp;&amp; return true
            this.currentRunnable = AllBinary.getInstance(NullRunnable)
        end
                <xsl:for-each select=".."><xsl:call-template name="children" /></xsl:for-each>
    else
        this.currentRunnable = this
    end
    true
            </xsl:when>
            <xsl:when test="$t='BuiltinCommonInstructions::And' or $t='BuiltinCommonInstructions::Or'">
                <xsl:variable name="all" select="$t='BuiltinCommonInstructions::And'" />
    matched = <xsl:value-of select="$all" />
                <xsl:for-each select="subInstructions">
                    <xsl:choose>
                        <xsl:when test="$all">
<xsl:text>
    </xsl:text><xsl:call-template name="invoke" /> || (matched = false)
                        </xsl:when>
                        <xsl:otherwise>
    matched = matched || <xsl:call-template name="invoke" />
                        </xsl:otherwise>
                    </xsl:choose>
                </xsl:for-each>
    matched || return false
                <xsl:for-each select=".."><xsl:call-template name="children" /></xsl:for-each>
    true
            </xsl:when>
            <xsl:when test="$t='CollisionNP'">
                <xsl:variable name="left"><xsl:call-template name="slot"><xsl:with-param name="name" select="parameters[1]" /></xsl:call-template></xsl:variable>
                <xsl:variable name="right"><xsl:call-template name="slot"><xsl:with-param name="name" select="parameters[2]" /></xsl:call-template></xsl:variable>
    found = false
                <xsl:for-each select="parameters[position() &lt;= 2]">
                    <xsl:variable name="list" select="concat('scene.', ., 'GDGameLayerList')" />
                    <xsl:variable name="name" select="." />
                    <xsl:choose>
                        <xsl:when test="$scene/objectsGroups[name=$name]">
    for g<xsl:value-of select="position()" /> in Int32(0):(AllBinary.size(<xsl:value-of select="$list" />OfList) - Int32(1))
        list<xsl:value-of select="position()" /> = AllBinary.get(<xsl:value-of select="$list" />OfList, g<xsl:value-of select="position()" />)
                        </xsl:when>
                        <xsl:otherwise>
    list<xsl:value-of select="position()" /> = <xsl:value-of select="$list" />
                        </xsl:otherwise>
                    </xsl:choose>
                </xsl:for-each>
    for i in (mode === :indexed ? idx : Int32(0)):(AllBinary.size(list1) - Int32(1))
        first = AllBinary.get(list1, i)
        for j in Int32(0):(AllBinary.size(list2) - Int32(1))
            second = AllBinary.get(list2, j)
            AllBinary.isCollision(AllBinary.getCollidableInferface(first), first, second) || continue
            AllBinary.isDestroyed(first) &amp;&amp; return found
            layers[1] = first
            layers[2] = second
            layers[<xsl:value-of select="$left" /> + 1] = first
            layers[<xsl:value-of select="number($right) + count(//objects | //objectsGroups)" /> + 1] = second
            found = true
        end
        mode === :indexed &amp;&amp; break
    end
                <xsl:for-each select="parameters[position() &lt;= 2]">
                    <xsl:variable name="name" select="." />
                    <xsl:if test="$scene/objectsGroups[name=$name]">    end
</xsl:if>
                </xsl:for-each>
    found
            </xsl:when>
            <xsl:otherwise><xsl:message terminate="yes">Unsupported Julia condition <xsl:value-of select="$t" />.</xsl:message></xsl:otherwise>
        </xsl:choose>
    </xsl:template>
</xsl:stylesheet>