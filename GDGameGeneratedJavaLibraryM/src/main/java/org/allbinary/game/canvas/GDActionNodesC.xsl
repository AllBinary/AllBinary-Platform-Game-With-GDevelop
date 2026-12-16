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

    <xsl:template name="action-includes">
        <xsl:param name="nodes" />
        <xsl:call-template name="c-instance-helpers" />
<xsl:text>
#include "org/allbinary/canvas/GameGlobalsFactory.h"
#include "org/allbinary/game/GDGameCommandFactory.h"
#include "org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h"
#include "org/allbinary/graphics/displayable/MyCanvas.h"
#include "org/allbinary/time/GameTickTimeDelayHelperFactory.h"
#include "org/allbinary/thread/PathFindingThreadPool.h"
#include "org/allbinary/media/audio/PlayerComposite.h"
#include "org/allbinary/media/audio/Sound.h"
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" />ExternalLayoutGDNodes.h"
        <xsl:for-each select="$nodes[type/value='PlaySoundOnChannel' or type/value='PlaySoundCanal']">
<xsl:text>#include "org/allbinary/game/gd/resource/</xsl:text><xsl:call-template name="sound-class" />.h"
</xsl:for-each>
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
                <xsl:when test="$tick">GameTickTimeDelayHelperFactory_getInstance()-&gt;startTime</xsl:when>
                <xsl:when test="starts-with($s,'GlobalVariable(')">(GAME-&gt;</xsl:when>
                <xsl:when test="starts-with($s,'VariableString(')">GDUtil_VariableString(UTIL, SCENE-&gt;</xsl:when>
                <xsl:when test="starts-with($s,'Variable(')">(SCENE-&gt;</xsl:when>
                <xsl:when test="starts-with($s,'Time(&quot;timestamp&quot;)')">GameTickTimeDelayHelperFactory_getInstance()-&gt;startTime</xsl:when>
                <xsl:when test="starts-with($s,'Random(') or starts-with($s,'LargeNumberToString(') or starts-with($s,'floor(')">GDUtil_<xsl:value-of select="substring-before($s,'(')" />(UTIL, </xsl:when>
                <xsl:when test="starts-with($s,'TimeDelta(') or starts-with($s,'SceneWindowWidth(') or starts-with($s,'SceneWindowHeight(')">GDUtil_<xsl:value-of select="substring-before($s,'(')" />(UTIL</xsl:when>
                <xsl:when test="string-length($object) and starts-with($s,concat($object,'.'))">
                    <xsl:variable name="fn" select="substring-before(substring-after($s,'.'),'(')" />
                    <xsl:if test="not($fn='X' or $fn='Y' or $fn='Width' or $fn='Height')"><xsl:message terminate="yes">Unsupported C23 object expression <xsl:value-of select="$s" /></xsl:message></xsl:if>
                    <xsl:text>GDObject_</xsl:text><xsl:value-of select="$fn" />(obj<xsl:if test="$fn='Width' or $fn='Height'">, nullptr</xsl:if>)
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
        <xsl:variable name="value"><xsl:call-template name="expr"><xsl:with-param name="s" select="parameters[3]" /><xsl:with-param name="object" select="$name" /></xsl:call-template></xsl:variable>
        <xsl:if test="$t != 'Create'">
            if (mode == RELEASE || mode == END_NODE) return true;
        </xsl:if>
        <xsl:choose>
            <xsl:when test="$t='ModVarGlobal' or $t='ModVarScene' or $t='SetNumberVariable' or $t='ModVarGlobalTxt'">
                <xsl:if test="not($op='=' or $op='+' or $op='-' or $op='*' or $op='/')"><xsl:message terminate="yes">Unknown C23 assignment operator.</xsl:message></xsl:if>
                <xsl:choose>
                    <xsl:when test="($t='ModVarScene' or $t='SetNumberVariable') and $scene/variables[name=$name]">            SCENE-&gt;</xsl:when>
                    <xsl:when test="/game/variables[name=$name]">            GAME-&gt;</xsl:when>
                    <xsl:otherwise><xsl:message terminate="yes">Unknown C23 variable <xsl:value-of select="$name" /></xsl:message></xsl:otherwise>
                </xsl:choose>
                <xsl:value-of select="$name" /><xsl:text> </xsl:text><xsl:if test="$op!='='"><xsl:value-of select="$op" /></xsl:if>= <xsl:value-of select="$value" />;
            </xsl:when>
            <xsl:when test="$t='Scene'">
                <xsl:variable name="target" select="translate(parameters[2],'&quot;','')" />
                <xsl:if test="not(/game/layouts[name=$target])"><xsl:message terminate="yes">Unknown C23 target scene.</xsl:message></xsl:if>
            GameGlobalsFactory* globals = GameGlobalsFactory_getInstance();
            if (!globals-&gt;newCanvas &amp;&amp; globals-&gt;newDisplaybleTime &lt;= GameTickTimeDelayHelperFactory_getInstance()-&gt;startTime - 250) {
                JAVA_CALL(PathFindingThreadPool_getInstance(), clear);
                MyCanvas* canvas = (MyCanvas*) ABToGBUtil_getInstance()-&gt;abCanvas;
                JAVA_CALL(MyCanvas_getCustomCommandListener(canvas), commandAction,
                    GDGameCommandFactory_getInstance()-&gt;<xsl:value-of select="translate($target,$lower,$upper)" />_GD_LAYOUT, ProgressCanvasFactory_getInstance());
            }
            </xsl:when>
            <xsl:when test="$t='ResetTimer'">
            JAVA_CALL(SCENE-&gt;<xsl:value-of select="translate(parameters[2],'&quot;','')" />TimeDelayHelper, setStartTime, UTIL-&gt;globalsGameTickTimeDelayHelper-&gt;lastStartTime);
            </xsl:when>
            <xsl:when test="$t='HideLayer' or $t='ShowLayer'">
            /* J2SE records layer statistics here. Individual object actions set visibility. */
            if (mode != NORMAL) GDNode_processStats(node);
            </xsl:when>
            <xsl:when test="$t='PlaySoundOnChannel' or $t='PlaySoundCanal'">
            Sound* sound = <xsl:call-template name="sound-class" />_getInstance();
            PlayerComposite* player = JAVA_CALL(sound, getPlayerP);
                <xsl:if test="string-length(parameters[5])">
            int32_t volume = <xsl:call-template name="expr"><xsl:with-param name="s" select="parameters[5]" /></xsl:call-template>;
            JAVA_CALL(player, setVolume, volume, volume);
                </xsl:if>
            BasicArrayList* channel = GAME-&gt;channelSoundArray[<xsl:value-of select="$value" />];
            if (!JAVA_CALL(channel, contains, sound)) JAVA_CALL(channel, add, sound);
            JAVA_CALL(player, start);
            </xsl:when>
            <xsl:when test="$t='BuiltinExternalLayouts::CreateObjectsFromExternalLayout'">
                <xsl:variable name="target" select="translate(parameters[2],'&quot;','')" />
                <xsl:if test="not($externals[name=$target]) or parameters[3]!='0' or parameters[4]!='0' or parameters[5]!='1'"><xsl:message terminate="yes">Unsupported C23 external layout action.</xsl:message></xsl:if>
            <xsl:value-of select="$prefix" />ExternalLayoutGDNodes_getInstance();
            return RUN(SCENE-&gt;<xsl:value-of select="$target" />GDNode, process);
            </xsl:when>
            <xsl:when test="$t='Create'"><xsl:call-template name="create-object" /></xsl:when>
            <xsl:when test="$t='Delete'">
                <xsl:variable name="slot"><xsl:call-template name="slot"><xsl:with-param name="name" select="$name" /></xsl:call-template></xsl:variable>
                <xsl:variable name="right" select="boolean(ancestor::events/conditions[type/value='CollisionNP' and parameters[2]=$name])" />
            if (mode == SELECTED) {
                GDGameLayer_setDestroyed(layers[<xsl:value-of select="number($slot) + number($right) * count(//objects | //objectsGroups)" />], true);
            } else {
                <xsl:choose>
                    <xsl:when test="$scene/objectsGroups[name=$name]">
                BasicArrayList* lists = SCENE-&gt;<xsl:value-of select="$name" />GDGameLayerRemoveListOfList;
                for (int j = 0; j &lt; SIZE(lists); ++j) {
                    BasicArrayList* list = JAVA_CALL(lists, get, j);
                    </xsl:when>
                    <xsl:otherwise>
                BasicArrayList* list = SCENE-&gt;<xsl:value-of select="$name" />RemoveList;
                    </xsl:otherwise>
                </xsl:choose>
                for (int i = 0; i &lt; SIZE(list); ++i) GDGameLayer_setDestroyed(AT(list, i), true);
                JAVA_CALL(list, clear);
                <xsl:if test="$scene/objectsGroups[name=$name]">}</xsl:if>
            }
            </xsl:when>
            <xsl:when test="$t='Hide' or $t='Show' or $t='TextObject::String' or $t='SetX' or $t='SetY' or $t='MettreX' or $t='MettreY' or $t='ResizableCapability::ResizableBehavior::SetSize' or $t='ScalableCapability::ScalableBehavior::SetValue'">
                <xsl:variable name="each" select="ancestor::events[type='BuiltinCommonInstructions::ForEach' and object=$name]" />
            BasicArrayList* list = SCENE-&gt;<xsl:value-of select="$name" />GDGameLayerList;
            int first = mode == INDEXED ? idx : 0;
            int limit = mode == INDEXED ? idx + 1 : mode == SELECTED ? 1 : SIZE(list);
            for (int i = first; i &lt; limit; ++i) {
                GDGameLayer* layer = <xsl:if test="$each">mode == SELECTED ? layers[<xsl:call-template name="slot"><xsl:with-param name="name" select="$name" /></xsl:call-template>] : </xsl:if>AT(list, i);
                if (!layer) return false;
                GDObject* obj = layer-&gt;gdObject;
                <xsl:choose>
                    <xsl:when test="$t='Show' or $t='Hide'">
                JAVA_CALL(layer, setVisible, <xsl:value-of select="$t='Show'" />);
                    </xsl:when>
                    <xsl:when test="$t='TextObject::String'">
                GDGameLayer_setText(layer, <xsl:value-of select="$value" />);
                    </xsl:when>
                    <xsl:when test="contains($t,'Capability::')">
                        <xsl:variable name="v"><xsl:call-template name="expr"><xsl:with-param name="s" select="parameters[4]" /></xsl:call-template></xsl:variable>
                        <xsl:choose>
                            <xsl:when test="$t='ResizableCapability::ResizableBehavior::SetSize'">
                GDObject_updateSize(obj, <xsl:value-of select="$value" />, <xsl:value-of select="$v" />);
                GDGameLayer_updateSize(layer);
                            </xsl:when>
                            <xsl:otherwise>
                obj-&gt;scaleX = obj-&gt;scaleY = (float)(<xsl:value-of select="$v" />);
                            </xsl:otherwise>
                        </xsl:choose>
                GDGameLayer_setScalable(layer);
                GDGameLayer_updateGDObject(layer, UTIL-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:variable name="axis" select="substring($t,string-length($t))" />
                        <xsl:if test="not($op='=' or $op='+' or $op='-')"><xsl:message terminate="yes">Unsupported position operator.</xsl:message></xsl:if>
                GDObject_set<xsl:value-of select="$axis" />(obj, <xsl:if test="$op!='='">obj-&gt;<xsl:value-of select="translate($axis,'XY','xy')" />P <xsl:value-of select="$op" /><xsl:text> </xsl:text></xsl:if><xsl:value-of select="$value" />);
                GDGameLayer_updatePosition(layer);
                    </xsl:otherwise>
                </xsl:choose>
            }
            </xsl:when>
            <xsl:otherwise><xsl:message terminate="yes">Unsupported C23 action <xsl:value-of select="$t" /></xsl:message></xsl:otherwise>
        </xsl:choose>
            return true;
    </xsl:template>

    <xsl:template name="create-object">
        <xsl:variable name="name" select="parameters[2]" />
        <xsl:variable name="slot"><xsl:call-template name="slot"><xsl:with-param name="name" select="$name" /></xsl:call-template></xsl:variable>
        <xsl:variable name="source" select="$scene/objects[contains(current()/parameters[3],concat(name,'.')) or contains(current()/parameters[4],concat(name,'.'))]" />
        <xsl:if test="not($scene/objects[name=$name and type='Sprite']) or count($source)&gt;1 or string-length(translate(parameters[5],'&quot;',''))"><xsl:message terminate="yes">Unsupported C23 Create target <xsl:value-of select="$name" /></xsl:message></xsl:if>
            if (mode == RELEASE) return true;
            AllBinaryGameLayerManager* manager = ABToGBUtil_getInstance()-&gt;allBinaryGameLayerManager;
            if (mode != END_NODE) {
                state-&gt;created = nullptr;
        <xsl:if test="$source">
            <xsl:choose>
                <xsl:when test="ancestor::events[type='BuiltinCommonInstructions::ForEach' and object=$source/name] or preceding-sibling::actions[type/value='Create' and parameters[2]=$source/name]">
                GDObject* obj = layers[<xsl:call-template name="slot"><xsl:with-param name="name" select="$source/name" /></xsl:call-template>]-&gt;gdObject;
                </xsl:when>
                <xsl:otherwise>
                BasicArrayList* source = SCENE-&gt;<xsl:value-of select="$source/name" />GDGameLayerList;
                if (!SIZE(source)) return false;
                GDObject* obj = AT(source, 0)-&gt;gdObject;
                </xsl:otherwise>
            </xsl:choose>
        </xsl:if>
                int32_t height = <xsl:value-of select="$prefix" />ImageResources_<xsl:value-of select="$name" />Height(<xsl:value-of select="$prefix" />ImageResources_getInstance(), 0);
                const char* name = SCENE-&gt;<xsl:value-of select="translate($name,$lower,$upper)" />_OBJECT_NAME;
                GDObject* created = JAVA_CALL(<xsl:value-of select="$gd" />GDObjectsFactory_getInstance()-&gt;<xsl:value-of select="$name" />GDObjectFactory, get, height, height, name);
                GDObject_set(created, "", <xsl:for-each select="parameters[position()=3 or position()=4]"><xsl:call-template name="expr"><xsl:with-param name="s" select="." /><xsl:with-param name="object" select="string($source/name)" /></xsl:call-template><xsl:text>, </xsl:text></xsl:for-each>6);
                BasicArrayList* cache = SCENE-&gt;<xsl:value-of select="$name" />CacheGDGameLayerList;
                if (SIZE(cache)) {
                    state-&gt;created = JAVA_CALL(cache, removeAt, 0);
                    GDGameLayer_setGDObject(state-&gt;created, created);
                } else {
                    int32_t* seq = &amp;GAME-&gt;creationIndex[<xsl:value-of select="$slot" />];
                    if (*seq == INT32_MAX) *seq = 0;
                    state-&gt;created = createLayer(<xsl:value-of select="$prefix" />GDResources_getInstance()-&gt;<xsl:value-of select="$name" />GDGameLayerFactory, name, (*seq)++, created);
                }
                TEMP[<xsl:value-of select="$slot" />] = state-&gt;created;
                JAVA_CALL(state-&gt;created, setAllBinaryGameLayerManager, manager);
                JAVA_CALL(SCENE-&gt;<xsl:value-of select="$name" />GDGameLayerList, add, state-&gt;created);
            }
            if ((mode == END_NODE || mode == NORMAL || mode == MOTION) &amp;&amp; state-&gt;created) {
                GDGameLayer_updateGDObject(state-&gt;created, UTIL-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
                JAVA_CALL(manager, insert, state-&gt;created);
            }
            return mode != CREATE_GD;
    </xsl:template>
</xsl:stylesheet>
