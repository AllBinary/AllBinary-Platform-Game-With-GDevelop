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
                    <xsl:if test="not($fn='X' or $fn='Y' or $fn='Width' or $fn='Height')"><xsl:message terminate="yes">Unsupported Dart object expression <xsl:value-of select="$s" /></xsl:message></xsl:if>
                    <xsl:text>obj.</xsl:text><xsl:value-of select="$fn" />(<xsl:if test="$fn='Width' or $fn='Height'">NullGraphics.NULL_GRAPHICS</xsl:if>)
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
            if (mode == GDInvocation.release || mode == GDInvocation.end) return true;
        </xsl:if>
        <xsl:choose>
            <xsl:when test="$t='ModVarGlobal' or $t='ModVarScene' or $t='SetNumberVariable' or $t='ModVarGlobalTxt'">
                <xsl:if test="not($op='=' or $op='+' or $op='-' or $op='*' or $op='/')"><xsl:message terminate="yes">Unknown Dart assignment operator.</xsl:message></xsl:if>
                <xsl:choose>
                    <xsl:when test="($t='ModVarScene' or $t='SetNumberVariable') and $scene/variables[name=$name]">            scene.</xsl:when>
                    <xsl:when test="/game/variables[name=$name]">            game.</xsl:when>
                    <xsl:otherwise><xsl:message terminate="yes">Unknown Dart variable <xsl:value-of select="$name" /></xsl:message></xsl:otherwise>
                </xsl:choose>
                <xsl:value-of select="$name" /><xsl:text> </xsl:text><xsl:if test="$op!='='"><xsl:value-of select="$op" /></xsl:if>= <xsl:choose>
                    <xsl:when test="$t='ModVarGlobalTxt'"><xsl:value-of select="$value" /></xsl:when>
                    <xsl:when test="contains(parameters[3],'/')">(<xsl:value-of select="$value" />).toInt()</xsl:when>
                    <xsl:otherwise><xsl:value-of select="$value" /></xsl:otherwise>
                </xsl:choose>;
            </xsl:when>
            <xsl:when test="$t='Scene'">
                <xsl:variable name="target" select="translate(parameters[2],'&quot;','')" />
                <xsl:if test="not(/game/layouts[name=$target])"><xsl:message terminate="yes">Unknown Dart target scene.</xsl:message></xsl:if>
            GameGlobalsFactory globals = GameGlobalsFactory.getInstance();
            if (!globals.newCanvas &amp;&amp; globals.newDisplaybleTime &lt;= GameTickTimeDelayHelperFactory.getInstance().startTime - 250)
            {
                PathFindingThreadPool.getInstance().clear();
                MyCanvas canvas = ABToGBUtil.getInstance().abCanvas as MyCanvas;
                canvas.getCustomCommandListener().commandAction(
                    GDGameCommandFactory.getInstance().<xsl:value-of select="translate($target,$lower,$upper)" />_GD_LAYOUT, ProgressCanvasFactory.getInstance());
            }
            </xsl:when>
            <xsl:when test="$t='ResetTimer'">
            scene.<xsl:value-of select="translate(parameters[2],'&quot;','')" />TimeDelayHelper.setStartTime(util.globalsGameTickTimeDelayHelper.lastStartTime);
            </xsl:when>
            <xsl:when test="$t='HideLayer' or $t='ShowLayer'">
            // J2SE uses individual object actions for visibility and records layer statistics here.
            if (mode != GDInvocation.normal) this.processStats();
            </xsl:when>
            <xsl:when test="$t='PlaySoundOnChannel' or $t='PlaySoundCanal'">
            Sound sound = <xsl:call-template name="sound-class" />.getInstance();
            PlayerComposite player = sound.getPlayerP() as PlayerComposite;
                <xsl:if test="string-length(parameters[5])">
            int volume = <xsl:call-template name="expr"><xsl:with-param name="s" select="parameters[5]" /></xsl:call-template>;
            player.setVolume(volume, volume);
                </xsl:if>
            BasicArrayList channel = game.channelSoundArray[<xsl:value-of select="$value" />]!;
            if (!channel.contains(sound)) channel.add(sound);
            player.start();
            </xsl:when>
            <xsl:when test="$t='BuiltinExternalLayouts::CreateObjectsFromExternalLayout'">
                <xsl:variable name="target" select="translate(parameters[2],'&quot;','')" />
                <xsl:if test="not($externals[name=$target]) or parameters[3]!='0' or parameters[4]!='0' or parameters[5]!='1'"><xsl:message terminate="yes">Unsupported external layout action.</xsl:message></xsl:if>
            <xsl:value-of select="$prefix" />ExternalLayoutGDNodes.getInstance();
            scene.<xsl:value-of select="$target" />GDNode.process();
            </xsl:when>
            <xsl:when test="$t='Create'"><xsl:call-template name="create-object" /></xsl:when>
            <xsl:when test="$t='Delete'">
                <xsl:variable name="slot"><xsl:call-template name="slot"><xsl:with-param name="name" select="$name" /></xsl:call-template></xsl:variable>
                <xsl:variable name="right" select="boolean(ancestor::events/conditions[type/value='CollisionNP' and parameters[2]=$name])" />
            if (mode == GDInvocation.selected)
            {
                layers[<xsl:value-of select="number($slot) + number($right) * count(//objects | //objectsGroups)" />]!.setDestroyed(true);
            }
            else
            {
                <xsl:choose>
                    <xsl:when test="$scene/objectsGroups[name=$name]">
                BasicArrayList lists = scene.<xsl:value-of select="$name" />GDGameLayerRemoveListOfList;
                for (int j = 0; j &lt; lists.size(); ++j)
                {
                    BasicArrayList list = (lists.get(j) as BasicArrayList);
                    </xsl:when>
                    <xsl:otherwise>
                BasicArrayList list = scene.<xsl:value-of select="$name" />RemoveList;
                    </xsl:otherwise>
                </xsl:choose>
                for (int i = 0; i &lt; list.size(); ++i) (list.get(i) as GDGameLayer).setDestroyed(true);
                list.clear();
                <xsl:if test="$scene/objectsGroups[name=$name]">}</xsl:if>
            }
            </xsl:when>
            <xsl:when test="$t='Hide' or $t='Show' or $t='TextObject::String' or $t='SetX' or $t='SetY' or $t='MettreX' or $t='MettreY' or $t='ResizableCapability::ResizableBehavior::SetSize' or $t='ScalableCapability::ScalableBehavior::SetValue'">
                <xsl:variable name="each" select="ancestor::events[type='BuiltinCommonInstructions::ForEach' and object=$name]" />
            BasicArrayList list = scene.<xsl:value-of select="$name" />GDGameLayerList;
            int first = mode == GDInvocation.indexed ? idx : 0;
            int limit = mode == GDInvocation.indexed ? idx + 1 : mode == GDInvocation.selected ? 1 : list.size();
            for (int i = first; i &lt; limit; ++i)
            {
                GDGameLayer? layer = <xsl:if test="$each">mode == GDInvocation.selected ? layers[<xsl:call-template name="slot"><xsl:with-param name="name" select="$name" /></xsl:call-template>] : </xsl:if>(list.get(i) as GDGameLayer?);
                if (layer == null) return false;
                GDObject obj = layer.gdObject;
                <xsl:choose>
                    <xsl:when test="$t='Show' or $t='Hide'">
                layer.setVisible(<xsl:value-of select="$t='Show'" />);
                    </xsl:when>
                    <xsl:when test="$t='TextObject::String'">
                layer.setText(<xsl:value-of select="$value" />);
                    </xsl:when>
                    <xsl:when test="contains($t,'Capability::')">
                        <xsl:variable name="v"><xsl:call-template name="expr"><xsl:with-param name="s" select="parameters[4]" /></xsl:call-template></xsl:variable>
                        <xsl:choose>
                            <xsl:when test="$t='ResizableCapability::ResizableBehavior::SetSize'">
                obj.updateSize(<xsl:value-of select="$value" />, <xsl:value-of select="$v" />);
                layer.updateSize();
                            </xsl:when>
                            <xsl:otherwise>
                obj.scaleY = (<xsl:value-of select="$v" />).toDouble();
                obj.scaleX = obj.scaleY;
                            </xsl:otherwise>
                        </xsl:choose>
                layer.setScalable();
                layer.updateGDObject(util.globalsGameTickTimeDelayHelper.timeDelta);
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:variable name="axis" select="substring($t,string-length($t))" />
                        <xsl:if test="not($op='=' or $op='+' or $op='-')"><xsl:message terminate="yes">Unsupported position operator.</xsl:message></xsl:if>
                obj.set<xsl:value-of select="$axis" />(<xsl:if test="$op!='='">obj.<xsl:value-of select="translate($axis,'XY','xy')" />P <xsl:value-of select="$op" /><xsl:text> </xsl:text></xsl:if><xsl:value-of select="$value" />);
                layer.updatePosition();
                    </xsl:otherwise>
                </xsl:choose>
            }
            </xsl:when>
            <xsl:otherwise><xsl:message terminate="yes">Unsupported Dart action <xsl:value-of select="$t" /></xsl:message></xsl:otherwise>
        </xsl:choose>
            return true;
    </xsl:template>

    <xsl:template name="create-object">
        <xsl:variable name="name" select="parameters[2]" />
        <xsl:variable name="slot"><xsl:call-template name="slot"><xsl:with-param name="name" select="$name" /></xsl:call-template></xsl:variable>
        <xsl:variable name="source" select="$scene/objects[contains(current()/parameters[3],concat(name,'.')) or contains(current()/parameters[4],concat(name,'.'))]" />
        <xsl:if test="not($scene/objects[name=$name and type='Sprite']) or count($source)&gt;1 or string-length(translate(parameters[5],'&quot;',''))"><xsl:message terminate="yes">Unsupported Create target <xsl:value-of select="$name" /></xsl:message></xsl:if>
            if (mode == GDInvocation.release) return true;
            AllBinaryGameLayerManager manager = ABToGBUtil.getInstance().allBinaryGameLayerManager;
            if (mode != GDInvocation.end)
            {
                pending = null;
        <xsl:if test="$source">
            <xsl:choose>
                <xsl:when test="ancestor::events[type='BuiltinCommonInstructions::ForEach' and object=$source/name] or preceding-sibling::actions[type/value='Create' and parameters[2]=$source/name]">
                GDObject obj = layers[<xsl:call-template name="slot"><xsl:with-param name="name" select="$source/name" /></xsl:call-template>]!.gdObject;
                </xsl:when>
                <xsl:otherwise>
                BasicArrayList source = scene.<xsl:value-of select="$source/name" />GDGameLayerList;
                if (source.size() == 0) return false;
                GDObject obj = (source.get(0) as GDGameLayer).gdObject;
                </xsl:otherwise>
            </xsl:choose>
        </xsl:if>
                int height = <xsl:value-of select="$prefix" />ImageResources.getInstance().<xsl:value-of select="$name" />Height(0);
                String name = scene.<xsl:value-of select="translate($name,$lower,$upper)" />_OBJECT_NAME;
                GDObject created = <xsl:value-of select="$gd" />GDObjectsFactory.getInstance().<xsl:value-of select="$name" />GDObjectFactory.get(height, height, name);
                created.set("", <xsl:for-each select="parameters[position()=3 or position()=4]">(<xsl:call-template name="expr"><xsl:with-param name="s" select="." /><xsl:with-param name="object" select="string($source/name)" /></xsl:call-template><xsl:text>).toInt(), </xsl:text></xsl:for-each>6);
                BasicArrayList cache = scene.<xsl:value-of select="$name" />CacheGDGameLayerList;
                if (cache.size() &gt; 0)
                {
                    pending = (cache.removeAt(0) as GDGameLayer);
                    pending!.setGDObject(created);
                }
                else
                {
                    if (game.creationIndex[<xsl:value-of select="$slot" />] == Integer.MAX_VALUE) game.creationIndex[<xsl:value-of select="$slot" />] = 0;
                    double scale = <xsl:value-of select="$gd" />LayoutUtil.getInstance().scale;
                    pending = <xsl:value-of select="$prefix" />GDResources.getInstance().<xsl:value-of select="$name" />GDGameLayerFactory.create(
                        <xsl:value-of select="$index" />, name + "_" + game.creationIndex[<xsl:value-of select="$slot" />].toString(), created, scale, scale,
                        GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                    game.creationIndex[<xsl:value-of select="$slot" />]++;
                }
                game.tempGameLayerArray[<xsl:value-of select="$slot" />] = pending;
                pending!.setAllBinaryGameLayerManager(manager);
                scene.<xsl:value-of select="$name" />GDGameLayerList.add(pending);
            }
            if ((mode == GDInvocation.end || mode == GDInvocation.normal || mode == GDInvocation.motion) &amp;&amp; pending != null)
            {
                pending!.updateGDObject(util.globalsGameTickTimeDelayHelper.timeDelta);
                manager.insert(pending!);
            }
            if (mode == GDInvocation.createSelected) return false;
    </xsl:template>
</xsl:stylesheet>