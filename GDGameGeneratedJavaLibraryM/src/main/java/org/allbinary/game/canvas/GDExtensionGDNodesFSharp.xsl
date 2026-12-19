<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify

[&lt;AllowNullLiteral&gt;]
type GDExtensionGDNodes =
    inherit SpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable nullUtil : NullUtil
    [&lt;DefaultValue(false)&gt;] val mutable arrayUtil : ArrayUtil
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdNodeStatsFactory : BaseGDNodeStats
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : GDExtensionGDNodes
    static member instance with get() : GDExtensionGDNodes = (GDExtensionGDNodes.jclinit(); GDExtensionGDNodes.jcell_instance) and set (jvalue: GDExtensionGDNodes) = (GDExtensionGDNodes.jclinit(); GDExtensionGDNodes.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDExtensionGDNodes.jclinitDone then
            GDExtensionGDNodes.jclinitDone &lt;- true
            GDExtensionGDNodes.jclinitBody()
    static member private jclinitBody() : unit =
        GDExtensionGDNodes.jcell_instance &lt;- (new GDExtensionGDNodes())
        ()
    member this.jfields_GDExtensionGDNodes() : unit =
        this.stringUtil &lt;- StringUtil.getInstance()
        this.nullUtil &lt;- NullUtil.getInstance()
        this.arrayUtil &lt;- ArrayUtil.getInstance()
        this.gdUtil &lt;- GDUtil.getInstance()
        this.gameGlobals &lt;- GDGameGlobals.getInstance()
        this.gdNodeStatsFactory &lt;- GDNodeStatsFactory.getInstance()
        ()
    
    static member getInstance() : GDExtensionGDNodes =
        GDExtensionGDNodes.instance
    
    new () as this =
        { inherit SpecialAnimation(AnimationBehavior.getInstance()) }
        then
            this.jfields_GDExtensionGDNodes()
            this.jctor1()
    member this.jctor1() : unit =
        ()
        try
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            | _ -&gt; reraise ()
        ()
    
    abstract mod_ : value: int * mod_: int -&gt; int
    default this.mod_(value: int, mod_: int) : int =
        value % mod_
    
    abstract round : value: int -&gt; int
    default this.round(value: int) : int =
        value
    
    abstract round : value: int64 -&gt; int64
    default this.round(value: int64) : int64 =
        value
    
    abstract round : value: float32 -&gt; float32
    default this.round(value: float32) : float32 =
        float32 (JMath.round(value))
    
    abstract GetArgumentAsNumber : value: int -&gt; int
    default this.GetArgumentAsNumber(value: int) : int =
        value


</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
