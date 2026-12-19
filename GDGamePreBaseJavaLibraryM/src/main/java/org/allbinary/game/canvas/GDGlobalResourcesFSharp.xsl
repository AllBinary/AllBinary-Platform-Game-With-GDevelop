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
 *instancesAsString=,
 *)

[&lt;AllowNullLiteral&gt;]
type GDGlobalSpecialAnimationResources =
    inherit SpecialAnimation
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : GDGlobalSpecialAnimationResources
    static member instance with get() : GDGlobalSpecialAnimationResources = (GDGlobalSpecialAnimationResources.jclinit(); GDGlobalSpecialAnimationResources.jcell_instance) and set (jvalue: GDGlobalSpecialAnimationResources) = (GDGlobalSpecialAnimationResources.jclinit(); GDGlobalSpecialAnimationResources.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGlobalSpecialAnimationResources.jclinitDone then
            GDGlobalSpecialAnimationResources.jclinitDone &lt;- true
            GDGlobalSpecialAnimationResources.jclinitBody()
    static member private jclinitBody() : unit =
        GDGlobalSpecialAnimationResources.jcell_instance &lt;- (new GDGlobalSpecialAnimationResources())
        ()
    
    static member getInstance() : GDGlobalSpecialAnimationResources =
        GDGlobalSpecialAnimationResources.instance
    
    new () =
        { inherit SpecialAnimation(AnimationBehavior.getInstance()) }


</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
