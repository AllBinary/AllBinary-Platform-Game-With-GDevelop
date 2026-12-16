<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:template name="sound-class">
        <xsl:variable name="file"><xsl:call-template name="after-lastIndexOf">
            <xsl:with-param name="string" select="translate(parameters[2], '\&quot;', '/')" />
            <xsl:with-param name="char" select="'/'" />
        </xsl:call-template></xsl:variable>
        <xsl:variable name="camel"><xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(substring-before($file, '.'), '_', ' ')" />
        </xsl:call-template></xsl:variable>
        <xsl:value-of select="concat('GD',translate($camel,' ',''),'Sound')" />
    </xsl:template>

    <!-- Find the last top-level operator at the lowest precedence. Splitting there
         preserves left-to-right evaluation and integer division in the Julia runtime. -->
    <xsl:template name="jl-operator">
        <xsl:param name="s" />
        <xsl:param name="i" select="1" />
        <xsl:param name="depth" select="0" />
        <xsl:param name="sum" select="0" />
        <xsl:param name="product" select="0" />
        <xsl:choose>
            <xsl:when test="$i &gt; string-length($s)">
                <xsl:choose><xsl:when test="$sum"><xsl:value-of select="$sum" /></xsl:when><xsl:otherwise><xsl:value-of select="$product" /></xsl:otherwise></xsl:choose>
            </xsl:when>
            <xsl:otherwise>
                <xsl:variable name="ch" select="substring($s,$i,1)" />
                <xsl:variable name="binary" select="$depth=0 and $i &gt; 1 and not(contains('+-*/',substring($s,$i - 1,1)))" />
                <xsl:call-template name="jl-operator">
                    <xsl:with-param name="s" select="$s" />
                    <xsl:with-param name="i" select="$i+1" />
                    <xsl:with-param name="depth" select="$depth + number($ch='(') - number($ch=')')" />
                    <xsl:with-param name="sum" select="$sum + number($binary and contains('+-',$ch))*($i - $sum)" />
                    <xsl:with-param name="product" select="$product + number($binary and contains('*/',$ch))*($i - $product)" />
                </xsl:call-template>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template name="expr">
        <xsl:param name="s" />
        <xsl:param name="object" select="''" />
        <xsl:variable name="v" select="translate($s,' &#9;&#10;&#13;','')" />
        <xsl:variable name="pos"><xsl:call-template name="jl-operator"><xsl:with-param name="s" select="$v" /></xsl:call-template></xsl:variable>
        <xsl:variable name="function" select="substring-before($v,'(')" />
        <xsl:variable name="param" select="substring($v,string-length($function)+2,string-length($v)-string-length($function)-2)" />
        <xsl:choose>
            <xsl:when test="starts-with($s,'&quot;') and substring($s,string-length($s))='&quot;'"><xsl:value-of select="$s" /></xsl:when>
            <xsl:when test="number($pos)&gt;0">
                <xsl:variable name="op" select="substring($v,number($pos),1)" />
                <xsl:if test="$op='/'">jDivide</xsl:if><xsl:text>(</xsl:text>
                <xsl:call-template name="expr"><xsl:with-param name="s" select="substring($v,1,number($pos)-1)" /><xsl:with-param name="object" select="$object" /></xsl:call-template>
                <xsl:choose><xsl:when test="$op='/'">, </xsl:when><xsl:otherwise><xsl:text> </xsl:text><xsl:value-of select="$op" /><xsl:text> </xsl:text></xsl:otherwise></xsl:choose>
                <xsl:call-template name="expr"><xsl:with-param name="s" select="substring($v,number($pos)+1)" /><xsl:with-param name="object" select="$object" /></xsl:call-template>
                <xsl:text>)</xsl:text>
            </xsl:when>
            <xsl:when test="starts-with($v,'(')">
                <xsl:call-template name="expr"><xsl:with-param name="s" select="$param" /><xsl:with-param name="object" select="$object" /></xsl:call-template>
            </xsl:when>
            <xsl:when test="number($v)=number($v)">
                <xsl:choose><xsl:when test="contains($v,'.')"><xsl:value-of select="$v" /></xsl:when><xsl:otherwise>Int32(<xsl:value-of select="$v" />)</xsl:otherwise></xsl:choose>
            </xsl:when>
            <xsl:when test="starts-with($v,'-')">
                <xsl:text>-</xsl:text><xsl:call-template name="expr"><xsl:with-param name="s" select="substring($v,2)" /><xsl:with-param name="object" select="$object" /></xsl:call-template>
            </xsl:when>
            <xsl:when test="starts-with($v,'this.gdUtil.')">
                <xsl:call-template name="expr"><xsl:with-param name="s" select="substring-after($v,'this.gdUtil.')" /><xsl:with-param name="object" select="$object" /></xsl:call-template>
            </xsl:when>
            <xsl:when test="$v='Time(&quot;timestamp&quot;)' or $v='gameTickTimeDelayHelper.startTime'">AllBinary.getInstance(GameTickTimeDelayHelperFactory).startTime</xsl:when>
            <xsl:when test="$function='GlobalVariable' or $function='Variable' or $function='VariableString'">
                <xsl:variable name="var"><xsl:choose>
                    <xsl:when test="starts-with($param,'this.gameGlobals.')"><xsl:value-of select="substring-after($param,'this.gameGlobals.')" /></xsl:when>
                    <xsl:when test="starts-with($param,'this.globals.')"><xsl:value-of select="substring-after($param,'this.globals.')" /></xsl:when>
                    <xsl:otherwise><xsl:value-of select="$param" /></xsl:otherwise>
                </xsl:choose></xsl:variable>
                <xsl:text>AllBinary.</xsl:text><xsl:value-of select="$function" />(util, <xsl:choose><xsl:when test="$function='GlobalVariable'">game.</xsl:when><xsl:otherwise>scene.</xsl:otherwise></xsl:choose><xsl:value-of select="$var" /><xsl:text>)</xsl:text>
            </xsl:when>
            <xsl:when test="$function='TimeDelta' or $function='SceneWindowWidth' or $function='SceneWindowHeight'">AllBinary.<xsl:value-of select="$function" />(util)</xsl:when>
            <xsl:when test="$function='Random' or $function='floor' or $function='LargeNumberToString'">
                <xsl:text>AllBinary.</xsl:text><xsl:value-of select="$function" />(util, <xsl:call-template name="expr"><xsl:with-param name="s" select="$param" /><xsl:with-param name="object" select="$object" /></xsl:call-template><xsl:text>)</xsl:text>
            </xsl:when>
            <xsl:when test="$object!='' and starts-with($function,concat($object,'.'))">
                <xsl:variable name="method" select="substring-after($function,'.')" />
                <xsl:if test="not($method='X' or $method='Y' or $method='Width' or $method='Height')"><xsl:message terminate="yes">Unsupported Julia object expression <xsl:value-of select="$s" /></xsl:message></xsl:if>
                <xsl:text>AllBinary.</xsl:text><xsl:value-of select="$method" />(obj<xsl:if test="$method='Width' or $method='Height'">, nothing</xsl:if><xsl:text>)</xsl:text>
            </xsl:when>
            <xsl:otherwise><xsl:message terminate="yes">Unsupported Julia expression <xsl:value-of select="$s" />.</xsl:message></xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template name="action">
        <xsl:variable name="t" select="type/value" />
        <xsl:variable name="name" select="parameters[1]" />
        <xsl:variable name="op" select="parameters[2]" />
        <xsl:if test="$t!='Create'">
    (mode === :release || mode === :finish) &amp;&amp; return true
        </xsl:if>
        <xsl:choose>
            <xsl:when test="$t='ModVarGlobal' or $t='ModVarScene' or $t='SetNumberVariable' or $t='ModVarGlobalTxt'">
                <xsl:if test="not($op='=' or $op='+' or $op='-' or $op='*' or $op='/')"><xsl:message terminate="yes">Unsupported Julia assignment.</xsl:message></xsl:if>
                <xsl:variable name="lhs">
                    <xsl:choose>
                        <xsl:when test="($t='ModVarScene' or $t='SetNumberVariable') and $scene/variables[name=$name]">scene.</xsl:when>
                        <xsl:when test="/game/variables[name=$name]">game.</xsl:when>
                        <xsl:otherwise><xsl:message terminate="yes">Unknown Julia variable <xsl:value-of select="$name" /></xsl:message></xsl:otherwise>
                    </xsl:choose>
                    <xsl:value-of select="$name" />
                </xsl:variable>
