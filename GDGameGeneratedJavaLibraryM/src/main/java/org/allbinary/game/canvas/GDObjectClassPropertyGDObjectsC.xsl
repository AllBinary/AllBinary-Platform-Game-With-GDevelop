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
        <xsl:variable name="member"><xsl:choose><xsl:when test="$scene">globals</xsl:when><xsl:otherwise>gameGlobals</xsl:otherwise></xsl:choose></xsl:variable>
        <xsl:text>#pragma once
#include "allbinary_java.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/game/layout/GDObjectFactory.h"
typedef struct LogUtil LogUtil;
typedef struct CommonStrings CommonStrings;
typedef struct StringUtil StringUtil;
typedef struct BasicColorUtil BasicColorUtil;
typedef struct PointFactory PointFactory;
typedef struct GDBehaviorUtil GDBehaviorUtil;
typedef struct GDUtil GDUtil;
typedef struct GDGameGlobals GDGameGlobals;
typedef struct GDExtensionGDNodes GDExtensionGDNodes;
typedef struct BasicArrayList BasicArrayList;
typedef struct </xsl:text><xsl:value-of select="$state" /><xsl:text> </xsl:text><xsl:value-of select="$state" /><xsl:text>;

typedef struct </xsl:text><xsl:value-of select="$class" /><xsl:text> </xsl:text><xsl:value-of select="$class" /><xsl:text>;
struct </xsl:text><xsl:value-of select="$class" /><xsl:text> {
    LogUtil* logUtil;
</xsl:text>
        <xsl:if test="$scene">
        <xsl:text>    CommonStrings* commonStrings;
</xsl:text>
        </xsl:if>
        <xsl:text>    StringUtil* stringUtil;
</xsl:text>
        <xsl:if test="$scene">
        <xsl:text>    PointFactory* pointFactory;
    BasicColorUtil* basicColorUtil;
</xsl:text>
        </xsl:if>
        <xsl:text>    GDBehaviorUtil* gdBehaviorUtil;
    GDUtil* gdUtil;
    GDGameGlobals* gameGlobals;
    GDExtensionGDNodes* gdExtensionGDNodes;
</xsl:text>
        <xsl:if test="$scene">
        <xsl:text>    </xsl:text><xsl:value-of select="$state" /><xsl:text>* globals;
</xsl:text>
        </xsl:if>
        <xsl:for-each select="objects">
        <xsl:text>    GDObjectFactory* </xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactory;
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objectsGroups">
        <xsl:text>    BasicArrayList* </xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactoryList;
</xsl:text>
        </xsl:for-each>
        <xsl:text>};
</xsl:text>
        <xsl:call-template name="c-prototypes"><xsl:with-param name="class" select="$class" /></xsl:call-template>
        <xsl:for-each select="objectsGroups">
        <xsl:text>int32_t </xsl:text><xsl:value-of select="$class" /><xsl:text>_get</xsl:text><xsl:value-of select="name" /><xsl:text>Index(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this, const char* name);
const char* </xsl:text><xsl:value-of select="$class" /><xsl:text>_get</xsl:text><xsl:value-of select="name" /><xsl:text>Name(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this, const char* name);
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objectsGroups | objects">
            <xsl:variable name="object" select="concat($class, '_', name)" />
        <xsl:text>typedef struct </xsl:text><xsl:value-of select="$object" /><xsl:text> {
    GDObject base;
</xsl:text>
            <xsl:if test="type = 'Sprite'">
        <xsl:text>    const char** ANIMATION_NAMES;
</xsl:text>
            </xsl:if>
            <xsl:call-template name="c-variables"><xsl:with-param name="declare" select="true()" /></xsl:call-template>
        <xsl:text>} </xsl:text><xsl:value-of select="$object" /><xsl:text>;
</xsl:text>
        </xsl:for-each>
        <xsl:text>//@@ABSOURCE@@
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$class" /><xsl:text>.h"
#include "org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$state" /><xsl:text>.h"
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#include "org/allbinary/game/canvas/GDExtensionGDNodes.h"
#include "org/allbinary/game/layer/behavior/GDBehaviorUtil.h"
#include "org/allbinary/game/layout/GDUtil.h"
#include "org/allbinary/game/layout/GDInitialVariables.h"
#include "org/allbinary/graphics/color/BasicColorUtil.h"
#include "org/allbinary/graphics/PointFactory.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/logic/string/StringUtil.h"
#include "org/allbinary/string/CommonStrings.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"

</xsl:text>
        <xsl:for-each select="objectsGroups">
            <xsl:variable name="group" select="name" />
        <xsl:text>int32_t </xsl:text><xsl:value-of select="$class" /><xsl:text>_get</xsl:text><xsl:value-of select="$group" /><xsl:text>Index(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this, const char* name) {
</xsl:text>
            <xsl:for-each select="objects">
        <xsl:text>    if (name == this-></xsl:text><xsl:value-of select="$member" /><xsl:text>-></xsl:text><xsl:value-of select="translate(name, $c-lower, $c-upper)" /><xsl:text>_OBJECT_NAME) return </xsl:text><xsl:value-of select="position()-1" /><xsl:text>;
</xsl:text>
            </xsl:for-each>
        <xsl:text>    java_throw(java_exception_new("RuntimeException", java_concat("Missing index for Name: ", name)));
    return -1;
}

