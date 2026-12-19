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
 *objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
 *)

[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory =
    [&lt;DefaultValue(false)&gt;] val mutable logUtil : LogUtil
    [&lt;DefaultValue(false)&gt;] val mutable commonStrings : CommonStrings
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    [&lt;DefaultValue(false)&gt;] val mutable basicColorUtil : BasicColorUtil
    [&lt;DefaultValue(false)&gt;] val mutable gdBehaviorUtil : GDBehaviorUtil
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory : GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory : GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory : GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory : GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory : GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectFactory : GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectFactory : GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectFactory : GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectFactory : GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectFactory : GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectFactory : GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectFactory : GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectFactory : GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectFactory : GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectFactory : GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectFactory : GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.jcell_instance) and set (jvalue: obj) = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.jclinitDone then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.jclinitDone &lt;- true
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.jclinitBody()
    static member private jclinitBody() : unit =
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    member this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory() : unit =
        this.logUtil &lt;- LogUtil.getInstance()
        this.commonStrings &lt;- CommonStrings.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.pointFactory &lt;- PointFactory.getInstance()
        this.basicColorUtil &lt;- BasicColorUtil.getInstance()
        this.gdBehaviorUtil &lt;- GDBehaviorUtil.getInstance_jstatic()
        this.gdUtil &lt;- GDUtil.getInstance()
        this.gameGlobals &lt;- GDGameGlobals.getInstance()
        this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory &lt;- (new </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory(this))
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory &lt;- (new </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory(this))
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory &lt;- (new </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory(this))
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory &lt;- (new </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory(this))
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory &lt;- (new </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory(this))
        this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectFactory &lt;- (new </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory(this))
        this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectFactory &lt;- (new </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory(this))
        this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectFactory &lt;- (new </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory(this))
        this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectFactory &lt;- (new </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory(this))
        this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectFactory &lt;- (new </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory(this))
        this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectFactory &lt;- (new </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory(this))
        this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectFactory &lt;- (new </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory(this))
        this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectFactory &lt;- (new </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory(this))
        this.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectFactory &lt;- (new </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory(this))
        this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectFactory &lt;- (new </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory(this))
        this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectFactory &lt;- (new </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory(this))
        this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList &lt;- (new BasicArrayListD())
        ()
    
    static member getInstanceOrCreate() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory =
        if (JR.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory())
        (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    
    static member getInstance() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory =
        (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    
    new () as this =
        {  }
        then
            this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory()
            this.jctor1()
    member this.jctor1() : unit =
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        ignore (this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList.add(this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory))
        ignore (this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList.add(this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory))
        ignore (this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList.add(this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory))
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        ()
    
    abstract getEnemyIndex : name: string -&gt; int
    default this.getEnemyIndex(name: string) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof&lt;int&gt;
        if (JR.sameString(name, this.globals.INVADER1_OBJECT_NAME)) then
            jret &lt;- 0
            jflow &lt;- 1
        elif (JR.sameString(name, this.globals.INVADER2_OBJECT_NAME)) then
            jret &lt;- 1
            jflow &lt;- 1
        elif (JR.sameString(name, this.globals.INVADER3_OBJECT_NAME)) then
            jret &lt;- 2
            jflow &lt;- 1
        if jflow = 0 then
            raise ((new JRuntimeException((JR.nn("Missing index for Name: ") + JR.nn(name)))))
        jret
    
    abstract getEnemyName : name: string -&gt; string
    default this.getEnemyName(name: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof&lt;string&gt;
        if (JR.sameString(name, this.globals.INVADER1_OBJECT_NAME)) then
            jret &lt;- this.globals.INVADER1_OBJECT_NAME
            jflow &lt;- 1
        elif (JR.sameString(name, this.globals.INVADER2_OBJECT_NAME)) then
            jret &lt;- this.globals.INVADER2_OBJECT_NAME
            jflow &lt;- 1
        elif (JR.sameString(name, this.globals.INVADER3_OBJECT_NAME)) then
            jret &lt;- this.globals.INVADER3_OBJECT_NAME
            jflow &lt;- 1
        elif JString.equals(name, this.globals.INVADER1_OBJECT_NAME) then
            jret &lt;- this.globals.INVADER1_OBJECT_NAME
            jflow &lt;- 1
        elif JString.equals(name, this.globals.INVADER2_OBJECT_NAME) then
            jret &lt;- this.globals.INVADER2_OBJECT_NAME
            jflow &lt;- 1
        elif JString.equals(name, this.globals.INVADER3_OBJECT_NAME) then
            jret &lt;- this.globals.INVADER3_OBJECT_NAME
            jflow &lt;- 1
        if jflow = 0 then
            raise ((new JRuntimeException((JR.nn("Missing Name: ") + JR.nn(name)))))
        jret


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name0"/><xsl:text> =
    inherit GDObject
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable tsUtil : TsUtil
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name0"/><xsl:text>.jclinitDone then
            </xsl:text><xsl:value-of select="$name0"/><xsl:text>.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name0"/><xsl:text>.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_</xsl:text><xsl:value-of select="$name0"/><xsl:text>() : unit =
        this.stringUtil &lt;- StringUtil.getInstance()
        this.tsUtil &lt;- TsUtil.getInstance()
        ()
    
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, width: int, height: int, name: string, type_: string) as this =
        { inherit GDObject(width, height, name, type_) }
        then
            this.jouter &lt;- jouter
            this.jfields_</xsl:text><xsl:value-of select="$name0"/><xsl:text>()
    
    override this.reset() : unit =
        this.initialVariables.reset()
        ()


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name1"/><xsl:text> =
    inherit </xsl:text><xsl:value-of select="$name0"/><xsl:text>
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable tsUtil : TsUtil
    [&lt;DefaultValue(false)&gt;] val mutable ANIMATION_NAMES : string[]
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name1"/><xsl:text>.jclinitDone then
            </xsl:text><xsl:value-of select="$name1"/><xsl:text>.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name1"/><xsl:text>.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_</xsl:text><xsl:value-of select="$name1"/><xsl:text>() : unit =
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.tsUtil &lt;- TsUtil.getInstance()
        this.ANIMATION_NAMES &lt;- ([| this.globals.INVADER |] : string[])
        ()
    
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, width: int, height: int, name: string) as this =
        { inherit </xsl:text><xsl:value-of select="$name0"/><xsl:text>(jouter, width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE) }
        then
            this.jouter &lt;- jouter
            this.jfields_</xsl:text><xsl:value-of select="$name1"/><xsl:text>()
    
    override this.getAnimationFromIndex(index: int) : string =
        this.ANIMATION_NAMES.[index]
    
    override this.getAnimation(animationName: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof&lt;string&gt;
        let mutable size : int = this.ANIMATION_NAMES.Length
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            if (JR.sameString(this.ANIMATION_NAMES.[index], animationName)) then
                jret &lt;- this.ANIMATION_NAMES.[index]
                jflow &lt;- 1
            if jflow = 200001 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100001 then jflow &lt;- 0
        if jflow = 0 then
            let mutable index : int = 0
            while jflow = 0 &amp;&amp; (index &lt; size) do
                if this.tsUtil.compareTo(this.ANIMATION_NAMES.[index], animationName) = 0 then
                    jret &lt;- this.ANIMATION_NAMES.[index]
                    jflow &lt;- 1
                if jflow = 200002 then jflow &lt;- 0
                if jflow = 0 then index &lt;- index + 1
            if jflow = 100002 then jflow &lt;- 0
            if jflow = 0 then
                raise ((new JRuntimeException(animationName)))
        jret
    
    override this.setAnimation(animationName: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        let mutable size : int = this.ANIMATION_NAMES.Length
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            if (JR.sameString(this.ANIMATION_NAMES.[index], animationName)) then
                if this.animation &lt;&gt; index then
                    this.animation &lt;- index
                    jret &lt;- true
                    jflow &lt;- 1
                elif this.ANIMATION_NAMES.Length = 1 then
                    jret &lt;- true
                    jflow &lt;- 1
                else
                    jret &lt;- false
                    jflow &lt;- 1
            if jflow = 200003 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100003 then jflow &lt;- 0
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory =
    inherit GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone then
            </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory) as this =
        { inherit GDObjectFactory() }
        then
            this.jouter &lt;- jouter
    
    override this.get(width: int, height: int, name: string) : GDObject =
        (new </xsl:text><xsl:value-of select="$name1"/><xsl:text>(this.jouter, width, height, name))


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name2"/><xsl:text> =
    inherit </xsl:text><xsl:value-of select="$name0"/><xsl:text>
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable tsUtil : TsUtil
    [&lt;DefaultValue(false)&gt;] val mutable ANIMATION_NAMES : string[]
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name2"/><xsl:text>.jclinitDone then
            </xsl:text><xsl:value-of select="$name2"/><xsl:text>.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name2"/><xsl:text>.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_</xsl:text><xsl:value-of select="$name2"/><xsl:text>() : unit =
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.tsUtil &lt;- TsUtil.getInstance()
        this.ANIMATION_NAMES &lt;- ([|  |] : string[])
        ()
    
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, width: int, height: int, name: string) as this =
        { inherit </xsl:text><xsl:value-of select="$name0"/><xsl:text>(jouter, width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE) }
        then
            this.jouter &lt;- jouter
            this.jfields_</xsl:text><xsl:value-of select="$name2"/><xsl:text>()
    
    override this.getAnimationFromIndex(index: int) : string =
        this.stringUtil.EMPTY_STRING
    
    override this.getAnimation(animationName: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof&lt;string&gt;
        let mutable size : int = this.ANIMATION_NAMES.Length
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            if (JR.sameString(this.ANIMATION_NAMES.[index], animationName)) then
                jret &lt;- this.ANIMATION_NAMES.[index]
                jflow &lt;- 1
            if jflow = 200004 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100004 then jflow &lt;- 0
        if jflow = 0 then
            let mutable index : int = 0
            while jflow = 0 &amp;&amp; (index &lt; size) do
                if this.tsUtil.compareTo(this.ANIMATION_NAMES.[index], animationName) = 0 then
                    jret &lt;- this.ANIMATION_NAMES.[index]
                    jflow &lt;- 1
                if jflow = 200005 then jflow &lt;- 0
                if jflow = 0 then index &lt;- index + 1
            if jflow = 100005 then jflow &lt;- 0
            if jflow = 0 then
                raise ((new JRuntimeException(animationName)))
        jret
    
    override this.setAnimation(animationName: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        let mutable size : int = this.ANIMATION_NAMES.Length
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            if (JR.sameString(this.ANIMATION_NAMES.[index], animationName)) then
                if this.animation &lt;&gt; index then
                    this.animation &lt;- index
                    jret &lt;- true
                    jflow &lt;- 1
                elif this.ANIMATION_NAMES.Length = 1 then
                    jret &lt;- true
                    jflow &lt;- 1
                else
                    jret &lt;- false
                    jflow &lt;- 1
            if jflow = 200006 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100006 then jflow &lt;- 0
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory =
    inherit GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone then
            </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory) as this =
        { inherit GDObjectFactory() }
        then
            this.jouter &lt;- jouter
    
    override this.get(width: int, height: int, name: string) : GDObject =
        (new </xsl:text><xsl:value-of select="$name2"/><xsl:text>(this.jouter, width, height, name))


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name3"/><xsl:text> =
    inherit </xsl:text><xsl:value-of select="$name0"/><xsl:text>
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable tsUtil : TsUtil
    [&lt;DefaultValue(false)&gt;] val mutable ANIMATION_NAMES : string[]
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name3"/><xsl:text>.jclinitDone then
            </xsl:text><xsl:value-of select="$name3"/><xsl:text>.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name3"/><xsl:text>.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_</xsl:text><xsl:value-of select="$name3"/><xsl:text>() : unit =
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.tsUtil &lt;- TsUtil.getInstance()
        this.ANIMATION_NAMES &lt;- ([|  |] : string[])
        ()
    
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, width: int, height: int, name: string) as this =
        { inherit </xsl:text><xsl:value-of select="$name0"/><xsl:text>(jouter, width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE) }
        then
            this.jouter &lt;- jouter
            this.jfields_</xsl:text><xsl:value-of select="$name3"/><xsl:text>()
    
    override this.getAnimationFromIndex(index: int) : string =
        this.stringUtil.EMPTY_STRING
    
    override this.getAnimation(animationName: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof&lt;string&gt;
        let mutable size : int = this.ANIMATION_NAMES.Length
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            if (JR.sameString(this.ANIMATION_NAMES.[index], animationName)) then
                jret &lt;- this.ANIMATION_NAMES.[index]
                jflow &lt;- 1
            if jflow = 200007 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100007 then jflow &lt;- 0
        if jflow = 0 then
            let mutable index : int = 0
            while jflow = 0 &amp;&amp; (index &lt; size) do
                if this.tsUtil.compareTo(this.ANIMATION_NAMES.[index], animationName) = 0 then
                    jret &lt;- this.ANIMATION_NAMES.[index]
                    jflow &lt;- 1
                if jflow = 200008 then jflow &lt;- 0
                if jflow = 0 then index &lt;- index + 1
            if jflow = 100008 then jflow &lt;- 0
            if jflow = 0 then
                raise ((new JRuntimeException(animationName)))
        jret
    
    override this.setAnimation(animationName: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        let mutable size : int = this.ANIMATION_NAMES.Length
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            if (JR.sameString(this.ANIMATION_NAMES.[index], animationName)) then
                if this.animation &lt;&gt; index then
                    this.animation &lt;- index
                    jret &lt;- true
                    jflow &lt;- 1
                elif this.ANIMATION_NAMES.Length = 1 then
                    jret &lt;- true
                    jflow &lt;- 1
                else
                    jret &lt;- false
                    jflow &lt;- 1
            if jflow = 200009 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100009 then jflow &lt;- 0
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory =
    inherit GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone then
            </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory) as this =
        { inherit GDObjectFactory() }
        then
            this.jouter &lt;- jouter
    
    override this.get(width: int, height: int, name: string) : GDObject =
        (new </xsl:text><xsl:value-of select="$name3"/><xsl:text>(this.jouter, width, height, name))


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name4"/><xsl:text> =
    inherit GDObject
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable tsUtil : TsUtil
    [&lt;DefaultValue(false)&gt;] val mutable ANIMATION_NAMES : string[]
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name4"/><xsl:text>.jclinitDone then
            </xsl:text><xsl:value-of select="$name4"/><xsl:text>.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name4"/><xsl:text>.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_</xsl:text><xsl:value-of select="$name4"/><xsl:text>() : unit =
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.tsUtil &lt;- TsUtil.getInstance()
        this.ANIMATION_NAMES &lt;- ([| this.globals.SHIP |] : string[])
        ()
    
    override this.reset() : unit =
        this.initialVariables.reset()
        ()
    
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, width: int, height: int, name: string) as this =
        { inherit GDObject(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE) }
        then
            this.jouter &lt;- jouter
            this.jfields_</xsl:text><xsl:value-of select="$name4"/><xsl:text>()
    
    override this.getAnimationFromIndex(index: int) : string =
        this.ANIMATION_NAMES.[index]
    
    override this.getAnimation(animationName: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof&lt;string&gt;
        let mutable size : int = this.ANIMATION_NAMES.Length
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            if (JR.sameString(this.ANIMATION_NAMES.[index], animationName)) then
                jret &lt;- this.ANIMATION_NAMES.[index]
                jflow &lt;- 1
            if jflow = 200010 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100010 then jflow &lt;- 0
        if jflow = 0 then
            let mutable index : int = 0
            while jflow = 0 &amp;&amp; (index &lt; size) do
                if this.tsUtil.compareTo(this.ANIMATION_NAMES.[index], animationName) = 0 then
                    jret &lt;- this.ANIMATION_NAMES.[index]
                    jflow &lt;- 1
                if jflow = 200011 then jflow &lt;- 0
                if jflow = 0 then index &lt;- index + 1
            if jflow = 100011 then jflow &lt;- 0
            if jflow = 0 then
                raise ((new JRuntimeException(animationName)))
        jret
    
    override this.setAnimation(animationName: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        let mutable size : int = this.ANIMATION_NAMES.Length
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            if (JR.sameString(this.ANIMATION_NAMES.[index], animationName)) then
                if this.animation &lt;&gt; index then
                    this.animation &lt;- index
                    jret &lt;- true
                    jflow &lt;- 1
                elif this.ANIMATION_NAMES.Length = 1 then
                    jret &lt;- true
                    jflow &lt;- 1
                else
                    jret &lt;- false
                    jflow &lt;- 1
            if jflow = 200012 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100012 then jflow &lt;- 0
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory =
    inherit GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone then
            </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory) as this =
        { inherit GDObjectFactory() }
        then
            this.jouter &lt;- jouter
    
    override this.get(width: int, height: int, name: string) : GDObject =
        (new </xsl:text><xsl:value-of select="$name4"/><xsl:text>(this.jouter, width, height, name))


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name5"/><xsl:text> =
    inherit GDObject
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable tsUtil : TsUtil
    [&lt;DefaultValue(false)&gt;] val mutable ANIMATION_NAMES : string[]
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name5"/><xsl:text>.jclinitDone then
            </xsl:text><xsl:value-of select="$name5"/><xsl:text>.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name5"/><xsl:text>.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_</xsl:text><xsl:value-of select="$name5"/><xsl:text>() : unit =
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.tsUtil &lt;- TsUtil.getInstance()
        this.ANIMATION_NAMES &lt;- ([|  |] : string[])
        ()
    
    override this.reset() : unit =
        this.initialVariables.reset()
        ()
    
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, width: int, height: int, name: string) as this =
        { inherit GDObject(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE) }
        then
            this.jouter &lt;- jouter
            this.jfields_</xsl:text><xsl:value-of select="$name5"/><xsl:text>()
    
    override this.getAnimationFromIndex(index: int) : string =
        this.stringUtil.EMPTY_STRING
    
    override this.getAnimation(animationName: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof&lt;string&gt;
        let mutable size : int = this.ANIMATION_NAMES.Length
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            if (JR.sameString(this.ANIMATION_NAMES.[index], animationName)) then
                jret &lt;- this.ANIMATION_NAMES.[index]
                jflow &lt;- 1
            if jflow = 200013 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100013 then jflow &lt;- 0
        if jflow = 0 then
            let mutable index : int = 0
            while jflow = 0 &amp;&amp; (index &lt; size) do
                if this.tsUtil.compareTo(this.ANIMATION_NAMES.[index], animationName) = 0 then
                    jret &lt;- this.ANIMATION_NAMES.[index]
                    jflow &lt;- 1
                if jflow = 200014 then jflow &lt;- 0
                if jflow = 0 then index &lt;- index + 1
            if jflow = 100014 then jflow &lt;- 0
            if jflow = 0 then
                raise ((new JRuntimeException(animationName)))
        jret
    
    override this.setAnimation(animationName: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        let mutable size : int = this.ANIMATION_NAMES.Length
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            if (JR.sameString(this.ANIMATION_NAMES.[index], animationName)) then
                if this.animation &lt;&gt; index then
                    this.animation &lt;- index
                    jret &lt;- true
                    jflow &lt;- 1
                elif this.ANIMATION_NAMES.Length = 1 then
                    jret &lt;- true
                    jflow &lt;- 1
                else
                    jret &lt;- false
                    jflow &lt;- 1
            if jflow = 200015 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100015 then jflow &lt;- 0
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory =
    inherit GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone then
            </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory) as this =
        { inherit GDObjectFactory() }
        then
            this.jouter &lt;- jouter
    
    override this.get(width: int, height: int, name: string) : GDObject =
        (new </xsl:text><xsl:value-of select="$name5"/><xsl:text>(this.jouter, width, height, name))


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name6"/><xsl:text> =
    inherit GDObject
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable tsUtil : TsUtil
    [&lt;DefaultValue(false)&gt;] val mutable ANIMATION_NAMES : string[]
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name6"/><xsl:text>.jclinitDone then
            </xsl:text><xsl:value-of select="$name6"/><xsl:text>.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name6"/><xsl:text>.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_</xsl:text><xsl:value-of select="$name6"/><xsl:text>() : unit =
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.tsUtil &lt;- TsUtil.getInstance()
        this.ANIMATION_NAMES &lt;- ([|  |] : string[])
        ()
    
    override this.reset() : unit =
        this.initialVariables.reset()
        ()
    
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, width: int, height: int, name: string) as this =
        { inherit GDObject(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE) }
        then
            this.jouter &lt;- jouter
            this.jfields_</xsl:text><xsl:value-of select="$name6"/><xsl:text>()
    
    override this.getAnimationFromIndex(index: int) : string =
        this.stringUtil.EMPTY_STRING
    
    override this.getAnimation(animationName: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof&lt;string&gt;
        let mutable size : int = this.ANIMATION_NAMES.Length
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            if (JR.sameString(this.ANIMATION_NAMES.[index], animationName)) then
                jret &lt;- this.ANIMATION_NAMES.[index]
                jflow &lt;- 1
            if jflow = 200016 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100016 then jflow &lt;- 0
        if jflow = 0 then
            let mutable index : int = 0
            while jflow = 0 &amp;&amp; (index &lt; size) do
                if this.tsUtil.compareTo(this.ANIMATION_NAMES.[index], animationName) = 0 then
                    jret &lt;- this.ANIMATION_NAMES.[index]
                    jflow &lt;- 1
                if jflow = 200017 then jflow &lt;- 0
                if jflow = 0 then index &lt;- index + 1
            if jflow = 100017 then jflow &lt;- 0
            if jflow = 0 then
                raise ((new JRuntimeException(animationName)))
        jret
    
    override this.setAnimation(animationName: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        let mutable size : int = this.ANIMATION_NAMES.Length
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            if (JR.sameString(this.ANIMATION_NAMES.[index], animationName)) then
                if this.animation &lt;&gt; index then
                    this.animation &lt;- index
                    jret &lt;- true
                    jflow &lt;- 1
                elif this.ANIMATION_NAMES.Length = 1 then
                    jret &lt;- true
                    jflow &lt;- 1
                else
                    jret &lt;- false
                    jflow &lt;- 1
            if jflow = 200018 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100018 then jflow &lt;- 0
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory =
    inherit GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone then
            </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory) as this =
        { inherit GDObjectFactory() }
        then
            this.jouter &lt;- jouter
    
    override this.get(width: int, height: int, name: string) : GDObject =
        (new </xsl:text><xsl:value-of select="$name6"/><xsl:text>(this.jouter, width, height, name))


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name7"/><xsl:text> =
    inherit GDObject
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable tsUtil : TsUtil
    [&lt;DefaultValue(false)&gt;] val mutable ANIMATION_NAMES : string[]
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name7"/><xsl:text>.jclinitDone then
            </xsl:text><xsl:value-of select="$name7"/><xsl:text>.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name7"/><xsl:text>.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_</xsl:text><xsl:value-of select="$name7"/><xsl:text>() : unit =
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.tsUtil &lt;- TsUtil.getInstance()
        this.ANIMATION_NAMES &lt;- ([|  |] : string[])
        ()
    
    override this.reset() : unit =
        this.initialVariables.reset()
        ()
    
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, width: int, height: int, name: string) as this =
        { inherit GDObject(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE) }
        then
            this.jouter &lt;- jouter
            this.jfields_</xsl:text><xsl:value-of select="$name7"/><xsl:text>()
    
    override this.getAnimationFromIndex(index: int) : string =
        this.stringUtil.EMPTY_STRING
    
    override this.getAnimation(animationName: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof&lt;string&gt;
        let mutable size : int = this.ANIMATION_NAMES.Length
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            if (JR.sameString(this.ANIMATION_NAMES.[index], animationName)) then
                jret &lt;- this.ANIMATION_NAMES.[index]
                jflow &lt;- 1
            if jflow = 200019 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100019 then jflow &lt;- 0
        if jflow = 0 then
            let mutable index : int = 0
            while jflow = 0 &amp;&amp; (index &lt; size) do
                if this.tsUtil.compareTo(this.ANIMATION_NAMES.[index], animationName) = 0 then
                    jret &lt;- this.ANIMATION_NAMES.[index]
                    jflow &lt;- 1
                if jflow = 200020 then jflow &lt;- 0
                if jflow = 0 then index &lt;- index + 1
            if jflow = 100020 then jflow &lt;- 0
            if jflow = 0 then
                raise ((new JRuntimeException(animationName)))
        jret
    
    override this.setAnimation(animationName: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        let mutable size : int = this.ANIMATION_NAMES.Length
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            if (JR.sameString(this.ANIMATION_NAMES.[index], animationName)) then
                if this.animation &lt;&gt; index then
                    this.animation &lt;- index
                    jret &lt;- true
                    jflow &lt;- 1
                elif this.ANIMATION_NAMES.Length = 1 then
                    jret &lt;- true
                    jflow &lt;- 1
                else
                    jret &lt;- false
                    jflow &lt;- 1
            if jflow = 200021 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100021 then jflow &lt;- 0
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory =
    inherit GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone then
            </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory) as this =
        { inherit GDObjectFactory() }
        then
            this.jouter &lt;- jouter
    
    override this.get(width: int, height: int, name: string) : GDObject =
        (new </xsl:text><xsl:value-of select="$name7"/><xsl:text>(this.jouter, width, height, name))


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name8"/><xsl:text> =
    inherit GDObject
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable tsUtil : TsUtil
    [&lt;DefaultValue(false)&gt;] val mutable ANIMATION_NAMES : string[]
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name8"/><xsl:text>.jclinitDone then
            </xsl:text><xsl:value-of select="$name8"/><xsl:text>.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name8"/><xsl:text>.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_</xsl:text><xsl:value-of select="$name8"/><xsl:text>() : unit =
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.tsUtil &lt;- TsUtil.getInstance()
        this.ANIMATION_NAMES &lt;- ([|  |] : string[])
        ()
    
    override this.reset() : unit =
        this.initialVariables.reset()
        ()
    
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, width: int, height: int, name: string) as this =
        { inherit GDObject(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE) }
        then
            this.jouter &lt;- jouter
            this.jfields_</xsl:text><xsl:value-of select="$name8"/><xsl:text>()
    
    override this.getAnimationFromIndex(index: int) : string =
        this.stringUtil.EMPTY_STRING
    
    override this.getAnimation(animationName: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof&lt;string&gt;
        let mutable size : int = this.ANIMATION_NAMES.Length
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            if (JR.sameString(this.ANIMATION_NAMES.[index], animationName)) then
                jret &lt;- this.ANIMATION_NAMES.[index]
                jflow &lt;- 1
            if jflow = 200022 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100022 then jflow &lt;- 0
        if jflow = 0 then
            let mutable index : int = 0
            while jflow = 0 &amp;&amp; (index &lt; size) do
                if this.tsUtil.compareTo(this.ANIMATION_NAMES.[index], animationName) = 0 then
                    jret &lt;- this.ANIMATION_NAMES.[index]
                    jflow &lt;- 1
                if jflow = 200023 then jflow &lt;- 0
                if jflow = 0 then index &lt;- index + 1
            if jflow = 100023 then jflow &lt;- 0
            if jflow = 0 then
                raise ((new JRuntimeException(animationName)))
        jret
    
    override this.setAnimation(animationName: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        let mutable size : int = this.ANIMATION_NAMES.Length
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            if (JR.sameString(this.ANIMATION_NAMES.[index], animationName)) then
                if this.animation &lt;&gt; index then
                    this.animation &lt;- index
                    jret &lt;- true
                    jflow &lt;- 1
                elif this.ANIMATION_NAMES.Length = 1 then
                    jret &lt;- true
                    jflow &lt;- 1
                else
                    jret &lt;- false
                    jflow &lt;- 1
            if jflow = 200024 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100024 then jflow &lt;- 0
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory =
    inherit GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone then
            </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory) as this =
        { inherit GDObjectFactory() }
        then
            this.jouter &lt;- jouter
    
    override this.get(width: int, height: int, name: string) : GDObject =
        (new </xsl:text><xsl:value-of select="$name8"/><xsl:text>(this.jouter, width, height, name))


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name9"/><xsl:text> =
    inherit GDObject
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable tsUtil : TsUtil
    [&lt;DefaultValue(false)&gt;] val mutable ANIMATION_NAMES : string[]
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name9"/><xsl:text>.jclinitDone then
            </xsl:text><xsl:value-of select="$name9"/><xsl:text>.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name9"/><xsl:text>.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_</xsl:text><xsl:value-of select="$name9"/><xsl:text>() : unit =
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.tsUtil &lt;- TsUtil.getInstance()
        this.ANIMATION_NAMES &lt;- ([|  |] : string[])
        ()
    
    override this.reset() : unit =
        this.initialVariables.reset()
        ()
    
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, width: int, height: int, name: string) as this =
        { inherit GDObject(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE) }
        then
            this.jouter &lt;- jouter
            this.jfields_</xsl:text><xsl:value-of select="$name9"/><xsl:text>()
    
    override this.getAnimationFromIndex(index: int) : string =
        this.stringUtil.EMPTY_STRING
    
    override this.getAnimation(animationName: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof&lt;string&gt;
        let mutable size : int = this.ANIMATION_NAMES.Length
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            if (JR.sameString(this.ANIMATION_NAMES.[index], animationName)) then
                jret &lt;- this.ANIMATION_NAMES.[index]
                jflow &lt;- 1
            if jflow = 200025 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100025 then jflow &lt;- 0
        if jflow = 0 then
            let mutable index : int = 0
            while jflow = 0 &amp;&amp; (index &lt; size) do
                if this.tsUtil.compareTo(this.ANIMATION_NAMES.[index], animationName) = 0 then
                    jret &lt;- this.ANIMATION_NAMES.[index]
                    jflow &lt;- 1
                if jflow = 200026 then jflow &lt;- 0
                if jflow = 0 then index &lt;- index + 1
            if jflow = 100026 then jflow &lt;- 0
            if jflow = 0 then
                raise ((new JRuntimeException(animationName)))
        jret
    
    override this.setAnimation(animationName: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        let mutable size : int = this.ANIMATION_NAMES.Length
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            if (JR.sameString(this.ANIMATION_NAMES.[index], animationName)) then
                if this.animation &lt;&gt; index then
                    this.animation &lt;- index
                    jret &lt;- true
                    jflow &lt;- 1
                elif this.ANIMATION_NAMES.Length = 1 then
                    jret &lt;- true
                    jflow &lt;- 1
                else
                    jret &lt;- false
                    jflow &lt;- 1
            if jflow = 200027 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100027 then jflow &lt;- 0
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory =
    inherit GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone then
            </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory) as this =
        { inherit GDObjectFactory() }
        then
            this.jouter &lt;- jouter
    
    override this.get(width: int, height: int, name: string) : GDObject =
        (new </xsl:text><xsl:value-of select="$name9"/><xsl:text>(this.jouter, width, height, name))


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name10"/><xsl:text> =
    inherit GDObject
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable tsUtil : TsUtil
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name10"/><xsl:text>.jclinitDone then
            </xsl:text><xsl:value-of select="$name10"/><xsl:text>.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name10"/><xsl:text>.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_</xsl:text><xsl:value-of select="$name10"/><xsl:text>() : unit =
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.tsUtil &lt;- TsUtil.getInstance()
        ()
    
    override this.reset() : unit =
        this.initialVariables.reset()
        ()
    
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, width: int, height: int, name: string) as this =
        { inherit GDObject(width, height, name, StringUtil.getInstance().EMPTY_STRING) }
        then
            this.jouter &lt;- jouter
            this.jfields_</xsl:text><xsl:value-of select="$name10"/><xsl:text>()


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory =
    inherit GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone then
            </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory) as this =
        { inherit GDObjectFactory() }
        then
            this.jouter &lt;- jouter
    
    override this.get(width: int, height: int, name: string) : GDObject =
        (new </xsl:text><xsl:value-of select="$name10"/><xsl:text>(this.jouter, width, height, name))


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name11"/><xsl:text> =
    inherit GDObject
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable tsUtil : TsUtil
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name11"/><xsl:text>.jclinitDone then
            </xsl:text><xsl:value-of select="$name11"/><xsl:text>.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name11"/><xsl:text>.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_</xsl:text><xsl:value-of select="$name11"/><xsl:text>() : unit =
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.tsUtil &lt;- TsUtil.getInstance()
        ()
    
    override this.reset() : unit =
        this.initialVariables.reset()
        ()
    
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, width: int, height: int, name: string) as this =
        { inherit GDObject(width, height, name, StringUtil.getInstance().EMPTY_STRING) }
        then
            this.jouter &lt;- jouter
            this.jfields_</xsl:text><xsl:value-of select="$name11"/><xsl:text>()


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory =
    inherit GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone then
            </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory) as this =
        { inherit GDObjectFactory() }
        then
            this.jouter &lt;- jouter
    
    override this.get(width: int, height: int, name: string) : GDObject =
        (new </xsl:text><xsl:value-of select="$name11"/><xsl:text>(this.jouter, width, height, name))


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name12"/><xsl:text> =
    inherit GDObject
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable tsUtil : TsUtil
    [&lt;DefaultValue(false)&gt;] val mutable ANIMATION_NAMES : string[]
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name12"/><xsl:text>.jclinitDone then
            </xsl:text><xsl:value-of select="$name12"/><xsl:text>.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name12"/><xsl:text>.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_</xsl:text><xsl:value-of select="$name12"/><xsl:text>() : unit =
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.tsUtil &lt;- TsUtil.getInstance()
        this.ANIMATION_NAMES &lt;- ([|  |] : string[])
        ()
    
    override this.reset() : unit =
        this.initialVariables.reset()
        ()
    
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, width: int, height: int, name: string) as this =
        { inherit GDObject(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE) }
        then
            this.jouter &lt;- jouter
            this.jfields_</xsl:text><xsl:value-of select="$name12"/><xsl:text>()
    
    override this.getAnimationFromIndex(index: int) : string =
        this.stringUtil.EMPTY_STRING
    
    override this.getAnimation(animationName: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof&lt;string&gt;
        let mutable size : int = this.ANIMATION_NAMES.Length
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            if (JR.sameString(this.ANIMATION_NAMES.[index], animationName)) then
                jret &lt;- this.ANIMATION_NAMES.[index]
                jflow &lt;- 1
            if jflow = 200028 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100028 then jflow &lt;- 0
        if jflow = 0 then
            let mutable index : int = 0
            while jflow = 0 &amp;&amp; (index &lt; size) do
                if this.tsUtil.compareTo(this.ANIMATION_NAMES.[index], animationName) = 0 then
                    jret &lt;- this.ANIMATION_NAMES.[index]
                    jflow &lt;- 1
                if jflow = 200029 then jflow &lt;- 0
                if jflow = 0 then index &lt;- index + 1
            if jflow = 100029 then jflow &lt;- 0
            if jflow = 0 then
                raise ((new JRuntimeException(animationName)))
        jret
    
    override this.setAnimation(animationName: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        let mutable size : int = this.ANIMATION_NAMES.Length
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            if (JR.sameString(this.ANIMATION_NAMES.[index], animationName)) then
                if this.animation &lt;&gt; index then
                    this.animation &lt;- index
                    jret &lt;- true
                    jflow &lt;- 1
                elif this.ANIMATION_NAMES.Length = 1 then
                    jret &lt;- true
                    jflow &lt;- 1
                else
                    jret &lt;- false
                    jflow &lt;- 1
            if jflow = 200030 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100030 then jflow &lt;- 0
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory =
    inherit GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone then
            </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory) as this =
        { inherit GDObjectFactory() }
        then
            this.jouter &lt;- jouter
    
    override this.get(width: int, height: int, name: string) : GDObject =
        (new </xsl:text><xsl:value-of select="$name12"/><xsl:text>(this.jouter, width, height, name))


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name13"/><xsl:text> =
    inherit GDObject
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable tsUtil : TsUtil
    [&lt;DefaultValue(false)&gt;] val mutable ANIMATION_NAMES : string[]
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name13"/><xsl:text>.jclinitDone then
            </xsl:text><xsl:value-of select="$name13"/><xsl:text>.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name13"/><xsl:text>.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_</xsl:text><xsl:value-of select="$name13"/><xsl:text>() : unit =
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.tsUtil &lt;- TsUtil.getInstance()
        this.ANIMATION_NAMES &lt;- ([|  |] : string[])
        ()
    
    override this.reset() : unit =
        this.initialVariables.reset()
        ()
    
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, width: int, height: int, name: string) as this =
        { inherit GDObject(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE) }
        then
            this.jouter &lt;- jouter
            this.jfields_</xsl:text><xsl:value-of select="$name13"/><xsl:text>()
    
    override this.getAnimationFromIndex(index: int) : string =
        this.stringUtil.EMPTY_STRING
    
    override this.getAnimation(animationName: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof&lt;string&gt;
        let mutable size : int = this.ANIMATION_NAMES.Length
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            if (JR.sameString(this.ANIMATION_NAMES.[index], animationName)) then
                jret &lt;- this.ANIMATION_NAMES.[index]
                jflow &lt;- 1
            if jflow = 200031 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100031 then jflow &lt;- 0
        if jflow = 0 then
            let mutable index : int = 0
            while jflow = 0 &amp;&amp; (index &lt; size) do
                if this.tsUtil.compareTo(this.ANIMATION_NAMES.[index], animationName) = 0 then
                    jret &lt;- this.ANIMATION_NAMES.[index]
                    jflow &lt;- 1
                if jflow = 200032 then jflow &lt;- 0
                if jflow = 0 then index &lt;- index + 1
            if jflow = 100032 then jflow &lt;- 0
            if jflow = 0 then
                raise ((new JRuntimeException(animationName)))
        jret
    
    override this.setAnimation(animationName: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        let mutable size : int = this.ANIMATION_NAMES.Length
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            if (JR.sameString(this.ANIMATION_NAMES.[index], animationName)) then
                if this.animation &lt;&gt; index then
                    this.animation &lt;- index
                    jret &lt;- true
                    jflow &lt;- 1
                elif this.ANIMATION_NAMES.Length = 1 then
                    jret &lt;- true
                    jflow &lt;- 1
                else
                    jret &lt;- false
                    jflow &lt;- 1
            if jflow = 200033 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100033 then jflow &lt;- 0
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory =
    inherit GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone then
            </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory) as this =
        { inherit GDObjectFactory() }
        then
            this.jouter &lt;- jouter
    
    override this.get(width: int, height: int, name: string) : GDObject =
        (new </xsl:text><xsl:value-of select="$name13"/><xsl:text>(this.jouter, width, height, name))


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name14"/><xsl:text> =
    inherit GDObject
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable tsUtil : TsUtil
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name14"/><xsl:text>.jclinitDone then
            </xsl:text><xsl:value-of select="$name14"/><xsl:text>.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name14"/><xsl:text>.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_</xsl:text><xsl:value-of select="$name14"/><xsl:text>() : unit =
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.tsUtil &lt;- TsUtil.getInstance()
        ()
    
    override this.reset() : unit =
        this.initialVariables.reset()
        ()
    
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, width: int, height: int, name: string) as this =
        { inherit GDObject(width, height, name, StringUtil.getInstance().EMPTY_STRING) }
        then
            this.jouter &lt;- jouter
            this.jfields_</xsl:text><xsl:value-of select="$name14"/><xsl:text>()


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory =
    inherit GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone then
            </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory) as this =
        { inherit GDObjectFactory() }
        then
            this.jouter &lt;- jouter
    
    override this.get(width: int, height: int, name: string) : GDObject =
        (new </xsl:text><xsl:value-of select="$name14"/><xsl:text>(this.jouter, width, height, name))


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name15"/><xsl:text> =
    inherit GDObject
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable tsUtil : TsUtil
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name15"/><xsl:text>.jclinitDone then
            </xsl:text><xsl:value-of select="$name15"/><xsl:text>.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name15"/><xsl:text>.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_</xsl:text><xsl:value-of select="$name15"/><xsl:text>() : unit =
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.tsUtil &lt;- TsUtil.getInstance()
        ()
    
    override this.reset() : unit =
        this.initialVariables.reset()
        ()
    
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, width: int, height: int, name: string) as this =
        { inherit GDObject(width, height, name, StringUtil.getInstance().EMPTY_STRING) }
        then
            this.jouter &lt;- jouter
            this.jfields_</xsl:text><xsl:value-of select="$name15"/><xsl:text>()


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory =
    inherit GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone then
            </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory) as this =
        { inherit GDObjectFactory() }
        then
            this.jouter &lt;- jouter
    
    override this.get(width: int, height: int, name: string) : GDObject =
        (new </xsl:text><xsl:value-of select="$name15"/><xsl:text>(this.jouter, width, height, name))


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name16"/><xsl:text> =
    inherit GDObject
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable tsUtil : TsUtil
    [&lt;DefaultValue(false)&gt;] val mutable ANIMATION_NAMES : string[]
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name16"/><xsl:text>.jclinitDone then
            </xsl:text><xsl:value-of select="$name16"/><xsl:text>.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name16"/><xsl:text>.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_</xsl:text><xsl:value-of select="$name16"/><xsl:text>() : unit =
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.tsUtil &lt;- TsUtil.getInstance()
        this.ANIMATION_NAMES &lt;- ([|  |] : string[])
        ()
    
    override this.reset() : unit =
        this.initialVariables.reset()
        ()
    
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, width: int, height: int, name: string) as this =
        { inherit GDObject(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE) }
        then
            this.jouter &lt;- jouter
            this.jfields_</xsl:text><xsl:value-of select="$name16"/><xsl:text>()
    
    override this.getAnimationFromIndex(index: int) : string =
        this.stringUtil.EMPTY_STRING
    
    override this.getAnimation(animationName: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof&lt;string&gt;
        let mutable size : int = this.ANIMATION_NAMES.Length
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            if (JR.sameString(this.ANIMATION_NAMES.[index], animationName)) then
                jret &lt;- this.ANIMATION_NAMES.[index]
                jflow &lt;- 1
            if jflow = 200034 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100034 then jflow &lt;- 0
        if jflow = 0 then
            let mutable index : int = 0
            while jflow = 0 &amp;&amp; (index &lt; size) do
                if this.tsUtil.compareTo(this.ANIMATION_NAMES.[index], animationName) = 0 then
                    jret &lt;- this.ANIMATION_NAMES.[index]
                    jflow &lt;- 1
                if jflow = 200035 then jflow &lt;- 0
                if jflow = 0 then index &lt;- index + 1
            if jflow = 100035 then jflow &lt;- 0
            if jflow = 0 then
                raise ((new JRuntimeException(animationName)))
        jret
    
    override this.setAnimation(animationName: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        let mutable size : int = this.ANIMATION_NAMES.Length
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            if (JR.sameString(this.ANIMATION_NAMES.[index], animationName)) then
                if this.animation &lt;&gt; index then
                    this.animation &lt;- index
                    jret &lt;- true
                    jflow &lt;- 1
                elif this.ANIMATION_NAMES.Length = 1 then
                    jret &lt;- true
                    jflow &lt;- 1
                else
                    jret &lt;- false
                    jflow &lt;- 1
            if jflow = 200036 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100036 then jflow &lt;- 0
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory =
    inherit GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone then
            </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory) as this =
        { inherit GDObjectFactory() }
        then
            this.jouter &lt;- jouter
    
    override this.get(width: int, height: int, name: string) : GDObject =
        (new </xsl:text><xsl:value-of select="$name16"/><xsl:text>(this.jouter, width, height, name))


</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *objectsGroupsAsString=,
 *)

