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
        <xsl:variable name="scene" select="self::layouts" />
        <xsl:text>// Generated Code Do Not Modify
class </xsl:text><xsl:value-of select="$class" /><xsl:text> : JObjectBase
{
    LogUtil@ logUtil;
    </xsl:text><xsl:value-of select="$state" /><xsl:text>@ globals;
</xsl:text>
        <xsl:for-each select="objects">
        <xsl:text>    GDObjectFactory@ </xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactory;
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objectsGroups">
        <xsl:text>    BasicArrayList@ </xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactoryList;
</xsl:text>
        </xsl:for-each>
        <xsl:text>
    </xsl:text><xsl:value-of select="$class" /><xsl:text>@ jinit_</xsl:text><xsl:value-of select="$class" /><xsl:text>()
    {
        @this.logUtil = LogUtil::getInstance();
        @this.globals = </xsl:text><xsl:value-of select="$state" /><xsl:text>::getInstance();
</xsl:text>
        <xsl:for-each select="objects">
            <xsl:variable name="factory" select="concat($class, '_', name, 'GDObjectClassGDObjectFactory')" />
        <xsl:text>        @this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="$factory" /><xsl:text>().jinit_</xsl:text><xsl:value-of select="$factory" /><xsl:text>(this);
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objectsGroups">
        <xsl:text>        @this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactoryList = BasicArrayListD().jinit_BasicArrayListD();
</xsl:text>
            <xsl:for-each select="objects">
        <xsl:text>        this.</xsl:text><xsl:value-of select="../name" /><xsl:text>GDObjectFactoryList.add(this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactory);
</xsl:text>
            </xsl:for-each>
        </xsl:for-each>
        <xsl:text>        return this;
    }
</xsl:text>
        <xsl:for-each select="objectsGroups">
        <xsl:text>    int get</xsl:text><xsl:value-of select="name" /><xsl:text>Index(string name)
    {
</xsl:text>
            <xsl:for-each select="objects">
        <xsl:text>        if (name == this.globals.</xsl:text><xsl:value-of select="translate(name, $as-lower, $as-upper)" /><xsl:text>_OBJECT_NAME) return </xsl:text><xsl:value-of select="position()-1" /><xsl:text>;
</xsl:text>
            </xsl:for-each>
        <xsl:text>        jthrow(RuntimeException().jinit_RuntimeException("Missing index for Name: " + name));
        return -1;
    }

    string get</xsl:text><xsl:value-of select="name" /><xsl:text>Name(string name)
    {
</xsl:text>
            <xsl:for-each select="objects">
                <xsl:variable name="key" select="concat(translate(name, $as-lower, $as-upper), '_OBJECT_NAME')" />
        <xsl:text>        if (name == this.globals.</xsl:text><xsl:value-of select="$key" /><xsl:text>) return this.globals.</xsl:text><xsl:value-of select="$key" /><xsl:text>;
</xsl:text>
            </xsl:for-each>
        <xsl:text>        jthrow(RuntimeException().jinit_RuntimeException("Missing Name: " + name));
        return "";
    }
</xsl:text>
        </xsl:for-each>
        <xsl:text>}
