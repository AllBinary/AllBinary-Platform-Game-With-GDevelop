<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:text>
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/animation/AnimationBehavior.dart';
import 'package:allbinary/org/allbinary/animation/special/SpecialAnimation.dart';

class GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources extends SpecialAnimation {
    static final GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources instance = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources();
</xsl:text>
<xsl:for-each select="objects"><xsl:text>    late String </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_IMAGE_ARRAY_NAME;
    late String </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_ANIMATION_NAME;
    late String </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_PROCEDURAL_ANIMATION_NAME;
    late String </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_RECTANGLE_NAME;
</xsl:text></xsl:for-each>
<xsl:text></xsl:text>
<xsl:if test="objects"><xsl:text>    // Java field initializers run after the base constructor
    void initFieldsGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources() {
</xsl:text>
<xsl:for-each select="objects"><xsl:text>    this.</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_image_array";
    this.</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_ANIMATION_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_animation";
    this.</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_procedural_animation";
    this.</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_rectangle";
</xsl:text></xsl:for-each>
<xsl:text>
    }
    

</xsl:text></xsl:if>
<xsl:text>    static GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources getInstance() {
        return GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources.instance;
    }
    

    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources() : super(AnimationBehavior.getInstance()) {
</xsl:text>
<xsl:if test="objects"><xsl:text>        this.initFieldsGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources();</xsl:text></xsl:if>
<xsl:text>
        
    }
}

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