<xsl:text>    </xsl:text><xsl:value-of select="$lhs" /> = <xsl:choose>
                    <xsl:when test="$op='/'">jDivide(<xsl:value-of select="$lhs" />, </xsl:when>
                    <xsl:when test="$op!='='"><xsl:value-of select="$lhs" /><xsl:text> </xsl:text><xsl:value-of select="$op" /><xsl:text> </xsl:text></xsl:when>
                </xsl:choose>
                <xsl:call-template name="expr"><xsl:with-param name="s" select="parameters[3]" /></xsl:call-template>
                <xsl:if test="$op='/'">)</xsl:if>
            </xsl:when>
            <xsl:when test="$t='Scene'">
                <xsl:variable name="target" select="translate(parameters[2],'&quot;','')" />
                <xsl:if test="not(/game/layouts[name=$target])"><xsl:message terminate="yes">Unknown Julia scene.</xsl:message></xsl:if>
    globals = AllBinary.getInstance(GameGlobalsFactory)
    if !globals.newCanvas &amp;&amp; globals.newDisplaybleTime &lt;= AllBinary.getInstance(GameTickTimeDelayHelperFactory).startTime - 250
        AllBinary.clear(AllBinary.getInstance(PathFindingThreadPool))
        canvas = AllBinary.getInstance(ABToGBUtil).abCanvas
        AllBinary.commandAction(AllBinary.getCustomCommandListener(canvas),
            AllBinary.getInstance(GDGameCommandFactory).<xsl:value-of select="translate($target,$lower,$upper)" />_GD_LAYOUT, AllBinary.getInstance(ProgressCanvasFactory))
    end
            </xsl:when>
            <xsl:when test="$t='ResetTimer'">
    AllBinary.setStartTime(scene.<xsl:value-of select="translate(parameters[2],'&quot;','')" />TimeDelayHelper, util.globalsGameTickTimeDelayHelper.lastStartTime)
            </xsl:when>
            <xsl:when test="$t='HideLayer' or $t='ShowLayer'">
    # Java records layer statistics here. Object actions set visibility.
    mode !== :normal &amp;&amp; AllBinary.processStats(this)
            </xsl:when>
            <xsl:when test="$t='PlaySoundOnChannel' or $t='PlaySoundCanal'">
    sound = AllBinary.getInstance(<xsl:call-template name="sound-class" />)
    player = AllBinary.getPlayerP(sound)
                <xsl:if test="string-length(parameters[5])">
    volume = <xsl:call-template name="expr"><xsl:with-param name="s" select="parameters[5]" /></xsl:call-template>
    AllBinary.setVolume(player, volume, volume)
                </xsl:if>
    channel = game.channelSoundArray[<xsl:call-template name="expr"><xsl:with-param name="s" select="parameters[3]" /></xsl:call-template> + 1]
    AllBinary.contains(channel, sound) || AllBinary.add(channel, sound)
    AllBinary.start(player)
            </xsl:when>
            <xsl:when test="$t='BuiltinExternalLayouts::CreateObjectsFromExternalLayout'">
                <xsl:variable name="target" select="translate(parameters[2],'&quot;','')" />
                <xsl:if test="not($externals[name=$target]) or parameters[3]!='0' or parameters[4]!='0' or parameters[5]!='1'"><xsl:message terminate="yes">Unsupported Julia external layout.</xsl:message></xsl:if>
    AllBinary.getInstance(<xsl:value-of select="$prefix" />ExternalLayoutGDNodes)
    AllBinary.process(scene.<xsl:value-of select="$target" />GDNode)
            </xsl:when>
            <xsl:when test="$t='Create'"><xsl:call-template name="create-object" /></xsl:when>
            <xsl:when test="$t='Delete'">
                <xsl:variable name="slot"><xsl:call-template name="slot"><xsl:with-param name="name" select="$name" /></xsl:call-template></xsl:variable>
                <xsl:variable name="right" select="boolean(ancestor::events/conditions[type/value='CollisionNP' and parameters[2]=$name])" />
    if mode === :selected
        AllBinary.setDestroyed(layers[<xsl:value-of select="number($slot) + number($right)*count(//objects | //objectsGroups)" /> + 1], true)
    else
                <xsl:choose>
                    <xsl:when test="$scene/objectsGroups[name=$name]">
        lists = scene.<xsl:value-of select="$name" />GDGameLayerRemoveListOfList
        for j in Int32(0):(AllBinary.size(lists) - Int32(1))
            list = AllBinary.get(lists, j)
                    </xsl:when>
                    <xsl:otherwise>
        list = scene.<xsl:value-of select="$name" />RemoveList
                    </xsl:otherwise>
                </xsl:choose>
        for i in Int32(0):(AllBinary.size(list) - Int32(1))
            AllBinary.setDestroyed(AllBinary.get(list, i), true)
        end
        AllBinary.clear(list)
                <xsl:if test="$scene/objectsGroups[name=$name]">        end
