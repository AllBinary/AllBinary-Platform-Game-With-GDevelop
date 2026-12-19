<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify

[&lt;AllowNullLiteral&gt;]
type GDCustomGameLayerFactory =
    inherit GDGameLayerFactory
    [&lt;DefaultValue(false)&gt;] val mutable primitiveDrawingAnimationFactory : AnimationInterfaceFactoryInterface
    [&lt;DefaultValue(false)&gt;] val mutable width : int
    [&lt;DefaultValue(false)&gt;] val mutable height : int
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDCustomGameLayerFactory.jclinitDone then
            GDCustomGameLayerFactory.jclinitDone &lt;- true
            GDCustomGameLayerFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (primitiveDrawingAnimationFactory: AnimationInterfaceFactoryInterface, gameLayerList: BasicArrayList, gameLayerDestroyedList: BasicArrayList, groupInterface: Group[], behaviorList: BasicArrayList, animationInterfaceFactoryInterfaceArray: AnimationInterfaceFactoryInterface[], proceduralAnimationInterfaceFactoryInterfaceArray: BasicAnimationInterfaceFactoryInterface[], layerInfo: Rectangle, rectangleArrayOfArrays: Rectangle[][], animationBehaviorFactory: GDAnimationBehaviorBaseFactory) as this =
        { inherit GDGameLayerFactory(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory, true) }
        then
            this.jctor1(primitiveDrawingAnimationFactory, gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory)
    member this.jctor1(primitiveDrawingAnimationFactory: AnimationInterfaceFactoryInterface, gameLayerList: BasicArrayList, gameLayerDestroyedList: BasicArrayList, groupInterface: Group[], behaviorList: BasicArrayList, animationInterfaceFactoryInterfaceArray: AnimationInterfaceFactoryInterface[], proceduralAnimationInterfaceFactoryInterfaceArray: BasicAnimationInterfaceFactoryInterface[], layerInfo: Rectangle, rectangleArrayOfArrays: Rectangle[][], animationBehaviorFactory: GDAnimationBehaviorBaseFactory) : unit =
        ()
        this.primitiveDrawingAnimationFactory &lt;- primitiveDrawingAnimationFactory
        this.width &lt;- layerInfo.getWidth()
        this.height &lt;- layerInfo.getHeight()
        ()
    
    override this.create(layoutIndex: int, name: string, gdObject: GDObject, scaleX: float32, scaleY: float32, collidableBehavior: GDConditionWithGroupActions) : GDGameLayer =
        if not (JString.startsWith(name, gdObject.name)) then
            let mutable stringUtil : StringUtil = StringUtil.getInstance()
            this.logUtil.put((new StringMaker()).append(name).append(" 0GDObject name: ").append(gdObject.name).append(" animationInterfaceFactoryInterfaceArray size: ").appendint(this.animationInterfaceFactoryInterfaceArray.Length).append(" animationInterfaceFactoryInterfaceArray[0]: ").append(stringUtil.toString(this.animationInterfaceFactoryInterfaceArray.[0])).ToString(), this, "create", (new JException()))
        let mutable gdObjectWidth : int = gdObject.Width(null)
        let mutable gdObjectHeight : int = gdObject.Height(null)
        if ((gdObjectWidth &lt;&gt; 0) &amp;&amp; (gdObjectHeight &lt;&gt; 0)) &amp;&amp; ((this.width &lt;&gt; gdObjectWidth) || (this.height &lt;&gt; gdObjectHeight)) then
            this.layerInfo.setWidth(gdObjectWidth)
            this.layerInfo.setHeight(gdObjectHeight)
        else
            this.layerInfo.setWidth(this.width)
            this.layerInfo.setHeight(this.height)
        let mutable rectangle : Rectangle = this.init(gdObject, scaleX, scaleY)
        let mutable gameLayer : GDCustomGameLayer = (new GDCustomGameLayer(layoutIndex, this.primitiveDrawingAnimationFactory.getInstance(0), this.gameLayerList, this.gameLayerDestroyedList, this.behaviorList, RemoteInfo.REMOTE_INFO, this.groupInterface, name, this.animationInterfaceFactoryInterfaceArray, this.proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, this.rectangleArrayOfArrays, gdObject, this.animationBehaviorFactory.create(), this.resetAnimationBehavior))
        if gameLayer.hasCollisionMask() then
            gameLayer.setCollidableInferface((new GDCustomMaskCollidableBehavior(collidableBehavior, true)))
        else
            gameLayer.setCollidableInferface((new GDCustomCollidableBehavior(collidableBehavior, true)))
        gameLayer
    
    abstract init : gdObject: GDObject * scaleX: float32 * scaleY: float32 -&gt; Rectangle
    default this.init(gdObject: GDObject, scaleX: float32, scaleY: float32) : Rectangle =
        gdObject.updateScale(scaleX, scaleY)
        let mutable rectangle : Rectangle = (new Rectangle(PointFactory.getInstance().ZERO_ZERO, JR.d2i(float ((float32 (float32 (this.layerInfo.getWidth())) * scaleX))), JR.d2i(float ((float32 (float32 (this.layerInfo.getHeight())) * scaleY)))))
        rectangle


</xsl:text>
</xsl:template></xsl:stylesheet>
