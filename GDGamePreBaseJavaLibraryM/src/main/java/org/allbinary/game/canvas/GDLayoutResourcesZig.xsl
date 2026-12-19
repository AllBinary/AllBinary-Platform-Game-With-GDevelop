<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position()=$index+1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:variable name="count" select="count(//objectsGroups | //objects)"/>
<xsl:variable name="upper" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ'"/>
<xsl:variable name="lower" select="'abcdefghijklmnopqrstuvwxyz'"/>
<xsl:template match="/game">
<xsl:choose>
<xsl:when test="$index=0">
<xsl:text>//instancesAsString=,:</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>,:</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>,:</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>,:</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>,:</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>,Below:</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;

//Layout name=</xsl:text><xsl:value-of select="$scene/name"/><xsl:text>
pub const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources";
    base: SpecialAnimation = undefined,
    </xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[6]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[6]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[6]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[6]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[7]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[7]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[7]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[7]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[8]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[8]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[8]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[8]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[9]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[9]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[9]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[9]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[10]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[10]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[10]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[10]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[11]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[11]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[11]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[11]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>_IMAGE_ARRAY_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>_PROCEDURAL_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>_RECTANGLE_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[13]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[13]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[13]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[13]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[14]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[14]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[14]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[14]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[15]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[15]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[15]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[15]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[16]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[16]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[16]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[16]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME: ?*String = null,
    var instance: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.create();
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &amp;jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &amp;jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        Inheritance.clinit(SpecialAnimation);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>_image_array");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>_procedural_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>_rectangle");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>_image_array");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>_procedural_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>_rectangle");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>_image_array");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>_procedural_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>_rectangle");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>_image_array");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>_procedural_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>_rectangle");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>_image_array");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>_procedural_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>_rectangle");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[6]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>_image_array");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[6]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[6]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>_procedural_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[6]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[6]/name"/><xsl:text>_rectangle");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[7]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>_image_array");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[7]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[7]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>_procedural_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[7]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[7]/name"/><xsl:text>_rectangle");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[8]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>_image_array");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[8]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[8]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>_procedural_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[8]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[8]/name"/><xsl:text>_rectangle");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[9]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>_image_array");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[9]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[9]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>_procedural_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[9]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[9]/name"/><xsl:text>_rectangle");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[10]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>_image_array");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[10]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[10]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>_procedural_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[10]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[10]/name"/><xsl:text>_rectangle");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[11]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>_image_array");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[11]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[11]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>_procedural_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[11]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[11]/name"/><xsl:text>_rectangle");
        this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>_IMAGE_ARRAY_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>_image_array");
        this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>_animation");
        this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>_PROCEDURAL_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>_procedural_animation");
        this.</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>_RECTANGLE_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[12]/name"/><xsl:text>_rectangle");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[13]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>_image_array");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[13]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[13]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>_procedural_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[13]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[13]/name"/><xsl:text>_rectangle");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[14]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>_image_array");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[14]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[14]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>_procedural_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[14]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[14]/name"/><xsl:text>_rectangle");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[15]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>_image_array");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[15]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[15]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>_procedural_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[15]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[15]/name"/><xsl:text>_rectangle");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[16]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>_image_array");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[16]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[16]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>_procedural_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[16]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[16]/name"/><xsl:text>_rectangle");
    }
    

    pub fn getInstance() ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources {
        Self.jclinit();
        return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources, Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.instance));
    }
    

    pub fn create() *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create1", .{ AnimationBehavior.getInstance() });
        this.initFields();
        Inheritance.bindOverrides(this);
    }
};</xsl:text></xsl:when>
<xsl:when test="$index=1">
<xsl:text>//instancesAsString=,:</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>,:</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>,:</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>,:</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>,:</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AnimationBehavior = @import("org/allbinary/animation/AnimationBehavior.zig").AnimationBehavior;
const SpecialAnimation = @import("org/allbinary/animation/special/SpecialAnimation.zig").SpecialAnimation;

//Layout name=</xsl:text><xsl:value-of select="$scene/name"/><xsl:text>
pub const GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources";
    base: SpecialAnimation = undefined,
    </xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME: ?*String = null,
    </xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME: ?*String = null,
    var instance: ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.create();
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &amp;jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &amp;jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        Inheritance.clinit(SpecialAnimation);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>_image_array");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>_procedural_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[1]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[1]/name"/><xsl:text>_rectangle");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>_image_array");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>_procedural_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[2]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[2]/name"/><xsl:text>_rectangle");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>_image_array");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>_procedural_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[3]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[3]/name"/><xsl:text>_rectangle");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>_image_array");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>_procedural_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[4]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[4]/name"/><xsl:text>_rectangle");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_IMAGE_ARRAY_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>_image_array");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_PROCEDURAL_ANIMATION_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>_procedural_animation");
        this.</xsl:text><xsl:value-of select="translate($scene/objects[5]/name,$lower,$upper)"/><xsl:text>_RECTANGLE_NAME = String.literal("</xsl:text><xsl:value-of select="$scene/objects[5]/name"/><xsl:text>_rectangle");
    }
    

    pub fn getInstance() ?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources {
        Self.jclinit();
        return Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources, Inheritance.upcast(?*GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.instance));
    }
    

    pub fn create() *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &amp;this;
        Inheritance.construct(&amp;this.base, "create1", .{ AnimationBehavior.getInstance() });
        this.initFields();
        Inheritance.bindOverrides(this);
    }
};</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unknown scene structure</xsl:message></xsl:otherwise></xsl:choose>
</xsl:template>
</xsl:stylesheet>
