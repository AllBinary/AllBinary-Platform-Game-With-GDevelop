<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <!-- Keep each animation's frame indices, including frames with no custom mask. -->
    <xsl:template name="mixedAnimationMasks">
        <xsl:param name="name"/>
        <xsl:param name="nameInUpperCase"/>
        <xsl:param name="hasMoreThanOneImageOrRotationDisabled"/>
        final Rectangle[][] rectangleArrayOfArrays = new Rectangle[<xsl:value-of select="count(animations)"/>][];
                    <xsl:for-each select="animations">
                        <xsl:variable name="row" select="position()-1"/>
                        <xsl:variable name="rotating" select="not(contains($hasMoreThanOneImageOrRotationDisabled, 'found')) and count(directions/sprites)=1"/>
        rectangleArrayOfArrays[<xsl:value-of select="$row"/>] = new Rectangle[<xsl:choose><xsl:when test="$rotating">360</xsl:when><xsl:otherwise><xsl:value-of select="count(directions/sprites)"/></xsl:otherwise></xsl:choose>];
                        <xsl:for-each select="directions/sprites">
                            <xsl:variable name="vertices" select="customCollisionMask/array"/>
        rectangleArrayOfArrays[<xsl:value-of select="$row"/>][<xsl:value-of select="position()-1"/>] =
                            <xsl:choose>
                                <xsl:when test="hasCustomCollisionMask='true' and $vertices">
                                    <xsl:variable name="left"><xsl:for-each select="$vertices"><xsl:sort select="x" data-type="number"/><xsl:if test="position()=1"><xsl:value-of select="x"/></xsl:if></xsl:for-each></xsl:variable>
                                    <xsl:variable name="right"><xsl:for-each select="$vertices"><xsl:sort select="x" data-type="number" order="descending"/><xsl:if test="position()=1"><xsl:value-of select="x"/></xsl:if></xsl:for-each></xsl:variable>
                                    <xsl:variable name="top"><xsl:for-each select="$vertices"><xsl:sort select="y" data-type="number"/><xsl:if test="position()=1"><xsl:value-of select="y"/></xsl:if></xsl:for-each></xsl:variable>
                                    <xsl:variable name="bottom"><xsl:for-each select="$vertices"><xsl:sort select="y" data-type="number" order="descending"/><xsl:if test="position()=1"><xsl:value-of select="y"/></xsl:if></xsl:for-each></xsl:variable>
            new Rectangle(this.pointFactory.createXY((int)(<xsl:value-of select="$left"/> * this.scale), (int)(<xsl:value-of select="$top"/> * this.scale)),
                    (int)(<xsl:value-of select="number($right)-number($left)"/> * this.scale), (int)(<xsl:value-of select="number($bottom)-number($top)"/> * this.scale));
                                </xsl:when>
                                <xsl:otherwise><xsl:value-of select="$name"/>LayerInfo;</xsl:otherwise>
                            </xsl:choose>
                        </xsl:for-each>
                        <xsl:if test="$rotating">
        for (int index = 1; index &lt; 360; index++) {
            rectangleArrayOfArrays[<xsl:value-of select="$row"/>][index] = rectangleArrayOfArrays[<xsl:value-of select="$row"/>][0];
        }
                        </xsl:if>
                    </xsl:for-each>
        this.addRectangleArrayOfArrays(this.specialAnimationResources.<xsl:value-of select="$nameInUpperCase"/>_ANIMATION_NAME, rectangleArrayOfArrays);
    </xsl:template>
</xsl:stylesheet>
