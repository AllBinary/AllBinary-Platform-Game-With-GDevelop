<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />
    <xsl:param name="GD_CURRENT_INDEX" select="0" />
    <xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0" />
    <xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0" />
    <xsl:param name="part" select="'Link'" />
    <!-- The Java generator writes all layouts of a scene to the same numbered helper.
         Set this to false to use each layout's own coordinates instead. -->
    <xsl:param name="GD_J2SE_SHARED_INSTANCE_ORDER" select="'true'" />

    <xsl:template match="/game">
        <xsl:variable name="scene" select="layouts[position() = number($GD_CURRENT_INDEX) + 1]" />
        <xsl:variable name="layouts" select="externalLayouts[associatedLayout = $scene/name]" />
        <xsl:variable name="layout" select="$layouts[position() = number($GD_EXTERNAL_LAYOUT_INDEX) + 1]" />
        <xsl:variable name="gd" select="concat('GD', number($GD_CURRENT_INDEX))" />
        <xsl:variable name="prefix" select="concat($gd, 'SpecialAnimation')" />
        <xsl:variable name="id" select="number(substring(generate-id($layout), 2)) - 65536" />
        <xsl:variable name="instance" select="number($GD_CREATE_INSTANCE_INDEX)" />
        <xsl:variable name="class">
            <xsl:choose>
                <xsl:when test="$part = 'Register'"><xsl:value-of select="$prefix" />ExternalLayoutGDNodes</xsl:when>
                <xsl:when test="$part = 'Local'"><xsl:value-of select="$gd" />Game<xsl:value-of select="$instance" />CreateInstance</xsl:when>
                <xsl:when test="$part = 'Create'"><xsl:value-of select="$gd" />GameExternal<xsl:value-of select="$instance" />CreateInstance</xsl:when>
                <xsl:otherwise><xsl:value-of select="$gd" />Game<xsl:value-of select="number($GD_EXTERNAL_LAYOUT_INDEX)" />ExternalLinkLayoutGDNode</xsl:otherwise>
            </xsl:choose>
        </xsl:variable>
        <xsl:if test="not($scene) or ($part = 'Link' and not($layout)) or ($part = 'Local' and not($scene/instances[position() = $instance + 1])) or ($part = 'Create' and not($layout/instances[position() = $instance + 1]))">
            <xsl:message terminate="yes">Missing external layout or instance for <xsl:value-of select="$class" />.</xsl:message>
        </xsl:if>
<xsl:text>// Generated Code Do Not Modify
using System;
using org.allbinary.animation;
using org.allbinary.animation.special;
using org.allbinary.game.layer;
using org.allbinary.game.layer.special;
using org.allbinary.game.layout;
using org.allbinary.logic;
using org.allbinary.util;

namespace org.allbinary.game.canvas;

public class </xsl:text><xsl:value-of select="$class" /><xsl:if test="$part = 'Register'"> : SpecialAnimation</xsl:if>
{
    private static readonly <xsl:value-of select="$class" /> instance = new <xsl:value-of select="$class" />();
    public <xsl:if test="$part = 'Register'">new </xsl:if>static <xsl:value-of select="$class" /> getInstance() { return instance; }

    private readonly <xsl:value-of select="$prefix" />Globals globals = <xsl:value-of select="$prefix" />Globals.getInstance();

        <xsl:choose>
            <xsl:when test="$part = 'Register'">
    public readonly BasicArrayList layoutNameList = new BasicArrayListD();
    public readonly BasicArrayList layoutGDNodeList = new BasicArrayListD();

    private <xsl:value-of select="$class" />() : base(AnimationBehavior.getInstance())
    {
        var imageResources = <xsl:value-of select="$prefix" />ImageResources.getInstanceOrCreate();
        var resources = <xsl:value-of select="$prefix" />GDResources.getInstanceOrCreate();
                <xsl:for-each select="$layouts">
<xsl:text>        </xsl:text><xsl:value-of select="$gd" />Game<xsl:value-of select="position() - 1" />ExternalLinkLayoutGDNode.getInstance().init(imageResources, resources);
        this.layoutNameList.add("<xsl:value-of select="name" />");
        this.layoutGDNodeList.add(this.globals.<xsl:value-of select="name" />GDNode);
                </xsl:for-each>
    }
            </xsl:when>
            <xsl:when test="$part = 'Local'">
    private <xsl:value-of select="$class" />() {}
                <xsl:for-each select="$scene/instances[position() = $instance + 1]">
                        <xsl:call-template name="create-instance">
                            <xsl:with-param name="scene" select="$scene" />
                            <xsl:with-param name="gd" select="$gd" />
                            <xsl:with-param name="prefix" select="$prefix" />
                            <xsl:with-param name="method" select="'init'" />
                        </xsl:call-template>
                </xsl:for-each>
            </xsl:when>
            <xsl:when test="$part = 'Link'">
    private <xsl:value-of select="$class" />() {}

    public void init(<xsl:value-of select="$prefix" />ImageResources images, <xsl:value-of select="$prefix" />GDResources resources)
    {
        var game = GDGameGlobals.getInstance();
        if (game.nodeArray[game.NODE_<xsl:value-of select="$id" />] != null) throw new InvalidOperationException("<xsl:value-of select="$id" />");
        var node = new LayoutNode(images, resources);
        game.nodeArray[game.NODE_<xsl:value-of select="$id" />] = node;
        this.globals.<xsl:value-of select="$layout/name" />GDNode = node;
    }

    private sealed class LayoutNode : GDNode
    {
        private readonly <xsl:value-of select="$prefix" />ImageResources images;
        private readonly <xsl:value-of select="$prefix" />GDResources resources;

