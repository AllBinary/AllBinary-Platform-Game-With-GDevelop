<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:template match="/game">
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="instance" select="number($GD_CREATE_INSTANCE_INDEX)"/>
<xsl:variable name="external" select="number($GD_EXTERNAL_LAYOUT_INDEX)"/>
<xsl:variable name="scene" select="layouts[position()=$index+1]"/>
<xsl:variable name="externals" select="externalLayouts[associatedLayout=$scene/name]"/>
<xsl:for-each select="$externals[position()=$external+1]"><xsl:variable name="id" select="number(substring(generate-id(),2))-65536"/><xsl:text>namespace rec AllBinary
</xsl:text><xsl:text>
</xsl:text><xsl:text>// Generated Code Do Not Modify
</xsl:text><xsl:text>(*
</xsl:text><xsl:text> *externalLayouts - externalLayoutsGDNodes
</xsl:text><xsl:text> *)
</xsl:text><xsl:text>
</xsl:text><xsl:text>[&lt;AllowNullLiteral&gt;]
</xsl:text><xsl:text>type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode =
</xsl:text><xsl:text>    [&lt;DefaultValue(false)&gt;] val mutable logUtil : LogUtil
</xsl:text><xsl:text>    [&lt;DefaultValue(false)&gt;] val mutable commonStrings : CommonStrings
</xsl:text><xsl:text>    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
</xsl:text><xsl:text>    [&lt;DefaultValue(false)&gt;] val mutable nullUtil : NullUtil
</xsl:text><xsl:text>    [&lt;DefaultValue(false)&gt;] val mutable arrayUtil : ArrayUtil
</xsl:text><xsl:text>    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
</xsl:text><xsl:text>    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
</xsl:text><xsl:text>    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
</xsl:text><xsl:text>    [&lt;DefaultValue(false)&gt;] val mutable gdObjectsFactory : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:text>    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
</xsl:text><xsl:text>    static member instance with get() : obj = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.jcell_instance) and set (jvalue: obj) = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.jcell_instance &lt;- jvalue)
</xsl:text><xsl:text>    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
</xsl:text><xsl:text>    static member jclinit() : unit =
</xsl:text><xsl:text>        if not GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.jclinitDone then
</xsl:text><xsl:text>            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.jclinitDone &lt;- true
</xsl:text><xsl:text>            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.jclinitBody()
</xsl:text><xsl:text>    static member private jclinitBody() : unit =
</xsl:text><xsl:text>        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
</xsl:text><xsl:text>        ()
</xsl:text><xsl:text>    member this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode() : unit =
</xsl:text><xsl:text>        this.logUtil &lt;- LogUtil.getInstance()
</xsl:text><xsl:text>        this.commonStrings &lt;- CommonStrings.getInstance()
</xsl:text><xsl:text>        this.stringUtil &lt;- StringUtil.getInstance()
</xsl:text><xsl:text>        this.nullUtil &lt;- NullUtil.getInstance()
</xsl:text><xsl:text>        this.arrayUtil &lt;- ArrayUtil.getInstance()
</xsl:text><xsl:text>        this.gdUtil &lt;- GDUtil.getInstance()
</xsl:text><xsl:text>        this.gameGlobals &lt;- GDGameGlobals.getInstance()
</xsl:text><xsl:text>        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
</xsl:text><xsl:text>        this.gdObjectsFactory &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstance()
</xsl:text><xsl:text>        ()
</xsl:text><xsl:text>    
</xsl:text><xsl:text>    static member getInstance() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode =
</xsl:text><xsl:text>        if (JR.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.instance, NullUtil.getInstance().NULL_OBJECT)) then
</xsl:text><xsl:text>            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.instance &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode())
</xsl:text><xsl:text>        (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode)
</xsl:text><xsl:text>    
</xsl:text><xsl:text>    new () as this =
</xsl:text><xsl:text>        {  }
</xsl:text><xsl:text>        then
</xsl:text><xsl:text>            this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode()
</xsl:text><xsl:text>    
</xsl:text><xsl:text>    abstract init : imageResources: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources * resources: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources -&gt; unit
</xsl:text><xsl:text>    default this.init(imageResources: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, resources: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources) : unit =
</xsl:text><xsl:text>        try
</xsl:text><xsl:text>            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
</xsl:text><xsl:text>            let mutable scale : float32 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
</xsl:text><xsl:text>            let mutable scaleLayout : int = 1
</xsl:text><xsl:text>            let mutable scaleTouchButtons : float32 = 1.0f
</xsl:text><xsl:text>            if not (JR.same(this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text>], null)) then
</xsl:text><xsl:text>                raise ((new JRuntimeException("</xsl:text><xsl:value-of select="$id"/><xsl:text>")))
</xsl:text><xsl:text>            let mutable NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text> : GDNode = (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode_jAnon1(this, </xsl:text><xsl:value-of select="$id"/><xsl:text>))
</xsl:text><xsl:text>            this.gameGlobals.nodeArray.[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text>] &lt;- NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text>
</xsl:text><xsl:text>            this.globals.</xsl:text><xsl:value-of select="name"/><xsl:text>GDNode &lt;- NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text>
</xsl:text><xsl:text>            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
</xsl:text><xsl:text>        with jex -&gt;
</xsl:text><xsl:text>            match JR.throwable(jex) with
</xsl:text><xsl:text>            | :? JException as e -&gt;
</xsl:text><xsl:text>                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
</xsl:text><xsl:text>            | _ -&gt; reraise ()
</xsl:text><xsl:text>
</xsl:text><xsl:text>
</xsl:text><xsl:text>[&lt;AllowNullLiteral&gt;]
</xsl:text><xsl:text>type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode_jAnon1 =
</xsl:text><xsl:text>    inherit GDNode
</xsl:text><xsl:text>    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode
</xsl:text><xsl:text>    [&lt;DefaultValue(false)&gt;] val mutable imageResources : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources
</xsl:text><xsl:text>    [&lt;DefaultValue(false)&gt;] val mutable resources : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
</xsl:text><xsl:text>    [&lt;DefaultValue(false)&gt;] val mutable EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id"/><xsl:text> : string
</xsl:text><xsl:text>    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode, ja1: int) as this =
</xsl:text><xsl:text>        { inherit GDNode(ja1) }
</xsl:text><xsl:text>        then
</xsl:text><xsl:text>            this.jouter &lt;- jouter
</xsl:text><xsl:text>            this.imageResources &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getInstance()
</xsl:text><xsl:text>            this.resources &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getInstance()
</xsl:text><xsl:text>            this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id"/><xsl:text> &lt;- "Event - nodeId=</xsl:text><xsl:value-of select="generate-id()"/><xsl:text> - </xsl:text><xsl:value-of select="$id"/><xsl:text> position=</xsl:text><xsl:value-of select="$external+1"/><xsl:text> totalRecursions=-1 type= disable="
</xsl:text><xsl:text>            ()
</xsl:text><xsl:text>    override this.process_() : bool =
</xsl:text><xsl:text>        this.logUtil.putF((JR.nn(this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id"/><xsl:text>) + JR.nn("</xsl:text><xsl:value-of select="name"/><xsl:text>")), this, this.commonStrings.PROCESS)
</xsl:text><xsl:for-each select="instances"><xsl:text>        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="position()-1"/><xsl:text>CreateInstance.getInstance().init(this.imageResources, this.resources)
</xsl:text></xsl:for-each>
<xsl:text>        true
</xsl:text></xsl:for-each></xsl:template>
</xsl:stylesheet>
