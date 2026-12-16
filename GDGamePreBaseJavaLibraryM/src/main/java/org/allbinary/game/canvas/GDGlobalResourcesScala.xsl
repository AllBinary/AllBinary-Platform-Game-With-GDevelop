<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.org.allbinary.animation.AnimationBehavior
import _root_.org.allbinary.animation.special.SpecialAnimation
import _root_.org.allbinary.AndroidUtil
import _root_.org.allbinary.J2MEUtil
import _root_.org.allbinary.game.layout.GDConfig

class GDGlobalSpecialAnimationResources private() extends SpecialAnimation(AnimationBehavior.getInstance()) {
    import _root_.org.allbinary.game.canvas.GDGlobalSpecialAnimationResources.{*}

</xsl:text>
<xsl:for-each select="objects"><xsl:text>    val </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_IMAGE_ARRAY_NAME : String = "</xsl:text><xsl:value-of select="name"/><xsl:text>_image_array"
    val </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_ANIMATION_NAME : String = "</xsl:text><xsl:value-of select="name"/><xsl:text>_animation"
    val </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_PROCEDURAL_ANIMATION_NAME : String = "</xsl:text><xsl:value-of select="name"/><xsl:text>_procedural_animation"
    val </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_RECTANGLE_NAME : String = "</xsl:text><xsl:value-of select="name"/><xsl:text>_rectangle"
</xsl:text></xsl:for-each>
<xsl:text>
}

object GDGlobalSpecialAnimationResources {
    export SpecialAnimation.{getInstance as _, *}
    private var instance : GDGlobalSpecialAnimationResources = new GDGlobalSpecialAnimationResources()

    def getInstance() : GDGlobalSpecialAnimationResources = {
        return GDGlobalSpecialAnimationResources.instance
    }

}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
