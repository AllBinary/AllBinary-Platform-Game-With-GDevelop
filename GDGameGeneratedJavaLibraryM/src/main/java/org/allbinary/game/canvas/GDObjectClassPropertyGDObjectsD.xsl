<?xml version="1.0" encoding="UTF-8"?>
<!--
AllBinary Open License Version 1
Copyright (c) 2011 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template name="object-factory">
        <xsl:param name="class" />
        <xsl:param name="state" />
        <xsl:text>// Generated Code Do Not Modify
module org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$class" /><xsl:text>;
import jall;
static import org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$state" /><xsl:text>;
static import org_allbinary_game_canvas_GDExtensionGDNodes;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_game_layout_GDObjectFactory;
static import org_allbinary_game_layout_GDUtil;
static import org_allbinary_game_layer_behavior_GDBehaviorUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class </xsl:text><xsl:value-of select="$class" /><xsl:text> : JObjectBase {
    alias </xsl:text><xsl:value-of select="$state" /><xsl:text> = org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$state" /><xsl:text>.</xsl:text><xsl:value-of select="$state" /><xsl:text>;
    alias GDExtensionGDNodes = org_allbinary_game_canvas_GDExtensionGDNodes.GDExtensionGDNodes;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias GDObjectFactory = org_allbinary_game_layout_GDObjectFactory.GDObjectFactory;
    alias GDUtil = org_allbinary_game_layout_GDUtil.GDUtil;
    alias GDBehaviorUtil = org_allbinary_game_layer_behavior_GDBehaviorUtil.GDBehaviorUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;

</xsl:text>
        <xsl:choose>
            <xsl:when test="self::game">
                <xsl:call-template name="d-singleton">
                    <xsl:with-param name="class" select="$class" />
                    <xsl:with-param name="eager" select="true()" />
                </xsl:call-template>
        <xsl:text>    static </xsl:text><xsl:value-of select="$class" /><xsl:text> getInstanceOrCreate() { return getInstance(); }
</xsl:text>
            </xsl:when>
            <xsl:otherwise>
                <xsl:call-template name="d-singleton"><xsl:with-param name="class" select="$class" /></xsl:call-template>
            </xsl:otherwise>
        </xsl:choose>
        <xsl:text>    LogUtil logUtil;
    private </xsl:text><xsl:value-of select="$state" /><xsl:text> globals;
</xsl:text>
        <xsl:for-each select="objects">
        <xsl:text>    GDObjectFactory </xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactory;
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objectsGroups">
        <xsl:text>    BasicArrayList </xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactoryList;
</xsl:text>
        </xsl:for-each>
        <xsl:text>
    this() {
        this.logUtil = LogUtil.getInstance();
        GDBehaviorUtil.getInstance_jstatic();
        GDUtil.getInstance();
        this.globals = </xsl:text><xsl:value-of select="$state" /><xsl:text>.getInstance();
        GDExtensionGDNodes.getInstance();
</xsl:text>
        <xsl:for-each select="objects">
        <xsl:text>        this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactory = new </xsl:text><xsl:value-of select="$class" /><xsl:text>.</xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectClassGDObjectFactory();
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objectsGroups">
        <xsl:text>        this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactoryList = new BasicArrayListD();
</xsl:text>
            <xsl:for-each select="objects">
        <xsl:text>        this.</xsl:text><xsl:value-of select="../name" /><xsl:text>GDObjectFactoryList.add(this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactory);
</xsl:text>
            </xsl:for-each>
        </xsl:for-each>
        <xsl:text>    }
</xsl:text>
        <xsl:for-each select="objectsGroups">
        <xsl:text>    int get</xsl:text><xsl:value-of select="name" /><xsl:text>Index(string name) {
</xsl:text>
            <xsl:for-each select="objects">
        <xsl:text>        if (name == globals.</xsl:text><xsl:value-of select="translate(name, $d-lower, $d-upper)" /><xsl:text>_OBJECT_NAME) return </xsl:text><xsl:value-of select="position()-1" /><xsl:text>;
</xsl:text>
            </xsl:for-each>
        <xsl:text>        throw jthrowable(new JRuntimeException("Missing index for Name: " ~ name));
    }

    string get</xsl:text><xsl:value-of select="name" /><xsl:text>Name(string name) {
</xsl:text>
            <xsl:for-each select="objects">
                <xsl:variable name="key" select="concat(translate(name, $d-lower, $d-upper), '_OBJECT_NAME')" />
        <xsl:text>        if (name == globals.</xsl:text><xsl:value-of select="$key" /><xsl:text>) return globals.</xsl:text><xsl:value-of select="$key" /><xsl:text>;
</xsl:text>
            </xsl:for-each>
        <xsl:text>        throw jthrowable(new JRuntimeException("Missing Name: " ~ name));
    }
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objectsGroups | layouts/objectsGroups[not(name = preceding::objectsGroups/name)]">
        <xsl:text>    static class </xsl:text><xsl:value-of select="name" /><xsl:text> : org_allbinary_game_layout_GDObject.GDObject {
        this(int width, int height, string name, string type) {
            super(width, height, name, type);
        }
        override void reset() { this.initialVariables.reset(); }
    }
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
            <xsl:variable name="group" select="../objectsGroups[objects/name = current()/name][1]/name" />
            <xsl:variable name="base"><xsl:choose><xsl:when test="$group"><xsl:value-of select="concat($class, '.', $group)" /></xsl:when><xsl:otherwise>org_allbinary_game_layout_GDObject.GDObject</xsl:otherwise></xsl:choose></xsl:variable>
            <xsl:variable name="type"><xsl:choose><xsl:when test="type = 'Sprite'"><xsl:value-of select="$state" />.getInstance().SPRITE</xsl:when><xsl:otherwise>StringUtil.getInstance().EMPTY_STRING</xsl:otherwise></xsl:choose></xsl:variable>
        <xsl:text>    static final class </xsl:text><xsl:value-of select="name" /><xsl:text> : </xsl:text><xsl:value-of select="$base" /><xsl:text> {
</xsl:text>
            <xsl:if test="type = 'Sprite'">
        <xsl:text>        string[] ANIMATION_NAMES;
</xsl:text>
            </xsl:if>
            <xsl:call-template name="d-variables"><xsl:with-param name="declare" select="true()" /></xsl:call-template>
        <xsl:text>        this(int width, int height, string name) {
            super(width, height, name, </xsl:text><xsl:value-of select="$type" /><xsl:text>);
</xsl:text>
            <xsl:if test="type = 'Sprite'">
        <xsl:text>            this.ANIMATION_NAMES = jtyped(cast(string[])[
</xsl:text>
                <xsl:for-each select="animations[string(name)]">
        <xsl:text>                </xsl:text><xsl:value-of select="$state" /><xsl:text>.getInstance().</xsl:text><xsl:value-of select="translate(name, concat($d-lower, ' '), concat($d-upper, '_'))" /><xsl:text>,
</xsl:text>
                </xsl:for-each>
        <xsl:text>            ]);
</xsl:text>
            </xsl:if>
            <xsl:call-template name="d-variables" />
        <xsl:text>        }
</xsl:text>
            <xsl:if test="not($group) or variables">
        <xsl:text>        override void reset() {
            this.initialVariables.reset();
</xsl:text>
                <xsl:call-template name="d-variables" />
        <xsl:text>        }
</xsl:text>
            </xsl:if>
            <xsl:if test="type = 'Sprite'">
        <xsl:text>        override string getAnimationFromIndex(int index) {
            if (index &lt; 0 || index >= ANIMATION_NAMES.length) return "";
            return ANIMATION_NAMES[index];
        }

        override string getAnimation(string animationName) {
            foreach (value; ANIMATION_NAMES) {
                if (value == animationName) return value;
            }
            throw jthrowable(new JRuntimeException(animationName));
        }

        override bool setAnimation(string animationName) {
            foreach (i, value; ANIMATION_NAMES) {
                if (value == animationName) {
                    bool changed = animation != i;
                    animation = cast(int) i;
                    return changed || ANIMATION_NAMES.length == 1;
                }
            }
            return false;
        }
</xsl:text>
            </xsl:if>
        <xsl:text>    }

    static class </xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectClassGDObjectFactory : org_allbinary_game_layout_GDObjectFactory.GDObjectFactory {
        override GDObject get(int width, int height, string name) {
            return new </xsl:text><xsl:value-of select="$class" /><xsl:text>.</xsl:text><xsl:value-of select="name" /><xsl:text>(width, height, name);
        }
    }
</xsl:text>
        </xsl:for-each>
        <xsl:text>}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
