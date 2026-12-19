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
<xsl:for-each select="$externals[last()]/instances[position()=$instance+1]">
<xsl:variable name="z"><xsl:choose>
<xsl:when test="contains(layer,'Below') or contains(layer,'touch')"><xsl:value-of select="zOrder"/></xsl:when>
<xsl:when test="not(string(layer)) or contains(layer,'Base Layer')"><xsl:value-of select="zOrder+200"/></xsl:when>
<xsl:when test="contains(layer,'Above')"><xsl:value-of select="zOrder+400"/></xsl:when>
<xsl:when test="contains(layer,'Overlay') or contains(layer,'UI') or contains(layer,'gui')"><xsl:value-of select="zOrder+600"/></xsl:when>
<xsl:when test="contains(layer,'Top')"><xsl:value-of select="zOrder+800"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unknown instance layer</xsl:message></xsl:otherwise>
</xsl:choose></xsl:variable>
<xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *externalLayouts - externalLayoutsGDNodes
 *)

[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance =
    [&lt;DefaultValue(false)&gt;] val mutable logUtil : LogUtil
    [&lt;DefaultValue(false)&gt;] val mutable commonStrings : CommonStrings
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable nullUtil : NullUtil
    [&lt;DefaultValue(false)&gt;] val mutable arrayUtil : ArrayUtil
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdObjectsFactory : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.jcell_instance) and set (jvalue: obj) = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.jclinitDone then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.jclinitDone &lt;- true
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.jclinitBody()
    static member private jclinitBody() : unit =
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    member this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance() : unit =
        this.logUtil &lt;- LogUtil.getInstance()
        this.commonStrings &lt;- CommonStrings.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.nullUtil &lt;- NullUtil.getInstance()
        this.arrayUtil &lt;- ArrayUtil.getInstance()
        this.gdUtil &lt;- GDUtil.getInstance()
        this.gameGlobals &lt;- GDGameGlobals.getInstance()
        this.globals &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        this.gdObjectsFactory &lt;- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstance()
        ()
    
    static member getInstance() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance =
        if (JR.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.instance &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance())
        (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)
    
    new () as this =
        {  }
        then
            this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance()
    
    abstract init : imageResources: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources * resources: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources -&gt; unit
    default this.init(imageResources: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, resources: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources) : unit =
        try
            let mutable scale : float32 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
            let mutable scaleLayout : int = 1
            let mutable scaleTouchButtons : float32 = </xsl:text><xsl:choose><xsl:when test="$index=1"><xsl:text>GDConfig.getInstance().getGameScale(</xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text>f, </xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text>f, </xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>f)</xsl:text></xsl:when><xsl:otherwise>1.0f</xsl:otherwise></xsl:choose><xsl:text>
            let mutable baseLayerScale : float32 = scale
            let mutable abToGBUtil : ABToGBUtil = ABToGBUtil.getInstance()
            let mutable allBinaryGameLayerManager : AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
            if true then
</xsl:text><xsl:choose><xsl:when test="number(width)!=0 and number(height)!=0"><xsl:text>                let mutable width : int = </xsl:text><xsl:value-of select="width"/><xsl:text>
                let mutable height : int = </xsl:text><xsl:value-of select="height"/><xsl:text>
</xsl:text></xsl:when><xsl:otherwise><xsl:text>                let mutable width : int = imageResources.</xsl:text><xsl:value-of select="name"/><xsl:text>Rectangle.getWidth()
                let mutable height : int = imageResources.</xsl:text><xsl:value-of select="name"/><xsl:text>Rectangle.getHeight()
</xsl:text></xsl:otherwise></xsl:choose><xsl:text>                let mutable customScale : float32 = 1.0f
                let mutable tempX : float32 = float32 (</xsl:text><xsl:choose><xsl:when test="x &lt; 0 and floor(x)=x"><xsl:text>float32 (</xsl:text><xsl:value-of select="x"/><xsl:text>)</xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text><xsl:value-of select="format-number(x,'0.0######')"/><xsl:text>f</xsl:text></xsl:otherwise></xsl:choose><xsl:text>) * baseLayerScale
                let mutable tempY : float32 = float32 (</xsl:text><xsl:choose><xsl:when test="y &lt; 0 and floor(y)=y"><xsl:text>float32 (</xsl:text><xsl:value-of select="y"/><xsl:text>)</xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text><xsl:value-of select="format-number(y,'0.0######')"/><xsl:text>f</xsl:text></xsl:otherwise></xsl:choose><xsl:text>) * baseLayerScale
                let mutable </xsl:text><xsl:value-of select="name"/><xsl:text>X : int = JR.d2i(float (tempX))
                let mutable </xsl:text><xsl:value-of select="name"/><xsl:text>Y : int = JR.d2i(float (tempY))
                if (JR.same(this.globals.</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList.objectArray, this.nullUtil.NULL_OBJECT_ARRAY)) then
                    this.globals.</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList.ensureCapacity(1)
                let mutable </xsl:text><xsl:value-of select="name"/><xsl:text> : </xsl:text><xsl:value-of select="name"/><xsl:text> = (box (this.gdObjectsFactory.</xsl:text><xsl:value-of select="name"/><xsl:text>GDObjectFactory.get(width, height, this.globals.</xsl:text><xsl:value-of select="translate(name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_OBJECT_NAME)) :?&gt; </xsl:text><xsl:value-of select="name"/><xsl:text>)
                </xsl:text><xsl:value-of select="name"/><xsl:text>.set(StringUtil.getInstance().EMPTY_STRING, </xsl:text><xsl:value-of select="name"/><xsl:text>X, </xsl:text><xsl:value-of select="name"/><xsl:text>Y, </xsl:text><xsl:value-of select="$z"/><xsl:text>)
                </xsl:text><xsl:value-of select="name"/><xsl:text>.customScale &lt;- customScale
                let mutable index : int = this.globals.</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList.size()
                let mutable stringBuilder : StringMaker = (new StringMaker())
                let mutable </xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer : GDGameLayer = resources.</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerFactory.create(</xsl:text><xsl:value-of select="$index"/><xsl:text>, stringBuilder.append(this.globals.</xsl:text><xsl:value-of select="translate(name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index).ToString(), </xsl:text><xsl:value-of select="name"/><xsl:text>, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
                </xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                ignore (this.globals.</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer))
                ignore (this.globals.</xsl:text><xsl:value-of select="name"/><xsl:text>GDInstanceGDGameLayerList.add(</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer))
                </xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                allBinaryGameLayerManager.insert(</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer)
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            | _ -&gt; reraise ()


</xsl:text></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