[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory =
    [&lt;DefaultValue(false)&gt;] val mutable logUtil : LogUtil
    [&lt;DefaultValue(false)&gt;] val mutable commonStrings : CommonStrings
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    [&lt;DefaultValue(false)&gt;] val mutable basicColorUtil : BasicColorUtil
    [&lt;DefaultValue(false)&gt;] val mutable gdBehaviorUtil : GDBehaviorUtil
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory : GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory : GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory : GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory : GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory : GDObjectFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.jcell_instance) and set (jvalue: obj) = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.jclinitDone then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.jclinitDone &lt;- true
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.jclinitBody()
    static member private jclinitBody() : unit =
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    member this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory() : unit =
        this.logUtil &lt;- LogUtil.getInstance()
        this.commonStrings &lt;- CommonStrings.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.pointFactory &lt;- PointFactory.getInstance()
        this.basicColorUtil &lt;- BasicColorUtil.getInstance()
        this.gdBehaviorUtil &lt;- GDBehaviorUtil.getInstance_jstatic()
        this.gdUtil &lt;- GDUtil.getInstance()
        this.gameGlobals &lt;- GDGameGlobals.getInstance()
        this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory &lt;- (new </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory(this))
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory &lt;- (new </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory(this))
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory &lt;- (new </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory(this))
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory &lt;- (new </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory(this))
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory &lt;- (new </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory(this))
        ()
    
    static member getInstanceOrCreate() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory =
        if (JR.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory())
        (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    
    static member getInstance() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory =
        (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    
    new () as this =
        {  }
        then
            this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory()
            this.jctor1()
    member this.jctor1() : unit =
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        ()


[&lt;AllowNullLiteral&gt;]
type Enemy =
    inherit GDObject
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable tsUtil : TsUtil
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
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
    
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, width: int, height: int, name: string, type_: string) as this =
        { inherit GDObject(width, height, name, type_) }
        then
            this.jouter &lt;- jouter
            this.jfields_Enemy()
    
    override this.reset() : unit =
        this.initialVariables.reset()
        ()


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name1"/><xsl:text> =
    inherit GDObject
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable tsUtil : TsUtil
    [&lt;DefaultValue(false)&gt;] val mutable ANIMATION_NAMES : string[]
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name1"/><xsl:text>.jclinitDone then
            </xsl:text><xsl:value-of select="$name1"/><xsl:text>.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name1"/><xsl:text>.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_</xsl:text><xsl:value-of select="$name1"/><xsl:text>() : unit =
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.tsUtil &lt;- TsUtil.getInstance()
        this.ANIMATION_NAMES &lt;- ([|  |] : string[])
        ()
    
    override this.reset() : unit =
        this.initialVariables.reset()
        ()
    
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, width: int, height: int, name: string) as this =
        { inherit GDObject(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE) }
        then
            this.jouter &lt;- jouter
            this.jfields_</xsl:text><xsl:value-of select="$name1"/><xsl:text>()
    
    override this.getAnimationFromIndex(index: int) : string =
        this.stringUtil.EMPTY_STRING
    
    override this.getAnimation(animationName: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof&lt;string&gt;
        let mutable size : int = this.ANIMATION_NAMES.Length
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            if (JR.sameString(this.ANIMATION_NAMES.[index], animationName)) then
                jret &lt;- this.ANIMATION_NAMES.[index]
                jflow &lt;- 1
            if jflow = 200001 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100001 then jflow &lt;- 0
        if jflow = 0 then
            let mutable index : int = 0
            while jflow = 0 &amp;&amp; (index &lt; size) do
                if this.tsUtil.compareTo(this.ANIMATION_NAMES.[index], animationName) = 0 then
                    jret &lt;- this.ANIMATION_NAMES.[index]
                    jflow &lt;- 1
                if jflow = 200002 then jflow &lt;- 0
                if jflow = 0 then index &lt;- index + 1
            if jflow = 100002 then jflow &lt;- 0
            if jflow = 0 then
                raise ((new JRuntimeException(animationName)))
        jret
    
    override this.setAnimation(animationName: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        let mutable size : int = this.ANIMATION_NAMES.Length
        let mutable index : int = 0
        while jflow = 0 &amp;&amp; (index &lt; size) do
            if (JR.sameString(this.ANIMATION_NAMES.[index], animationName)) then
                if this.animation &lt;&gt; index then
                    this.animation &lt;- index
                    jret &lt;- true
                    jflow &lt;- 1
                elif this.ANIMATION_NAMES.Length = 1 then
                    jret &lt;- true
                    jflow &lt;- 1
                else
                    jret &lt;- false
                    jflow &lt;- 1
            if jflow = 200003 then jflow &lt;- 0
            if jflow = 0 then index &lt;- index + 1
        if jflow = 100003 then jflow &lt;- 0
        if jflow = 0 then
            jret &lt;- false
            jflow &lt;- 1
        jret


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory =
    inherit GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone then
            </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory) as this =
        { inherit GDObjectFactory() }
        then
            this.jouter &lt;- jouter
    
    override this.get(width: int, height: int, name: string) : GDObject =
        (new </xsl:text><xsl:value-of select="$name1"/><xsl:text>(this.jouter, width, height, name))


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name2"/><xsl:text> =
    inherit GDObject
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable tsUtil : TsUtil
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name2"/><xsl:text>.jclinitDone then
            </xsl:text><xsl:value-of select="$name2"/><xsl:text>.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name2"/><xsl:text>.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_</xsl:text><xsl:value-of select="$name2"/><xsl:text>() : unit =
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.tsUtil &lt;- TsUtil.getInstance()
        ()
    
    override this.reset() : unit =
        this.initialVariables.reset()
        ()
    
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, width: int, height: int, name: string) as this =
        { inherit GDObject(width, height, name, StringUtil.getInstance().EMPTY_STRING) }
        then
            this.jouter &lt;- jouter
            this.jfields_</xsl:text><xsl:value-of select="$name2"/><xsl:text>()


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory =
    inherit GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone then
            </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory) as this =
        { inherit GDObjectFactory() }
        then
            this.jouter &lt;- jouter
    
    override this.get(width: int, height: int, name: string) : GDObject =
        (new </xsl:text><xsl:value-of select="$name2"/><xsl:text>(this.jouter, width, height, name))


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name3"/><xsl:text> =
    inherit GDObject
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable tsUtil : TsUtil
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name3"/><xsl:text>.jclinitDone then
            </xsl:text><xsl:value-of select="$name3"/><xsl:text>.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name3"/><xsl:text>.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_</xsl:text><xsl:value-of select="$name3"/><xsl:text>() : unit =
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.tsUtil &lt;- TsUtil.getInstance()
        ()
    
    override this.reset() : unit =
        this.initialVariables.reset()
        ()
    
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, width: int, height: int, name: string) as this =
        { inherit GDObject(width, height, name, StringUtil.getInstance().EMPTY_STRING) }
        then
            this.jouter &lt;- jouter
            this.jfields_</xsl:text><xsl:value-of select="$name3"/><xsl:text>()


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory =
    inherit GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone then
            </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory) as this =
        { inherit GDObjectFactory() }
        then
            this.jouter &lt;- jouter
    
    override this.get(width: int, height: int, name: string) : GDObject =
        (new </xsl:text><xsl:value-of select="$name3"/><xsl:text>(this.jouter, width, height, name))


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name4"/><xsl:text> =
    inherit GDObject
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable tsUtil : TsUtil
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name4"/><xsl:text>.jclinitDone then
            </xsl:text><xsl:value-of select="$name4"/><xsl:text>.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name4"/><xsl:text>.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_</xsl:text><xsl:value-of select="$name4"/><xsl:text>() : unit =
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.tsUtil &lt;- TsUtil.getInstance()
        ()
    
    override this.reset() : unit =
        this.initialVariables.reset()
        ()
    
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, width: int, height: int, name: string) as this =
        { inherit GDObject(width, height, name, StringUtil.getInstance().EMPTY_STRING) }
        then
            this.jouter &lt;- jouter
            this.jfields_</xsl:text><xsl:value-of select="$name4"/><xsl:text>()


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory =
    inherit GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone then
            </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory) as this =
        { inherit GDObjectFactory() }
        then
            this.jouter &lt;- jouter
    
    override this.get(width: int, height: int, name: string) : GDObject =
        (new </xsl:text><xsl:value-of select="$name4"/><xsl:text>(this.jouter, width, height, name))


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name5"/><xsl:text> =
    inherit GDObject
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable tsUtil : TsUtil
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name5"/><xsl:text>.jclinitDone then
            </xsl:text><xsl:value-of select="$name5"/><xsl:text>.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name5"/><xsl:text>.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_</xsl:text><xsl:value-of select="$name5"/><xsl:text>() : unit =
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.tsUtil &lt;- TsUtil.getInstance()
        ()
    
    override this.reset() : unit =
        this.initialVariables.reset()
        ()
    
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, width: int, height: int, name: string) as this =
        { inherit GDObject(width, height, name, StringUtil.getInstance().EMPTY_STRING) }
        then
            this.jouter &lt;- jouter
            this.jfields_</xsl:text><xsl:value-of select="$name5"/><xsl:text>()


