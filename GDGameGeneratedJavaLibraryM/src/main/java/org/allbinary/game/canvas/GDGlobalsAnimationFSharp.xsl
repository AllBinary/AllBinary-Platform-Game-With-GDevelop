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
 *objectsGroupsAsString=,
 *)

[&lt;AllowNullLiteral&gt;]
type GDGlobalsSpecialAnimation =
    inherit GDSpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable nullUtil : NullUtil
    [&lt;DefaultValue(false)&gt;] val mutable arrayUtil : ArrayUtil
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : GDGlobalsSpecialAnimation
    static member instance with get() : GDGlobalsSpecialAnimation = (GDGlobalsSpecialAnimation.jclinit(); GDGlobalsSpecialAnimation.jcell_instance) and set (jvalue: GDGlobalsSpecialAnimation) = (GDGlobalsSpecialAnimation.jclinit(); GDGlobalsSpecialAnimation.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGlobalsSpecialAnimation.jclinitDone then
            GDGlobalsSpecialAnimation.jclinitDone &lt;- true
            GDGlobalsSpecialAnimation.jclinitBody()
    static member private jclinitBody() : unit =
        GDGlobalsSpecialAnimation.jcell_instance &lt;- (new GDGlobalsSpecialAnimation())
        ()
    member this.jfields_GDGlobalsSpecialAnimation() : unit =
        this.nullUtil &lt;- NullUtil.getInstance()
        this.arrayUtil &lt;- ArrayUtil.getInstance()
        this.pointFactory &lt;- PointFactory.getInstance()
        this.gdUtil &lt;- GDUtil.getInstance()
        this.gameGlobals &lt;- GDGameGlobals.getInstance()
        this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
        ()
    
    static member getInstance() : GDGlobalsSpecialAnimation =
        GDGlobalsSpecialAnimation.instance
    
    new () as this =
        { inherit GDSpecialAnimation() }
        then
            this.jfields_GDGlobalsSpecialAnimation()
            this.jctor1()
    member this.jctor1() : unit =
        this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR)
        ()
    
    abstract process_ : timeDelta: int64 -&gt; unit
    default this.process_(timeDelta: int64) : unit =
        try
            let mutable size : int = 0
            ()
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)
            | _ -&gt; reraise ()
    
    abstract paint : graphics: Graphics * x: int * y: int -&gt; unit
    default this.paint(graphics: Graphics, x: int, y: int) : unit =
        let mutable basicColorUtil : BasicColorSetUtil = BasicColorSetUtil.getInstance()
        basicColorUtil.setBasicColorP3(graphics, BasicColorFactory.getInstance().RED, BasicColorFactory.getInstance().RED.intValue())
        ()


</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
