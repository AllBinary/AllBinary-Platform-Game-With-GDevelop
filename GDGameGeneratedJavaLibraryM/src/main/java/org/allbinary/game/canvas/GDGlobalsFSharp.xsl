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
 *game
 *)

[&lt;AllowNullLiteral&gt;]
type GDGameGlobals =
    inherit GDGlobals
    [&lt;DefaultValue(false)&gt;] val mutable logUtil : LogUtil
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable basicColorUtil : BasicColorUtil
    [&lt;DefaultValue(false)&gt;] val mutable smallBasicColorCacheFactory : SmallBasicColorCacheFactory
    [&lt;DefaultValue(false)&gt;] val mutable gameLayerStrings : GDGameLayerStrings
    [&lt;DefaultValue(false)&gt;] val mutable highScoresHelper : HighScoresHelperBase
</xsl:text>
<xsl:for-each select="$nodes"><xsl:text>    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:choose><xsl:when test="self::parameters">PARAM_NODE_</xsl:when><xsl:otherwise>NODE_</xsl:otherwise></xsl:choose><xsl:value-of select="number(substring(generate-id(),2)) - 65536"/><xsl:text> : int
</xsl:text></xsl:for-each>
<xsl:text>    [&lt;DefaultValue(false)&gt;] val mutable MAX_NODES : int
    [&lt;DefaultValue(false)&gt;] val mutable nodeArray : GDNode[]
    [&lt;DefaultValue(false)&gt;] val mutable channelSoundArray : BasicArrayList[]
    [&lt;DefaultValue(false)&gt;] val mutable SPRITE : string
    [&lt;DefaultValue(false)&gt;] val mutable TEXTOBJECT__TEXT : string
    [&lt;DefaultValue(false)&gt;] val mutable eventListenerInterfaceLastPoint : GDMotionGestureEventListener
    [&lt;DefaultValue(false)&gt;] val mutable scoreLong : int64
    [&lt;DefaultValue(false)&gt;] val mutable difficultyNominator : int
    [&lt;DefaultValue(false)&gt;] val mutable defaultDenominator : int
    [&lt;DefaultValue(false)&gt;] val mutable controlsTimeoutTime : int64
    [&lt;DefaultValue(false)&gt;] val mutable player_hold_num0_key : string
    [&lt;DefaultValue(false)&gt;] val mutable player_turnright_key : string
    [&lt;DefaultValue(false)&gt;] val mutable player_turnleft_key : string
    [&lt;DefaultValue(false)&gt;] val mutable tempGameLayerArray : GDGameLayer[]
    [&lt;DefaultValue(false)&gt;] val mutable creationIndex : int[]
    [&lt;DefaultValue(false)&gt;] val mutable layerManagerEventListener : LayerManagerEventListener
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : GDGameGlobals
    static member instance with get() : GDGameGlobals = (GDGameGlobals.jclinit(); GDGameGlobals.jcell_instance) and set (jvalue: GDGameGlobals) = (GDGameGlobals.jclinit(); GDGameGlobals.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameGlobals.jclinitDone then
            GDGameGlobals.jclinitDone &lt;- true
            GDGameGlobals.jclinitBody()
    static member private jclinitBody() : unit =
        GDGameGlobals.jcell_instance &lt;- (new GDGameGlobals())
        ()
    member this.jfields_GDGameGlobals() : unit =
        this.logUtil &lt;- LogUtil.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.basicColorUtil &lt;- BasicColorUtil.getInstance()
        this.smallBasicColorCacheFactory &lt;- SmallBasicColorCacheFactory.getInstance()
        this.gameLayerStrings &lt;- GDGameLayerStrings.getInstance()
        this.highScoresHelper &lt;- (new HighScoresHelper2())
</xsl:text>
<xsl:for-each select="$nodes"><xsl:text>        this.</xsl:text><xsl:choose><xsl:when test="self::parameters">PARAM_NODE_</xsl:when><xsl:otherwise>NODE_</xsl:otherwise></xsl:choose><xsl:value-of select="number(substring(generate-id(),2)) - 65536"/><xsl:text> &lt;- </xsl:text><xsl:value-of select="position()-1"/><xsl:text>
</xsl:text></xsl:for-each>
<xsl:text>        this.MAX_NODES &lt;- </xsl:text><xsl:value-of select="count($nodes)"/><xsl:text>
        this.nodeArray &lt;- (Array.zeroCreate&lt;GDNode&gt; (this.MAX_NODES))
        this.channelSoundArray &lt;- (Array.zeroCreate&lt;BasicArrayList&gt; (16))
        this.SPRITE &lt;- "Sprite"
        this.TEXTOBJECT__TEXT &lt;- "TextObject::Text"
        this.eventListenerInterfaceLastPoint &lt;- GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER
        this.scoreLong &lt;- 0L
        this.difficultyNominator &lt;- 1000
        this.defaultDenominator &lt;- 1000
        this.controlsTimeoutTime &lt;- int64 (-1)
        this.player_hold_num0_key &lt;- this.stringUtil.EMPTY_STRING
        this.player_turnright_key &lt;- this.stringUtil.EMPTY_STRING
        this.player_turnleft_key &lt;- this.stringUtil.EMPTY_STRING
        this.tempGameLayerArray &lt;- (Array.zeroCreate&lt;GDGameLayer&gt; (51))
        this.creationIndex &lt;- (Array.zeroCreate&lt;int&gt; (26))
        ()
    
    static member getInstance() : GDGameGlobals =
        GDGameGlobals.instance
    
    new () as this =
        { inherit GDGlobals() }
        then
            this.jfields_GDGameGlobals()
            this.jctor1()
    member this.jctor1() : unit =
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        let mutable size : int = this.channelSoundArray.Length
        let mutable index : int = 0
        while index &lt; size do
            this.channelSoundArray.[index] &lt;- (new BasicArrayListD())
            index &lt;- index + 1
        let mutable layerManagerEventHandler : LayerManagerEventHandler = LayerManagerEventHandler.getInstance()
        () (* Java local class GlobalsLayerManagerEventListener is not converted *)
        this.layerManagerEventListener &lt;- (new GlobalsLayerManagerEventListener(this))
        layerManagerEventHandler.addListener(this.layerManagerEventListener)
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        ()
    
    abstract layerManagerEventListenerRemove : layerInterface: AllBinaryLayer -&gt; unit
    default this.layerManagerEventListenerRemove(layerInterface: AllBinaryLayer) : unit =
        ()
    
    abstract reset : unit -&gt; unit
    default this.reset() : unit =
        ()
    
    abstract VariableString : string_: string -&gt; string
    default this.VariableString(string_: string) : string =
        string_


[&lt;AllowNullLiteral&gt;]
type GlobalsLayerManagerEventListener =
    inherit LayerManagerEventListener
    [&lt;DefaultValue(false)&gt;] val mutable gdGameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GlobalsLayerManagerEventListener.jclinitDone then
            GlobalsLayerManagerEventListener.jclinitDone &lt;- true
            GlobalsLayerManagerEventListener.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (gdGameGlobals: GDGameGlobals) as this =
        { inherit LayerManagerEventListener() }
        then
            this.jctor1(gdGameGlobals)
    member this.jctor1(gdGameGlobals: GDGameGlobals) : unit =
        this.gdGameGlobals &lt;- gdGameGlobals
        ()
    
    override this.onDeleteLayerManagerEvent(layerManagerEvent: LayerManagerEvent) : unit =
        let mutable layerInterface : AllBinaryLayer = layerManagerEvent.getLayerInterface()
        this.gdGameGlobals.layerManagerEventListenerRemove(layerInterface)
        ()


</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
