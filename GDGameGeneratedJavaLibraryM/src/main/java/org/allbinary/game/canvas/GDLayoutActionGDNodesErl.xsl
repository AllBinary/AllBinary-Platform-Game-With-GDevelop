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
<xsl:text>%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.json.me.JSONTokener
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.commands.GameCommandsFactory
% import org.allbinary.game.GDGameCommandFactory
% import org.allbinary.game.GameInfo
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.game.layer.GDPrimitiveDrawing
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory
% import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory
% import org.allbinary.game.physics.velocity.DragVelocityBehavior
% import org.allbinary.game.physics.velocity.NoDragVelocityBehavior
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.game.score.BasicHighScoresFactory
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScoreNamePersistanceSingleton
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.score.HighScoresHelperBase
% import org.allbinary.game.score.HighScoresResultsListener
% import org.allbinary.game.score.displayable.HighScoreUtil
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.displayable.MyCanvas
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.command.MyCommandsFactory
% import org.allbinary.input.event.VirtualKeyboardEventHandler
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.media.audio.Sound
% import org.allbinary.math.NoDecimalTrigTable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.media.audio.PlayerComposite
% import org.allbinary.thread.SecondaryThreadPool
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.layer.behavior.PathFindingBehavior
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
% import org.allbinary.thread.PathFindingThreadPool
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD0Action0GDNodes