        public LayoutNode(<xsl:value-of select="$prefix" />ImageResources images, <xsl:value-of select="$prefix" />GDResources resources) : base(<xsl:value-of select="$id" />)
        {
            this.images = images;
            this.resources = resources;
        }

        public override bool process()
        {
                <xsl:for-each select="$layout/instances">
<xsl:text>            </xsl:text><xsl:value-of select="$gd" />GameExternal<xsl:value-of select="position() - 1" />CreateInstance.getInstance().<xsl:choose>
                        <xsl:when test="$GD_J2SE_SHARED_INSTANCE_ORDER = 'true'">init</xsl:when>
                        <xsl:otherwise>initLayout<xsl:value-of select="number($GD_EXTERNAL_LAYOUT_INDEX)" /></xsl:otherwise>
                    </xsl:choose>(this.images, this.resources);
                </xsl:for-each>
            return true;
        }
    }
            </xsl:when>
            <xsl:otherwise>
    private <xsl:value-of select="$class" />() {}

    public void init(<xsl:value-of select="$prefix" />ImageResources images, <xsl:value-of select="$prefix" />GDResources resources)
    {
                <xsl:for-each select="$layouts">
                    <xsl:if test="instances[position() = $instance + 1] and not(following-sibling::externalLayouts[associatedLayout = $scene/name]/instances[position() = $instance + 1])">
        initLayout<xsl:value-of select="position() - 1" />(images, resources);
                    </xsl:if>
                </xsl:for-each>
    }
                <xsl:for-each select="$layouts">
                    <xsl:variable name="index" select="position() - 1" />
                    <xsl:for-each select="instances[position() = $instance + 1]">
                        <xsl:call-template name="create-instance">
                            <xsl:with-param name="scene" select="$scene" />
                            <xsl:with-param name="gd" select="$gd" />
                            <xsl:with-param name="prefix" select="$prefix" />
                            <xsl:with-param name="method" select="concat('initLayout', $index)" />
                        </xsl:call-template>
                    </xsl:for-each>
                </xsl:for-each>
            </xsl:otherwise>
        </xsl:choose>
<xsl:text>}
</xsl:text>
    </xsl:template>

    <xsl:template name="create-instance">
        <xsl:param name="scene" />
        <xsl:param name="gd" />
        <xsl:param name="prefix" />
        <xsl:param name="method" />
        <xsl:variable name="object" select="name" />
        <xsl:if test="not($scene/objects[name = $object and (type = 'Sprite' or type = 'TextObject::Text')]) or angle != 0 or initialVariables or number(x) != number(x) or number(y) != number(y) or number(zOrder) != number(zOrder)">
                            <xsl:message terminate="yes">Unsupported instance settings for <xsl:value-of select="$object" /> in <xsl:value-of select="../name" />.</xsl:message>
        </xsl:if>
        <xsl:variable name="constant" select="concat(translate($object, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'), '_OBJECT_NAME')" />
    public void <xsl:value-of select="$method" />(<xsl:value-of select="$prefix" />ImageResources images, <xsl:value-of select="$prefix" />GDResources resources)
    {
        float scale = <xsl:value-of select="$gd" />LayoutUtil.getInstance().scale;
        var manager = ABToGBUtil.getInstance().allBinaryGameLayerManager;
        <xsl:choose>
            <xsl:when test="height != 0 and width != 0">
        int width = <xsl:value-of select="width" />;
        int height = <xsl:value-of select="height" />;
            </xsl:when>
            <xsl:otherwise>
        var rectangle = images.<xsl:value-of select="$object" />Rectangle;
        int width = (int) rectangle.getWidth();
        int height = (int) rectangle.getHeight();
            </xsl:otherwise>
        </xsl:choose>
        var layers = this.globals.<xsl:value-of select="$object" />GDGameLayerList;
        if (layers.objectArray == NullUtil.getInstance().NULL_OBJECT_ARRAY) layers.ensureCapacity(1);
        string name = this.globals.<xsl:value-of select="$constant" />;
        var obj = <xsl:value-of select="$gd" />GDObjectsFactory.getInstance().<xsl:value-of select="$object" />GDObjectFactory.get(width, height, name);
        obj.set(string.Empty, (int) (<xsl:value-of select="x" />f * scale), (int) (<xsl:value-of select="y" />f * scale), <xsl:choose>
            <xsl:when test="contains(layer, 'Below') or contains(layer, 'touch')"><xsl:value-of select="zOrder" /></xsl:when>
            <xsl:when test="not(string(layer)) or contains(layer, 'Base Layer')"><xsl:value-of select="zOrder + 200" /></xsl:when>
            <xsl:when test="contains(layer, 'Above')"><xsl:value-of select="zOrder + 400" /></xsl:when>
            <xsl:when test="contains(layer, 'Overlay') or contains(layer, 'UI') or contains(layer, 'gui')"><xsl:value-of select="zOrder + 600" /></xsl:when>
            <xsl:when test="contains(layer, 'Top')"><xsl:value-of select="zOrder + 800" /></xsl:when>
            <xsl:otherwise><xsl:message terminate="yes">Unknown instance layer <xsl:value-of select="layer" />.</xsl:message></xsl:otherwise>
        </xsl:choose>);
        obj.customScale = 1.0f;
        var layer = resources.<xsl:value-of select="$object" />GDGameLayerFactory.create(<xsl:value-of select="number($GD_CURRENT_INDEX)" />, name + "_" + layers.size(), obj, scale, scale,
            GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
        layer.setAllBinaryGameLayerManager(manager);
        layers.add(layer);
        this.globals.<xsl:value-of select="$object" />GDInstanceGDGameLayerList.add(layer);
        layer.updateGDObject(GDUtil.getInstance().globalsGameTickTimeDelayHelper.timeDelta);
        manager.insert(layer);
    }
    </xsl:template>
</xsl:stylesheet>
