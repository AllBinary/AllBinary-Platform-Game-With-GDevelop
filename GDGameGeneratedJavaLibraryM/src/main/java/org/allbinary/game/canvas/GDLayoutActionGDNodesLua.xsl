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
<xsl:variable name="id0" select="number(substring(generate-id($actions[1]),2)) - 65536"/>
<xsl:variable name="id1" select="number(substring(generate-id($actions[2]),2)) - 65536"/>
<xsl:variable name="id2" select="number(substring(generate-id($actions[3]),2)) - 65536"/>
<xsl:variable name="id3" select="number(substring(generate-id($actions[4]),2)) - 65536"/>
<xsl:variable name="id4" select="number(substring(generate-id($actions[5]),2)) - 65536"/>
<xsl:variable name="id5" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="id6" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:variable name="id7" select="number(substring(generate-id($actions[8]),2)) - 65536"/>
<xsl:variable name="id8" select="number(substring(generate-id($actions[9]),2)) - 65536"/>
<xsl:variable name="id9" select="number(substring(generate-id($actions[10]),2)) - 65536"/>
<xsl:variable name="id10" select="number(substring(generate-id($actions[11]),2)) - 65536"/>
<xsl:variable name="id11" select="number(substring(generate-id($actions[12]),2)) - 65536"/>
<xsl:variable name="id12" select="number(substring(generate-id($actions[13]),2)) - 65536"/>
<xsl:variable name="id13" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="id14" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="id15" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="id16" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="id17" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="id18" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="id19" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="id20" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="id21" select="number(substring(generate-id($actions[22]),2)) - 65536"/>
<xsl:variable name="id22" select="number(substring(generate-id($actions[23]),2)) - 65536"/>
<xsl:variable name="id23" select="number(substring(generate-id($actions[24]),2)) - 65536"/>
<xsl:variable name="id24" select="number(substring(generate-id($actions[25]),2)) - 65536"/>
<xsl:variable name="id25" select="number(substring(generate-id($actions[26]),2)) - 65536"/>
<xsl:variable name="id26" select="number(substring(generate-id($actions[27]),2)) - 65536"/>
<xsl:variable name="id27" select="number(substring(generate-id($actions[28]),2)) - 65536"/>
<xsl:variable name="id28" select="number(substring(generate-id($actions[29]),2)) - 65536"/>
<xsl:variable name="id29" select="number(substring(generate-id($actions[30]),2)) - 65536"/>
<xsl:variable name="id30" select="number(substring(generate-id($actions[31]),2)) - 65536"/>
<xsl:variable name="id31" select="number(substring(generate-id($actions[32]),2)) - 65536"/>
<xsl:variable name="id32" select="number(substring(generate-id($actions[33]),2)) - 65536"/>
<xsl:variable name="id33" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="id34" select="number(substring(generate-id($actions[35]),2)) - 65536"/>
<xsl:variable name="id35" select="number(substring(generate-id($actions[36]),2)) - 65536"/>
<xsl:variable name="id36" select="number(substring(generate-id($actions[37]),2)) - 65536"/>
<xsl:variable name="id37" select="number(substring(generate-id($actions[38]),2)) - 65536"/>
<xsl:variable name="id38" select="number(substring(generate-id($actions[39]),2)) - 65536"/>
<xsl:variable name="id39" select="number(substring(generate-id($actions[40]),2)) - 65536"/>
<xsl:variable name="id40" select="number(substring(generate-id($actions[41]),2)) - 65536"/>
<xsl:variable name="id41" select="number(substring(generate-id($actions[42]),2)) - 65536"/>
<xsl:variable name="id42" select="number(substring(generate-id($actions[43]),2)) - 65536"/>
<xsl:variable name="id43" select="number(substring(generate-id($actions[44]),2)) - 65536"/>
<xsl:variable name="id44" select="number(substring(generate-id($actions[45]),2)) - 65536"/>
<xsl:variable name="id45" select="number(substring(generate-id($actions[46]),2)) - 65536"/>
<xsl:variable name="id46" select="number(substring(generate-id($actions[47]),2)) - 65536"/>
<xsl:variable name="id47" select="number(substring(generate-id($actions[48]),2)) - 65536"/>
<xsl:variable name="id48" select="number(substring(generate-id($actions[49]),2)) - 65536"/>
<xsl:variable name="id49" select="number(substring(generate-id($actions[50]),2)) - 65536"/>
<xsl:variable name="id50" select="number(substring(generate-id($actions[51]),2)) - 65536"/>
<xsl:variable name="id51" select="number(substring(generate-id($actions[52]),2)) - 65536"/>
<xsl:variable name="id52" select="number(substring(generate-id($actions[53]),2)) - 65536"/>
<xsl:variable name="id53" select="number(substring(generate-id($actions[54]),2)) - 65536"/>
<xsl:variable name="id54" select="number(substring(generate-id($actions[55]),2)) - 65536"/>
<xsl:variable name="id55" select="number(substring(generate-id($actions[56]),2)) - 65536"/>
<xsl:variable name="id56" select="number(substring(generate-id($actions[57]),2)) - 65536"/>
<xsl:variable name="id57" select="number(substring(generate-id($actions[58]),2)) - 65536"/>
<xsl:variable name="id58" select="number(substring(generate-id($actions[59]),2)) - 65536"/>
<xsl:variable name="id59" select="number(substring(generate-id($actions[60]),2)) - 65536"/>
<xsl:variable name="id60" select="number(substring(generate-id($actions[61]),2)) - 65536"/>
<xsl:variable name="id61" select="number(substring(generate-id($actions[62]),2)) - 65536"/>
<xsl:variable name="id62" select="number(substring(generate-id($actions[63]),2)) - 65536"/>
<xsl:variable name="id63" select="number(substring(generate-id($actions[64]),2)) - 65536"/>
<xsl:variable name="id64" select="number(substring(generate-id($actions[65]),2)) - 65536"/>
<xsl:variable name="id65" select="number(substring(generate-id($actions[66]),2)) - 65536"/>
<xsl:variable name="id66" select="number(substring(generate-id($actions[67]),2)) - 65536"/>
<xsl:variable name="id67" select="number(substring(generate-id($actions[68]),2)) - 65536"/>
<xsl:variable name="id68" select="number(substring(generate-id($actions[69]),2)) - 65536"/>
<xsl:variable name="id69" select="number(substring(generate-id($actions[70]),2)) - 65536"/>
<xsl:variable name="id70" select="number(substring(generate-id($actions[71]),2)) - 65536"/>
<xsl:variable name="id71" select="number(substring(generate-id($actions[72]),2)) - 65536"/>
<xsl:variable name="id72" select="number(substring(generate-id($actions[73]),2)) - 65536"/>
<xsl:variable name="id73" select="number(substring(generate-id($actions[74]),2)) - 65536"/>
<xsl:variable name="id74" select="number(substring(generate-id($actions[75]),2)) - 65536"/>
<xsl:variable name="id75" select="number(substring(generate-id($actions[76]),2)) - 65536"/>
<xsl:variable name="id76" select="number(substring(generate-id($actions[77]),2)) - 65536"/>
<xsl:variable name="id77" select="number(substring(generate-id($actions[78]),2)) - 65536"/>
<xsl:variable name="id78" select="number(substring(generate-id($actions[79]),2)) - 65536"/>
<xsl:variable name="id79" select="number(substring(generate-id($actions[80]),2)) - 65536"/>
<xsl:variable name="id80" select="number(substring(generate-id($actions[81]),2)) - 65536"/>
<xsl:variable name="id81" select="number(substring(generate-id($actions[82]),2)) - 65536"/>
<xsl:variable name="id82" select="number(substring(generate-id($actions[83]),2)) - 65536"/>
<xsl:variable name="id83" select="number(substring(generate-id($actions[84]),2)) - 65536"/>
<xsl:variable name="id84" select="number(substring(generate-id($actions[85]),2)) - 65536"/>
<xsl:variable name="id85" select="number(substring(generate-id($actions[86]),2)) - 65536"/>
<xsl:variable name="id86" select="number(substring(generate-id($actions[87]),2)) - 65536"/>
<xsl:variable name="id87" select="number(substring(generate-id($actions[88]),2)) - 65536"/>
<xsl:variable name="id88" select="number(substring(generate-id($actions[89]),2)) - 65536"/>
<xsl:variable name="id89" select="number(substring(generate-id($actions[90]),2)) - 65536"/>
<xsl:variable name="id90" select="number(substring(generate-id($actions[91]),2)) - 65536"/>
<xsl:variable name="id91" select="number(substring(generate-id($actions[92]),2)) - 65536"/>
<xsl:variable name="id92" select="number(substring(generate-id($actions[93]),2)) - 65536"/>
<xsl:variable name="id93" select="number(substring(generate-id($actions[94]),2)) - 65536"/>
<xsl:variable name="id94" select="number(substring(generate-id($actions[95]),2)) - 65536"/>
<xsl:variable name="id95" select="number(substring(generate-id($actions[96]),2)) - 65536"/>
<xsl:variable name="id96" select="number(substring(generate-id($actions[97]),2)) - 65536"/>
<xsl:variable name="id97" select="number(substring(generate-id($actions[98]),2)) - 65536"/>
<xsl:variable name="id98" select="number(substring(generate-id($actions[99]),2)) - 65536"/>
<xsl:variable name="id99" select="number(substring(generate-id($actions[100]),2)) - 65536"/>
<xsl:variable name="id100" select="number(substring(generate-id($actions[101]),2)) - 65536"/>
<xsl:variable name="id101" select="number(substring(generate-id($actions[102]),2)) - 65536"/>
<xsl:variable name="id102" select="number(substring(generate-id($actions[103]),2)) - 65536"/>
<xsl:variable name="id103" select="number(substring(generate-id($actions[104]),2)) - 65536"/>
<xsl:variable name="id104" select="number(substring(generate-id($actions[105]),2)) - 65536"/>
<xsl:variable name="id105" select="number(substring(generate-id($actions[106]),2)) - 65536"/>
<xsl:variable name="id106" select="number(substring(generate-id($actions[107]),2)) - 65536"/>
<xsl:variable name="id107" select="number(substring(generate-id($actions[108]),2)) - 65536"/>
<xsl:variable name="id108" select="number(substring(generate-id($actions[109]),2)) - 65536"/>
<xsl:variable name="id109" select="number(substring(generate-id($actions[110]),2)) - 65536"/>
<xsl:variable name="id110" select="number(substring(generate-id($actions[111]),2)) - 65536"/>
<xsl:variable name="id111" select="number(substring(generate-id($actions[112]),2)) - 65536"/>
<xsl:variable name="id112" select="number(substring(generate-id($actions[113]),2)) - 65536"/>
<xsl:variable name="id113" select="number(substring(generate-id($actions[114]),2)) - 65536"/>
<xsl:variable name="id114" select="number(substring(generate-id($actions[115]),2)) - 65536"/>
<xsl:variable name="id115" select="number(substring(generate-id($actions[116]),2)) - 65536"/>
<xsl:variable name="id116" select="number(substring(generate-id($actions[117]),2)) - 65536"/>
<xsl:variable name="id117" select="number(substring(generate-id($actions[118]),2)) - 65536"/>
<xsl:variable name="id118" select="number(substring(generate-id($actions[119]),2)) - 65536"/>
<xsl:variable name="id119" select="number(substring(generate-id($actions[120]),2)) - 65536"/>
<xsl:variable name="id120" select="number(substring(generate-id($actions[121]),2)) - 65536"/>
<xsl:variable name="id121" select="number(substring(generate-id($actions[122]),2)) - 65536"/>
<xsl:variable name="id122" select="number(substring(generate-id($actions[123]),2)) - 65536"/>
<xsl:variable name="id123" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:variable name="id124" select="number(substring(generate-id($actions[125]),2)) - 65536"/>
<xsl:variable name="id125" select="number(substring(generate-id($actions[126]),2)) - 65536"/>
<xsl:variable name="id126" select="number(substring(generate-id($actions[127]),2)) - 65536"/>
<xsl:variable name="id127" select="number(substring(generate-id($actions[128]),2)) - 65536"/>
<xsl:variable name="id128" select="number(substring(generate-id($actions[129]),2)) - 65536"/>
<xsl:template match="/game"><xsl:choose>
<xsl:when test="$index = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 1"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:text>--objectsGroupsAsString=,Enemy,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GD0SpecialAnimationActionGDNodes = {}
package.loaded["org.allbinary.game.canvas.GD0SpecialAnimationActionGDNodes"] = GD0SpecialAnimationActionGDNodes

