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
<xsl:variable name="c-lower" select="'abcdefghijklmnopqrstuvwxyz'" />
    <xsl:variable name="c-upper" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ'" />
    <xsl:output method="text" />
    <xsl:template name="c-prototypes">
        <xsl:param name="class" />
        <xsl:param name="singleton" select="true()" />
        <xsl:param name="eager" select="false()" />
        <xsl:text>void </xsl:text><xsl:value-of select="$class" /><xsl:text>_register(void);
void </xsl:text><xsl:value-of select="$class" /><xsl:text>_staticInit(void);
void </xsl:text><xsl:value-of select="$class" /><xsl:text>_init(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this);
</xsl:text><xsl:value-of select="$class" /><xsl:text>* </xsl:text><xsl:value-of select="$class" /><xsl:text>_new(void);
#define </xsl:text><xsl:value-of select="$class" /><xsl:text>_new0 </xsl:text><xsl:value-of select="$class" /><xsl:text>_new
#define </xsl:text><xsl:value-of select="$class" /><xsl:text>_init0 </xsl:text><xsl:value-of select="$class" /><xsl:text>_init
</xsl:text>
        <xsl:if test="$singleton">
        <xsl:value-of select="$class" /><xsl:text>* </xsl:text><xsl:value-of select="$class" /><xsl:text>_getInstance(void);
</xsl:text>
            <xsl:if test="not($eager)">
        <xsl:value-of select="$class" /><xsl:text>* </xsl:text><xsl:value-of select="$class" /><xsl:text>_getInstanceOrCreate(void);
</xsl:text>
            </xsl:if>
        </xsl:if>
    </xsl:template>
    <xsl:template name="c-construct">
        <xsl:param name="class" />
        <xsl:param name="base" select="'Object'" />
        <xsl:param name="singleton" select="true()" />
        <xsl:param name="eager" select="false()" />
        <xsl:param name="methods" />
        <xsl:if test="$singleton">
        <xsl:text>static </xsl:text><xsl:value-of select="$class" /><xsl:text>* </xsl:text><xsl:value-of select="$class" /><xsl:text>_instance;
</xsl:text>
        </xsl:if>
        <xsl:text>void </xsl:text><xsl:value-of select="$class" /><xsl:text>_staticInit(void) {
</xsl:text>
        <xsl:if test="$eager">
        <xsl:text>    static bool initialized;
    if (initialized) return;
    initialized = true;
    </xsl:text><xsl:value-of select="$class" /><xsl:text>_instance = </xsl:text><xsl:value-of select="$class" /><xsl:text>_new();
</xsl:text>
        </xsl:if>
        <xsl:text>}