const char* </xsl:text><xsl:value-of select="$class" /><xsl:text>_get</xsl:text><xsl:value-of select="$group" /><xsl:text>Name(</xsl:text><xsl:value-of select="$class" /><xsl:text>* this, const char* name) {
</xsl:text>
            <xsl:for-each select="objects">
                <xsl:variable name="field" select="concat('this->', $member, '->', translate(name, $c-lower, $c-upper), '_OBJECT_NAME')" />
        <xsl:text>    if (name == </xsl:text><xsl:value-of select="$field" /><xsl:text> || strcmp(name, </xsl:text><xsl:value-of select="$field" /><xsl:text>) == 0) return </xsl:text><xsl:value-of select="$field" /><xsl:text>;
</xsl:text>
            </xsl:for-each>
        <xsl:text>    java_throw(java_exception_new("RuntimeException", java_concat("Missing Name: ", name)));
    return nullptr;
}
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
            <xsl:variable name="object" select="concat($class, '_', name)" />
            <xsl:variable name="animations" select="animations[string(name)]" />
        <xsl:text>static void </xsl:text><xsl:value-of select="$object" /><xsl:text>_reset(</xsl:text><xsl:value-of select="$object" /><xsl:text>* this) {
    JAVA_CALL(this->base.initialVariables, reset);
</xsl:text>
            <xsl:call-template name="c-variables" />
        <xsl:text>}

static GDObject* </xsl:text><xsl:value-of select="$object" /><xsl:text>_get(GDObjectFactory* factory, int32_t width, int32_t height, const char* name) {
    </xsl:text><xsl:value-of select="$object" /><xsl:text>* this = java_object_alloc(sizeof(</xsl:text><xsl:value-of select="$object" /><xsl:text>), "</xsl:text><xsl:value-of select="$object" /><xsl:text>");
    </xsl:text><xsl:value-of select="$state" /><xsl:text>* globals = </xsl:text><xsl:value-of select="$state" /><xsl:text>_getInstance();
</xsl:text>
            <xsl:choose>
                <xsl:when test="type = 'Sprite'">
        <xsl:text>    GDObject_init(&amp;this->base, width, height, name, globals->SPRITE);
    this->ANIMATION_NAMES = java_array_new(sizeof(const char*), </xsl:text><xsl:value-of select="count($animations)" /><xsl:text>);
</xsl:text>
                    <xsl:for-each select="$animations">
        <xsl:text>    this->ANIMATION_NAMES[</xsl:text><xsl:value-of select="position()-1" /><xsl:text>] = globals-></xsl:text><xsl:value-of select="translate(name, concat($c-lower, ' '), concat($c-upper, '_'))" /><xsl:text>;
</xsl:text>
                    </xsl:for-each>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>    GDObject_init(&amp;this->base, width, height, name, StringUtil_getInstance()->EMPTY_STRING);
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
            <xsl:call-template name="c-variables" />
        <xsl:text>    return &amp;this->base;
}
</xsl:text>
            <xsl:if test="type = 'Sprite'">
        <xsl:text>static const char* </xsl:text><xsl:value-of select="$object" /><xsl:text>_getAnimationFromIndex(</xsl:text><xsl:value-of select="$object" /><xsl:text>* this, int32_t index) {
    if (index &lt; 0 || index >= java_array_length(this->ANIMATION_NAMES)) {
        return StringUtil_getInstance()->EMPTY_STRING;
    }
    return this->ANIMATION_NAMES[index];
}

static const char* </xsl:text><xsl:value-of select="$object" /><xsl:text>_getAnimation(</xsl:text><xsl:value-of select="$object" /><xsl:text>* this, const char* name) {
    for (int i = 0; i &lt; java_array_length(this->ANIMATION_NAMES); ++i) {
        const char* candidate = this->ANIMATION_NAMES[i];
        if (candidate == name || strcmp(name, candidate) == 0) return candidate;
    }
    java_throw(java_exception_new("RuntimeException", name));
    return nullptr;
}

