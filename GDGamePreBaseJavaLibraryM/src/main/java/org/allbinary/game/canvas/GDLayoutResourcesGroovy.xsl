<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:template match="/game">
<xsl:variable name="scene" select="layouts[position() = $GD_CURRENT_INDEX + 1]"/>
<xsl:variable name="external" select="externalLayouts[associatedLayout = $scene/name][last()]"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:variable name="symbolBackground" select="(//objects)[8]/name"/>
<xsl:variable name="symbolBase" select="(//objects)[19]/name"/>
<xsl:variable name="symbolBomb" select="(//objects)[16]/name"/>
<xsl:variable name="symbolBullet" select="(//objects)[9]/name"/>
<xsl:variable name="symbolCount" select="(//objects)[17]/name"/>
<xsl:variable name="symbolFire" select="(//objects)[12]/name"/>
<xsl:variable name="symbolInstruction1" select="(//objects)[22]/name"/>
<xsl:variable name="symbolInstruction2" select="(//objects)[23]/name"/>
<xsl:variable name="symbolInvader1" select="(//objects)[1]/name"/>
<xsl:variable name="symbolInvader2" select="(//objects)[2]/name"/>
<xsl:variable name="symbolInvader3" select="(//objects)[3]/name"/>
<xsl:variable name="symbolLeft" select="(//objects)[10]/name"/>
<xsl:variable name="symbolPhase1" select="(//layouts)[1]/name"/>
<xsl:variable name="symbolRight" select="(//objects)[11]/name"/>
<xsl:variable name="symbolScoreNUM" select="(//objects)[14]/name"/>
<xsl:variable name="symbolScoreTEXT" select="(//objects)[13]/name"/>
<xsl:variable name="symbolShip" select="(//objects)[7]/name"/>
<xsl:variable name="symbolTitle" select="(//objects)[21]/name"/>
<xsl:choose>
<xsl:when test="$GD_CURRENT_INDEX = 0"><xsl:text>//instancesAsString=,:</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM,Below:</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>,
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;

//Layout name=</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>
@groovy.transform.CompileStatic
public class GD0SpecialAnimationResources extends SpecialAnimation {
    private static final GD0SpecialAnimationResources instance = new GD0SpecialAnimationResources();

    public static GD0SpecialAnimationResources getInstance() {
        return GD0SpecialAnimationResources.instance;
    }

    private GD0SpecialAnimationResources() {
        super(AnimationBehavior.getInstance());
    }

    //Animation Total: 1
    public final String INVADER1_IMAGE_ARRAY_NAME = '</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>_image_array';

    public final String INVADER1_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>_animation';

    public final String INVADER1_PROCEDURAL_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>_procedural_animation';

    public final String INVADER1_RECTANGLE_NAME = '</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>_rectangle';

    //Animation Total: 1
    public final String INVADER2_IMAGE_ARRAY_NAME = '</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>_image_array';

    public final String INVADER2_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>_animation';

    public final String INVADER2_PROCEDURAL_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>_procedural_animation';

    public final String INVADER2_RECTANGLE_NAME = '</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>_rectangle';

    //Animation Total: 1
    public final String INVADER3_IMAGE_ARRAY_NAME = '</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>_image_array';

    public final String INVADER3_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>_animation';

    public final String INVADER3_PROCEDURAL_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>_procedural_animation';

    public final String INVADER3_RECTANGLE_NAME = '</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>_rectangle';

    //Animation Total: 1
    public final String SHIP_IMAGE_ARRAY_NAME = '</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>_image_array';

    public final String SHIP_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>_animation';

    public final String SHIP_PROCEDURAL_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>_procedural_animation';

    public final String SHIP_RECTANGLE_NAME = '</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>_rectangle';

    //Animation Total: 1
    public final String BACKGROUND_IMAGE_ARRAY_NAME = '</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>_image_array';

    public final String BACKGROUND_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>_animation';

    public final String BACKGROUND_PROCEDURAL_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>_procedural_animation';

    public final String BACKGROUND_RECTANGLE_NAME = '</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>_rectangle';

    //Animation Total: 1
    public final String BULLET_IMAGE_ARRAY_NAME = '</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>_image_array';

    public final String BULLET_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>_animation';

    public final String BULLET_PROCEDURAL_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>_procedural_animation';

    public final String BULLET_RECTANGLE_NAME = '</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>_rectangle';

    //Animation Total: 1
    public final String LEFT_IMAGE_ARRAY_NAME = '</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>_image_array';

    public final String LEFT_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>_animation';

    public final String LEFT_PROCEDURAL_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>_procedural_animation';

    public final String LEFT_RECTANGLE_NAME = '</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>_rectangle';

    //Animation Total: 1
    public final String RIGHT_IMAGE_ARRAY_NAME = '</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>_image_array';

    public final String RIGHT_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>_animation';

    public final String RIGHT_PROCEDURAL_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>_procedural_animation';

