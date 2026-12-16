<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDNodeCommonDart.xsl" />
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
            <xsl:message terminate="yes">Missing Dart layout or instance for <xsl:value-of select="$class" />.</xsl:message>
        </xsl:if>
        <xsl:variable name="args">(<xsl:value-of select="$prefix" />ImageResources images, <xsl:value-of select="$prefix" />GDResources resources)</xsl:variable>
        <xsl:call-template name="dart-class">
            <xsl:with-param name="class" select="$class" />
            <xsl:with-param name="imports">
                <xsl:call-template name="dart-import"><xsl:with-param name="type" select="concat($prefix,'ImageResources')" /></xsl:call-template>
                <xsl:call-template name="dart-import"><xsl:with-param name="type" select="concat($prefix,'GDResources')" /></xsl:call-template>
                <xsl:call-template name="dart-import"><xsl:with-param name="type" select="concat($prefix,'Globals')" /></xsl:call-template>
                <xsl:choose>
                    <xsl:when test="$part='Register'">
<xsl:text>import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
</xsl:text>
                        <xsl:for-each select="$externals">
                            <xsl:call-template name="dart-import"><xsl:with-param name="type" select="concat($gd, 'Game',position()-1,'ExternalLinkLayoutGDNode')" /></xsl:call-template>
                        </xsl:for-each>
                    </xsl:when>
                    <xsl:when test="$part='Link'">
<xsl:text>import 'package:allbinary/org/allbinary/game/layout/GDNode.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGameGlobals.dart';
</xsl:text>
                        <xsl:for-each select="$layout/instances">
                            <xsl:call-template name="dart-import"><xsl:with-param name="type" select="concat($gd,'GameExternal',position()-1,'CreateInstance')" /></xsl:call-template>
                        </xsl:for-each>
                    </xsl:when>
                    <xsl:otherwise>
