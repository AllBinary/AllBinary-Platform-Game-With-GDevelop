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

    <xsl:template name="expr">
        <xsl:param name="s" />
        <xsl:param name="object" select="''" />
        <xsl:if test="string-length($s)">
            <!-- The project loader may have already qualified expressions for Java.
                 Consume its prefixes before translating the expression to C. -->
            <xsl:variable name="qualified" select="starts-with($s,'this.gdUtil.') or starts-with($s,'this.globals.') or starts-with($s,'this.gameGlobals.')" />
            <xsl:variable name="tick" select="starts-with($s,'gameTickTimeDelayHelper.startTime')" />
            <xsl:variable name="rest">
                <xsl:choose>
                    <xsl:when test="$qualified"><xsl:value-of select="substring-after(substring-after($s,'.'),'.')" /></xsl:when>
                    <xsl:when test="$tick"><xsl:value-of select="substring-after($s,'gameTickTimeDelayHelper.startTime')" /></xsl:when>
                    <xsl:when test="starts-with($s,'GlobalVariable(') or starts-with($s,'Variable(') or starts-with($s,'VariableString(')"><xsl:value-of select="substring-after($s,'(')" /></xsl:when>
                    <xsl:when test="starts-with($s,'Time(&quot;timestamp&quot;)')"><xsl:value-of select="substring-after($s,')')" /></xsl:when>
                    <xsl:when test="starts-with($s,'Random(') or starts-with($s,'LargeNumberToString(') or starts-with($s,'floor(') or starts-with($s,'TimeDelta(') or starts-with($s,'SceneWindowWidth(') or starts-with($s,'SceneWindowHeight(')"><xsl:value-of select="substring-after($s,'(')" /></xsl:when>
                    <xsl:when test="string-length($object) and starts-with($s,concat($object,'.'))"><xsl:value-of select="substring-after($s,')')" /></xsl:when>
                    <xsl:otherwise><xsl:value-of select="substring($s,2)" /></xsl:otherwise>
                </xsl:choose>
            </xsl:variable>
            <xsl:choose>
                <xsl:when test="$qualified" />
                <xsl:when test="$tick">GameTickTimeDelayHelperFactory.getInstance().startTime</xsl:when>
                <xsl:when test="starts-with($s,'GlobalVariable(')">util.GlobalVariable(game.</xsl:when>
                <xsl:when test="starts-with($s,'VariableString(')">util.VariableString(scene.</xsl:when>
                <xsl:when test="starts-with($s,'Variable(')">util.Variable(scene.</xsl:when>
                <xsl:when test="starts-with($s,'Time(&quot;timestamp&quot;)')">GameTickTimeDelayHelperFactory.getInstance().startTime</xsl:when>
                <xsl:when test="starts-with($s,'Random(') or starts-with($s,'LargeNumberToString(') or starts-with($s,'floor(')">util.<xsl:value-of select="substring-before($s,'(')" />(</xsl:when>
                <xsl:when test="starts-with($s,'TimeDelta(') or starts-with($s,'SceneWindowWidth(') or starts-with($s,'SceneWindowHeight(')">util.<xsl:value-of select="substring-before($s,'(')" />(</xsl:when>
                <xsl:when test="string-length($object) and starts-with($s,concat($object,'.'))">
                    <xsl:variable name="fn" select="substring-before(substring-after($s,'.'),'(')" />
                    <xsl:if test="not($fn='X' or $fn='Y' or $fn='Width' or $fn='Height')"><xsl:message terminate="yes">Unsupported Scala object expression <xsl:value-of select="$s" /></xsl:message></xsl:if>
                    <xsl:text>obj.</xsl:text><xsl:value-of select="$fn" />(<xsl:if test="$fn='Width' or $fn='Height'">null</xsl:if><xsl:text>)</xsl:text>
                </xsl:when>
                <xsl:otherwise><xsl:value-of select="substring($s,1,1)" /></xsl:otherwise>
            </xsl:choose>
            <xsl:call-template name="expr"><xsl:with-param name="s" select="string($rest)" /><xsl:with-param name="object" select="$object" /></xsl:call-template>
        </xsl:if>
    </xsl:template>

    <xsl:template name="action">
        <xsl:variable name="t" select="type/value" />
        <xsl:variable name="name" select="parameters[1]" />
        <xsl:variable name="op" select="parameters[2]" />
        <xsl:variable name="value"><xsl:call-template name="expr">
            <xsl:with-param name="s" select="parameters[3]" />
            <xsl:with-param name="object" select="$name" />
        </xsl:call-template></xsl:variable>
        <xsl:if test="$t != 'Create'">
            if (mode == GDInvocation.Release || mode == GDInvocation.End) return true
        </xsl:if>
        <xsl:choose>
            <xsl:when test="$t='ModVarGlobal' or $t='ModVarScene' or $t='SetNumberVariable' or $t='ModVarGlobalTxt'">
                <xsl:if test="not($op='=' or $op='+' or $op='-' or $op='*' or $op='/')"><xsl:message terminate="yes">Unknown Scala assignment operator.</xsl:message></xsl:if>
                <xsl:choose>
                    <xsl:when test="($t='ModVarScene' or $t='SetNumberVariable') and $scene/variables[name=$name]">            scene.</xsl:when>
                    <xsl:when test="/game/variables[name=$name]">            game.</xsl:when>
                    <xsl:otherwise><xsl:message terminate="yes">Unknown Scala variable <xsl:value-of select="$name" /></xsl:message></xsl:otherwise>
                </xsl:choose>
                <xsl:value-of select="$name" /><xsl:text> </xsl:text><xsl:if test="$op!='='"><xsl:value-of select="$op" /></xsl:if>= <xsl:value-of select="$value" />
            </xsl:when>
            <xsl:when test="$t='Scene'">
                <xsl:variable name="target" select="translate(parameters[2],'&quot;','')" />
                <xsl:if test="not(/game/layouts[name=$target])"><xsl:message terminate="yes">Unknown Scala target scene.</xsl:message></xsl:if>
            val globals = GameGlobalsFactory.getInstance()
            if (!globals.newCanvas &amp;&amp; globals.newDisplaybleTime &lt;= GameTickTimeDelayHelperFactory.getInstance().startTime - 250)
            {
                PathFindingThreadPool.getInstance().clear()
                val canvas = ABToGBUtil.getInstance().abCanvas.asInstanceOf[MyCanvas]
                canvas.getCustomCommandListener().commandAction(
                    GDGameCommandFactory.getInstance().<xsl:value-of select="translate($target,$lower,$upper)" />_GD_LAYOUT, ProgressCanvasFactory.getInstance())
            }
            </xsl:when>
            <xsl:when test="$t='ResetTimer'">
            scene.<xsl:value-of select="translate(parameters[2],'&quot;','')" />TimeDelayHelper.setStartTime(util.globalsGameTickTimeDelayHelper.lastStartTime)
            </xsl:when>
            <xsl:when test="$t='HideLayer' or $t='ShowLayer'">
            // J2SE uses individual object actions for visibility and records layer statistics here.
            if (mode != GDInvocation.Normal) this.processStats()
            </xsl:when>
            <xsl:when test="$t='PlaySoundOnChannel' or $t='PlaySoundCanal'">
            val sound = <xsl:call-template name="sound-class" />.getInstance()
            val player = sound.getPlayerP().asInstanceOf[PlayerComposite]
                <xsl:if test="string-length(parameters[5])">
            val volume = <xsl:call-template name="expr"><xsl:with-param name="s" select="parameters[5]" /></xsl:call-template>
            player.setVolume(volume, volume)
                </xsl:if>
            val channel = game.channelSoundArray(<xsl:value-of select="$value" />)
            if (!channel.contains(sound)) channel.add(sound)
            player.start()
            </xsl:when>
            <xsl:when test="$t='BuiltinExternalLayouts::CreateObjectsFromExternalLayout'">
                <xsl:variable name="target" select="translate(parameters[2],'&quot;','')" />
                <xsl:if test="not($externals[name=$target]) or parameters[3]!='0' or parameters[4]!='0' or parameters[5]!='1'"><xsl:message terminate="yes">Unsupported external layout action.</xsl:message></xsl:if>
            <xsl:value-of select="$prefix" />ExternalLayoutGDNodes.getInstance()
            scene.<xsl:value-of select="$target" />GDNode.process()
            </xsl:when>
            <xsl:when test="$t='Create'"><xsl:call-template name="create-object" /></xsl:when>
            <xsl:when test="$t='Delete'">
                <xsl:variable name="slot"><xsl:call-template name="slot"><xsl:with-param name="name" select="$name" /></xsl:call-template></xsl:variable>
                <xsl:variable name="right" select="boolean(ancestor::events/conditions[type/value='CollisionNP' and parameters[2]=$name])" />
            if (mode == GDInvocation.Selected)
            {
                layers(<xsl:value-of select="number($slot) + number($right) * count(//objects | //objectsGroups)" />).setDestroyed(true)
            }
            else
            {
                <xsl:choose>
                    <xsl:when test="$scene/objectsGroups[name=$name]">
                val lists = scene.<xsl:value-of select="$name" />GDGameLayerRemoveListOfList
                for (j &lt;- 0 until lists.size()) {
                    val list = lists.get(j).asInstanceOf[BasicArrayList]
                    </xsl:when>
                    <xsl:otherwise>
                val list = scene.<xsl:value-of select="$name" />RemoveList
                    </xsl:otherwise>
                </xsl:choose>
                for (i &lt;- 0 until list.size()) list.get(i).asInstanceOf[GDGameLayer].setDestroyed(true)
                list.clear()
                <xsl:if test="$scene/objectsGroups[name=$name]">}</xsl:if>
            }
            </xsl:when>
            <xsl:when test="$t='Hide' or $t='Show' or $t='TextObject::String' or $t='SetX' or $t='SetY' or $t='MettreX' or $t='MettreY' or $t='ResizableCapability::ResizableBehavior::SetSize' or $t='ScalableCapability::ScalableBehavior::SetValue'">
                <xsl:variable name="each" select="ancestor::events[type='BuiltinCommonInstructions::ForEach' and object=$name]" />
            val list = scene.<xsl:value-of select="$name" />GDGameLayerList
            val first = if (mode == GDInvocation.Indexed) idx else 0
            val limit = if (mode == GDInvocation.Indexed) idx + 1 else if (mode == GDInvocation.Selected) 1 else list.size()
            var i = first
            while (i &lt; limit) {
                val layer = <xsl:if test="$each">if (mode == GDInvocation.Selected) layers(<xsl:call-template name="slot"><xsl:with-param name="name" select="$name" /></xsl:call-template>) else </xsl:if>list.get(i).asInstanceOf[GDGameLayer]
                if (layer == null) return false
                val obj = layer.gdObject
                <xsl:choose>
                    <xsl:when test="$t='Show' or $t='Hide'">
                layer.setVisible(<xsl:value-of select="$t='Show'" />)
                    </xsl:when>
                    <xsl:when test="$t='TextObject::String'">
                layer.setText(<xsl:value-of select="$value" />)
                    </xsl:when>
                    <xsl:when test="contains($t,'Capability::')">
                        <xsl:variable name="v"><xsl:call-template name="expr"><xsl:with-param name="s" select="parameters[4]" /></xsl:call-template></xsl:variable>
                        <xsl:choose>
                            <xsl:when test="$t='ResizableCapability::ResizableBehavior::SetSize'">
                obj.updateSize(<xsl:value-of select="$value" />, <xsl:value-of select="$v" />)
                layer.updateSize()
                            </xsl:when>
                            <xsl:otherwise>
                obj.scaleY = (<xsl:value-of select="$v" />).toFloat
                obj.scaleX = obj.scaleY
                            </xsl:otherwise>
                        </xsl:choose>
                layer.setScalable()
                layer.updateGDObject(util.globalsGameTickTimeDelayHelper.timeDelta)
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:variable name="axis" select="substring($t,string-length($t))" />
                        <xsl:if test="not($op='=' or $op='+' or $op='-')"><xsl:message terminate="yes">Unsupported position operator.</xsl:message></xsl:if>
                obj.set<xsl:value-of select="$axis" />(<xsl:if test="$op!='='">obj.<xsl:value-of select="translate($axis,'XY','xy')" />P <xsl:value-of select="$op" /><xsl:text> </xsl:text></xsl:if><xsl:value-of select="$value" />)
                layer.updatePosition()
                    </xsl:otherwise>
                </xsl:choose>
                i += 1
            }
            </xsl:when>
            <xsl:otherwise><xsl:message terminate="yes">Unsupported Scala action <xsl:value-of select="$t" /></xsl:message></xsl:otherwise>
        </xsl:choose>
            return true
    </xsl:template>

    <xsl:template name="create-object">
        <xsl:variable name="name" select="parameters[2]" />
        <xsl:variable name="slot"><xsl:call-template name="slot"><xsl:with-param name="name" select="$name" /></xsl:call-template></xsl:variable>
        <xsl:variable name="source" select="$scene/objects[contains(current()/parameters[3],concat(name,'.')) or contains(current()/parameters[4],concat(name,'.'))]" />
        <xsl:if test="not($scene/objects[name=$name and type='Sprite']) or count($source)&gt;1 or string-length(translate(parameters[5],'&quot;',''))"><xsl:message terminate="yes">Unsupported Create target <xsl:value-of select="$name" /></xsl:message></xsl:if>
            if (mode == GDInvocation.Release) return true
            val manager = ABToGBUtil.getInstance().allBinaryGameLayerManager
            if (mode != GDInvocation.End)
            {
                pending = null
        <xsl:if test="$source">
            <xsl:choose>
                <xsl:when test="ancestor::events[type='BuiltinCommonInstructions::ForEach' and object=$source/name] or preceding-sibling::actions[type/value='Create' and parameters[2]=$source/name]">
                val obj = layers(<xsl:call-template name="slot"><xsl:with-param name="name" select="$source/name" /></xsl:call-template>).gdObject
                </xsl:when>
                <xsl:otherwise>
                val source = scene.<xsl:value-of select="$source/name" />GDGameLayerList
                if (source.size() == 0) return false
                val obj = source.get(0).asInstanceOf[GDGameLayer].gdObject
                </xsl:otherwise>
            </xsl:choose>
        </xsl:if>
                val height = <xsl:value-of select="$prefix" />ImageResources.getInstance().<xsl:value-of select="$name" />Height(0)
                val name = scene.<xsl:value-of select="translate($name,$lower,$upper)" />_OBJECT_NAME
                val created = <xsl:value-of select="$gd" />GDObjectsFactory.getInstance().<xsl:value-of select="$name" />GDObjectFactory.get(height, height, name)
                created.set("", <xsl:for-each select="parameters[position()=3 or position()=4]"><xsl:call-template name="expr"><xsl:with-param name="s" select="." /><xsl:with-param name="object" select="string($source/name)" /></xsl:call-template><xsl:text>, </xsl:text></xsl:for-each>6)
                val cache = scene.<xsl:value-of select="$name" />CacheGDGameLayerList
                if (cache.size() &gt; 0)
                {
                    pending = cache.removeAt(0).asInstanceOf[GDGameLayer]
                    pending.setGDObject(created)
                }
                else
                {
                    if (game.creationIndex(<xsl:value-of select="$slot" />) == Int.MaxValue) game.creationIndex(<xsl:value-of select="$slot" />) = 0
                    val scale = <xsl:value-of select="$gd" />LayoutUtil.getInstance().scale
                    pending = <xsl:value-of select="$prefix" />GDResources.getInstance().<xsl:value-of select="$name" />GDGameLayerFactory.create(
                        <xsl:value-of select="$index" />, name + "_" + game.creationIndex(<xsl:value-of select="$slot" />), created, scale, scale,
                        GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
                    game.creationIndex(<xsl:value-of select="$slot" />) += 1
                }
                game.tempGameLayerArray(<xsl:value-of select="$slot" />) = pending
                pending.setAllBinaryGameLayerManager(manager)
                scene.<xsl:value-of select="$name" />GDGameLayerList.add(pending)
            }
            if ((mode == GDInvocation.End || mode == GDInvocation.Normal || mode == GDInvocation.Motion) &amp;&amp; pending != null)
            {
                pending.updateGDObject(util.globalsGameTickTimeDelayHelper.timeDelta)
                manager.insert(pending)
            }
            if (mode == GDInvocation.CreateSelected) return false
    </xsl:template>
</xsl:stylesheet>