<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify

[&lt;AllowNullLiteral&gt;]
type GDCustomMaskCollidableBehavior =
    inherit CollidableBaseBehavior
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable rectangleCollisionUtil : RectangleCollisionUtil
    [&lt;DefaultValue(false)&gt;] val mutable conditionWIthGroupActions : GDConditionWithGroupActions
    [&lt;DefaultValue(false)&gt;] val mutable COLLISION_MASK_COLOR : BasicColor
    [&lt;DefaultValue(false)&gt;] val mutable basicColorUtil : BasicColorSetUtil
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDCustomMaskCollidableBehavior.jclinitDone then
            GDCustomMaskCollidableBehavior.jclinitDone &lt;- true
            GDCustomMaskCollidableBehavior.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDCustomMaskCollidableBehavior() : unit =
        this.stringUtil &lt;- StringUtil.getInstance()
        this.rectangleCollisionUtil &lt;- RectangleCollisionUtil.getInstance()
        this.COLLISION_MASK_COLOR &lt;- BasicColorFactory.getInstance().YELLOW
        this.basicColorUtil &lt;- BasicColorSetUtil.getInstance()
        ()
    
    new (collidableBehavior: GDConditionWithGroupActions, collidable: bool) as this =
        { inherit CollidableBaseBehavior(collidable) }
        then
            this.jfields_GDCustomMaskCollidableBehavior()
            this.jctor1(collidableBehavior, collidable)
    member this.jctor1(collidableBehavior: GDConditionWithGroupActions, collidable: bool) : unit =
        ()
        this.conditionWIthGroupActions &lt;- collidableBehavior
        ()
    
    override this.update() : unit =
        raise ((new JRuntimeException(this.commonStrings.NOT_IMPLEMENTED)))
    
    override this.isCollision(ownerLayer: CollidableCompositeLayer, collisionLayer: CollidableCompositeLayer) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        if (JR.same(ownerLayer, collisionLayer)) then
            jret &lt;- false
            jflow &lt;- 1
        if jflow = 0 then
            let mutable gameGlobals : GDGameGlobals = GDGameGlobals.getInstance()
            let mutable customGameLayer : GDCustomGameLayer = ((box (collisionLayer) :?&gt; GDCustomGameLayer))
            let mutable collisionMaskCustomGameLayer2 : GDCustomGameLayer = (box (ownerLayer) :?&gt; GDCustomGameLayer)
            let mutable frame : int = collisionMaskCustomGameLayer2.getIndexedAnimationInterface().getFrame()
            let mutable ownerMaskRectangle : Rectangle = collisionMaskCustomGameLayer2.rectangleArrayOfArrays.[collisionMaskCustomGameLayer2.gdObject.animation].[frame]
            let mutable ownerMaskPoint : GPoint = ownerMaskRectangle.getPoint()
            let mutable ownerViewPosition : ViewPositionBase = ownerLayer.getViewPosition()
            let mutable ownerViewX : int = ownerViewPosition.getX()
            let mutable ownerViewY : int = ownerViewPosition.getY()
            let mutable viewPosition : ViewPositionBase = customGameLayer.getViewPosition()
            let mutable viewX : int = viewPosition.getX()
            let mutable viewY : int = viewPosition.getY()
            if customGameLayer.hasCollisionMask() then
                let mutable frame2 : int = customGameLayer.getIndexedAnimationInterface().getFrame()
                let mutable maskRectangle : Rectangle = customGameLayer.rectangleArrayOfArrays.[customGameLayer.gdObject.animation].[frame2]
                let mutable maskPoint : GPoint = maskRectangle.getPoint()
                jret &lt;- this.rectangleCollisionUtil.isCollision((ownerViewX + ownerMaskPoint.getX()), (ownerViewY + ownerMaskPoint.getY()), ((ownerViewX + ownerMaskPoint.getX()) + ownerMaskRectangle.getWidth()), ((ownerViewY + ownerMaskPoint.getY()) + ownerMaskRectangle.getHeight()), (viewX + maskPoint.getX()), (viewY + maskPoint.getY()), ((viewX + maskPoint.getX()) + maskRectangle.getWidth()), ((viewY + maskPoint.getY()) + maskRectangle.getHeight()))
                jflow &lt;- 1
            else
                jret &lt;- this.rectangleCollisionUtil.isCollision((ownerViewX + ownerMaskPoint.getX()), (ownerViewY + ownerMaskPoint.getY()), ((ownerViewX + ownerMaskPoint.getX()) + ownerMaskRectangle.getWidth()), ((ownerViewY + ownerMaskPoint.getY()) + ownerMaskRectangle.getHeight()), viewX, viewY, (viewX + customGameLayer.getWidth()), (viewY + customGameLayer.getHeight()))
                jflow &lt;- 1
        jret
    
    abstract isCollision2 : ownerLayer: CollidableCompositeLayer * collisionLayer: CollidableCompositeLayer -&gt; bool
    default this.isCollision2(ownerLayer: CollidableCompositeLayer, collisionLayer: CollidableCompositeLayer) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        if (JR.same(ownerLayer, collisionLayer)) then
            jret &lt;- false
            jflow &lt;- 1
        if jflow = 0 then
            let mutable customGameLayer : GDCustomGameLayer = ((box (collisionLayer) :?&gt; GDCustomGameLayer))
            if ((box (customGameLayer.getCollidableInferface()) :?&gt; GDCustomCollidableBehavior)).conditionWIthGroupActions.groupWithActionsList.size() &gt; 0 then
                if ownerLayer.getGroupInterface().[0] &lt;&gt; collisionLayer.getGroupInterface().[0] then
                    let mutable collisionMackCustomGameLayer : GDCustomGameLayer = (box (ownerLayer) :?&gt; GDCustomGameLayer)
                    let mutable frame : int = collisionMackCustomGameLayer.getIndexedAnimationInterface().getFrame()
                    let mutable ownerMaskRectangle : Rectangle = collisionMackCustomGameLayer.rectangleArrayOfArrays.[collisionMackCustomGameLayer.gdObject.animation].[frame]
                    let mutable ownerMaskPoint : GPoint = ownerMaskRectangle.getPoint()
                    let mutable ownerViewPosition : ViewPositionBase = ownerLayer.getViewPosition()
                    let mutable ownerViewX : int = ownerViewPosition.getX()
                    let mutable ownerViewY : int = ownerViewPosition.getY()
                    let mutable viewPosition : ViewPositionBase = customGameLayer.getViewPosition()
                    let mutable viewX : int = viewPosition.getX()
                    let mutable viewY : int = viewPosition.getY()
                    if customGameLayer.hasCollisionMask() then
                        let mutable frame2 : int = customGameLayer.getIndexedAnimationInterface().getFrame()
                        let mutable maskRectangle : Rectangle = customGameLayer.rectangleArrayOfArrays.[customGameLayer.gdObject.animation].[frame2]
                        let mutable maskPoint : GPoint = maskRectangle.getPoint()
                        jret &lt;- this.rectangleCollisionUtil.isCollision((ownerViewX + ownerMaskPoint.getX()), (ownerViewY + ownerMaskPoint.getY()), ((ownerViewX + ownerMaskPoint.getX()) + ownerMaskRectangle.getWidth()), ((ownerViewY + ownerMaskPoint.getY()) + ownerMaskRectangle.getHeight()), (viewX + maskPoint.getX()), (viewY + maskPoint.getY()), ((viewX + maskPoint.getX()) + maskRectangle.getWidth()), ((viewY + maskPoint.getY()) + maskRectangle.getHeight()))
                        jflow &lt;- 1
                    else
                        jret &lt;- this.rectangleCollisionUtil.isCollision((ownerViewX + ownerMaskPoint.getX()), (ownerViewY + ownerMaskPoint.getY()), ((ownerViewX + ownerMaskPoint.getX()) + ownerMaskRectangle.getWidth()), ((ownerViewY + ownerMaskPoint.getY()) + ownerMaskRectangle.getHeight()), viewX, viewY, (viewX + customGameLayer.getWidth()), (viewY + customGameLayer.getHeight()))
                        jflow &lt;- 1
            else
                ()
            if jflow = 0 then
                jret &lt;- false
                jflow &lt;- 1
        jret
    
    override this.collide(ownerLayer: CollidableCompositeLayer, collisionLayer: CollidableCompositeLayer) : unit =
        let mutable jflow = 0
        if ((box (collisionLayer) :?&gt; CollidableDestroyableDamageableLayer)).isDestroyed() then
            jflow &lt;- 1
        if jflow = 0 then
            if ((box (ownerLayer) :?&gt; CollidableDestroyableDamageableLayer)).isDestroyed() then
                jflow &lt;- 1
            if jflow = 0 then
                if this.conditionWIthGroupActions.groupWithActionsList.size() &gt; 0 then
                    let mutable groupInterfaceArray : Group[] = collisionLayer.getGroupInterface()
                    let mutable size : int = groupInterfaceArray.Length
                    let mutable indexOfGroup : int = 0
                    let mutable node : GDNode = null
                    let mutable index : int = 0
                    while index &lt; size do
                        indexOfGroup &lt;- this.conditionWIthGroupActions.groupWithActionsList.indexOf(groupInterfaceArray.[index])
                        if indexOfGroup &gt;= 0 then
                            node &lt;- ((box (this.conditionWIthGroupActions.actionForGroupsList.get(indexOfGroup)) :?&gt; GDNode))
                            if true then
                                raise ((new JRuntimeException()))
                            let mutable tempGameLayerUtil : TempGameLayerUtil = TempGameLayerUtil.getInstance()
                            tempGameLayerUtil.clear()
                            tempGameLayerUtil.gameLayerArray.[0] &lt;- ownerLayer
                            tempGameLayerUtil.gameLayerArray.[1] &lt;- collisionLayer
                            tempGameLayerUtil.clear2()
                        index &lt;- index + 1
                else
                    ()
    
    override this.isCollisionInterface(ownerLayer: CollidableCompositeLayer, collidableInterfaceCompositeInterface: CollidableInterfaceCompositeInterface) : bool =
        ForcedLogUtil.log("No Longer Used", this)
        false
    
    override this.collideInterface(ownerLayer: CollidableCompositeLayer, collidableInterfaceCompositeInterface: CollidableInterfaceCompositeInterface) : unit =
        ForcedLogUtil.log("No Longer Used", this)
        ()
    
    override this.paint(ownerLayer: CollidableCompositeLayer, graphics: Graphics) : unit =
        try
            let mutable customGameLayer : GDCustomGameLayer = (box (ownerLayer) :?&gt; GDCustomGameLayer)
            let mutable frame : int = customGameLayer.getIndexedAnimationInterface().getFrame()
            let mutable ownerMaskRectangle : Rectangle = customGameLayer.rectangleArrayOfArrays.[customGameLayer.gdObject.animation].[frame]
            let mutable ownerMaskPoint : GPoint = ownerMaskRectangle.getPoint()
            let mutable viewPosition : ViewPositionBase = ownerLayer.getViewPosition()
            let mutable viewX : int = viewPosition.getX()
            let mutable viewY : int = viewPosition.getY()
            this.basicColorUtil.setBasicColorP(graphics, this.COLLISION_MASK_COLOR)
            graphics.drawRect((viewX + ownerMaskPoint.getX()), (viewY + ownerMaskPoint.getY()), ownerMaskRectangle.getWidth(), ownerMaskRectangle.getHeight())
        with jex -&gt;
            match JR.throwable(jex) with
            | :? JException as e -&gt;
                this.logUtil.put((JR.nn(this.commonStrings.EXCEPTION) + JR.nn(ownerLayer.getName())), this, this.commonStrings.CONSTRUCTOR, e)
            | _ -&gt; reraise ()
    
    abstract toString : ownerLayer: CollidableCompositeLayer * collisionLayer: CollidableCompositeLayer * stringBuilder: StringMaker -&gt; string
    default this.toString(ownerLayer: CollidableCompositeLayer, collisionLayer: CollidableCompositeLayer, stringBuilder: StringMaker) : string =
        let mutable size : int = ownerLayer.getGroupInterface().Length
        let mutable index : int = 0
        while index &lt; size do
            ignore (stringBuilder.append(this.stringUtil.toString(ownerLayer.getGroupInterface().[index])))
            index &lt;- index + 1
        ignore (stringBuilder.append(" != "))
        size &lt;- collisionLayer.getGroupInterface().Length
        let mutable index : int = 0
        while index &lt; size do
            ignore (stringBuilder.append(this.stringUtil.toString(collisionLayer.getGroupInterface().[index])))
            index &lt;- index + 1
        stringBuilder.ToString()


</xsl:text>
</xsl:template></xsl:stylesheet>
