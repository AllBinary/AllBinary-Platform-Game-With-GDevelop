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
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes =
    inherit SpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable layoutNameList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable layoutGDNodeList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.jcell_instance) and set (jvalue: obj) = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.jclinitDone then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.jclinitDone &lt;- true
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.jclinitBody()
    static member private jclinitBody() : unit =
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    member this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes() : unit =
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.layoutNameList &lt;- (new BasicArrayListD())
        this.layoutGDNodeList &lt;- (new BasicArrayListD())
        ()
    
    static member getInstance() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes =
        if (JR.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.instance &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes())
        (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes)
    
    member this.createSpecialAnimationImageResources() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources =
        let mutable jflow = 0
        let mutable jret : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = Unchecked.defaultof&lt;GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources&gt;
        try
            jret &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getInstanceOrCreate()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn("GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources")), this, this.commonStrings.CONSTRUCTOR, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- null
            jflow &lt;- 1
        jret
    
    member this.createSpecialAnimationGDResources() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources =
        let mutable jflow = 0
        let mutable jret : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = Unchecked.defaultof&lt;GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources&gt;
        try
            jret &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getInstanceOrCreate()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- null
            jflow &lt;- 1
        jret
    
    new () as this =
        { inherit SpecialAnimation(AnimationBehavior.getInstance()) }
        then
            this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes()
            this.jctor1()
    member this.jctor1() : unit =
        ()
        try
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            let mutable imageResources : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = this.createSpecialAnimationImageResources()
            let mutable resources : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = this.createSpecialAnimationGDResources()
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0ExternalLinkLayoutGDNode.getInstance().init(imageResources, resources)
            ignore (this.layoutNameList.add("</xsl:text><xsl:value-of select="$name0"/><xsl:text>"))
            ignore (this.layoutGDNodeList.add(this.globals.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDNode))
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1ExternalLinkLayoutGDNode.getInstance().init(imageResources, resources)
            ignore (this.layoutNameList.add("</xsl:text><xsl:value-of select="$name1"/><xsl:text>"))
            ignore (this.layoutGDNodeList.add(this.globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDNode))
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            | _ -&gt; reraise ()
        ()


</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify

[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes =
    inherit SpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable layoutNameList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable layoutGDNodeList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.jcell_instance) and set (jvalue: obj) = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.jclinitDone then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.jclinitDone &lt;- true
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.jclinitBody()
    static member private jclinitBody() : unit =
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    member this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes() : unit =
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.layoutNameList &lt;- (new BasicArrayListD())
        this.layoutGDNodeList &lt;- (new BasicArrayListD())
        ()
    
    static member getInstance() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes =
        if (JR.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.instance &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes())
        (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes)
    
    member this.createSpecialAnimationImageResources() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources =
        let mutable jflow = 0
        let mutable jret : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = Unchecked.defaultof&lt;GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources&gt;
        try
            jret &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getInstanceOrCreate()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION_LABEL) + JR.nn("GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources")), this, this.commonStrings.CONSTRUCTOR, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- null
            jflow &lt;- 1
        jret
    
    member this.createSpecialAnimationGDResources() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources =
        let mutable jflow = 0
        let mutable jret : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = Unchecked.defaultof&lt;GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources&gt;
        try
            jret &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getInstanceOrCreate()
            jflow &lt;- 1
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            | _ -&gt; reraise ()
        if jflow = 0 then
            jret &lt;- null
            jflow &lt;- 1
        jret
    
    new () as this =
        { inherit SpecialAnimation(AnimationBehavior.getInstance()) }
        then
            this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes()
            this.jctor1()
    member this.jctor1() : unit =
        ()
        try
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            let mutable imageResources : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = this.createSpecialAnimationImageResources()
            let mutable resources : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = this.createSpecialAnimationGDResources()
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            | _ -&gt; reraise ()
        ()


</xsl:text></xsl:template>
<xsl:variable name="name0" select="/game/externalLayouts[associatedLayout=$scene/name][1]/name"/>
<xsl:variable name="name1" select="/game/externalLayouts[associatedLayout=$scene/name][2]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
