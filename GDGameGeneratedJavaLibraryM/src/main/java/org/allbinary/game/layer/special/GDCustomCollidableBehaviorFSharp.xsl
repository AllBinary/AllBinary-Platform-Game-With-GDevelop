<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify

[&lt;AllowNullLiteral&gt;]
type GDCustomCollidableBehavior =
    inherit CollidableBaseBehavior
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable conditionWIthGroupActions : GDConditionWithGroupActions
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDCustomCollidableBehavior.jclinitDone then
            GDCustomCollidableBehavior.jclinitDone &lt;- true
            GDCustomCollidableBehavior.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDCustomCollidableBehavior() : unit =
        this.stringUtil &lt;- StringUtil.getInstance()
        ()
    
    new (collidableBehavior: GDConditionWithGroupActions, collidable: bool) as this =
        { inherit CollidableBaseBehavior(collidable) }
        then
            this.jfields_GDCustomCollidableBehavior()
            this.jctor1(collidableBehavior, collidable)
    member this.jctor1(collidableBehavior: GDConditionWithGroupActions, collidable: bool) : unit =
        ()
        this.conditionWIthGroupActions &lt;- collidableBehavior
        ()
    
    override this.isCollision(ownerLayer: CollidableCompositeLayer, collisionLayer: CollidableCompositeLayer) : bool =
        let mutable collisionMaskCustomGameLayer : GDCustomGameLayer = ((box (collisionLayer) :?&gt; GDCustomGameLayer))
        base.isCollision(ownerLayer, collisionLayer)
    
    abstract isCollision2 : ownerLayer: CollidableCompositeLayer * collisionLayer: CollidableCompositeLayer -&gt; bool
    default this.isCollision2(ownerLayer: CollidableCompositeLayer, collisionLayer: CollidableCompositeLayer) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof&lt;bool&gt;
        if ((box (collisionLayer.getCollidableInferface()) :?&gt; GDCustomCollidableBehavior)).conditionWIthGroupActions.groupWithActionsList.size() &gt; 0 then
            if ownerLayer.getGroupInterface().[0] &lt;&gt; collisionLayer.getGroupInterface().[0] then
                jret &lt;- base.isCollision(ownerLayer, collisionLayer)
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