static bool </xsl:text><xsl:value-of select="$object" /><xsl:text>_setAnimation(</xsl:text><xsl:value-of select="$object" /><xsl:text>* this, const char* name) {
    int count = java_array_length(this->ANIMATION_NAMES);
    for (int i = 0; i &lt; count; ++i) {
        if (this->ANIMATION_NAMES[i] == name) {
            bool changed = this->base.animation != i;
            this->base.animation = i;
            return changed || count == 1;
        }
    }
    return false;
}
</xsl:text>
            </xsl:if>
        </xsl:for-each>
        <xsl:if test="objects">
        <xsl:text>static GDObjectFactory* makeFactory(const char* type, void* get) {
    java_register_class(type, "GDObjectFactory");
    java_register_method(type, "get", get);
    java_register_method(type, "get(int|int|String|)", get);
    java_register_method(type, "get@4", get);
    GDObjectFactory* factory = java_object_alloc(sizeof(GDObjectFactory), type);
    GDObjectFactory_init(factory);
    return factory;
}
</xsl:text>
        </xsl:if>
        <xsl:call-template name="c-construct">
            <xsl:with-param name="class" select="$class" />
        </xsl:call-template>
        <xsl:text>    this->logUtil = LogUtil_getInstance();
    this->stringUtil = StringUtil_getInstance();
    this->gdBehaviorUtil = GDBehaviorUtil_getInstance();
    this->gdUtil = GDUtil_getInstance();
    this->gameGlobals = GDGameGlobals_getInstance();
    this->gdExtensionGDNodes = GDExtensionGDNodes_getInstance();
</xsl:text>
        <xsl:if test="$scene">
        <xsl:text>    this->globals = </xsl:text><xsl:value-of select="$state" /><xsl:text>_getInstance();
    this->commonStrings = CommonStrings_getInstance();
    this->pointFactory = PointFactory_getInstance();
    this->basicColorUtil = BasicColorUtil_getInstance();
</xsl:text>
        </xsl:if>
        <xsl:for-each select="objectsGroups">
        <xsl:text>    java_register_class("</xsl:text><xsl:value-of select="$class" /><xsl:text>_</xsl:text><xsl:value-of select="name" /><xsl:text>", "GDObject");
    this-></xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactoryList = (BasicArrayList*) BasicArrayListD_new();
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
            <xsl:variable name="object" select="concat($class, '_', name)" />
            <xsl:variable name="group" select="../objectsGroups[objects/name = current()/name][1]/name" />
            <xsl:variable name="base"><xsl:choose><xsl:when test="$group"><xsl:value-of select="concat($class, '_', $group)" /></xsl:when><xsl:otherwise>GDObject</xsl:otherwise></xsl:choose></xsl:variable>
        <xsl:text>    java_register_class("</xsl:text><xsl:value-of select="$object" /><xsl:text>", "</xsl:text><xsl:value-of select="$base" /><xsl:text>");
    java_register_method("</xsl:text><xsl:value-of select="$object" /><xsl:text>", "reset", (void*) </xsl:text><xsl:value-of select="$object" /><xsl:text>_reset);
    java_register_method("</xsl:text><xsl:value-of select="$object" /><xsl:text>", "reset()", (void*) </xsl:text><xsl:value-of select="$object" /><xsl:text>_reset);
    java_register_method("</xsl:text><xsl:value-of select="$object" /><xsl:text>", "reset@1", (void*) </xsl:text><xsl:value-of select="$object" /><xsl:text>_reset);
</xsl:text>
            <xsl:if test="type = 'Sprite'">
        <xsl:text>    java_register_method("</xsl:text><xsl:value-of select="$object" /><xsl:text>", "getAnimationFromIndex", (void*) </xsl:text><xsl:value-of select="$object" /><xsl:text>_getAnimationFromIndex);
    java_register_method("</xsl:text><xsl:value-of select="$object" /><xsl:text>", "getAnimationFromIndex(int|)", (void*) </xsl:text><xsl:value-of select="$object" /><xsl:text>_getAnimationFromIndex);
    java_register_method("</xsl:text><xsl:value-of select="$object" /><xsl:text>", "getAnimation", (void*) </xsl:text><xsl:value-of select="$object" /><xsl:text>_getAnimation);
    java_register_method("</xsl:text><xsl:value-of select="$object" /><xsl:text>", "getAnimation(String|)", (void*) </xsl:text><xsl:value-of select="$object" /><xsl:text>_getAnimation);
    java_register_method("</xsl:text><xsl:value-of select="$object" /><xsl:text>", "setAnimation", (void*) </xsl:text><xsl:value-of select="$object" /><xsl:text>_setAnimation);
    java_register_method("</xsl:text><xsl:value-of select="$object" /><xsl:text>", "setAnimation(String|)", (void*) </xsl:text><xsl:value-of select="$object" /><xsl:text>_setAnimation);
</xsl:text>
            </xsl:if>
        <xsl:text>    this-></xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactory = makeFactory("</xsl:text><xsl:value-of select="$object" /><xsl:text>_Factory", (void*) </xsl:text><xsl:value-of select="$object" /><xsl:text>_get);
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objectsGroups/objects">
        <xsl:text>    BasicArrayList_add(this-></xsl:text><xsl:value-of select="../name" /><xsl:text>GDObjectFactoryList, this-></xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactory);
</xsl:text>
        </xsl:for-each>
        <xsl:text>}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