</xsl:text>
        <xsl:call-template name="as-singleton"><xsl:with-param name="class" select="$class" /></xsl:call-template>
        <xsl:for-each select="objectsGroups">
            <xsl:variable name="object" select="concat($class, '_', name)" />
        <xsl:text>class </xsl:text><xsl:value-of select="$object" /><xsl:text> : GDObject
{
    </xsl:text><xsl:value-of select="$object" /><xsl:text>@ jinit_</xsl:text><xsl:value-of select="$object" /><xsl:text>(</xsl:text><xsl:value-of select="$class" /><xsl:text>@ owner, int width, int height, string name, string type)
    {
        this.jinit_GDObject(width, height, name, type);
        return this;
    }

    void reset()
    {
        this.initialVariables.reset();
    }
}
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
            <xsl:variable name="object" select="concat($class, '_', name)" />
            <xsl:variable name="factory" select="concat($object, 'GDObjectClassGDObjectFactory')" />
            <xsl:variable name="animations" select="animations[string(name)]" />
            <xsl:variable name="group" select="../objectsGroups[objects/name = current()/name][1]/name" />
            <xsl:variable name="base"><xsl:choose><xsl:when test="$group"><xsl:value-of select="concat($class, '_', $group)" /></xsl:when><xsl:otherwise>GDObject</xsl:otherwise></xsl:choose></xsl:variable>
        <xsl:text>class </xsl:text><xsl:value-of select="$object" /><xsl:text> : </xsl:text><xsl:value-of select="$base" /><xsl:text>
{
</xsl:text>
            <xsl:if test="type = 'Sprite'">
        <xsl:text>    string[]@ ANIMATION_NAMES;
</xsl:text>
            </xsl:if>
            <xsl:call-template name="as-variables"><xsl:with-param name="declare" select="true()" /></xsl:call-template>
        <xsl:text>    </xsl:text><xsl:value-of select="$object" /><xsl:text>@ jinit_</xsl:text><xsl:value-of select="$object" /><xsl:text>(</xsl:text><xsl:value-of select="$class" /><xsl:text>@ owner, int width, int height, string name)
    {
</xsl:text>
                <xsl:text>        this.jinit_</xsl:text><xsl:value-of select="$base" /><xsl:text>(</xsl:text><xsl:if test="$group">owner, </xsl:if><xsl:text>width, height, name, </xsl:text>
                <xsl:choose>
                    <xsl:when test="type = 'Sprite'">owner.globals.SPRITE</xsl:when>
                    <xsl:otherwise>StringUtil::getInstance().EMPTY_STRING</xsl:otherwise>
                </xsl:choose>
        <xsl:text>);
</xsl:text>
            <xsl:if test="type = 'Sprite'">
        <xsl:text>        @this.ANIMATION_NAMES = array&lt;string>(</xsl:text><xsl:value-of select="count($animations)" /><xsl:text>);
</xsl:text>
                <xsl:for-each select="$animations">
        <xsl:text>        this.ANIMATION_NAMES[</xsl:text><xsl:value-of select="position()-1" /><xsl:text>] = owner.globals.</xsl:text><xsl:value-of select="translate(name, concat($as-lower, ' '), concat($as-upper, '_'))" /><xsl:text>;
</xsl:text>
                </xsl:for-each>
            </xsl:if>
            <xsl:call-template name="as-variables" />
        <xsl:text>        return this;
    }
</xsl:text>
            <xsl:if test="not($group) or variables">
        <xsl:text>    void reset()
    {
        this.initialVariables.reset();
</xsl:text>
                <xsl:call-template name="as-variables" />
        <xsl:text>    }
</xsl:text>
            </xsl:if>
            <xsl:if test="type = 'Sprite'">
        <xsl:text>    string getAnimationFromIndex(int index)
    {
        // Unnamed sprites still have an image at index zero.
        if (index &lt; 0 || index &gt;= int(this.ANIMATION_NAMES.length())) return "";
        return this.ANIMATION_NAMES[index];
    }

    string getAnimation(string animationName)
    {
        for (int i = 0; i &lt; int(this.ANIMATION_NAMES.length()); ++i)
            if (this.ANIMATION_NAMES[i] == animationName) return this.ANIMATION_NAMES[i];
        jthrow(RuntimeException().jinit_RuntimeException(animationName));
        return "";
    }

    bool setAnimation(string animationName)
    {
        int count = int(this.ANIMATION_NAMES.length());
        for (int i = 0; i &lt; count; ++i) {
            if (this.ANIMATION_NAMES[i] == animationName) {
                bool changed = this.animation != i;
                this.animation = i;
                return changed || count == 1;
            }
        }
        return false;
    }
</xsl:text>
            </xsl:if>
        <xsl:text>}

class </xsl:text><xsl:value-of select="$factory" /><xsl:text> : GDObjectFactory
{
    </xsl:text><xsl:value-of select="$class" /><xsl:text>@ owner;

    </xsl:text><xsl:value-of select="$factory" /><xsl:text>@ jinit_</xsl:text><xsl:value-of select="$factory" /><xsl:text>(</xsl:text><xsl:value-of select="$class" /><xsl:text>@ owner)
    {
        this.jinit_GDObjectFactory();
        @this.owner = owner;
        return this;
    }

    GDObject@ get(int width, int height, string name)
    {
        return </xsl:text><xsl:value-of select="$object" /><xsl:text>().jinit_</xsl:text><xsl:value-of select="$object" /><xsl:text>(this.owner, width, height, name);
    }
}
</xsl:text>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
