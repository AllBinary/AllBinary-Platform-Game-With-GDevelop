<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDNodeCommonC.xsl" />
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
            <xsl:message terminate="yes">Missing C23 layout or instance for <xsl:value-of select="$class" />.</xsl:message>
        </xsl:if>
        <xsl:variable name="signature">(<xsl:value-of select="$class" />* self, <xsl:value-of select="$prefix" />ImageResources* images, <xsl:value-of select="$prefix" />GDResources* resources)</xsl:variable>
        <xsl:call-template name="c-singleton">
            <xsl:with-param name="class" select="$class" />
            <xsl:with-param name="fields">
                <xsl:if test="$part = 'Register'">
<xsl:text>    BasicArrayList* layoutNameList;
    BasicArrayList* layoutGDNodeList;
</xsl:text>
                </xsl:if>
            </xsl:with-param>
            <xsl:with-param name="prototypes">
                <xsl:if test="$part != 'Register'">
<xsl:text>void </xsl:text><xsl:value-of select="$class" />_initMethod<xsl:value-of select="$signature" />;
</xsl:if>
                <xsl:if test="$part = 'Create'">
                    <xsl:for-each select="$externals">
                        <xsl:if test="instances[position() = $instance + 1]">
<xsl:text>void </xsl:text><xsl:value-of select="$class" />_initLayout<xsl:value-of select="position() - 1" /><xsl:value-of select="$signature" />;
</xsl:if>
                    </xsl:for-each>
                </xsl:if>
            </xsl:with-param>
            <xsl:with-param name="includes">
                <xsl:call-template name="c-helpers" />
                <xsl:choose>
                    <xsl:when test="$part = 'Register'">
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/allbinary/game/canvas/<xsl:value-of select="$prefix" />GDResources.h"
#include "org/allbinary/game/canvas/<xsl:value-of select="$prefix" />ImageResources.h"
                        <xsl:for-each select="$externals">
<xsl:text>#include "</xsl:text><xsl:value-of select="$gd" />Game<xsl:value-of select="position() - 1" />ExternalLinkLayoutGDNode.h"
</xsl:for-each>
                    </xsl:when>
                    <xsl:when test="$part = 'Link'">
                        <xsl:for-each select="$layout/instances">
<xsl:text>#include "</xsl:text><xsl:value-of select="$gd" />GameExternal<xsl:value-of select="position() - 1" />CreateInstance.h"
</xsl:for-each>
                    </xsl:when>
                    <xsl:otherwise><xsl:call-template name="c-instance-helpers" /></xsl:otherwise>
                </xsl:choose>
            </xsl:with-param>
            <xsl:with-param name="registration">
                <xsl:if test="$part != 'Register'">
    java_register_method("<xsl:value-of select="$class" />", "init", (void*) <xsl:value-of select="$class" />_initMethod);
</xsl:if>
            </xsl:with-param>
            <xsl:with-param name="setup">
                <xsl:if test="$part = 'Register'">
    self-&gt;layoutNameList = (BasicArrayList*)BasicArrayListD_new();
    self-&gt;layoutGDNodeList = (BasicArrayList*)BasicArrayListD_new();
    <xsl:value-of select="$prefix" />ImageResources* images = <xsl:value-of select="$prefix" />ImageResources_getInstanceOrCreate();
    <xsl:value-of select="$prefix" />GDResources* resources = <xsl:value-of select="$prefix" />GDResources_getInstanceOrCreate();
                    <xsl:for-each select="$externals">
                        <xsl:variable name="link" select="concat($gd,'Game', position()-1, 'ExternalLinkLayoutGDNode')" />
    <xsl:value-of select="$link" />_initMethod(<xsl:value-of select="$link" />_getInstance(), images, resources);
    JAVA_CALL(self-&gt;layoutNameList, add, "<xsl:value-of select="name" />");
    JAVA_CALL(self-&gt;layoutGDNodeList, add, SCENE-&gt;<xsl:value-of select="name" />GDNode);
</xsl:for-each>
                </xsl:if>
            </xsl:with-param>
        </xsl:call-template>
        <xsl:choose>
            <xsl:when test="$part = 'Link'">
typedef struct {
    GDNode base;
    <xsl:value-of select="$prefix" />ImageResources* images;
    <xsl:value-of select="$prefix" />GDResources* resources;
} LayoutNode;

static bool processLayout(LayoutNode* node) {
                <xsl:for-each select="$layout/instances">
                    <xsl:variable name="helper" select="concat($gd, 'GameExternal', position() - 1, 'CreateInstance')" />
<xsl:text>    </xsl:text><xsl:value-of select="$helper" /><xsl:choose>
                        <xsl:when test="$GD_J2SE_SHARED_INSTANCE_ORDER = 'true'">_initMethod</xsl:when>
                        <xsl:otherwise>_initLayout<xsl:value-of select="$external" /></xsl:otherwise>
                    </xsl:choose>(<xsl:value-of select="$helper" />_getInstance(), node-&gt;images, node-&gt;resources);
</xsl:for-each>
    return true;
}