<xsl:text>import 'package:allbinary/org/allbinary/game/canvas/ABToGBUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/special/GDConditionWithGroupActions.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layout/GDUtil.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/logic/NullUtil.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
</xsl:text>
                        <xsl:call-template name="dart-import"><xsl:with-param name="type" select="concat($gd,'LayoutUtil')" /></xsl:call-template>
                        <xsl:call-template name="dart-import"><xsl:with-param name="type" select="concat($gd,'GDObjectsFactory')" /></xsl:call-template>
                    </xsl:otherwise>
                </xsl:choose>
            </xsl:with-param>
            <xsl:with-param name="base"><xsl:choose>
                <xsl:when test="$part = 'Register'">SpecialAnimation</xsl:when>
                <xsl:otherwise>Object</xsl:otherwise>
            </xsl:choose></xsl:with-param>
            <xsl:with-param name="fields">
                <xsl:if test="$part = 'Register'">
    late final BasicArrayList layoutNameList;
    late final BasicArrayList layoutGDNodeList;
                </xsl:if>
            </xsl:with-param>
            <xsl:with-param name="setup">
                <xsl:if test="$part = 'Register'">
        layoutNameList = BasicArrayListD();
        layoutGDNodeList = BasicArrayListD();
        <xsl:value-of select="$prefix" />Globals scene = <xsl:value-of select="$prefix" />Globals.getInstance();
        <xsl:value-of select="$prefix" />ImageResources images = <xsl:value-of select="$prefix" />ImageResources.getInstanceOrCreate();
        <xsl:value-of select="$prefix" />GDResources resources = <xsl:value-of select="$prefix" />GDResources.getInstanceOrCreate();
                    <xsl:for-each select="$externals">
        <xsl:value-of select="$gd" />Game<xsl:value-of select="position()-1" />ExternalLinkLayoutGDNode.getInstance().init(images, resources);
        layoutNameList.add("<xsl:value-of select="name" />");
        layoutGDNodeList.add(scene.<xsl:value-of select="name" />GDNode);
                    </xsl:for-each>
                </xsl:if>
            </xsl:with-param>
            <xsl:with-param name="body">
                <xsl:choose>
                    <xsl:when test="$part = 'Link'">
    void init<xsl:value-of select="$args" />
    {
        GDGameGlobals game = GDGameGlobals.getInstance();
        <xsl:value-of select="$prefix" />Globals scene = <xsl:value-of select="$prefix" />Globals.getInstance();
        if (game.nodeArray[game.NODE_<xsl:value-of select="$id" />] != null)
            throw StateError("Duplicate external layout node <xsl:value-of select="$id" />");
        GDNode node = <xsl:value-of select="$class" />_LayoutNode(images, resources);
        game.nodeArray[game.NODE_<xsl:value-of select="$id" />] = node;
        scene.<xsl:value-of select="$layout/name" />GDNode = node;
    }
                    </xsl:when>
                    <xsl:when test="$part = 'Create' or $part = 'Local'">
                        <xsl:if test="$part = 'Create'">
    // The Java generator reuses the same numbered class for all external layouts.
    void init<xsl:value-of select="$args" />
    {
                            <xsl:for-each select="$externals">
                                <xsl:if test="instances[position() = $instance + 1] and not(following-sibling::externalLayouts[associatedLayout = $scene/name]/instances[position() = $instance + 1])">
        initLayout<xsl:value-of select="position()-1" />(images, resources);
                                </xsl:if>
                            </xsl:for-each>
    }
                        </xsl:if>
                        <xsl:for-each select="$scene[$part='Local'] | $externals[$part='Create']">
                            <xsl:variable name="i" select="position() - 1" />
                            <xsl:for-each select="instances[position() = $instance + 1]">
                                <xsl:variable name="object" select="name" />
                                <xsl:if test="not($scene/objects[name=$object and (type='Sprite' or type='TextObject::Text')]) or angle != 0 or initialVariables or number(x)!=number(x) or number(y)!=number(y) or number(zOrder)!=number(zOrder)">
                                    <xsl:message terminate="yes">Unsupported Dart instance <xsl:value-of select="$object" />.</xsl:message>
                                </xsl:if>
    void init<xsl:if test="$part='Create'">Layout<xsl:value-of select="$i" /></xsl:if><xsl:value-of select="$args" />
    {
        <xsl:value-of select="$prefix" />Globals scene = <xsl:value-of select="$prefix" />Globals.getInstance();
        double scale = <xsl:value-of select="$gd" />LayoutUtil.getInstance().scale;
        AllBinaryGameLayerManager manager = ABToGBUtil.getInstance().allBinaryGameLayerManager;
                                <xsl:choose>
                                    <xsl:when test="height != 0 and width != 0">
        int width = <xsl:value-of select="width" />;
        int height = <xsl:value-of select="height" />;
                                    </xsl:when>
                                    <xsl:otherwise>
        int width = images.<xsl:value-of select="$object" />Rectangle.getWidth();
        int height = images.<xsl:value-of select="$object" />Rectangle.getHeight();
                                    </xsl:otherwise>
                                </xsl:choose>
        BasicArrayList layers = scene.<xsl:value-of select="$object" />GDGameLayerList;
        if (identical(layers.objectArray, NullUtil.getInstance().NULL_OBJECT_ARRAY)) layers.ensureCapacity(1);
        String name = scene.<xsl:value-of select="translate($object,$lower,$upper)" />_OBJECT_NAME;
        GDObject obj = <xsl:value-of select="$gd" />GDObjectsFactory.getInstance().<xsl:value-of select="$object" />GDObjectFactory.get(width, height, name);
        obj.set("", (<xsl:value-of select="x" /> * scale).toInt(), (<xsl:value-of select="y" /> * scale).toInt(), <xsl:choose>
                            <xsl:when test="contains(layer,'Below') or contains(layer,'touch')"><xsl:value-of select="zOrder" /></xsl:when>
                            <xsl:when test="not(string(layer)) or contains(layer,'Base Layer')"><xsl:value-of select="zOrder + 200" /></xsl:when>
                            <xsl:when test="contains(layer,'Above')"><xsl:value-of select="zOrder + 400" /></xsl:when>
                            <xsl:when test="contains(layer,'Overlay') or contains(layer,'UI') or contains(layer,'gui')"><xsl:value-of select="zOrder + 600" /></xsl:when>
                            <xsl:when test="contains(layer,'Top')"><xsl:value-of select="zOrder + 800" /></xsl:when>
                            <xsl:otherwise><xsl:message terminate="yes">Unknown Dart instance layer.</xsl:message></xsl:otherwise>
                        </xsl:choose>);
        obj.customScale = 1.0;
        GDGameLayer layer = resources.<xsl:value-of select="$object" />GDGameLayerFactory.create(<xsl:value-of select="$index" />, name + "_" + layers.size().toString(),
            obj, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
        layer.setAllBinaryGameLayerManager(manager);
        layers.add(layer);
        scene.<xsl:value-of select="$object" />GDInstanceGDGameLayerList.add(layer);
        layer.updateGDObject(GDUtil.getInstance().globalsGameTickTimeDelayHelper.timeDelta);
        manager.insert(layer);
    }
                            </xsl:for-each>
                        </xsl:for-each>
                    </xsl:when>
                </xsl:choose>
            </xsl:with-param>
        </xsl:call-template>
        <xsl:if test="$part='Link'">
class <xsl:value-of select="$class" />_LayoutNode extends GDNode {
    final <xsl:value-of select="$prefix" />ImageResources images;
    final <xsl:value-of select="$prefix" />GDResources resources;
    <xsl:value-of select="$class" />_LayoutNode(this.images, this.resources) : super(<xsl:value-of select="$id" />);

    @override
    bool process()
    {
            <xsl:for-each select="$layout/instances">
        <xsl:value-of select="$gd" />GameExternal<xsl:value-of select="position()-1" />CreateInstance.getInstance().init<xsl:if test="$GD_J2SE_SHARED_INSTANCE_ORDER != 'true'">Layout<xsl:value-of select="$external" /></xsl:if>(images, resources);
            </xsl:for-each>
        return true;
    }
}
        </xsl:if>
    </xsl:template>
</xsl:stylesheet>