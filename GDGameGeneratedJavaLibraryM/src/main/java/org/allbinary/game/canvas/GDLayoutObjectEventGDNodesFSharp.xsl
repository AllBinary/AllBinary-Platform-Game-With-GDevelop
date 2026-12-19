<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:template match="/game"><xsl:choose>
<xsl:when test="$index = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 1"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *objectsGroupsAsString=,Enemy,
 *)

[&lt;AllowNullLiteral&gt;]
type GD0SpecialAnimationObjectEventGDNodes =
    inherit SpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable nullUtil : NullUtil
    [&lt;DefaultValue(false)&gt;] val mutable arrayUtil : ArrayUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton
    [&lt;DefaultValue(false)&gt;] val mutable smallIntegerSingletonFactory : SmallIntegerSingletonFactory
    [&lt;DefaultValue(false)&gt;] val mutable objectStrings : GDObjectStrings
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD0SpecialAnimationObjectEventGDNodes.jclinit(); GD0SpecialAnimationObjectEventGDNodes.jcell_instance) and set (jvalue: obj) = (GD0SpecialAnimationObjectEventGDNodes.jclinit(); GD0SpecialAnimationObjectEventGDNodes.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD0SpecialAnimationObjectEventGDNodes.jclinitDone then
            GD0SpecialAnimationObjectEventGDNodes.jclinitDone &lt;- true
            GD0SpecialAnimationObjectEventGDNodes.jclinitBody()
    static member private jclinitBody() : unit =
        GD0SpecialAnimationObjectEventGDNodes.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    member this.jfields_GD0SpecialAnimationObjectEventGDNodes() : unit =
        this.stringUtil &lt;- StringUtil.getInstance()
        this.nullUtil &lt;- NullUtil.getInstance()
        this.arrayUtil &lt;- ArrayUtil.getInstance()
        this.gameTickDisplayInfoSingleton &lt;- GameTickDisplayInfoSingleton.getInstance()
        this.smallIntegerSingletonFactory &lt;- SmallIntegerSingletonFactory.getInstance()
        this.objectStrings &lt;- GDObjectStrings.getInstance()
        this.gdUtil &lt;- GDUtil.getInstance()
        this.gameGlobals &lt;- GDGameGlobals.getInstance()
        this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
        ()
    
    static member getInstance() : GD0SpecialAnimationObjectEventGDNodes =
        if (JR.same(GD0SpecialAnimationObjectEventGDNodes.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD0SpecialAnimationObjectEventGDNodes.instance &lt;- (new GD0SpecialAnimationObjectEventGDNodes())
        (box (GD0SpecialAnimationObjectEventGDNodes.instance) :?&gt; GD0SpecialAnimationObjectEventGDNodes)
    
    new () as this =
        { inherit SpecialAnimation(AnimationBehavior.getInstance()) }
        then
            this.jfields_GD0SpecialAnimationObjectEventGDNodes()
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


</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *objectsGroupsAsString=,
 *)

[&lt;AllowNullLiteral&gt;]
type GD1SpecialAnimationObjectEventGDNodes =
    inherit SpecialAnimation
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable nullUtil : NullUtil
    [&lt;DefaultValue(false)&gt;] val mutable arrayUtil : ArrayUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton
    [&lt;DefaultValue(false)&gt;] val mutable smallIntegerSingletonFactory : SmallIntegerSingletonFactory
    [&lt;DefaultValue(false)&gt;] val mutable objectStrings : GDObjectStrings
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD1SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD1SpecialAnimationObjectEventGDNodes.jclinit(); GD1SpecialAnimationObjectEventGDNodes.jcell_instance) and set (jvalue: obj) = (GD1SpecialAnimationObjectEventGDNodes.jclinit(); GD1SpecialAnimationObjectEventGDNodes.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD1SpecialAnimationObjectEventGDNodes.jclinitDone then
            GD1SpecialAnimationObjectEventGDNodes.jclinitDone &lt;- true
            GD1SpecialAnimationObjectEventGDNodes.jclinitBody()
    static member private jclinitBody() : unit =
        GD1SpecialAnimationObjectEventGDNodes.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    member this.jfields_GD1SpecialAnimationObjectEventGDNodes() : unit =
        this.stringUtil &lt;- StringUtil.getInstance()
        this.nullUtil &lt;- NullUtil.getInstance()
        this.arrayUtil &lt;- ArrayUtil.getInstance()
        this.gameTickDisplayInfoSingleton &lt;- GameTickDisplayInfoSingleton.getInstance()
        this.smallIntegerSingletonFactory &lt;- SmallIntegerSingletonFactory.getInstance()
        this.objectStrings &lt;- GDObjectStrings.getInstance()
        this.gdUtil &lt;- GDUtil.getInstance()
        this.gameGlobals &lt;- GDGameGlobals.getInstance()
        this.globals &lt;- GD1SpecialAnimationGlobals.getInstance()
        ()
    
    static member getInstance() : GD1SpecialAnimationObjectEventGDNodes =
        if (JR.same(GD1SpecialAnimationObjectEventGDNodes.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD1SpecialAnimationObjectEventGDNodes.instance &lt;- (new GD1SpecialAnimationObjectEventGDNodes())
        (box (GD1SpecialAnimationObjectEventGDNodes.instance) :?&gt; GD1SpecialAnimationObjectEventGDNodes)
    
    new () as this =
        { inherit SpecialAnimation(AnimationBehavior.getInstance()) }
        then
            this.jfields_GD1SpecialAnimationObjectEventGDNodes()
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


</xsl:text>
</xsl:template>
</xsl:stylesheet>