void <xsl:value-of select="$class" />_initMethod<xsl:value-of select="$signature" /> {
    if (NODE(<xsl:value-of select="$id" />)) java_throw(java_exception_new("RuntimeException", "Duplicate layout node"));
    const char* type = "<xsl:value-of select="$class" />_LayoutNode";
    java_register_class(type, "GDNode");
    java_register_method(type, "process", (void*)processLayout);
    LayoutNode* node = java_object_alloc(sizeof(*node), type);
    GDNode_init(&amp;node-&gt;base, <xsl:value-of select="$id" />);
    node-&gt;images = images;
    node-&gt;resources = resources;
    NODE(<xsl:value-of select="$id" />) = &amp;node-&gt;base;
    SCENE-&gt;<xsl:value-of select="$layout/name" />GDNode = &amp;node-&gt;base;
}
            </xsl:when>
            <xsl:when test="$part = 'Local' or $part = 'Create'">
                <xsl:if test="$part = 'Create'">
/* J2SE's helper name is shared by all external layouts of the scene.
   Preserve the last layout's choice while also exposing every individual layout. */
void <xsl:value-of select="$class" />_initMethod<xsl:value-of select="$signature" /> {
                    <xsl:for-each select="$externals">
                        <xsl:if test="instances[position() = $instance + 1] and not(following-sibling::externalLayouts[associatedLayout = $scene/name]/instances[position() = $instance + 1])">
    <xsl:value-of select="$class" />_initLayout<xsl:value-of select="position() - 1" />(self, images, resources);
</xsl:if>
                    </xsl:for-each>
}
                </xsl:if>
                <xsl:for-each select="$scene[$part = 'Local'] | $externals[$part = 'Create']">
                    <xsl:variable name="i" select="position() - 1" />
                    <xsl:for-each select="instances[position() = $instance + 1]">
                        <xsl:variable name="object" select="name" />
                        <xsl:if test="not($scene/objects[name = $object and (type = 'Sprite' or type = 'TextObject::Text')]) or angle != 0 or initialVariables or number(x) != number(x) or number(y) != number(y) or number(zOrder) != number(zOrder)">
                            <xsl:message terminate="yes">Unsupported C23 instance <xsl:value-of select="$object" />.</xsl:message>
                        </xsl:if>
void <xsl:value-of select="$class" />_init<xsl:choose><xsl:when test="$part = 'Create'">Layout<xsl:value-of select="$i" /></xsl:when><xsl:otherwise>Method</xsl:otherwise></xsl:choose><xsl:value-of select="$signature" /> {
    float scale = <xsl:value-of select="$gd" />LayoutUtil_getInstance()-&gt;scale;
    AllBinaryGameLayerManager* manager = ABToGBUtil_getInstance()-&gt;allBinaryGameLayerManager;
                        <xsl:choose>
                            <xsl:when test="height != 0 and width != 0">
    int32_t width = <xsl:value-of select="width" />;
    int32_t height = <xsl:value-of select="height" />;
                            </xsl:when>
                            <xsl:otherwise>
    int32_t width = INT_CALL(images-&gt;<xsl:value-of select="$object" />Rectangle, getWidth);
    int32_t height = INT_CALL(images-&gt;<xsl:value-of select="$object" />Rectangle, getHeight);
                            </xsl:otherwise>
                        </xsl:choose>
    BasicArrayList* list = SCENE-&gt;<xsl:value-of select="$object" />GDGameLayerList;
    if (list-&gt;objectArray == NullUtil_getInstance()-&gt;NULL_OBJECT_ARRAY) JAVA_CALL(list, ensureCapacity, 1);
    const char* name = SCENE-&gt;<xsl:value-of select="translate($object,$lower,$upper)" />_OBJECT_NAME;
    GDObject* object = JAVA_CALL(<xsl:value-of select="$gd" />GDObjectsFactory_getInstance()-&gt;<xsl:value-of select="$object" />GDObjectFactory, get, width, height, name);
    GDObject_set(object, "", (int32_t)((float)<xsl:value-of select="x" /> * scale), (int32_t)((float)<xsl:value-of select="y" /> * scale), <xsl:choose>
                            <xsl:when test="contains(layer,'Below') or contains(layer,'touch')"><xsl:value-of select="zOrder" /></xsl:when>
                            <xsl:when test="not(string(layer)) or contains(layer,'Base Layer')"><xsl:value-of select="zOrder + 200" /></xsl:when>
                            <xsl:when test="contains(layer,'Above')"><xsl:value-of select="zOrder + 400" /></xsl:when>
                            <xsl:when test="contains(layer,'Overlay') or contains(layer,'UI') or contains(layer,'gui')"><xsl:value-of select="zOrder + 600" /></xsl:when>
                            <xsl:when test="contains(layer,'Top')"><xsl:value-of select="zOrder + 800" /></xsl:when>
                            <xsl:otherwise><xsl:message terminate="yes">Unknown C23 instance layer.</xsl:message></xsl:otherwise>
                        </xsl:choose>);
    object-&gt;customScale = 1.0f;
    GDGameLayer* layer = createLayer(resources-&gt;<xsl:value-of select="$object" />GDGameLayerFactory, name, SIZE(list), object);
    JAVA_CALL(layer, setAllBinaryGameLayerManager, manager);
    JAVA_CALL(list, add, layer);
    JAVA_CALL(SCENE-&gt;<xsl:value-of select="$object" />GDInstanceGDGameLayerList, add, layer);
    GDGameLayer_updateGDObject(layer, UTIL-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    JAVA_CALL(manager, insert, layer);
}
                    </xsl:for-each>
                </xsl:for-each>
            </xsl:when>
        </xsl:choose>
    </xsl:template>
</xsl:stylesheet>