require("java.lang.String")
local function java_lazy(name)
    local module
    return setmetatable({}, {__jmodule = name,
        __index = function(_, key) module = module or require(name) return module[key] end,
        __newindex = function(_, key, value) module = module or require(name) module[key] = value end})
end
local function java_real(class)
    local metatable = type(class) == "table" and getmetatable(class)
    if metatable and rawget(metatable, "__jmodule") then return require(metatable.__jmodule) end
    return class
end

local Canvas = java_lazy("javax.microedition.lcdui.Canvas")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local Image = java_lazy("javax.microedition.lcdui.Image")
local JSONArray = java_lazy("org.json.me.JSONArray")
local JSONObject = java_lazy("org.json.me.JSONObject")
local JSONTokener = java_lazy("org.json.me.JSONTokener")
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local AnimationBehavior = java_lazy("org.allbinary.animation.AnimationBehavior")
local SpecialAnimation = require("org.allbinary.animation.special.SpecialAnimation")
local GameGlobalsFactory = java_lazy("org.allbinary.canvas.GameGlobalsFactory")
local GameCommandsFactory = java_lazy("org.allbinary.game.commands.GameCommandsFactory")
local GDGameCommandFactory = java_lazy("org.allbinary.game.GDGameCommandFactory")
local GameInfo = java_lazy("org.allbinary.game.GameInfo")
local GDExtensionGDNodes = java_lazy("org.allbinary.game.canvas.GDExtensionGDNodes")
local GDStructure = java_lazy("org.allbinary.game.configuration.persistance.GDStructure")
local JSONPersistance = java_lazy("org.allbinary.game.configuration.persistance.JSONPersistance")
local AllBinaryGameCanvas = java_lazy("org.allbinary.game.displayable.canvas.AllBinaryGameCanvas")
local GameInputProcessor = java_lazy("org.allbinary.game.input.GameInputProcessor")
local InputFactory = java_lazy("org.allbinary.game.input.InputFactory")
local GameKeyEvent = java_lazy("org.allbinary.game.input.event.GameKeyEvent")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
local TempGameLayerUtil = java_lazy("org.allbinary.game.layer.special.TempGameLayerUtil")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local GDObjectFactory = java_lazy("org.allbinary.game.layout.GDObjectFactory")
local GDGameLayerFactory = java_lazy("org.allbinary.game.layer.GDGameLayerFactory")
local GroupLayerManagerListener = java_lazy("org.allbinary.game.layer.identification.GroupLayerManagerListener")
local GDConditionWithGroupActions = java_lazy("org.allbinary.game.layer.special.GDConditionWithGroupActions")
local GDPrimitiveDrawing = java_lazy("org.allbinary.game.layer.GDPrimitiveDrawing")
local GDRectOnlyPrimitiveDrawing = java_lazy("org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing")
local GDPrimitiveDrawingLinesOnly = java_lazy("org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly")
local GDPrimitiveDrawingLinesOnlyAnimationFactory = java_lazy("org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory")
local GDPrimitiveDrawingAnimationFactory = java_lazy("org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory")
local GDRectOnlyPrimitiveDrawingAnimationFactory = java_lazy("org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory")
local DragVelocityBehavior = java_lazy("org.allbinary.game.physics.velocity.DragVelocityBehavior")
local NoDragVelocityBehavior = java_lazy("org.allbinary.game.physics.velocity.NoDragVelocityBehavior")
local MyRandomFactory = java_lazy("org.allbinary.game.rand.MyRandomFactory")
local BasicHighScoresFactory = java_lazy("org.allbinary.game.score.BasicHighScoresFactory")
local HighScore = java_lazy("org.allbinary.game.score.HighScore")
local HighScoreNamePersistanceSingleton = java_lazy("org.allbinary.game.score.HighScoreNamePersistanceSingleton")
local HighScores = java_lazy("org.allbinary.game.score.HighScores")
local HighScoresHelperBase = java_lazy("org.allbinary.game.score.HighScoresHelperBase")
local HighScoresResultsListener = java_lazy("org.allbinary.game.score.HighScoresResultsListener")
local HighScoreUtil = java_lazy("org.allbinary.game.score.displayable.HighScoreUtil")
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local ProgressCanvasFactory = java_lazy("org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local SmallBasicColorCacheFactory = java_lazy("org.allbinary.graphics.color.SmallBasicColorCacheFactory")
local BasicColorUtil = java_lazy("org.allbinary.graphics.color.BasicColorUtil")
local MyCanvas = java_lazy("org.allbinary.graphics.displayable.MyCanvas")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local MyCommandsFactory = java_lazy("org.allbinary.graphics.displayable.command.MyCommandsFactory")
local VirtualKeyboardEventHandler = java_lazy("org.allbinary.input.event.VirtualKeyboardEventHandler")
local MotionGestureEvent = java_lazy("org.allbinary.input.motion.gesture.observer.MotionGestureEvent")
local AllBinaryLayerManager = java_lazy("org.allbinary.layer.AllBinaryLayerManager")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local FileSystem = java_lazy("org.allbinary.logic.io.file.FileSystem")
local AbeClientInformationInterface = java_lazy("org.allbinary.logic.system.security.licensing.AbeClientInformationInterface")
local Sound = java_lazy("org.allbinary.media.audio.Sound")
local NoDecimalTrigTable = java_lazy("org.allbinary.math.NoDecimalTrigTable")
local GameTickTimeDelayHelper = java_lazy("org.allbinary.time.GameTickTimeDelayHelper")
local GameTickTimeDelayHelperFactory = java_lazy("org.allbinary.time.GameTickTimeDelayHelperFactory")
local TimeDelayHelper = java_lazy("org.allbinary.time.TimeDelayHelper")
local ArrayUtil = java_lazy("org.allbinary.util.ArrayUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local TsUtil = java_lazy("org.allbinary.TsUtil")
local PlayerComposite = java_lazy("org.allbinary.media.audio.PlayerComposite")
local SecondaryThreadPool = java_lazy("org.allbinary.thread.SecondaryThreadPool")
local GDBehaviorUtil = java_lazy("org.allbinary.game.layer.behavior.GDBehaviorUtil")
local PathFindingBehavior = java_lazy("org.allbinary.game.layer.behavior.PathFindingBehavior")
local CollidableDestroyableDamageableLayer = java_lazy("org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer")
local PathFindingThreadPool = java_lazy("org.allbinary.thread.PathFindingThreadPool")
local SmallIntegerSingletonFactory = java_lazy("org.allbinary.logic.math.SmallIntegerSingletonFactory")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action1GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GD0Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD0Action0GDNodes")
local GDGameGlobals = java_lazy("org.allbinary.game.canvas.GDGameGlobals")

-- Java library Throwable. tostring gives the message like Java getMessage.
local function java_exception(className, message, cause)
    if cause == nil and type(message) == "table" then
        cause = message
        message = tostring(message)
    end
    local exception = {className = className, message = message, cause = cause}
    function exception:getMessage() return self.message end
    function exception:getCause() return self.cause end
    function exception:printStackTrace() print(debug.traceback(tostring(self))) end
    return setmetatable(exception, {__tostring = function(self) if self.message ~= nil then return tostring(self.message) end return self.className end})
end

-- Sub interfaces: the interface tables a class implements (java_interfaces) and the interfaces they extend
local function java_is_interface(interface, name, depth)
    interface = java_real(interface)
    if type(interface) ~= "table" or depth &gt; 32 then return false end
    if rawget(interface, "className") == name then return true end
    local interfaces = rawget(interface, "java_interfaces")
    if interfaces ~= nil then
        for _, each in pairs(interfaces()) do if java_is_interface(each, name, depth + 1) then return true end end
    end
    local parent = getmetatable(interface)
    return parent ~= nil and parent.__index ~= interface and java_is_interface(parent.__index, name, depth + 1)
end

local function java_class_matches(class, name)
    while type(class) == "table" do
        class = java_real(class)
        if rawget(class, "className") == name then return true end
        local implements = rawget(class, "java_implements")
        if implements ~= nil and string.find(implements, " " .. name .. " ", 1, true) then return true end
        local interfaces = rawget(class, "java_interfaces")
        if interfaces ~= nil then
            for _, each in pairs(interfaces()) do if java_is_interface(each, name, 0) then return true end end
        end
        local parent = getmetatable(class)
        if parent ~= nil then class = parent.__index
        else
            local index = rawget(class, "__index")
            if index ~= class then class = index else class = nil end
        end
    end
    return false
end
local java_type_matches = setmetatable({}, {__mode = "k"})
local function java_is(object, name)
    if type(object) ~= "table" then return false end
    local class = getmetatable(object)
    if type(class) ~= "table" then return false end
    local matches = java_type_matches[class]
    if matches and matches[name] then return true end
    if not java_class_matches(class, name) then return false end
    if not matches then matches = {}; java_type_matches[class] = matches end
    matches[name] = true
    return true
end

local function java_super_init(base, self, ...)
    local proxy = getmetatable(base)
    if type(proxy) == "table" and rawget(proxy, "__jmodule") then base = require(proxy.__jmodule) end
    local init = rawget(base, "_jinit")
    if init ~= nil then return init(self, ...) end
    if base.new ~= nil then
        local object = base.new(...)
        if type(object) == "table" then
            for key, value in pairs(object) do if rawget(self, key) == nil then self[key] = value end end
        end
    end
end

local function java_overload(class, name, count, test, signature)
    local parent = getmetatable(class)
    local base = parent and parent.__index
    if type(base) ~= "table" or base == class then return end
    local override = rawget(class, name)
    local mangled = name .. "_j" .. count
    local signatureKey = mangled .. "__jsignature"
    -- an inherited overload with the same count and other parameter types (Control.drawBackground(hDC, rect, pixel, tx, ty)
    -- and Canvas.drawBackground(gc, x, y, width, height)) is called when the arguments do not match the override.
    -- The inherited method is found at the first call (the base class can still be loading at definition time) and kept:
    -- false when there is none or it has the same Java parameter types (an override, not an overload), then no type test
    local resolved = nil
    local function resolve()
        local inherited = base[mangled]
        if inherited == nil then local plain = base[name] if plain ~= nil and plain ~= base[name .. "__jdispatcher"] then inherited = plain end end
        if inherited == nil or inherited == override then return false end
        if signature ~= nil then
            local current = base
            while type(current) == "table" do
                if rawget(current, mangled) ~= nil then
                    if rawget(current, signatureKey) == signature then return false end
                    break
                end
                local up = getmetatable(current)
                up = up and up.__index
                if up == current then up = nil end
                current = up
            end
        end
        return inherited
    end
    local typed = function(self, ...)
        if resolved == nil then resolved = resolve() end
        if resolved == false or test == nil or test(...) then return override(self, ...) end
        return resolved(self, ...)
    end
    class[mangled] = typed
    if signature ~= nil then class[signatureKey] = signature end
    -- the inherited method is looked up at the call: the base class can still be loading (require cycle)
    local dispatcher = function(self, ...)
        if select("#", ...) == count then return typed(self, ...) end
        local inherited = base[name]
        if inherited == nil then return override(self, ...) end
        return inherited(self, ...)
    end
    class[name] = dispatcher
    class[name .. "__jdispatcher"] = dispatcher
end

local function java_idiv(a, b)
    local q = a / b
    if q &lt; 0 then return math.ceil(q) end
    return math.floor(q)
end

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        local q = a // b
        if q &lt; 0 and q * b ~= a then q = q + 1 end
        return q
    end
    return a / b
end

local function java_int(value)
    -- a char (1 character string) whose type the converter did not know: (byte) name.charAt(i)
    if type(value) == "string" then
        local ok, code = pcall(utf8.codepoint, value)
        if ok and code ~= nil then return code end
        return string.byte(value) or 0
    end
    if value &lt; 0 then return math.tointeger(math.ceil(value)) end
    return math.tointeger(math.floor(value))
end

--LayoutAction name=Phase1
-- class table GD0SpecialAnimationActionGDNodes is declared before the requires
GD0SpecialAnimationActionGDNodes.__index = GD0SpecialAnimationActionGDNodes
GD0SpecialAnimationActionGDNodes.className = "GD0SpecialAnimationActionGDNodes"
GD0SpecialAnimationActionGDNodes.javaClassName = "org.allbinary.game.canvas.GD0SpecialAnimationActionGDNodes"
setmetatable(GD0SpecialAnimationActionGDNodes, {__index = SpecialAnimation})

function GD0SpecialAnimationActionGDNodes:_init_fields()
    self.gdUtil_pGD0SpecialAnimationActionGDNodes = GDUtil.getInstance()
    self.gameGlobals_pGD0SpecialAnimationActionGDNodes = GDGameGlobals.getInstance()
    self.gdExtensionGDNodes_pGD0SpecialAnimationActionGDNodes = GDExtensionGDNodes.getInstance()
    self.abeClientInformation_pGD0SpecialAnimationActionGDNodes = GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION
end


function GD0SpecialAnimationActionGDNodes.getInstance()
        if rawequal(GD0SpecialAnimationActionGDNodes.instance_f, NullUtil.getInstance().NULL_OBJECT) then
            GD0SpecialAnimationActionGDNodes.instance_f = GD0SpecialAnimationActionGDNodes.new()
        end
        return GD0SpecialAnimationActionGDNodes.instance_f
end


function GD0SpecialAnimationActionGDNodes._jinit(self)
    java_super_init(SpecialAnimation, self, AnimationBehavior.getInstance())
    GD0SpecialAnimationActionGDNodes._init_fields(self)
        -- super(...) made self above
        local try_ok, try_error, try_value = pcall(function()
            self.logUtil:putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
            local scale = GD0LayoutUtil.getInstance().scale
            local scaleLayout = 1
            local scaleTouchButtons = 1.0
            local globalImageResources = GDGlobalSpecialAnimationImageResources.getInstanceOrCreate()
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id0"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id1"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id2"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id3"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id4"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id5"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id6"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id7"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id8"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id9"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id10"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id11"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id12"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id13"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id14"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id15"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id16"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id17"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id18"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id19"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id20"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id21"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id22"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id23"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id24"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id25"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id26"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id27"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id28"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id29"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id30"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id31"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id32"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id33"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id34"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id35"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id36"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id37"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id38"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id39"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id40"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id41"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id42"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id43"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id44"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id45"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id46"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id47"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id48"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id49"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id50"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id51"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id52"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id53"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id54"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id55"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id56"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id57"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id58"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id59"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id60"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id61"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id62"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id63"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id64"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id65"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id66"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id67"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id68"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id69"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id70"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id71"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id72"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id73"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id74"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id75"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id76"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id77"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id78"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id79"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id79"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id79"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id79"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id80"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id80"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id80"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id80"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id81"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id81"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id81"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id81"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id82"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id83"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id83"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id83"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id83"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id84"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id84"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id84"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id84"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id85"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id85"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id85"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id85"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id86"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id86"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id86"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id86"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id87"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id88"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id89"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id90"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id91"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id92"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id93"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id94"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id95"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id96"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id97"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id98"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id99"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id100"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id101"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id101"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id101"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id101"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id102"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id102"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id102"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id102"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id103"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id103"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id103"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id103"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id104"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id104"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id104"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id104"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id105"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id105"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id105"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id105"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id106"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id106"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id106"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id106"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id107"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id107"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id107"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id107"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id108"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id109"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id109"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id109"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id109"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id110"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id110"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id110"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id110"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id111"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id112"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id113"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id114"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id115"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id116"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id117"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id118"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id119"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id119"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id119"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id119"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id120"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id120"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id120"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id120"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id121"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id121"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id121"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id121"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id122"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id123"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id123"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id123"/><xsl:text> + 1] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id123"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id124"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id124"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id124"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id124"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id125"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id125"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id125"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id125"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id126"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id127"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id128"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD0SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD0SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text> + 1] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>
            self.logUtil:putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        end
    return self
end

function GD0SpecialAnimationActionGDNodes.new(...)
    local self = setmetatable({}, GD0SpecialAnimationActionGDNodes)
    GD0SpecialAnimationActionGDNodes._jinit(self, ...)
    return self
end

GD0SpecialAnimationActionGDNodes.instance_f = NullUtil.getInstance().NULL_OBJECT

return GD0SpecialAnimationActionGDNodes

</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GD1SpecialAnimationActionGDNodes = {}
package.loaded["org.allbinary.game.canvas.GD1SpecialAnimationActionGDNodes"] = GD1SpecialAnimationActionGDNodes

require("java.lang.String")
local function java_lazy(name)
    local module
    return setmetatable({}, {__jmodule = name,
        __index = function(_, key) module = module or require(name) return module[key] end,
        __newindex = function(_, key, value) module = module or require(name) module[key] = value end})
end
local function java_real(class)
    local metatable = type(class) == "table" and getmetatable(class)
    if metatable and rawget(metatable, "__jmodule") then return require(metatable.__jmodule) end
    return class
end

local Canvas = java_lazy("javax.microedition.lcdui.Canvas")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local Image = java_lazy("javax.microedition.lcdui.Image")
local JSONArray = java_lazy("org.json.me.JSONArray")
local JSONObject = java_lazy("org.json.me.JSONObject")
local JSONTokener = java_lazy("org.json.me.JSONTokener")
local AndroidUtil = java_lazy("org.allbinary.AndroidUtil")
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local GDConfig = java_lazy("org.allbinary.game.layout.GDConfig")
local AnimationBehavior = java_lazy("org.allbinary.animation.AnimationBehavior")
local SpecialAnimation = require("org.allbinary.animation.special.SpecialAnimation")
local GameGlobalsFactory = java_lazy("org.allbinary.canvas.GameGlobalsFactory")
local GameCommandsFactory = java_lazy("org.allbinary.game.commands.GameCommandsFactory")
local GDGameCommandFactory = java_lazy("org.allbinary.game.GDGameCommandFactory")
local GameInfo = java_lazy("org.allbinary.game.GameInfo")
local GDExtensionGDNodes = java_lazy("org.allbinary.game.canvas.GDExtensionGDNodes")
local GDStructure = java_lazy("org.allbinary.game.configuration.persistance.GDStructure")
local JSONPersistance = java_lazy("org.allbinary.game.configuration.persistance.JSONPersistance")
local AllBinaryGameCanvas = java_lazy("org.allbinary.game.displayable.canvas.AllBinaryGameCanvas")
local GameInputProcessor = java_lazy("org.allbinary.game.input.GameInputProcessor")
local InputFactory = java_lazy("org.allbinary.game.input.InputFactory")
local GameKeyEvent = java_lazy("org.allbinary.game.input.event.GameKeyEvent")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDNode = java_lazy("org.allbinary.game.layout.GDNode")
local TempGameLayerUtil = java_lazy("org.allbinary.game.layer.special.TempGameLayerUtil")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local AllBinaryGameLayerManager = java_lazy("org.allbinary.game.layer.AllBinaryGameLayerManager")
local GDObjectFactory = java_lazy("org.allbinary.game.layout.GDObjectFactory")
local GDGameLayerFactory = java_lazy("org.allbinary.game.layer.GDGameLayerFactory")
local GroupLayerManagerListener = java_lazy("org.allbinary.game.layer.identification.GroupLayerManagerListener")
local GDConditionWithGroupActions = java_lazy("org.allbinary.game.layer.special.GDConditionWithGroupActions")
local GDPrimitiveDrawing = java_lazy("org.allbinary.game.layer.GDPrimitiveDrawing")
local GDRectOnlyPrimitiveDrawing = java_lazy("org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing")
local GDPrimitiveDrawingLinesOnly = java_lazy("org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly")
local GDPrimitiveDrawingLinesOnlyAnimationFactory = java_lazy("org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory")
local GDPrimitiveDrawingAnimationFactory = java_lazy("org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory")
local GDRectOnlyPrimitiveDrawingAnimationFactory = java_lazy("org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory")
local DragVelocityBehavior = java_lazy("org.allbinary.game.physics.velocity.DragVelocityBehavior")
local NoDragVelocityBehavior = java_lazy("org.allbinary.game.physics.velocity.NoDragVelocityBehavior")
local MyRandomFactory = java_lazy("org.allbinary.game.rand.MyRandomFactory")
local BasicHighScoresFactory = java_lazy("org.allbinary.game.score.BasicHighScoresFactory")
local HighScore = java_lazy("org.allbinary.game.score.HighScore")
local HighScoreNamePersistanceSingleton = java_lazy("org.allbinary.game.score.HighScoreNamePersistanceSingleton")
local HighScores = java_lazy("org.allbinary.game.score.HighScores")
local HighScoresHelperBase = java_lazy("org.allbinary.game.score.HighScoresHelperBase")
local HighScoresResultsListener = java_lazy("org.allbinary.game.score.HighScoresResultsListener")
local HighScoreUtil = java_lazy("org.allbinary.game.score.displayable.HighScoreUtil")
local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local ProgressCanvasFactory = java_lazy("org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local SmallBasicColorCacheFactory = java_lazy("org.allbinary.graphics.color.SmallBasicColorCacheFactory")
local BasicColorUtil = java_lazy("org.allbinary.graphics.color.BasicColorUtil")
local MyCanvas = java_lazy("org.allbinary.graphics.displayable.MyCanvas")
local GameTickDisplayInfoSingleton = java_lazy("org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
local MyCommandsFactory = java_lazy("org.allbinary.graphics.displayable.command.MyCommandsFactory")
local VirtualKeyboardEventHandler = java_lazy("org.allbinary.input.event.VirtualKeyboardEventHandler")
local MotionGestureEvent = java_lazy("org.allbinary.input.motion.gesture.observer.MotionGestureEvent")
local AllBinaryLayerManager = java_lazy("org.allbinary.layer.AllBinaryLayerManager")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local FileSystem = java_lazy("org.allbinary.logic.io.file.FileSystem")
local AbeClientInformationInterface = java_lazy("org.allbinary.logic.system.security.licensing.AbeClientInformationInterface")
local Sound = java_lazy("org.allbinary.media.audio.Sound")
local NoDecimalTrigTable = java_lazy("org.allbinary.math.NoDecimalTrigTable")
local GameTickTimeDelayHelper = java_lazy("org.allbinary.time.GameTickTimeDelayHelper")
local GameTickTimeDelayHelperFactory = java_lazy("org.allbinary.time.GameTickTimeDelayHelperFactory")
local TimeDelayHelper = java_lazy("org.allbinary.time.TimeDelayHelper")
local ArrayUtil = java_lazy("org.allbinary.util.ArrayUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local TsUtil = java_lazy("org.allbinary.TsUtil")
local PlayerComposite = java_lazy("org.allbinary.media.audio.PlayerComposite")
local SecondaryThreadPool = java_lazy("org.allbinary.thread.SecondaryThreadPool")
local GDBehaviorUtil = java_lazy("org.allbinary.game.layer.behavior.GDBehaviorUtil")
local PathFindingBehavior = java_lazy("org.allbinary.game.layer.behavior.PathFindingBehavior")
local CollidableDestroyableDamageableLayer = java_lazy("org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer")
local PathFindingThreadPool = java_lazy("org.allbinary.thread.PathFindingThreadPool")
local SmallIntegerSingletonFactory = java_lazy("org.allbinary.logic.math.SmallIntegerSingletonFactory")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")
local GD1Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD1Action1GDNodes")
local GD1Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD1Action0GDNodes")
local GD1Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD1Action0GDNodes")
local GD1Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD1Action0GDNodes")
local GD1Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD1Action1GDNodes")
local GD1Action1GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD1Action1GDNodes")
local GD1Action0GDNodes = java_lazy("org.allbinary.game.canvas.node.action.GD1Action0GDNodes")
local GDGameGlobals = java_lazy("org.allbinary.game.canvas.GDGameGlobals")

-- Java library Throwable. tostring gives the message like Java getMessage.
local function java_exception(className, message, cause)
    if cause == nil and type(message) == "table" then
        cause = message
        message = tostring(message)
    end
    local exception = {className = className, message = message, cause = cause}
    function exception:getMessage() return self.message end
    function exception:getCause() return self.cause end
    function exception:printStackTrace() print(debug.traceback(tostring(self))) end
    return setmetatable(exception, {__tostring = function(self) if self.message ~= nil then return tostring(self.message) end return self.className end})
end

-- Sub interfaces: the interface tables a class implements (java_interfaces) and the interfaces they extend
local function java_is_interface(interface, name, depth)
    interface = java_real(interface)
    if type(interface) ~= "table" or depth &gt; 32 then return false end
    if rawget(interface, "className") == name then return true end
    local interfaces = rawget(interface, "java_interfaces")
    if interfaces ~= nil then
        for _, each in pairs(interfaces()) do if java_is_interface(each, name, depth + 1) then return true end end
    end
    local parent = getmetatable(interface)
    return parent ~= nil and parent.__index ~= interface and java_is_interface(parent.__index, name, depth + 1)
end

local function java_class_matches(class, name)
    while type(class) == "table" do
        class = java_real(class)
        if rawget(class, "className") == name then return true end
        local implements = rawget(class, "java_implements")
        if implements ~= nil and string.find(implements, " " .. name .. " ", 1, true) then return true end
        local interfaces = rawget(class, "java_interfaces")
        if interfaces ~= nil then
            for _, each in pairs(interfaces()) do if java_is_interface(each, name, 0) then return true end end
        end
        local parent = getmetatable(class)
        if parent ~= nil then class = parent.__index
        else
            local index = rawget(class, "__index")
            if index ~= class then class = index else class = nil end
        end
    end
    return false
end
local java_type_matches = setmetatable({}, {__mode = "k"})
local function java_is(object, name)
    if type(object) ~= "table" then return false end
    local class = getmetatable(object)
    if type(class) ~= "table" then return false end
    local matches = java_type_matches[class]
    if matches and matches[name] then return true end
    if not java_class_matches(class, name) then return false end
    if not matches then matches = {}; java_type_matches[class] = matches end
    matches[name] = true
    return true
end

local function java_super_init(base, self, ...)
    local proxy = getmetatable(base)
    if type(proxy) == "table" and rawget(proxy, "__jmodule") then base = require(proxy.__jmodule) end
    local init = rawget(base, "_jinit")
    if init ~= nil then return init(self, ...) end
    if base.new ~= nil then
        local object = base.new(...)
        if type(object) == "table" then
            for key, value in pairs(object) do if rawget(self, key) == nil then self[key] = value end end
        end
    end
end

local function java_overload(class, name, count, test, signature)
    local parent = getmetatable(class)
    local base = parent and parent.__index
    if type(base) ~= "table" or base == class then return end
    local override = rawget(class, name)
    local mangled = name .. "_j" .. count
    local signatureKey = mangled .. "__jsignature"
    -- an inherited overload with the same count and other parameter types (Control.drawBackground(hDC, rect, pixel, tx, ty)
    -- and Canvas.drawBackground(gc, x, y, width, height)) is called when the arguments do not match the override.
    -- The inherited method is found at the first call (the base class can still be loading at definition time) and kept:
    -- false when there is none or it has the same Java parameter types (an override, not an overload), then no type test
    local resolved = nil
    local function resolve()
        local inherited = base[mangled]
        if inherited == nil then local plain = base[name] if plain ~= nil and plain ~= base[name .. "__jdispatcher"] then inherited = plain end end
        if inherited == nil or inherited == override then return false end
        if signature ~= nil then
            local current = base
            while type(current) == "table" do
                if rawget(current, mangled) ~= nil then
                    if rawget(current, signatureKey) == signature then return false end
                    break
                end
                local up = getmetatable(current)
                up = up and up.__index
                if up == current then up = nil end
                current = up
            end
        end
        return inherited
    end
    local typed = function(self, ...)
        if resolved == nil then resolved = resolve() end
        if resolved == false or test == nil or test(...) then return override(self, ...) end
        return resolved(self, ...)
    end
    class[mangled] = typed
    if signature ~= nil then class[signatureKey] = signature end
    -- the inherited method is looked up at the call: the base class can still be loading (require cycle)
    local dispatcher = function(self, ...)
        if select("#", ...) == count then return typed(self, ...) end
        local inherited = base[name]
        if inherited == nil then return override(self, ...) end
        return inherited(self, ...)
    end
    class[name] = dispatcher
    class[name .. "__jdispatcher"] = dispatcher
end

local function java_idiv(a, b)
    local q = a / b
    if q &lt; 0 then return math.ceil(q) end
    return math.floor(q)
end

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        local q = a // b
        if q &lt; 0 and q * b ~= a then q = q + 1 end
        return q
    end
    return a / b
end

local function java_int(value)
    -- a char (1 character string) whose type the converter did not know: (byte) name.charAt(i)
    if type(value) == "string" then
        local ok, code = pcall(utf8.codepoint, value)
        if ok and code ~= nil then return code end
        return string.byte(value) or 0
    end
    if value &lt; 0 then return math.tointeger(math.ceil(value)) end
    return math.tointeger(math.floor(value))
end

--LayoutAction name=Title
-- class table GD1SpecialAnimationActionGDNodes is declared before the requires
GD1SpecialAnimationActionGDNodes.__index = GD1SpecialAnimationActionGDNodes
GD1SpecialAnimationActionGDNodes.className = "GD1SpecialAnimationActionGDNodes"
GD1SpecialAnimationActionGDNodes.javaClassName = "org.allbinary.game.canvas.GD1SpecialAnimationActionGDNodes"
setmetatable(GD1SpecialAnimationActionGDNodes, {__index = SpecialAnimation})

function GD1SpecialAnimationActionGDNodes:_init_fields()
    self.gdUtil_pGD1SpecialAnimationActionGDNodes = GDUtil.getInstance()
    self.gameGlobals_pGD1SpecialAnimationActionGDNodes = GDGameGlobals.getInstance()
    self.gdExtensionGDNodes_pGD1SpecialAnimationActionGDNodes = GDExtensionGDNodes.getInstance()
    self.abeClientInformation_pGD1SpecialAnimationActionGDNodes = GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION
end


function GD1SpecialAnimationActionGDNodes.getInstance()
        if rawequal(GD1SpecialAnimationActionGDNodes.instance_f, NullUtil.getInstance().NULL_OBJECT) then
            GD1SpecialAnimationActionGDNodes.instance_f = GD1SpecialAnimationActionGDNodes.new()
        end
        return GD1SpecialAnimationActionGDNodes.instance_f
end


function GD1SpecialAnimationActionGDNodes._jinit(self)
    java_super_init(SpecialAnimation, self, AnimationBehavior.getInstance())
    GD1SpecialAnimationActionGDNodes._init_fields(self)
        -- super(...) made self above
        local try_ok, try_error, try_value = pcall(function()
            self.logUtil:putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
            local scale = GD1LayoutUtil.getInstance().scale
            local scaleLayout = 1
            local scaleTouchButtons = GDConfig.getInstance():getGameScale(1.0, 1.0, 1.0)
            local globalImageResources = GDGlobalSpecialAnimationImageResources.getInstanceOrCreate()
            if not rawequal(self.gameGlobals_pGD1SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id0"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD1SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> + 1] = GD1Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD1SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id1"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD1SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> + 1] = GD1Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD1SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id2"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD1SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> + 1] = GD1Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD1SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id3"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD1SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text> + 1] = GD1Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD1SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id4"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD1SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text> + 1] = GD1Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD1SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id5"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD1SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text> + 1] = GD1Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>
            if not rawequal(self.gameGlobals_pGD1SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text> + 1], nil) then
                error(require("java.lang.RuntimeException").new("</xsl:text><xsl:value-of select="$id6"/><xsl:text>"), 0)
            end
            self.gameGlobals_pGD1SpecialAnimationActionGDNodes.nodeArray[self.gameGlobals_pGD1SpecialAnimationActionGDNodes.NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text> + 1] = GD1Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>
            self.logUtil:putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        end
    return self
end

function GD1SpecialAnimationActionGDNodes.new(...)
    local self = setmetatable({}, GD1SpecialAnimationActionGDNodes)
    GD1SpecialAnimationActionGDNodes._jinit(self, ...)
    return self
end

GD1SpecialAnimationActionGDNodes.instance_f = NullUtil.getInstance().NULL_OBJECT

return GD1SpecialAnimationActionGDNodes

</xsl:text>
</xsl:template>
</xsl:stylesheet>
