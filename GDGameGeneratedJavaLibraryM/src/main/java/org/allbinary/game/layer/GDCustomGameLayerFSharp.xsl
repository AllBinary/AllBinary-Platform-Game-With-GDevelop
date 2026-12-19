<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify

[&lt;JavaTypeName("org.allbinary.game.layer.GDCustomGameLayer")&gt;]
[&lt;AllowNullLiteral&gt;]
type GDCustomGameLayer =
    inherit GDGameLayer
    [&lt;DefaultValue(false)&gt;] val mutable basicGeographicMapUtil : BasicGeographicMapUtil
    [&lt;DefaultValue(false)&gt;] val mutable gdBehaviorUtil : GDBehaviorUtil
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable groupCommonFactory : GroupCommonFactory
    [&lt;DefaultValue(false)&gt;] val mutable scale : float32
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDCustomGameLayer.jclinitDone then
            GDCustomGameLayer.jclinitDone &lt;- true
            GDCustomGameLayer.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDCustomGameLayer() : unit =
        this.basicGeographicMapUtil &lt;- BasicGeographicMapUtil.getInstance()
        this.gdBehaviorUtil &lt;- GDBehaviorUtil.getInstance_jstatic()
        this.gdUtil &lt;- GDUtil.getInstance()
        this.gameGlobals &lt;- GDGameGlobals.getInstance()
        this.groupCommonFactory &lt;- GroupCommonFactory.getInstance()
        ()
    
    new (layoutIndex: int, primitiveDrawing: Animation, gameLayerList: BasicArrayList, gameLayerDestroyedList: BasicArrayList, behaviorList: BasicArrayList, remoteInfo: RemoteInfo, groupInterface: Group[], gdName: string, animationInterfaceFactoryInterfaceArray: AnimationInterfaceFactoryInterface[], proceduralAnimationInterfaceFactoryInterfaceArray: BasicAnimationInterfaceFactoryInterface[], layerInfo: Rectangle, rectangleArrayOfArrays: Rectangle[][], gdObject: GDObject, animationBehavior: GDAnimationBehaviorBase, resetAnimationBehavior: bool) as this =
        { inherit GDGameLayer(primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, (new VelocityProperties(9600, 9600)), remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, ViewPosition.getInstanceD(), gdObject, animationBehavior, resetAnimationBehavior) }
        then JR.javaConstructor(this, typeof&lt;GDCustomGameLayer&gt;, fun () -&gt;
            this.jfields_GDCustomGameLayer()
            this.jctor1(layoutIndex, primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, gdObject, animationBehavior, resetAnimationBehavior)
            ())
    member this.jctor1(layoutIndex: int, primitiveDrawing: Animation, gameLayerList: BasicArrayList, gameLayerDestroyedList: BasicArrayList, behaviorList: BasicArrayList, remoteInfo: RemoteInfo, groupInterface: Group[], gdName: string, animationInterfaceFactoryInterfaceArray: AnimationInterfaceFactoryInterface[], proceduralAnimationInterfaceFactoryInterfaceArray: BasicAnimationInterfaceFactoryInterface[], layerInfo: Rectangle, rectangleArrayOfArrays: Rectangle[][], gdObject: GDObject, animationBehavior: GDAnimationBehaviorBase, resetAnimationBehavior: bool) : unit =
        ()
        let mutable features : Features = Features.getInstance()
        let mutable openGLFeatureFactory : OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        let mutable isThreed : bool = false
        if features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D) then
            isThreed &lt;- true
</xsl:text><xsl:for-each select="layouts"><xsl:text>        if layoutIndex = </xsl:text><xsl:value-of select="position()-1"/><xsl:text> then
            this.handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text>()
            this.scale &lt;- GDConfig.getInstance().getScaleThreed(GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>LayoutUtil.getInstance().scale)
</xsl:text></xsl:for-each><xsl:text>        ()
    
    override this.onMeasure() : unit =
        let mutable textInterface : TextInterface = ((box (this.initIndexedAnimationInterfaceArrayP.[0]) :?&gt; TextInterface))
        this.gdObject.width &lt;- JR.d2i(float ((float32 (float32 (textInterface.getWidth())) / this.scale)))
        this.gdObject.height &lt;- textInterface.getFontHeight()
        this.setWidth(this.gdObject.width)
        this.setHeight(this.gdObject.height)
        ()
    
    abstract upp : unit -&gt; unit
    default this.upp() : unit =
        ()
    
    abstract leftp : unit -&gt; unit
    default this.leftp() : unit =
        ()
    
    abstract rightp : unit -&gt; unit
    default this.rightp() : unit =
        ()
    
    abstract reset : unit -&gt; unit
    default this.reset() : unit =
        ()
    
    abstract terrainMove : geographicMapInterfaceArray: BasicGeographicMap[] * geographicMapCellTypeArray: GeographicMapCellType[] * dx: int * dy: int -&gt; unit
    default this.terrainMove(geographicMapInterfaceArray: BasicGeographicMap[], geographicMapCellTypeArray: GeographicMapCellType[], dx: int, dy: int) : unit =
        ()
    
    abstract terrainEvent : dx: int * dy: int * geographicMapInterfaceArray: BasicGeographicMap[] * geographicMapCellTypeArray: GeographicMapCellType[] * geographicMapCellPosition: GeographicMapCellPosition -&gt; unit
    default this.terrainEvent(dx: int, dy: int, geographicMapInterfaceArray: BasicGeographicMap[], geographicMapCellTypeArray: GeographicMapCellType[], geographicMapCellPosition: GeographicMapCellPosition) : unit =
        ()
    
    override this.setValue(value: int) : unit =
        ((box (this.getDimensionalBehavior().getAnimationBehavior()) :?&gt; GDSliderAnimationBehavior)).setValue(value)
        ()
    
    override this.Value() : int =
        ((box (this.getDimensionalBehavior().getAnimationBehavior()) :?&gt; GDSliderAnimationBehavior)).Value()
    
</xsl:text><xsl:for-each select="layouts"><xsl:if test="position() &gt; 1"><xsl:text>

</xsl:text></xsl:if><xsl:text>    abstract handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text> : unit -&gt; unit
    default this.handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text>() : unit =
        ()</xsl:text></xsl:for-each><xsl:text>
    interface TopViewCharacterInterface with
        member this.terrainMove(jp0: BasicGeographicMap[], jp1: GeographicMapCellType[], jp2: int, jp3: int) : unit = this.terrainMove(jp0, jp1, jp2, jp3)
        member this.terrainEvent(jp0: int, jp1: int, jp2: BasicGeographicMap[], jp3: GeographicMapCellType[], jp4: GeographicMapCellPosition) : unit = this.terrainEvent(jp0, jp1, jp2, jp3, jp4)
        member this.move() : unit = this.move()
        member this.upp() : unit = this.upp()
        member this.leftp() : unit = this.leftp()
        member this.rightp() : unit = this.rightp()
        member this.reset() : unit = this.reset()


</xsl:text>
</xsl:template></xsl:stylesheet>
