<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:key name="globalsObjectTypes" match="type" use="." />

    <xsl:template name="globals-list-name-suffix">
        <xsl:call-template name="string-replace-all">
            <xsl:with-param name="text" select="initialVariables/value" />
            <xsl:with-param name="find" select="'-'" />
            <xsl:with-param name="replacementText" select="'Neg'" />
        </xsl:call-template>
    </xsl:template>

    <xsl:template name="globals-once-fields">
        <xsl:variable name="objectsWithOnce" select="events/descendant-or-self::events[conditions/type/value = 'BuiltinCommonInstructions::Once']/actions[type/value = 'Opacity']/parameters[1]" />
        <xsl:for-each select="objects[name = $objectsWithOnce]">
            <xsl:text>    public readonly BasicArrayList </xsl:text><xsl:value-of select="name" /><xsl:text>OnceGDNodeList = new BasicArrayListD();
</xsl:text>
        </xsl:for-each>
    </xsl:template>

    <xsl:template name="globals-object-fields">
        <xsl:param name="scene" select="false()" />
        <xsl:for-each select="objectsGroups">
            <xsl:variable name="constant"><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name" /></xsl:call-template></xsl:variable>
            <xsl:text>    public readonly string </xsl:text><xsl:value-of select="$constant" /><xsl:text>_OBJECT_GROUPS_NAME = </xsl:text>
            <xsl:call-template name="object-csharp-string"><xsl:with-param name="text" select="name" /></xsl:call-template>
            <xsl:text>;
    public readonly Group </xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface;
    public readonly BasicArrayList </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerListOfList = new BasicArrayListD();
    public readonly BasicArrayList </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerRemoveListOfList = new BasicArrayListD();
    public readonly BasicArrayList </xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerListOfList = new BasicArrayListD();
    public readonly BasicArrayList </xsl:text><xsl:value-of select="name" /><xsl:text>GDConditionWithGroupActionsList = new BasicArrayListD();
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
            <xsl:variable name="name" select="name" />
            <xsl:variable name="suffix"><xsl:call-template name="globals-list-name-suffix" /></xsl:variable>
            <xsl:text>    public readonly BasicArrayList </xsl:text><xsl:value-of select="$name" /><xsl:text>GDGameLayerList</xsl:text><xsl:value-of select="$suffix" /><xsl:text> = new BasicArrayListD();
    public readonly BasicArrayList </xsl:text><xsl:value-of select="$name" /><xsl:text>RemoveList</xsl:text><xsl:value-of select="$suffix" /><xsl:text> = new BasicArrayListD();
</xsl:text>
            <xsl:if test="$scene or type = 'TextObject::Text'">
                <xsl:text>    public readonly BasicArrayList </xsl:text><xsl:value-of select="$name" /><xsl:text>RectangleList</xsl:text><xsl:value-of select="$suffix" /><xsl:text> = new BasicArrayListD();
</xsl:text>
            </xsl:if>
            <xsl:for-each select="animations[string-length(name) &gt; 0]">
                <xsl:text>    public readonly string </xsl:text>
                <xsl:call-template name="upper-case"><xsl:with-param name="text" select="translate(translate(name, ' ', '_'), '&quot;', '')" /></xsl:call-template>
                <xsl:text> = </xsl:text>
                <xsl:call-template name="object-csharp-string"><xsl:with-param name="text" select="name" /></xsl:call-template>
                <xsl:text>;
</xsl:text>
            </xsl:for-each>
        </xsl:for-each>
        <xsl:if test="objects/behaviors[type = 'DestroyOutsideBehavior::DestroyOutside']">
            <xsl:text>    public readonly GDBehavior destroyOutsideBehavior = new DestroyOutsideBehavior();
</xsl:text>
        </xsl:if>
        <xsl:for-each select="objects">
            <xsl:variable name="rotationFactor">
                <xsl:if test="not(animations[count(directions/sprites/image) &gt; 1]) and not(/game/properties/custom[name = current()/name and rotation])"> * 1.44f</xsl:if>
            </xsl:variable>
            <xsl:for-each select="animations/directions/sprites/points">
                <xsl:text>    public readonly GPoint @</xsl:text><xsl:value-of select="name" /><xsl:text> = PointFactory.getInstance().createXY((int) (</xsl:text><xsl:value-of select="x" /><xsl:text> * 36 / 25</xsl:text><xsl:value-of select="$rotationFactor" /><xsl:text>), (int) (</xsl:text><xsl:value-of select="y" /><xsl:text> * 36 / 25</xsl:text><xsl:value-of select="$rotationFactor" /><xsl:text>));