[&lt;AllowNullLiteral&gt;]
type </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory =
    inherit GDObjectFactory
    [&lt;DefaultValue(false)&gt;] val mutable jouter : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone then
            </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory.jclinitDone &lt;- true
            </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new (jouter: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory) as this =
        { inherit GDObjectFactory() }
        then
            this.jouter &lt;- jouter
    
    override this.get(width: int, height: int, name: string) : GDObject =
        (new </xsl:text><xsl:value-of select="$name5"/><xsl:text>(this.jouter, width, height, name))


</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name1" select="$scene/objects[1]/name"/>
<xsl:variable name="name2" select="$scene/objects[2]/name"/>
<xsl:variable name="name3" select="$scene/objects[3]/name"/>
<xsl:variable name="name4" select="$scene/objects[4]/name"/>
<xsl:variable name="name5" select="$scene/objects[5]/name"/>
<xsl:variable name="name6" select="$scene/objects[6]/name"/>
<xsl:variable name="name7" select="$scene/objects[7]/name"/>
<xsl:variable name="name8" select="$scene/objects[8]/name"/>
<xsl:variable name="name9" select="$scene/objects[9]/name"/>
<xsl:variable name="name10" select="$scene/objects[10]/name"/>
<xsl:variable name="name11" select="$scene/objects[11]/name"/>
<xsl:variable name="name12" select="$scene/objects[12]/name"/>
<xsl:variable name="name13" select="$scene/objects[13]/name"/>
<xsl:variable name="name14" select="$scene/objects[14]/name"/>
<xsl:variable name="name15" select="$scene/objects[15]/name"/>
<xsl:variable name="name16" select="$scene/objects[16]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
