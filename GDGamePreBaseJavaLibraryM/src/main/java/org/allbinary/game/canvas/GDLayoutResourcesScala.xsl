<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:text>/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.org.allbinary.animation.AnimationBehavior
import _root_.org.allbinary.animation.special.SpecialAnimation

class GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources private() extends SpecialAnimation(AnimationBehavior.getInstance()) {
    import _root_.org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources.{*}

</xsl:text>
<xsl:for-each select="objects"><xsl:text>    val </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_IMAGE_ARRAY_NAME : String = "</xsl:text><xsl:value-of select="name"/><xsl:text>_image_array"
    val </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_ANIMATION_NAME : String = "</xsl:text><xsl:value-of select="name"/><xsl:text>_animation"
    val </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_PROCEDURAL_ANIMATION_NAME : String = "</xsl:text><xsl:value-of select="name"/><xsl:text>_procedural_animation"
    val </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_RECTANGLE_NAME : String = "</xsl:text><xsl:value-of select="name"/><xsl:text>_rectangle"
</xsl:text></xsl:for-each>
<xsl:text>
}

object GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources {
    export SpecialAnimation.{getInstance as _, *}
    private val instance : GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources = new GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources()

    def getInstance() : GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources = {
        return GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources.instance
    }

}


</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
