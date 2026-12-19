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
type GDGlobalsGDObjectsFactory =
    [&lt;DefaultValue(false)&gt;] val mutable logUtil : LogUtil
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable gdBehaviorUtil : GDBehaviorUtil
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : GDGlobalsGDObjectsFactory
    static member instance with get() : GDGlobalsGDObjectsFactory = (GDGlobalsGDObjectsFactory.jclinit(); GDGlobalsGDObjectsFactory.jcell_instance) and set (jvalue: GDGlobalsGDObjectsFactory) = (GDGlobalsGDObjectsFactory.jclinit(); GDGlobalsGDObjectsFactory.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGlobalsGDObjectsFactory.jclinitDone then
            GDGlobalsGDObjectsFactory.jclinitDone &lt;- true
            GDGlobalsGDObjectsFactory.jclinitBody()
    static member private jclinitBody() : unit =
        GDGlobalsGDObjectsFactory.jcell_instance &lt;- (new GDGlobalsGDObjectsFactory())
        ()
    member this.jfields_GDGlobalsGDObjectsFactory() : unit =
        this.logUtil &lt;- LogUtil.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.gdBehaviorUtil &lt;- GDBehaviorUtil.getInstance_jstatic()
        this.gdUtil &lt;- GDUtil.getInstance()
        this.gameGlobals &lt;- GDGameGlobals.getInstance()
        this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
        ()
    
    static member getInstanceOrCreate() : GDGlobalsGDObjectsFactory =
        GDGlobalsGDObjectsFactory.instance
    
    static member getInstance() : GDGlobalsGDObjectsFactory =
        GDGlobalsGDObjectsFactory.instance
    
    new () as this =
        {  }
        then
            this.jfields_GDGlobalsGDObjectsFactory()


[&lt;AllowNullLiteral&gt;]
type Enemy =
    inherit GDObject
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable tsUtil : TsUtil
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GDGlobalsGDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Enemy.jclinitDone then
            Enemy.jclinitDone &lt;- true
            Enemy.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_Enemy() : unit =
        this.stringUtil &lt;- StringUtil.getInstance()
        this.tsUtil &lt;- TsUtil.getInstance()
        ()
    
    new (jouter: GDGlobalsGDObjectsFactory, width: int, height: int, name: string, type_: string) as this =
        { inherit GDObject(width, height, name, type_) }
        then
            this.jouter &lt;- jouter
            this.jfields_Enemy()
    
    override this.reset() : unit =
        this.initialVariables.reset()
        ()


</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
