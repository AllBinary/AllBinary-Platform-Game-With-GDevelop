<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *instancesAsString=,:</xsl:text><xsl:value-of select="$name0"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name1"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name2"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name3"/><xsl:text>,:</xsl:text><xsl:value-of select="$name4"/><xsl:text>,:</xsl:text><xsl:value-of select="$name5"/><xsl:text>,:</xsl:text><xsl:value-of select="$name6"/><xsl:text>,:</xsl:text><xsl:value-of select="$name7"/><xsl:text>,Below:</xsl:text><xsl:value-of select="$name8"/><xsl:text>,
 *)

[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources =
    inherit SpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable INVADER1_IMAGE_ARRAY_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable INVADER1_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable INVADER1_PROCEDURAL_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable INVADER1_RECTANGLE_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable INVADER2_IMAGE_ARRAY_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable INVADER2_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable INVADER2_PROCEDURAL_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable INVADER2_RECTANGLE_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable INVADER3_IMAGE_ARRAY_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable INVADER3_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable INVADER3_PROCEDURAL_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable INVADER3_RECTANGLE_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable SHIP_IMAGE_ARRAY_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable SHIP_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable SHIP_PROCEDURAL_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable SHIP_RECTANGLE_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable BACKGROUND_IMAGE_ARRAY_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable BACKGROUND_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable BACKGROUND_PROCEDURAL_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable BACKGROUND_RECTANGLE_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable BULLET_IMAGE_ARRAY_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable BULLET_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable BULLET_PROCEDURAL_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable BULLET_RECTANGLE_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable LEFT_IMAGE_ARRAY_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable LEFT_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable LEFT_PROCEDURAL_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable LEFT_RECTANGLE_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable RIGHT_IMAGE_ARRAY_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable RIGHT_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable RIGHT_PROCEDURAL_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable RIGHT_RECTANGLE_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable FIRE_IMAGE_ARRAY_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable FIRE_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable FIRE_PROCEDURAL_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable FIRE_RECTANGLE_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable SCORETEXT_IMAGE_ARRAY_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable SCORETEXT_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable SCORETEXT_PROCEDURAL_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable SCORETEXT_RECTANGLE_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable SCORENUM_IMAGE_ARRAY_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable SCORENUM_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable SCORENUM_PROCEDURAL_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable SCORENUM_RECTANGLE_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name9"/><xsl:text>_IMAGE_ARRAY_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name9"/><xsl:text>_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name9"/><xsl:text>_PROCEDURAL_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name9"/><xsl:text>_RECTANGLE_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable BOMB_IMAGE_ARRAY_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable BOMB_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable BOMB_PROCEDURAL_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable BOMB_RECTANGLE_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable COUNT_IMAGE_ARRAY_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable COUNT_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable COUNT_PROCEDURAL_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable COUNT_RECTANGLE_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable BOMBTEXTNUM_IMAGE_ARRAY_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable BOMBTEXTNUM_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable BOMBTEXTNUM_RECTANGLE_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable BASE_IMAGE_ARRAY_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable BASE_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable BASE_PROCEDURAL_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable BASE_RECTANGLE_NAME : string
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
    static member instance with get() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.jcell_instance) and set (jvalue: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources) = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.jclinitDone then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.jclinitDone &lt;- true
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.jclinitBody()
    static member private jclinitBody() : unit =
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.jcell_instance &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources())
        ()
    member this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources() : unit =
        this.INVADER1_IMAGE_ARRAY_NAME &lt;- "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_image_array"
        this.INVADER1_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_animation"
        this.INVADER1_PROCEDURAL_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_procedural_animation"
        this.INVADER1_RECTANGLE_NAME &lt;- "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_rectangle"
        this.INVADER2_IMAGE_ARRAY_NAME &lt;- "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_image_array"
        this.INVADER2_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_animation"
        this.INVADER2_PROCEDURAL_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_procedural_animation"
        this.INVADER2_RECTANGLE_NAME &lt;- "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_rectangle"
        this.INVADER3_IMAGE_ARRAY_NAME &lt;- "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_image_array"
        this.INVADER3_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_animation"
        this.INVADER3_PROCEDURAL_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_procedural_animation"
        this.INVADER3_RECTANGLE_NAME &lt;- "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_rectangle"
        this.SHIP_IMAGE_ARRAY_NAME &lt;- "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_image_array"
        this.SHIP_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_animation"
        this.SHIP_PROCEDURAL_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_procedural_animation"
        this.SHIP_RECTANGLE_NAME &lt;- "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_rectangle"
        this.BACKGROUND_IMAGE_ARRAY_NAME &lt;- "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_image_array"
        this.BACKGROUND_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_animation"
        this.BACKGROUND_PROCEDURAL_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_procedural_animation"
        this.BACKGROUND_RECTANGLE_NAME &lt;- "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_rectangle"
        this.BULLET_IMAGE_ARRAY_NAME &lt;- "</xsl:text><xsl:value-of select="$name13"/><xsl:text>_image_array"
        this.BULLET_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name13"/><xsl:text>_animation"
        this.BULLET_PROCEDURAL_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name13"/><xsl:text>_procedural_animation"
        this.BULLET_RECTANGLE_NAME &lt;- "</xsl:text><xsl:value-of select="$name13"/><xsl:text>_rectangle"
        this.LEFT_IMAGE_ARRAY_NAME &lt;- "</xsl:text><xsl:value-of select="$name1"/><xsl:text>_image_array"
        this.LEFT_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name1"/><xsl:text>_animation"
        this.LEFT_PROCEDURAL_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name1"/><xsl:text>_procedural_animation"
        this.LEFT_RECTANGLE_NAME &lt;- "</xsl:text><xsl:value-of select="$name1"/><xsl:text>_rectangle"
        this.RIGHT_IMAGE_ARRAY_NAME &lt;- "</xsl:text><xsl:value-of select="$name2"/><xsl:text>_image_array"
        this.RIGHT_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name2"/><xsl:text>_animation"
        this.RIGHT_PROCEDURAL_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name2"/><xsl:text>_procedural_animation"
        this.RIGHT_RECTANGLE_NAME &lt;- "</xsl:text><xsl:value-of select="$name2"/><xsl:text>_rectangle"
        this.FIRE_IMAGE_ARRAY_NAME &lt;- "</xsl:text><xsl:value-of select="$name3"/><xsl:text>_image_array"
        this.FIRE_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name3"/><xsl:text>_animation"
        this.FIRE_PROCEDURAL_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name3"/><xsl:text>_procedural_animation"
        this.FIRE_RECTANGLE_NAME &lt;- "</xsl:text><xsl:value-of select="$name3"/><xsl:text>_rectangle"
        this.SCORETEXT_IMAGE_ARRAY_NAME &lt;- "</xsl:text><xsl:value-of select="$name6"/><xsl:text>_image_array"
        this.SCORETEXT_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name6"/><xsl:text>_animation"
        this.SCORETEXT_PROCEDURAL_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name6"/><xsl:text>_procedural_animation"
        this.SCORETEXT_RECTANGLE_NAME &lt;- "</xsl:text><xsl:value-of select="$name6"/><xsl:text>_rectangle"
        this.SCORENUM_IMAGE_ARRAY_NAME &lt;- "</xsl:text><xsl:value-of select="$name5"/><xsl:text>_image_array"
        this.SCORENUM_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name5"/><xsl:text>_animation"
        this.SCORENUM_PROCEDURAL_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name5"/><xsl:text>_procedural_animation"
        this.SCORENUM_RECTANGLE_NAME &lt;- "</xsl:text><xsl:value-of select="$name5"/><xsl:text>_rectangle"
        this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>_IMAGE_ARRAY_NAME &lt;- "</xsl:text><xsl:value-of select="$name9"/><xsl:text>_image_array"
        this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name9"/><xsl:text>_animation"
        this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>_PROCEDURAL_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name9"/><xsl:text>_procedural_animation"
        this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>_RECTANGLE_NAME &lt;- "</xsl:text><xsl:value-of select="$name9"/><xsl:text>_rectangle"
        this.BOMB_IMAGE_ARRAY_NAME &lt;- "</xsl:text><xsl:value-of select="$name14"/><xsl:text>_image_array"
        this.BOMB_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name14"/><xsl:text>_animation"
        this.BOMB_PROCEDURAL_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name14"/><xsl:text>_procedural_animation"
        this.BOMB_RECTANGLE_NAME &lt;- "</xsl:text><xsl:value-of select="$name14"/><xsl:text>_rectangle"
        this.COUNT_IMAGE_ARRAY_NAME &lt;- "</xsl:text><xsl:value-of select="$name4"/><xsl:text>_image_array"
        this.COUNT_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name4"/><xsl:text>_animation"
        this.COUNT_PROCEDURAL_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name4"/><xsl:text>_procedural_animation"
        this.COUNT_RECTANGLE_NAME &lt;- "</xsl:text><xsl:value-of select="$name4"/><xsl:text>_rectangle"
        this.BOMBTEXTNUM_IMAGE_ARRAY_NAME &lt;- "</xsl:text><xsl:value-of select="$name7"/><xsl:text>_image_array"
        this.BOMBTEXTNUM_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name7"/><xsl:text>_animation"
        this.BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name7"/><xsl:text>_procedural_animation"
        this.BOMBTEXTNUM_RECTANGLE_NAME &lt;- "</xsl:text><xsl:value-of select="$name7"/><xsl:text>_rectangle"
        this.BASE_IMAGE_ARRAY_NAME &lt;- "</xsl:text><xsl:value-of select="$name15"/><xsl:text>_image_array"
        this.BASE_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name15"/><xsl:text>_animation"
        this.BASE_PROCEDURAL_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name15"/><xsl:text>_procedural_animation"
        this.BASE_RECTANGLE_NAME &lt;- "</xsl:text><xsl:value-of select="$name15"/><xsl:text>_rectangle"
        ()
    
    static member getInstance() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources =
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.instance
    
    new () as this =
        { inherit SpecialAnimation(AnimationBehavior.getInstance()) }
        then
            this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources()