</xsl:text>
            </xsl:for-each>
            <xsl:text>    public readonly BasicArrayList </xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList;
</xsl:text>
            <xsl:if test="type = 'PrimitiveDrawing::Drawer'">
                <xsl:text>    public readonly string </xsl:text>
                <xsl:call-template name="upper-case"><xsl:with-param name="text" select="name" /></xsl:call-template>
                <xsl:text> = </xsl:text>
                <xsl:call-template name="object-csharp-string"><xsl:with-param name="text" select="name" /></xsl:call-template>
                <xsl:text>;
</xsl:text>
            </xsl:if>
        </xsl:for-each>
        <xsl:for-each select="objects">
            <xsl:text>    public readonly string </xsl:text><xsl:call-template name="object-name-constant" /><xsl:text> = </xsl:text>
            <xsl:call-template name="object-csharp-string"><xsl:with-param name="text" select="name" /></xsl:call-template>
            <xsl:text>;
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
            <xsl:text>    </xsl:text><xsl:if test="$scene"><xsl:text>public </xsl:text></xsl:if><xsl:text>readonly Group </xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface;
    public readonly BasicArrayList </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerDestroyedList;
</xsl:text>
        </xsl:for-each>
    </xsl:template>

    <xsl:template name="globals-object-types">
        <xsl:param name="scene" select="false()" />
        <xsl:for-each select="/game//objects/type[normalize-space(.) and generate-id() = generate-id(key('globalsObjectTypes', .)[1])]">
            <xsl:variable name="type">
                <xsl:call-template name="upper-case"><xsl:with-param name="text" select="translate(., ':', '_')" /></xsl:call-template>
            </xsl:variable>
            <xsl:text>    public readonly string </xsl:text><xsl:value-of select="$type" /><xsl:text> = </xsl:text>
            <xsl:choose>
                <xsl:when test="$scene"><xsl:text>GDGameGlobals.getInstance().</xsl:text><xsl:value-of select="$type" /></xsl:when>
                <xsl:otherwise><xsl:call-template name="object-csharp-string"><xsl:with-param name="text" select="." /></xsl:call-template></xsl:otherwise>
            </xsl:choose>
            <xsl:text>;
</xsl:text>
        </xsl:for-each>
    </xsl:template>

    <xsl:template name="globals-variable-type">
        <xsl:choose>
            <xsl:when test="type = 'string' and number(value) = value and not(contains(name, 'String'))">int</xsl:when>
            <xsl:when test="type = 'string'">string</xsl:when>
            <xsl:when test="type = 'number' and contains(name, 'Float')">float</xsl:when>
            <xsl:when test="type = 'number' and (contains(name, 'time') or contains(name, 'Long'))">long</xsl:when>
            <xsl:otherwise><xsl:call-template name="object-variable-type" /></xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template name="globals-variables">
        <xsl:param name="reset" select="false()" />
        <xsl:for-each select="variables[type = 'string' or type = 'number' or type = 'boolean' or type = 'array'][not($reset and type = 'number' and contains(name, 'scale'))]">
            <xsl:variable name="type"><xsl:call-template name="globals-variable-type" /></xsl:variable>
            <xsl:choose>
                <xsl:when test="$reset"><xsl:text>        this.@</xsl:text></xsl:when>
                <xsl:otherwise>
                    <xsl:if test="$type = 'string[]'">
                        <xsl:text>    public int </xsl:text><xsl:value-of select="name" /><xsl:text>Index;
