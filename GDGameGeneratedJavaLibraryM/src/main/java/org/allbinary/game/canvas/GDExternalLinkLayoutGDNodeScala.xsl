<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDNodeCommonScala.xsl" />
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
            <xsl:message terminate="yes">Missing Scala layout or instance for <xsl:value-of select="$class" />.</xsl:message>
        </xsl:if>
        <xsl:variable name="args">(images: <xsl:value-of select="$prefix" />ImageResources, resources: <xsl:value-of select="$prefix" />GDResources)</xsl:variable>
        <xsl:call-template name="scala-class">
            <xsl:with-param name="class" select="$class" />
            <xsl:with-param name="base"><xsl:if test="$part='Register'">SpecialAnimation</xsl:if></xsl:with-param>
            <xsl:with-param name="imports">
import _root_.org.allbinary.game.layout.{GDNode, GDUtil}
import _root_.org.allbinary.game.layer.special.GDConditionWithGroupActions
import _root_.org.allbinary.logic.NullUtil
import _root_.org.allbinary.util.{BasicArrayList, BasicArrayListD}
            </xsl:with-param>
            <xsl:with-param name="setup">
                <xsl:if test="$part = 'Register'">
    val layoutNameList: BasicArrayList = new BasicArrayListD()
    val layoutGDNodeList: BasicArrayList = new BasicArrayListD()
    private val scene = <xsl:value-of select="$prefix" />Globals.getInstance()
    private val images = <xsl:value-of select="$prefix" />ImageResources.getInstanceOrCreate()
    private val resources = <xsl:value-of select="$prefix" />GDResources.getInstanceOrCreate()
                    <xsl:for-each select="$externals">
    <xsl:value-of select="$gd" />Game<xsl:value-of select="position()-1" />ExternalLinkLayoutGDNode.getInstance().init(images, resources)
    layoutNameList.add("<xsl:value-of select="name" />")
    layoutGDNodeList.add(scene.<xsl:value-of select="name" />GDNode)
                    </xsl:for-each>
                </xsl:if>
            </xsl:with-param>
            <xsl:with-param name="body">
                <xsl:choose>
                    <xsl:when test="$part = 'Link'">
    def init<xsl:value-of select="$args" />: Unit = {
        val game = GDGameGlobals.getInstance()
        val scene = <xsl:value-of select="$prefix" />Globals.getInstance()
        if (game.nodeArray(game.NODE_<xsl:value-of select="$id" />) != null)
            throw new IllegalStateException("Duplicate external layout node <xsl:value-of select="$id" />")
        val node = new LayoutNode(images, resources)
        game.nodeArray(game.NODE_<xsl:value-of select="$id" />) = node
        scene.<xsl:value-of select="$layout/name" />GDNode = node
    }

    private final class LayoutNode<xsl:value-of select="$args" /> extends GDNode(<xsl:value-of select="$id" />) {
        override def process(): Boolean = {
                        <xsl:for-each select="$layout/instances">
            <xsl:value-of select="$gd" />GameExternal<xsl:value-of select="position()-1" />CreateInstance.getInstance().init<xsl:if test="$GD_J2SE_SHARED_INSTANCE_ORDER != 'true'">Layout<xsl:value-of select="$external" /></xsl:if>(images, resources)
                        </xsl:for-each>
            true
        }
    }
                    </xsl:when>
                    <xsl:when test="$part = 'Create' or $part = 'Local'">
                        <xsl:if test="$part = 'Create'">
    // J2SE uses the last external layout that provides this numbered helper.
    def init<xsl:value-of select="$args" />: Unit = {
                            <xsl:for-each select="$externals">
                                <xsl:if test="instances[position() = $instance + 1] and not(following-sibling::externalLayouts[associatedLayout = $scene/name]/instances[position() = $instance + 1])">
        initLayout<xsl:value-of select="position()-1" />(images, resources)
                                </xsl:if>
                            </xsl:for-each>
    }
                        </xsl:if>
                        <xsl:for-each select="$scene[$part='Local'] | $externals[$part='Create']">
                            <xsl:variable name="i" select="position() - 1" />
                            <xsl:for-each select="instances[position() = $instance + 1]">
                                <xsl:variable name="object" select="name" />
                                <xsl:if test="not($scene/objects[name=$object and (type='Sprite' or type='TextObject::Text')]) or angle != 0 or initialVariables or number(x)!=number(x) or number(y)!=number(y) or number(zOrder)!=number(zOrder)">
                                    <xsl:message terminate="yes">Unsupported Scala instance <xsl:value-of select="$object" />.</xsl:message>
                                </xsl:if>
    def init<xsl:if test="$part='Create'">Layout<xsl:value-of select="$i" /></xsl:if><xsl:value-of select="$args" />: Unit = {
        val scene = <xsl:value-of select="$prefix" />Globals.getInstance()
        val scale = <xsl:value-of select="$gd" />LayoutUtil.getInstance().scale
        val manager = ABToGBUtil.getInstance().allBinaryGameLayerManager
                                <xsl:choose>
                                    <xsl:when test="height != 0 and width != 0">
        val width = <xsl:value-of select="width" />
        val height = <xsl:value-of select="height" />
                                    </xsl:when>
                                    <xsl:otherwise>
        val width = images.<xsl:value-of select="$object" />Rectangle.getWidth()
        val height = images.<xsl:value-of select="$object" />Rectangle.getHeight()
                                    </xsl:otherwise>
                                </xsl:choose>
        val layers = scene.<xsl:value-of select="$object" />GDGameLayerList
        if (layers.objectArray eq NullUtil.getInstance().NULL_OBJECT_ARRAY) layers.ensureCapacity(1)
        val name = scene.<xsl:value-of select="translate($object,$lower,$upper)" />_OBJECT_NAME
        val obj = <xsl:value-of select="$gd" />GDObjectsFactory.getInstance().<xsl:value-of select="$object" />GDObjectFactory.get(width, height, name)
        obj.set("", (<xsl:value-of select="x" /> * scale).toInt, (<xsl:value-of select="y" /> * scale).toInt, <xsl:choose>
                            <xsl:when test="contains(layer,'Below') or contains(layer,'touch')"><xsl:value-of select="zOrder" /></xsl:when>
                            <xsl:when test="not(string(layer)) or contains(layer,'Base Layer')"><xsl:value-of select="zOrder + 200" /></xsl:when>
                            <xsl:when test="contains(layer,'Above')"><xsl:value-of select="zOrder + 400" /></xsl:when>
                            <xsl:when test="contains(layer,'Overlay') or contains(layer,'UI') or contains(layer,'gui')"><xsl:value-of select="zOrder + 600" /></xsl:when>
                            <xsl:when test="contains(layer,'Top')"><xsl:value-of select="zOrder + 800" /></xsl:when>
                            <xsl:otherwise><xsl:message terminate="yes">Unknown Scala instance layer.</xsl:message></xsl:otherwise>
                        </xsl:choose>)
        obj.customScale = 1.0f
        val layer = resources.<xsl:value-of select="$object" />GDGameLayerFactory.create(<xsl:value-of select="$index" />, name + "_" + layers.size(),
            obj, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
        layer.setAllBinaryGameLayerManager(manager)
        layers.add(layer)
        scene.<xsl:value-of select="$object" />GDInstanceGDGameLayerList.add(layer)
        layer.updateGDObject(GDUtil.getInstance().globalsGameTickTimeDelayHelper.timeDelta)
        manager.insert(layer)
    }
                            </xsl:for-each>
                        </xsl:for-each>
                    </xsl:when>
                </xsl:choose>
            </xsl:with-param>
        </xsl:call-template>
    </xsl:template>
</xsl:stylesheet>