void </xsl:text><xsl:value-of select="$class" /><xsl:text>_register(void) {
    static bool registered;
    if (registered) return;
    registered = true;
    java_register_class("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "</xsl:text><xsl:value-of select="$base" /><xsl:text>");
    java_register_method("</xsl:text><xsl:value-of select="$class" /><xsl:text>", "&lt;new>", (void*) </xsl:text><xsl:value-of select="$class" /><xsl:text>_new);
</xsl:text>
        <xsl:value-of select="$methods" />
        <xsl:text>}

</xsl:text><xsl:value-of select="$class" /><xsl:text>* </xsl:text><xsl:value-of select="$class" /><xsl:text>_new(void) {
    </xsl:text><xsl:value-of select="$class" /><xsl:text>* this = java_object_alloc(sizeof(</xsl:text><xsl:value-of select="$class" /><xsl:text>), "</xsl:text><xsl:value-of select="$class" /><xsl:text>");
    </xsl:text><xsl:value-of select="$class" /><xsl:text>_init(this);
    return this;
}
</xsl:text>
        <xsl:if test="$singleton">
        <xsl:value-of select="$class" /><xsl:text>* </xsl:text><xsl:value-of select="$class" /><xsl:text>_getInstance(void) {
    </xsl:text><xsl:value-of select="$class" /><xsl:text>_staticInit();
    return </xsl:text><xsl:value-of select="$class" /><xsl:text>_instance;
}
</xsl:text>
            <xsl:if test="not($eager)">
        <xsl:value-of select="$class" /><xsl:text>* </xsl:text><xsl:value-of select="$class" /><xsl:text>_getInstanceOrCreate(void) {
    if (!</xsl:text><xsl:value-of select="$class" /><xsl:text>_instance) </xsl:text><xsl:value-of select="$class" /><xsl:text>_instance = </xsl:text><xsl:value-of select="$class" /><xsl:text>_new();
    return </xsl:text><xsl:value-of select="$class" /><xsl:text>_instance;
}
</xsl:text>
            </xsl:if>
        </xsl:if>
        <xsl:text>
void </xsl:text><xsl:value-of select="$class" /><xsl:text>_init(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this) {
    </xsl:text><xsl:value-of select="$class" /><xsl:text>_register();
    </xsl:text><xsl:value-of select="$class" /><xsl:text>_staticInit();
</xsl:text>
    </xsl:template>
    <xsl:template name="c-variable-type">
        <xsl:choose>
            <xsl:when test="type = 'boolean'">bool</xsl:when>
            <xsl:when test="type = 'string' and (contains(name, 'String') or not(number(value) = value))">const char*</xsl:when>
            <xsl:when test="contains(name, 'Float')">float</xsl:when>
            <xsl:when test="contains(name, 'time') or contains(name, 'Long') or contains(name, 'Time') or contains(name, 'Delay') or contains(name, 'score')">int64_t</xsl:when>
            <xsl:otherwise>int32_t</xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    <xsl:template name="c-variables">
        <xsl:param name="declare" select="false()" />
        <xsl:for-each select="variables[type = 'number' or type = 'boolean' or type = 'string']">
            <xsl:variable name="type"><xsl:call-template name="c-variable-type" /></xsl:variable>
            <xsl:choose>
                <xsl:when test="$declare">
        <xsl:text>    </xsl:text><xsl:value-of select="$type" /><xsl:text> </xsl:text><xsl:value-of select="name" /><xsl:text>;
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:text>    this-></xsl:text><xsl:value-of select="name" /><xsl:text> = </xsl:text>
                    <xsl:choose>
                        <xsl:when test="$type = 'const char*' and not(string(value))">StringUtil_getInstance()->EMPTY_STRING</xsl:when>
                        <xsl:when test="$type = 'const char*'"><xsl:text>"</xsl:text><xsl:call-template name="c-string"><xsl:with-param name="text" select="value" /></xsl:call-template><xsl:text>"</xsl:text></xsl:when>
                        <xsl:otherwise><xsl:value-of select="value" /></xsl:otherwise>
                    </xsl:choose>
        <xsl:text>;
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:for-each>
    </xsl:template>
    <xsl:template name="c-string">
        <xsl:param name="text" />
        <xsl:if test="string-length($text)">
            <xsl:variable name="first" select="substring($text, 1, 1)" />
            <xsl:choose>
                <xsl:when test="$first = '&quot;' or $first = '\'">\<xsl:value-of select="$first" /></xsl:when>
                <xsl:when test="$first = '&#10;'">\n</xsl:when>
                <xsl:when test="$first = '&#13;'">\r</xsl:when>
                <xsl:otherwise><xsl:value-of select="$first" /></xsl:otherwise>
            </xsl:choose>
            <xsl:call-template name="c-string"><xsl:with-param name="text" select="substring($text, 2)" /></xsl:call-template>
        </xsl:if>
    </xsl:template>
    <xsl:template name="c-motion-field">
        <xsl:variable name="type" select="type/value" />
        <xsl:variable name="prefix">
            <xsl:choose>
                <xsl:when test="$type = 'SourisBouton'">mouseButton</xsl:when>
                <xsl:when test="starts-with($type, 'MouseButton')"><xsl:value-of select="concat('m', substring($type, 2))" /></xsl:when>
                <xsl:when test="starts-with($type, 'IsMouseWheelScrolling')"><xsl:value-of select="concat('m', substring($type, 4))" /></xsl:when>
                <xsl:when test="$type = 'SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed'">spriteMultitouchJoystick</xsl:when>
            </xsl:choose>
        </xsl:variable>
        <xsl:value-of select="$prefix" />
    </xsl:template>
</xsl:stylesheet>
