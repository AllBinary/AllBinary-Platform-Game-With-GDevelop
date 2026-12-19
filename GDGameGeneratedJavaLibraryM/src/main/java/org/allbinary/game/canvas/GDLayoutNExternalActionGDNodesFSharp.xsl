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
<xsl:when test="$index = 0 and $partition = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 0 and $partition = 1"><xsl:call-template name="layout0part1"/></xsl:when>
<xsl:when test="$index = 1 and $partition = 0"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:when test="$index = 1 and $partition = 1"><xsl:call-template name="layout1part1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:text>// package org.allbinary.game.canvas.node.action
namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *objectsGroupsAsString=,,Enemy,
 *)

[&lt;AllowNullLiteral&gt;]
type GD0ExternalAction0GDNodes =
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable EMPTY_STRING : string
    [&lt;DefaultValue(false)&gt;] val mutable nullUtil : NullUtil
    [&lt;DefaultValue(false)&gt;] val mutable arrayUtil : ArrayUtil
    [&lt;DefaultValue(false)&gt;] val mutable basicColorUtil : BasicColorUtil
    [&lt;DefaultValue(false)&gt;] val mutable smallBasicColorCacheFactory : SmallBasicColorCacheFactory
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    [&lt;DefaultValue(false)&gt;] val mutable gameTickTimeDelayHelper : GameTickTimeDelayHelper
    [&lt;DefaultValue(false)&gt;] val mutable gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton
    [&lt;DefaultValue(false)&gt;] val mutable smallIntegerSingletonFactory : SmallIntegerSingletonFactory
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobalsFactory : GameGlobalsFactory
    [&lt;DefaultValue(false)&gt;] val mutable gdBehaviorUtil : GDBehaviorUtil
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdObjectsFactory : GD0GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] val mutable imageResources : GD0SpecialAnimationImageResources
    [&lt;DefaultValue(false)&gt;] val mutable resources : GD0SpecialAnimationGDResources
    [&lt;DefaultValue(false)&gt;] val mutable abeClientInformation : AbeClientInformationInterface
    [&lt;DefaultValue(false)&gt;] val mutable scale : float32
    [&lt;DefaultValue(false)&gt;] val mutable halfScale : float32
    [&lt;DefaultValue(false)&gt;] val mutable scaleTouchButtons : float32
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD0ExternalAction0GDNodes.jclinit(); GD0ExternalAction0GDNodes.jcell_instance) and set (jvalue: obj) = (GD0ExternalAction0GDNodes.jclinit(); GD0ExternalAction0GDNodes.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD0ExternalAction0GDNodes.jclinitDone then
            GD0ExternalAction0GDNodes.jclinitDone &lt;- true
            GD0ExternalAction0GDNodes.jclinitBody()
    static member private jclinitBody() : unit =
        GD0ExternalAction0GDNodes.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    new () as this =
        {  }
        then
            this.jfields_GD0ExternalAction0GDNodes()
    member this.jfields_GD0ExternalAction0GDNodes() : unit =
        this.stringUtil &lt;- StringUtil.getInstance()
        this.EMPTY_STRING &lt;- this.stringUtil.EMPTY_STRING
        this.nullUtil &lt;- NullUtil.getInstance()
        this.arrayUtil &lt;- ArrayUtil.getInstance()
        this.basicColorUtil &lt;- BasicColorUtil.getInstance()
        this.smallBasicColorCacheFactory &lt;- SmallBasicColorCacheFactory.getInstance()
        this.pointFactory &lt;- PointFactory.getInstance()
        this.gameTickTimeDelayHelper &lt;- GameTickTimeDelayHelperFactory.getInstance()
        this.gameTickDisplayInfoSingleton &lt;- GameTickDisplayInfoSingleton.getInstance()
        this.smallIntegerSingletonFactory &lt;- SmallIntegerSingletonFactory.getInstance()
        this.gameGlobalsFactory &lt;- GameGlobalsFactory.getInstance()
        this.gdBehaviorUtil &lt;- GDBehaviorUtil.getInstance_jstatic()
        this.gdUtil &lt;- GDUtil.getInstance()
        this.gameGlobals &lt;- GDGameGlobals.getInstance()
        this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
        this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
        this.gdObjectsFactory &lt;- GD0GDObjectsFactory.getInstance()
        this.imageResources &lt;- GD0SpecialAnimationImageResources.getInstance()
        this.resources &lt;- GD0SpecialAnimationGDResources.getInstance()
        this.abeClientInformation &lt;- (box (GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION) :?&gt; AbeClientInformationInterface)
        this.scale &lt;- GD0LayoutUtil.getInstance().scale
        this.halfScale &lt;- (this.scale) / float32 (2.0f)
        this.scaleTouchButtons &lt;- 1.0f
        ()
    
    static member getInstance() : GD0ExternalAction0GDNodes =
        if (JR.same(GD0ExternalAction0GDNodes.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD0ExternalAction0GDNodes.instance &lt;- (new GD0ExternalAction0GDNodes())
        (box (GD0ExternalAction0GDNodes.instance) :?&gt; GD0ExternalAction0GDNodes)


</xsl:text>
</xsl:template>

<xsl:template name="layout0part1">
<xsl:text>// package org.allbinary.game.canvas.node.action
namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *objectsGroupsAsString=,,Enemy,
 *)

[&lt;AllowNullLiteral&gt;]
type GD0ExternalAction1GDNodes =
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable EMPTY_STRING : string
    [&lt;DefaultValue(false)&gt;] val mutable nullUtil : NullUtil
    [&lt;DefaultValue(false)&gt;] val mutable arrayUtil : ArrayUtil
    [&lt;DefaultValue(false)&gt;] val mutable basicColorUtil : BasicColorUtil
    [&lt;DefaultValue(false)&gt;] val mutable smallBasicColorCacheFactory : SmallBasicColorCacheFactory
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    [&lt;DefaultValue(false)&gt;] val mutable gameTickTimeDelayHelper : GameTickTimeDelayHelper
    [&lt;DefaultValue(false)&gt;] val mutable gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton
    [&lt;DefaultValue(false)&gt;] val mutable smallIntegerSingletonFactory : SmallIntegerSingletonFactory
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobalsFactory : GameGlobalsFactory
    [&lt;DefaultValue(false)&gt;] val mutable gdBehaviorUtil : GDBehaviorUtil
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD0SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdObjectsFactory : GD0GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] val mutable imageResources : GD0SpecialAnimationImageResources
    [&lt;DefaultValue(false)&gt;] val mutable resources : GD0SpecialAnimationGDResources
    [&lt;DefaultValue(false)&gt;] val mutable abeClientInformation : AbeClientInformationInterface
    [&lt;DefaultValue(false)&gt;] val mutable scale : float32
    [&lt;DefaultValue(false)&gt;] val mutable halfScale : float32
    [&lt;DefaultValue(false)&gt;] val mutable scaleTouchButtons : float32
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD0ExternalAction1GDNodes.jclinit(); GD0ExternalAction1GDNodes.jcell_instance) and set (jvalue: obj) = (GD0ExternalAction1GDNodes.jclinit(); GD0ExternalAction1GDNodes.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD0ExternalAction1GDNodes.jclinitDone then
            GD0ExternalAction1GDNodes.jclinitDone &lt;- true
            GD0ExternalAction1GDNodes.jclinitBody()
    static member private jclinitBody() : unit =
        GD0ExternalAction1GDNodes.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    new () as this =
        {  }
        then
            this.jfields_GD0ExternalAction1GDNodes()
    member this.jfields_GD0ExternalAction1GDNodes() : unit =
        this.stringUtil &lt;- StringUtil.getInstance()
        this.EMPTY_STRING &lt;- this.stringUtil.EMPTY_STRING
        this.nullUtil &lt;- NullUtil.getInstance()
        this.arrayUtil &lt;- ArrayUtil.getInstance()
        this.basicColorUtil &lt;- BasicColorUtil.getInstance()
        this.smallBasicColorCacheFactory &lt;- SmallBasicColorCacheFactory.getInstance()
        this.pointFactory &lt;- PointFactory.getInstance()
        this.gameTickTimeDelayHelper &lt;- GameTickTimeDelayHelperFactory.getInstance()
        this.gameTickDisplayInfoSingleton &lt;- GameTickDisplayInfoSingleton.getInstance()
        this.smallIntegerSingletonFactory &lt;- SmallIntegerSingletonFactory.getInstance()
        this.gameGlobalsFactory &lt;- GameGlobalsFactory.getInstance()
        this.gdBehaviorUtil &lt;- GDBehaviorUtil.getInstance_jstatic()
        this.gdUtil &lt;- GDUtil.getInstance()
        this.gameGlobals &lt;- GDGameGlobals.getInstance()
        this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
        this.globals &lt;- GD0SpecialAnimationGlobals.getInstance()
        this.gdObjectsFactory &lt;- GD0GDObjectsFactory.getInstance()
        this.imageResources &lt;- GD0SpecialAnimationImageResources.getInstance()
        this.resources &lt;- GD0SpecialAnimationGDResources.getInstance()
        this.abeClientInformation &lt;- (box (GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION) :?&gt; AbeClientInformationInterface)
        this.scale &lt;- GD0LayoutUtil.getInstance().scale
        this.halfScale &lt;- (this.scale) / float32 (2.0f)
        this.scaleTouchButtons &lt;- 1.0f
        ()
    
    static member getInstance() : GD0ExternalAction1GDNodes =
        if (JR.same(GD0ExternalAction1GDNodes.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD0ExternalAction1GDNodes.instance &lt;- (new GD0ExternalAction1GDNodes())
        (box (GD0ExternalAction1GDNodes.instance) :?&gt; GD0ExternalAction1GDNodes)


</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>// package org.allbinary.game.canvas.node.action
namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *objectsGroupsAsString=,,
 *)

[&lt;AllowNullLiteral&gt;]
type GD1ExternalAction0GDNodes =
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable EMPTY_STRING : string
    [&lt;DefaultValue(false)&gt;] val mutable nullUtil : NullUtil
    [&lt;DefaultValue(false)&gt;] val mutable arrayUtil : ArrayUtil
    [&lt;DefaultValue(false)&gt;] val mutable basicColorUtil : BasicColorUtil
    [&lt;DefaultValue(false)&gt;] val mutable smallBasicColorCacheFactory : SmallBasicColorCacheFactory
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    [&lt;DefaultValue(false)&gt;] val mutable gameTickTimeDelayHelper : GameTickTimeDelayHelper
    [&lt;DefaultValue(false)&gt;] val mutable gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton
    [&lt;DefaultValue(false)&gt;] val mutable smallIntegerSingletonFactory : SmallIntegerSingletonFactory
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobalsFactory : GameGlobalsFactory
    [&lt;DefaultValue(false)&gt;] val mutable gdBehaviorUtil : GDBehaviorUtil
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD1SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdObjectsFactory : GD1GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] val mutable imageResources : GD1SpecialAnimationImageResources
    [&lt;DefaultValue(false)&gt;] val mutable resources : GD1SpecialAnimationGDResources
    [&lt;DefaultValue(false)&gt;] val mutable abeClientInformation : AbeClientInformationInterface
    [&lt;DefaultValue(false)&gt;] val mutable scale : float32
    [&lt;DefaultValue(false)&gt;] val mutable halfScale : float32
    [&lt;DefaultValue(false)&gt;] val mutable scaleTouchButtons : float32
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD1ExternalAction0GDNodes.jclinit(); GD1ExternalAction0GDNodes.jcell_instance) and set (jvalue: obj) = (GD1ExternalAction0GDNodes.jclinit(); GD1ExternalAction0GDNodes.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD1ExternalAction0GDNodes.jclinitDone then
            GD1ExternalAction0GDNodes.jclinitDone &lt;- true
            GD1ExternalAction0GDNodes.jclinitBody()
    static member private jclinitBody() : unit =
        GD1ExternalAction0GDNodes.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    new () as this =
        {  }
        then
            this.jfields_GD1ExternalAction0GDNodes()
    member this.jfields_GD1ExternalAction0GDNodes() : unit =
        this.stringUtil &lt;- StringUtil.getInstance()
        this.EMPTY_STRING &lt;- this.stringUtil.EMPTY_STRING
        this.nullUtil &lt;- NullUtil.getInstance()
        this.arrayUtil &lt;- ArrayUtil.getInstance()
        this.basicColorUtil &lt;- BasicColorUtil.getInstance()
        this.smallBasicColorCacheFactory &lt;- SmallBasicColorCacheFactory.getInstance()
        this.pointFactory &lt;- PointFactory.getInstance()
        this.gameTickTimeDelayHelper &lt;- GameTickTimeDelayHelperFactory.getInstance()
        this.gameTickDisplayInfoSingleton &lt;- GameTickDisplayInfoSingleton.getInstance()
        this.smallIntegerSingletonFactory &lt;- SmallIntegerSingletonFactory.getInstance()
        this.gameGlobalsFactory &lt;- GameGlobalsFactory.getInstance()
        this.gdBehaviorUtil &lt;- GDBehaviorUtil.getInstance_jstatic()
        this.gdUtil &lt;- GDUtil.getInstance()
        this.gameGlobals &lt;- GDGameGlobals.getInstance()
        this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
        this.globals &lt;- GD1SpecialAnimationGlobals.getInstance()
        this.gdObjectsFactory &lt;- GD1GDObjectsFactory.getInstance()
        this.imageResources &lt;- GD1SpecialAnimationImageResources.getInstance()
        this.resources &lt;- GD1SpecialAnimationGDResources.getInstance()
        this.abeClientInformation &lt;- (box (GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION) :?&gt; AbeClientInformationInterface)
        this.scale &lt;- GD1LayoutUtil.getInstance().scale
        this.halfScale &lt;- (this.scale) / float32 (2.0f)
        this.scaleTouchButtons &lt;- GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f)
        ()
    
    static member getInstance() : GD1ExternalAction0GDNodes =
        if (JR.same(GD1ExternalAction0GDNodes.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD1ExternalAction0GDNodes.instance &lt;- (new GD1ExternalAction0GDNodes())
        (box (GD1ExternalAction0GDNodes.instance) :?&gt; GD1ExternalAction0GDNodes)


</xsl:text>
</xsl:template>

<xsl:template name="layout1part1">
<xsl:text>// package org.allbinary.game.canvas.node.action
namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *objectsGroupsAsString=,,
 *)

[&lt;AllowNullLiteral&gt;]
type GD1ExternalAction1GDNodes =
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable EMPTY_STRING : string
    [&lt;DefaultValue(false)&gt;] val mutable nullUtil : NullUtil
    [&lt;DefaultValue(false)&gt;] val mutable arrayUtil : ArrayUtil
    [&lt;DefaultValue(false)&gt;] val mutable basicColorUtil : BasicColorUtil
    [&lt;DefaultValue(false)&gt;] val mutable smallBasicColorCacheFactory : SmallBasicColorCacheFactory
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    [&lt;DefaultValue(false)&gt;] val mutable gameTickTimeDelayHelper : GameTickTimeDelayHelper
    [&lt;DefaultValue(false)&gt;] val mutable gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton
    [&lt;DefaultValue(false)&gt;] val mutable smallIntegerSingletonFactory : SmallIntegerSingletonFactory
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobalsFactory : GameGlobalsFactory
    [&lt;DefaultValue(false)&gt;] val mutable gdBehaviorUtil : GDBehaviorUtil
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable globals : GD1SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdObjectsFactory : GD1GDObjectsFactory
    [&lt;DefaultValue(false)&gt;] val mutable imageResources : GD1SpecialAnimationImageResources
    [&lt;DefaultValue(false)&gt;] val mutable resources : GD1SpecialAnimationGDResources
    [&lt;DefaultValue(false)&gt;] val mutable abeClientInformation : AbeClientInformationInterface
    [&lt;DefaultValue(false)&gt;] val mutable scale : float32
    [&lt;DefaultValue(false)&gt;] val mutable halfScale : float32
    [&lt;DefaultValue(false)&gt;] val mutable scaleTouchButtons : float32
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD1ExternalAction1GDNodes.jclinit(); GD1ExternalAction1GDNodes.jcell_instance) and set (jvalue: obj) = (GD1ExternalAction1GDNodes.jclinit(); GD1ExternalAction1GDNodes.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD1ExternalAction1GDNodes.jclinitDone then
            GD1ExternalAction1GDNodes.jclinitDone &lt;- true
            GD1ExternalAction1GDNodes.jclinitBody()
    static member private jclinitBody() : unit =
        GD1ExternalAction1GDNodes.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    new () as this =
        {  }
        then
            this.jfields_GD1ExternalAction1GDNodes()
    member this.jfields_GD1ExternalAction1GDNodes() : unit =
        this.stringUtil &lt;- StringUtil.getInstance()
        this.EMPTY_STRING &lt;- this.stringUtil.EMPTY_STRING
        this.nullUtil &lt;- NullUtil.getInstance()
        this.arrayUtil &lt;- ArrayUtil.getInstance()
        this.basicColorUtil &lt;- BasicColorUtil.getInstance()
        this.smallBasicColorCacheFactory &lt;- SmallBasicColorCacheFactory.getInstance()
        this.pointFactory &lt;- PointFactory.getInstance()
        this.gameTickTimeDelayHelper &lt;- GameTickTimeDelayHelperFactory.getInstance()
        this.gameTickDisplayInfoSingleton &lt;- GameTickDisplayInfoSingleton.getInstance()
        this.smallIntegerSingletonFactory &lt;- SmallIntegerSingletonFactory.getInstance()
        this.gameGlobalsFactory &lt;- GameGlobalsFactory.getInstance()
        this.gdBehaviorUtil &lt;- GDBehaviorUtil.getInstance_jstatic()
        this.gdUtil &lt;- GDUtil.getInstance()
        this.gameGlobals &lt;- GDGameGlobals.getInstance()
        this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
        this.globals &lt;- GD1SpecialAnimationGlobals.getInstance()
        this.gdObjectsFactory &lt;- GD1GDObjectsFactory.getInstance()
        this.imageResources &lt;- GD1SpecialAnimationImageResources.getInstance()
        this.resources &lt;- GD1SpecialAnimationGDResources.getInstance()
        this.abeClientInformation &lt;- (box (GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION) :?&gt; AbeClientInformationInterface)
        this.scale &lt;- GD1LayoutUtil.getInstance().scale
        this.halfScale &lt;- (this.scale) / float32 (2.0f)
        this.scaleTouchButtons &lt;- GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f)
        ()
    
    static member getInstance() : GD1ExternalAction1GDNodes =
        if (JR.same(GD1ExternalAction1GDNodes.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD1ExternalAction1GDNodes.instance &lt;- (new GD1ExternalAction1GDNodes())
        (box (GD1ExternalAction1GDNodes.instance) :?&gt; GD1ExternalAction1GDNodes)


</xsl:text>
</xsl:template>
</xsl:stylesheet>
