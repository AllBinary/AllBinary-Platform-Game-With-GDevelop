<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDNodeCommonJulia.xsl" />
    <xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0" />
    <xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0" />
    <xsl:param name="GD_J2SE_SHARED_INSTANCE_ORDER" select="'true'" />
    <xsl:param name="part" select="'Link'" />
    <xsl:template match="/game">
        <xsl:variable name="external" select="number($GD_EXTERNAL_LAYOUT_INDEX)" />
        <xsl:variable name="layout" select="$externals[position() = $external + 1]" />
        <xsl:variable name="id" select="number(substring(generate-id($layout), 2)) - 65536" />
        <xsl:variable name="instance" select="number($GD_CREATE_INSTANCE_INDEX)" />
        <xsl:variable name="class">
            <xsl:choose>
                <xsl:when test="$part = 'Register'"><xsl:value-of select="$prefix" />ExternalLayoutGDNodes</xsl:when>
                <xsl:when test="$part = 'Local'"><xsl:value-of select="$gd" />Game<xsl:value-of select="$instance" />CreateInstance</xsl:when>
                <xsl:when test="$part = 'Create'"><xsl:value-of select="$gd" />GameExternal<xsl:value-of select="$instance" />CreateInstance</xsl:when>
                <xsl:otherwise><xsl:value-of select="$gd" />Game<xsl:value-of select="$external" />ExternalLinkLayoutGDNode</xsl:otherwise>
            </xsl:choose>
        </xsl:variable>
        <xsl:if test="not($scene) or ($part = 'Link' and not($layout)) or ($part = 'Local' and not($scene/instances[position() = $instance + 1])) or ($part = 'Create' and not($layout/instances[position() = $instance + 1]))">
            <xsl:message terminate="yes">Missing Julia layout or instance for <xsl:value-of select="$class" />.</xsl:message>
        </xsl:if>
        <xsl:variable name="args">(this::<xsl:value-of select="$class" />, images::jOverloadType(:<xsl:value-of select="$prefix" />ImageResources), resources::jOverloadType(:<xsl:value-of select="$prefix" />GDResources))</xsl:variable>
        <xsl:call-template name="jl-class">
            <xsl:with-param name="class" select="$class" />
            <xsl:with-param name="base"><xsl:if test="$part='Register'">SpecialAnimation</xsl:if></xsl:with-param>
            <xsl:with-param name="fields">
                <xsl:if test="$part='Register'">
<xsl:text>    layoutNameList::Any
    layoutGDNodeList::Any
</xsl:text>
                </xsl:if>
            </xsl:with-param>
            <xsl:with-param name="setup">
                <xsl:if test="$part = 'Register'">
    this.layoutNameList = AllBinary.newBasicArrayListD()
    this.layoutGDNodeList = AllBinary.newBasicArrayListD()
    scene = AllBinary.getInstance(<xsl:value-of select="$prefix" />Globals)
    images = AllBinary.getInstanceOrCreate(<xsl:value-of select="$prefix" />ImageResources)
    resources = AllBinary.getInstanceOrCreate(<xsl:value-of select="$prefix" />GDResources)
                    <xsl:for-each select="$externals">
    AllBinary.init(AllBinary.getInstance(<xsl:value-of select="$gd" />Game<xsl:value-of select="position()-1" />ExternalLinkLayoutGDNode), images, resources)
    AllBinary.add(this.layoutNameList, "<xsl:value-of select="name" />")
    AllBinary.add(this.layoutGDNodeList, scene.<xsl:value-of select="name" />GDNode)
                    </xsl:for-each>
                </xsl:if>
            </xsl:with-param>
        </xsl:call-template>
        <xsl:choose>
            <xsl:when test="$part = 'Link'">
# extends GDNode: external layout callback
mutable struct <xsl:value-of select="$class" />_LayoutNode &lt;: JObject
    images::Any
    resources::Any
    <xsl:value-of select="$class" />_LayoutNode() = new(nothing, nothing)
end

function init<xsl:value-of select="$args" />
    game = AllBinary.getInstance(GDGameGlobals)
    scene = AllBinary.getInstance(<xsl:value-of select="$prefix" />Globals)
    game.nodeArray[game.NODE_<xsl:value-of select="$id" /> + 1] === nothing || throw(jNewException("IllegalStateException", "Duplicate layout <xsl:value-of select="$id" />"))
    node = <xsl:value-of select="$class" />_LayoutNode()
    jInitBase(:GDNode, node, Int32(<xsl:value-of select="$id" />))
    node.images = images
    node.resources = resources
    game.nodeArray[game.NODE_<xsl:value-of select="$id" /> + 1] = node
    scene.<xsl:value-of select="$layout/name" />GDNode = node
    nothing
end

function process(this::<xsl:value-of select="$class" />_LayoutNode)
                <xsl:for-each select="$layout/instances">
    AllBinary.init<xsl:if test="$GD_J2SE_SHARED_INSTANCE_ORDER != 'true'">Layout<xsl:value-of select="$external" /></xsl:if>(AllBinary.getInstance(<xsl:value-of select="$gd" />GameExternal<xsl:value-of select="position()-1" />CreateInstance), this.images, this.resources)
                </xsl:for-each>
    true