-module('GD0SpecialAnimationActionGDNodes').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('SpecialAnimation', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'gdUtil_pGD0SpecialAnimationActionGDNodes'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD0SpecialAnimationActionGDNodes'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'abeClientInformation_pGD0SpecialAnimationActionGDNodes'}, erlang:get(allbinary_java:static_key('GDGameSoftwareInfo', 'TEMP_HACK_CLIENT_INFORMATION'))),
    ok.


getInstance() -&gt;
        case (erlang:get(allbinary_java:static_key('GD0SpecialAnimationActionGDNodes', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD0SpecialAnimationActionGDNodes', instance), 'GD0SpecialAnimationActionGDNodes':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD0SpecialAnimationActionGDNodes', instance)).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
        'SpecialAnimation':'$init'(This, 'AnimationBehavior':getInstance()),
        init_fields(This),
        try
            (fun(Target_N73716) -&gt; (erlang:get({Target_N73716, '$class'})):putF(Target_N73716, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            Scale = erlang:get({'GD0LayoutUtil':getInstance(), scale}),
            ScaleLayout = 1,
            ScaleTouchButtons = 1.0,
            GlobalImageResources = 'GDGlobalSpecialAnimationImageResources':getInstanceOrCreate(),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id0"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id1"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id2"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id3"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id4"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id5"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id6"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id7"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id8"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id9"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id10"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id11"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id12"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id13"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id14"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id15"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id16"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id17"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id18"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id19"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id20"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id21"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id22"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id23"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id24"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id25"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id26"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id27"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id28"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id29"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id30"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id31"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id32"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id33"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id34"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id35"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id36"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id37"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id38"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id39"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id40"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id41"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id42"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id43"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id44"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id45"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id46"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id47"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id48"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id49"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id50"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id51"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id52"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id53"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id54"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id55"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id56"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id57"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id58"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id59"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id60"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id61"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id62"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id63"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id64"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id65"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id66"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id67"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id68"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id69"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id70"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id71"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id72"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id73"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id74"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id75"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id76"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id77"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id78"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id79"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id79"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id79"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id79"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id80"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id80"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id80"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id80"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id81"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id81"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id81"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id81"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id82"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id83"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id83"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id83"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id83"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id84"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id84"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id84"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id84"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id85"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id85"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id85"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id85"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id86"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id86"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id86"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id86"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id87"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id88"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id89"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id90"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id91"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id92"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id93"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id94"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id95"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id96"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id97"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id98"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id99"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id100"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id101"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id101"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id101"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id101"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id102"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id102"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id102"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id102"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id103"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id103"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id103"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id103"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id104"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id104"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id104"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id104"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id105"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id105"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id105"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id105"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id106"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id106"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id106"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id106"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id107"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id107"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id107"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id107"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id108"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id109"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id109"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id109"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id109"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id110"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id110"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id110"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id110"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id111"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id112"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id113"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id114"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id115"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id116"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id117"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id118"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id119"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id119"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id119"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id119"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id120"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id120"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id120"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id120"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id121"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id121"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id121"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id121"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id122"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id123"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id123"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id123"/><xsl:text>'}), erlang:get({'GD0Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id123"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id124"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id124"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id124"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id124"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id125"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id125"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id125"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id125"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id126"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id127"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id128"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>'}), erlang:get({'GD0Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationActionGDNodes'}), nodeArray}))),
            (fun(Target_N94994) -&gt; (erlang:get({Target_N94994, '$class'})):putF(Target_N94994, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N95077) -&gt; (erlang:get({Target_N95077, '$class'})):put(Target_N95077, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end.

</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.json.me.JSONTokener
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.canvas.GameGlobalsFactory
% import org.allbinary.game.commands.GameCommandsFactory
% import org.allbinary.game.GDGameCommandFactory
% import org.allbinary.game.GameInfo
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.GDStructure
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.game.layer.GDPrimitiveDrawing
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory
% import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory
% import org.allbinary.game.physics.velocity.DragVelocityBehavior
% import org.allbinary.game.physics.velocity.NoDragVelocityBehavior
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.game.score.BasicHighScoresFactory
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScoreNamePersistanceSingleton
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.score.HighScoresHelperBase
% import org.allbinary.game.score.HighScoresResultsListener
% import org.allbinary.game.score.displayable.HighScoreUtil
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.displayable.MyCanvas
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.command.MyCommandsFactory
% import org.allbinary.input.event.VirtualKeyboardEventHandler
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.media.audio.Sound
% import org.allbinary.math.NoDecimalTrigTable
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ArrayUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.media.audio.PlayerComposite
% import org.allbinary.thread.SecondaryThreadPool
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.layer.behavior.PathFindingBehavior
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
% import org.allbinary.thread.PathFindingThreadPool
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.action.GD1Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD1Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD1Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD1Action0GDNodes
% import org.allbinary.game.canvas.node.action.GD1Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD1Action1GDNodes
% import org.allbinary.game.canvas.node.action.GD1Action0GDNodes

-module('GD1SpecialAnimationActionGDNodes').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('SpecialAnimation', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'gdUtil_pGD1SpecialAnimationActionGDNodes'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD1SpecialAnimationActionGDNodes'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'abeClientInformation_pGD1SpecialAnimationActionGDNodes'}, erlang:get(allbinary_java:static_key('GDGameSoftwareInfo', 'TEMP_HACK_CLIENT_INFORMATION'))),
    ok.


getInstance() -&gt;
        case (erlang:get(allbinary_java:static_key('GD1SpecialAnimationActionGDNodes', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD1SpecialAnimationActionGDNodes', instance), 'GD1SpecialAnimationActionGDNodes':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD1SpecialAnimationActionGDNodes', instance)).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
        'SpecialAnimation':'$init'(This, 'AnimationBehavior':getInstance()),
        init_fields(This),
        try
            (fun(Target_N68836) -&gt; (erlang:get({Target_N68836, '$class'})):putF(Target_N68836, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            Scale = erlang:get({'GD1LayoutUtil':getInstance(), scale}),
            ScaleLayout = 1,
            ScaleTouchButtons = (fun(Target_N69014) -&gt; (erlang:get({Target_N69014, '$class'})):getGameScale(Target_N69014, 1.0, 1.0, 1.0) end)('GDConfig':getInstance()),
            GlobalImageResources = 'GDGlobalSpecialAnimationImageResources':getInstanceOrCreate(),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id0"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>'}), erlang:get({'GD1Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id1"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>'}), erlang:get({'GD1Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id2"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>'}), erlang:get({'GD1Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id3"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>'}), erlang:get({'GD1Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id4"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>'}), erlang:get({'GD1Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id5"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>'}), erlang:get({'GD1Action1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id6"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>'}), erlang:get({'GD1Action0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationActionGDNodes'}), nodeArray}))),
            (fun(Target_N70263) -&gt; (erlang:get({Target_N70263, '$class'})):putF(Target_N70263, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N70346) -&gt; (erlang:get({Target_N70346, '$class'})):put(Target_N70346, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end.

</xsl:text>
</xsl:template>
</xsl:stylesheet>