</xsl:text>
                    </xsl:if>
                    <xsl:text>    public </xsl:text><xsl:value-of select="$type" /><xsl:text> @</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
            <xsl:value-of select="name" /><xsl:text> = </xsl:text>
            <xsl:choose>
                <xsl:when test="$type = 'string[]' and contains(name, 'highScoresNameArray')"><xsl:text>Array.Empty&lt;string&gt;()</xsl:text></xsl:when>
                <xsl:otherwise>
                    <xsl:call-template name="object-variable-value"><xsl:with-param name="fieldType" select="$type" /></xsl:call-template>
                </xsl:otherwise>
            </xsl:choose>
            <xsl:text>;
</xsl:text>
        </xsl:for-each>
    </xsl:template>

    <xsl:template name="globals-object-initialization">
        <xsl:param name="scene" select="false()" />
        <xsl:for-each select="objectsGroups">
            <xsl:text>        this.</xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface = this.groupFactory.getNextGroupByName(this.</xsl:text>
            <xsl:call-template name="upper-case"><xsl:with-param name="text" select="name" /></xsl:call-template>
            <xsl:text>_OBJECT_GROUPS_NAME);
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
            <xsl:text>        this.</xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerDestroyedList = new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
</xsl:text>
        </xsl:for-each>
        <xsl:if test="$scene"><xsl:call-template name="globals-assign-object-groups" /></xsl:if>
        <xsl:for-each select="objectsGroups">
            <xsl:variable name="group" select="name" />
            <xsl:for-each select="objects">
                <xsl:text>        this.</xsl:text><xsl:value-of select="$group" /><xsl:text>GDGameLayerListOfList.add(this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList);
</xsl:text>
                <xsl:if test="$scene">
                    <xsl:text>        this.</xsl:text><xsl:value-of select="$group" /><xsl:text>GDGameLayerRemoveListOfList.add(this.</xsl:text><xsl:value-of select="name" /><xsl:text>RemoveList);
</xsl:text>
                </xsl:if>
                <xsl:text>        this.</xsl:text><xsl:value-of select="$group" /><xsl:text>CacheGDGameLayerListOfList.add(this.</xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList);
</xsl:text>
            </xsl:for-each>
        </xsl:for-each>
        <xsl:if test="not($scene)"><xsl:call-template name="globals-assign-object-groups" /></xsl:if>
    </xsl:template>

    <xsl:template name="globals-assign-object-groups">
        <xsl:for-each select="objects">
            <xsl:text>        this.</xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface = this.groupFactory.getNextGroupByName(this.</xsl:text><xsl:call-template name="object-name-constant" /><xsl:text>);
</xsl:text>
        </xsl:for-each>
    </xsl:template>

    <xsl:template name="globals-remove-layer">
        <xsl:for-each select="objects[type = 'Sprite' or type = 'ParticleSystem::ParticleEmitter']">
            <xsl:variable name="name" select="name" />
            <xsl:text>        if (this.</xsl:text><xsl:value-of select="$name" /><xsl:text>GDGameLayerDestroyedList.contains(layerInterface)) {
            this.</xsl:text><xsl:value-of select="$name" /><xsl:text>GDGameLayerDestroyedList.remove(layerInterface);
            if (!this.</xsl:text><xsl:value-of select="$name" /><xsl:text>CacheGDGameLayerList.contains(layerInterface)) {
                this.</xsl:text><xsl:value-of select="$name" /><xsl:text>CacheGDGameLayerList.add(layerInterface);
            }
        }
</xsl:text>
        </xsl:for-each>
    </xsl:template>

    <xsl:template name="globals-layer-listener">
        <xsl:param name="globalsType" />
        <xsl:param name="listenerType" />
        <xsl:text>
    private sealed class </xsl:text><xsl:value-of select="$listenerType" /><xsl:text> : LayerManagerEventListener
    {
        private readonly </xsl:text><xsl:value-of select="$globalsType" /><xsl:text> globals;

        public </xsl:text><xsl:value-of select="$listenerType" /><xsl:text>(</xsl:text><xsl:value-of select="$globalsType" /><xsl:text> globals)
        {
            this.globals = globals;
        }

        public override void onDeleteLayerManagerEvent(LayerManagerEvent layerManagerEvent)
        {
            this.globals.layerManagerEventListenerRemove(layerManagerEvent.getLayerInterface());
        }
    }
</xsl:text>
    </xsl:template>
</xsl:stylesheet>