</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *instancesAsString=,:</xsl:text><xsl:value-of select="$name11"/><xsl:text>,:</xsl:text><xsl:value-of select="$name0"/><xsl:text>,:</xsl:text><xsl:value-of select="$name10"/><xsl:text>,:</xsl:text><xsl:value-of select="$name12"/><xsl:text>,:</xsl:text><xsl:value-of select="$name8"/><xsl:text>,
 *)

[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources =
    inherit SpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable BACKGROUND_IMAGE_ARRAY_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable BACKGROUND_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable BACKGROUND_PROCEDURAL_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable BACKGROUND_RECTANGLE_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable TITLE_IMAGE_ARRAY_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable TITLE_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable TITLE_PROCEDURAL_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable TITLE_RECTANGLE_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable INSTRUCTION1_IMAGE_ARRAY_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable INSTRUCTION1_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable INSTRUCTION1_PROCEDURAL_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable INSTRUCTION1_RECTANGLE_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable INSTRUCTION2_IMAGE_ARRAY_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable INSTRUCTION2_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable INSTRUCTION2_PROCEDURAL_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable INSTRUCTION2_RECTANGLE_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable INSTRUCTION1B_IMAGE_ARRAY_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable INSTRUCTION1B_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable INSTRUCTION1B_RECTANGLE_NAME : string
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
    static member instance with get() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.jcell_instance) and set (jvalue: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources) = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.jclinitDone then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.jclinitDone &lt;- true
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.jclinitBody()
    static member private jclinitBody() : unit =
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.jcell_instance &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources())
        ()
    member this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources() : unit =
        this.BACKGROUND_IMAGE_ARRAY_NAME &lt;- "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_image_array"
        this.BACKGROUND_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_animation"
        this.BACKGROUND_PROCEDURAL_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_procedural_animation"
        this.BACKGROUND_RECTANGLE_NAME &lt;- "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_rectangle"
        this.TITLE_IMAGE_ARRAY_NAME &lt;- "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_image_array"
        this.TITLE_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_animation"
        this.TITLE_PROCEDURAL_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_procedural_animation"
        this.TITLE_RECTANGLE_NAME &lt;- "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_rectangle"
        this.INSTRUCTION1_IMAGE_ARRAY_NAME &lt;- "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_image_array"
        this.INSTRUCTION1_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_animation"
        this.INSTRUCTION1_PROCEDURAL_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_procedural_animation"
        this.INSTRUCTION1_RECTANGLE_NAME &lt;- "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_rectangle"
        this.INSTRUCTION2_IMAGE_ARRAY_NAME &lt;- "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_image_array"
        this.INSTRUCTION2_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_animation"
        this.INSTRUCTION2_PROCEDURAL_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_procedural_animation"
        this.INSTRUCTION2_RECTANGLE_NAME &lt;- "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_rectangle"
        this.INSTRUCTION1B_IMAGE_ARRAY_NAME &lt;- "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_image_array"
        this.INSTRUCTION1B_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_animation"
        this.INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME &lt;- "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_procedural_animation"
        this.INSTRUCTION1B_RECTANGLE_NAME &lt;- "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_rectangle"
        ()
    
    static member getInstance() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources =
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.instance
    
    new () as this =
        { inherit SpecialAnimation(AnimationBehavior.getInstance()) }
        then
            this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources()


</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objects[4]/name"/>
<xsl:variable name="name1" select="$scene/objects[7]/name"/>
<xsl:variable name="name2" select="$scene/objects[8]/name"/>
<xsl:variable name="name3" select="$scene/objects[9]/name"/>
<xsl:variable name="name4" select="$scene/objects[14]/name"/>
<xsl:variable name="name5" select="$scene/objects[11]/name"/>
<xsl:variable name="name6" select="$scene/objects[10]/name"/>
<xsl:variable name="name7" select="$scene/objects[15]/name"/>
<xsl:variable name="name8" select="$scene/objects[5]/name"/>
<xsl:variable name="name9" select="$scene/objects[12]/name"/>
<xsl:variable name="name10" select="$scene/objects[1]/name"/>
<xsl:variable name="name11" select="$scene/objects[2]/name"/>
<xsl:variable name="name12" select="$scene/objects[3]/name"/>
<xsl:variable name="name13" select="$scene/objects[6]/name"/>
<xsl:variable name="name14" select="$scene/objects[13]/name"/>
<xsl:variable name="name15" select="$scene/objects[16]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
