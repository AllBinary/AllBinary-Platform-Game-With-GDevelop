<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <!-- Include once per root. Repeated descendant searches dominate large event trees.
         Use the same XSLTC numeric identifiers as the generated Java nodes. -->
    <xsl:key name="gdElementById" match="*" use="string(number(substring(generate-id(), 2) - 65536))"/>
    <xsl:template name="hasChildNode">
        <xsl:param name="childNodeId"/>
        <xsl:variable name="parent" select="generate-id()"/>
        <xsl:if test="key('gdElementById', string($childNodeId))/ancestor::*[generate-id() = $parent]">found</xsl:if>
    </xsl:template>
</xsl:stylesheet>