end
            </xsl:when>
            <xsl:when test="$part = 'Create' or $part = 'Local'">
                <xsl:if test="$part = 'Create'">
# J2SE shares each numbered helper across external layouts and retains the final definition.
function init<xsl:value-of select="$args" />
                    <xsl:for-each select="$externals">
                        <xsl:if test="instances[position() = $instance + 1] and not(following-sibling::externalLayouts[associatedLayout = $scene/name]/instances[position() = $instance + 1])">
    initLayout<xsl:value-of select="position()-1" />(this, images, resources)
                        </xsl:if>
                    </xsl:for-each>
end
                </xsl:if>
                <xsl:for-each select="$scene[$part='Local'] | $externals[$part='Create']">
                    <xsl:variable name="i" select="position() - 1" />
                    <xsl:for-each select="instances[position() = $instance + 1]">
                        <xsl:variable name="object" select="name" />
                        <xsl:if test="not($scene/objects[name=$object and (type='Sprite' or type='TextObject::Text')]) or angle != 0 or initialVariables or number(x)!=number(x) or number(y)!=number(y) or number(zOrder)!=number(zOrder)">
                            <xsl:message terminate="yes">Unsupported Julia instance <xsl:value-of select="$object" />.</xsl:message>
                        </xsl:if>
function init<xsl:if test="$part='Create'">Layout<xsl:value-of select="$i" /></xsl:if><xsl:value-of select="$args" />
    scene = AllBinary.getInstance(<xsl:value-of select="$prefix" />Globals)
    scale = AllBinary.getInstance(<xsl:value-of select="$gd" />LayoutUtil).scale
    manager = AllBinary.getInstance(ABToGBUtil).allBinaryGameLayerManager
                        <xsl:choose>
                            <xsl:when test="height != 0 and width != 0">
    width = Int32(<xsl:value-of select="width" />)
    height = Int32(<xsl:value-of select="height" />)
                            </xsl:when>
                            <xsl:otherwise>
    width = jNarrow(Int32, AllBinary.getWidth(images.<xsl:value-of select="$object" />Rectangle))
    height = jNarrow(Int32, AllBinary.getHeight(images.<xsl:value-of select="$object" />Rectangle))
                            </xsl:otherwise>
                        </xsl:choose>
    layers = scene.<xsl:value-of select="$object" />GDGameLayerList
    if layers.objectArray === AllBinary.getInstance(NullUtil).NULL_OBJECT_ARRAY
        AllBinary.ensureCapacity(layers, Int32(1))
    end
    name = scene.<xsl:value-of select="translate($object,$lower,$upper)" />_OBJECT_NAME
    obj = AllBinary.get(AllBinary.getInstance(<xsl:value-of select="$gd" />GDObjectsFactory).<xsl:value-of select="$object" />GDObjectFactory, width, height, name)
    AllBinary.set(obj, "", jToInt32(Float32(<xsl:value-of select="x" />) * scale), jToInt32(Float32(<xsl:value-of select="y" />) * scale), Int32(<xsl:choose>
                            <xsl:when test="contains(layer,'Below') or contains(layer,'touch')"><xsl:value-of select="zOrder" /></xsl:when>
                            <xsl:when test="not(string(layer)) or contains(layer,'Base Layer')"><xsl:value-of select="zOrder + 200" /></xsl:when>
                            <xsl:when test="contains(layer,'Above')"><xsl:value-of select="zOrder + 400" /></xsl:when>
                            <xsl:when test="contains(layer,'Overlay') or contains(layer,'UI') or contains(layer,'gui')"><xsl:value-of select="zOrder + 600" /></xsl:when>
                            <xsl:when test="contains(layer,'Top')"><xsl:value-of select="zOrder + 800" /></xsl:when>
                            <xsl:otherwise><xsl:message terminate="yes">Unknown Julia instance layer.</xsl:message></xsl:otherwise>
                        </xsl:choose>))
    obj.customScale = 1.0f0
    layer = AllBinary.create(resources.<xsl:value-of select="$object" />GDGameLayerFactory, Int32(<xsl:value-of select="$index" />),
        name * "_" * jstr(AllBinary.size(layers)), obj, scale, scale, staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS(GDConditionWithGroupActions))
    AllBinary.setAllBinaryGameLayerManager(layer, manager)
    AllBinary.add(layers, layer)
    AllBinary.add(scene.<xsl:value-of select="$object" />GDInstanceGDGameLayerList, layer)
    AllBinary.updateGDObject(layer, AllBinary.getInstance(GDUtil).globalsGameTickTimeDelayHelper.timeDelta)
    AllBinary.insert(manager, layer)
    nothing
end
                    </xsl:for-each>
                </xsl:for-each>
            </xsl:when>
        </xsl:choose>
    </xsl:template>
</xsl:stylesheet>