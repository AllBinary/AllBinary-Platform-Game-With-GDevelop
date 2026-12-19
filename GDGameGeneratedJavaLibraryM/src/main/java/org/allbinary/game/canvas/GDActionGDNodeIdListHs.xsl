<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
  <xsl:output method="text"/>
  <xsl:param name="GD_CURRENT_INDEX" select="0"/>
  <xsl:variable name="scene" select="/game/layouts[position() = number($GD_CURRENT_INDEX) + 1]"/>
  <xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
  <xsl:template match="/game">
    <xsl:for-each select="$roots//events/actions">
      <xsl:value-of select="number(substring(generate-id(),2)) - 65536"/>
      <xsl:text> </xsl:text>
    </xsl:for-each>
  </xsl:template>
</xsl:stylesheet>
