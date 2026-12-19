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
<xsl:for-each select="$externals[position()=$external+1]"><xsl:variable name="id" select="number(substring(generate-id(),2))-65536"/><xsl:text>/*
</xsl:text><xsl:text> *externalLayouts - externalLayoutsGDNodes
</xsl:text><xsl:text> */
</xsl:text><xsl:text>// Generated Code Do Not Modify
</xsl:text><xsl:text>// package org.allbinary.game.canvas
</xsl:text><xsl:text>
</xsl:text><xsl:text>import "../../../../allbinary_java" for JObject, JException, JR, Exception, RuntimeException
</xsl:text><xsl:text>
</xsl:text><xsl:text>//LayoutExternalEvent name=</xsl:text><xsl:value-of select="$scene/name"/><xsl:text>
</xsl:text><xsl:text>class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode is JObject {
</xsl:text><xsl:text>  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode" }
</xsl:text><xsl:text>
</xsl:text><xsl:text>    static instance {
</xsl:text><xsl:text>    if (__instance_set == null) {
</xsl:text><xsl:text>      __instance_set = true
</xsl:text><xsl:text>      __instance = NullUtil.getInstance().NULL_OBJECT
</xsl:text><xsl:text>    }
</xsl:text><xsl:text>    return __instance
</xsl:text><xsl:text>  }
</xsl:text><xsl:text>  static instance=(value) {
</xsl:text><xsl:text>    __instance_set = true
</xsl:text><xsl:text>    __instance = value
</xsl:text><xsl:text>  }
</xsl:text><xsl:text>  logUtil { _logUtil }
</xsl:text><xsl:text>  logUtil=(value) { _logUtil = value }
</xsl:text><xsl:text>  commonStrings { _commonStrings }
</xsl:text><xsl:text>  commonStrings=(value) { _commonStrings = value }
</xsl:text><xsl:text>  stringUtil { _stringUtil }
</xsl:text><xsl:text>  stringUtil=(value) { _stringUtil = value }
</xsl:text><xsl:text>  nullUtil { _nullUtil }
</xsl:text><xsl:text>  nullUtil=(value) { _nullUtil = value }
</xsl:text><xsl:text>  arrayUtil { _arrayUtil }
</xsl:text><xsl:text>  arrayUtil=(value) { _arrayUtil = value }
</xsl:text><xsl:text>  gdUtil { _gdUtil }
</xsl:text><xsl:text>  gdUtil=(value) { _gdUtil = value }
</xsl:text><xsl:text>  gameGlobals { _gameGlobals }
</xsl:text><xsl:text>  gameGlobals=(value) { _gameGlobals = value }
</xsl:text><xsl:text>  globals { _globals }
</xsl:text><xsl:text>  globals=(value) { _globals = value }
</xsl:text><xsl:text>  gdObjectsFactory { _gdObjectsFactory }
</xsl:text><xsl:text>  gdObjectsFactory=(value) { _gdObjectsFactory = value }
</xsl:text><xsl:text>
</xsl:text><xsl:text>  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode() {
</xsl:text><xsl:text>    _logUtil = null
</xsl:text><xsl:text>    _commonStrings = null
</xsl:text><xsl:text>    _stringUtil = null
</xsl:text><xsl:text>    _nullUtil = null
</xsl:text><xsl:text>    _arrayUtil = null
</xsl:text><xsl:text>    _gdUtil = null
</xsl:text><xsl:text>    _gameGlobals = null
</xsl:text><xsl:text>    _globals = null
</xsl:text><xsl:text>    _gdObjectsFactory = null
</xsl:text><xsl:text>  }
</xsl:text><xsl:text>  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode() {
</xsl:text><xsl:text>        _logUtil = LogUtil.getInstance()
</xsl:text><xsl:text>        _commonStrings = CommonStrings.getInstance()
</xsl:text><xsl:text>        _stringUtil = StringUtil.getInstance()
</xsl:text><xsl:text>        _nullUtil = NullUtil.getInstance()
</xsl:text><xsl:text>        _arrayUtil = ArrayUtil.getInstance()
</xsl:text><xsl:text>        _gdUtil = GDUtil.getInstance()
</xsl:text><xsl:text>        _gameGlobals = GDGameGlobals.getInstance()
</xsl:text><xsl:text>        _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
</xsl:text><xsl:text>        _gdObjectsFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstance()
</xsl:text><xsl:text>  }
</xsl:text><xsl:text>    
</xsl:text><xsl:text>
</xsl:text><xsl:text>    static getInstance() {
</xsl:text><xsl:text>        if ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.instance == NullUtil.getInstance().NULL_OBJECT)) {
</xsl:text><xsl:text>            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.new()
</xsl:text><xsl:text>        }
</xsl:text><xsl:text>        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode.instance
</xsl:text><xsl:text>    }
</xsl:text><xsl:text>    
</xsl:text><xsl:text>    construct new() {
</xsl:text><xsl:text>    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode()
</xsl:text><xsl:text>        super()
</xsl:text><xsl:text>        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode()
</xsl:text><xsl:text>    }
</xsl:text><xsl:text>    
</xsl:text><xsl:text>
</xsl:text><xsl:text>    init(imageResources, resources) {
</xsl:text><xsl:text>        var jerror0 = Fiber.new {
</xsl:text><xsl:text>            _logUtil.putF(_commonStrings.START, this, _commonStrings.CONSTRUCTOR)
</xsl:text><xsl:text>            var scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
</xsl:text><xsl:text>            var scaleLayout = 1
</xsl:text><xsl:text>            var scaleTouchButtons = 1.0
</xsl:text><xsl:text>            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text>] != null)) {
</xsl:text><xsl:text>                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id"/><xsl:text>"))
</xsl:text><xsl:text>            }
</xsl:text><xsl:text>            var NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text> = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game77x</xsl:text><xsl:choose><xsl:when test="$external=0">39bc04b5</xsl:when><xsl:otherwise>64438d5</xsl:otherwise></xsl:choose><xsl:text>non_init_1.new(</xsl:text><xsl:value-of select="$id"/><xsl:text>)
</xsl:text><xsl:text>            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text>
</xsl:text><xsl:text>            _globals.</xsl:text><xsl:value-of select="name"/><xsl:text>GDNode = NODE_</xsl:text><xsl:value-of select="$id"/><xsl:text>
</xsl:text><xsl:text>            _logUtil.putF(_commonStrings.END, this, _commonStrings.CONSTRUCTOR)
</xsl:text><xsl:text>        }.try()
</xsl:text><xsl:text>        if (jerror0 != null) {
</xsl:text><xsl:text>            var e = JR.caught(jerror0)
</xsl:text><xsl:text>            _logUtil.put(_commonStrings.EXCEPTION, this, _commonStrings.CONSTRUCTOR, e)
</xsl:text><xsl:text>        }
</xsl:text><xsl:text>    }
</xsl:text><xsl:text>}
</xsl:text><xsl:text>
</xsl:text><xsl:text>import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
</xsl:text><xsl:text>import "../../../../org/allbinary/game/layout/GDNode" for GDNode
</xsl:text><xsl:text>import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
</xsl:text><xsl:text>import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
</xsl:text><xsl:text>import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
</xsl:text><xsl:text>import "../../../../org/allbinary/logic/NullUtil" for NullUtil
</xsl:text><xsl:text>import "../../../../org/allbinary/util/ArrayUtil" for ArrayUtil
</xsl:text><xsl:text>import "./GDGameGlobals" for GDGameGlobals
</xsl:text><xsl:text>import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
</xsl:text><xsl:text>import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:text>import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil
</xsl:text><xsl:text>import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources
</xsl:text><xsl:text>import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
</xsl:text><xsl:for-each select="instances"><xsl:text>import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="position()-1"/><xsl:text>CreateInstance" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="position()-1"/><xsl:text>CreateInstance
</xsl:text></xsl:for-each>
<xsl:text>
</xsl:text><xsl:text>class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game77x</xsl:text><xsl:choose><xsl:when test="$external=0">39bc04b5</xsl:when><xsl:otherwise>64438d5</xsl:otherwise></xsl:choose><xsl:text>non_init_1 is GDNode {
</xsl:text><xsl:text>  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game77x</xsl:text><xsl:choose><xsl:when test="$external=0">39bc04b5</xsl:when><xsl:otherwise>64438d5</xsl:otherwise></xsl:choose><xsl:text>non_init_1" }
</xsl:text><xsl:text>
</xsl:text><xsl:text>  imageResources { _imageResources }
</xsl:text><xsl:text>  imageResources=(value) { _imageResources = value }
</xsl:text><xsl:text>  resources { _resources }
</xsl:text><xsl:text>  resources=(value) { _resources = value }
</xsl:text><xsl:text>  EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id"/><xsl:text> { _EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id"/><xsl:text> }
</xsl:text><xsl:text>  EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id"/><xsl:text>=(value) { _EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id"/><xsl:text> = value }
</xsl:text><xsl:text>
</xsl:text><xsl:text>  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="61-$external"/><xsl:text>non_init_1() {
</xsl:text><xsl:text>    _imageResources = null
</xsl:text><xsl:text>    _resources = null
</xsl:text><xsl:text>    _EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id"/><xsl:text> = null
</xsl:text><xsl:text>  }
</xsl:text><xsl:text>  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="61-$external"/><xsl:text>non_init_1() {
</xsl:text><xsl:text>            
</xsl:text><xsl:text>            
</xsl:text><xsl:text>            
</xsl:text><xsl:text>  }
</xsl:text><xsl:text>        
</xsl:text><xsl:text>        construct new(jarg0) {
</xsl:text><xsl:text>    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="61-$external"/><xsl:text>non_init_1()
</xsl:text><xsl:text>            super(jarg0)
</xsl:text><xsl:text>            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$external"/><xsl:text>ExternalLinkLayoutGDNode_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="61-$external"/><xsl:text>non_init_1()
</xsl:text><xsl:text>            _imageResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getInstance()
</xsl:text><xsl:text>            _resources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getInstance()
</xsl:text><xsl:text>            _EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id"/><xsl:text> = "Event - nodeId=</xsl:text><xsl:value-of select="generate-id()"/><xsl:text> - </xsl:text><xsl:value-of select="$id"/><xsl:text> position=</xsl:text><xsl:value-of select="$external+1"/><xsl:text> totalRecursions=-1 type= disable="
</xsl:text><xsl:text>        }
</xsl:text><xsl:text>        
</xsl:text><xsl:text>
</xsl:text><xsl:text>        process() {
</xsl:text><xsl:text>            _logUtil.putF(JR.str(_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id"/><xsl:text>) + "</xsl:text><xsl:value-of select="name"/><xsl:text>", this, _commonStrings.PROCESS)
</xsl:text><xsl:for-each select="instances"><xsl:text>            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="position()-1"/><xsl:text>CreateInstance.getInstance().init(_imageResources, _resources)
</xsl:text></xsl:for-each>
<xsl:text>            return true
</xsl:text><xsl:text>        }
</xsl:text><xsl:text>}
</xsl:text></xsl:for-each></xsl:template>
</xsl:stylesheet>