    public final String RIGHT_RECTANGLE_NAME = '</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>_rectangle';

    //Animation Total: 1
    public final String FIRE_IMAGE_ARRAY_NAME = '</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>_image_array';

    public final String FIRE_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>_animation';

    public final String FIRE_PROCEDURAL_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>_procedural_animation';

    public final String FIRE_RECTANGLE_NAME = '</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>_rectangle';

    //Animation Total: 0
    public final String SCORETEXT_IMAGE_ARRAY_NAME = '</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>_image_array';

    public final String SCORETEXT_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>_animation';

    public final String SCORETEXT_PROCEDURAL_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>_procedural_animation';

    public final String SCORETEXT_RECTANGLE_NAME = '</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>_rectangle';

    //Animation Total: 0
    public final String SCORENUM_IMAGE_ARRAY_NAME = '</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>_image_array';

    public final String SCORENUM_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>_animation';

    public final String SCORENUM_PROCEDURAL_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>_procedural_animation';

    public final String SCORENUM_RECTANGLE_NAME = '</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>_rectangle';

    //Animation Total: 1
    public final String UFO_IMAGE_ARRAY_NAME = 'UFO_image_array';

    public final String UFO_ANIMATION_NAME = 'UFO_animation';

    public final String UFO_PROCEDURAL_ANIMATION_NAME = 'UFO_procedural_animation';

    public final String UFO_RECTANGLE_NAME = 'UFO_rectangle';

    //Animation Total: 1
    public final String BOMB_IMAGE_ARRAY_NAME = '</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>_image_array';

    public final String BOMB_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>_animation';

    public final String BOMB_PROCEDURAL_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>_procedural_animation';

    public final String BOMB_RECTANGLE_NAME = '</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>_rectangle';

    //Animation Total: 0
    public final String COUNT_IMAGE_ARRAY_NAME = '</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>_image_array';

    public final String COUNT_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>_animation';

    public final String COUNT_PROCEDURAL_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>_procedural_animation';

    public final String COUNT_RECTANGLE_NAME = '</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>_rectangle';

    //Animation Total: 0
    public final String BOMBTEXTNUM_IMAGE_ARRAY_NAME = '</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM_image_array';

    public final String BOMBTEXTNUM_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM_animation';

    public final String BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM_procedural_animation';

    public final String BOMBTEXTNUM_RECTANGLE_NAME = '</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM_rectangle';

    //Animation Total: 1
    public final String BASE_IMAGE_ARRAY_NAME = '</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>_image_array';

    public final String BASE_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>_animation';

    public final String BASE_PROCEDURAL_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>_procedural_animation';

    public final String BASE_RECTANGLE_NAME = '</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>_rectangle';

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 1"><xsl:text>//instancesAsString=,:</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>,:</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b,
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;

//Layout name=</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>
@groovy.transform.CompileStatic
public class GD1SpecialAnimationResources extends SpecialAnimation {
    private static final GD1SpecialAnimationResources instance = new GD1SpecialAnimationResources();

    public static GD1SpecialAnimationResources getInstance() {
        return GD1SpecialAnimationResources.instance;
    }

    private GD1SpecialAnimationResources() {
        super(AnimationBehavior.getInstance());
    }

    //Animation Total: 1
    public final String BACKGROUND_IMAGE_ARRAY_NAME = '</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>_image_array';

    public final String BACKGROUND_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>_animation';

    public final String BACKGROUND_PROCEDURAL_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>_procedural_animation';

    public final String BACKGROUND_RECTANGLE_NAME = '</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>_rectangle';

    //Animation Total: 0
    public final String TITLE_IMAGE_ARRAY_NAME = '</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>_image_array';

    public final String TITLE_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>_animation';

    public final String TITLE_PROCEDURAL_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>_procedural_animation';

    public final String TITLE_RECTANGLE_NAME = '</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>_rectangle';

    //Animation Total: 0
    public final String INSTRUCTION1_IMAGE_ARRAY_NAME = '</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>_image_array';

    public final String INSTRUCTION1_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>_animation';

    public final String INSTRUCTION1_PROCEDURAL_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>_procedural_animation';

    public final String INSTRUCTION1_RECTANGLE_NAME = '</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>_rectangle';

    //Animation Total: 0
    public final String INSTRUCTION2_IMAGE_ARRAY_NAME = '</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>_image_array';

    public final String INSTRUCTION2_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>_animation';

    public final String INSTRUCTION2_PROCEDURAL_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>_procedural_animation';

    public final String INSTRUCTION2_RECTANGLE_NAME = '</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>_rectangle';

    //Animation Total: 0
    public final String INSTRUCTION1B_IMAGE_ARRAY_NAME = '</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b_image_array';

    public final String INSTRUCTION1B_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b_animation';

    public final String INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME = '</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b_procedural_animation';

    public final String INSTRUCTION1B_RECTANGLE_NAME = '</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b_rectangle';

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDLayoutResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
