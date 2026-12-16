<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDNodeCommonC.xsl" />
    <xsl:template match="/game">
        <xsl:if test="eventsFunctionsExtensions[eventsFunctions or eventsBasedObjects/eventsFunctions]">
            <xsl:message terminate="yes">C23 custom extension functions are not yet supported.</xsl:message>
        </xsl:if>
        <xsl:call-template name="c-singleton">
            <xsl:with-param name="class" select="'GDExtensionGDNodes'" />
            <xsl:with-param name="prototypes">
int32_t GDExtensionGDNodes_mod(GDExtensionGDNodes*, int32_t, int32_t);
int32_t GDExtensionGDNodes_round2_1(GDExtensionGDNodes*, int32_t);
int64_t GDExtensionGDNodes_round2_2(GDExtensionGDNodes*, int64_t);
float GDExtensionGDNodes_round2_3(GDExtensionGDNodes*, float);
int32_t GDExtensionGDNodes_GetArgumentAsNumber(GDExtensionGDNodes*, int32_t);
#define GDExtensionGDNodes_round(obj, value) _Generic((value), int64_t: GDExtensionGDNodes_round2_2, float: GDExtensionGDNodes_round2_3, default: GDExtensionGDNodes_round2_1)(obj, value)
</xsl:with-param>
            <xsl:with-param name="includes">#include &lt;math.h&gt;
</xsl:with-param>
        </xsl:call-template>
<xsl:text>
int32_t GDExtensionGDNodes_mod(GDExtensionGDNodes* self, int32_t value, int32_t mod) { return value % mod; }
int32_t GDExtensionGDNodes_round2_1(GDExtensionGDNodes* self, int32_t value) { return value; }
int64_t GDExtensionGDNodes_round2_2(GDExtensionGDNodes* self, int64_t value) { return value; }
float GDExtensionGDNodes_round2_3(GDExtensionGDNodes* self, float value) { return floorf(value + 0.5f); }
int32_t GDExtensionGDNodes_GetArgumentAsNumber(GDExtensionGDNodes* self, int32_t value) { return value; }
</xsl:text>
    </xsl:template>
</xsl:stylesheet>