</xsl:if>
    end
            </xsl:when>
            <xsl:when test="$t='Hide' or $t='Show' or $t='TextObject::String' or $t='SetX' or $t='SetY' or $t='MettreX' or $t='MettreY' or $t='ResizableCapability::ResizableBehavior::SetSize' or $t='ScalableCapability::ScalableBehavior::SetValue'">
                <xsl:variable name="each" select="ancestor::events[type='BuiltinCommonInstructions::ForEach' and object=$name]" />
    list = scene.<xsl:value-of select="$name" />GDGameLayerList
    first = mode === :indexed ? idx : Int32(0)
    limit = mode === :indexed ? idx + Int32(1) : mode === :selected ? Int32(1) : AllBinary.size(list)
    for i in first:(limit - Int32(1))
        layer = <xsl:if test="$each">mode === :selected ? layers[<xsl:call-template name="slot"><xsl:with-param name="name" select="$name" /></xsl:call-template> + 1] : </xsl:if>AllBinary.get(list, i)
        layer === nothing &amp;&amp; return false
        obj = layer.gdObject
                <xsl:choose>
                    <xsl:when test="$t='Show' or $t='Hide'">
        AllBinary.setVisible(layer, <xsl:value-of select="$t='Show'" />)
                    </xsl:when>
                    <xsl:when test="$t='TextObject::String'">
        AllBinary.setText(layer, <xsl:call-template name="expr"><xsl:with-param name="s" select="parameters[3]" /></xsl:call-template>)
                    </xsl:when>
                    <xsl:when test="contains($t,'Capability::')">
                        <xsl:variable name="v"><xsl:call-template name="expr"><xsl:with-param name="s" select="parameters[4]" /></xsl:call-template></xsl:variable>
                        <xsl:choose>
                            <xsl:when test="$t='ResizableCapability::ResizableBehavior::SetSize'">
        AllBinary.updateSize(obj, <xsl:call-template name="expr"><xsl:with-param name="s" select="parameters[3]" /></xsl:call-template>, <xsl:value-of select="$v" />)
        AllBinary.updateSize(layer)
                            </xsl:when>
                            <xsl:otherwise>
        obj.scaleY = Float32(<xsl:value-of select="$v" />)
        obj.scaleX = obj.scaleY
                            </xsl:otherwise>
                        </xsl:choose>
        AllBinary.setScalable(layer)
        AllBinary.updateGDObject(layer, util.globalsGameTickTimeDelayHelper.timeDelta)
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:variable name="axis" select="substring($t,string-length($t))" />
                        <xsl:if test="not($op='=' or $op='+' or $op='-')"><xsl:message terminate="yes">Unsupported Julia position operator.</xsl:message></xsl:if>
        AllBinary.set<xsl:value-of select="$axis" />(obj, <xsl:if test="$op!='='">obj.<xsl:value-of select="translate($axis,'XY','xy')" />P <xsl:value-of select="$op" /><xsl:text> </xsl:text></xsl:if><xsl:call-template name="expr"><xsl:with-param name="s" select="parameters[3]" /><xsl:with-param name="object" select="$name" /></xsl:call-template>)
        AllBinary.updatePosition(layer)
                    </xsl:otherwise>
                </xsl:choose>
    end
            </xsl:when>
            <xsl:otherwise><xsl:message terminate="yes">Unsupported Julia action <xsl:value-of select="$t" /></xsl:message></xsl:otherwise>
        </xsl:choose>
    true
    </xsl:template>

    <xsl:template name="create-object">
        <xsl:variable name="name" select="parameters[2]" />
        <xsl:variable name="slot"><xsl:call-template name="slot"><xsl:with-param name="name" select="$name" /></xsl:call-template></xsl:variable>
        <xsl:variable name="source" select="$scene/objects[contains(current()/parameters[3],concat(name,'.')) or contains(current()/parameters[4],concat(name,'.'))]" />
        <xsl:if test="not($scene/objects[name=$name and type='Sprite']) or count($source)&gt;1 or string-length(translate(parameters[5],'&quot;',''))"><xsl:message terminate="yes">Unsupported Julia create target <xsl:value-of select="$name" /></xsl:message></xsl:if>
    mode === :release &amp;&amp; return true
    manager = AllBinary.getInstance(ABToGBUtil).allBinaryGameLayerManager
    if mode !== :finish
        this.pending = nothing
        <xsl:if test="$source">
            <xsl:choose>
                <xsl:when test="ancestor::events[type='BuiltinCommonInstructions::ForEach' and object=$source/name] or preceding-sibling::actions[type/value='Create' and parameters[2]=$source/name]">
        obj = layers[<xsl:call-template name="slot"><xsl:with-param name="name" select="$source/name" /></xsl:call-template> + 1].gdObject
                </xsl:when>
                <xsl:otherwise>
        source = scene.<xsl:value-of select="$source/name" />GDGameLayerList
        AllBinary.size(source) == 0 &amp;&amp; return false
        obj = AllBinary.get(source, Int32(0)).gdObject
                </xsl:otherwise>
            </xsl:choose>
        </xsl:if>
        height = AllBinary.<xsl:value-of select="$name" />Height(AllBinary.getInstance(<xsl:value-of select="$prefix" />ImageResources), Int32(0))
        name = scene.<xsl:value-of select="translate($name,$lower,$upper)" />_OBJECT_NAME
        objNew = AllBinary.get(AllBinary.getInstance(<xsl:value-of select="$gd" />GDObjectsFactory).<xsl:value-of select="$name" />GDObjectFactory, height, height, name)
        AllBinary.set(objNew, "", <xsl:for-each select="parameters[position()=3 or position()=4]"><xsl:call-template name="expr"><xsl:with-param name="s" select="." /><xsl:with-param name="object" select="string($source/name)" /></xsl:call-template><xsl:text>, </xsl:text></xsl:for-each>Int32(6))
        cache = scene.<xsl:value-of select="$name" />CacheGDGameLayerList
        slot = <xsl:value-of select="$slot" /> + 1
        if AllBinary.size(cache) &gt; 0
            this.pending = AllBinary.removeAt(cache, Int32(0))
            AllBinary.setGDObject(this.pending, objNew)
        else
            if game.creationIndex[slot] == typemax(Int32)
                game.creationIndex[slot] = Int32(0)
            end
            scale = AllBinary.getInstance(<xsl:value-of select="$gd" />LayoutUtil).scale
            factory = AllBinary.getInstance(<xsl:value-of select="$prefix" />GDResources).<xsl:value-of select="$name" />GDGameLayerFactory
            this.pending = AllBinary.create(factory, Int32(<xsl:value-of select="$index" />), name * "_" * jstr(game.creationIndex[slot]), objNew,
                scale, scale, staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS(GDConditionWithGroupActions))
            game.creationIndex[slot] += Int32(1)
        end
        game.tempGameLayerArray[slot] = this.pending
        AllBinary.setAllBinaryGameLayerManager(this.pending, manager)
        AllBinary.add(scene.<xsl:value-of select="$name" />GDGameLayerList, this.pending)
    end
    if (mode === :finish || mode === :normal || mode === :motion) &amp;&amp; this.pending !== nothing
        AllBinary.updateGDObject(this.pending, util.globalsGameTickTimeDelayHelper.timeDelta)
        AllBinary.insert(manager, this.pending)
    end
    mode === :createSelected &amp;&amp; return false
    </xsl:template>
</xsl:stylesheet>